#!/usr/bin/env python3
"""Rebuild the bundled compatibility runtime (swipe.dex) from the donor APK.

The donor APK contains the original author's swipe package.  This script
extracts only that package, removes the donor's native bridge class, redirects
its native hook installer to our LSPosed bridge, and rewrites the handful of
host references that changed between donor 1.5.6 and target 1.5.10.

Usage:
  python build-swipe-dex.py --smali-dir <decoded>/smali_classes4/swipe \
      --smali-runner <dir containing libs/*.jar> --java <java.exe> --out swipe.dex
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


REPLACEMENTS = {
    # host fields/methods that were renamed or retyped in official 1.5.10
    "Lcom/bytedance/android/doubaoime/ImeService;->F:Lcom/bytedance/android/input/keyboard/InputView;":
        "Lcom/bytedance/android/doubaoime/ImeService;->O:Lcom/bytedance/android/input/keyboard/InputView;",
    "Lcom/bytedance/android/input/keyboard/InputView;->c:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;":
        "Lcom/bytedance/android/input/keyboard/InputView;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;",
    "Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->r:Z":
        "Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->s:Z",
    "Lcom/bytedance/android/input/basic/IAppGlobals$a;->y()Z":
        "Lcom/bytedance/android/input/basic/IAppGlobals$a;->z()Z",
}

HOOK_OLD = """.method private static native doHook(Ljava/lang/Object;Lswipe/LSHook;Ljava/lang/reflect/Method;)Ljava/lang/Object;
.end method

.method private static native doIsHooked(Ljava/lang/reflect/Method;)Z
.end method

.method private static native doUnhook(Ljava/lang/reflect/Method;)Z
.end method"""

HOOK_NEW = """.method private static doHook(Ljava/lang/Object;Lswipe/LSHook;Ljava/lang/reflect/Method;)Ljava/lang/Object;
    .locals 2
    check-cast p0, Ljava/lang/reflect/Member;
    invoke-static {p0, p1}, Lwork/doubao/gesture/runtime/Bridge;->install(Ljava/lang/reflect/Member;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method private static doIsHooked(Ljava/lang/reflect/Method;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method

.method private static doUnhook(Ljava/lang/reflect/Method;)Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method"""

UI_METHOD_RE = re.compile(
    r"\.method public static createSettingsUI\(Landroid/app/Activity;\)V\n.*?\n\.end method\n",
    re.S,
)

UI_METHOD_NEW = """.method public static createSettingsUI(Landroid/app/Activity;)V
    .locals 3

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->create9KeySettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->create26KeySettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->createSwipeLabelSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->createExtraSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {v1, p0}, Lwork/doubao/gesture/runtime/SettingsAugment;->addBackupSection(Landroid/widget/LinearLayout;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-void
.end method
"""

EXTRA_METHOD_RE = re.compile(
    r"(\.method private static createExtraSettings\(Landroid/widget/LinearLayout;Landroid/content/Context;\)V\n"
    r".*?)(    return-void\n\.end method\n)",
    re.S,
)

EXTRA_INJECT = """    const-string v0, "landscape_numeric_fullwidth"

    const-string v2, "\\u6a2a\\u5c4f9\\u952e\\u6570\\u5b57\\u5168\\u5bbd\\uff08\\u91cd\\u542f\\u8f93\\u5165\\u6cd5\\u751f\\u6548\\uff09"

    invoke-static {p0, p1, v2, v0}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

"""

# 2.1.7: restore the hidden 9-key (T9) up/down swipe settings card.
NINE_KEY_TITLE_OLD = r'const-string v0, "9\u952e\u4e0b\u6ed1"'
NINE_KEY_TITLE_NEW = r'const-string v0, "9\u952e\u4e0a\u6ed1/\u4e0b\u6ed1"'

# 2.1.8: drop the "custom key sound" switch and its four sound editor rows
# from createExtraSettings.  The runtime playback hook is removed in
# RuntimeBootstrap as well, so old custom_sound_enabled values have no effect.
SOUND_BLOCK_OLD = r"""    .line 3499
    const-string v0, "\u81ea\u5b9a\u4e49\u6309\u952e\u97f3\u6548"

    const-string v1, "custom_sound_enabled"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3500
    const-string v0, "\u6309\u952e\u97f31-\u529f\u80fd\u952e"

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

    .line 3501
    const-string v0, "\u6309\u952e\u97f32-\u666e\u901a\u952e"

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

    .line 3502
    const-string v0, "\u6309\u952e\u97f33-\u56de\u8f66/\u786e\u8ba4"

    const/4 v1, 0x3

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

    .line 3503
    const-string v0, "\u6309\u952e\u97f34-\u5220\u9664\u952e"

    const/4 v1, 0x4

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

"""

PUBLIC_RE = re.compile(r'<public type="([^"]+)" name="([^"]+)" id="(0x[0-9a-f]+)"')


def load_public(path: Path) -> dict[tuple[str, str], int]:
    out: dict[tuple[str, str], int] = {}
    for line in path.read_text(encoding="utf-8", errors="ignore").splitlines():
        m = PUBLIC_RE.search(line)
        if m:
            out[(m.group(1), m.group(2))] = int(m.group(3), 16)
    return out


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--smali-dir", required=True)
    ap.add_argument("--smali-runner", required=True)
    ap.add_argument("--java", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--stage", default="")
    ap.add_argument("--target-public", required=True,
                    help="res/values/public.xml decoded from the official target APK")
    args = ap.parse_args()

    src = Path(args.smali_dir).resolve()
    out = Path(args.out).resolve()
    runner = Path(args.smali_runner).resolve()
    donor_public = src.parents[1] / "res" / "values" / "public.xml"
    old_ids = load_public(donor_public)
    new_ids = load_public(Path(args.target_public).resolve())
    id_map: dict[int, int] = {}
    for key, old_value in old_ids.items():
        new_value = new_ids.get(key)
        if new_value is not None and new_value != old_value:
            id_map[old_value] = new_value
    id_pattern = re.compile(r"0x(" + "|".join(f"{v:08x}" for v in sorted(id_map)) + r")\b", re.I)
    mapped_refs = 0

    def remap_ids(text: str) -> str:
        nonlocal mapped_refs

        def repl(match: re.Match[str]) -> str:
            nonlocal mapped_refs
            mapped_refs += 1
            return f"0x{id_map[int(match.group(1), 16)]:08x}"

        return id_pattern.sub(repl, text)

    stage_root = Path(args.stage).resolve() if args.stage else Path(tempfile.mkdtemp(prefix="swipe-smali-"))
    stage = stage_root / "swipe"
    if stage.exists():
        shutil.rmtree(stage)
    stage.mkdir(parents=True)

    copied = 0
    for p in sorted(src.glob("*.smali")):
        # NativeManager is supplied by our pure-Java compatibility layer.
        if p.name == "NativeManager.smali" or p.name.startswith("NativeManager$"):
            continue
        text = p.read_text(encoding="utf-8")
        for old, new in REPLACEMENTS.items():
            text = text.replace(old, new)
        text = remap_ids(text)
        if p.name == "LSHook.smali":
            if HOOK_OLD not in text:
                raise SystemExit("LSHook native bridge block not found (unexpected donor)")
            text = text.replace(HOOK_OLD, HOOK_NEW, 1)
        if p.name == "SwipeSettingsUI.smali":
            text, replaced = UI_METHOD_RE.subn(UI_METHOD_NEW, text, count=1)
            if replaced != 1:
                raise SystemExit("SwipeSettingsUI.createSettingsUI method not found (unexpected donor)")
            # 2.1.8: remove the custom key-sound switch and its four editor rows.
            if SOUND_BLOCK_OLD not in text:
                raise SystemExit("SwipeSettingsUI custom-sound block not found (unexpected donor)")
            text = text.replace(SOUND_BLOCK_OLD, "", 1)
            text, injected = EXTRA_METHOD_RE.subn(lambda m: m.group(1) + EXTRA_INJECT + m.group(2), text, count=1)
            if injected != 1:
                raise SystemExit("SwipeSettingsUI.createExtraSettings method not found (unexpected donor)")
            # 2.1.7: bring back the donor's hidden 9-key (T9) card.  Its
            # per-key dialog already configures both down-swipe actions and
            # up-swipe symbols; only the entry point was removed in 2.1.0.
            if NINE_KEY_TITLE_OLD not in text:
                raise SystemExit("SwipeSettingsUI 9-key section title not found (unexpected donor)")
            text = text.replace(NINE_KEY_TITLE_OLD, NINE_KEY_TITLE_NEW, 1)
        (stage / p.name).write_text(text, encoding="utf-8")
        copied += 1
    if copied < 200:
        raise SystemExit(f"only {copied} smali files found; wrong donor directory?")

    jars = ";".join(str(p) for p in sorted((runner / "libs").glob("*.jar")))
    cmd = [args.java, "-Xmx2g", "-cp", jars, "com.android.tools.smali.smali.Main",
           "assemble", str(stage), "-o", str(out)]
    print("assembling", copied, "classes ->", out)
    print("remapped resource literal references:", mapped_refs)
    subprocess.run(cmd, check=True)
    print("ok", out.stat().st_size, "bytes")
    return 0


if __name__ == "__main__":
    sys.exit(main())
