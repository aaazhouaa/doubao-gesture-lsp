package work.doubao.gesture.runtime;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;

import java.io.ByteArrayOutputStream;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/**
 * Exposes the full list of launchable applications to the settings screen.
 *
 * <p>The settings screen runs inside the IME process, whose package visibility
 * is limited to whatever the host application declares (Android 11+), which is
 * why the in-process picker only saw a fraction of the installed apps.  This
 * provider runs in the module's own process — the module APK declares
 * {@code QUERY_ALL_PACKAGES} — so the picker can read the complete list.
 *
 * <p>Rows: {@code _id}, {@code label}, {@code pkg}, {@code icon} (PNG blob).
 */
public class AppListProvider extends ContentProvider {
    public static final String AUTHORITY = "work.doubao.gesture.applist";
    public static final Uri LIST_URI = Uri.parse("content://" + AUTHORITY + "/list");
    public static final String COL_LABEL = "label";
    public static final String COL_PKG = "pkg";
    public static final String COL_ICON = "icon";
    public static final String COL_ACTIVITY = "activity";

    private static final int ICON_PX = 96;

    private static volatile List<Object[]> cachedRows;

    @Override
    public boolean onCreate() {
        return true;
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String selection,
                        String[] selectionArgs, String sortOrder) {
        try {
            List<Object[]> rows = loadRows();
            MatrixCursor cursor = new MatrixCursor(
                    new String[]{"_id", COL_LABEL, COL_PKG, COL_ICON, COL_ACTIVITY});
            int id = 0;
            for (Object[] row : rows) {
                cursor.addRow(new Object[]{id++, row[0], row[1], row[2],
                        row.length > 3 ? row[3] : null});
            }
            return cursor;
        } catch (Throwable error) {
            Bridge.logError("query app list", error);
            return null;
        }
    }

    @Override
    public String getType(Uri uri) {
        return "vnd.android.cursor.dir/vnd.work.doubao.gesture.app";
    }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
        throw new UnsupportedOperationException();
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        return 0;
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        return 0;
    }

    private List<Object[]> loadRows() {
        List<Object[]> rows = cachedRows;
        if (rows != null) {
            return rows;
        }
        List<Object[]> built = new ArrayList<>();
        PackageManager pm = getContext().getPackageManager();
        Intent main = new Intent(Intent.ACTION_MAIN);
        main.addCategory(Intent.CATEGORY_LAUNCHER);
        List<ResolveInfo> resolved = pm.queryIntentActivities(main, 0);
        if (resolved != null) {
            for (ResolveInfo info : resolved) {
                if (info == null || info.activityInfo == null
                        || info.activityInfo.packageName == null) {
                    continue;
                }
                String pkg = info.activityInfo.packageName;
                CharSequence rawLabel = null;
                byte[] icon = null;
                try {
                    rawLabel = info.loadLabel(pm);
                    icon = iconBytes(info.loadIcon(pm));
                } catch (Throwable ignored) {
                }
                String label = rawLabel == null ? pkg : rawLabel.toString();
                built.add(new Object[]{label, pkg, icon, info.activityInfo.name});
            }
        }
        final Collator collator = Collator.getInstance(Locale.CHINA);
        Collections.sort(built, new Comparator<Object[]>() {
            @Override
            public int compare(Object[] a, Object[] b) {
                int byLabel = collator.compare((String) a[0], (String) b[0]);
                return byLabel != 0 ? byLabel : ((String) a[1]).compareTo((String) b[1]);
            }
        });
        cachedRows = built;
        return built;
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
