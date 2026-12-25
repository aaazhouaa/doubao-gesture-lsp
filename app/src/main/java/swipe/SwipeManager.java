package swipe;

import android.app.ProgressDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Build;
import android.os.RemoteException;
import com.bytedance.android.doubaoime.KeyboardJni;
import com.bytedance.android.input.basic.IAppGlobals;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Pattern;
import swipe.SwipeSettingsUI;

/* Decompiled from the original swipe.dex. */
public class SwipeManager {
    public static final String DEFAULT_AI_API_URL = "https://index-translate.bilibili.com/v1";
    public static final String DEFAULT_AI_MODEL = "Index-Translate-35B-A3B";
    private static final int[] KEY_ALPHA_DEF_DARK;
    private static final int[] KEY_ALPHA_DEF_LIGHT;
    private static final String[] KEY_ALPHA_NAMES;
    private static final int[] KEY_ALPHA_TARGETS;
    private static int mStartX;
    private static int mStartY;
    private static boolean mSwipeProcessed;
    private static String sLastSkinValues;
    private static float sScreenDensity;
    private static Pattern sWsPattern;
    private static final HashMap<String, String> keyCache = new HashMap<>();
    public static HashMap<Integer, Integer> handwritingColorCacheLight = new HashMap<>();
    public static HashMap<Integer, Integer> handwritingColorCacheDark = new HashMap<>();

    public static class WallpaperReceiver extends BroadcastReceiver {
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            SwipeManager.applySkinColorOverrides();
        }
    }

    static {
        try {
            loadConfigToMemory();
        } catch (Throwable th) {
            Log.e("SwipeManager", "loadConfigToMemory 失败（非主进程？）: " + th);
        }
        try {
            appContext().registerReceiver(new WallpaperReceiver(), new IntentFilter("android.intent.action.WALLPAPER_CHANGED"));
        } catch (Throwable th2) {
            try {
                appContext().registerReceiver(new WallpaperReceiver(), new IntentFilter("android.intent.action.WALLPAPER_CHANGED"), 4);
            } catch (Throwable th3) {
            }
        }
        KEY_ALPHA_NAMES = new String[]{"keybutton_bk", "keybutton_func_bk", "keybutton_white_shadow", "keybutton_gray_shadow"};
        KEY_ALPHA_DEF_LIGHT = new int[]{-1, -4341048, 1291845632, 1291845632};
        KEY_ALPHA_DEF_DARK = new int[]{1207959551, 352321535, 1711276032, 1711276032};
        KEY_ALPHA_TARGETS = new int[]{128, 128, 0, 0};
    }

    public static void aiEffortSave(int i) throws NumberFormatException {
        if (i == 0) {
            saveSwipeConfig("ai_reasoning_effort", "");
            return;
        }
        String[] strArrAiEffortValues = aiEffortValues();
        if (i < 0 || i >= strArrAiEffortValues.length) {
            return;
        }
        saveSwipeConfig("ai_reasoning_effort", "effort:" + strArrAiEffortValues[i]);
    }

    public static String aiEffortValue() {
        String configValue = getConfigValue("ai_reasoning_effort");
        return configValue.startsWith("effort:") ? configValue.substring(7) : "";
    }

    public static String[] aiEffortValues() {
        return new String[]{"", "none", "minimal", "low", "medium", "high", "xhigh", "max", "ultra"};
    }

    private static String alphaValue(String str, int i, int i2) {
        if (str != null) {
            try {
                if (str.startsWith("monet:")) {
                    String[] strArrSplit = str.split(":");
                    String str2 = String.format("%02X", Integer.valueOf(i2 & 255));
                    return (strArrSplit.length >= 3 ? new StringBuilder().append(strArrSplit[0]).append(":").append(strArrSplit[1]).append(":").append(str2) : new StringBuilder().append(str).append(":").append(str2)).toString();
                }
            } catch (Throwable th) {
                return hexAlpha(i, i2);
            }
        }
        Integer numTryParseSkinColor = tryParseSkinColor(str);
        return hexAlpha(numTryParseSkinColor != null ? numTryParseSkinColor.intValue() : i, i2);
    }

    private static Context appContext() {
        return IAppGlobals.a.getContext();
    }

    private static void applyHandwritingColor(HashMap<Integer, Integer> map, HashMap<Integer, Integer> map2, Resources resources, String str, String str2) {
        int color = 0;
        int identifier = resources.getIdentifier(str2, "color", str);
        if (identifier == 0) {
            return;
        }
        String configValue = getConfigValue(str2);
        if (configValue.equals("none")) {
            return;
        }
        try {
            int color2 = Color.parseColor(configValue);
            String configValue2 = getConfigValue(str2 + "_dark");
            if (configValue2.equals("none")) {
                color = color2;
            } else {
                try {
                    color = Color.parseColor(configValue2);
                } catch (Exception e) {
                }
            }
            map.put(Integer.valueOf(identifier), Integer.valueOf(color2));
            map2.put(Integer.valueOf(identifier), Integer.valueOf(color));
        } catch (Exception e2) {
        }
    }

    public static void applySkinColorOverrides() {
        applySkinColorOverridesEx(false);
    }

    private static boolean applySkinColorOverridesEx(boolean z) {
        StringBuilder sb = new StringBuilder();
        try {
            String colorConf = readColorConf();
            if (colorConf != null && !colorConf.equals("none")) {
                for (String str : colorConf.split("\n")) {
                    String strTrim = str.trim();
                    if (!strTrim.isEmpty() && !strTrim.startsWith("#") && !strTrim.startsWith(";")) {
                        Pattern patternCompile = sWsPattern;
                        if (patternCompile == null) {
                            patternCompile = Pattern.compile("\\s+");
                            sWsPattern = patternCompile;
                        }
                        String[] strArrSplit = patternCompile.split(strTrim);
                        if (strArrSplit.length >= 2) {
                            String str2 = strArrSplit[0];
                            Integer numTryParseSkinColor = tryParseSkinColor(strArrSplit[1]);
                            Integer numTryParseSkinColor2 = strArrSplit.length >= 3 ? tryParseSkinColor(strArrSplit[2]) : null;
                            if (numTryParseSkinColor != null) {
                                if (numTryParseSkinColor2 == null) {
                                    numTryParseSkinColor2 = numTryParseSkinColor;
                                }
                                int iIntValue = numTryParseSkinColor.intValue();
                                int iIntValue2 = numTryParseSkinColor2.intValue();
                                nmSetColorOverride(str2, iIntValue, iIntValue2);
                                sb.append(str2).append("=").append(iIntValue).append(",").append(iIntValue2).append(";");
                            } else if (numTryParseSkinColor2 != null) {
                                int iIntValue3 = numTryParseSkinColor2.intValue();
                                int iIntValue4 = numTryParseSkinColor2.intValue();
                                nmSetColorOverride(str2, iIntValue3, iIntValue4);
                                sb.append(str2).append("=").append(iIntValue3).append(",").append(iIntValue4).append(";");
                            }
                        }
                    }
                }
            }
        } catch (Throwable th) {
        }
        String string = sb.toString();
        String str3 = sLastSkinValues;
        if (str3 != null && str3.equals(string)) {
            return false;
        }
        if (!z) {
            return true;
        }
        sLastSkinValues = string;
        return true;
    }

    public static boolean applySkinColorOverridesIfNeeded() {
        return applySkinColorOverridesEx(true);
    }

    public static void deleteFontFile() {
        new File(getFontFilePath()).delete();
    }

    public static void deleteLogoFile() {
        new File(getLogoFilePath()).delete();
    }

    public static void deleteSoundFile(int i) {
        new File(getSoundFilePath(i)).delete();
    }

    public static void deleteWallpaperFile() {
        new File(getWallpaperFilePath()).delete();
    }

    public static Runnable downloadAndSaveFont(Context context, String str, ProgressDialog progressDialog) {
        return startDownload(new SwipeSettingsUI.DownloadFontTask(context, str, progressDialog));
    }

    public static Runnable downloadAndSaveLogo(Context context, String str, ProgressDialog progressDialog) {
        return startDownload(new SwipeSettingsUI.DownloadLogoTask(context, str, progressDialog));
    }

    public static Runnable downloadAndSaveSound(Context context, String str, int i, ProgressDialog progressDialog) {
        return startDownload(new SwipeSettingsUI.DownloadSoundTask(context, str, i, progressDialog));
    }

    public static Runnable downloadAndSaveWallpaper(Context context, String str, ProgressDialog progressDialog) {
        return startDownload(new SwipeSettingsUI.DownloadWallpaperTask(context, str, progressDialog));
    }

    public static void forceKeyButtonColorsAlpha() {
        int i;
        String[] strArr = KEY_ALPHA_NAMES;
        int[] iArr = KEY_ALPHA_DEF_LIGHT;
        int[] iArr2 = KEY_ALPHA_DEF_DARK;
        int[] iArr3 = KEY_ALPHA_TARGETS;
        try {
            String colorConf = readColorConf();
            StringBuilder sb = new StringBuilder();
            boolean[] zArr = new boolean[strArr.length];
            if (colorConf == null || colorConf.equals("none")) {
                i = 0;
            } else {
                for (String str : colorConf.split("\n")) {
                    String strTrim = str.trim();
                    if (strTrim.isEmpty() || strTrim.startsWith("#") || strTrim.startsWith(";")) {
                        sb.append(str).append('\n');
                    } else {
                        String[] strArrSplit = strTrim.split("\\s+");
                        int i2 = -1;
                        for (int i3 = 0; i3 < strArr.length; i3++) {
                            if (strArr[i3].equals(strArrSplit[0])) {
                                i2 = i3;
                            }
                        }
                        if (i2 < 0 || strArrSplit.length < 2) {
                            sb.append(str).append('\n');
                        } else {
                            sb.append(strArr[i2]).append(' ').append(alphaValue(strArrSplit[1], iArr[i2], iArr3[i2]));
                            if (strArrSplit.length >= 3) {
                                sb.append(' ').append(alphaValue(strArrSplit[2], iArr2[i2], iArr3[i2]));
                            }
                            for (int i4 = 3; i4 < strArrSplit.length; i4++) {
                                sb.append(' ').append(strArrSplit[i4]);
                            }
                            sb.append('\n');
                            zArr[i2] = true;
                        }
                    }
                }
                i = 0;
            }
            for (int i5 = i; i5 < strArr.length; i5++) {
                if (!zArr[i5]) {
                    sb.append(strArr[i5]).append(' ').append(hexAlpha(iArr[i5], iArr3[i5])).append(' ').append(hexAlpha(iArr2[i5], iArr3[i5])).append('\n');
                }
            }
            writeColorConf(sb.toString());
            applySkinColorOverrides();
        } catch (Throwable th) {
        }
    }

    public static Typeface getCandidateTypeface() {
        if (!getConfigValue("use_custom_font").equals("true")) {
            return null;
        }
        File file = new File(getFontFilePath());
        if (!file.exists()) {
            return null;
        }
        try {
            return Typeface.createFromFile(file);
        } catch (Exception e) {
            return null;
        }
    }

    public static String getColorConfig(boolean z, String str) {
        if (z) {
            str = str + "_dark";
        }
        return getConfigValue(str);
    }

    public static String getConfigValue(String str) {
        String str2 = keyCache.get(str);
        return (str2 == null || str2.isEmpty()) ? "none" : resolveMonetColor(str2);
    }

    public static String getConfigValueOr(String str, String str2) {
        String configValue = getConfigValue(str);
        return (configValue == null || configValue.isEmpty() || configValue.equals("none")) ? str2 : configValue;
    }

    public static String getFontFilePath() {
        return new File(appContext().getFilesDir(), "custom_font").getAbsolutePath();
    }

    public static String getLogoFilePath() {
        return new File(appContext().getFilesDir(), "logo_normal").getAbsolutePath();
    }

    public static Typeface getPinyinTypeface() {
        Typeface candidateTypeface = getCandidateTypeface();
        if (candidateTypeface != null) {
            return candidateTypeface;
        }
        if (getConfigValue("use_system_font").equals("true")) {
            return Typeface.DEFAULT;
        }
        return null;
    }

    private static float getScreenDensity() {
        if (sScreenDensity != 0.0f) {
            return sScreenDensity;
        }
        try {
            sScreenDensity = appContext().getResources().getDisplayMetrics().density;
            return sScreenDensity;
        } catch (Exception e) {
            sScreenDensity = 1.0f;
            return 1.0f;
        }
    }

    public static String getSoundFilePath(int i) {
        return new File(appContext().getFilesDir(), "sound_" + i).getAbsolutePath();
    }

    public static String getSwipeConfigRaw(String str) {
        String string = getSwipePreferences().getString(str, "none");
        return string.isEmpty() ? "none" : string;
    }

    public static SharedPreferences getSwipePreferences() {
        return appContext().getSharedPreferences("swipe_preferences", 0);
    }

    public static String getWallpaperFilePath() {
        return new File(appContext().getFilesDir(), "wallpaper_bg").getAbsolutePath();
    }

    public static String getWallpaperVideoPath() {
        try {
            String wallpaperFilePath = getWallpaperFilePath();
            File file = new File(wallpaperFilePath);
            if (!file.exists()) {
                return null;
            }
            byte[] bArr = new byte[8];
            FileInputStream fileInputStream = new FileInputStream(file);
            fileInputStream.read(bArr);
            fileInputStream.close();
            if (bArr[4] == 102 && bArr[5] == 116 && bArr[6] == 121) {
                if (bArr[7] == 112) {
                    return wallpaperFilePath;
                }
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    public static void handleSwipe(int i, int i2, int i3) throws NumberFormatException, RemoteException {
        int iNmGetCurrentKeycode;
        int i4;
        float f;
        if (i == 0) {
            mStartX = i2;
            mStartY = i3;
            mSwipeProcessed = false;
            nmSetSwipeInProgress(false);
            return;
        }
        if (ThemeManager.isNumberBoard()) {
            return;
        }
        if (i == 2) {
            if (mSwipeProcessed || nmGetCurrentKeycode() == 0 || (i4 = i3 - mStartY) <= 0) {
                return;
            }
            try {
                f = Float.parseFloat(getConfigValue("swipe_down_threshold"));
            } catch (NumberFormatException e) {
                f = 30.0f;
            }
            if (Math.abs(i4) >= ((int) (getScreenDensity() * f))) {
                mSwipeProcessed = true;
                nmSetSwipeInProgress(true);
                return;
            }
            return;
        }
        if (i != 1) {
            return;
        }
        if (mSwipeProcessed && (iNmGetCurrentKeycode = nmGetCurrentKeycode()) != 0) {
            String strValueOf = String.valueOf(iNmGetCurrentKeycode);
            String configValue = getConfigValue("swipe_custom_command_" + strValueOf);
            if (configValue.equals("none")) {
                String configValue2 = getConfigValue(strValueOf);
                if (!configValue2.equals("none")) {
                    if (configValue2.equals("openapp")) {
                        FunctionManager.OpenApp(iNmGetCurrentKeycode);
                        keyboardJniStopInputAndCommitPinyin();
                    } else {
                        FunctionManager.handleAction(configValue2);
                        if (!FunctionManager.isCopyAction(configValue2)) {
                            keyboardJniStopInputAndCommitPinyin();
                        }
                    }
                }
            } else {
                FunctionManager.executeCustomCommand(configValue, iNmGetCurrentKeycode);
                keyboardJniStopInputAndCommitPinyin();
            }
        }
        mSwipeProcessed = false;
        nmResetCurrentKeycode();
    }

    public static boolean hasCustomKeyboardWallpaper() {
        try {
            if (!getConfigValue("custom_keyboard_bg").equals("true")) {
                return false;
            }
            if (getWallpaperVideoPath() != null) {
                return true;
            }
            return new File(getWallpaperFilePath()).exists();
        } catch (Throwable th) {
            return false;
        }
    }

    private static String hexAlpha(int i, int i2) {
        return String.format("#%08X", Integer.valueOf((i & 16777215) | ((i2 & 255) << 24)));
    }

    public static boolean isBlurEnabled() {
        if (getConfigValue("blur_enabled").equals("true")) {
            return true;
        }
        return hasCustomKeyboardWallpaper();
    }

    public static boolean isVoicePolishActive() {
        if (!isVoicePolishOn()) {
            return false;
        }
        String configValue = getConfigValue("ai_voice_prompt");
        return (configValue.equals("none") || configValue.isEmpty()) ? false : true;
    }

    public static boolean isVoicePolishOn() {
        return getConfigValue("ai_voice_polish").equals("true");
    }

    private static void keyboardJniStopInputAndCommitPinyin() {
        KeyboardJni.getKeyboardJni().stopInputAndCommitPinyin();
    }

    public static void loadConfigToMemory() throws NumberFormatException {
        int i;
        keyCache.clear();
        SharedPreferences swipePreferences = getSwipePreferences();
        if (swipePreferences.getString("initialized", "false").equals("false")) {
            SharedPreferences.Editor editorEdit = swipePreferences.edit();
            editorEdit.putString("52", "copyall");
            editorEdit.putString("53", "cutall");
            editorEdit.putString("54", "paste");
            editorEdit.putString("69", "paste");
            editorEdit.putString("73", "parastart");
            editorEdit.putString("79", "paraend");
            editorEdit.putString("82", "selectall");
            editorEdit.putString("84", "cut");
            editorEdit.putString("87", "copy");
            editorEdit.putString("show_swipe_label", "true");
            editorEdit.putString("swipe_label_size", "25");
            editorEdit.putString("swipe_label_color_light", "#C33D3D3D");
            editorEdit.putString("swipe_label_color_dark", "#63FFFFFF");
            editorEdit.putString("swipe_open_app_mode_67", "auto");
            editorEdit.putString("swipe_open_app_mode_69", "auto");
            editorEdit.putString("swipe_open_app_mode_73", "auto");
            editorEdit.putString("swipe_open_app_mode_79", "auto");
            editorEdit.putString("swipe_open_app_mode_82", "auto");
            editorEdit.putString("swipe_open_app_mode_84", "auto");
            editorEdit.putString("swipe_open_app_mode_86", "auto");
            editorEdit.putString("swipe_open_app_mode_87", "auto");
            editorEdit.putString("swipe_open_app_mode_88", "auto");
            editorEdit.putString("initialized", "true");
            editorEdit.commit();
        }
        nmSetEnglishSingleCharMode(swipePreferences.getString("english_single_char_mode", "false").equals("true"));
        try {
            i = Integer.parseInt(swipePreferences.getString("clipboard_count_limit", "2000"));
        } catch (Exception e) {
            i = 500;
        }
        nmSetClipboardCountLimit(i);
        for (Map.Entry<String, ?> entry : swipePreferences.getAll().entrySet()) {
            Object value = entry.getValue();
            if (value instanceof String) {
                keyCache.put(entry.getKey(), (String) value);
            }
        }
        parseHandwritingColorConfig();
        applySkinColorOverrides();
        pushConfigToNative();
    }

    public static String monetRestyleToggle(String str) {
        return (str == null || !str.equals("dark")) ? "dark" : "";
    }

    private static int nmGetCurrentKeycode() {
        if (nmReady()) {
            return NativeManager.getCurrentKeycode();
        }
        return 0;
    }

    private static boolean nmReady() {
        return ProcUtil.isMainProcess();
    }

    private static void nmResetCurrentKeycode() {
        if (nmReady()) {
            NativeManager.resetCurrentKeycode();
        }
    }

    private static void nmSetClipboardCountLimit(int i) {
        if (nmReady()) {
            NativeManager.setClipboardCountLimit(i);
        }
    }

    private static void nmSetColorOverride(String str, int i, int i2) {
        if (nmReady()) {
            NativeManager.setColorOverride(str, i, i2);
        }
    }

    private static void nmSetConfigCache(String str, String str2) {
        if (nmReady()) {
            NativeManager.setConfigCache(str, str2);
        }
    }

    private static void nmSetEnglishSingleCharMode(boolean z) {
        if (nmReady()) {
            NativeManager.setEnglishSingleCharMode(z);
        }
    }

    private static void nmSetSwipeInProgress(boolean z) {
        if (nmReady()) {
            NativeManager.setSwipeInProgress(z);
        }
    }

    public static void parseHandwritingColorConfig() {
        HashMap<Integer, Integer> map = handwritingColorCacheLight;
        HashMap<Integer, Integer> map2 = handwritingColorCacheDark;
        map.clear();
        map2.clear();
        Context contextAppContext = appContext();
        Resources resources = contextAppContext.getResources();
        String packageName = contextAppContext.getPackageName();
        applyHandwritingColor(map, map2, resources, packageName, "ime_key_blue_clickable_bg_color");
        applyHandwritingColor(map, map2, resources, packageName, "ime_key_blue_clickable_press_bg_color");
        applyHandwritingColor(map, map2, resources, packageName, "ime_key_gray_clickable_bg_color");
        applyHandwritingColor(map, map2, resources, packageName, "ime_key_gray_clickable_press_bg_color");
        applyHandwritingColor(map, map2, resources, packageName, "ime_key_normal_bg_color");
        applyHandwritingColor(map, map2, resources, packageName, "ime_key_normal_press_bg_color");
        applyHandwritingColor(map, map2, resources, packageName, "ime_key_shadow_color");
    }

    public static void pushConfigToNative() {
        for (Map.Entry<String, String> entry : keyCache.entrySet()) {
            nmSetConfigCache(entry.getKey(), entry.getValue());
        }
    }

    public static String readColorConf() throws IOException {
        File file = new File(appContext().getFilesDir(), "skin_color_overrides.conf");
        if (!file.exists()) {
            return "none";
        }
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
            StringBuilder sb = new StringBuilder();
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    bufferedReader.close();
                    return sb.toString();
                }
                sb.append(line).append("\n");
            }
        } catch (Exception e) {
            return "none";
        }
    }

    public static String resolveMonetColor(String str) {
        if (str == null || !str.startsWith("monet:") || Build.VERSION.SDK_INT < 31) {
            return str;
        }
        try {
            String[] strArrSplit = str.split(":");
            int length = strArrSplit.length;
            if (length < 2) {
                return str;
            }
            String str2 = strArrSplit[1];
            int i = length >= 3 ? 255 & Integer.parseInt(strArrSplit[2], 16) : 255;
            Context contextAppContext = appContext();
            int identifier = contextAppContext.getResources().getIdentifier(str2, "color", "android");
            return identifier == 0 ? str : String.format("#%08X", Integer.valueOf((contextAppContext.getColor(identifier) & 16777215) | (i << 24)));
        } catch (Exception e) {
            return str;
        }
    }

    public static void saveSwipeConfig(String str, String str2) throws NumberFormatException {
        int i;
        if (str2.isEmpty()) {
            str2 = "none";
        }
        SharedPreferences.Editor editorEdit = getSwipePreferences().edit();
        if (str2.equals("none")) {
            editorEdit.remove(str);
        } else {
            editorEdit.putString(str, str2);
        }
        editorEdit.apply();
        if (str.equals("english_single_char_mode")) {
            nmSetEnglishSingleCharMode(str2.equals("true"));
        }
        if (str.equals("clipboard_count_limit")) {
            try {
                i = Integer.parseInt(str2);
            } catch (Exception e) {
                i = 500;
            }
            nmSetClipboardCountLimit(i);
        }
        updateCache(str, str2);
        if (str.startsWith("ime_key_")) {
            parseHandwritingColorConfig();
        }
    }

    private static Runnable startDownload(Runnable runnable) {
        new Thread(runnable).start();
        return runnable;
    }

    private static Integer tryParseSkinColor(String str) {
        try {
            return Integer.valueOf(Color.parseColor(resolveMonetColor(str)));
        } catch (Throwable th) {
            return null;
        }
    }

    public static void updateCache(String str, String str2) {
        keyCache.put(str, str2);
        nmSetConfigCache(str, str2);
    }

    public static void writeColorConf(String str) {
        try {
            FileWriter fileWriter = new FileWriter(new File(appContext().getFilesDir(), "skin_color_overrides.conf"));
            fileWriter.write(str);
            fileWriter.close();
        } catch (Exception e) {
        }
    }
}
