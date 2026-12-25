package work.doubao.gesture.runtime;

import android.content.Context;
import android.os.SystemClock;
import android.util.Log;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.view.inputmethod.InputConnection;

import java.lang.reflect.Field;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;

/**
 * Adapter between the recovered donor runtime (loaded in a child DexClassLoader)
 * and the LSPosed legacy Xposed bridge.  The donor's LSHook used LSPlant's native
 * trampoline; its patched doHook() now calls install() below.
 */
public final class Bridge {
    public static final String TAG = "DoubaoGesture";

    private static final ConcurrentHashMap<String, String> CONFIG = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, int[]> COLOR_OVERRIDES = new ConcurrentHashMap<>();
    private static final ThreadLocal<ArrayDeque<Boolean>> AFTER_STACK =
            ThreadLocal.withInitial(ArrayDeque::new);

    public static final AtomicInteger hookAttempts = new AtomicInteger();
    public static final AtomicInteger hookInstalled = new AtomicInteger();
    public static final AtomicInteger hookFailed = new AtomicInteger();
    public static final AtomicInteger callbackErrors = new AtomicInteger();
    private static volatile String lastError = "";

    private static volatile int currentKeycode;
    private static volatile boolean swipeInProgress;
    private static volatile Context appContext;
    private static volatile Object cachedJni;
    private static volatile Method mGetKeyboardJni;
    private static volatile Method mGetCurrentKbdType;
    private static volatile Method mStopAndCommit;
    private static volatile Method mGetService;
    private static volatile Method mGetInputConnection;
    private static volatile Method mPinyinShownInEditor;
    private static volatile boolean mPinyinShownInEditorChecked;
    private static volatile int kbdTypeCache = -2;
    private static volatile long kbdTypeAt;
    private static volatile boolean hasSwipeSymbols;

    private Bridge() {
    }

    public static void attachContext(Context context) {
        if (context != null) {
            appContext = context.getApplicationContext() != null
                    ? context.getApplicationContext() : context;
        }
    }

    public static Context context() {
        return appContext;
    }

    public static void log(String message) {
        try {
            Log.i(TAG, message);
        } catch (Throwable ignored) {
        }
    }

    public static void logError(String message, Throwable error) {
        lastError = message + ": " + error;
        try {
            Log.e(TAG, message, error);
        } catch (Throwable ignored) {
        }
    }

    public static String diagnostics() {
        return "hooks=" + hookInstalled.get() + "/" + hookAttempts.get()
                + " failed=" + hookFailed.get() + " callbackErrors=" + callbackErrors.get()
                + (lastError.isEmpty() ? "" : " last=" + lastError);
    }

    // ---------------------------------------------------------------------
    // Called by the patched swipe.LSHook.doHook(Member, LSHook, Method).
    // ---------------------------------------------------------------------
    public static Object install(Member target, Object hookObject) {
        if (!(target instanceof Method) && !(target instanceof Constructor)) {
            return null;
        }
        if (hookObject == null) {
            return null;
        }
        hookAttempts.incrementAndGet();
        final String tag = stringField(hookObject, "tag", "?");
        if (!HookPolicy.allow(tag)) {
            log("skip hook " + tag);
            return null;
        }
        final Member targetMember = target;
        final boolean targetStatic = targetMember instanceof Method
                && Modifier.isStatic(targetMember.getModifiers());
        final Class<?> targetReturnType = targetMember instanceof Method
                ? ((Method) targetMember).getReturnType() : void.class;
        try {
            // Cache the donor hook's callback objects and reflective methods
            // once at installation time.  Looking them up in every key frame
            // was a major source of typing latency.
            final int expectedArity = intField(hookObject, "expectedArity", -1);
            final Object beforeCallback = field(hookObject, "before");
            final Object afterCallback = field(hookObject, "after");
            final Method afterMethod = afterCallback == null ? null
                    : findOneParamMethod(afterCallback.getClass(), "after");
            if (afterMethod != null) afterMethod.setAccessible(true);
            XposedBridge.hookMethod(targetMember, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam param) {
                    ArrayDeque<Boolean> stack = AFTER_STACK.get();
                    boolean handled = false;
                    try {
                        Object[] all = allArgs(param, targetStatic);
                        int expected = expectedArity < 0 ? all.length : expectedArity;
                        if (expected != all.length) {
                            logError("arity mismatch for " + tag + " expected=" + expected
                                    + " actual=" + all.length, new IllegalArgumentException("arity"));
                        } else {
                            Object before = beforeCallback;
                            if (before != null) {
                                Invocation invocation = invokeBefore(before, all);
                                // The donor callbacks receive the live argument array and may
                                // rewrite parameters (e.g. prepareSwipeSymbol edits drawText's
                                // caption).  Propagate those edits to the real hook parameter.
                                if (!targetStatic && param.args != null) {
                                    System.arraycopy(all, 1, param.args, 0, param.args.length);
                                }
                                if (invocation.handled) {
                                    handled = true;
                                    Object result = invocation.result;
                                    if (result == null && targetReturnType.isPrimitive()
                                            && targetReturnType != void.class) {
                                        result = defaultValue(targetReturnType);
                                    }
                                    param.setResult(result);
                                }
                            }
                        }
                    } catch (Throwable error) {
                        callbackErrors.incrementAndGet();
                        logError("before callback failed: " + tag, unwrap(error));
                    } finally {
                        stack.push(handled);
                    }
                }

                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    ArrayDeque<Boolean> stack = AFTER_STACK.get();
                    Boolean handled = stack.isEmpty() ? null : stack.pop();
                    if (handled != null && handled) {
                        return;
                    }
                    if (param.hasThrowable()) {
                        return;
                    }
                    try {
                        if (afterCallback == null || afterMethod == null) {
                            return;
                        }
                        Object[] all = allArgs(param, targetStatic);
                        int expected = expectedArity < 0 ? all.length : expectedArity;
                        if (expected != all.length) {
                            return;
                        }
                        afterMethod.invoke(afterCallback, new Object[]{all});
                    } catch (Throwable error) {
                        callbackErrors.incrementAndGet();
                        logError("after callback failed: " + tag, unwrap(error));
                    }
                }
            });
            hookInstalled.incrementAndGet();
            log("hook installed: " + tag + " -> " + targetMember.getDeclaringClass().getName()
                    + "#" + targetMember.getName());
            return targetMember;
        } catch (Throwable error) {
            hookFailed.incrementAndGet();
            logError("hook failed: " + tag + " -> " + target, unwrap(error));
            return null;
        }
    }

    private static Object[] allArgs(XC_MethodHook.MethodHookParam param, boolean targetStatic) {
        Object[] raw = param.args == null ? new Object[0] : param.args;
        if (targetStatic) {
            return raw;
        }
        Object[] all = new Object[raw.length + 1];
        all[0] = param.thisObject;
        System.arraycopy(raw, 0, all, 1, raw.length);
        return all;
    }

    private static final class Invocation {
        boolean handled;
        Object result;
    }

    private static Invocation invokeBefore(Object before, Object[] args) throws Exception {
        Method m = null;
        for (Method candidate : before.getClass().getMethods()) {
            if (candidate.getName().equals("before") && candidate.getParameterTypes().length == 2) {
                m = candidate;
                break;
            }
        }
        if (m == null) {
            throw new NoSuchMethodException("before(Object[], Decision)");
        }
        Class<?> decisionClass = m.getParameterTypes()[1];
        Object decision = decisionClass.getDeclaredConstructor().newInstance();
        m.setAccessible(true);
        m.invoke(before, args, decision);
        Invocation out = new Invocation();
        Field handled = decisionClass.getField("handled");
        Field value = decisionClass.getField("value");
        out.handled = handled.getBoolean(decision);
        out.result = value.get(decision);
        return out;
    }

    private static Method findOneParamMethod(Class<?> type, String name) {
        for (Method candidate : type.getMethods()) {
            if (candidate.getName().equals(name) && candidate.getParameterTypes().length == 1) {
                return candidate;
            }
        }
        return null;
    }

    private static Object field(Object owner, String name) throws Exception {
        Field f = owner.getClass().getField(name);
        f.setAccessible(true);
        return f.get(owner);
    }

    private static String stringField(Object owner, String name, String fallback) {
        try {
            Object value = field(owner, name);
            return value == null ? fallback : String.valueOf(value);
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    private static int intField(Object owner, String name, int fallback) {
        try {
            Object value = field(owner, name);
            return value instanceof Number ? ((Number) value).intValue() : fallback;
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    private static Object defaultValue(Class<?> type) {
        if (type == boolean.class) return Boolean.FALSE;
        if (type == byte.class) return (byte) 0;
        if (type == short.class) return (short) 0;
        if (type == int.class) return 0;
        if (type == long.class) return 0L;
        if (type == float.class) return 0f;
        if (type == double.class) return 0d;
        if (type == char.class) return '\0';
        return null;
    }

    private static Throwable unwrap(Throwable error) {
        if (error instanceof InvocationTargetException && error.getCause() != null) {
            return error.getCause();
        }
        return error;
    }

    // ---------------------------------------------------------------------
    // NativeManager compatibility surface
    // ---------------------------------------------------------------------
    public static int getCurrentKeycode() {
        return currentKeycode;
    }

    public static void setCurrentKeycode(int code) {
        currentKeycode = code;
    }

    public static void resetCurrentKeycode() {
        currentKeycode = 0;
    }

    public static void setSwipeInProgress(boolean value) {
        swipeInProgress = value;
    }

    public static boolean isSwipeInProgress() {
        return swipeInProgress;
    }

    public static void putConfig(String key, String value) {
        if (key == null) return;
        if (value == null || value.isEmpty() || "none".equals(value)) {
            CONFIG.remove(key);
        } else {
            CONFIG.put(key, value);
        }
        if (key.startsWith("swipe_symbol_")) refreshSwipeSymbolFlag();
    }

    private static void refreshSwipeSymbolFlag() {
        boolean found = false;
        for (Map.Entry<String, String> entry : CONFIG.entrySet()) {
            String key = entry.getKey();
            if (!key.startsWith("swipe_symbol_")) continue;
            if (key.startsWith("swipe_symbol_color_") || key.startsWith("swipe_symbol_offset_")
                    || key.equals("swipe_symbol_size") || key.startsWith("swipe_symbol_size_")) continue;
            String value = entry.getValue();
            if (value != null && !value.isEmpty() && !"none".equals(value)) {
                found = true;
                break;
            }
        }
        hasSwipeSymbols = found;
    }

    public static boolean hasSwipeSymbols() {
        return hasSwipeSymbols;
    }

    public static String getConfig(String key) {
        String value = key == null ? null : CONFIG.get(key);
        return value == null ? "none" : value;
    }

    public static void setColorOverride(String name, int light, int dark) {
        if (name != null) {
            COLOR_OVERRIDES.put(name, new int[]{light, dark});
        }
    }

    public static Map<String, int[]> colorOverrides() {
        return new HashMap<>(COLOR_OVERRIDES);
    }

    // ---------------------------------------------------------------------
    // Host reflection helpers (target is official Doubao IME 1.5.10)
    // ---------------------------------------------------------------------
    public static Object keyboardJni() {
        Object cached = cachedJni;
        if (cached != null) return cached;
        synchronized (Bridge.class) {
            if (cachedJni != null) return cachedJni;
            try {
                ClassLoader loader = RuntimeBootstrap.targetLoader();
                Class<?> c = Class.forName("com.bytedance.android.doubaoime.KeyboardJni", true, loader);
                mGetKeyboardJni = c.getMethod("getKeyboardJni");
                mGetCurrentKbdType = c.getMethod("getCurrentKbdType");
                mStopAndCommit = c.getMethod("stopInputAndCommitPinyin");
                mGetService = c.getMethod("getService");
                Object value = mGetKeyboardJni.invoke(null);
                if (value != null) cachedJni = value;
                return value;
            } catch (Throwable error) {
                return null;
            }
        }
    }

    public static int currentKbdType() {
        long now = SystemClock.uptimeMillis();
        int cached = kbdTypeCache;
        if (cached != -2 && now - kbdTypeAt < 150L) return cached;
        return refreshKbdType();
    }

    /**
     * Drops the cached board type.  Call this right before the host may
     * switch boards (e.g. on touch up for the 123 / 返回 keys) so the next
     * draw reads the new native type instead of the previous board's.
     */
    public static void invalidateKbdType() {
        kbdTypeCache = -2;
        kbdTypeAt = 0L;
    }

    /** Forces a native board-type read; used at touch DOWN and after keyboard switches. */
    public static int refreshKbdType() {
        try {
            Object jni = keyboardJni();
            if (jni == null || mGetCurrentKbdType == null) return -1;
            Object value = mGetCurrentKbdType.invoke(jni);
            int type = value instanceof Integer ? (Integer) value : -1;
            kbdTypeCache = type;
            kbdTypeAt = SystemClock.uptimeMillis();
            return type;
        } catch (Throwable error) {
            return -1;
        }
    }

    public static Object imeService() {
        try {
            if (mGetService == null) keyboardJni();
            return mGetService == null ? null : mGetService.invoke(null);
        } catch (Throwable error) {
            return null;
        }
    }

    public static void stopInputAndCommitPinyin() {
        try {
            Object jni = keyboardJni();
            if (jni != null && mStopAndCommit != null) {
                mStopAndCommit.invoke(jni);
            }
        } catch (Throwable error) {
            logError("stopInputAndCommitPinyin", unwrap(error));
        }
    }

    public static void commitText(String text) {
        if (text == null || text.isEmpty()) return;
        try {
            Object service = imeService();
            if (service == null) return;
            Method getIc = service.getClass().getMethod("getCurrentInputConnection");
            Object ic = getIc.invoke(service);
            if (ic == null) return;
            Method commit = ic.getClass().getMethod("commitText", CharSequence.class, int.class);
            commit.invoke(ic, text, 1);
        } catch (Throwable error) {
            logError("commitText", unwrap(error));
        }
    }

    /**
     * Host's "显示在输入框" mode (pinyin preedit is applied to the editor, so the
     * host's ACTION_DOWN handling rewrites the preedit and collapses the selection).
     * Returns null when the host method cannot be resolved so callers can stay on
     * the conservative hold path.
     */
    public static Boolean pinyinShownInEditor() {
        try {
            if (!mPinyinShownInEditorChecked) {
                synchronized (Bridge.class) {
                    if (!mPinyinShownInEditorChecked) {
                        try {
                            Class<?> c = Class.forName("com.bytedance.android.input.common.g",
                                    true, RuntimeBootstrap.targetLoader());
                            mPinyinShownInEditor = c.getMethod("g");
                        } catch (Throwable ignored) {
                            mPinyinShownInEditor = null;
                        }
                        mPinyinShownInEditorChecked = true;
                    }
                }
            }
            if (mPinyinShownInEditor == null) return null;
            Object value = mPinyinShownInEditor.invoke(null);
            return value instanceof Boolean ? (Boolean) value : null;
        } catch (Throwable error) {
            return null;
        }
    }

    /**
     * True when the current editor has a non-empty text selection (start != end).
     * Read-only: used before a swipe-capable key is allowed to reach the host IME,
     * so the host's ACTION_DOWN handling cannot rewrite the selected composing text.
     */
    public static boolean hasTextSelection() {
        try {
            Object service = imeService();
            if (service == null) return false;
            Method getIc = mGetInputConnection;
            if (getIc == null) {
                getIc = service.getClass().getMethod("getCurrentInputConnection");
                mGetInputConnection = getIc;
            }
            Object connection = getIc.invoke(service);
            if (!(connection instanceof InputConnection)) return false;
            ExtractedText extracted = ((InputConnection) connection)
                    .getExtractedText(new ExtractedTextRequest(), 0);
            if (extracted == null || extracted.text == null) return false;
            int start = extracted.selectionStart;
            int end = extracted.selectionEnd;
            return start >= 0 && end >= 0 && start != end;
        } catch (Throwable error) {
            return false;
        }
    }

    public static boolean setTranslateCursorText(String before, String after) {
        try {
            Object jni = keyboardJni();
            if (jni == null) return false;
            Method a = jni.getClass().getMethod("setTextBeforeCursor", String.class);
            Method b = jni.getClass().getMethod("setTextAfterCursor", String.class);
            a.invoke(jni, before == null ? "" : before);
            b.invoke(jni, after == null ? "" : after);
            return true;
        } catch (Throwable error) {
            logError("setTranslateCursorText", unwrap(error));
            return false;
        }
    }
}
