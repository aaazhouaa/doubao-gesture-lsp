package swipe;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;

/* Decompiled from the original swipe.dex. */
public final class DebugLog {
    public static final String FILE_NAME = "doubaoime_dbi_debug.txt";
    private static final String FILE_NAME_PREFIX = "doubaoime_dbi_debug";
    private static final long INTERVAL_MS = 15000;
    private static final long MAX_BYTES = 4194304;
    private static final long THROTTLE_MS = 3000;
    private static long sLastPublish = 0;
    private static final boolean ENABLED = false;
    private static boolean sStarted = ENABLED;
    private static boolean sDiag = ENABLED;

    /* renamed from: swipe.DebugLog$1, reason: invalid class name */
    class AnonymousClass1 implements Runnable {
        AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            while (true) {
                try {
                    Thread.sleep(DebugLog.INTERVAL_MS);
                    DebugLog.publishToDownloads();
                } catch (InterruptedException e) {
                    return;
                }
            }
        }
    }

    private DebugLog() {
    }

    private static void diag(String str) {
        try {
            NativeManager.appendLog("DebugLog: " + str + "\n");
        } catch (Throwable th) {
        }
    }

    private static void publishLegacy(byte[] bArr) throws Exception {
        File externalStoragePublicDirectory = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        if (externalStoragePublicDirectory != null && !externalStoragePublicDirectory.exists()) {
            externalStoragePublicDirectory.mkdirs();
        }
        FileOutputStream fileOutputStream = new FileOutputStream(new File(externalStoragePublicDirectory, FILE_NAME));
        try {
            fileOutputStream.write(bArr);
            fileOutputStream.flush();
        } finally {
            fileOutputStream.close();
        }
    }

    public static void publishToDownloads() {
    }

    private static void publishViaMediaStore(Context context, byte[] bArr) throws Exception {
        Cursor cursorQuery;
        Throwable th;
        OutputStream outputStreamOpenOutputStream;
        ContentResolver contentResolver = context.getContentResolver();
        Uri uri = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
        try {
            cursorQuery = contentResolver.query(uri, new String[]{"_id"}, "_display_name LIKE ?", new String[]{"doubaoime_dbi_debug%"}, null);
            Uri uri2 = null;
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext()) {
                    try {
                        Uri uriWithAppendedPath = Uri.withAppendedPath(uri, cursorQuery.getString(0));
                        if (uri2 == null) {
                            uri2 = uriWithAppendedPath;
                        } else {
                            try {
                                contentResolver.delete(uriWithAppendedPath, null, null);
                            } catch (Throwable th2) {
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        if (cursorQuery == null) {
                            throw th;
                        }
                        cursorQuery.close();
                        throw th;
                    }
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            if (uri2 != null) {
                try {
                    outputStreamOpenOutputStream = contentResolver.openOutputStream(uri2, "wt");
                    if (outputStreamOpenOutputStream != null) {
                        try {
                            outputStreamOpenOutputStream.write(bArr);
                            outputStreamOpenOutputStream.flush();
                            return;
                        } finally {
                        }
                    }
                } catch (Throwable th4) {
                }
                try {
                    contentResolver.delete(uri2, null, null);
                } catch (Throwable th5) {
                }
            }
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", FILE_NAME);
            contentValues.put("mime_type", "text/plain");
            contentValues.put("relative_path", Environment.DIRECTORY_DOWNLOADS);
            Uri uriInsert = contentResolver.insert(uri, contentValues);
            if (uriInsert == null) {
                diag("insert 返回 null");
                return;
            }
            outputStreamOpenOutputStream = contentResolver.openOutputStream(uriInsert, "w");
            if (outputStreamOpenOutputStream == null) {
                diag("openOutputStream 返回 null");
                return;
            }
            try {
                outputStreamOpenOutputStream.write(bArr);
                outputStreamOpenOutputStream.flush();
            } finally {
            }
        } catch (Throwable th6) {
            cursorQuery = null;
            th = th6;
        }
    }

    private static byte[] readAll(File file) throws Exception {
        int iMin = (int) Math.min(file.length(), MAX_BYTES);
        byte[] bArr = new byte[iMin];
        FileInputStream fileInputStream = new FileInputStream(file);
        int i = 0;
        while (i < iMin) {
            try {
                int i2 = fileInputStream.read(bArr, i, iMin - i);
                if (i2 <= 0) {
                    break;
                }
                i += i2;
            } finally {
                fileInputStream.close();
            }
        }
        if (i == iMin) {
            return bArr;
        }
        byte[] bArr2 = new byte[i];
        System.arraycopy(bArr, 0, bArr2, 0, i);
        return bArr2;
    }

    public static synchronized void start() {
    }
}
