package work.doubao.gesture.runtime;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.ByteArrayOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.zip.CRC32;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;

/** Target-process bootstrap and the small set of hooks needed on official 1.5.10. */
public final class RuntimeBootstrap {
    public static final String TARGET_PACKAGE = "com.bytedance.android.doubaoime";
    // Exported, main-process Activity.  SettingsActivityNext lives in :Setting,
    // where the full keyboard runtime must not be installed.  This tiny deep-link
    // trampoline runs in the main process; its finish() is deferred while we
    // replace its empty content with the recovered settings UI.
    public static final String SETTINGS_ACTIVITY =
            "com.bytedance.android.input.z_link.impl.ImeZLinkDeepLinkActivity";
    public static final String EXTRA_OPEN = "work.doubao.gesture.OPEN_SETTINGS";
    private static final String TAG = "DoubaoGesture";
    private static final String ENTRY_TAG = "doubao_gesture_about_entry";

    private static volatile boolean started;
    private static volatile boolean landscapeNativeLoaded;
    private static volatile ClassLoader targetLoader;
    private static volatile ClassLoader swipeLoader;
    private static volatile Context appContext;
    private static Class<?> swipeManagerClass;
    private static Class<?> lshookClass;
    private static Class<?> themeManagerClass;
    private static Class<?> functionManagerClass;
    private static Class<?> settingsUiClass;
    private static Class<?> keyboardViewClass;
    private static Class<?> aboutFragmentClass;
    private static Class<?> settingsActivityClass;
    private static Class<?> inputViewRootClass;
    private static Class<?> customToolbarClass;

    private static Method mHandleSwipe;
    private static Method mGetConfigValue;
    private static Method mPlayTouchEffect;
    private static Method mOnKeyDown;
    private static Method mDrawSwipeLabel;
    private static Method mCreateSettingsUi;
    private static Method mClearSettingsRefs;
    private static Method mToolbarAttach;
    private static Method mToolbarRebuild;
    private static Method mOnTouchEvent;
    private static Method mInvokeOriginalMethod;
    private static Method mPlayKeyClick;
    private static Method mActionIndex;
    private static Method mActionDisplayName;
    private static Method mIsDarkMode;
    private static Method mMoveSelectStepMulti;
    private static final int MOVE_BATCH_INTERVAL_MS = 45;
    private static final int MOVE_HOLD_MS = 180;
    private static final float MOVE_SPEED_REFERENCE_DP_PER_MS = 0.8f;
    private static final int MOVE_MAX_STEPS = 6;
    private static Field mThemeKeyRectsField;
    private static Map<String, Rect> mThemeKeyRects;
    private static Field mPaintField;

    private static final Map<View, TouchState> TOUCH_STATES = new WeakHashMap<>();
    private static final Map<Activity, Boolean> SETTINGS_ACTIVITIES = new WeakHashMap<>();
    private static final java.util.Set<Integer> LOGGED_SYMBOLS =
            java.util.Collections.synchronizedSet(new java.util.HashSet<>());
    private static final ThreadLocal<Boolean> DRAWING_LABEL = ThreadLocal.withInitial(() -> Boolean.FALSE);

    private RuntimeBootstrap() {
    }

    public static ClassLoader targetLoader() {
        return targetLoader;
    }

    public static void reloadSwipeConfig() {
        try {
            if (swipeManagerClass != null) {
                swipeManagerClass.getMethod("loadConfigToMemory").invoke(null);
            }
        } catch (Throwable error) {
            Bridge.logError("reload swipe config", unwrap(error));
        }
    }

    public static synchronized void start(ClassLoader loader, Context context) {
        if (started || loader == null || context == null) return;
        targetLoader = loader;
        appContext = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        Bridge.attachContext(appContext);
        if (!isMainProcess(appContext)) {
            // :Setting and other secondary processes only need the About entry.
            // Do not load the donor runtime, SoundPool, keyboard hooks or dex
            // there: SettingsActivityNext is a normal AppCompat activity and
            // must stay untouched.
            try {
                aboutFragmentClass = Class.forName(
                        "com.bytedance.android.input.fragment.settings.AboutFragment", true, loader);
                installAboutEntry();
                started = true;
                Bridge.log("secondary process bootstrap ready: " + appContext.getPackageName());
            } catch (Throwable error) {
                Bridge.logError("secondary process bootstrap failed", error);
            }
            return;
        }
        try {
            ensureLandscapeDefaults(appContext);
            swipeLoader = createSwipeLoader(loader);
            resolveRuntime();
            // Each feature is independent: a failed UI/activity hook must not
            // prevent the About entry or keyboard hooks from being installed.
            try { installDrawCapture(); } catch (Throwable e) { Bridge.logError("install draw capture", e); }
            try { installTouchHook(); } catch (Throwable e) { Bridge.logError("install touch hook", e); }
            try { installSidebarHooks(); } catch (Throwable e) { Bridge.logError("install sidebar hooks", e); }
            try { installTextEditPanelHooks(); } catch (Throwable e) { Bridge.logError("install text edit hooks", e); }
            // 2.1.8: custom key sounds were removed from the settings UI and
            // their playback hook is no longer installed.
            try { installClipboardAutoCloseHook(); } catch (Throwable e) { Bridge.logError("install clipboard auto-close hook", e); }
            try { installClipboardMoveToTopHook(); } catch (Throwable e) { Bridge.logError("install clipboard move-to-top hook", e); }
            try { installCommonPhraseRowCloseHook(); } catch (Throwable e) { Bridge.logError("install common phrase row close hook", e); }
            try { installCommonPhraseAutoCloseHook(); } catch (Throwable e) { Bridge.logError("install common phrase close hook", e); }
            try { installNumberSymbolBarGuard(); } catch (Throwable e) { Bridge.logError("install number symbol bar guard", e); }
            boolean landscapeEnabled = "true".equals(Bridge.getConfig("landscape_numeric_fullwidth"));
            if (landscapeEnabled) {
                try { installLandscapeNumericJavaHook(); } catch (Throwable e) { Bridge.logError("install landscape numeric hook", e); }
            } else {
                Bridge.log("landscape numeric full-width disabled by preference");
            }
            try { installSettingsHooks(); } catch (Throwable e) { Bridge.logError("install settings hooks", e); }
            try { installAboutEntry(); } catch (Throwable e) { Bridge.logError("install about entry", e); }
            try { installOpenSettingsRedirect(); } catch (Throwable e) { Bridge.logError("install settings redirect", e); }
            // The original donor installed ~100 reflective hooks.  The hot
            // label/symbol paths are now implemented directly above, so no
            // donor hook graph is registered in the keyboard process.
            started = true;
            Bridge.log("runtime ready: " + Bridge.diagnostics());
            if (landscapeEnabled) {
                // Load last: the swipe runtime, settings entry and About hook
                // are already installed before the native patch worker starts.
                try { loadLandscapeNative(appContext); } catch (Throwable e) { Bridge.logError("load landscape native", e); }
            }
        } catch (Throwable error) {
            Bridge.logError("runtime bootstrap failed", error);
        }
    }

    private static boolean isMainProcess(Context context) {
        try {
            String name = Application.getProcessName();
            if (name != null) return TARGET_PACKAGE.equals(name);
        } catch (Throwable ignored) {
        }
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object name = at.getMethod("currentProcessName").invoke(null);
            if (name instanceof String) return TARGET_PACKAGE.equals(name);
        } catch (Throwable ignored) {
        }
        // Older APIs: inspect /proc/self/cmdline.
        try (java.io.BufferedReader reader = new java.io.BufferedReader(
                new java.io.FileReader("/proc/self/cmdline"))) {
            String line = reader.readLine();
            if (line != null) {
                int zero = line.indexOf('\0');
                if (zero >= 0) line = line.substring(0, zero);
                return TARGET_PACKAGE.equals(line.trim());
            }
        } catch (Throwable ignored) {
        }
        return context != null && TARGET_PACKAGE.equals(context.getPackageName());
    }

    /**
     * The Android build compiles the Java {@code swipe.*} sources into a
     * standalone {@code swipe.dex} resource.  Loading that dex keeps the
     * recovered runtime isolated from the module APK class loader while the
     * {@link DualClassLoader} parent supplies official host classes.
     */
    private static ClassLoader createSwipeLoader(ClassLoader targetLoader) throws Exception {
        DualClassLoader parent = new DualClassLoader(targetLoader, RuntimeBootstrap.class.getClassLoader());
        File dex = extractRuntimeDex(appContext);
        File opt = new File(appContext.getCodeCacheDir(),
                "doubao_gesture_opt_" + dex.getName().replace('.', '_'));
        if (!opt.exists()) opt.mkdirs();
        Bridge.log("swipe runtime: " + dex.getAbsolutePath());
        return new dalvik.system.DexClassLoader(dex.getAbsolutePath(), opt.getAbsolutePath(), null, parent);
    }

    /** 1.5.10 uses the old obfuscated runtime; 1.5.11+ uses the Java-built swipe.dex. */
    private static String runtimeAssetName(Context context) {
        try {
            int versionCode = context.getPackageManager()
                    .getPackageInfo(TARGET_PACKAGE, 0).versionCode;
            if (versionCode < 100511012) return "swipe_1_5_10.dex";
        } catch (Throwable ignored) {
        }
        return "swipe.dex";
    }

    private static File extractRuntimeDex(Context context) throws Exception {
        String runtimeAsset = runtimeAssetName(context);
        InputStream in = RuntimeBootstrap.class.getClassLoader().getResourceAsStream(runtimeAsset);
        if (in == null) {
            throw new IllegalStateException("bundled " + runtimeAsset + " resource missing");
        }
        byte[] bytes;
        try (InputStream source = in; ByteArrayOutputStream buffer = new ByteArrayOutputStream()) {
            byte[] chunk = new byte[16384];
            int n;
            while ((n = source.read(chunk)) > 0) buffer.write(chunk, 0, n);
            bytes = buffer.toByteArray();
        }
        if (bytes.length < 100000) throw new IllegalStateException("bundled " + runtimeAsset + " is truncated");
        CRC32 crc = new CRC32();
        crc.update(bytes);
        // Content-addressed cache: every rebuilt runtime dex gets a new file
        // name and optimized-code directory.  The old fixed RUNTIME_VERSION
        // name caused upgraded modules to keep executing the first dex forever.
        String tag = Long.toHexString(crc.getValue()) + "_" + bytes.length;
        File out = new File(context.getCodeCacheDir(), "doubao_gesture_runtime_" + tag + ".dex");
        if (out.exists() && out.length() == bytes.length && !out.canWrite()) {
            return out;
        }
        File tmp = new File(out.getAbsolutePath() + ".tmp");
        try (FileOutputStream target = new FileOutputStream(tmp)) {
            target.write(bytes);
            target.getFD().sync();
        }
        if (out.exists()) {
            out.setWritable(true);
            if (!out.delete()) throw new IllegalStateException("cannot replace cached runtime dex");
        }
        if (!tmp.renameTo(out)) {
            throw new IllegalStateException("cannot install runtime dex");
        }
        out.setReadOnly();
        return out;
    }

    private static void resolveRuntime() throws Exception {
        swipeManagerClass = Class.forName("swipe.SwipeManager", true, swipeLoader);
        lshookClass = Class.forName("swipe.LSHook", true, swipeLoader);
        themeManagerClass = Class.forName("swipe.ThemeManager", true, swipeLoader);
        functionManagerClass = Class.forName("swipe.FunctionManager", true, swipeLoader);
        settingsUiClass = Class.forName("swipe.SwipeSettingsUI", true, swipeLoader);
        keyboardViewClass = Class.forName("com.bytedance.android.input.keyboard.KeyboardView",
                true, targetLoader);
        aboutFragmentClass = Class.forName("com.bytedance.android.input.fragment.settings.AboutFragment",
                true, targetLoader);
        settingsActivityClass = Class.forName(SETTINGS_ACTIVITY, true, targetLoader);
        inputViewRootClass = Class.forName(
                "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot", true, targetLoader);
        customToolbarClass = Class.forName("swipe.CustomToolbar", true, swipeLoader);

        mHandleSwipe = swipeManagerClass.getMethod("handleSwipe", int.class, int.class, int.class);
        mGetConfigValue = swipeManagerClass.getMethod("getConfigValue", String.class);
        try {
            mActionIndex = functionManagerClass.getMethod("getActionIndex", String.class);
            mActionDisplayName = functionManagerClass.getMethod("getDisplayName", int.class);
        } catch (Throwable ignored) {
            mActionIndex = null;
            mActionDisplayName = null;
        }
        try {
            mIsDarkMode = themeManagerClass.getMethod("isDarkMode");
        } catch (Throwable ignored) {
            mIsDarkMode = null;
        }
        try {
            Class<?> overlayCls = Class.forName("swipe.MoveSelectOverlay", true, swipeLoader);
            mMoveSelectStepMulti = overlayCls.getMethod("MoveSelectStep", int.class, int.class);
        } catch (Throwable ignored) {
            mMoveSelectStepMulti = null;
        }
        try {
            Class<?> jniClass = Class.forName("com.bytedance.android.doubaoime.KeyboardJni", true, targetLoader);
            mPlayKeyClick = jniClass.getMethod("PlayKeyClick", int.class, int.class);
        } catch (Throwable ignored) {
            mPlayKeyClick = null;
        }
        mPlayTouchEffect = themeManagerClass.getMethod("playTouchEffect", View.class, int.class, int.class);
        mDrawSwipeLabel = themeManagerClass.getMethod("drawSwipeLabel", keyboardViewClass,
                String.class, Rect.class);
        Class<?> jelly = Class.forName("swipe.JellyHelper", true, swipeLoader);
        mOnKeyDown = jelly.getMethod("onKeyDown", View.class, int.class, int.class);
        mCreateSettingsUi = settingsUiClass.getMethod("createSettingsUI", Activity.class);
        mClearSettingsRefs = settingsUiClass.getMethod("clearStaticRefs");
        mThemeKeyRectsField = themeManagerClass.getField("sKeyRects");
        Object keyMapObject = mThemeKeyRectsField.get(null);
        if (keyMapObject instanceof Map) {
            @SuppressWarnings("unchecked")
            Map<String, Rect> keyMap = (Map<String, Rect>) keyMapObject;
            mThemeKeyRects = keyMap;
        }
        try {
            mPaintField = keyboardViewClass.getField("mPaint");
        } catch (Throwable ignored) {
        }
        mToolbarAttach = customToolbarClass.getMethod("attach", inputViewRootClass);
        mToolbarRebuild = customToolbarClass.getMethod("rebuild", inputViewRootClass);
        // Touch static initializer also loads defaults and populates the native cache.
        swipeManagerClass.getMethod("loadConfigToMemory").invoke(null);
    }

    // ---------------------------------------------------------------------
    // Draw capture + original ThemeManager key rectangles
    // ---------------------------------------------------------------------
    public static void publishThemeKey(int kbdType, String caption, Rect rect) {
        try {
            if (mThemeKeyRects == null) return;
            mThemeKeyRects.put(kbdType + "_" + caption, new Rect(rect));
        } catch (Throwable ignored) {
        }
    }

    private static void installDrawCapture() throws Exception {
        Method publicDraw = keyboardViewClass.getDeclaredMethod("drawText", String.class, Typeface.class,
                int.class, int.class, int.class, boolean.class, float.class, float.class, Rect.class,
                boolean.class);
        XposedBridge.hookMethod(publicDraw, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                captureDraw(param, 8, false);
            }

            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                drawLabelsAfterPublicDraw(param);
            }
        });
        Method privateDraw = keyboardViewClass.getDeclaredMethod("drawText", String.class, Typeface.class,
                int.class, int.class, boolean.class, float.class, float.class, Rect.class, boolean.class);
        XposedBridge.hookMethod(privateDraw, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                captureDraw(param, 7, true);
            }
        });
        Bridge.log("keyboard draw capture installed");
    }

    private static void drawLabelsAfterPublicDraw(XC_MethodHook.MethodHookParam param) {
        if (Boolean.TRUE.equals(DRAWING_LABEL.get())) return;
        if (!(param.thisObject instanceof View) || param.args == null || param.args.length < 9) return;
        if (!"true".equals(Bridge.getConfig("show_swipe_label"))) return;
        Object text = param.args[0];
        Object rect = param.args[8];
        if (!(text instanceof String) || !(rect instanceof Rect)) return;
        DRAWING_LABEL.set(Boolean.TRUE);
        try {
            mDrawSwipeLabel.invoke(null, param.thisObject, (String) text, (Rect) rect);
        } catch (Throwable error) {
            Bridge.logError("drawSwipeLabel", unwrap(error));
        } finally {
            DRAWING_LABEL.set(Boolean.FALSE);
        }
    }

    private static void captureDraw(XC_MethodHook.MethodHookParam param, int rectIndex, boolean privateOverload) {
        try {
            if (Boolean.TRUE.equals(DRAWING_LABEL.get())) return;
            if (!(param.thisObject instanceof View) || param.args == null || param.args.length <= rectIndex) {
                return;
            }
            View view = (View) param.thisObject;
            Object text = param.args[0];
            Object rect = param.args[rectIndex];
            if (!(text instanceof String) || !(rect instanceof Rect)) return;
            int kbdType = Bridge.currentKbdType();
            String caption = (String) text;
            Rect captionRect = (Rect) rect;
            // A board switch rebuilds the keyboard, but the first redraw can
            // still happen inside currentKbdType()'s 150 ms cache window and
            // therefore use the previous board's type.  That made the draw
            // hook classify the new board's main captions as secondary text
            // and skip the swipe-symbol rewrite, leaving the host's default
            // ficon labels on screen while the gesture already committed the
            // configured symbol.  Re-read the native type as soon as a key
            // sized caption does not belong to the cached board.
            if (isKeySized(view, captionRect)
                    && !KeyMap.isMainCaption(kbdType, caption)
                    && plausibleMainCaption(caption)
                    && !boardOwnsCaption(kbdType, caption)) {
                int fresh = Bridge.refreshKbdType();
                if (KeyMap.isMainCaption(fresh, caption)) kbdType = fresh;
            }
            if (!KeyMap.isSupportedBoard(kbdType)) return;
            if (KeyMap.isMainCaption(kbdType, caption)) {
                KeyMap.record(kbdType, caption, (Rect) rect, view.getWidth(), view.getHeight());
                return;
            }
            if (privateOverload) {
                replaceSwipeSymbol(view, kbdType, caption, captionRect, param);
            }
        } catch (Throwable error) {
            Bridge.logError("draw capture", error);
        }
    }

    private static boolean isKeySized(View view, Rect rect) {
        int height = view.getHeight();
        return height <= 0 || rect.height() >= height * 0.09f;
    }

    private static boolean plausibleMainCaption(String caption) {
        String text = KeyMap.normalizeCaption(caption);
        if (text.isEmpty()) return false;
        if (text.length() == 1) {
            char c = text.charAt(0);
            return (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9');
        }
        int code = KeyMap.keycodeForText(text);
        return code >= 49 && code <= 57;
    }

    private static boolean boardOwnsCaption(int kbdType, String caption) {
        if (!KeyMap.isNumberBoard(kbdType)) return false;
        String text = KeyMap.normalizeCaption(caption);
        return text.length() == 1 && text.charAt(0) >= '0' && text.charAt(0) <= '9';
    }

    private static boolean configured(String value) {
        return value != null && !value.isEmpty() && !"none".equals(value);
    }

    private static int configInt(String key, int fallback) {
        try {
            return Integer.parseInt(config(key));
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    /**
     * The donor's native libdbi first rewrote the small secondary key caption
     * to swipe_symbol_<key>.  Its Java prepareSwipeSymbol() then only adjusted
     * size/offset/color and matched the already-rewritten text.  Without that
     * native step the old callback never matched.  We now perform the caption
     * rewrite (and its styling) directly in the private drawText overload.
     */
    private static void replaceSwipeSymbol(View view, int kbdType, String original, Rect rect,
                                           XC_MethodHook.MethodHookParam param) {
        if (!Bridge.hasSwipeSymbols()) return;
        int owner = KeyMap.ownerAt(kbdType, rect.centerX(), rect.centerY());
        if (owner == 0) return;
        Rect ownerRect = KeyMap.ownerRectAt(kbdType, rect.centerX(), rect.centerY());
        if (ownerRect == null) return;
        // Never rewrite the primary key caption itself.  Use the same caption
        // rule as KeyMap: on the 9-key board the primary caption is the letter
        // group ("ABC"...), while the small upper badge is the digit "2"...
        // Its numeric code happens to equal the group keycode (50), so the old
        // keycode comparison wrongly treated the badge as the main caption and
        // left 9-key up-swipe symbols un-rendered.
        if (KeyMap.isMainCaption(kbdType, original)) return;
        // Swipe labels are drawn from the lower third of the main caption's
        // rectangle by ThemeManager.drawSwipeLabel().  Only rewrite the small
        // upper secondary glyph; otherwise a configured up-swipe symbol would
        // overwrite the downward action label itself.
        long rectArea = (long) rect.width() * rect.height();
        long ownerArea = (long) ownerRect.width() * ownerRect.height();
        if (ownerArea > 0 && rectArea * 100L > ownerArea * 90L) return;
        if (rect.centerY() > ownerRect.top + ownerRect.height() * 0.66f) return;
        String symbol = config("swipe_symbol_" + owner);
        String display = config("swipe_symbol_display_" + owner);
        boolean hasSymbol = configured(symbol);
        boolean hasDisplay = configured(display);
        if (!hasSymbol && !hasDisplay) return;
        String replacement = hasDisplay ? display : symbol;
        if (replacement.equals(original)) return;
        if (LOGGED_SYMBOLS.add(owner)) {
            Bridge.log("swipe symbol caption " + original + " -> " + replacement
                    + " key=" + owner + " rect=" + rect.toShortString()
                    + " ownerRect=" + ownerRect.toShortString());
        }

        param.args[0] = replacement;
        Rect destination = new Rect(rect);
        int ox = configInt("swipe_symbol_offset_x_" + owner, 0);
        int oy = configInt("swipe_symbol_offset_y_" + owner, 0);
        if (ox != 0 || oy != 0) {
            destination.offset(ox, oy);
            param.args[7] = destination;
        }
        int size = configInt("swipe_symbol_size_" + owner, 0);
        if (size <= 0) size = configInt("swipe_symbol_size", 0);
        if (size > 0) param.args[2] = size;

        boolean dark = (view.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        String colorKey = (dark ? "swipe_symbol_color_dark_" : "swipe_symbol_color_light_") + owner;
        String colorValue = config(colorKey);
        if (!configured(colorValue)) {
            colorValue = config(dark ? "swipe_symbol_color_dark" : "swipe_symbol_color_light");
        }
        if (configured(colorValue) && mPaintField != null) {
            try {
                Object paint = mPaintField.get(view);
                int color = Color.parseColor(colorValue);
                if (paint != null) paint.getClass().getMethod("setColor", int.class).invoke(paint, color);
            } catch (Throwable ignored) {
            }
        }
    }

    // ---------------------------------------------------------------------
    // Gesture hook
    // ---------------------------------------------------------------------
    private static void installTouchHook() throws Exception {
        Method onTouch = keyboardViewClass.getDeclaredMethod("onTouchEvent", MotionEvent.class);
        mOnTouchEvent = onTouch;
        try {
            mInvokeOriginalMethod = XposedBridge.class.getMethod("invokeOriginalMethod",
                    java.lang.reflect.Member.class, Object.class, Object[].class);
        } catch (Throwable error) {
            mInvokeOriginalMethod = null;
            Bridge.logError("invokeOriginalMethod unavailable", unwrap(error));
        }
        XposedBridge.hookMethod(onTouch, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                try {
                    if (param.thisObject instanceof View && param.args != null
                            && param.args.length > 0 && param.args[0] instanceof MotionEvent) {
                        onKeyboardTouch((View) param.thisObject, (MotionEvent) param.args[0], param);
                    }
                } catch (Throwable error) {
                    Bridge.logError("touch hook", error);
                }
            }
        });
        Bridge.log("keyboard touch hook installed");
    }

    private static TouchState touchState(View view) {
        synchronized (TOUCH_STATES) {
            return TOUCH_STATES.computeIfAbsent(view, ignored -> new TouchState());
        }
    }

    private static void onKeyboardTouch(View view, MotionEvent event,
                                        XC_MethodHook.MethodHookParam param) {
        TouchState state = touchState(view);
        int action = event.getActionMasked();
        int index = event.getActionIndex();
        float x = event.getX(index);
        float y = event.getY(index);
        int touchX = Math.round(x);
        int touchY = Math.round(y);

        if (action == MotionEvent.ACTION_DOWN) {
            state.reset();
            state.startX = x;
            state.startY = y;
            state.startTime = event.getEventTime();
            // Ordinary letter taps stay on the same board.  Reuse the cached
            // type instead of crossing into the native IME on every key down;
            // board-changing keys still invalidate the cache on touch up.
            int kbd = Bridge.currentKbdType();
            state.kbdType = kbd;
            state.code = KeyMap.isNumberBoard(kbd) ? 0 : KeyMap.lookup(kbd, touchX, touchY);
            if (state.code == 0) state.code = hostKeyAt(touchX, touchY);
            Bridge.setCurrentKeycode(state.code);
            invokeHandleSwipe(0, touchX, touchY);
            playDownEffects(view, touchX, touchY);
            // "显示在输入框" keeps the active pinyin in the editor as composing text.
            // If the host receives ACTION_DOWN for a swipe-capable key while text is
            // selected, its own touch/input handling rewrites that composing text and
            // the selection is gone before the swipe even finishes.  Hold the DOWN back
            // and only replay it as a normal tap when the gesture is not a swipe.
            if (shouldHoldForSelection(state)) {
                state.held = true;
                state.heldDown = MotionEvent.obtain(event);
                param.setResult(Boolean.TRUE);
            }
            return;
        }
        if (action == MotionEvent.ACTION_POINTER_DOWN) {
            state.multiTouch = true;
            if (state.consumed || state.held) param.setResult(Boolean.TRUE);
            return;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            if (state.consumed) {
                if (state.direction == TouchState.DIRECTION_MOVE_CURSOR
                        || state.direction == TouchState.DIRECTION_MOVE_SELECT) {
                    stepMoveOverlay(state, x, y, view.getResources().getDisplayMetrics().density,
                            event.getEventTime());
                } else if (state.direction == TouchState.DIRECTION_DOWN) {
                    state.distanceY = y - state.startY;
                    updateSwipeDown(state);
                }
                param.setResult(Boolean.TRUE);
                return;
            }
            if (state.multiTouch || state.code == 0) {
                if (state.held) param.setResult(Boolean.TRUE);
                return;
            }
            if (KeyMap.isNumberBoard(state.kbdType)) {
                if (state.held) param.setResult(Boolean.TRUE);
                return;
            }
            float dx = x - state.startX;
            float dy = y - state.startY;
            float absDx = Math.abs(dx);
            float absDy = Math.abs(dy);
            float threshold = Math.max(1f, configFloat("swipe_down_threshold", 30f))
                    * view.getResources().getDisplayMetrics().density;
            String symbol = swipeSymbolFor(state.code);
            if (!symbol.isEmpty() && dy < 0 && -dy >= threshold) {
                state.consumed = true;
                state.direction = TouchState.DIRECTION_UP_SYMBOL;
                state.symbol = symbol;
                Bridge.setCurrentKeycode(state.code);
                if (state.held) {
                    param.setResult(Boolean.TRUE);
                } else {
                    replaceWithCancel(param, event);
                }
                return;
            }
            String downAction = actionStringForKey(state.code);
            if ("movecursor".equals(downAction) || "moveselect".equals(downAction)) {
                boolean vertical = absDy >= absDx;
                // Vertical drags (and upward drags on keys that have an up-swipe
                // symbol) require a short press-and-hold; a quick flick is left to
                // the up-swipe symbol / swipe handlers instead of starting select.
                boolean needsHold = vertical || (!symbol.isEmpty() && dy < 0);
                boolean heldLongEnough = event.getEventTime() - state.startTime >= MOVE_HOLD_MS;
                if (!needsHold || heldLongEnough) {
                    float moveThreshold = Math.max(1f, configFloat(
                            vertical ? "move_threshold_ud" : "move_threshold_lr",
                            vertical ? 25f : 15f)) * view.getResources().getDisplayMetrics().density;
                    if (absDx >= moveThreshold || absDy >= moveThreshold) {
                        state.consumed = true;
                        boolean select = "moveselect".equals(downAction);
                        state.direction = select
                                ? TouchState.DIRECTION_MOVE_SELECT : TouchState.DIRECTION_MOVE_CURSOR;
                        state.overlay = createMoveOverlay(view, select);
                        state.moveLastX = state.startX;
                        state.moveLastY = state.startY;
                        state.moveLastTime = 0L;
                        stepMoveOverlay(state, x, y, view.getResources().getDisplayMetrics().density,
                                event.getEventTime());
                        Bridge.setCurrentKeycode(state.code);
                        replaceWithCancel(param, event);
                        return;
                    }
                }
            }
            if (dy > 0 && dy >= threshold) {
                state.consumed = true;
                state.direction = TouchState.DIRECTION_DOWN;
                state.swipeThreshold = threshold;
                state.swipeCancelled = false;
                Bridge.setCurrentKeycode(state.code);
                invokeHandleSwipe(2, touchX, touchY);
                showSwipeBubble(state, view);
                if (state.held) {
                    // The host never saw DOWN (selection protection), so replay the
                    // key click feedback ourselves; otherwise swiping while text is
                    // selected gives no sound/vibration at all.
                    playHostKeyFeedback();
                    param.setResult(Boolean.TRUE);
                } else {
                    replaceWithCancel(param, event);
                }
                return;
            }
            if (state.held) param.setResult(Boolean.TRUE);
            return;
        }
        if (action == MotionEvent.ACTION_UP) {
            boolean maySwitchBoard = state.code == 0;
            if (!state.consumed && state.code != 0 && !state.multiTouch
                    && !KeyMap.isNumberBoard(state.kbdType)) {
                float upDy = y - state.startY;
                float upThreshold = Math.max(1f, configFloat("swipe_down_threshold", 30f))
                        * view.getResources().getDisplayMetrics().density;
                String upSymbol = swipeSymbolFor(state.code);
                if (!upSymbol.isEmpty() && upDy < 0 && -upDy >= upThreshold) {
                    if (state.held) {
                        param.setResult(Boolean.TRUE);
                    } else {
                        replaceWithCancel(param, event);
                    }
                    Bridge.stopInputAndCommitPinyin();
                    Bridge.commitText(upSymbol);
                    Bridge.resetCurrentKeycode();
                    state.reset();
                    if (maySwitchBoard) Bridge.invalidateKbdType();
                    return;
                }
            }
            if (state.consumed) {
                int direction = state.direction;
                int code = state.code;
                String symbol = state.symbol;
                boolean downCancelled = state.swipeCancelled;
                removeMoveOverlay(state);
                state.reset();
                if (direction == TouchState.DIRECTION_DOWN) {
                    if (downCancelled) {
                        // Finger slid back into the trigger domain before release:
                        // clear the SwipeManager latches instead of running the action.
                        invokeHandleSwipe(0, touchX, touchY);
                        Bridge.resetCurrentKeycode();
                    } else {
                        Bridge.setCurrentKeycode(code);
                        invokeHandleSwipe(1, touchX, touchY);
                    }
                } else if (direction == TouchState.DIRECTION_UP_SYMBOL) {
                    Bridge.stopInputAndCommitPinyin();
                    Bridge.commitText(symbol);
                    Bridge.resetCurrentKeycode();
                }
                if (maySwitchBoard) Bridge.invalidateKbdType();
                param.setResult(Boolean.TRUE);
                return;
            }
            boolean wasHeld = state.held;
            boolean wasMultiTouch = state.multiTouch;
            MotionEvent heldDown = state.heldDown;
            removeMoveOverlay(state);
            state.heldDown = null;
            state.reset();
            if (wasHeld && heldDown != null) {
                // Not a swipe: give the host the tap it never saw.  A multi-touch
                // gesture is dropped instead of being replayed as a single tap.
                if (!wasMultiTouch) replayHeldTap(view, heldDown, event);
                heldDown.recycle();
                param.setResult(Boolean.TRUE);
                return;
            }
            // 123 / 返回 and other unmapped keys may switch boards on touch up.
            // A mapped letter key does not, so keep its type cached for the next
            // tap and for the candidate redraw that follows this touch event.
            if (maySwitchBoard) Bridge.invalidateKbdType();
            return;
        }
        if (action == MotionEvent.ACTION_CANCEL) {
            boolean consumed = state.consumed;
            boolean wasHeld = state.held;
            boolean maySwitchBoard = state.code == 0;
            removeMoveOverlay(state);
            state.reset();
            if (maySwitchBoard) Bridge.invalidateKbdType();
            if (consumed || wasHeld) param.setResult(Boolean.TRUE);
            return;
        }
        if (state.consumed || state.held) {
            if (action == MotionEvent.ACTION_POINTER_UP) param.setResult(Boolean.TRUE);
        }
    }

    private static boolean shouldHoldForSelection(TouchState state) {
        if (state.code == 0 || KeyMap.isNumberBoard(state.kbdType)) return false;
        if ("movecursor".equals(actionStringForKey(state.code))
                || "moveselect".equals(actionStringForKey(state.code))) return false;
        if (mInvokeOriginalMethod == null || mOnTouchEvent == null) return false;
        if (!hasSwipeDownAction(state.code)) return false;
        // Holding DOWN is only needed when the host renders pinyin inside the
        // editor; in candidate-bar mode the host's DOWN does not touch the
        // editor, so letting it through keeps the native key feedback.
        Boolean pinyinInEditor = Bridge.pinyinShownInEditor();
        if (Boolean.FALSE.equals(pinyinInEditor)) return false;
        try {
            return Bridge.hasTextSelection();
        } catch (Throwable error) {
            Bridge.logError("hasTextSelection", error);
            return false;
        }
    }

    private static int hostKeyAt(int x, int y) {
        try {
            Object jni = Bridge.keyboardJni();
            if (jni == null) return 0;
            Method m = jni.getClass().getMethod("hostPinyinKeyAt", int.class, int.class);
            Object value = m.invoke(jni, x, y);
            if (value instanceof Integer) {
                int code = ((Integer) value).intValue();
                if (code >= 'A' && code <= 'Z') return code;
                if (code >= 'a' && code <= 'z') return code - 'a' + 'A';
            }
        } catch (Throwable ignored) {
        }
        return 0;
    }

    private static String actionStringForKey(int code) {
        String custom = swipeConfig("swipe_custom_command_" + code);
        if (configured(custom)) return custom;
        String action = swipeConfig(String.valueOf(code));
        return action == null || "none".equals(action) ? "" : action;
    }

    private static Object createMoveOverlay(View view, boolean select) {
        try {
            // Use FunctionManager's own path so ImeService.P and parent lookup
            // stay consistent, then grab the overlay we just attached.
            Class<?> fm = functionManagerClass;
            Object inputView = Class.forName("com.bytedance.android.doubaoime.ImeService", true, targetLoader)
                    .getField("P").get(null);
            android.view.ViewGroup parent = null;
            if (inputView instanceof View && ((View) inputView).getParent() instanceof android.view.ViewGroup) {
                parent = (android.view.ViewGroup) ((View) inputView).getParent();
            } else if (view.getParent() instanceof android.view.ViewGroup) {
                parent = (android.view.ViewGroup) view.getParent();
            }
            if (parent == null) return null;
            Class<?> overlayCls = Class.forName("swipe.MoveSelectOverlay", true, swipeLoader);
            Object overlay = overlayCls.getConstructor(android.content.Context.class)
                    .newInstance(view.getContext());
            if (select) overlayCls.getField("selectMode").setBoolean(overlay, true);
            parent.addView((View) overlay, new android.view.ViewGroup.LayoutParams(-1, view.getHeight()));
            return overlay;
        } catch (Throwable error) {
            Bridge.logError("createMoveOverlay", unwrap(error));
            return null;
        }
    }

    private static void stepMoveOverlay(TouchState state, float x, float y, float density, long eventTime) {
        if (state.overlay == null) return;
        try {
            float thresholdUd = Math.max(1f, configFloat("move_threshold_ud", 25f)) * density;
            float thresholdLr = Math.max(1f, configFloat("move_threshold_lr", 15f)) * density;
            float dx = x - state.moveLastX;
            float dy = y - state.moveLastY;
            boolean horizontal = Math.abs(dx) >= Math.abs(dy);
            float delta = horizontal ? dx : dy;
            float distance = Math.abs(delta);
            float threshold = horizontal ? thresholdLr : thresholdUd;
            if (distance < threshold) return;
            long now = eventTime > 0L ? eventTime : SystemClock.uptimeMillis();
            long baseTime = state.moveLastTime != 0L ? state.moveLastTime : state.startTime;
            if (state.moveLastTime != 0L && now - baseTime < MOVE_BATCH_INTERVAL_MS) return;
            long elapsed = now - baseTime;
            if (elapsed <= 0L) elapsed = 16L;
            // Distance units crossed since the last batch, amplified by sliding
            // speed (dp/ms) so faster drags move/select more per batch.
            float speed = distance / density / elapsed;
            float gain = Math.max(1f, speed / MOVE_SPEED_REFERENCE_DP_PER_MS);
            int steps = Math.round((distance / threshold) * gain);
            if (steps < 1) steps = 1;
            if (steps > MOVE_MAX_STEPS) steps = MOVE_MAX_STEPS;
            int dir = horizontal ? (delta > 0 ? 3 : 2) : (delta > 0 ? 1 : 0);
            if (mMoveSelectStepMulti != null && steps > 1) {
                mMoveSelectStepMulti.invoke(state.overlay, dir, steps);
            } else {
                Method single = state.overlay.getClass().getMethod("MoveSelectStep", int.class);
                for (int s = 0; s < steps; s++) {
                    single.invoke(state.overlay, dir);
                }
            }
            state.moveLastX = x;
            state.moveLastY = y;
            state.moveLastTime = now;
        } catch (Throwable error) {
            Bridge.logError("stepMoveOverlay", unwrap(error));
        }
    }

    private static void removeMoveOverlay(TouchState state) {
        if (state.overlay == null) return;
        try {
            state.overlay.getClass().getMethod("endSelectMode").invoke(state.overlay);
            View v = (View) state.overlay;
            if (v.getParent() instanceof android.view.ViewGroup) {
                ((android.view.ViewGroup) v.getParent()).removeView(v);
            }
        } catch (Throwable ignored) {
        }
        state.overlay = null;
    }

    private static void updateSwipeDown(TouchState state) {
        float dy = state.distanceY;
        float threshold = state.swipeThreshold;
        if (!state.swipeCancelled && dy < threshold * 0.8f) {
            state.swipeCancelled = true;
            setSwipeBubbleVisible(state, false);
        } else if (state.swipeCancelled && dy >= threshold) {
            state.swipeCancelled = false;
            setSwipeBubbleVisible(state, true);
        }
    }

    private static String swipeDownLabel(int code) {
        String custom = swipeConfig("swipe_custom_command_" + code);
        if (configured(custom)) {
            String label = swipeConfig("label_" + code);
            return configured(label) ? label : "指令";
        }
        String label = swipeConfig("label_" + code);
        if (configured(label)) return label;
        String action = swipeConfig(String.valueOf(code));
        if (!configured(action)) return "";
        try {
            if (mActionIndex == null || mActionDisplayName == null) return "";
            Object index = mActionIndex.invoke(null, action);
            if (!(index instanceof Integer) || ((Integer) index).intValue() <= 0) return "";
            Object name = mActionDisplayName.invoke(null, ((Integer) index).intValue());
            return name instanceof String ? (String) name : "";
        } catch (Throwable error) {
            return "";
        }
    }

    private static void showSwipeBubble(TouchState state, View view) {
        try {
            String label = swipeDownLabel(state.code);
            if (label.isEmpty()) return;
            Rect keyRect = KeyMap.ownerRectAt(state.kbdType,
                    Math.round(state.startX), Math.round(state.startY));
            ViewGroup parent = null;
            Object inputView = Class.forName("com.bytedance.android.doubaoime.ImeService", true, targetLoader)
                    .getField("P").get(null);
            if (inputView instanceof View && ((View) inputView).getParent() instanceof ViewGroup) {
                parent = (ViewGroup) ((View) inputView).getParent();
            } else if (view.getParent() instanceof ViewGroup) {
                parent = (ViewGroup) view.getParent();
            }
            if (parent == null) return;
            SwipeActionBubble bubble = new SwipeActionBubble(view.getContext());
            bubble.configure(label, keyRect, view.getWidth(), view.getHeight(), isDarkTheme(view));
            parent.addView(bubble, new ViewGroup.LayoutParams(
                    bubble.contentWidth(), bubble.contentHeight()));
            int[] viewLoc = new int[2];
            int[] parentLoc = new int[2];
            view.getLocationInWindow(viewLoc);
            parent.getLocationInWindow(parentLoc);
            bubble.setX(viewLoc[0] - parentLoc[0] + bubble.originX());
            bubble.setY(viewLoc[1] - parentLoc[1] + bubble.originY());
            state.bubble = bubble;
        } catch (Throwable error) {
            Bridge.logError("showSwipeBubble", unwrap(error));
            state.bubble = null;
        }
    }

    private static boolean isDarkTheme(View view) {
        try {
            if (mIsDarkMode != null) {
                Object value = mIsDarkMode.invoke(null);
                if (value instanceof Boolean) return (Boolean) value;
            }
        } catch (Throwable ignored) {
        }
        return (view.getResources().getConfiguration().uiMode
                & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
                == android.content.res.Configuration.UI_MODE_NIGHT_YES;
    }

    private static void setSwipeBubbleVisible(TouchState state, boolean visible) {
        if (state.bubble == null) return;
        state.bubble.setVisibility(visible ? View.VISIBLE : View.INVISIBLE);
    }

    private static void removeSwipeBubble(TouchState state) {
        SwipeActionBubble bubble = state.bubble;
        state.bubble = null;
        if (bubble == null) return;
        try {
            if (bubble.getParent() instanceof ViewGroup) {
                ((ViewGroup) bubble.getParent()).removeView(bubble);
            }
        } catch (Throwable ignored) {
        }
    }

    private static String swipeSymbolFor(int code) {
        String symbol = config("swipe_symbol_" + code);
        return symbol != null && !symbol.isEmpty() && !"none".equals(symbol) ? symbol : "";
    }

    private static boolean hasSwipeDownAction(int code) {
        String custom = swipeConfig("swipe_custom_command_" + code);
        if (configured(custom)) return true;
        return configured(swipeConfig(String.valueOf(code)));
    }

    private static String swipeConfig(String key) {
        // Bridge.putConfig is populated synchronously whenever SwipeManager
        // saves or reloads a preference; avoid per-MOVE reflection into the
        // child classloader's SwipeManager here.
        return config(key);
    }

    private static void replayHeldTap(View view, MotionEvent down, MotionEvent up) {
        if (mInvokeOriginalMethod == null || mOnTouchEvent == null) return;
        MotionEvent downCopy = null;
        MotionEvent upCopy = null;
        try {
            downCopy = MotionEvent.obtain(down);
            upCopy = MotionEvent.obtain(up);
            mInvokeOriginalMethod.invoke(null, mOnTouchEvent, view, new Object[]{downCopy});
            mInvokeOriginalMethod.invoke(null, mOnTouchEvent, view, new Object[]{upCopy});
        } catch (Throwable error) {
            Bridge.logError("replay held tap", unwrap(error));
        } finally {
            if (downCopy != null) downCopy.recycle();
            if (upCopy != null) upCopy.recycle();
        }
    }

    private static void replaceWithCancel(XC_MethodHook.MethodHookParam param, MotionEvent source) {
        try {
            MotionEvent cancel = MotionEvent.obtain(source);
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            param.args[0] = cancel;
        } catch (Throwable error) {
            Bridge.logError("create cancel event", error);
        }
    }

    private static void playHostKeyFeedback() {
        if (mPlayKeyClick == null) return;
        try {
            // KeySound.KEYBOARD (2) + KeyVibrate.STANDARD (1), like a normal letter key.
            mPlayKeyClick.invoke(null, 2, 1);
        } catch (Throwable error) {
            Bridge.logError("PlayKeyClick", unwrap(error));
        }
    }

    private static void playDownEffects(View view, int x, int y) {
        if ("true".equals(Bridge.getConfig("touch_effect_enabled"))
                || "true".equals(Bridge.getConfig("key_effect_glow"))) {
            try {
                if (mPlayTouchEffect != null) mPlayTouchEffect.invoke(null, view, x, y);
            } catch (Throwable error) {
                Bridge.logError("playTouchEffect", unwrap(error));
            }
        }
        if ("true".equals(Bridge.getConfig("key_jelly_enabled"))) {
            try {
                if (mOnKeyDown != null) mOnKeyDown.invoke(null, view, x, y);
            } catch (Throwable error) {
                Bridge.logError("JellyHelper.onKeyDown", unwrap(error));
            }
        }
    }

    private static void invokeHandleSwipe(int action, int x, int y) {
        try {
            if (mHandleSwipe != null) mHandleSwipe.invoke(null, action, x, y);
        } catch (Throwable error) {
            Bridge.logError("SwipeManager.handleSwipe action=" + action, unwrap(error));
        }
    }

    private static String config(String key) {
        // SwipeManager pushes every preference through NativeManager
        // .setConfigCache -> Bridge.putConfig, including later saves.
        return Bridge.getConfig(key);
    }

    private static float configFloat(String key, float fallback) {
        try {
            return Float.parseFloat(config(key));
        } catch (Throwable error) {
            return fallback;
        }
    }

    private static final class TouchState {
        static final int DIRECTION_NONE = 0;
        static final int DIRECTION_DOWN = 1;
        static final int DIRECTION_UP_SYMBOL = 2;
        static final int DIRECTION_MOVE_CURSOR = 4;
        static final int DIRECTION_MOVE_SELECT = 5;
        float startX;
        float startY;
        float distanceY;
        float moveLastX;
        float moveLastY;
        long moveLastTime;
        long startTime;
        Object overlay;
        SwipeActionBubble bubble;
        float swipeThreshold;
        boolean swipeCancelled;
        int code;
        int kbdType;
        int direction;
        String symbol = "";
        boolean multiTouch;
        boolean consumed;
        boolean held;
        MotionEvent heldDown;

        void reset() {
            removeSwipeBubble(this);
            startX = 0f;
            startY = 0f;
            distanceY = 0f;
            moveLastX = 0f;
            moveLastY = 0f;
            moveLastTime = 0L;
            startTime = 0L;
            swipeThreshold = 0f;
            swipeCancelled = false;
            code = 0;
            kbdType = -1;
            direction = DIRECTION_NONE;
            symbol = "";
            multiTouch = false;
            consumed = false;
            held = false;
            if (heldDown != null) {
                try {
                    heldDown.recycle();
                } catch (Throwable ignored) {
                }
                heldDown = null;
            }
        }
    }

    // ---------------------------------------------------------------------
    // Enhanced sidebar and custom key sounds (pure-Java donor features)
    // ---------------------------------------------------------------------
    private static void installSidebarHooks() throws Exception {
        Constructor<?> ctor = inputViewRootClass.getDeclaredConstructor(Context.class, AttributeSet.class);
        XposedBridge.hookMethod(ctor, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                if (param.thisObject == null) return;
                try {
                    mToolbarAttach.invoke(null, param.thisObject);
                } catch (Throwable error) {
                    Bridge.logError("CustomToolbar.attach", unwrap(error));
                }
            }
        });
        Method addKeyboard = inputViewRootClass.getDeclaredMethod("e", keyboardViewClass, keyboardViewClass);
        XposedBridge.hookMethod(addKeyboard, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                if (param.thisObject == null) return;
                try {
                    mToolbarRebuild.invoke(null, param.thisObject);
                } catch (Throwable error) {
                    Bridge.logError("CustomToolbar.rebuild", unwrap(error));
                }
            }
        });
        Bridge.log("sidebar hooks installed");
    }

    private static Method mTextEditIdleRefreshed;
    private static Method mTextEditCloseNow;
    private static Method mTextEditInjectConfig;
    private static Method mTextEditHandleClick;
    private static Method mTextEditToolbarTouch;
    private static Method mTextEditIsOpen;
    private static Method mTextEditConsumeSuppression;
    private static Method mTextEditApplyIcon;
    private static Method mTextEditConfigChanged;
    private static Method mTextEditGridItem;
    private static Method mTextEditGridLabel;
    private static Method mTextEditGridIcon;
    private static Method mTextEditReordered;
    private static Method mTextEditVisibility;

    private static void installTextEditPanelHooks() throws Exception {
        if (!"swipe.dex".equals(runtimeAssetName(appContext))) {
            Bridge.log("text edit panel skipped on legacy runtime");
            return;
        }
        Class<?> textEditClass = Class.forName("swipe.TextEditPanel", true, swipeLoader);
        mTextEditIdleRefreshed = textEditClass.getMethod("onIdleToolbarRefreshed", Object.class);
        mTextEditCloseNow = textEditClass.getMethod("closeNow");
        mTextEditInjectConfig = textEditClass.getMethod("injectToolbarConfig", Object.class);
        mTextEditHandleClick = textEditClass.getMethod(
                "handleToolbarButtonClick", String.class, Context.class);
        mTextEditToolbarTouch = textEditClass.getMethod(
                "interceptToolbarTouch", Object.class, MotionEvent.class);
        mTextEditIsOpen = textEditClass.getMethod("isOpen");
        mTextEditConsumeSuppression = textEditClass.getMethod("consumeToolbarClickSuppression");
        mTextEditApplyIcon = textEditClass.getMethod(
                "applyToolbarIcon", android.widget.ImageView.class, String.class);
        mTextEditConfigChanged = textEditClass.getMethod(
                "onConfigurationChanged", android.content.res.Configuration.class);
        mTextEditGridItem = textEditClass.getMethod("onToolbarGridItem", Object.class, String.class);
        mTextEditGridLabel = textEditClass.getMethod("onToolbarGridLabel", Object.class);
        mTextEditGridIcon = textEditClass.getMethod("onToolbarGridIcon", Object.class);
        mTextEditReordered = textEditClass.getMethod("onToolbarReordered", Object.class);
        mTextEditVisibility = textEditClass.getMethod(
                "onToolbarButtonVisibilityChanged", String.class, boolean.class);
        final String textEditButtonName = (String) textEditClass
                .getField("NATIVE_TOOLBAR_BUTTON").get(null);
        Class<?> idleClass = Class.forName(
                "com.bytedance.common_biz.tool_bar.view.views.CandidateIdleView", true, targetLoader);
        final Field idleModeField = idleClass.getDeclaredField("k");
        idleModeField.setAccessible(true);
        Method l0 = idleClass.getDeclaredMethod("l0", String.class);
        XposedBridge.hookMethod(l0, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                notifyIdleToolbar(param.thisObject);
            }
        });

        // 复用原生“说完即发”槽位：点击时打开文字编辑，其余原生按钮保持原行为。
        try {
            Method w = idleClass.getDeclaredMethod("W", String.class, boolean.class);
            XposedBridge.hookMethod(w, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam param) {
                    if (param.args == null || param.args.length == 0
                            || !(param.args[0] instanceof String)) return;
                    String name = (String) param.args[0];
                    try {
                        if (mTextEditConsumeSuppression != null
                                && Boolean.TRUE.equals(mTextEditConsumeSuppression.invoke(null))) {
                            param.setResult(null);
                            return;
                        }
                        boolean panelOpen = mTextEditIsOpen != null
                                && Boolean.TRUE.equals(mTextEditIsOpen.invoke(null));
                        if (panelOpen && !textEditButtonName.equals(name)) {
                            closeTextEditPanel();
                            param.setResult(null);
                            return;
                        }
                        if (param.thisObject != null && idleModeField.getInt(param.thisObject) == 0
                                && textEditButtonName.equals(name)
                                && mTextEditHandleClick != null && param.thisObject instanceof View) {
                            Object handled = mTextEditHandleClick.invoke(
                                    null, name, ((View) param.thisObject).getContext());
                            if (Boolean.TRUE.equals(handled)) {
                                param.setResult(null);
                                return;
                            }
                        }
                    } catch (Throwable error) {
                        Bridge.logError("text edit toolbar click", unwrap(error));
                    }
                    closeTextEditPanel();
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit W close hook skipped: " + error);
        }

        // 面板打开时，直接拦截工具栏图标的触摸事件，避免退出后又触发原生点击。
        try {
            Method dispatchTouch = idleClass.getDeclaredMethod(
                    "dispatchTouchEvent", MotionEvent.class);
            XposedBridge.hookMethod(dispatchTouch, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam param) {
                    if (param.args == null || param.args.length == 0
                            || !(param.args[0] instanceof MotionEvent)) return;
                    try {
                        if (mTextEditToolbarTouch != null) {
                            Object consumed = mTextEditToolbarTouch.invoke(
                                    null, param.thisObject, param.args[0]);
                            if (Boolean.TRUE.equals(consumed)) param.setResult(true);
                        }
                    } catch (Throwable error) {
                        Bridge.logError("text edit toolbar touch", unwrap(error));
                    }
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit toolbar touch hook skipped: " + error);
        }

        // 进入原生工具栏定制模式时先收起文字编辑面板，避免遮住定制界面。
        try {
            Method setMode = idleClass.getMethod("setMode", int.class, boolean.class);
            XposedBridge.hookMethod(setMode, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    if (param.args != null && param.args.length > 0
                            && param.args[0] instanceof Integer && (Integer) param.args[0] != 0) {
                        closeTextEditPanel();
                    }
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit setMode hook skipped: " + error);
        }

        // 把原生槽位的图标替换成 <I>，但保留原生 ImageView、长按和拖拽包装。
        try {
            Class<?> buttonModelClass = Class.forName("fm.b", true, targetLoader);
            final Field buttonNameField = buttonModelClass.getDeclaredField("a");
            buttonNameField.setAccessible(true);
            Method t = idleClass.getDeclaredMethod("t", android.widget.ImageView.class,
                    buttonModelClass, boolean.class, boolean.class, boolean.class);
            XposedBridge.hookMethod(t, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    if (param.args == null || param.args.length < 2 || param.args[0] == null
                            || param.args[1] == null) return;
                    try {
                        String name = (String) buttonNameField.get(param.args[1]);
                        if (textEditButtonName.equals(name) && mTextEditApplyIcon != null) {
                            mTextEditApplyIcon.invoke(null, param.args[0], name);
                        }
                    } catch (Throwable error) {
                        Bridge.logError("text edit toolbar icon", unwrap(error));
                    }
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit icon hook skipped: " + error);
        }

        // 原生配置解析后强制保留文字编辑槽位；首次仍排在最前，用户拖拽后由原生顺序接管。
        try {
            Class<?> configParser = Class.forName("fm.d$a", true, targetLoader);
            Method defaultConfig = configParser.getDeclaredMethod("a");
            XposedBridge.hookMethod(defaultConfig, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    param.setResult(injectTextEditConfig(param.getResult()));
                }
            });
            Method parseConfig = configParser.getDeclaredMethod("b", String.class);
            XposedBridge.hookMethod(parseConfig, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    param.setResult(injectTextEditConfig(param.getResult()));
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit config hook skipped: " + error);
        }

        // 定制宫格里的原生“智能整理”文案同步改成“文字编辑”，加回时不会显示错名字。
        try {
            Class<?> optionItem = Class.forName(
                    "com.bytedance.android.input.OptionItemView", true, targetLoader);
            Method setIdKey = optionItem.getDeclaredMethod("setIdKey", String.class);
            XposedBridge.hookMethod(setIdKey, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    if (param.args == null || param.args.length == 0
                            || !(param.args[0] instanceof String)) return;
                    try {
                        if (mTextEditGridItem != null) {
                            mTextEditGridItem.invoke(null, param.thisObject, param.args[0]);
                        }
                    } catch (Throwable error) {
                        Bridge.logError("text edit grid label", unwrap(error));
                    }
                }
            });
            Method setLabel = optionItem.getDeclaredMethod("setLabel", String.class);
            XposedBridge.hookMethod(setLabel, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    try {
                        if (mTextEditGridLabel != null) {
                            mTextEditGridLabel.invoke(null, param.thisObject);
                        }
                    } catch (Throwable error) {
                        Bridge.logError("text edit grid label", unwrap(error));
                    }
                }
            });
            Method setIcon = optionItem.getDeclaredMethod("setIcon", int.class);
            XposedBridge.hookMethod(setIcon, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    try {
                        if (mTextEditGridIcon != null) {
                            mTextEditGridIcon.invoke(null, param.thisObject);
                        }
                    } catch (Throwable error) {
                        Bridge.logError("text edit grid icon", unwrap(error));
                    }
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit grid hook skipped: " + error);
        }

        // 原生拖拽、减号移除、宫格加回都会经过这里，只记录我们槽位的状态。
        try {
            Class<?> toolbarListener = Class.forName("y7.q", true, targetLoader);
            Method reorder = toolbarListener.getDeclaredMethod("a", List.class);
            XposedBridge.hookMethod(reorder, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam param) {
                    if (param.args == null || param.args.length == 0) return;
                    try {
                        if (mTextEditReordered != null) {
                            mTextEditReordered.invoke(null, param.args[0]);
                        }
                    } catch (Throwable error) {
                        Bridge.logError("text edit toolbar reorder", unwrap(error));
                    }
                }
            });
            Method remove = toolbarListener.getDeclaredMethod("b", String.class);
            XposedBridge.hookMethod(remove, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam param) {
                    notifyToolbarVisibility(param.args, false);
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit toolbar listener hook skipped: " + error);
        }
        try {
            Class<?> toolbarManager = Class.forName("y7.u", true, targetLoader);
            Method toggle = toolbarManager.getDeclaredMethod("f", String.class, boolean.class);
            XposedBridge.hookMethod(toggle, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam param) {
                    if (param.args == null || param.args.length < 2
                            || !(param.args[1] instanceof Boolean)) return;
                    notifyToolbarVisibility(param.args, (Boolean) param.args[1]);
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit toolbar toggle hook skipped: " + error);
        }

        // 某些路径通过 p0(...) 直接重建按钮容器，补充一次延迟兜底注入
        try {
            Method p0 = idleClass.getDeclaredMethod("p0", int.class,
                    Class.forName("com.bytedance.common_biz.tool_bar.view.views.CandidateIdleView$e", true, targetLoader),
                    String.class);
            XposedBridge.hookMethod(p0, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    notifyIdleToolbar(param.thisObject);
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit p0 fallback hook skipped: " + error);
        }
        Class<?> imsClass = android.inputmethodservice.InputMethodService.class;
        XposedBridge.hookMethod(imsClass.getMethod("onWindowHidden"), new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                closeTextEditPanel();
            }
        });
        XposedBridge.hookMethod(imsClass.getMethod("onFinishInputView", boolean.class), new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                closeTextEditPanel();
            }
        });
        XposedBridge.hookMethod(imsClass.getMethod(
                "onConfigurationChanged", android.content.res.Configuration.class), new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                notifyTextEditConfigChanged(param.args);
            }
        });
        try {
            Class<?> ivrClass = Class.forName(
                    "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot", true, targetLoader);
            XposedBridge.hookMethod(ivrClass.getMethod(
                    "onConfigurationChanged", android.content.res.Configuration.class), new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    notifyTextEditConfigChanged(param.args);
                }
            });
        } catch (Throwable error) {
            Bridge.log("text edit view config hook skipped: " + error);
        }
        Bridge.log("text edit panel hooks installed");
    }

    private static void notifyTextEditConfigChanged(Object[] args) {
        if (mTextEditConfigChanged == null || args == null || args.length == 0
                || !(args[0] instanceof android.content.res.Configuration)) return;
        try {
            mTextEditConfigChanged.invoke(null, args[0]);
        } catch (Throwable ignored) {
        }
    }

    private static Object injectTextEditConfig(Object config) {
        if (config == null || mTextEditInjectConfig == null) return config;
        try {
            Object result = mTextEditInjectConfig.invoke(null, config);
            return result != null ? result : config;
        } catch (Throwable error) {
            Bridge.logError("text edit inject config", unwrap(error));
            return config;
        }
    }

    private static void notifyToolbarVisibility(Object[] args, boolean added) {
        if (args == null || args.length == 0 || !(args[0] instanceof String)
                || mTextEditVisibility == null) return;
        try {
            mTextEditVisibility.invoke(null, args[0], added);
        } catch (Throwable error) {
            Bridge.logError("text edit toolbar visibility", unwrap(error));
        }
    }

    private static void notifyIdleToolbar(final Object idleView) {
        if (idleView == null || mTextEditIdleRefreshed == null) return;
        try {
            mTextEditIdleRefreshed.invoke(null, idleView);
        } catch (Throwable error) {
            Bridge.logError("text edit toolbar inject", unwrap(error));
        }
        if (idleView instanceof View) {
            final View view = (View) idleView;
            view.postDelayed(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (mTextEditIdleRefreshed != null) mTextEditIdleRefreshed.invoke(null, view);
                    } catch (Throwable ignored) {
                    }
                }
            }, 80L);
        }
    }

    private static void closeTextEditPanel() {
        try {
            if (mTextEditCloseNow != null) mTextEditCloseNow.invoke(null);
        } catch (Throwable ignored) {
        }
    }

    // ---------------------------------------------------------------------
    // Clipboard auto-close (single lightweight click hook, no drawing cost)
    // Official 1.5.10 uses ClipboardHistory.e0 as the synthetic item click
    // listener.  Case 0 commits a clipboard entry; after that we hide the
    // clipboard container through the host's own N0(false, 0, false, u2) path.
    // ---------------------------------------------------------------------
    private static void installClipboardAutoCloseHook() throws Exception {
        final Class<?> listenerClass = Class.forName(
                "com.bytedance.android.input.keyboard.ClipboardHistory.e0", true, targetLoader);
        final Method onClick = listenerClass.getDeclaredMethod("onClick", View.class);
        // 1.5.10: synthetic switch-case field "a":I. 1.5.11 dropped the switch
        // (e0 handles only the clipboard branch), so the field is optional.
        Field caseField = null;
        try {
            Field candidate = listenerClass.getDeclaredField("a");
            candidate.setAccessible(true);
            if (candidate.getType() == int.class) caseField = candidate;
        } catch (Throwable ignored) {
        }
        final Field switchCase = caseField;
        final boolean hasSwitchCase = switchCase != null;
        final Class<?> rootClass = Class.forName(
                "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot", true, targetLoader);
        // The callback interface (jv0.a on 1.5.10 -> iv0.a on 1.5.11) and the
        // implementation class (u2 -> v2) were repackaged. Discover the N0
        // overload from its signature instead of hard-coding either name.
        Method hideMethod = null;
        Class<?> callbackInterface = null;
        for (Method candidate : rootClass.getDeclaredMethods()) {
            if (!"N0".equals(candidate.getName())) continue;
            Class<?>[] types = candidate.getParameterTypes();
            if (types.length == 4 && types[0] == boolean.class && types[1] == int.class
                    && types[2] == boolean.class) {
                hideMethod = candidate;
                callbackInterface = types[3];
                break;
            }
        }
        if (hideMethod == null) throw new NoSuchMethodException("InputViewRoot.N0");
        final Method hideContainer = hideMethod;
        final Class<?> callbackInterfaceFinal = callbackInterface;
        Constructor<?> hideCtor = null;
        for (String candidateName : new String[]{
                "com.bytedance.android.input.keyboard.areacontrol.v2",
                "com.bytedance.android.input.keyboard.areacontrol.u2"}) {
            try {
                Class<?> candidateClass = Class.forName(candidateName, true, targetLoader);
                if (callbackInterfaceFinal.isAssignableFrom(candidateClass)) {
                    hideCtor = candidateClass.getConstructor(rootClass, boolean.class);
                    break;
                }
            } catch (Throwable ignored) {
            }
        }
        if (hideCtor == null) throw new NoSuchMethodException("InputViewRoot hide callback");
        final Constructor<?> hideCallbackCtor = hideCtor;

        XposedBridge.hookMethod(onClick, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                try {
                    if (!"true".equals(Bridge.getConfig("clipboard_auto_close"))) return;
                    if (!listenerClass.isInstance(param.thisObject)) return;
                    if (hasSwitchCase && switchCase.getInt(param.thisObject) != 0) return;
                    if (param.args == null || param.args.length == 0 || !(param.args[0] instanceof View)) return;
                    View root = findInputViewRoot((View) param.args[0], rootClass);
                    if (root == null) return;
                    Object callback = hideCallbackCtor.newInstance(root, false);
                    hideContainer.invoke(root, false, 0, false, callback);
                } catch (Throwable error) {
                    Bridge.logError("clipboard auto-close", unwrap(error));
                }
            }
        });
        Bridge.log("clipboard auto-close hook installed");
    }

    private static View findInputViewRoot(View view, Class<?> rootClass) {
        View current = view;
        for (int depth = 0; current != null && depth < 48; depth++) {
            if (rootClass.isInstance(current)) return current;
            ViewParent parent = current.getParent();
            current = parent instanceof View ? (View) parent : null;
        }
        return null;
    }

    /**
     * Clipboard click-to-top: hook the official item click listener
     * ({@code ClipboardHistory.e0.onClick}) directly in the module bootstrap so
     * it works independently of the donor's filtered LSHook graph.
     */
    private static void installClipboardMoveToTopHook() throws Exception {
        final Class<?> listenerClass = Class.forName(
                "com.bytedance.android.input.keyboard.ClipboardHistory.e0", true, targetLoader);
        Method onClick = listenerClass.getDeclaredMethod("onClick", View.class);
        XposedBridge.hookMethod(onClick, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                try {
                    if (!"true".equals(Bridge.getConfig("clipboard_move_to_top"))) return;
                    Object holderField = getFieldIfPresent(param.thisObject, "b");
                    if (holderField == null) return;
                    Field adapterField = findField(param.thisObject.getClass(), "a");
                    if (adapterField == null) return;
                    Object adapter = adapterField.get(param.thisObject);
                    Class<?> adapterCls = Class.forName(
                            "com.bytedance.android.input.keyboard.ClipboardHistory.ClipboardHistoryItemAdapter",
                            true, targetLoader);
                    Class<?> holderCls = Class.forName(
                            "com.bytedance.android.input.keyboard.ClipboardHistory.ClipboardHistoryItemAdapter$ItemHolder",
                            true, targetLoader);
                    Object holder = holderField;
                    if (!adapterCls.isInstance(adapter) || !holderCls.isInstance(holder)) return;
                    themeManagerClass.getMethod("moveClipboardToTop", holderCls, adapterCls)
                            .invoke(null, holder, adapter);
                } catch (Throwable error) {
                    Bridge.logError("clipboard move-to-top", unwrap(error));
                }
            }
        });
        Bridge.log("clipboard move-to-top hook installed");
    }

    /** Auto-close the common-phrase panel on a plain row tap (official 1.5.11). */
    private static void installCommonPhraseRowCloseHook() throws Exception {
        final Class<?> adapterClass = Class.forName(
                "com.bytedance.android.input.keyboard.commonphrase.CommonPhraseItemAdapter",
                true, targetLoader);
        final Class<?> holderClass = Class.forName(
                "com.bytedance.android.input.keyboard.commonphrase.CommonPhraseItemAdapter$ItemHolder",
                true, targetLoader);
        final Class<?> rootClass = Class.forName(
                "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot", true, targetLoader);
        final Method closeMethod = themeManagerClass.getMethod(
                "closeCommonPhrasePanelByRoot", rootClass);

        Class<?> clickClass = Class.forName(
                "com.bytedance.android.input.fragment.settings.m0", true, targetLoader);
        Method onClick = clickClass.getDeclaredMethod("onClick", View.class);
        XposedBridge.hookMethod(onClick, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                try {
                    if (!"true".equals(Bridge.getConfig("common_phrase_auto_close"))) return;
                    Field caseField = findField(param.thisObject.getClass(), "a");
                    if (caseField == null || caseField.getInt(param.thisObject) != 1) return;
                    Object adapter = findField(param.thisObject.getClass(), "b").get(param.thisObject);
                    Object holder = findField(param.thisObject.getClass(), "c").get(param.thisObject);
                    if (!adapterClass.isInstance(adapter) || !holderClass.isInstance(holder)) return;
                    if (!isPlainPhraseCommitClick(adapter, holder)) return;
                    View clickedView = param.args != null && param.args.length > 0
                            && param.args[0] instanceof View ? (View) param.args[0] : null;
                    if (clickedView == null) return;
                    final View fallback = clickedView;
                    fallback.post(() -> {
                        try {
                            View targetRoot = findInputViewRoot(fallback, rootClass);
                            if (targetRoot == null) targetRoot = findActiveInputViewRoot(rootClass);
                            if (targetRoot != null) closeMethod.invoke(null, targetRoot);
                        } catch (Throwable error) {
                            Bridge.logError("common phrase close fallback", unwrap(error));
                        }
                    });
                } catch (Throwable error) {
                    Bridge.logError("common phrase row close hook", unwrap(error));
                }
            }
        });
        Bridge.log("common phrase row auto-close hook installed");
    }

    private static boolean isPlainPhraseCommitClick(Object adapter, Object holder) {
        try {
            Object phraseView = findField(holder.getClass(), "s").get(holder);
            Object cpView = adapter.getClass().getField("b").get(adapter);
            if (phraseView == null || cpView == null) return false;
            Object selection = cpView.getClass().getMethod("getSelection$app_arm64Release").invoke(cpView);
            boolean selMode = findField(selection.getClass(), "d").getBoolean(selection);
            if (selMode) return false;
            Object rowBlocked = cpView.getClass().getMethod("getRowClicksBlocked$app_arm64Release").invoke(cpView);
            if (Boolean.TRUE.equals(rowBlocked)) return false;
            boolean expanded = findField(holder.getClass(), "n").getBoolean(holder);
            if (expanded) return false;
            Object inner = findField(holder.getClass(), "k").get(holder);
            Object outer = findField(holder.getClass(), "l").get(holder);
            float innerX = inner instanceof View ? ((View) inner).getTranslationX() : 0f;
            float outerX = outer instanceof View ? ((View) outer).getTranslationX() : 0f;
            float openOffset = findField(holder.getClass(), "o").getFloat(holder);
            return Math.abs(innerX) <= 0.5f && Math.abs(outerX - openOffset) <= 0.5f;
        } catch (Throwable ignored) {
            return true;
        }
    }

    private static void installCommonPhraseAutoCloseHook() throws Exception {
        final Class<?> rootClass = Class.forName(
                "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot", true, targetLoader);
        final Method closeMethod = themeManagerClass.getMethod(
                "closeCommonPhrasePanelByRoot", rootClass);
        Class<?> jniClass = Class.forName("com.bytedance.android.doubaoime.KeyboardJni", true, targetLoader);
        Method doCommit5 = jniClass.getMethod("DoCommit",
                String.class, int.class, String.class, String.class, String.class);
        XposedBridge.hookMethod(doCommit5, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                try {
                    if (!"true".equals(Bridge.getConfig("common_phrase_auto_close"))) return;
                    if (param.args == null || param.args.length < 3
                            || !"common_phrase".equals(param.args[2])) return;
                    View root = findActiveInputViewRoot(rootClass);
                    if (root == null) return;
                    root.post(() -> {
                        try {
                            closeMethod.invoke(null, root);
                        } catch (Throwable error) {
                            Bridge.logError("common phrase close post", unwrap(error));
                        }
                    });
                } catch (Throwable error) {
                    Bridge.logError("common phrase auto-close", unwrap(error));
                }
            }
        });
        Bridge.log("common phrase auto-close hook installed (DoCommit[common_phrase])");
    }

    private static View findActiveInputViewRoot(Class<?> rootClass) {
        try {
            Class<?> imeServiceCls = Class.forName("com.bytedance.android.doubaoime.ImeService", true, targetLoader);
            Object inputView = imeServiceCls.getField("P").get(null);
            if (inputView instanceof View) {
                View found = findDescendantView((View) inputView, rootClass);
                if (found != null) return found;
            }
        } catch (Throwable ignored) {
        }
        try {
            Object service = Bridge.imeService();
            if (service instanceof android.inputmethodservice.InputMethodService) {
                android.view.View win = ((android.inputmethodservice.InputMethodService) service)
                        .getWindow().getWindow().getDecorView();
                return findDescendantView(win, rootClass);
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static View findDescendantView(View view, Class<?> cls) {
        if (view == null) return null;
        if (cls.isInstance(view) && view.isShown()) return view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                View found = findDescendantView(group.getChildAt(i), cls);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static Object getFieldIfPresent(Object target, String name) {
        if (target == null) return null;
        Field f = findField(target.getClass(), name);
        if (f == null) return null;
        try {
            return f.get(target);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Field findField(Class<?> type, String name) {
        for (Class<?> c = type; c != null; c = c.getSuperclass()) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (NoSuchFieldException ignored) {
            }
        }
        return null;
    }

    // ---------------------------------------------------------------------
    // Landscape 9-key numeric keyboard: full-width number area, no split
    // symbol panel, and no native SymbolLayout split. Integrated from the
    // previous "豆包横屏9键数字模块" and retargeted to official 1.5.10.
    // ---------------------------------------------------------------------
    private static void ensureLandscapeDefaults(Context context) {
        try {
            SharedPreferences prefs = context.getSharedPreferences("swipe_preferences", Context.MODE_PRIVATE);
            if (!prefs.contains("landscape_numeric_initialized")) {
                prefs.edit()
                        .putString("landscape_numeric_initialized", "true")
                        .putString("landscape_numeric_fullwidth", "true")
                        .commit();
                Bridge.log("landscape numeric full-width default enabled");
            }
        } catch (Throwable error) {
            Bridge.logError("seed landscape defaults", error);
        }
    }

    private static final ThreadLocal<Boolean> closingRecentSymbol = new ThreadLocal<>();
    private static volatile long lastRecentSymbolNativeCloseAt;

    private static void installNumberSymbolBarGuard() throws Exception {
        final Class<?> jniClass = Class.forName("com.bytedance.android.doubaoime.KeyboardJni", true, targetLoader);
        Method notify = jniClass.getDeclaredMethod("notifyCandidateBarSymbolRecent",
                boolean.class, String[].class, String[].class, boolean.class);
        XposedBridge.hookMethod(notify, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                try {
                    if ("true".equals(Bridge.getConfig("number_symbol_bar_enabled"))) return;
                    param.args[0] = Boolean.FALSE;
                    param.args[3] = Boolean.TRUE;
                    long now = System.currentTimeMillis();
                    if (now - lastRecentSymbolNativeCloseAt > 800L
                            && !Boolean.TRUE.equals(closingRecentSymbol.get())) {
                        lastRecentSymbolNativeCloseAt = now;
                        closingRecentSymbol.set(Boolean.TRUE);
                        try {
                            Method getJni = jniClass.getMethod("getKeyboardJni");
                            Object jni = getJni.invoke(null);
                            if (jni != null) {
                                jniClass.getMethod("onCandidateBarRecentSymbolClose").invoke(jni);
                            }
                        } finally {
                            closingRecentSymbol.remove();
                        }
                    }
                } catch (Throwable error) {
                    Bridge.logError("number symbol bar guard", error);
                }
            }
        });
        Bridge.log("number symbol bar default-close guard installed");
    }

    private static void installLandscapeNumericJavaHook() throws Exception {
        final Class<?> rootClass = Class.forName(
                "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot", true, targetLoader);
        // Official 1.5.10 renamed the donor's S()/z() pair to e0()/G().
        final Method predicate = rootClass.getDeclaredMethod("e0");
        final Method boardName = rootClass.getDeclaredMethod("G");
        XposedBridge.hookMethod(predicate, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                try {
                    Object result = param.getResult();
                    if (!(result instanceof Boolean) || !((Boolean) result)) return;
                    String name = null;
                    Object value = boardName.invoke(null);
                    if (value instanceof String) name = (String) value;
                    if (name == null || "key_number".equals(name) || "key_number_from26".equals(name)) {
                        param.setResult(Boolean.FALSE);
                    }
                } catch (Throwable error) {
                    Bridge.logError("landscape numeric predicate hook", error);
                }
            }
        });
        Bridge.log("landscape numeric Java hook installed (e0/G)");
    }

    private static void loadLandscapeNative(Context context) {
        if (landscapeNativeLoaded) return;
        synchronized (RuntimeBootstrap.class) {
            if (landscapeNativeLoaded) return;
            Throwable last = null;
            try {
                System.loadLibrary("doubao_ime_patch");
                landscapeNativeLoaded = true;
                Bridge.log("landscape native loaded via System.loadLibrary");
                return;
            } catch (Throwable error) {
                last = error;
            }
            List<String> candidates = new ArrayList<>();
            try {
                java.security.CodeSource source = RuntimeBootstrap.class.getProtectionDomain().getCodeSource();
                if (source != null && source.getLocation() != null) {
                    String path = URLDecoder.decode(source.getLocation().getPath(), "UTF-8");
                    if (path.startsWith("file:")) path = path.substring(5);
                    if (path.startsWith("//")) path = path.substring(2);
                    addNativeCandidates(candidates, new File(path));
                }
            } catch (Throwable error) {
                last = error;
            }
            try {
                String loaderText = RuntimeBootstrap.class.getClassLoader().toString();
                int from = 0;
                while (true) {
                    int start = loaderText.indexOf("zip file \"", from);
                    if (start < 0) break;
                    int begin = start + "zip file \"".length();
                    int end = loaderText.indexOf('"', begin);
                    if (end <= begin) break;
                    addNativeCandidates(candidates, new File(loaderText.substring(begin, end)));
                    from = end + 1;
                }
            } catch (Throwable ignored) {
            }
            try {
                ClassLoader ownLoader = RuntimeBootstrap.class.getClassLoader();
                addUrlApkCandidate(candidates, ownLoader.getResource("assets/xposed_init"));
                addUrlApkCandidate(candidates, ownLoader.getResource("AndroidManifest.xml"));
            } catch (Throwable ignored) {
            }
            try {
                ApplicationInfo info = context.getPackageManager()
                        .getApplicationInfo("work.doubao.gesture", 0);
                if (info != null && info.nativeLibraryDir != null) {
                    candidates.add(new File(info.nativeLibraryDir, "libdoubao_ime_patch.so").getAbsolutePath());
                }
            } catch (Throwable ignored) {
            }
            try {
                Object pathList = null;
                for (Class<?> type = RuntimeBootstrap.class.getClassLoader().getClass();
                     type != null && pathList == null; type = type.getSuperclass()) {
                    try {
                        Field field = type.getDeclaredField("pathList");
                        field.setAccessible(true);
                        pathList = field.get(RuntimeBootstrap.class.getClassLoader());
                    } catch (NoSuchFieldException ignored) {
                    }
                }
                if (pathList != null) {
                    Field dirsField = pathList.getClass().getDeclaredField("nativeLibraryDirectories");
                    dirsField.setAccessible(true);
                    Object dirs = dirsField.get(pathList);
                    if (dirs instanceof Iterable) {
                        for (Object dir : (Iterable<?>) dirs) {
                            if (dir instanceof File) {
                                candidates.add(new File((File) dir, "libdoubao_ime_patch.so").getAbsolutePath());
                            }
                        }
                    } else if (dirs instanceof Object[]) {
                        for (Object dir : (Object[]) dirs) {
                            if (dir instanceof File) {
                                candidates.add(new File((File) dir, "libdoubao_ime_patch.so").getAbsolutePath());
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {
            }
            for (String candidate : candidates) {
                try {
                    File file = new File(candidate);
                    if (!file.isFile()) continue;
                    System.load(file.getAbsolutePath());
                    landscapeNativeLoaded = true;
                    Bridge.log("landscape native loaded: " + file.getAbsolutePath());
                    return;
                } catch (Throwable error) {
                    last = error;
                }
            }
            Bridge.logError("landscape native load failed", last == null
                    ? new IllegalStateException("libdoubao_ime_patch.so not found") : last);
        }
    }

    private static void addNativeCandidates(List<String> out, File apkOrDir) {
        if (apkOrDir == null) return;
        try {
            File dir = apkOrDir.isDirectory() ? apkOrDir : apkOrDir.getParentFile();
            if (dir == null) return;
            out.add(new File(dir, "lib/arm64/libdoubao_ime_patch.so").getAbsolutePath());
            out.add(new File(dir, "lib/arm64-v8a/libdoubao_ime_patch.so").getAbsolutePath());
            out.add(new File(dir, "libdoubao_ime_patch.so").getAbsolutePath());
        } catch (Throwable ignored) {
        }
    }

    private static void addUrlApkCandidate(List<String> out, java.net.URL url) {
        if (url == null) return;
        try {
            String text = url.toString();
            int bang = text.indexOf("!/");
            if (bang > 0) text = text.substring(0, bang);
            if (text.startsWith("jar:")) text = text.substring(4);
            if (text.startsWith("file:")) text = text.substring(5);
            if (text.startsWith("//")) text = text.substring(2);
            text = URLDecoder.decode(text, "UTF-8");
            addNativeCandidates(out, new File(text));
        } catch (Throwable ignored) {
        }
    }

    // ---------------------------------------------------------------------
    // Settings activity + about entry
    // ---------------------------------------------------------------------
    private static boolean wantsSettingsUi(Object activityObject) {
        if (!(activityObject instanceof Activity)) return false;
        Intent intent = ((Activity) activityObject).getIntent();
        return intent != null && intent.getBooleanExtra(EXTRA_OPEN, false);
    }

    private static void installSettingsHooks() throws Exception {
        // ImeZLinkDeepLinkActivity extends plain Activity and runs in the main
        // process.  It normally calls super.onCreate(), logs the (empty) deep
        // link and immediately finish()es.  For our explicit intent we switch
        // to the application theme, defer that one finish(), then replace the
        // empty content with the recovered settings UI.
        Method finish = Activity.class.getDeclaredMethod("finish");
        XposedBridge.hookMethod(finish, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                if (!wantsSettingsUi(param.thisObject)) return;
                Activity activity = (Activity) param.thisObject;
                synchronized (SETTINGS_ACTIVITIES) {
                    if (!SETTINGS_ACTIVITIES.containsKey(activity)) {
                        param.setResult(null);
                    }
                }
            }
        });

        Method onCreate = settingsActivityClass.getDeclaredMethod("onCreate", Bundle.class);
        XposedBridge.hookMethod(onCreate, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                if (!wantsSettingsUi(param.thisObject)) return;
                Activity activity = (Activity) param.thisObject;
                try {
                    int theme = activity.getApplicationInfo().theme;
                    if (theme != 0) activity.setTheme(theme);
                } catch (Throwable error) {
                    Bridge.logError("set settings activity theme", error);
                }
            }

            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                if (!wantsSettingsUi(param.thisObject)) return;
                Activity activity = (Activity) param.thisObject;
                try {
                    mCreateSettingsUi.invoke(null, activity);
                    synchronized (SETTINGS_ACTIVITIES) {
                        SETTINGS_ACTIVITIES.put(activity, Boolean.TRUE);
                    }
                    Bridge.log("donor settings UI attached");
                } catch (Throwable error) {
                    Throwable cause = unwrap(error);
                    Bridge.logError("attach donor settings UI", cause);
                    try {
                        Toast.makeText(activity, "下滑手势界面加载失败：" + cause,
                                Toast.LENGTH_LONG).show();
                        synchronized (SETTINGS_ACTIVITIES) {
                            SETTINGS_ACTIVITIES.put(activity, Boolean.TRUE);
                        }
                        activity.finish();
                    } catch (Throwable ignored) {
                    }
                }
            }
        });

        Method onDestroy = Activity.class.getDeclaredMethod("onDestroy");
        XposedBridge.hookMethod(onDestroy, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                if (!(param.thisObject instanceof Activity)) return;
                Activity activity = (Activity) param.thisObject;
                boolean ours;
                synchronized (SETTINGS_ACTIVITIES) {
                    ours = SETTINGS_ACTIVITIES.remove(activity) != null;
                }
                if (ours) {
                    try {
                        if (mClearSettingsRefs != null) mClearSettingsRefs.invoke(null);
                    } catch (Throwable error) {
                        Bridge.logError("clear donor settings refs", unwrap(error));
                    }
                }
            }
        });

        Method onActivityResult = Activity.class.getDeclaredMethod("onActivityResult",
                int.class, int.class, Intent.class);
        XposedBridge.hookMethod(onActivityResult, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                if (!(param.thisObject instanceof Activity) || param.args == null
                        || param.args.length < 3) return;
                try {
                    Activity activity = (Activity) param.thisObject;
                    int requestCode = ((Number) param.args[0]).intValue();
                    int resultCode = ((Number) param.args[1]).intValue();
                    Intent data = param.args[2] instanceof Intent ? (Intent) param.args[2] : null;
                    if (SettingsAugment.onActivityResult(activity, requestCode, resultCode, data)) {
                        param.setResult(null);
                    }
                } catch (Throwable error) {
                    Bridge.logError("settings backup result", error);
                }
            }
        });
    }

    public static void launchSettings(Context context) {
        if (context == null) return;
        try {
            Intent intent = new Intent();
            intent.setClassName(TARGET_PACKAGE, SETTINGS_ACTIVITY);
            intent.putExtra(EXTRA_OPEN, true);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
        } catch (Throwable error) {
            Bridge.logError("launch settings activity", error);
        }
    }

    private static void installOpenSettingsRedirect() throws Exception {
        Method open = functionManagerClass.getDeclaredMethod("OpenSwipeSettings");
        XposedBridge.hookMethod(open, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) {
                launchSettings(appContext);
                param.setResult(null);
            }
        });
    }

    private static void installAboutEntry() throws Exception {
        Method onCreateView = aboutFragmentClass.getDeclaredMethod("onCreateView",
                LayoutInflater.class, ViewGroup.class, Bundle.class);
        XposedBridge.hookMethod(onCreateView, new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) {
                if (param.getResult() instanceof View) {
                    try {
                        addAboutRow((View) param.getResult());
                    } catch (Throwable error) {
                        Bridge.logError("inject about entry", error);
                    }
                }
            }
        });
    }

    private static void addAboutRow(View root) throws Exception {
        if (root == null || root.findViewWithTag(ENTRY_TAG) != null) return;
        Context context = root.getContext();
        int id = context.getResources().getIdentifier("dev_options_info", "id", TARGET_PACKAGE);
        View anchor = id == 0 ? null : root.findViewById(id);
        if (anchor == null || !(anchor.getParent() instanceof ViewGroup)) {
            Bridge.log("about anchor dev_options_info not found");
            return;
        }
        ViewGroup parent = (ViewGroup) anchor.getParent();
        View entry = null;
        try {
            Class<?> itemClass = Class.forName("com.obric.oui.lisitem.OListItemGeneral", true, targetLoader);
            Constructor<?> ctor = itemClass.getConstructor(Context.class);
            entry = (View) ctor.newInstance(context);
            itemClass.getMethod("setTitleString", CharSequence.class).invoke(entry, "下滑手势");
        } catch (Throwable ignored) {
            entry = null;
        }
        if (entry == null) {
            TextView tv = new TextView(context);
            tv.setText("下滑手势");
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17);
            tv.setGravity(Gravity.CENTER_VERTICAL);
            tv.setPadding(dp(context, 20), dp(context, 18), dp(context, 20), dp(context, 18));
            tv.setTextColor(anchor instanceof TextView ? ((TextView) anchor).getCurrentTextColor()
                    : Color.DKGRAY);
            TypedValue background = new TypedValue();
            if (context.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, background, true)) {
                tv.setBackgroundResource(background.resourceId);
            }
            tv.setClickable(true);
            tv.setFocusable(true);
            entry = tv;
        }
        entry.setTag(ENTRY_TAG);
        entry.setEnabled(true);
        entry.setClickable(true);
        entry.setFocusable(true);
        ViewGroup.LayoutParams lp = anchor.getLayoutParams();
        if (lp instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams mlp = new ViewGroup.MarginLayoutParams((ViewGroup.MarginLayoutParams) lp);
            mlp.width = ViewGroup.LayoutParams.MATCH_PARENT;
            mlp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
            entry.setLayoutParams(mlp);
        } else {
            entry.setLayoutParams(new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        entry.setOnClickListener(v -> launchSettings(v.getContext()));
        parent.addView(entry, parent.indexOfChild(anchor) + 1);
        Bridge.log("about entry injected");
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    // ---------------------------------------------------------------------
    // Original donor runtime hooks, filtered by HookPolicy.
    // ---------------------------------------------------------------------
    private static void installOriginalDonorHooks() {
        try {
            Method installAll = lshookClass.getMethod("installAll", String.class, String.class);
            installAll.invoke(null, "", "");
            Bridge.log("donor hooks: " + Bridge.diagnostics());
        } catch (Throwable error) {
            Bridge.logError("donor installAll", unwrap(error));
        }
    }

    private static Throwable unwrap(Throwable error) {
        Throwable cause = error;
        while (cause instanceof java.lang.reflect.InvocationTargetException && cause.getCause() != null) {
            cause = cause.getCause();
        }
        return cause;
    }
}
