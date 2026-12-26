package swipe;

import android.R;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.SystemClock;
import android.view.KeyEvent;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.widget.Toast;
import com.bytedance.android.doubaoime.ImeService;
import com.bytedance.android.doubaoime.KeyboardJni;
import com.bytedance.android.input.keyboard.InputView;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;
import moe.shizuku.server.IShizukuService;
import rikka.shizuku.Shizuku;
import work.doubao.gesture.runtime.AppLaunchSettings;
import work.doubao.gesture.runtime.AppLauncher;

/* Decompiled from the original swipe.dex. */
public class FunctionManager {
    public static final int ACTION_COUNT = 23;
    public static final String[] ACTION_MAP = {"none", "copy", "copyall", "cut", "cutall", "paste", "pasteall", "movecursor", "moveselect", "selectbefore", "selectafter", "selectall", "parastart", "paraend", "undo", "redo", "clipboard", "commonphrase", "imepicker", "togglebar", "openswipe", "openapp", "textedit"};
    public static final String[] DISPLAY_NAMES = {"无", "复制", "全复制", "剪切", "全剪切", "粘贴", "全粘贴", "滑移", "滑选", "选前", "选后", "全选", "段前", "段后", "撤销", "重做", "剪贴板", "常用语", "输入法", "侧栏", "设置", "打开应用", "文字编辑"};
    public static boolean sIsWeChatPaste = false;
    public static int sPasteLength = 0;
    public static int sPasteStart = 0;

    public static void Clipboard() {
        new Handler().postDelayed(new Runnable() { // from class: swipe.FunctionManager.1
            @Override // java.lang.Runnable
            public void run() {
                KeyboardJni.DoFunctionKey(40);
            }
        }, 100L);
    }

    public static void CommonPhrase() {
        new Handler().postDelayed(new Runnable() { // from class: swipe.FunctionManager.2
            @Override // java.lang.Runnable
            public void run() {
                KeyboardJni.DoFunctionKey(29);
            }
        }, 100L);
    }

    public static void Copy() {
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        if (!isTranslateBoxVisible()) {
            String untranslatedText = KeyboardJni.getKeyboardJni().getUntranslatedText();
            if (untranslatedText == null || untranslatedText.length() == 0) {
                return;
            }
            ClipboardManager clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard");
            if (clipboardManager == null) {
                return;
            }
            clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", untranslatedText));
            return;
        }
        InputConnection inputConnection = service.getCurrentInputConnection();
        if (inputConnection == null) {
            return;
        }
        inputConnection.beginBatchEdit();
        ExtractedText extractedText = inputConnection.getExtractedText(new ExtractedTextRequest(), 0);
        String selectedText = null;
        if (extractedText != null && extractedText.text != null) {
            int start = selectionStart(extractedText);
            int end = selectionEnd(extractedText);
            if (end > start) {
                selectedText = extractedText.text.subSequence(start, end).toString();
            }
        }
        if (selectedText != null && selectedText.length() != 0) {
            ClipboardManager clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard");
            if (clipboardManager != null) {
                clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", selectedText));
            }
        }
        inputConnection.endBatchEdit();
    }

    public static void CopyAll() {
        ClipboardManager clipboardManager;
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        if (!isTranslateBoxVisible()) {
            String untranslatedText = KeyboardJni.getKeyboardJni().getUntranslatedText();
            if (untranslatedText == null || untranslatedText.length() == 0 || (clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard")) == null) {
                return;
            }
            clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", untranslatedText));
            return;
        }
        InputConnection currentInputConnection = service.getCurrentInputConnection();
        if (currentInputConnection == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        if (preferAppClipboard(service)) {
            ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
            int i = extractedText == null ? -1 : extractedText.selectionStart;
            int i2 = extractedText != null ? extractedText.selectionEnd : -1;
            currentInputConnection.performContextMenuAction(R.id.selectAll);
            currentInputConnection.performContextMenuAction(R.id.copy);
            if (i >= 0 && i2 >= 0) {
                KeyboardJni.getKeyboardJni().setAssociationEnabled(false);
                currentInputConnection.setSelection(i, i2);
                KeyboardJni.getKeyboardJni().setAssociationEnabled(true);
            }
        } else {
            copyAllViaRead(service, currentInputConnection);
        }
        currentInputConnection.endBatchEdit();
    }

    public static void Cut() {
        int start;
        int end;
        ClipboardManager clipboardManager;
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        if (!isTranslateBoxVisible()) {
            String untranslatedText = KeyboardJni.getKeyboardJni().getUntranslatedText();
            if (untranslatedText != null && untranslatedText.length() != 0 && (clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard")) != null) {
                clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", untranslatedText));
            }
            nativeSetTranslateBoxCursorSurroundText("", "");
            return;
        }
        InputConnection currentInputConnection = service.getCurrentInputConnection();
        if (currentInputConnection == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
        String string = null;
        if (extractedText == null || extractedText.text == null) {
            start = -1;
            end = -1;
        } else {
            start = selectionStart(extractedText);
            end = selectionEnd(extractedText);
            if (end > start) {
                string = extractedText.text.subSequence(start, end).toString();
            }
        }
        if (string != null && string.length() != 0) {
            ClipboardManager clipboardManager2 = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard");
            if (clipboardManager2 != null) {
                clipboardManager2.setPrimaryClip(ClipData.newPlainText("translate", string));
            }
            currentInputConnection.setSelection(start, end);
            currentInputConnection.commitText("", 1);
        }
        currentInputConnection.endBatchEdit();
    }

    public static void CutAll() {
        int start;
        int end;
        ClipboardManager clipboardManager;
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        if (!isTranslateBoxVisible()) {
            String untranslatedText = KeyboardJni.getKeyboardJni().getUntranslatedText();
            if (untranslatedText != null && untranslatedText.length() != 0 && (clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard")) != null) {
                clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", untranslatedText));
            }
            nativeSetTranslateBoxCursorSurroundText("", "");
            return;
        }
        InputConnection currentInputConnection = service.getCurrentInputConnection();
        if (currentInputConnection == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        if (preferAppClipboard(service)) {
            currentInputConnection.performContextMenuAction(R.id.selectAll);
            ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
            String string = null;
            if (extractedText == null || extractedText.text == null) {
                start = -1;
                end = -1;
            } else {
                start = selectionStart(extractedText);
                end = selectionEnd(extractedText);
                if (end > start) {
                    string = extractedText.text.subSequence(start, end).toString();
                }
            }
            if (string != null && string.length() != 0) {
                ClipboardManager clipboardManager2 = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard");
                if (clipboardManager2 != null) {
                    clipboardManager2.setPrimaryClip(ClipData.newPlainText("translate", string));
                }
                currentInputConnection.setSelection(start, end);
                currentInputConnection.commitText("", 1);
            }
        } else {
            cutAllViaRead(service, currentInputConnection);
        }
        currentInputConnection.endBatchEdit();
    }

    public static void IMEPicker() {
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        ((InputMethodManager) service.getApplicationContext().getSystemService("input_method")).showInputMethodPicker();
    }

    public static void MoveCursor() {
        InputView inputView = ImeService.P;
        if (inputView != null) {
            int height = inputView.getHeight();
            ViewParent parent = inputView.getParent();
            if (parent != null) {
                ((ViewGroup) parent).addView(new MoveSelectOverlay(inputView.getContext()), new ViewGroup.LayoutParams(-1, height));
            }
        }
    }

    public static void MoveSelect() {
        InputView inputView = ImeService.P;
        if (inputView != null) {
            int height = inputView.getHeight();
            ViewParent parent = inputView.getParent();
            if (parent != null) {
                MoveSelectOverlay moveSelectOverlay = new MoveSelectOverlay(inputView.getContext());
                moveSelectOverlay.selectMode = true;
                ((ViewGroup) parent).addView(moveSelectOverlay, new ViewGroup.LayoutParams(-1, height));
            }
        }
    }

    public static void OpenApp(int i) {
        Context applicationContext;
        ImeService service = KeyboardJni.getService();
        if (service == null || (applicationContext = service.getApplicationContext()) == null) {
            return;
        }
        String configValue = SwipeManager.getConfigValue(AppLaunchSettings.pkgKey(i));
        if (configValue.equals("none")) {
            return;
        }
        AppLauncher.launch(applicationContext, configValue, SwipeManager.getConfigValue(AppLaunchSettings.actKey(i)), SwipeManager.getConfigValue(AppLaunchSettings.modeKey(i)));
    }

    public static void OpenSwipeSettings() {
        Context applicationContext;
        Class<?> clsSwipeSettingsActivityClass;
        ImeService service = KeyboardJni.getService();
        if (service == null || (applicationContext = service.getApplicationContext()) == null || (clsSwipeSettingsActivityClass = swipeSettingsActivityClass()) == null) {
            return;
        }
        Intent intent = new Intent(applicationContext, clsSwipeSettingsActivityClass);
        intent.addFlags(268435456);
        applicationContext.startActivity(intent);
    }

    public static void ParaEnd() {
        InputConnection currentInputConnection;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        currentInputConnection.performContextMenuAction(R.id.selectAll);
        ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
        if (extractedText != null) {
            int i = extractedText.selectionEnd;
            currentInputConnection.setSelection(i, i);
        }
        currentInputConnection.endBatchEdit();
    }

    public static void ParaStart() {
        InputConnection currentInputConnection;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        currentInputConnection.setSelection(0, 0);
        currentInputConnection.endBatchEdit();
    }

    public static void Paste() {
        ExtractedText extractedText;
        ClipData primaryClip;
        ClipData.Item itemAt;
        CharSequence charSequenceCoerceToText;
        String strSubstring;
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        if (!isTranslateBoxVisible()) {
            ClipboardManager clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard");
            if (clipboardManager == null || (primaryClip = clipboardManager.getPrimaryClip()) == null || primaryClip.getItemCount() == 0 || (itemAt = primaryClip.getItemAt(0)) == null || (charSequenceCoerceToText = itemAt.coerceToText(service.getApplicationContext())) == null) {
                return;
            }
            String string = charSequenceCoerceToText.toString();
            KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
            String textBeforeCursorNative = keyboardJni.getTextBeforeCursorNative();
            String str = "";
            if (textBeforeCursorNative == null) {
                textBeforeCursorNative = "";
            }
            String untranslatedText = keyboardJni.getUntranslatedText();
            if (untranslatedText == null) {
                untranslatedText = "";
            }
            if (untranslatedText.length() > textBeforeCursorNative.length() && (strSubstring = untranslatedText.substring(textBeforeCursorNative.length())) != null) {
                str = strSubstring;
            }
            nativeSetTranslateBoxCursorSurroundText(textBeforeCursorNative + string, str);
            return;
        }
        InputConnection currentInputConnection = service.getCurrentInputConnection();
        if (currentInputConnection == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        EditorInfo currentInputEditorInfo = service.getCurrentInputEditorInfo();
        if (currentInputEditorInfo == null || currentInputEditorInfo.packageName == null || !currentInputEditorInfo.packageName.equals("com.tencent.mm") || (extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0)) == null) {
            sIsWeChatPaste = false;
        } else {
            ClipboardManager clipboardManager2 = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard");
            ClipData primaryClip2 = clipboardManager2 != null ? clipboardManager2.getPrimaryClip() : null;
            if (primaryClip2 == null || primaryClip2.getItemCount() == 0) {
                sIsWeChatPaste = false;
            } else {
                ClipData.Item itemAt2 = primaryClip2.getItemAt(0);
                CharSequence charSequenceCoerceToText2 = itemAt2 != null ? itemAt2.coerceToText(service.getApplicationContext()) : null;
                if (charSequenceCoerceToText2 == null) {
                    sIsWeChatPaste = false;
                } else {
                    sPasteStart = selectionStart(extractedText);
                    sPasteLength = charSequenceCoerceToText2.length();
                    sIsWeChatPaste = true;
                }
            }
        }
        currentInputConnection.performContextMenuAction(R.id.paste);
        currentInputConnection.endBatchEdit();
    }

    public static void PasteAll() {
        ClipData primaryClip;
        ClipData.Item itemAt;
        CharSequence charSequenceCoerceToText;
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        if (isTranslateBoxVisible()) {
            InputConnection currentInputConnection = service.getCurrentInputConnection();
            if (currentInputConnection == null) {
                return;
            }
            currentInputConnection.beginBatchEdit();
            currentInputConnection.performContextMenuAction(R.id.selectAll);
            currentInputConnection.performContextMenuAction(R.id.paste);
            currentInputConnection.endBatchEdit();
            return;
        }
        ClipboardManager clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard");
        if (clipboardManager == null || (primaryClip = clipboardManager.getPrimaryClip()) == null || primaryClip.getItemCount() == 0 || (itemAt = primaryClip.getItemAt(0)) == null || (charSequenceCoerceToText = itemAt.coerceToText(service.getApplicationContext())) == null) {
            return;
        }
        nativeSetTranslateBoxCursorSurroundText(charSequenceCoerceToText.toString(), "");
    }

    public static void Redo() {
        InputConnection currentInputConnection;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        EditorInfo currentInputEditorInfo = service.getCurrentInputEditorInfo();
        if (currentInputEditorInfo == null || currentInputEditorInfo.packageName == null || !currentInputEditorInfo.packageName.equals("org.mozilla.firefox")) {
            currentInputConnection.beginBatchEdit();
            currentInputConnection.performContextMenuAction(R.id.redo);
            currentInputConnection.endBatchEdit();
        } else {
            long jUptimeMillis = SystemClock.uptimeMillis();
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, 53, 0, 4096));
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, 53, 0, 4096));
        }
    }

    public static void SelectAfter() {
        InputConnection currentInputConnection;
        int length;
        int i;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
        if (extractedText != null && extractedText.text != null && (length = extractedText.text.length()) > (i = extractedText.selectionStart)) {
            currentInputConnection.setSelection(i, length);
        }
        currentInputConnection.endBatchEdit();
    }

    public static void SelectAll() {
        ClipboardManager clipboardManager;
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        if (isTranslateBoxVisible()) {
            InputConnection currentInputConnection = service.getCurrentInputConnection();
            if (currentInputConnection != null) {
                currentInputConnection.beginBatchEdit();
                currentInputConnection.performContextMenuAction(R.id.selectAll);
                currentInputConnection.endBatchEdit();
                return;
            }
            return;
        }
        String untranslatedText = KeyboardJni.getKeyboardJni().getUntranslatedText();
        if (untranslatedText == null || untranslatedText.length() == 0 || (clipboardManager = (ClipboardManager) service.getApplicationContext().getSystemService("clipboard")) == null) {
            return;
        }
        clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", untranslatedText));
    }

    public static void SelectBefore() {
        InputConnection currentInputConnection;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
        if (extractedText != null && extractedText.selectionStart > 0) {
            currentInputConnection.setSelection(0, extractedText.selectionStart);
        }
        currentInputConnection.endBatchEdit();
    }

    public static void ToggleSidebar() throws NumberFormatException {
        SwipeManager.saveSwipeConfig("toolbar_enabled", "true".equals(SwipeManager.getConfigValue("toolbar_enabled")) ? "none" : "true");
        InputViewRoot inputViewRootCustomToolbarInst = customToolbarInst();
        if (inputViewRootCustomToolbarInst != null) {
            customToolbarRebuild(inputViewRootCustomToolbarInst);
        }
    }

    public static void Undo() {
        InputConnection currentInputConnection;
        ExtractedText extractedText;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        if (sIsWeChatPaste && (extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0)) != null) {
            int i = extractedText.selectionEnd;
            int i2 = sPasteStart + sPasteLength;
            if (i == i2) {
                currentInputConnection.beginBatchEdit();
                currentInputConnection.setSelection(i2, i2);
                currentInputConnection.deleteSurroundingText(sPasteLength, 0);
                currentInputConnection.endBatchEdit();
                sIsWeChatPaste = false;
                return;
            }
        }
        sIsWeChatPaste = false;
        long jUptimeMillis = SystemClock.uptimeMillis();
        currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, 54, 0, 4096));
        currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, 54, 0, 4096));
    }

    private static void copyAllViaRead(ImeService imeService, InputConnection inputConnection) {
        ClipboardManager clipboardManager;
        String allText = readAllText(inputConnection);
        if (allText == null || allText.length() == 0 || (clipboardManager = (ClipboardManager) imeService.getApplicationContext().getSystemService("clipboard")) == null) {
            return;
        }
        clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", allText));
    }

    private static InputViewRoot customToolbarInst() {
        try {
            return (InputViewRoot) Class.forName("swipe.CustomToolbar").getField("inst").get(null);
        } catch (Throwable th) {
            return null;
        }
    }

    private static void customToolbarRebuild(InputViewRoot inputViewRoot) {
        try {
            Class.forName("swipe.CustomToolbar").getMethod("rebuild", InputViewRoot.class).invoke(null, inputViewRoot);
        } catch (Throwable th) {
        }
    }

    private static void cutAllViaRead(ImeService imeService, InputConnection inputConnection) {
        String allText = readAllText(inputConnection);
        if (allText == null || allText.length() == 0) {
            return;
        }
        ClipboardManager clipboardManager = (ClipboardManager) imeService.getApplicationContext().getSystemService("clipboard");
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(ClipData.newPlainText("translate", allText));
        }
        inputConnection.setSelection(0, allText.length());
        inputConnection.commitText("", 1);
        String allText2 = readAllText(inputConnection);
        if (allText2 == null || allText2.length() == 0) {
            return;
        }
        int length = allText2.length();
        inputConnection.setSelection(0, 0);
        inputConnection.deleteSurroundingText(0, length);
    }

    private static void executeAction(int i) throws NumberFormatException {
        switch (i) {
            case 1:
                Copy();
                break;
            case 2:
                CopyAll();
                break;
            case 3:
                Cut();
                break;
            case 4:
                CutAll();
                break;
            case 5:
                Paste();
                break;
            case 6:
                PasteAll();
                break;
            case 7:
                MoveCursor();
                break;
            case 8:
                MoveSelect();
                break;
            case 9:
                SelectBefore();
                break;
            case 10:
                SelectAfter();
                break;
            case 11:
                SelectAll();
                break;
            case 12:
                ParaStart();
                break;
            case 13:
                ParaEnd();
                break;
            case 14:
                Undo();
                break;
            case 15:
                Redo();
                break;
            case 16:
                Clipboard();
                break;
            case 17:
                CommonPhrase();
                break;
            case 18:
                IMEPicker();
                break;
            case 19:
                ToggleSidebar();
                break;
            case 20:
                OpenSwipeSettings();
                break;
            case 22:
                ImeService imeService = KeyboardJni.getService();
                TextEditPanel.toggle(imeService != null ? imeService : null);
                break;
        }
    }

    public static void executeCustomCommand(String str) {
        executeCustomCommand(str, -1);
    }

    public static void executeCustomCommand(String str, int i) {
        if (str == null || str.length() == 0) {
            return;
        }
        for (String str2 : str.split(";;")) {
            String strTrim = str2.trim();
            if (strTrim.length() > 0) {
                executeSingleCustomCommand(strTrim, i);
            }
        }
    }

    private static void executeSingleCustomCommand(String str, int i) {
        ImeService service;
        Context applicationContext;
        InputConnection currentInputConnection;
        ExtractedText extractedText;
        String strSubstring;
        InputConnection currentInputConnection2;
        String string;
        if (str == null || str.length() == 0 || (service = KeyboardJni.getService()) == null || (applicationContext = service.getApplicationContext()) == null) {
            return;
        }
        boolean z = false;
        if (str.contains("%s")) {
            InputConnection currentInputConnection3 = service.getCurrentInputConnection();
            if (currentInputConnection3 == null) {
                return;
            }
            CharSequence selectedText = currentInputConnection3.getSelectedText(0);
            if (selectedText == null || selectedText.toString() == null || selectedText.toString().length() <= 0) {
                ExtractedText extractedText2 = currentInputConnection3.getExtractedText(new ExtractedTextRequest(), 0);
                string = (extractedText2 == null || extractedText2.text == null || extractedText2.text.toString().length() <= 0) ? null : extractedText2.text.toString();
            } else {
                string = selectedText.toString();
            }
            if (string == null) {
                return;
            }
            if (!str.startsWith("ai:") && !str.startsWith("sh:") && !str.startsWith("text:")) {
                try {
                    string = Uri.encode(string);
                } catch (Throwable th) {
                    return;
                }
            }
            if (string == null) {
                return;
            } else {
                str = str.replace("%s", string);
            }
        }
        if (str.startsWith("app:")) {
            String strSubstring2 = str.substring(4);
            if (strSubstring2 == null) {
                return;
            }
            AppLauncher.launch(applicationContext, strSubstring2, SwipeManager.getConfigValue(AppLaunchSettings.actKey(i)), SwipeManager.getConfigValue(AppLaunchSettings.modeKey(i)));
            return;
        }
        if (str.startsWith("key:")) {
            String strSubstring3 = str.substring(4);
            if (strSubstring3 == null) {
                return;
            }
            try {
                int i2 = Integer.parseInt(strSubstring3);
                InputConnection currentInputConnection4 = service.getCurrentInputConnection();
                if (currentInputConnection4 == null) {
                    return;
                }
                if (i2 != 19 && i2 != 21) {
                    if (i2 == 20 || i2 == 22) {
                        ExtractedText extractedText3 = currentInputConnection4.getExtractedText(new ExtractedTextRequest(), 0);
                        if (extractedText3 == null) {
                            return;
                        }
                        int i3 = extractedText3.selectionEnd;
                        CharSequence charSequence = extractedText3.text;
                        if (charSequence == null || i3 >= charSequence.length()) {
                            return;
                        }
                    }
                    currentInputConnection4.sendKeyEvent(new KeyEvent(0, i2));
                    currentInputConnection4.sendKeyEvent(new KeyEvent(1, i2));
                    return;
                }
                ExtractedText extractedText4 = currentInputConnection4.getExtractedText(new ExtractedTextRequest(), 0);
                if (extractedText4 == null) {
                    return;
                }
                if (extractedText4.selectionStart <= 0) {
                    return;
                }
                currentInputConnection4.sendKeyEvent(new KeyEvent(0, i2));
                currentInputConnection4.sendKeyEvent(new KeyEvent(1, i2));
                return;
            } catch (Throwable th2) {
                return;
            }
        }
        if (str.startsWith("text:")) {
            String strSubstring4 = str.substring(5);
            if (strSubstring4.length() == 0 || (currentInputConnection2 = service.getCurrentInputConnection()) == null) {
                return;
            }
            try {
                currentInputConnection2.commitText(strSubstring4, 1);
                return;
            } catch (Throwable th3) {
                return;
            }
        }
        if (str.equals("hide") || str.startsWith("hide:")) {
            try {
                service.requestHideSelf(0);
                return;
            } catch (Throwable th4) {
                return;
            }
        }
        if (str.startsWith("sh:su:")) {
            strSubstring = str.substring(6);
            z = true;
        } else {
            if (!str.startsWith("sh:")) {
                if (!str.startsWith("ai:")) {
                    AppLauncher.launchUri(applicationContext, str, SwipeManager.getConfigValue(AppLaunchSettings.modeKey(i)));
                    return;
                }
                String strSubstring5 = str.substring(3);
                if (strSubstring5 == null || (currentInputConnection = service.getCurrentInputConnection()) == null || (extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0)) == null) {
                    return;
                }
                AITask aITask = new AITask();
                aITask.prompt = strSubstring5;
                CharSequence selectedText2 = currentInputConnection.getSelectedText(0);
                if (selectedText2 == null || selectedText2.toString() == null || selectedText2.toString().length() <= 0) {
                    aITask.hadSel = false;
                    CharSequence charSequence2 = extractedText.text;
                    if (charSequence2 == null) {
                        return;
                    } else {
                        aITask.text = charSequence2.toString();
                    }
                } else {
                    aITask.hadSel = true;
                    aITask.selStart = extractedText.selectionStart;
                    aITask.selEnd = extractedText.selectionEnd;
                    aITask.text = selectedText2.toString();
                }
                String str2 = aITask.text;
                if (str2 == null || str2.length() <= 0) {
                    return;
                }
                if (SwipeManager.getConfigValue("ai_clip_backup").equals("true")) {
                    ((ClipboardManager) applicationContext.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("text", str2));
                }
                aITask.apiUrl = SwipeManager.getConfigValueOr("ai_api_url", SwipeManager.DEFAULT_AI_API_URL);
                aITask.apiKey = SwipeManager.getConfigValue("ai_api_key");
                aITask.model = SwipeManager.getConfigValueOr("ai_model", SwipeManager.DEFAULT_AI_MODEL);
                String str3 = aITask.apiUrl;
                String str4 = aITask.model;
                if (str3 == null || str3.equals("none") || str3.isEmpty() || str4 == null || str4.equals("none") || str4.isEmpty()) {
                    Toast.makeText(applicationContext, "请先在设置中配置 AI 接口地址和模型", 1).show();
                    return;
                } else {
                    AiBusy.show(applicationContext);
                    new Thread(aITask).start();
                    return;
                }
            }
            strSubstring = str.substring(3);
        }
        if (strSubstring != null) {
            try {
                Runtime.getRuntime().exec(new String[]{z ? "su" : "sh", "-c", strSubstring});
            } catch (Throwable th5) {
                if (z && Shizuku.pingBinder() && Shizuku.checkSelfPermission() == 0) {
                    try {
                        IShizukuService.Stub.asInterface(Shizuku.getBinder()).newProcess(new String[]{"sh", "-c", strSubstring}, (String[]) null, (String) null);
                    } catch (Throwable th6) {
                    }
                } else if (z) {
                    Shizuku.requestPermission(10001);
                }
            }
        }
    }

    public static String getActionByIndex(int i) {
        String[] strArr = ACTION_MAP;
        return (i < 0 || i >= strArr.length) ? "none" : strArr[i];
    }

    public static int getActionIndex(String str) {
        if (str.equals("none") || str.equals("无")) {
            return 0;
        }
        String[] strArr = DISPLAY_NAMES;
        for (int i = 0; i < strArr.length; i++) {
            if (strArr[i].equals(str)) {
                return i;
            }
        }
        String[] strArr2 = ACTION_MAP;
        for (int i2 = 0; i2 < strArr2.length; i2++) {
            if (strArr2[i2].equals(str)) {
                return i2;
            }
        }
        return 0;
    }

    public static String getDisplayName(int i) {
        String[] strArr = DISPLAY_NAMES;
        return i >= strArr.length ? "无" : strArr[i];
    }

    public static void handleAction(String str) {
        int actionIndex;
        if (str.equals("none") || (actionIndex = getActionIndex(str)) < 0) {
            return;
        }
        executeAction(actionIndex);
    }

    public static boolean isCopyAction(String str) {
        if (str == null) {
            return false;
        }
        int actionIndex = getActionIndex(str);
        return actionIndex == 1 || actionIndex == 2;
    }

    public static boolean isTranslateBoxVisible() {
        InputViewRoot inputViewRoot;
        InputView inputView = ImeService.P;
        return (inputView == null || (inputViewRoot = inputView.d) == null || inputViewRoot.s) ? false : true;
    }

    private static void nativeSetTranslateBoxCursorSurroundText(String str, String str2) {
        NativeManager.setTranslateBoxCursorSurroundText(str, str2);
    }

    private static String pkgName(ImeService imeService) {
        try {
            EditorInfo currentInputEditorInfo = imeService.getCurrentInputEditorInfo();
            return currentInputEditorInfo == null ? "?" : currentInputEditorInfo.packageName;
        } catch (Throwable th) {
            return "?" + th;
        }
    }

    private static boolean preferAppClipboard(ImeService imeService) {
        return "com.tencent.mm".equals(pkgName(imeService));
    }

    private static int selectionStart(ExtractedText extractedText) {
        int length = extractedText.text == null ? 0 : extractedText.text.length();
        int a = Math.max(0, Math.min(length, extractedText.selectionStart));
        int b = Math.max(0, Math.min(length, extractedText.selectionEnd));
        return Math.min(a, b);
    }

    private static int selectionEnd(ExtractedText extractedText) {
        int length = extractedText.text == null ? 0 : extractedText.text.length();
        int a = Math.max(0, Math.min(length, extractedText.selectionStart));
        int b = Math.max(0, Math.min(length, extractedText.selectionEnd));
        return Math.max(a, b);
    }

    private static String readAllText(InputConnection inputConnection) {
        try {
            ExtractedText extractedText = inputConnection.getExtractedText(new ExtractedTextRequest(), 0);
            if (extractedText != null && extractedText.text != null && extractedText.text.length() != 0) {
                return extractedText.text.toString();
            }
        } catch (Throwable th) {
        }
        try {
            CharSequence textBeforeCursor = inputConnection.getTextBeforeCursor(Integer.MAX_VALUE, 0);
            CharSequence textAfterCursor = inputConnection.getTextAfterCursor(Integer.MAX_VALUE, 0);
            StringBuilder sb = new StringBuilder();
            if (textBeforeCursor != null) {
                sb.append(textBeforeCursor);
            }
            if (textAfterCursor != null) {
                sb.append(textAfterCursor);
            }
            if (sb.length() != 0) {
                return sb.toString();
            }
            return null;
        } catch (Throwable th2) {
            return null;
        }
    }

    private static Class<?> swipeSettingsActivityClass() {
        try {
            return Class.forName("swipe.SwipeSettingsActivity");
        } catch (Throwable th) {
            return null;
        }
    }
}
