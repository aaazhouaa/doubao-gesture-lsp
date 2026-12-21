package de.robv.android.xposed.callbacks;

/** Compile-time stub; the real class is supplied by LSPosed at runtime. */
public abstract class XC_LoadPackage {
    public static final class LoadPackageParam {
        public String packageName;
        public String processName;
        public boolean isFirstApplication;
        public ClassLoader classLoader;
        public android.content.pm.ApplicationInfo appInfo;
    }
}
