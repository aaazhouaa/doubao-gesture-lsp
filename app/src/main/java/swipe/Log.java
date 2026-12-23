package swipe;

/* Decompiled from the original swipe.dex. */
public final class Log {
    private Log() {
    }

    public static void d(String str, String str2) {
        out(3, str, str2, null);
    }

    public static void d(String str, String str2, Throwable th) {
        out(3, str, str2, th);
    }

    public static void e(String str, String str2) {
        out(6, str, str2, null);
    }

    public static void e(String str, String str2, Throwable th) {
        out(6, str, str2, th);
    }

    public static String getStackTraceString(Throwable th) {
        return android.util.Log.getStackTraceString(th);
    }

    public static void i(String str, String str2) {
        out(3, str, str2, null);
    }

    public static void i(String str, String str2, Throwable th) {
        out(3, str, str2, th);
    }

    private static void out(int i, String str, String str2, Throwable th) {
        try {
            if (i >= 6) {
                android.util.Log.e(str, str2, th);
            } else if (i >= 5) {
                android.util.Log.w(str, str2, th);
            } else if (i >= 3) {
                android.util.Log.i(str, str2, th);
            } else {
                android.util.Log.v(str, str2, th);
            }
        } catch (Throwable th2) {
        }
        try {
            StringBuilder sb = new StringBuilder(96);
            sb.append(str).append(": ").append(str2);
            if (th != null) {
                sb.append('\n').append(android.util.Log.getStackTraceString(th));
            }
            sb.append('\n');
            NativeManager.appendLog(sb.toString());
        } catch (Throwable th3) {
        }
    }

    public static void v(String str, String str2) {
        out(2, str, str2, null);
    }

    public static void v(String str, String str2, Throwable th) {
        out(2, str, str2, th);
    }

    public static void w(String str, String str2) {
        out(5, str, str2, null);
    }

    public static void w(String str, String str2, Throwable th) {
        out(5, str, str2, th);
    }
}
