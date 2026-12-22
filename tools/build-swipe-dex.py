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

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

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

# ---------------------------------------------------------------------------
# 2.1.9: "open app" down-swipe action with an optional small (free-form)
# window.  The Java side lives in work.doubao.gesture.runtime.AppLauncher /
# AppLaunchSettings; the smali side only wires the action, the per-key
# configuration block and the persistence.
# ---------------------------------------------------------------------------

OPENAPP_METHOD = r"""
.method public static OpenApp(I)V
    .locals 4

    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->pkgKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "none"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {p0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v3, v2}, Lwork/doubao/gesture/runtime/AppLauncher;->launch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
"""

APP_LAUNCH_PATCHES: dict[str, list[tuple[str, str]]] = {
    "FunctionManager.smali": [
        (
            ".field public static final ACTION_COUNT:I = 0x15",
            ".field public static final ACTION_COUNT:I = 0x16",
        ),
        (
            r""".method static constructor <clinit>()V
    .locals 22

    .line 37
    const-string v20, "togglebar"

    const-string v21, "openswipe"
""",
            r""".method static constructor <clinit>()V
    .locals 23

    .line 37
    const-string v20, "togglebar"

    const-string v21, "openswipe"

    const-string v22, "openapp"
""",
        ),
        (
            r"""    const-string v19, "imepicker"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lswipe/FunctionManager;->ACTION_MAP:[Ljava/lang/String;

    .line 41
    const-string v20, "\u4fa7\u680f"

    const-string v21, "\u8bbe\u7f6e"
""",
            r"""    const-string v19, "imepicker"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lswipe/FunctionManager;->ACTION_MAP:[Ljava/lang/String;

    .line 41
    const-string v20, "\u4fa7\u680f"

    const-string v21, "\u8bbe\u7f6e"

    const-string v22, "\u6253\u5f00\u5e94\u7528"
""",
        ),
        (
            r"""    const-string v19, "\u8f93\u5165\u6cd5"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lswipe/FunctionManager;->DISPLAY_NAMES:[Ljava/lang/String;""",
            r"""    const-string v19, "\u8f93\u5165\u6cd5"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lswipe/FunctionManager;->DISPLAY_NAMES:[Ljava/lang/String;""",
        ),
    ],
    "SwipeManager.smali": [
        (
            ".method public static handleSwipe(III)V\n    .locals 2",
            ".method public static handleSwipe(III)V\n    .locals 3",
        ),
        (
            r"""    .line 343
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;""",
            r"""    .line 343
    move v2, p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;""",
        ),
        (
            r"""    .line 348
    invoke-static {p0}, Lswipe/FunctionManager;->handleAction(Ljava/lang/String;)V

    .line 349
    invoke-static {}, Lswipe/SwipeManager;->keyboardJniStopInputAndCommitPinyin()V""",
            r"""    .line 348
    const-string v1, "openapp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_openapp_plain

    invoke-static {v2}, Lswipe/FunctionManager;->OpenApp(I)V

    .line 349
    invoke-static {}, Lswipe/SwipeManager;->keyboardJniStopInputAndCommitPinyin()V

    goto :goto_2

    :cond_openapp_plain
    invoke-static {p0}, Lswipe/FunctionManager;->handleAction(Ljava/lang/String;)V

    invoke-static {}, Lswipe/SwipeManager;->keyboardJniStopInputAndCommitPinyin()V""",
        ),
    ],
    "SwipeSettingsUI.smali": [
        (
            r"""    .line 4690
    const/16 v6, 0x15

    new-array v7, v6, [Ljava/lang/String;""",
            r"""    .line 4690
    const/16 v6, 0x16

    new-array v7, v6, [Ljava/lang/String;""",
        ),
        (
            r"""    .line 4713
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4714
    const-string v12, "\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4715
    new-instance v12, Lswipe/SwipeSettingsUI$AppPickerClick;

    const/4 v13, 0x0

    invoke-direct {v12, v0, v6, v13}, Lswipe/SwipeSettingsUI$AppPickerClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4716
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4717
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4718
    new-instance v6, Landroid/widget/EditText;""",
            r"""    .line 4713
    const/4 v13, 0x0

    invoke-static {v0, v1, v2, v4}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->addSection(Landroid/content/Context;ILandroid/widget/LinearLayout;Landroid/widget/Spinner;)V

    .line 4718
    new-instance v6, Landroid/widget/EditText;""",
        ),
        (
            r"""    .line 130
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->saturationSeekBar:Landroid/widget/SeekBar;

    .line 131
    return-void
.end method""",
            r"""    .line 130
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->saturationSeekBar:Landroid/widget/SeekBar;

    invoke-static {}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->release()V

    .line 131
    return-void
.end method""",
        ),
    ],
    "SwipeSettingsUI$KeyConfigSaveClick.smali": [
        (
            r""".method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 469
    iget p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I""",
            r""".method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 468
    iget v0, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-static {v0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->pkgKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->currentPkg()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->currentMode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->currentActivity()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I""",
        ),
    ],
    "SwipeSettingsUI$KeySwipeConfigSaveClick.smali": [
        (
            r""".method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1000
    iget p1, p0, Lswipe/SwipeSettingsUI$KeySwipeConfigSaveClick;->keyCode:I""",
            r""".method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 999
    iget p1, p0, Lswipe/SwipeSettingsUI$KeySwipeConfigSaveClick;->keyCode:I

    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->pkgKey(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "none"

    invoke-static {v0, v1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1000
    iget p1, p0, Lswipe/SwipeSettingsUI$KeySwipeConfigSaveClick;->keyCode:I""",
        ),
    ],
}


def apply_app_launch_patches(name: str, text: str) -> str:
    """Applies the 2.1.9 open-app patches; fails loudly on a donor mismatch."""
    for old, new in APP_LAUNCH_PATCHES.get(name, []):
        if old not in text:
            anchor = old.strip().splitlines()[0][:70]
            raise SystemExit(f"{name}: open-app patch anchor not found: {anchor}")
        text = text.replace(old, new, 1)
    if name == "FunctionManager.smali":
        if "OpenApp(I)V" not in text:
            text = text.rstrip("\n") + "\n" + OPENAPP_METHOD
    return text



# ---------------------------------------------------------------------------
# 2.1.17: "app:" custom commands share the same small-window launcher.
# SwipeManager passes the key code; FunctionManager's app: branch reads the
# per-key swipe_open_app_act_/swipe_open_app_mode_ values and calls AppLauncher.
# ---------------------------------------------------------------------------

CUSTOM_COMMAND_WINDOW_PATCHES: dict[str, list[tuple[str, str]]] = {
    "SwipeManager.smali": [
        (
            "    .line 352\n"
            "    :cond_9\n"
            "    invoke-static {p1}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;)V\n",
            "    .line 352\n"
            "    :cond_9\n"
            "    invoke-static {p1, v2}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;I)V\n",
        ),
    ],
    "FunctionManager.smali": [
        (
            ".method public static executeCustomCommand(Ljava/lang/String;)V\n"
            "    .locals 4\n"
            "\n"
            "    .line 656\n",
            ".method public static executeCustomCommand(Ljava/lang/String;)V\n"
            "    .locals 1\n"
            "\n"
            "    const/4 v0, -1\n"
            "\n"
            "    invoke-static {p0, v0}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;I)V\n"
            "\n"
            "    return-void\n"
            ".end method\n"
            "\n"
            ".method public static executeCustomCommand(Ljava/lang/String;I)V\n"
            "    .locals 4\n"
            "\n"
            "    .line 656\n",
        ),
        (
            "    .line 662\n"
            "    invoke-static {v2}, Lswipe/FunctionManager;->executeSingleCustomCommand(Ljava/lang/String;)V\n",
            "    .line 662\n"
            "    invoke-static {v2, p1}, Lswipe/FunctionManager;->executeSingleCustomCommand(Ljava/lang/String;I)V\n",
        ),
        (
            ".method private static executeSingleCustomCommand(Ljava/lang/String;)V\n",
            ".method private static executeSingleCustomCommand(Ljava/lang/String;I)V\n",
        ),
        (
            r"""    const/high16 v3, 0x10000000

    const/4 v9, 0x4

    if-eqz v2, :cond_c

    .line 712
    invoke-virtual {p0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 713
    if-nez p0, :cond_a

    .line 714
    return-void

    .line 716
    :cond_a
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 717
    if-nez p0, :cond_b

    .line 718
    return-void

    .line 720
    :cond_b
    invoke-virtual {p0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 722
    :try_start_1
    invoke-virtual {v1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 724
    goto :goto_2

    .line 723
    :catchall_1
    move-exception p0

    .line 725
    :goto_2
    return-void

    .line 727
""",
            r"""    const/high16 v3, 0x10000000

    const/4 v9, 0x4

    if-eqz v2, :cond_c

    .line 712
    invoke-virtual {p0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 713
    if-nez p0, :cond_a

    .line 714
    return-void

    .line 716
    :cond_a
    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, p0, v2, v3}, Lwork/doubao/gesture/runtime/AppLauncher;->launch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 727
""",
        ),
    ],
}


def apply_custom_command_window_patches(name: str, text: str) -> str:
    """Applies the 2.1.17 app:-custom-command small-window patches."""
    for old, new in CUSTOM_COMMAND_WINDOW_PATCHES.get(name, []):
        if old not in text:
            anchor = old.strip().splitlines()[0][:70]
            raise SystemExit(f"{name}: custom-command window patch anchor not found: {anchor}")
        text = text.replace(old, new, 1)
    return text


# ---------------------------------------------------------------------------
# 2.1.18: bare-URI custom commands (e.g. aitoolbar://scan) share the same
# small-window launcher.  FunctionManager's fallback URI branch reads the
# per-key swipe_open_app_mode_ value and calls AppLauncher.launchUri.
# ---------------------------------------------------------------------------

URI_COMMAND_WINDOW_PATCHES: dict[str, list[tuple[str, str]]] = {
    "FunctionManager.smali": [
        (
            r"""    .line 846
    :cond_2c
    :try_start_6
    invoke-static {p0, v8}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p0

    .line 847
    if-eqz p0, :cond_2d

    .line 848
    invoke-virtual {p0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 849
    invoke-virtual {v1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 852
    :cond_2d
    goto :goto_12

    .line 851
    :catchall_6
    move-exception p0

    .line 853
    :goto_12
    return-void
""",
            r"""    .line 846
    :cond_2c
    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p0, v2}, Lwork/doubao/gesture/runtime/AppLauncher;->launchUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
""",
        ),
    ],
}


def apply_uri_command_window_patches(name: str, text: str) -> str:
    """Applies the 2.1.18 bare-URI custom-command small-window patches."""
    for old, new in URI_COMMAND_WINDOW_PATCHES.get(name, []):
        if old not in text:
            anchor = old.strip().splitlines()[0][:70]
            raise SystemExit(f"{name}: uri-command window patch anchor not found: {anchor}")
        text = text.replace(old, new, 1)
    return text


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
        text = apply_app_launch_patches(p.name, text)
        text = apply_custom_command_window_patches(p.name, text)
        text = apply_uri_command_window_patches(p.name, text)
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
