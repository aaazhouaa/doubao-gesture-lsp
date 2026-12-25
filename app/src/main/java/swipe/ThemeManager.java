package swipe;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Color;
import android.graphics.ImageDecoder;
import android.graphics.Rect;
import android.graphics.drawable.AnimatedImageDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioAttributes;
import android.media.SoundPool;
import android.os.Handler;
import android.os.Looper;
import android.util.Size;
import android.util.TypedValue;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.bytedance.android.doubaoime.ImeService;
import com.bytedance.android.doubaoime.KeyboardJni;
import com.bytedance.android.input.basic.IAppGlobals;
import com.bytedance.android.input.keyboard.ClipboardHistory.ClipboardHistoryItemAdapter;
import com.bytedance.android.input.keyboard.ClipboardHistory.ClipboardHistoryView;
import com.bytedance.android.input.keyboard.InputView;
import com.bytedance.android.input.keyboard.KeyboardView;
import com.bytedance.android.input.keyboard.UserInteractiveManagerNext;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;
import com.bytedance.android.input.keyboard.clipboardcommonphrase.ClipboardCommonPhraseContainer;
import com.bytedance.android.input.keyboard.commonphrase.CommonPhraseItemAdapter;
import com.bytedance.android.input.keyboard.commonphrase.CommonPhraseView;
import java.io.File;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;

/* Decompiled from the original swipe.dex. */
public class ThemeManager {
    private static Drawable LOGO_CACHE = null;
    private static String LOGO_CACHE_KEY = null;
    private static final int MAX_LOGO_DIM = 256;
    private static ThemeManager instance;
    public static boolean isHandwriteBeforeMenu;
    public static boolean isHandwriteHiddenByMoreCand;
    public static boolean isMainMenuOpen;
    public static boolean mClipboardCandidateVisible;
    public static boolean wordSegActive;
    public static FrameLayout wordSegToolbar;
    public static HashMap<String, Rect> sKeyRects = new HashMap<>();
    public static HashSet sActiveGlowRects = new HashSet();
    public static int sActiveGlowCount = 0;
    public static HashMap<Integer, Rect> sFiconRects = new HashMap<>();
    public static final HashMap sDrawRects = new HashMap();
    public static final HashMap sBorderRects = new HashMap();
    private static SoundPool soundPool = new SoundPool.Builder().setMaxStreams(5).setAudioAttributes(new AudioAttributes.Builder().setUsage(3).setContentType(1).build()).build();
    private static ConcurrentHashMap soundMap = new ConcurrentHashMap();

    static {
        loadCustomSounds(IAppGlobals.a.getContext());
    }

    public static void applyLogo(ImageView imageView) {
        Drawable drawable;
        try {
            String logoFilePath = SwipeManager.getLogoFilePath();
            File file = new File(logoFilePath);
            if (file.exists()) {
                String str = logoFilePath + ":" + file.length() + ":" + file.lastModified();
                if (!str.equals(LOGO_CACHE_KEY) || LOGO_CACHE == null) {
                    Drawable drawableDecodeDrawable = ImageDecoder.decodeDrawable(ImageDecoder.createSource(file), new ImageDecoder.OnHeaderDecodedListener() { // from class: swipe.ThemeManager.0
                        @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
                        public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
                            ThemeManager.lambda$applyLogo$0(imageDecoder, imageInfo, source);
                        }
                    });
                    if (drawableDecodeDrawable == null) {
                        return;
                    }
                    LOGO_CACHE_KEY = str;
                    LOGO_CACHE = drawableDecodeDrawable;
                    drawable = drawableDecodeDrawable;
                } else {
                    drawable = LOGO_CACHE;
                }
                imageView.setImageDrawable(drawable);
                if (drawable instanceof AnimatedImageDrawable) {
                    ((AnimatedImageDrawable) drawable).start();
                }
                imageView.setBackground(null);
                imageView.setPadding(0, 0, 0, 0);
            }
        } catch (Throwable th) {
        }
    }

    private static ArrayList bucket(HashMap map) {
        Integer numValueOf = Integer.valueOf(KeyboardJni.getKeyboardJni().getCurrentKbdType());
        ArrayList arrayList = (ArrayList) map.get(numValueOf);
        if (arrayList != null) {
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList();
        map.put(numValueOf, arrayList2);
        return arrayList2;
    }

    public static Drawable buildFusiyinBubbleBg(Context context) {
        int fusiyinBubbleBgColor = getFusiyinBubbleBgColor();
        float fApplyDimension = TypedValue.applyDimension(1, 8.0f, context.getResources().getDisplayMetrics());
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setColor(fusiyinBubbleBgColor);
        gradientDrawable.setCornerRadius(fApplyDimension);
        return gradientDrawable;
    }

    public static void closeClipboardPanel(ClipboardHistoryItemAdapter clipboardHistoryItemAdapter) {
        ClipboardHistoryView clipboardHistoryView;
        InputViewRoot inputViewRoot;
        if (SwipeManager.getConfigValue("clipboard_auto_close").equals("true") && (clipboardHistoryView = clipboardHistoryItemAdapter.b) != null) {
            ClipboardCommonPhraseContainer parent = (ClipboardCommonPhraseContainer) clipboardHistoryView.getParent();
            if ((parent instanceof ClipboardCommonPhraseContainer) && (inputViewRoot = parent.a) != null) {
                LSHook.ivrShowClipboardHistory(inputViewRoot, false);
            }
        }
    }

    public static void closeCommonPhrasePanel(CommonPhraseItemAdapter commonPhraseItemAdapter) {
        CommonPhraseView commonPhraseView;
        InputViewRoot inputViewRoot;
        if (SwipeManager.getConfigValue("common_phrase_auto_close").equals("true") && (commonPhraseView = commonPhraseItemAdapter.b) != null) {
            ClipboardCommonPhraseContainer parent = (ClipboardCommonPhraseContainer) commonPhraseView.getParent();
            if ((parent instanceof ClipboardCommonPhraseContainer) && (inputViewRoot = parent.a) != null) {
                LSHook.ivrShowClipboardHistory(inputViewRoot, false);
            }
        }
    }

    private static String currentOwner(CommonPhraseItemAdapter commonPhraseItemAdapter) {
        Object objInvoke = null;
        try {
            Method declaredMethod = Class.forName("com.bytedance.android.input.keyboard.commonphrase.f$b").getDeclaredMethod("a", new Class[0]);
            declaredMethod.setAccessible(true);
            objInvoke = declaredMethod.invoke(null, new Object[0]);
        } catch (Throwable th) {
            Log.w("ThemeManager", "[cp.top] 取 owner 失败", th);
        }
        if (objInvoke == null) {
            Log.w("ThemeManager", "[cp.top] f$b.a() 返回 null");
            return null;
        }
        Object objInvoke2;
        try {
            Method declaredMethod2 = objInvoke.getClass().getDeclaredMethod("r", new Class[0]);
            declaredMethod2.setAccessible(true);
            objInvoke2 = declaredMethod2.invoke(objInvoke, new Object[0]);
        } catch (Throwable th) {
            Log.w("ThemeManager", "[cp.top] f.r() 调用失败", th);
            return null;
        }
        if (objInvoke2 == null) {
            Log.w("ThemeManager", "[cp.top] f.r() 返回 null");
            return null;
        }
        Object appField = LSHook.getAppField(objInvoke2, "a");
        if ((appField instanceof String) && !((String) appField).isEmpty()) {
            return (String) appField;
        }
        Log.w("ThemeManager", "[cp.top] l1$a.a 不是非空 String: " + appField);
        return null;
    }

    public static void drawSwipeLabel(KeyboardView keyboardView, String str, Rect rect) throws NumberFormatException {
        String swipeLabel = getSwipeLabelForKeyText(str, rect);
        if (swipeLabel == null || str == null) {
            return;
        }
        KeyboardJni.getKeyboardJni().getCurrentKbdType();
        Rect keyRect = findKeyRect(rect.centerX(), rect.centerY());
        if (keyRect == null) {
            return;
        }
        int dx = keyRect.left - rect.left;
        if (Math.abs(dx) > 2) {
            return;
        }
        int dy = keyRect.top - rect.top;
        if (Math.abs(dy) > 2) {
            return;
        }
        int keyHeight = keyRect.bottom - keyRect.top;
        if (keyHeight > 0 && (rect.bottom - rect.top < keyHeight * 6 / 10
                || rect.right - rect.left < (keyRect.right - keyRect.left) * 6 / 10)) {
            return;
        }
        Rect labelRect = new Rect(rect);
        labelRect.top = rect.top + (rect.bottom - rect.top) / 3 * 2;

        int offsetX = 0;
        String configValue = SwipeManager.getConfigValue("swipe_label_offset_x");
        if (configValue != null && !configValue.equals("none")) {
            try {
                offsetX = Integer.parseInt(configValue);
            } catch (NumberFormatException ignored) {
            }
        }
        labelRect.left += offsetX;
        labelRect.right += offsetX;
        int keycode = getKeycodeForKeyText(str);
        if (keycode != 0) {
            String perKey = SwipeManager.getConfigValue("swipe_label_offset_x_" + keycode);
            if (!perKey.equals("none") && !perKey.isEmpty()) {
                try {
                    int perKeyOffset = Integer.parseInt(perKey);
                    labelRect.left += perKeyOffset;
                    labelRect.right += perKeyOffset;
                } catch (NumberFormatException ignored) {
                }
            }
        }

        int offsetY = 0;
        configValue = SwipeManager.getConfigValue("swipe_label_offset_y");
        if (configValue != null && !configValue.equals("none")) {
            try {
                offsetY = Integer.parseInt(configValue);
            } catch (NumberFormatException ignored) {
            }
        }
        labelRect.top += offsetY;
        labelRect.bottom += offsetY;
        keycode = getKeycodeForKeyText(str);
        if (keycode != 0) {
            String perKey = SwipeManager.getConfigValue("swipe_label_offset_y_" + keycode);
            if (!perKey.equals("none") && !perKey.isEmpty()) {
                try {
                    int perKeyOffset = Integer.parseInt(perKey);
                    labelRect.top += perKeyOffset;
                    labelRect.bottom += perKeyOffset;
                } catch (NumberFormatException ignored) {
                }
            }
        }

        int textSize;
        try {
            textSize = Integer.parseInt(SwipeManager.getConfigValue("swipe_label_size"));
        } catch (Exception e) {
            textSize = 25;
        }
        keycode = getKeycodeForKeyText(str);
        if (keycode != 0) {
            String perKey = SwipeManager.getConfigValue("swipe_label_size_" + keycode);
            if (!perKey.equals("none") && !perKey.isEmpty()) {
                try {
                    int perKeySize = Integer.parseInt(perKey);
                    if (perKeySize > 0) {
                        textSize = perKeySize;
                    }
                } catch (NumberFormatException ignored) {
                }
            }
        }

        int color;
        String colorKey;
        if (isDarkMode()) {
            color = 0x63FFFFFF;
            colorKey = "swipe_label_color_dark";
        } else {
            color = 0xC33D3D3D;
            colorKey = "swipe_label_color_light";
        }
        configValue = SwipeManager.getConfigValue(colorKey);
        if (configValue != null) {
            try {
                color = Color.parseColor(configValue);
            } catch (IllegalArgumentException ignored) {
            }
        }
        String perKeyColor = SwipeManager.getConfigValue(
                (!isDarkMode() ? "swipe_label_color_light_" : "swipe_label_color_dark_")
                        + getKeycodeForKeyText(str));
        if (!perKeyColor.equals("none") && !perKeyColor.isEmpty()) {
            try {
                color = Color.parseColor(perKeyColor);
            } catch (IllegalArgumentException ignored) {
            }
        }
        keyboardView.drawText(swipeLabel, null, textSize, 37, color, false, 0.0f, 0.0f, labelRect, true);
    }

    public static Rect findKeyRect(int i, int i2) {
        int currentKbdType = KeyboardJni.getKeyboardJni().getCurrentKbdType();
        String str = Integer.toString(currentKbdType) + "_";
        for (Map.Entry entry : sKeyRects.entrySet()) {
            if (((String) entry.getKey()).startsWith(str)) {
                Rect rect = (Rect) entry.getValue();
                if (rect.contains(i, i2)) {
                    return rect;
                }
            }
        }
        ArrayList arrayList = (ArrayList) sDrawRects.get(Integer.valueOf(currentKbdType));
        if (arrayList == null) {
            return null;
        }
        int size = arrayList.size();
        for (int i3 = 0; i3 < size; i3++) {
            Rect rect2 = (Rect) arrayList.get(i3);
            if (rect2.contains(i, i2)) {
                return rect2;
            }
        }
        return null;
    }

    public static List findNeighborRects(Rect rect, String str) {
        ArrayList arrayList = new ArrayList();
        int i = (rect.left + rect.right) / 2;
        int i2 = (rect.top + rect.bottom) / 2;
        int i3 = rect.right - rect.left;
        int i4 = rect.bottom - rect.top;
        if (i3 <= i4) {
            i3 = i4;
        }
        int i5 = (i3 * 3) / 2;
        for (Map.Entry entry : sKeyRects.entrySet()) {
            if (((String) entry.getKey()).startsWith(str)) {
                Rect rect2 = (Rect) entry.getValue();
                if (rect2.equals(rect)) {
                    continue;
                } else {
                    int i6 = ((rect2.left + rect2.right) / 2) - i;
                    if (i6 < 0) {
                        i6 = -i6;
                    }
                    int i7 = ((rect2.top + rect2.bottom) / 2) - i2;
                    if (i7 < 0) {
                        i7 = -i7;
                    }
                    if (i6 + i7 >= i5) {
                        continue;
                    } else {
                        if (arrayList.size() >= 3) {
                            break;
                        }
                        arrayList.add(rect2);
                    }
                }
            }
        }
        return arrayList;
    }

    private static String firstIdInGroup(CommonPhraseItemAdapter commonPhraseItemAdapter, String str, boolean z) {
        Object appField = null;
        try {
            appField = LSHook.getAppField(commonPhraseItemAdapter, "a");
        } catch (Throwable th) {
            Log.w("ThemeManager", "[cp.top] firstIdInGroup 失败", th);
        }
        if (!(appField instanceof List)) {
            return null;
        }
        for (Object obj : (List) appField) {
            if (obj != null) {
                Object appField2 = LSHook.getAppField(obj, "c");
                Object appField3 = LSHook.getAppField(obj, "d");
                if ((appField2 instanceof String) && !((String) appField2).isEmpty() && Boolean.TRUE.equals(appField3) == z) {
                    String str2 = (String) appField2;
                    if (str2.equals(str)) {
                        return null;
                    }
                    return str2;
                }
            }
        }
        return null;
    }

    public static void forceToolbarIconBgAlpha50() {
        String[] strArr = {"toolbar_icon_bg_light", "toolbar_icon_bg_dark"};
        for (int i = 0; i < 2; i++) {
            String str = strArr[i];
            try {
                String configValue = SwipeManager.getConfigValue(str);
                String str2 = "#" + String.format("%08X", Integer.valueOf((configValue == null || configValue.isEmpty() || configValue.equals("none")) ? -2130706433 : (Color.parseColor(configValue) & 16777215) | Integer.MIN_VALUE));
                if (!str2.equalsIgnoreCase(configValue)) {
                    SwipeManager.saveSwipeConfig(str, str2);
                }
            } catch (Throwable th) {
            }
        }
    }

    public static int getColorByConfig(String str, int i, int i2) {
        if (isDarkMode()) {
            try {
                return Color.parseColor(SwipeManager.getConfigValue(str.concat("_dark")));
            } catch (IllegalArgumentException e) {
                return i2;
            }
        }
        try {
            return Color.parseColor(SwipeManager.getConfigValue(str));
        } catch (IllegalArgumentException e2) {
            return i;
        }
    }

    public static int getEmojiHistoryIconColor() {
        return getColorByConfig("emoji_history_icon", -16777216, -1);
    }

    public static int getEmojiSendBgColor() {
        return getColorByConfig("emoji_send_bg", -11566081, -11566081);
    }

    public static int getEmojiSendTextColor() {
        return getColorByConfig("emoji_send_text", -1, -1);
    }

    public static int getEmojiTabBgColor() {
        return getColorByConfig("emoji_tab_bg", -2897192, -13619152);
    }

    public static int getEmojiTabSelectBgColor() {
        return getColorByConfig("emoji_tab_select_bg", -394758, -12369085);
    }

    public static int getEmojiTabTextColor() {
        return getColorByConfig("emoji_tab_text", -16777216, -1);
    }

    public static int getFusiyinBubbleBgColor() {
        if (isDarkMode()) {
            try {
                return Color.parseColor(SwipeManager.getConfigValue("fusiyin_bubble_bg_dark"));
            } catch (IllegalArgumentException e) {
                return -10592674;
            }
        }
        try {
            return Color.parseColor(SwipeManager.getConfigValue("fusiyin_bubble_bg_light"));
        } catch (IllegalArgumentException e2) {
            return -1;
        }
    }

    public static ThemeManager getInstance() {
        if (instance == null) {
            instance = new ThemeManager();
        }
        return instance;
    }

    public static int getKeycodeByFiconRect(Rect rect) {
        for (Map.Entry entry : sFiconRects.entrySet()) {
            if (entry.getValue().equals(rect)) {
                return ((Integer) entry.getKey()).intValue();
            }
        }
        return 0;
    }

    public static int getKeycodeByPoint(int i, int i2) {
        String str = Integer.toString(KeyboardJni.getKeyboardJni().getCurrentKbdType()) + "_";
        for (Map.Entry entry : sKeyRects.entrySet()) {
            String str2 = (String) entry.getKey();
            if (str2.startsWith(str) && ((Rect) entry.getValue()).contains(i, i2)) {
                int iIndexOf = str2.indexOf("_");
                if (iIndexOf >= 0) {
                    return getKeycodeForKeyText(str2.substring(iIndexOf + 1));
                }
                return 0;
            }
        }
        return 0;
    }

    public static int getKeycodeByText(String str, Rect rect) {
        String str2;
        int iIndexOf;
        String strSubstring;
        int keycodeForKeyText;
        for (Map.Entry entry : sKeyRects.entrySet()) {
            Rect rect2 = (Rect) entry.getValue();
            if (rect2 != null && Rect.intersects(rect2, rect) && (iIndexOf = (str2 = (String) entry.getKey()).indexOf("_")) >= 0 && (keycodeForKeyText = getKeycodeForKeyText((strSubstring = str2.substring(iIndexOf + 1)))) != 0) {
                String configValue = SwipeManager.getConfigValue("swipe_symbol_" + keycodeForKeyText);
                if (!configValue.equals("none") && str.startsWith(configValue)) {
                    return keycodeForKeyText;
                }
                String configValue2 = SwipeManager.getConfigValue("swipe_symbol_display_" + keycodeForKeyText);
                if ((!configValue2.equals("none") && str.startsWith(configValue2)) || str.equals(strSubstring)) {
                    return keycodeForKeyText;
                }
            }
        }
        return 0;
    }

    private static int getKeycodeForKeyText(String str) {
        int length;
        if (str == null || (length = str.length()) == 0) {
            return 0;
        }
        if (length == 1) {
            char cCharAt = str.charAt(0);
            if (cCharAt >= '0' && cCharAt <= '9') {
                return cCharAt;
            }
            if (cCharAt >= 'A' && cCharAt <= 'Z') {
                return cCharAt;
            }
            if (cCharAt < 'a' || cCharAt > 'z') {
                return 0;
            }
            return cCharAt - ' ';
        }
        if (str.equals("@#")) {
            return 49;
        }
        if (str.equals("ABC")) {
            return 50;
        }
        if (str.equals("DEF")) {
            return 51;
        }
        if (str.equals("GHI")) {
            return 52;
        }
        if (str.equals("JKL")) {
            return 53;
        }
        if (str.equals("MNO")) {
            return 54;
        }
        if (str.equals("PQRS")) {
            return 55;
        }
        if (str.equals("TUV")) {
            return 56;
        }
        return str.equals("WXYZ") ? 57 : 0;
    }

    public static String getSwipeLabelForKeyText(String str, Rect rect) {
        int actionIndex;
        if (!SwipeManager.getConfigValue("show_swipe_label").equals("true")) {
            return null;
        }
        int currentKbdType = KeyboardJni.getKeyboardJni().getCurrentKbdType();
        if (isNumberBoardKbd(currentKbdType)) {
            return null;
        }
        int length = str.length();
        if (currentKbdType == 1) {
            if (length == 0 && length <= 1) {
                return null;
            }
        } else if (currentKbdType != 11 && length != 1) {
            return null;
        }
        int keycodeForKeyText = getKeycodeForKeyText(str);
        if (keycodeForKeyText == 0 && (rect == null || (keycodeForKeyText = getKeycodeByPoint(rect.centerX(), rect.centerY())) == 0)) {
            return null;
        }
        if (!SwipeManager.getConfigValue("swipe_custom_command_" + keycodeForKeyText).equals("none")) {
            String configValue = SwipeManager.getConfigValue("label_" + keycodeForKeyText);
            return !configValue.equals("none") ? configValue : "指令";
        }
        String configValue2 = SwipeManager.getConfigValue("label_" + keycodeForKeyText);
        if (!configValue2.equals("none")) {
            return configValue2;
        }
        String configValue3 = SwipeManager.getConfigValue(Integer.toString(keycodeForKeyText));
        if (configValue3.equals("none") || (actionIndex = FunctionManager.getActionIndex(configValue3)) == 0) {
            return null;
        }
        return FunctionManager.getDisplayName(actionIndex);
    }

    public static int getToolbarIconBgColor() {
        if (isDarkMode()) {
            try {
                return Color.parseColor(SwipeManager.getConfigValue("toolbar_icon_bg_dark"));
            } catch (IllegalArgumentException e) {
                return 536870911;
            }
        }
        try {
            return Color.parseColor(SwipeManager.getConfigValue("toolbar_icon_bg_light"));
        } catch (IllegalArgumentException e2) {
            return -855638017;
        }
    }

    public static boolean hasClipboardCandidate() {
        return mClipboardCandidateVisible;
    }

    private static Object invokeInstance(Object obj, String str, Object... objArr) {
        Method method;
        if (obj == null) {
            return null;
        }
        try {
            Class<?>[] clsArr = new Class[objArr.length];
            int i = 0;
            for (int i2 = 0; i2 < objArr.length; i2++) {
                clsArr[i2] = objArr[i2] == null ? Object.class : objArr[i2].getClass();
            }
            try {
                method = obj.getClass().getMethod(str, clsArr);
            } catch (NoSuchMethodException e) {
                Method[] methods = obj.getClass().getMethods();
                int length = methods.length;
                while (true) {
                    if (i >= length) {
                        method = null;
                        break;
                    }
                    Method method2 = methods[i];
                    if (method2.getName().equals(str) && method2.getParameterTypes().length == objArr.length) {
                        method = method2;
                        break;
                    }
                    i++;
                }
            }
            if (method == null) {
                Log.e("ThemeManager", "[invoke] 找不到 " + str + "/" + objArr.length);
                return null;
            }
            method.setAccessible(true);
            return method.invoke(obj, objArr);
        } catch (Throwable th) {
            Log.e("ThemeManager", "[invoke] " + str + " 失败", th);
            return null;
        }
    }

    public static boolean isContainerRect(Rect rect) {
        ArrayList arrayList;
        if (rect == null || (arrayList = (ArrayList) sBorderRects.get(Integer.valueOf(KeyboardJni.getKeyboardJni().getCurrentKbdType()))) == null) {
            return false;
        }
        int size = arrayList.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            Rect rect2 = (Rect) arrayList.get(i2);
            if (!(rect2.left == rect.left && rect2.top == rect.top && rect2.right == rect.right && rect2.bottom == rect.bottom) && rect.contains(rect2.centerX(), rect2.centerY()) && (i = i + 1) >= 2) {
                return true;
            }
        }
        return false;
    }

    public static boolean isDarkMode() {
        return IAppGlobals.a.y();
    }

    public static boolean isNumberBoard() {
        return isNumberBoardKbd(KeyboardJni.getKeyboardJni().getCurrentKbdType());
    }

    public static boolean isNumberBoardKbd(int i) {
        return i == 5 || i == 8 || i == 9 || i == 10;
    }

    private static boolean isPinned(CommonPhraseItemAdapter commonPhraseItemAdapter, String str) {
        Object appField = null;
        try {
            appField = LSHook.getAppField(commonPhraseItemAdapter, "a");
        } catch (Throwable th) {
            Log.w("ThemeManager", "[cp.top] isPinned 失败", th);
        }
        if (!(appField instanceof List)) {
            return false;
        }
        for (Object obj : (List) appField) {
            if (obj != null && str.equals(LSHook.getAppField(obj, "c"))) {
                return Boolean.TRUE.equals(LSHook.getAppField(obj, "d"));
            }
        }
        return false;
    }

    static /* synthetic */ void lambda$applyLogo$0(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        Size size = imageInfo.getSize();
        int iMax = Math.max(size.getWidth(), size.getHeight());
        if (iMax > MAX_LOGO_DIM) {
            double d = 256.0d / iMax;
            imageDecoder.setTargetSize(Math.max(1, (int) Math.round(size.getWidth() * d)), Math.max(1, (int) Math.round(size.getHeight() * d)));
        }
    }

    public static void loadCustomSounds(Context context) {
        int iLoad;
        soundMap.clear();
        for (int i = 1; i <= 4; i++) {
            File file = new File(SwipeManager.getSoundFilePath(i));
            if (file.exists() && (iLoad = soundPool.load(file.getAbsolutePath(), 1)) > 0) {
                soundMap.put(Integer.valueOf(i), Integer.valueOf(iLoad));
            }
        }
    }

    public static void moveClipboardToTop(ClipboardHistoryItemAdapter.ItemHolder itemHolder, ClipboardHistoryItemAdapter clipboardHistoryItemAdapter) {
        if (SwipeManager.getConfigValue("clipboard_move_to_top").equals("true")) {
            try {
                Object appField = LSHook.getAppField(itemHolder, "u");
                if (appField == null) {
                    return;
                }
                Object appField2 = LSHook.getAppField(appField, "a");
                Object appField3 = LSHook.getAppField(appField, "b");
                if ((appField2 instanceof String) && (appField3 instanceof String)) {
                    String str = (String) appField2;
                    String str2 = (String) appField3;
                    if (!str.isEmpty() && !str2.isEmpty()) {
                        if (!NativeManager.clipEngineDelete(str)) {
                            Log.e("ThemeManager", "[clip.top] 删除失败 id=" + str);
                            return;
                        }
                        if (NativeManager.clipEngineInsert(str2) != null) {
                            Log.i("ThemeManager", "[clip.top] 已置顶（删除+重插）len=" + str2.length());
                        }
                        refreshClipboardList(clipboardHistoryItemAdapter, str);
                    }
                }
            } catch (Throwable th) {
                Log.e("ThemeManager", "[clip.top] 置顶失败", th);
            }
        }
    }

    public static void moveCommonPhraseToTop(CommonPhraseItemAdapter.ItemHolder itemHolder, CommonPhraseItemAdapter commonPhraseItemAdapter) {
        if (!SwipeManager.getConfigValue("common_phrase_move_to_top").equals("true")) {
            return;
        }
        try {
            String phrase = null;
            String input = null;
            int position = itemHolder.getAdapterPosition();
            if (position >= 0) {
                Object listObj = LSHook.getAppField(commonPhraseItemAdapter, "a");
                if (listObj instanceof List) {
                    List list = (List) listObj;
                    if (position < list.size()) {
                        Object item = list.get(position);
                        if (item != null) {
                            Object phraseField = LSHook.getAppField(item, "b");
                            Object inputField = LSHook.getAppField(item, "a");
                            if ((phraseField instanceof String) && (inputField instanceof String)) {
                                phrase = (String) phraseField;
                                input = (String) inputField;
                            }
                        }
                    }
                }
            }
            if (phrase == null || input == null) {
                Object holder = LSHook.getAppField(itemHolder, "i");
                if (holder == null) {
                    return;
                }
                Object inputField = LSHook.getAppField(holder, "b");
                Object phraseField = LSHook.getAppField(holder, "c");
                if (!(inputField instanceof String) || !(phraseField instanceof String)) {
                    return;
                }
                input = (String) inputField;
                phrase = (String) phraseField;
                if (input.isEmpty() || phrase.isEmpty()) {
                    Log.w("ThemeManager", "[cp.top] 该条只有 recordId，无法按词条置顶");
                    return;
                }
            }
            Object keyboardJni = LSHook.callAppStaticR("com.bytedance.android.doubaoime.KeyboardJni", "getKeyboardJni");
            if (keyboardJni == null) {
                return;
            }
            String recordId = recordIdOf(commonPhraseItemAdapter, phrase, input);
            if (recordId == null) {
                Log.w("ThemeManager", "[cp.top] 找不到该条的 recordId，放弃");
                return;
            }
            boolean pinned = isPinned(commonPhraseItemAdapter, recordId);
            String nextId = firstIdInGroup(commonPhraseItemAdapter, recordId, pinned);
            if (nextId == null) {
                Log.i("ThemeManager", "[cp.top] 同组内没有其它条目，跳过（pinned=" + pinned + "）");
                return;
            }
            String owner = currentOwner(commonPhraseItemAdapter);
            if (owner == null) {
                Log.w("ThemeManager", "[cp.top] 拿不到 owner（adapter.b.a / 反射都失败），放弃");
                return;
            }
            Object result = invokeInstance(keyboardJni, "moveCommonPhraseRecord", owner, recordId, Boolean.valueOf(pinned), "", nextId);
            if (result instanceof Integer) {
                Log.i("ThemeManager", "[cp.top] moveCommonPhraseRecord -> " + result + " (owner=" + owner + " moved=" + recordId + " next=" + nextId + " pinned=" + pinned + " input=" + input + " phrase=" + phrase + ")");
            }
            invokeInstance(keyboardJni, "saveCommonPhraseToDict", new Object[0]);
            refreshCommonPhraseList(commonPhraseItemAdapter, phrase, input);
        } catch (Throwable th) {
            Log.e("ThemeManager", "[cp.top] 置顶失败", th);
        }
    }

    public static void playTouchEffect(View view, int i, int i2) throws NumberFormatException {
        int iHSVToColor;
        float f;
        long j;
        boolean zEquals = SwipeManager.getConfigValue("key_effect_glow").equals("true");
        boolean zEquals2 = SwipeManager.getConfigValue("touch_effect_enabled").equals("true");
        if (zEquals || zEquals2) {
            try {
                iHSVToColor = Color.parseColor(SwipeManager.getColorConfig(isDarkMode(), "key_effect_color"));
            } catch (IllegalArgumentException e) {
                iHSVToColor = -16776961;
            }
            if (SwipeManager.getConfigValue("key_effect_random_color").equals("true")) {
                iHSVToColor = Color.HSVToColor(new float[]{new Random(System.nanoTime()).nextInt(360), 1.0f, 1.0f});
            }
            try {
                f = Float.parseFloat(SwipeManager.getConfigValue("touch_effect_radius"));
            } catch (Exception e2) {
                f = 100.0f;
            }
            if (zEquals) {
                Rect rectFindKeyRect = findKeyRect(i, i2);
                if (rectFindKeyRect != null) {
                    startGlowChain(view, rectFindKeyRect, 0, iHSVToColor);
                    return;
                } else if (!zEquals2) {
                    return;
                }
            }
            KeyEffectDrawable keyEffectDrawable = new KeyEffectDrawable(i, i2, f, iHSVToColor);
            boolean zEquals3 = SwipeManager.getConfigValue("touch_effect_underlayer").equals("true");
            if (zEquals3) {
                Drawable background = view.getBackground();
                if (background instanceof KeyEffectContainerDrawable) {
                    ((KeyEffectContainerDrawable) background).addEffect(keyEffectDrawable);
                } else {
                    if (background == null) {
                        background = new ColorDrawable(0);
                    }
                    KeyEffectContainerDrawable keyEffectContainerDrawable = new KeyEffectContainerDrawable(background, view);
                    keyEffectContainerDrawable.addEffect(keyEffectDrawable);
                    view.setBackground(keyEffectContainerDrawable);
                }
            } else {
                view.getOverlay().add(keyEffectDrawable);
            }
            KeyEffectAnimListener keyEffectAnimListener = new KeyEffectAnimListener(keyEffectDrawable, view, zEquals3);
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            try {
                j = Long.parseLong(SwipeManager.getConfigValue("touch_effect_duration"));
            } catch (Exception e3) {
                j = 1000;
            }
            valueAnimatorOfFloat.setDuration(j);
            valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
            valueAnimatorOfFloat.addUpdateListener(keyEffectAnimListener);
            valueAnimatorOfFloat.addListener(keyEffectAnimListener);
            valueAnimatorOfFloat.start();
        }
    }

    public static Object[] prepareSwipeSymbol(KeyboardView keyboardView, String str, Rect rect, int i) throws NumberFormatException {
        int i2 = i;
        int keycodeByPoint = getKeycodeByPoint(rect.centerX(), rect.centerY());
        if (keycodeByPoint == 0) {
            keycodeByPoint = getKeycodeByFiconRect(rect);
        }
        if (keycodeByPoint == 0) {
            keycodeByPoint = getKeycodeByText(str, rect);
        }
        if (keycodeByPoint == 0) {
            return null;
        }
        String configValue = SwipeManager.getConfigValue("swipe_symbol_" + keycodeByPoint);
        if (!configValue.equals("none")) {
            String configValue2 = SwipeManager.getConfigValue("swipe_symbol_display_" + keycodeByPoint);
            if ((configValue2.equals("none") || !str.startsWith(configValue2)) && !str.startsWith(configValue)) {
                return null;
            }
        } else {
            if (str.length() != 1) {
                return null;
            }
            int currentKbdType = KeyboardJni.getKeyboardJni().getCurrentKbdType();
            if (currentKbdType == 1 || currentKbdType == 11) {
                char cCharAt = str.charAt(0);
                if (cCharAt < '0' || cCharAt > '9') {
                    return null;
                }
            } else {
                char cCharAt2 = str.charAt(0);
                if (cCharAt2 >= 'A' && cCharAt2 <= 'Z') {
                    return null;
                }
                if (cCharAt2 >= 'a' && cCharAt2 <= 'z') {
                    return null;
                }
            }
        }
        Object obj = sFiconRects.get(Integer.valueOf(keycodeByPoint));
        if (obj == null) {
            sFiconRects.put(Integer.valueOf(keycodeByPoint), new Rect(rect));
        } else if (!((Rect) obj).equals(rect)) {
            return null;
        }
        String configValue3 = SwipeManager.getConfigValue("swipe_symbol_offset_x_" + keycodeByPoint);
        if (!configValue3.equals("none")) {
            try {
                int i3 = Integer.parseInt(configValue3);
                rect.left += i3;
                rect.right += i3;
            } catch (NumberFormatException e) {
            }
        }
        String configValue4 = SwipeManager.getConfigValue("swipe_symbol_offset_y_" + keycodeByPoint);
        if (!configValue4.equals("none")) {
            try {
                int i4 = Integer.parseInt(configValue4);
                rect.top += i4;
                rect.bottom += i4;
            } catch (NumberFormatException e2) {
            }
        }
        String configValue5 = SwipeManager.getConfigValue(!isDarkMode() ? "swipe_symbol_color_light" : "swipe_symbol_color_dark");
        if (!configValue5.equals("none")) {
            try {
                keyboardView.mPaint.setColor(Color.parseColor(configValue5));
            } catch (IllegalArgumentException e3) {
            }
        }
        String configValue6 = SwipeManager.getConfigValue((!isDarkMode() ? "swipe_symbol_color_light_" : "swipe_symbol_color_dark_") + keycodeByPoint);
        if (!configValue6.equals("none") && !configValue6.isEmpty()) {
            try {
                keyboardView.mPaint.setColor(Color.parseColor(configValue6));
            } catch (IllegalArgumentException e4) {
            }
        }
        String configValue7 = SwipeManager.getConfigValue("swipe_symbol_size");
        if (configValue7.equals("none")) {
            i2 = i;
        } else {
            try {
                i2 = Integer.parseInt(configValue7);
                if (i2 <= 0) {
                    i2 = i;
                }
            } catch (NumberFormatException e5) {
            }
        }
        String configValue8 = SwipeManager.getConfigValue("swipe_symbol_size_" + keycodeByPoint);
        if (!configValue8.equals("none") && !configValue8.isEmpty()) {
            try {
                int i5 = Integer.parseInt(configValue8);
                if (i5 > 0) {
                    i = i5;
                }
                i2 = i;
            } catch (NumberFormatException e6) {
            }
        }
        String configValue9 = SwipeManager.getConfigValue("swipe_symbol_display_" + keycodeByPoint);
        if (configValue9.equals("none")) {
            String configValue10 = SwipeManager.getConfigValue("swipe_symbol_" + keycodeByPoint);
            if (!configValue10.equals("none")) {
                str = configValue10;
            }
        } else {
            str = configValue9;
        }
        return new Object[]{str, Integer.valueOf(i2)};
    }

    public static void recordBorderRect(Object obj, Object obj2, Object obj3, Object obj4) {
        recordRect(sBorderRects, obj, obj2, obj3, obj4);
    }

    public static void recordDrawRect(Object obj, Object obj2, Object obj3, Object obj4) {
        recordRect(sDrawRects, obj, obj2, obj3, obj4);
    }

    private static String recordIdOf(CommonPhraseItemAdapter commonPhraseItemAdapter, String str, String str2) {
        Object appField = null;
        try {
            appField = LSHook.getAppField(commonPhraseItemAdapter, "a");
        } catch (Throwable th) {
            Log.w("ThemeManager", "[cp.top] recordIdOf 失败", th);
        }
        if (!(appField instanceof List)) {
            return null;
        }
        for (Object obj : (List) appField) {
            if (obj != null) {
                Object appField2 = LSHook.getAppField(obj, "b");
                Object appField3 = LSHook.getAppField(obj, "a");
                Object appField4 = LSHook.getAppField(obj, "c");
                if (str.equals(appField2) && str2.equals(appField3) && (appField4 instanceof String)) {
                    String str3 = (String) appField4;
                    if (!str3.isEmpty()) {
                        return str3;
                    }
                }
            }
        }
        return null;
    }

    private static void recordRect(HashMap map, Object obj, Object obj2, Object obj3, Object obj4) {
        try {
            int iIntValue = ((Number) obj).intValue();
            int iIntValue2 = ((Number) obj2).intValue();
            int iIntValue3 = ((Number) obj3).intValue();
            int iIntValue4 = ((Number) obj4).intValue();
            if (iIntValue3 - iIntValue >= 16 && iIntValue4 - iIntValue2 >= 16) {
                ArrayList arrayListBucket = bucket(map);
                int size = arrayListBucket.size();
                for (int i = 0; i < size; i++) {
                    Rect rect = (Rect) arrayListBucket.get(i);
                    if (rect.left == iIntValue && rect.top == iIntValue2 && rect.right == iIntValue3 && rect.bottom == iIntValue4) {
                        return;
                    }
                }
                arrayListBucket.add(new Rect(iIntValue, iIntValue2, iIntValue3, iIntValue4));
            }
        } catch (Throwable th) {
        }
    }

    private static void refreshClipboardList(ClipboardHistoryItemAdapter clipboardHistoryItemAdapter, String str) {
        if (clipboardHistoryItemAdapter == null) {
            return;
        }
        try {
            Object appField = LSHook.getAppField(clipboardHistoryItemAdapter, "a");
            if (!(appField instanceof List)) {
                Log.w("ThemeManager", "[clip.top] 拿不到 adapter.a，跳过界面刷新");
                return;
            }
            List list = (List) appField;
            int i = 0;
            while (true) {
                if (i >= list.size()) {
                    i = -1;
                    break;
                }
                Object obj = list.get(i);
                if (obj != null && str.equals(LSHook.getAppField(obj, "a"))) {
                    break;
                }
                i++;
            }
            if (i < 0) {
                Log.i("ThemeManager", "[clip.top] 当前页找不到该条，不刷新界面");
                return;
            }
            if (i == 0) {
                return;
            }
            Object obj2 = list.get(i);
            list.remove(i);
            list.add(0, obj2);
            clipboardHistoryItemAdapter.notifyDataSetChanged();
            Log.i("ThemeManager", "[clip.top] 已刷新列表（界面实时置顶）from=" + i);
        } catch (Throwable th) {
            Log.e("ThemeManager", "[clip.top] 刷新界面失败", th);
        }
    }

    private static void refreshCommonPhraseList(CommonPhraseItemAdapter commonPhraseItemAdapter, String str, String str2) {
        if (commonPhraseItemAdapter == null) {
            return;
        }
        try {
            Object appField = LSHook.getAppField(commonPhraseItemAdapter, "a");
            if (!(appField instanceof List)) {
                Log.w("ThemeManager", "[cp.top] 拿不到 adapter.a，跳过界面刷新");
                return;
            }
            List list = (List) appField;
            int i = -1;
            int i2 = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                Object obj = list.get(i3);
                if (obj != null) {
                    Object appField2 = LSHook.getAppField(obj, "b");
                    Object appField3 = LSHook.getAppField(obj, "a");
                    if (str.equals(appField2) && str2.equals(appField3)) {
                        i2++;
                        if (i < 0) {
                            i = i3;
                        }
                    }
                }
            }
            if (i2 > 1) {
                Log.w("ThemeManager", "[cp.top] 列表里有 " + i2 + " 条相同词条（input=" + str2 + " phrase=" + str + "），说明 delete 未生效");
            }
            if (i <= 0) {
                if (i < 0) {
                    Log.i("ThemeManager", "[cp.top] 该条不在当前页，重建列表（从引擎重读）");
                    invokeInstance(commonPhraseItemAdapter.b, "d", new Object[0]);
                    return;
                }
                return;
            }
            Object obj2 = list.get(i);
            list.remove(i);
            list.add(0, obj2);
            commonPhraseItemAdapter.notifyDataSetChanged();
            Log.i("ThemeManager", "[cp.top] 已刷新列表（界面实时置顶）from=" + i);
        } catch (Throwable th) {
            Log.e("ThemeManager", "[cp.top] 刷新界面失败", th);
        }
    }

    public static void resetKeyRects() {
        sKeyRects.clear();
        sActiveGlowRects.clear();
        sActiveGlowCount = 0;
        sFiconRects.clear();
        sDrawRects.clear();
        sBorderRects.clear();
        JellyHelper.clearSlots();
    }

    public static void setClipboardCandidateVisible(boolean z) {
        mClipboardCandidateVisible = z;
        boolean z2 = !z;
        KeyboardJni.getKeyboardJni().setAssociationEnabled(z2);
        KeyboardJni.showToolbar(z2);
    }

    public static void setKeyboardVisible(boolean z) {
        InputViewRoot inputViewRoot;
        RelativeLayout relativeLayoutIvrKeyboardView;
        InputView inputView = ImeService.P;
        if (inputView == null || (inputViewRoot = inputView.d) == null || (relativeLayoutIvrKeyboardView = LSHook.ivrKeyboardView(inputViewRoot)) == null) {
            return;
        }
        if (!z) {
            relativeLayoutIvrKeyboardView.setVisibility(8);
            return;
        }
        if (LSHook.ivrAsrLongPressVisible(inputViewRoot) || wordSegToolbar != null) {
            return;
        }
        FrameLayout frameLayoutIvrClipboardPhrase = LSHook.ivrClipboardPhrase(inputViewRoot);
        if (frameLayoutIvrClipboardPhrase == null || frameLayoutIvrClipboardPhrase.getVisibility() != 0) {
            FrameLayout frameLayoutIvrEmojiLayout = LSHook.ivrEmojiLayout(inputViewRoot);
            if (frameLayoutIvrEmojiLayout == null || frameLayoutIvrEmojiLayout.getVisibility() != 0) {
                FrameLayout frameLayoutIvrLookupBoard = LSHook.ivrLookupBoard(inputViewRoot);
                if (frameLayoutIvrLookupBoard == null || frameLayoutIvrLookupBoard.getVisibility() != 0) {
                    relativeLayoutIvrKeyboardView.setVisibility(0);
                }
            }
        }
    }

    public static void startGlowChain(View view, Rect rect, int i, int i2) throws NumberFormatException {
        long j;
        int i3;
        long j2;
        if (sActiveGlowRects.contains(rect)) {
            return;
        }
        sActiveGlowRects.add(rect);
        sActiveGlowCount++;
        boolean zEquals = SwipeManager.getConfigValue("touch_effect_underlayer").equals("true");
        GlowEffectDrawable glowEffectDrawable = new GlowEffectDrawable(rect, i2);
        if (zEquals) {
            view.getOverlay().add(glowEffectDrawable);
        } else {
            Drawable background = view.getBackground();
            if (!(background instanceof KeyEffectContainerDrawable)) {
                if (background == null) {
                    background = new ColorDrawable(0);
                }
                KeyEffectContainerDrawable keyEffectContainerDrawable = new KeyEffectContainerDrawable(background, view);
                view.setBackground(keyEffectContainerDrawable);
                background = keyEffectContainerDrawable;
            }
            ((KeyEffectContainerDrawable) background).addEffect(glowEffectDrawable);
        }
        KeyEffectAnimListener keyEffectAnimListener = new KeyEffectAnimListener(glowEffectDrawable, view, zEquals, rect);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        try {
            j = Long.parseLong(SwipeManager.getConfigValue("key_effect_duration"));
        } catch (Exception e) {
            j = 500;
        }
        valueAnimatorOfFloat.setDuration(j);
        valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
        valueAnimatorOfFloat.addUpdateListener(keyEffectAnimListener);
        valueAnimatorOfFloat.addListener(keyEffectAnimListener);
        valueAnimatorOfFloat.start();
        if (SwipeManager.getConfigValue("key_effect_chain").equals("true")) {
            try {
                i3 = Integer.parseInt(SwipeManager.getConfigValue("key_effect_chain_max"));
            } catch (Exception e2) {
                i3 = 1;
            }
            if (i >= i3) {
                return;
            }
            int i4 = i + 1;
            List listFindNeighborRects = findNeighborRects(rect, Integer.toString(KeyboardJni.getKeyboardJni().getCurrentKbdType()));
            int size = listFindNeighborRects.size();
            if (size == 0) {
                return;
            }
            try {
                j2 = Long.parseLong(SwipeManager.getConfigValue("key_effect_chain_delay"));
            } catch (Exception e3) {
                j2 = 100;
            }
            Handler handler = new Handler(Looper.getMainLooper());
            for (int i5 = 0; i5 < size; i5++) {
                handler.postDelayed(new GlowChainRunnable(view, (Rect) listFindNeighborRects.get(i5), i4, i2), j2);
            }
        }
    }

    public boolean playCustomKeySound(UserInteractiveManagerNext.KeySound keySound, float f) {
        Integer num;
        if (!SwipeManager.getConfigValue("custom_sound_enabled").equals("true") || keySound == UserInteractiveManagerNext.KeySound.NONE || (num = (Integer) soundMap.get(Integer.valueOf(keySound.ordinal()))) == null) {
            return false;
        }
        soundPool.play(num.intValue(), f, f, 0, 0, 1.0f);
        return true;
    }
}
