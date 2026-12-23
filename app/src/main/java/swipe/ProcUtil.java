package swipe;

import java.io.FileInputStream;

/* Decompiled from the original swipe.dex. */
public class ProcUtil {
    private static Boolean sMain;

    public static boolean isMainProcess() {
        Boolean bool = sMain;
        if (bool != null) {
            return bool.booleanValue();
        }
        boolean z = true;
        try {
            String processName = readProcessName();
            if (processName != null) {
                if (processName.contains(":")) {
                    z = false;
                }
            }
        } catch (Throwable th) {
        }
        sMain = Boolean.valueOf(z);
        return z;
    }

    private static String readProcessName() {
        byte[] bArr = new byte[256];
        try {
            FileInputStream fileInputStream = new FileInputStream("/proc/self/cmdline");
            int i = fileInputStream.read(bArr);
            fileInputStream.close();
            if (i <= 0) {
                return null;
            }
            int i2 = 0;
            while (i2 < i && bArr[i2] != 0) {
                i2++;
            }
            if (i2 <= 0) {
                return null;
            }
            return new String(bArr, 0, i2);
        } catch (Throwable th) {
            return null;
        }
    }
}
