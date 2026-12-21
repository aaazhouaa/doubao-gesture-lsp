package de.robv.android.xposed;

import java.lang.reflect.Member;

/** Functional JVM stand-in for testing Bridge without ART/LSPosed. */
public abstract class XC_MethodHook {
    public XC_MethodHook() {}

    protected void beforeHookedMethod(MethodHookParam param) throws Throwable {}
    protected void afterHookedMethod(MethodHookParam param) throws Throwable {}

    public void testBefore(MethodHookParam param) throws Throwable {
        beforeHookedMethod(param);
    }

    public void testAfter(MethodHookParam param) throws Throwable {
        afterHookedMethod(param);
    }

    public static final class MethodHookParam {
        public Member method;
        public Object thisObject;
        public Object[] args;
        public Object result;
        public Throwable throwable;
        public boolean returnEarly;

        public Object getResult() { return result; }
        public void setResult(Object value) { result = value; returnEarly = true; }
        public Throwable getThrowable() { return throwable; }
        public boolean hasThrowable() { return throwable != null; }
        public void setThrowable(Throwable t) { throwable = t; }
    }

    public class Unhook {
        public void unhook() {}
    }
}
