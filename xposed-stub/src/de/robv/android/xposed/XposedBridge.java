package de.robv.android.xposed;

import java.lang.reflect.Member;

/** Compile-time stub; the real class is supplied by LSPosed at runtime. */
public final class XposedBridge {
    private XposedBridge() {}
    public static XC_MethodHook.Unhook hookMethod(Member hookMethod, XC_MethodHook callback) {
        throw new UnsupportedOperationException("stub");
    }
    public static void log(String text) {}
    public static void log(Throwable t) {}
    public static boolean unhook(Member hookMethod) { return false; }
}
