package work.doubao.gesture.runtime;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.Base64;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * Searchable "pick an installed app" dialog used by the per-key gesture
 * configuration screen.  Selecting an entry writes the package name into the
 * supplied target field.
 *
 * <p>App list sources, tried in order:
 *
 * <ol>
 *   <li><b>push</b> — the module process (full package visibility) broadcasts
 *       every app back to the picker; delivery does not depend on package
 *       visibility.</li>
 *   <li><b>root</b> — {@code su} triggers the same dump and {@code cat}s the
 *       resulting JSON file.</li>
 *   <li><b>provider</b> — module ContentProvider (only when the IME process can
 *       see the module package).</li>
 *   <li><b>local</b> — in-process launcher query; limited by package
 *       visibility.</li>
 * </ol>
 */
public final class AppPicker {

    private AppPicker() {
    }

    /** Invoked when the user picks an app. */
    public interface PickedCallback {
        void onPicked(String pkg, String activity);
    }

    private static final class Item {
        final String label;
        final String pkg;
        final Drawable icon;
        final String activity;

        Item(String label, String pkg, Drawable icon) {
            this(label, pkg, icon, null);
        }

        Item(String label, String pkg, Drawable icon, String activity) {
            this.label = label;
            this.pkg = pkg;
            this.icon = icon;
            this.activity = activity;
        }

        boolean matches(String query) {
            if (query == null || query.isEmpty()) return true;
            String q = query.toLowerCase(Locale.ROOT);
            return label.toLowerCase(Locale.ROOT).contains(q)
                    || pkg.toLowerCase(Locale.ROOT).contains(q);
        }
    }

    private static final class Collector {
        final List<Item> items = Collections.synchronizedList(new ArrayList<>());
        final CountDownLatch done = new CountDownLatch(1);
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    private static Drawable decodeIcon(Context context, byte[] blob) {
        if (blob == null || blob.length == 0) return null;
        try {
            Bitmap bitmap = BitmapFactory.decodeByteArray(blob, 0, blob.length);
            if (bitmap == null) return null;
            return new BitmapDrawable(context.getResources(), bitmap);
        } catch (Throwable error) {
            return null;
        }
    }

    // ------------------------------------------------------------------
    // Sources
    // ------------------------------------------------------------------

    /** Root channel: module process dumps the list, {@code su} reads the file. */
    private static List<Item> queryRootDump(Context context) {
        if (!AppLauncher.hasRoot()) {
            return null;
        }
        String command = "am broadcast --include-stopped-packages"
                + " -n work.doubao.gesture/.runtime.AppListReceiver"
                + " -a " + AppListReceiver.ACTION_DUMP + " >/dev/null 2>&1; "
                + "i=0; while [ $i -lt 120 ]; do "
                + "if [ -f " + AppListReceiver.FILE_PATH + " ]; then cat "
                + AppListReceiver.FILE_PATH + "; break; fi; "
                + "sleep 0.25; i=$((i+1)); done";
        String json = AppLauncher.runSuCommand(command, 40);
        if (json == null) {
            Bridge.log("root app list: no output");
            return null;
        }
        int start = json.indexOf('{');
        int end = json.lastIndexOf('}');
        if (start < 0 || end <= start) {
            Bridge.log("root app list: no json in output");
            return null;
        }
        try {
            JSONObject root = new JSONObject(json.substring(start, end + 1));
            JSONArray apps = root.optJSONArray("apps");
            if (apps == null) {
                return null;
            }
            List<Item> items = new ArrayList<>();
            for (int i = 0; i < apps.length(); i++) {
                JSONObject entry = apps.optJSONObject(i);
                if (entry == null) continue;
                String pkg = entry.optString("pkg", null);
                if (pkg == null || pkg.isEmpty()) continue;
                String label = entry.optString("label", pkg);
                Drawable icon = null;
                String encoded = entry.optString("icon", null);
                if (encoded != null && !encoded.isEmpty()) {
                    try {
                        icon = decodeIcon(context, Base64.decode(encoded, Base64.DEFAULT));
                    } catch (Throwable ignored) {
                    }
                }
                items.add(new Item(label, pkg, icon, entry.optString("activity", null)));
            }
            Bridge.log("root app list: " + items.size() + " apps");
            return items.isEmpty() ? null : items;
        } catch (Throwable error) {
            Bridge.logError("parse root app list", error);
            return null;
        }
    }

    /** Module ContentProvider (needs the module package to be visible). */
    private static List<Item> queryProvider(Context context) {
        Cursor cursor = null;
        try {
            cursor = context.getContentResolver()
                    .query(AppListProvider.LIST_URI, null, null, null, null);
            if (cursor == null) {
                Bridge.log("provider app list: null cursor");
                return null;
            }
            int iLabel = cursor.getColumnIndex(AppListProvider.COL_LABEL);
            int iPkg = cursor.getColumnIndex(AppListProvider.COL_PKG);
            int iIcon = cursor.getColumnIndex(AppListProvider.COL_ICON);
            int iActivity = cursor.getColumnIndex(AppListProvider.COL_ACTIVITY);
            if (iLabel < 0 || iPkg < 0) return null;
            List<Item> items = new ArrayList<>();
            while (cursor.moveToNext()) {
                String label = cursor.getString(iLabel);
                String pkg = cursor.getString(iPkg);
                byte[] blob = iIcon >= 0 ? cursor.getBlob(iIcon) : null;
                String activity = iActivity >= 0 ? cursor.getString(iActivity) : null;
                if (pkg == null) continue;
                items.add(new Item(label == null ? pkg : label, pkg,
                        decodeIcon(context, blob), activity));
            }
            Bridge.log("provider app list: " + items.size() + " apps");
            return items;
        } catch (Throwable error) {
            Bridge.logError("query app list provider", error);
            return null;
        } finally {
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    /** Fallback: what this process itself is allowed to see. */
    private static List<Item> queryLocal(Context context) {
        List<Item> items = new ArrayList<>();
        try {
            PackageManager pm = context.getPackageManager();
            Intent main = new Intent(Intent.ACTION_MAIN);
            main.addCategory(Intent.CATEGORY_LAUNCHER);
            List<ResolveInfo> resolved = pm.queryIntentActivities(main, 0);
            if (resolved == null) return items;
            for (ResolveInfo info : resolved) {
                if (info == null || info.activityInfo == null
                        || info.activityInfo.packageName == null) {
                    continue;
                }
                String pkg = info.activityInfo.packageName;
                CharSequence rawLabel = null;
                Drawable icon = null;
                try {
                    rawLabel = info.loadLabel(pm);
                    icon = info.loadIcon(pm);
                } catch (Throwable ignored) {
                }
                items.add(new Item(rawLabel == null ? pkg : rawLabel.toString(), pkg, icon,
                        info.activityInfo.name));
            }
            Bridge.log("local app list: " + items.size() + " apps");
        } catch (Throwable error) {
            Bridge.logError("query local launcher activities", error);
        }
        return items;
    }

    private static void sortItems(List<Item> items) {
        final Collator collator = Collator.getInstance(Locale.CHINA);
        Collections.sort(items, new Comparator<Item>() {
            @Override
            public int compare(Item a, Item b) {
                int byLabel = collator.compare(a.label, b.label);
                return byLabel != 0 ? byLabel : a.pkg.compareTo(b.pkg);
            }
        });
    }

    // ------------------------------------------------------------------
    // Adapter
    // ------------------------------------------------------------------

    private static final class Adapter extends BaseAdapter {
        private final Context context;
        private final List<Item> all = new ArrayList<>();
        private final List<Item> shown = new ArrayList<>();
        private String query = "";

        Adapter(Context context) {
            this.context = context;
        }

        void setItems(List<Item> items) {
            all.clear();
            all.addAll(items);
            filter(query);
        }

        void filter(String value) {
            query = value == null ? "" : value;
            shown.clear();
            for (Item item : all) {
                if (item.matches(query)) shown.add(item);
            }
            notifyDataSetChanged();
        }

        @Override
        public int getCount() {
            return shown.size();
        }

        @Override
        public Item getItem(int position) {
            return shown.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            LinearLayout row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(context, 8), dp(context, 8), dp(context, 8), dp(context, 8));

            Item item = getItem(position);

            ImageView icon = new ImageView(context);
            LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(dp(context, 40), dp(context, 40));
            iconLp.rightMargin = dp(context, 12);
            icon.setLayoutParams(iconLp);
            if (item.icon != null) icon.setImageDrawable(item.icon);
            row.addView(icon);

            LinearLayout texts = new LinearLayout(context);
            texts.setOrientation(LinearLayout.VERTICAL);
            texts.setLayoutParams(new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView label = new TextView(context);
            label.setText(item.label);
            label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            label.setTextColor(Color.rgb(32, 36, 43));
            label.setSingleLine(true);
            texts.addView(label);

            TextView pkg = new TextView(context);
            pkg.setText(item.pkg);
            pkg.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
            pkg.setTextColor(Color.rgb(108, 116, 128));
            pkg.setSingleLine(true);
            texts.addView(pkg);

            row.addView(texts);
            return row;
        }
    }

    // ------------------------------------------------------------------
    // Dialog
    // ------------------------------------------------------------------

    /**
     * Shows the picker.
     *
     * @param context  activity context of the settings screen
     * @param target   field receiving the selected package name
     * @param onPicked optional callback invoked after the field was updated
     */
    public static void show(final Context context, final EditText target, final Runnable onPicked) {
        show(context, target, onPicked == null ? null : (pkg, activity) -> onPicked.run());
    }

    /**
     * Shows the picker and reports the selected package together with its
     * launch activity (needed to start packages this process cannot see).
     */
    public static void show(final Context context, final EditText target,
                            final PickedCallback callback) {
        if (context == null || target == null) return;
        try {
            final Adapter adapter = new Adapter(context);
            final Collector collector = new Collector();

            final BroadcastReceiver receiver = new BroadcastReceiver() {
                @Override
                public void onReceive(Context ctx, Intent intent) {
                    if (intent == null || intent.getAction() == null) return;
                    if (AppListReceiver.ACTION_ITEM.equals(intent.getAction())) {
                        String pkg = intent.getStringExtra(AppListReceiver.EXTRA_PKG);
                        if (pkg == null || pkg.isEmpty()) return;
                        String label = intent.getStringExtra(AppListReceiver.EXTRA_LABEL);
                        byte[] icon = intent.getByteArrayExtra(AppListReceiver.EXTRA_ICON);
                        String activity = intent.getStringExtra(AppListReceiver.EXTRA_ACTIVITY);
                        collector.items.add(new Item(label == null ? pkg : label, pkg,
                                decodeIcon(context, icon), activity));
                    } else if (AppListReceiver.ACTION_DONE.equals(intent.getAction())) {
                        collector.done.countDown();
                    }
                }
            };

            boolean registered = false;
            try {
                IntentFilter filter = new IntentFilter();
                filter.addAction(AppListReceiver.ACTION_ITEM);
                filter.addAction(AppListReceiver.ACTION_DONE);
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    context.registerReceiver(receiver, filter, Context.RECEIVER_EXPORTED);
                } else {
                    context.registerReceiver(receiver, filter);
                }
                registered = true;
            } catch (Throwable error) {
                Bridge.logError("register app list receiver", error);
            }
            final boolean canUnregister = registered;

            LinearLayout root = new LinearLayout(context);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setPadding(dp(context, 16), dp(context, 12), dp(context, 16), dp(context, 4));

            EditText search = new EditText(context);
            search.setHint("搜索应用");
            search.setSingleLine(true);
            search.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
            root.addView(search, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final TextView status = new TextView(context);
            status.setText("正在加载应用列表…");
            status.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
            status.setTextColor(Color.rgb(108, 116, 128));
            LinearLayout.LayoutParams statusLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            statusLp.topMargin = dp(context, 6);
            root.addView(status, statusLp);

            ListView list = new ListView(context);
            LinearLayout.LayoutParams listLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            listLp.topMargin = dp(context, 6);
            list.setLayoutParams(listLp);
            list.setAdapter(adapter);
            root.addView(list);

            final AlertDialog dialog = new AlertDialog.Builder(context)
                    .setTitle("选择应用")
                    .setView(root)
                    .setNegativeButton("取消", null)
                    .create();

            list.setOnItemClickListener((parent, view, position, id) -> {
                Item item = adapter.getItem(position);
                if (item != null) {
                    target.setText(item.pkg);
                    target.setSelection(item.pkg.length());
                    if (callback != null) {
                        try {
                            callback.onPicked(item.pkg, item.activity);
                        } catch (Throwable error) {
                            Bridge.logError("app picker callback", error);
                        }
                    }
                }
                dialog.dismiss();
            });

            search.addTextChangedListener(new TextWatcher() {
                @Override
                public void beforeTextChanged(CharSequence s, int start, int count, int after) {
                }

                @Override
                public void onTextChanged(CharSequence s, int start, int before, int count) {
                }

                @Override
                public void afterTextChanged(Editable s) {
                    adapter.filter(s == null ? "" : s.toString());
                }
            });

            dialog.setOnDismissListener(d -> {
                if (canUnregister) {
                    try {
                        context.unregisterReceiver(receiver);
                    } catch (Throwable ignored) {
                    }
                }
            });

            dialog.show();

            final Handler main = new Handler(Looper.getMainLooper());
            new Thread(() -> {
                List<Item> items = null;
                String source = "";
                try {
                    // 1) push channel: module process broadcasts every app back
                    if (canUnregister) {
                        try {
                            Intent trigger = new Intent(AppListReceiver.ACTION_DUMP);
                            trigger.setComponent(new ComponentName("work.doubao.gesture",
                                    "work.doubao.gesture.runtime.AppListReceiver"));
                            trigger.addFlags(Intent.FLAG_INCLUDE_STOPPED_PACKAGES);
                            trigger.putExtra(AppListReceiver.EXTRA_REPLY_TO, context.getPackageName());
                            context.sendBroadcast(trigger);
                        } catch (Throwable error) {
                            Bridge.logError("trigger app dump", error);
                        }
                        boolean finished = collector.done.await(8, TimeUnit.SECONDS);
                        if (!collector.items.isEmpty()) {
                            items = new ArrayList<>(collector.items);
                            source = finished ? "模块推送" : "模块推送（未完整）";
                        } else {
                            Bridge.log("push app list: no items (finished=" + finished + ")");
                        }
                    }
                    // 2) root file channel
                    if (items == null || items.isEmpty()) {
                        List<Item> root2 = queryRootDump(context);
                        if (root2 != null && !root2.isEmpty()) {
                            items = root2;
                            source = "root";
                        }
                    }
                    // 3) provider
                    if (items == null || items.isEmpty()) {
                        List<Item> provider = queryProvider(context);
                        if (provider != null && !provider.isEmpty()) {
                            items = provider;
                            source = "Provider";
                        }
                    }
                    // 4) local
                    if (items == null || items.isEmpty()) {
                        items = queryLocal(context);
                        source = "本进程（受可见性限制）";
                    }
                    sortItems(items);
                } catch (Throwable error) {
                    Bridge.logError("load app list", error);
                    items = queryLocal(context);
                    source = "本进程（加载异常）";
                } finally {
                    if (canUnregister) {
                        try {
                            context.unregisterReceiver(receiver);
                        } catch (Throwable ignored) {
                        }
                    }
                }
                final List<Item> finalItems = items == null ? new ArrayList<>() : items;
                final String finalSource = source;
                main.post(() -> {
                    try {
                        adapter.setItems(finalItems);
                        if (finalItems.isEmpty()) {
                            status.setText("未找到可启动的应用");
                        } else if (finalSource.startsWith("本进程")) {
                            status.setTextColor(Color.RED);
                            status.setText("共 " + finalItems.size() + " 个应用（本进程受限，列表不全）。"
                                    + "请先点一次桌面上的「豆包下滑手势」图标，再重新打开本对话框；"
                                    + "或给「豆包输入法」授予 root。");
                        } else {
                            status.setTextColor(Color.rgb(108, 116, 128));
                            status.setText("共 " + finalItems.size() + " 个应用（来源：" + finalSource + "）");
                        }
                    } catch (Throwable error) {
                        Bridge.logError("apply app list", error);
                    }
                });
            }, "doubao-app-list").start();
        } catch (Throwable error) {
            Bridge.logError("show app picker", error);
        }
    }
}
