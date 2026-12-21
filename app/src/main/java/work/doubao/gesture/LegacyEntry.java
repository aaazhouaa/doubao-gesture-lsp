package work.doubao.gesture;

import android.content.Context;

import java.lang.reflect.Method;

import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import work.doubao.gesture.runtime.Bridge;
import work.doubao.gesture.runtime.RuntimeBootstrap;

/** Legacy Xposed entry point; LSPosed loads this class in the scoped target process. */
public final class LegacyEntry implements IXposedHookLoadPackage {
    @Override
    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam lpparam) throws Throwable {
        if (lpparam == null || !RuntimeBootstrap.TARGET_PACKAGE.equals(lpparam.packageName)) {
            return;
        }
        try {
            Class<?> appClass = Class.forName("com.bytedance.android.doubaoime.ImeApplication",
                    false, lpparam.classLoader);
            Method onCreate = appClass.getDeclaredMethod("onCreate");
            XposedBridge.hookMethod(onCreate, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam param) {
                    if (param.thisObject instanceof Context) {
                        RuntimeBootstrap.start(lpparam.classLoader, (Context) param.thisObject);
                    }
                }
            });
            Bridge.log("module loaded in " + lpparam.packageName + "/" + lpparam.processName);
        } catch (Throwable error) {
            Bridge.logError("bootstrap hook failed", error);
        }
    }
}
