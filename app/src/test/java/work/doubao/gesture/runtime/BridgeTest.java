package work.doubao.gesture.runtime;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import org.junit.Before;
import org.junit.Test;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import swipe.TestAfter;
import swipe.TestBefore;
import swipe.TestDecision;
import swipe.TestHook;

public class BridgeTest {
    public static final AtomicInteger calls = new AtomicInteger();

    public static int add(int a, int b) {
        calls.incrementAndGet();
        return a + b;
    }

    public static String identity(String value) {
        return value;
    }

    public static final class Greeter {
        public String greet(String name) {
            calls.incrementAndGet();
            return "hi " + name;
        }
    }

    public static final class Box {
        public final String value;
        public Box(String value) {
            this.value = value;
        }
    }

    @Before
    public void reset() {
        XposedBridge.reset();
        calls.set(0);
        Bridge.hookAttempts.set(0);
        Bridge.hookInstalled.set(0);
        Bridge.hookFailed.set(0);
        Bridge.callbackErrors.set(0);
    }

    private static Object dispatch(Method method, Object receiver, Object... args) throws Throwable {
        List<XC_MethodHook> hooks = XposedBridge.hooks(method);
        XC_MethodHook.MethodHookParam p = new XC_MethodHook.MethodHookParam();
        p.method = method;
        p.thisObject = receiver;
        p.args = args;
        for (XC_MethodHook h : hooks) h.testBefore(p);
        if (!p.returnEarly) {
            try {
                p.result = method.invoke(receiver, p.args);
            } catch (java.lang.reflect.InvocationTargetException e) {
                p.throwable = e.getCause();
            }
        }
        for (XC_MethodHook h : hooks) h.testAfter(p);
        return p.getResult();
    }

    @Test
    public void beforeAndAfterRunAroundOriginal() throws Throwable {
        Method m = BridgeTest.class.getMethod("add", int.class, int.class);
        List<Object[]> seen = new ArrayList<>();
        TestBefore before = (args, decision) -> seen.add(args.clone());
        TestAfter after = args -> seen.add(args.clone());
        Object backup = Bridge.install(m, new TestHook("KV.drawText", 2, before, after));
        assertNotNull(backup);
        assertEquals(1, Bridge.hookInstalled.get());

        Object result = dispatch(m, null, 4, 5);
        assertEquals(9, result);
        assertEquals(1, calls.get());
        assertEquals(2, seen.size());
        assertEquals(4, seen.get(0)[0]);
        assertEquals(5, seen.get(1)[1]);
    }

    @Test
    public void beforeCanShortCircuitAndSuppressesAfter() throws Throwable {
        Method m = BridgeTest.class.getMethod("add", int.class, int.class);
        AtomicInteger afterCount = new AtomicInteger();
        TestBefore before = (args, decision) -> {
            assertEquals(2, args[0]);
            decision.set(42);
        };
        TestAfter after = args -> afterCount.incrementAndGet();
        Bridge.install(m, new TestHook("KV.drawText", 2, before, after));

        Object result = dispatch(m, null, 2, 3);
        assertEquals(42, result);
        assertEquals(0, calls.get());
        assertEquals(0, afterCount.get());
    }

    @Test
    public void instanceHookReceivesReceiverAtArgsZero() throws Throwable {
        Method m = Greeter.class.getMethod("greet", String.class);
        Greeter greeter = new Greeter();
        List<Object[]> seen = new ArrayList<>();
        Bridge.install(m, new TestHook("KV.drawText", 2, (TestBefore) (args, d) -> seen.add(args.clone()), null));

        Object result = dispatch(m, greeter, "Ada");
        assertEquals("hi Ada", result);
        assertEquals(1, seen.size());
        assertTrue(seen.get(0)[0] == greeter);
        assertEquals("Ada", seen.get(0)[1]);
    }

    @Test
    public void callbackExceptionFailsOpenAndOriginalStillRuns() throws Throwable {
        Method m = BridgeTest.class.getMethod("add", int.class, int.class);
        TestBefore before = (args, decision) -> { throw new IllegalStateException("boom"); };
        AtomicInteger afterCount = new AtomicInteger();
        Bridge.install(m, new TestHook("KV.drawText", 2, before, (TestAfter) args -> afterCount.incrementAndGet()));

        Object result = dispatch(m, null, 7, 8);
        assertEquals(15, result);
        assertEquals(1, calls.get());
        assertEquals(1, afterCount.get());
        assertTrue(Bridge.callbackErrors.get() >= 1);
    }

    @Test
    public void unapprovedTagIsNeverRegistered() throws Throwable {
        Method m = BridgeTest.class.getMethod("add", int.class, int.class);
        Object backup = Bridge.install(m, new TestHook("ivr.toolbox_show", 2, null, null));
        assertNull(backup);
        assertTrue(XposedBridge.hooks(m).isEmpty());
        assertEquals(11, dispatch(m, null, 5, 6));
        assertFalse(HookPolicy.allow("ime.on_configure_window"));
        assertFalse(HookPolicy.allow("ivr.toolbox_show"));
        assertFalse(HookPolicy.allow("keyboard_view.system_font"));
        assertFalse(HookPolicy.allow("candidate_item.bg_overrides"));
        assertTrue(HookPolicy.allow("KV.drawText"));
    }

    @Test
    public void arityMismatchLeavesOriginalUntouched() throws Throwable {
        Method m = BridgeTest.class.getMethod("add", int.class, int.class);
        AtomicInteger beforeCount = new AtomicInteger();
        Bridge.install(m, new TestHook("KV.drawText", 9, (TestBefore) (args, d) -> beforeCount.incrementAndGet(), null));
        assertEquals(3, dispatch(m, null, 1, 2));
        assertEquals(0, beforeCount.get());
        assertFalse(XposedBridge.hooks(m).isEmpty());
    }

    @Test
    public void beforeCallbackCanRewriteArgumentsLikePrepareSwipeSymbol() throws Throwable {
        Method m = BridgeTest.class.getMethod("identity", String.class);
        Bridge.install(m, new TestHook("KV.drawText", 1,
                (TestBefore) (args, d) -> args[0] = "rewritten", null));
        assertEquals("rewritten", dispatch(m, null, "original"));
    }

    @Test
    public void constructorsCanBeHookedForAfterCallbacks() throws Throwable {
        java.lang.reflect.Constructor<Box> ctor = Box.class.getConstructor(String.class);
        List<Object[]> seen = new ArrayList<>();
        Object backup = Bridge.install(ctor, new TestHook("KV.drawText", 2, null,
                (TestAfter) args -> seen.add(args.clone())));
        assertNotNull(backup);
        XC_MethodHook.MethodHookParam p = new XC_MethodHook.MethodHookParam();
        p.method = ctor;
        p.args = new Object[]{"boxed"};
        p.thisObject = new Box("boxed");
        for (XC_MethodHook h : XposedBridge.hooks(ctor)) h.testAfter(p);
        assertEquals(1, seen.size());
        assertTrue(seen.get(0)[0] instanceof Box);
        assertEquals("boxed", seen.get(0)[1]);
    }
}
