package swipe;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.bytedance.android.doubaoime.KeyboardJni;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;

/* Decompiled from the original swipe.dex. */
public final class ClipboardImporter {
    private static final int BATCH = 50;
    private static final long BATCH_DELAY_MS = 100;
    private static final String DATA_NAME = "self_clipboard.dat";
    private static final int HDR_SIZE = 32;
    private static final int IDX_ENTRY = 16;
    private static final int MAGIC = 1129074738;
    private static final int MAX_CHARS = 1048320;
    private static final int MAX_COUNT = 4000000;
    private static final String TAG = "ClipboardImporter";
    private static volatile boolean sStarted = false;

    private ClipboardImporter() {
    }

    private static void deleteQuietly(File file) {
        try {
            if (file.exists() && file.delete()) {
                Log.i(TAG, "已删除 " + file.getName());
            }
        } catch (Throwable th) {
            Log.w(TAG, "删除 " + file.getName() + " 失败", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void finish(File file, int i, int i2) {
        NativeManager.endClipImport();
        Log.i(TAG, "导入完成：成功 " + i + " / 失败 " + i2);
        if (i2 > 0) {
            Log.w(TAG, "有失败 → 保留 self_clipboard.dat（下次启动重试）");
        } else {
            deleteQuietly(file);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void importOnce(Context context) throws IOException {
        File filesDir = context.getFilesDir();
        if (filesDir == null) {
            Log.w(TAG, "getFilesDir() == null，跳过");
            return;
        }
        File file = new File(filesDir, DATA_NAME);
        if (!file.exists()) {
            Log.i(TAG, "没有 self_clipboard.dat，跳过");
            return;
        }
        String[] all = readAll(file);
        if (all == null) {
            return;
        }
        int length = all.length;
        if (length == 0) {
            Log.i(TAG, "self_clipboard.dat 是空的 → 直接删除");
            deleteQuietly(file);
        } else {
            Log.i(TAG, "开始导入 " + length + " 条（" + (file.length() / 1024) + " KB）");
            NativeManager.beginClipImport();
            writeInBatches(context, file, all);
        }
    }

    private static String[] readAll(File file) throws IOException {
        RandomAccessFile randomAccessFile;
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
            try {
                long j = 32;
                if (randomAccessFile.length() < 32) {
                    Log.w(TAG, "文件太小（" + randomAccessFile.length() + " B）→ 当成空");
                    String[] strArr = new String[0];
                    try {
                        randomAccessFile.close();
                    } catch (IOException e) {
                    }
                    return strArr;
                }
                int intLe = readIntLe(randomAccessFile, 0L);
                if (intLe != MAGIC) {
                    Log.w(TAG, "magic 不是 CLP2（0x" + Integer.toHexString(intLe) + "）→ 跳过");
                    try {
                        randomAccessFile.close();
                    } catch (IOException e2) {
                    }
                    return null;
                }
                long j2 = 12;
                int intLe2 = readIntLe(randomAccessFile, 12L);
                long j3 = 16;
                int intLe3 = readIntLe(randomAccessFile, 16L);
                if (intLe2 <= 0) {
                    String[] strArr2 = new String[0];
                    try {
                        randomAccessFile.close();
                    } catch (IOException e3) {
                    }
                    return strArr2;
                }
                if (intLe2 > MAX_COUNT || intLe3 <= HDR_SIZE) {
                    Log.w(TAG, "头部异常 count=" + intLe2 + " dataOff=" + intLe3 + " → 跳过");
                    try {
                        randomAccessFile.close();
                    } catch (IOException e4) {
                    }
                    return null;
                }
                String[] strArr3 = new String[intLe2];
                int i = intLe2 - 1;
                int i2 = 0;
                while (i >= 0) {
                    long j4 = j;
                    long j5 = (i * j3) + j4;
                    long j6 = j2;
                    int intLe4 = readIntLe(randomAccessFile, j5 + 8);
                    int intLe5 = readIntLe(randomAccessFile, j5 + j6);
                    if (intLe5 > 0 && intLe4 >= 0) {
                        long j7 = intLe3 + intLe4;
                        if (intLe5 + j7 <= randomAccessFile.length()) {
                            randomAccessFile.seek(j7);
                            byte[] bArr = new byte[intLe5];
                            randomAccessFile.readFully(bArr);
                            String str = new String(bArr, "UTF-8");
                            if (str.length() > MAX_CHARS) {
                                str = str.substring(0, MAX_CHARS);
                            }
                            if (!str.trim().isEmpty()) {
                                int i3 = i2 + 1;
                                strArr3[i2] = str;
                                i2 = i3;
                            }
                        }
                    }
                    i--;
                    j = j4;
                    j2 = j6;
                    j3 = 16;
                }
                if (i2 == intLe2) {
                    try {
                        randomAccessFile.close();
                    } catch (IOException e5) {
                    }
                    return strArr3;
                }
                String[] strArr4 = new String[i2];
                System.arraycopy(strArr3, 0, strArr4, 0, i2);
                Log.w(TAG, "有 " + (intLe2 - i2) + " 条损坏/空 → 只导入 " + i2 + " 条");
                try {
                    randomAccessFile.close();
                } catch (IOException e6) {
                }
                return strArr4;
            } catch (Throwable th) {
                Log.e(TAG, "读 self_clipboard.dat 失败（保留，下次重试）", th);
                if (randomAccessFile != null) {
                    try {
                        randomAccessFile.close();
                    } catch (IOException e7) {
                    }
                }
                return null;
            }
        } catch (Throwable th2) {
            Log.e(TAG, "读 self_clipboard.dat 失败（保留，下次重试）", th2);
            return null;
        }
    }

    private static int readIntLe(RandomAccessFile randomAccessFile, long j) throws IOException {
        randomAccessFile.seek(j);
        int i = randomAccessFile.read();
        int i2 = randomAccessFile.read();
        int i3 = randomAccessFile.read();
        int i4 = randomAccessFile.read();
        if (i4 < 0) {
            throw new IOException("读越界 @" + j);
        }
        return (i4 << 24) | (i2 << 8) | i | (i3 << IDX_ENTRY);
    }

    public static void start(final Context context) {
        if (sStarted || context == null) {
            return;
        }
        sStarted = true;
        new Thread(new Runnable() { // from class: swipe.ClipboardImporter.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ClipboardImporter.importOnce(context);
                } catch (Throwable th) {
                    Log.e(ClipboardImporter.TAG, "导入异常（保留 .dat，下次重试）", th);
                }
            }
        }, "dbi-clip-import").start();
    }

    private static void writeInBatches(Context context, final File file, final String[] strArr) {
        final Handler handler = new Handler(Looper.getMainLooper());
        final int[] iArr = {0, 0};
        final int length = strArr.length;
        final Runnable[] runnableArr = new Runnable[1];
        runnableArr[0] = new Runnable() { // from class: swipe.ClipboardImporter.2
            @Override // java.lang.Runnable
            public void run() {
                int i = iArr[0] + iArr[1];
                int iMin = Math.min(length, i + ClipboardImporter.BATCH);
                while (i < iMin) {
                    try {
                        String strInsertClipboardHistory = KeyboardJni.getKeyboardJni().insertClipboardHistory(strArr[i]);
                        int[] iArr2 = iArr;
                        if (strInsertClipboardHistory == null) {
                            iArr2[1] = iArr2[1] + 1;
                        } else {
                            iArr2[0] = iArr2[0] + 1;
                        }
                    } catch (Throwable th) {
                        int[] iArr3 = iArr;
                        iArr3[1] = iArr3[1] + 1;
                        if (iArr[1] <= 3) {
                            Log.e(ClipboardImporter.TAG, "insert 失败（第 " + (i + 1) + " 条）", th);
                        }
                    }
                    i++;
                }
                if (iMin < length) {
                    handler.postDelayed(runnableArr[0], ClipboardImporter.BATCH_DELAY_MS);
                } else {
                    ClipboardImporter.finish(file, iArr[0], iArr[1]);
                }
            }
        };
        handler.post(runnableArr[0]);
    }
}
