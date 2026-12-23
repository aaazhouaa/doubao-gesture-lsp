package swipe;

import android.util.Property;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.List;

/* Decompiled from the original swipe.dex. */
public final class LSPass {
    private static final Property<Class, Method[]> methods = Property.of(Class.class, Method[].class, "DeclaredMethods");

    public static Method getDeclaredMethod(Class<?> cls, String str, Class<?>... clsArr) throws NoSuchMethodException {
        for (Method method : getDeclaredMethods(cls)) {
            if (method.getName().equals(str)) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length != clsArr.length) {
                    continue;
                } else {
                    boolean z = false;
                    int i = 0;
                    while (true) {
                        if (i >= clsArr.length) {
                            z = true;
                            break;
                        }
                        if (clsArr[i] != parameterTypes[i]) {
                            break;
                        }
                        i++;
                    }
                    if (z) {
                        return method;
                    }
                }
            }
        }
        throw new NoSuchMethodException("Cannot find matching method");
    }

    public static List<Method> getDeclaredMethods(Class<?> cls) {
        return Arrays.asList(methods.get(cls));
    }
}
