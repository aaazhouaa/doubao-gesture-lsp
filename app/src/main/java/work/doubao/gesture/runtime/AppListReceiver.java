package work.doubao.gesture.runtime;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Base64;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/**
 * Dumps the complete launchable-app list from the module's own process (the
 * module APK declares {@code QUERY_ALL_PACKAGES}, the IME process cannot see
 * most packages).
 *
 * <p>Two delivery channels, both triggered by {@link #ACTION_DUMP}:
 *
 * <ul>
 *   <li><b>push</b> — when the request carries {@link #EXTRA_REPLY_TO}, every
 *       app is broadcast back to that package ({@link #ACTION_ITEM} rows plus a
 *       final {@link #ACTION_DONE}); the picker registers a receiver for them.
 *       Broadcast delivery does not depend on package visibility.</li>
 *   <li><b>file</b> — the same list is written to
 *       {@code files/applist.json} so a root shell can {@code cat} it.</li>
 * </ul>
 */
public class AppListReceiver extends BroadcastReceiver {
    public static final String ACTION_DUMP = "work.doubao.gesture.action.DUMP_APPS";
    public static final String ACTION_ITEM = "work.doubao.gesture.action.APP_ITEM";
    public static final String ACTION_DONE = "work.doubao.gesture.action.APP_DONE";

    public static final String EXTRA_REPLY_TO = "reply_to";
    public static final String EXTRA_LABEL = "label";
    public static final String EXTRA_PKG = "pkg";
    public static final String EXTRA_ACTIVITY = "activity";
    public static final String EXTRA_ICON = "icon";
    public static final String EXTRA_COUNT = "count";

    public static final String FILE_NAME = "applist.json";
    /** Absolute path of the dump file inside the module's data directory. */
    public static final String FILE_PATH = "/data/data/work.doubao.gesture/files/" + FILE_NAME;

    private static final int ICON_PX = 64;

    @Override
    public void onReceive(Context context, Intent intent) {
        if (context == null || intent == null || !ACTION_DUMP.equals(intent.getAction())) {
            return;
        }
        final PendingResult pending = goAsync();
        final Context app = context.getApplicationContext();
        final String replyTo = intent.getStringExtra(EXTRA_REPLY_TO);
        new Thread(() -> {
            try {
                dump(app, replyTo);
            } catch (Throwable error) {
                Bridge.logError("dump app list", error);
            } finally {
                pending.finish();
            }
        }, "doubao-app-dump").start();
    }

    private static void dump(Context context, String replyTo) throws Exception {
        PackageManager pm = context.getPackageManager();
        Intent main = new Intent(Intent.ACTION_MAIN);
        main.addCategory(Intent.CATEGORY_LAUNCHER);
        List<ResolveInfo> resolved = pm.queryIntentActivities(main, 0);

        List<Object[]> rows = new ArrayList<>();
        if (resolved != null) {
            for (ResolveInfo info : resolved) {
                if (info == null || info.activityInfo == null
                        || info.activityInfo.packageName == null) {
                    continue;
                }
                String pkg = info.activityInfo.packageName;
                String activityName = info.activityInfo.name;
                CharSequence rawLabel = null;
                byte[] icon = null;
                try {
                    rawLabel = info.loadLabel(pm);
                    icon = iconBytes(info.loadIcon(pm));
                } catch (Throwable ignored) {
                }
                String label = rawLabel == null ? pkg : rawLabel.toString();
                rows.add(new Object[]{label, pkg, icon, activityName});
            }
        }
        final Collator collator = Collator.getInstance(Locale.CHINA);
        Collections.sort(rows, new Comparator<Object[]>() {
            @Override
            public int compare(Object[] a, Object[] b) {
                int byLabel = collator.compare((String) a[0], (String) b[0]);
                return byLabel != 0 ? byLabel : ((String) a[1]).compareTo((String) b[1]);
            }
        });

        Bridge.log("app list dumped: " + rows.size() + " apps, replyTo=" + replyTo);
        writeFile(context, rows);
        if (replyTo != null && !replyTo.isEmpty()) {
            push(context, replyTo, rows);
        }
    }

    private static void push(Context context, String replyTo, List<Object[]> rows) {
        for (Object[] row : rows) {
            Intent item = new Intent(ACTION_ITEM);
            item.setPackage(replyTo);
            item.putExtra(EXTRA_LABEL, (String) row[0]);
            item.putExtra(EXTRA_PKG, (String) row[1]);
            if (row[2] != null) {
                item.putExtra(EXTRA_ICON, (byte[]) row[2]);
            }
            if (row.length > 3 && row[3] != null) {
                item.putExtra(EXTRA_ACTIVITY, (String) row[3]);
            }
            try {
                context.sendBroadcast(item);
            } catch (Throwable error) {
                Bridge.logError("push app item", error);
                return;
            }
        }
        Intent done = new Intent(ACTION_DONE);
        done.setPackage(replyTo);
        done.putExtra(EXTRA_COUNT, rows.size());
        try {
            context.sendBroadcast(done);
        } catch (Throwable error) {
            Bridge.logError("push app list done", error);
        }
    }

    private static void writeFile(Context context, List<Object[]> rows) {
        try {
            JSONArray apps = new JSONArray();
            for (Object[] row : rows) {
                JSONObject item = new JSONObject();
                item.put("label", row[0]);
                item.put("pkg", row[1]);
                if (row[2] != null) {
                    item.put("icon", Base64.encodeToString((byte[]) row[2], Base64.NO_WRAP));
                }
                if (row.length > 3 && row[3] != null) {
                    item.put("activity", row[3]);
                }
                apps.put(item);
            }
            JSONObject root = new JSONObject();
            root.put("time", System.currentTimeMillis());
            root.put("apps", apps);

            File dir = context.getFilesDir();
            File temp = new File(dir, FILE_NAME + ".tmp");
            File out = new File(dir, FILE_NAME);
            try (FileOutputStream stream = new FileOutputStream(temp)) {
                stream.write(root.toString().getBytes(StandardCharsets.UTF_8));
                stream.flush();
            }
            if (out.exists() && !out.delete()) {
                Bridge.log("could not remove stale app list");
            }
            if (!temp.renameTo(out)) {
                Bridge.log("could not publish app list");
            }
        } catch (Throwable error) {
            Bridge.logError("write app list file", error);
        }
    }

    private static byte[] iconBytes(Drawable drawable) {
        if (drawable == null) return null;
        try {
            Bitmap bitmap;
            if (drawable instanceof BitmapDrawable && ((BitmapDrawable) drawable).getBitmap() != null) {
                bitmap = ((BitmapDrawable) drawable).getBitmap();
            } else {
                bitmap = Bitmap.createBitmap(ICON_PX, ICON_PX, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(bitmap);
                drawable.setBounds(0, 0, ICON_PX, ICON_PX);
                drawable.draw(canvas);
            }
            Bitmap scaled = Bitmap.createScaledBitmap(bitmap, ICON_PX, ICON_PX, true);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            scaled.compress(Bitmap.CompressFormat.PNG, 100, out);
            return out.toByteArray();
        } catch (Throwable error) {
            return null;
        }
    }
}
