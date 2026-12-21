package work.doubao.gesture.runtime;

/** Exposes our module classes to the recovered runtime while host classes come from the target. */
final class DualClassLoader extends ClassLoader {
    private final ClassLoader moduleLoader;

    DualClassLoader(ClassLoader targetLoader, ClassLoader moduleLoader) {
        super(targetLoader);
        this.moduleLoader = moduleLoader;
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
        if (name != null && (name.startsWith("work.doubao.gesture.")
                || name.equals("swipe.NativeManager"))) {
            Class<?> c = moduleLoader.loadClass(name);
            if (resolve) resolveClass(c);
            return c;
        }
        return super.loadClass(name, resolve);
    }
}
