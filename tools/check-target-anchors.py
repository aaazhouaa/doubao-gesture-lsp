#!/usr/bin/env python3
"""Static compatibility check for a newly decoded official Doubao IME APK.

Usage (from project root):
  set PYTHONPATH=D:\\path\\to\\tools\\python   # only needed for native checks
  python tools\\check-target-anchors.py --apktool-dir D:\\work\\new-apktool ^
      --libkeyboard D:\\work\\new-apktool\\lib\\arm64-v8a\\libkeyboard.so

The script never modifies the decoded APK. Exit code 1 means at least one
known Java/resource/native anchor no longer matches and must be re-located
before rebuilding the module.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import re
import struct
import sys
import xml.etree.ElementTree as ET

ANDROID = "{http://schemas.android.com/apk/res/android}"

RESULTS: list[tuple[str, str, str]] = []


def ok(name: str, detail: str = "") -> None:
    RESULTS.append(("OK", name, detail))


def fail(kind: str, name: str, detail: str = "") -> None:
    RESULTS.append((kind, name, detail))


def find_smali(root: Path, suffix: str) -> Path | None:
    suffix_norm = suffix.replace("/", "\\").lower()
    for p in root.rglob("*.smali"):
        if str(p).lower().endswith(suffix_norm):
            return p
    return None


def check_member(root: Path, cls_suffix: str, label: str, pattern: str,
                 flags: int = re.M) -> str | None:
    path = find_smali(root, cls_suffix)
    if path is None:
        fail("MISSING", label, f"class smali not found: {cls_suffix}")
        return None
    text = path.read_text(encoding="utf-8", errors="ignore")
    if re.search(pattern, text, flags):
        ok(label, path.relative_to(root).as_posix())
    else:
        fail("MISSING", label, f"pattern not found in {path.relative_to(root).as_posix()}")
    return text


def check_java(root: Path) -> None:
    check_member(root, "doubaoime/ImeApplication.smali", "ImeApplication.onCreate",
                 r"^\.method public final onCreate\(\)V\s*$")
    check_member(root, "settings/AboutFragment.smali", "AboutFragment.onCreateView",
                 r"^\.method public final onCreateView\(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;\)Landroid/view/View;")

    kv = find_smali(root, "input/keyboard/KeyboardView.smali")
    if kv is None:
        fail("MISSING", "KeyboardView", "class smali not found")
    else:
        text = kv.read_text(encoding="utf-8", errors="ignore")
        checks = [
            ("KeyboardView.drawText(public)",
             r"^\.method public drawText\(Ljava/lang/String;Landroid/graphics/Typeface;IIIZFFLandroid/graphics/Rect;Z\)V"),
            ("KeyboardView.drawText(private)",
             r"^\.method private drawText\(Ljava/lang/String;Landroid/graphics/Typeface;IIZFFLandroid/graphics/Rect;Z\)V"),
            ("KeyboardView.onTouchEvent",
             r"^\.method public (?:final )?onTouchEvent\(Landroid/view/MotionEvent;\)Z"),
            ("KeyboardView.mPaint",
             r"^\.field public mPaint:Landroid/graphics/Paint;"),
        ]
        for label, pat in checks:
            if re.search(pat, text, re.M):
                ok(label)
            else:
                fail("MISSING", label, "signature changed")

    root_smali = find_smali(root, "input/keyboard/areacontrol/InputViewRoot.smali")
    if root_smali is None:
        fail("MISSING", "InputViewRoot", "class smali not found")
    else:
        text = root_smali.read_text(encoding="utf-8", errors="ignore")
        checks = [
            ("InputViewRoot.e0()Z", r"^\.method public final e0\(\)Z\s*$"),
            ("InputViewRoot.G()String", r"^\.method public static G\(\)Ljava/lang/String;\s*$"),
            ("InputViewRoot.N0(ZIZLiv0/a;)V", r"^\.method public final N0\(ZIZLiv0/a;\)V\s*$"),
        ]
        for label, pat in checks:
            if re.search(pat, text, re.M):
                ok(label)
            else:
                fail("MISSING", label, "signature changed")

    clip = find_smali(root, "ClipboardHistory/e0.smali")
    if clip is None:
        fail("MISSING", "ClipboardHistory.e0", "class smali not found")
    else:
        text = clip.read_text(encoding="utf-8", errors="ignore")
        checks = [
            ("ClipboardHistory.e0.onClick", r"^\.method public final onClick\(Landroid/view/View;\)V\s*$"),
            ("ClipboardHistory.e0 field a item adapter", r"^\.field public final synthetic a:Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter;\s*$"),
        ]
        for label, pat in checks:
            if re.search(pat, text, re.M):
                ok(label)
            else:
                fail("MISSING", label, "field/method changed")

    check_member(root, "input/keyboard/areacontrol/v2.smali", "InputViewRoot hide callback v2",
                 r"^\.method public constructor <init>\(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;Z\)V\s*$")
    check_member(root, "input/keyboard/ClipboardHistory/e0.smali", "ClipboardHistory.e0 class",
                 r"^\.class public final synthetic Lcom/bytedance/android/input/keyboard/ClipboardHistory/e0;")
    check_member(root, "doubaoime/ImeService.smali", "ImeService.P InputView field",
                 r"^\.field public static P:Lcom/bytedance/android/input/keyboard/InputView;\s*=\s*null")
    check_member(root, "basic/IAppGlobals$a.smali", "IAppGlobals$a.y()Z",
                 r"^\.method public final y\(\)Z\s*$")


def check_manifest(root: Path) -> None:
    manifest = root / "AndroidManifest.xml"
    if not manifest.exists():
        fail("MISSING", "AndroidManifest.xml", "not found")
        return
    try:
        tree = ET.parse(manifest)
        app = tree.getroot().find("application")
        package = tree.getroot().attrib.get("package", "")
        ok("AndroidManifest package", package)
        if package != "com.bytedance.android.doubaoime":
            fail("MISMATCH", "target package", package)
        activity = None
        if app is not None:
            for item in app.findall("activity"):
                if item.attrib.get(ANDROID + "name") == "com.bytedance.android.input.z_link.impl.ImeZLinkDeepLinkActivity":
                    activity = item
                    break
        if activity is None:
            fail("MISSING", "ImeZLinkDeepLinkActivity declaration")
        else:
            exported = activity.attrib.get(ANDROID + "exported")
            process = activity.attrib.get(ANDROID + "process", "")
            if exported == "true" and process in ("", package):
                ok("ImeZLinkDeepLinkActivity exported/main process", f"process={process or 'main'}")
            else:
                fail("MISMATCH", "ImeZLinkDeepLinkActivity exported/process",
                     f"exported={exported}, process={process}")
    except Exception as exc:
        fail("ERROR", "parse AndroidManifest.xml", str(exc))


def check_resources(root: Path) -> None:
    public = root / "res" / "values" / "public.xml"
    if not public.exists():
        fail("MISSING", "res/values/public.xml", "needed by build-swipe-dex.py")
        return
    text = public.read_text(encoding="utf-8", errors="ignore")
    if re.search(r'<public type="id" name="dev_options_info" id="0x[0-9a-f]+"', text):
        ok("resource id/dev_options_info")
    else:
        fail("MISSING", "resource id/dev_options_info")
    # These names are the high-value donor remaps. If renamed upstream, the
    # script simply won't remap that literal; this is a warning to inspect.
    for res_name in ("keyboard_whole", "keyboard_whole_llm", "native_candidate_bar"):
        if not re.search(rf'name="{re.escape(res_name)}"', text):
            fail("WARN", f"donor remap resource id/{res_name}", "missing in target public.xml")
        else:
            ok(f"donor remap resource id/{res_name}")


def check_native(lib_path: Path | None) -> None:
    if lib_path is None:
        fail("WARN", "native checks", "no --libkeyboard supplied")
        return
    if not lib_path.is_file():
        fail("MISSING", "libkeyboard.so", str(lib_path))
        return
    try:
        import lief
    except Exception as exc:
        fail("WARN", "native checks", f"lief unavailable ({exc}); set PYTHONPATH to tools/python")
        return
    try:
        binary = lief.parse(str(lib_path))
        text_sec = binary.get_section(".text")
        data = bytes(text_sec.content)
        base = text_sec.virtual_address
        symbols = {}
        for f in binary.exported_functions:
            if f.name in ("_ZN2ui12NumberLayout6SetPosERKNS_7CUIRectEb",
                          "_ZN2ui25IsLandscape26SplitEnabledEv"):
                symbols[f.name] = f.address
        for name, addr in symbols.items():
            ok("native export " + name, hex(addr))
        for name in ("_ZN2ui12NumberLayout6SetPosERKNS_7CUIRectEb",
                     "_ZN2ui25IsLandscape26SplitEnabledEv"):
            if name not in symbols:
                fail("MISSING", "native export " + name)
        setpos = symbols.get("_ZN2ui12NumberLayout6SetPosERKNS_7CUIRectEb")
        if setpos is not None:
            chunk = data[setpos - base:setpos - base + 0x1000]
            words = [struct.unpack_from("<I", chunk, i)[0] for i in range(0, len(chunk) - 3, 4)]
            for desc, word in (("asr w24,w8,#1", 0x13017D18), ("csel w21,w8,w23,ne", 0x1A971115)):
                count = words.count(word)
                if count == 1:
                    ok("native SetPos pattern " + desc, f"offset +{hex(words.index(word) * 4)}")
                else:
                    fail("MISMATCH", "native SetPos pattern " + desc, f"count={count}, expected 1")
        split = symbols.get("_ZN2ui25IsLandscape26SplitEnabledEv")
        if split is not None:
            chunk = data[split - base:split - base + 0x30]
            words = [struct.unpack_from("<I", chunk, i)[0] for i in range(0, len(chunk) - 3, 4)]
            if words.count(0x3972C100) == 1:
                ok("native Split ldrb pattern 0x3972C100", f"offset +{hex(words.index(0x3972C100) * 4)}")
            else:
                fail("MISMATCH", "native Split ldrb pattern 0x3972C100",
                     "first words=" + " ".join(hex(w) for w in words[:8]))
    except Exception as exc:
        fail("ERROR", "native parse", str(exc))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--apktool-dir", required=True)
    ap.add_argument("--libkeyboard", default="")
    args = ap.parse_args()
    root = Path(args.apktool_dir).resolve()
    if not root.is_dir():
        print("apktool dir not found:", root)
        return 2
    check_manifest(root)
    check_java(root)
    check_resources(root)
    check_native(Path(args.libkeyboard).resolve() if args.libkeyboard else None)

    counts = {"OK": 0, "MISSING": 0, "MISMATCH": 0, "WARN": 0, "ERROR": 0}
    for status, name, detail in RESULTS:
        counts[status] = counts.get(status, 0) + 1
        print(f"[{status:8}] {name}" + (f"  -- {detail}" if detail else ""))
    print("\nSUMMARY:", " ".join(f"{k}={v}" for k, v in counts.items()))
    hard_fail = counts["MISSING"] + counts["MISMATCH"] + counts["ERROR"]
    if hard_fail:
        print("RESULT: FAIL — re-locate the missing/mismatched anchors before rebuilding.")
        return 1
    print("RESULT: PASS — all known anchors match this decoded target.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
