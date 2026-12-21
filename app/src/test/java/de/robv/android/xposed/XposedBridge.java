package de.robv.android.xposed;

import java.lang.reflect.Member;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Functional JVM stand-in for testing Bridge without ART/LSPosed. */
public final class XposedBridge {
    private static final Map<Member, List<XC_MethodHook>> HOOKS = new HashMap<>();

    private XposedBridge() {}

    public static XC_MethodHook.Unhook hookMethod(Member method, XC_MethodHook callback) {
        HOOKS.computeIfAbsent(method, ignored -> new ArrayList<>()).add(callback);
        return callback.new Unhook();
    }

    public static List<XC_MethodHook> hooks(Member method) {
        return HOOKS.getOrDefault(method, new ArrayList<>());
    }

    public static void reset() {
        HOOKS.clear();
    }

    public static void log(String text) {}
    public static void log(Throwable error) {}
    public static boolean unhook(Member method) {
        return HOOKS.remove(method) != null;
    }
}
