package work.doubao.gesture.runtime;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Locale;

/**
 * Per-key "open app" configuration block injected into the swipe key dialog
 * (swipe.SwipeSettingsUI.showKeyConfigDialog).
 *
 * <p>The block owns three widgets: package field, small-window mode spinner and
 * the custom windowing-mode field.  The smali side reads the current values
 * through {@link #currentPkg()} / {@link #currentMode()} and persists them with
 * SwipeManager.saveSwipeConfig(), so the runtime cache stays in sync.
 */
public final class AppLaunchSettings {
    private static final String PREFS = "swipe_preferences";
    private static final String ACTION_NAME = "打开应用";

    private static final int POS_OFF = 0;
    private static final int POS_AUTO = 1;

    private static volatile EditText pkgField;
    private static volatile Spinner modeSpinner;
    private static volatile Spinner actionSpinner;
    private static volatile String activityName;
    private static volatile int boundKeyCode = -1;

    private AppLaunchSettings() {
    }

    /** SharedPreferences key holding the package name of a key. */
    public static String pkgKey(int keyCode) {
        return "swipe_open_app_pkg_" + keyCode;
    }

    /** SharedPreferences key holding the launch activity of a key. */
    public static String actKey(int keyCode) {
        return "swipe_open_app_act_" + keyCode;
    }

    /** SharedPreferences key holding the small-window mode spec of a key. */
    public static String modeKey(int keyCode) {
        return "swipe_open_app_mode_" + keyCode;
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    private static TextView label(Context context, String text, int sizeSp, int color) {
        TextView view = new TextView(context);
        view.setText(text);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp);
        view.setTextColor(color);
        return view;
    }

    private static String readPref(Context context, String key) {
        try {
            SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String value = prefs.getString(key, null);
            return value == null ? "" : value;
        } catch (Throwable error) {
            Bridge.logError("read " + key, error);
            return "";
        }
    }

    /**
     * Appends the "open app" block to the key configuration dialog.
     *
     * @param context  dialog context
     * @param keyCode  key code being configured
     * @param parent   vertical container of the dialog
     * @param action   the down-swipe action spinner, switched to "打开应用"
     *                 whenever an app is picked
     */
    public static void addSection(Context context, int keyCode, LinearLayout parent,
                                  Spinner action) {
        if (context == null || parent == null) return;
        try {
            boundKeyCode = keyCode;
            actionSpinner = action;

            String pkg = readPref(context, pkgKey(keyCode));
            String mode = readPref(context, modeKey(keyCode));
            String act = readPref(context, actKey(keyCode));
            activityName = (act == null || act.isEmpty() || "none".equals(act)) ? null : act;

            parent.addView(label(context, "打开应用", 14, Color.rgb(32, 36, 43)));

            TextView hint = label(context,
                    "下滑该按键时启动所选应用，可选择以小窗方式打开。"
                            + "「自定义下滑指令」里的 app:<包名> 命令也使用这里的小窗模式。",
                    12, Color.rgb(108, 116, 128));
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hintLp.topMargin = dp(context, 4);
            parent.addView(hint, hintLp);

            LinearLayout row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rowLp.topMargin = dp(context, 8);
            parent.addView(row, rowLp);

            EditText pkgEt = new EditText(context);
            pkgEt.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            pkgEt.setSingleLine(true);
            pkgEt.setHint("应用包名，例如 com.tencent.mm");
            if (!TextUtils.isEmpty(pkg) && !"none".equals(pkg)) {
                pkgEt.setText(pkg);
            }
            LinearLayout.LayoutParams pkgLp = new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            row.addView(pkgEt, pkgLp);
            pkgField = pkgEt;
            // A hand-edited package name invalidates the remembered activity.
            pkgEt.addTextChangedListener(new android.text.TextWatcher() {
                @Override
                public void beforeTextChanged(CharSequence s, int start, int count, int after) {
                }

                @Override
                public void onTextChanged(CharSequence s, int start, int before, int count) {
                }

                @Override
                public void afterTextChanged(android.text.Editable s) {
                    activityName = null;
                }
            });

            Button pick = new Button(context);
            pick.setText("选择应用");
            pick.setAllCaps(false);
            pick.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            LinearLayout.LayoutParams pickLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            pickLp.leftMargin = dp(context, 8);
            row.addView(pick, pickLp);
            pick.setOnClickListener(v -> AppPicker.show(context, pkgField, (pickedPkg, pickedActivity) -> {
                // setText() already cleared the field; restore the activity that
                // belongs to the picked package.
                activityName = pickedActivity;
                selectOpenAppAction();
            }));

            LinearLayout.LayoutParams modeLabelLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            modeLabelLp.topMargin = dp(context, 10);
            parent.addView(label(context, "小窗口模式", 13, Color.rgb(32, 36, 43)), modeLabelLp);

            String[] entries = new String[]{
                    "不使用小窗（全屏打开）",
                    "小窗模式"
            };
            ArrayAdapter<String> adapter = new ArrayAdapter<>(context,
                    android.R.layout.simple_spinner_item, entries);
            adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            Spinner spinner = new Spinner(context);
            spinner.setAdapter(adapter);
            parent.addView(spinner);
            modeSpinner = spinner;

            int position = POS_AUTO;
            if (AppLauncher.SPEC_OFF.equals(mode)) {
                position = POS_OFF;
            }
            spinner.setSelection(position, false);

            Button test = new Button(context);
            test.setText("测试启动");
            test.setAllCaps(false);
            test.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            LinearLayout.LayoutParams testLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            testLp.topMargin = dp(context, 8);
            parent.addView(test, testLp);
            test.setOnClickListener(v -> {
                String target = currentPkg();
                if ("none".equals(target)) {
                    Toast.makeText(context, "请先选择应用", Toast.LENGTH_SHORT).show();
                    return;
                }
                String modeSpec = currentMode();
                AppLauncher.launch(context, target, currentActivity(), modeSpec);
                Toast.makeText(context, "已启动 " + target + "（模式 " + modeSpec + "）",
                        Toast.LENGTH_SHORT).show();
            });

            final TextView capability = label(context, "正在检测小窗能力…",
                    12, Color.RED);
            LinearLayout.LayoutParams capabilityLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            capabilityLp.topMargin = dp(context, 6);
            parent.addView(capability, capabilityLp);
            final Handler main = new Handler(Looper.getMainLooper());
            new Thread(() -> {
                final String text = AppLauncher.capabilityHint();
                main.post(() -> {
                    try {
                        capability.setText(text);
                    } catch (Throwable ignored) {
                    }
                });
            }, "doubao-root-probe").start();

            TextView overlayHint = label(context,
                    "若部分应用打不开，请给「豆包下滑手势」授予悬浮窗权限："
                            + "模块进程需要它才能在后台启动输入法看不见的应用。",
                    12, Color.RED);
            LinearLayout.LayoutParams overlayHintLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            overlayHintLp.topMargin = dp(context, 6);
            parent.addView(overlayHint, overlayHintLp);

            Button overlay = new Button(context);
            overlay.setText("授予悬浮窗权限");
            overlay.setAllCaps(false);
            overlay.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            LinearLayout.LayoutParams overlayLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            overlayLp.topMargin = dp(context, 6);
            parent.addView(overlay, overlayLp);
            overlay.setOnClickListener(v -> {
                try {
                    android.content.Intent settings = new android.content.Intent(
                            android.provider.Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                            android.net.Uri.parse("package:work.doubao.gesture"));
                    settings.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
                    context.startActivity(settings);
                } catch (Throwable error) {
                    Toast.makeText(context, "无法打开权限设置：" + error.getClass().getSimpleName(),
                            Toast.LENGTH_SHORT).show();
                }
            });
        } catch (Throwable error) {
            Bridge.logError("add open-app section", error);
        }
    }

    /** Switches the action spinner to the "打开应用" entry. */
    private static void selectOpenAppAction() {
        Spinner action = actionSpinner;
        if (action == null) return;
        try {
            android.widget.SpinnerAdapter adapter = action.getAdapter();
            if (adapter == null) return;
            for (int i = 0; i < adapter.getCount(); i++) {
                Object item = adapter.getItem(i);
                if (item != null && ACTION_NAME.equals(item.toString())) {
                    action.setSelection(i, false);
                    return;
                }
            }
        } catch (Throwable error) {
            Bridge.logError("select open-app action", error);
        }
    }

    /** Current package name of the open dialog, or {@code none} when empty. */
    public static String currentPkg() {
        EditText field = pkgField;
        if (field == null) return "none";
        try {
            String value = field.getText() == null ? "" : field.getText().toString().trim();
            return value.isEmpty() ? "none" : value;
        } catch (Throwable error) {
            Bridge.logError("read package field", error);
            return "none";
        }
    }

    /** Launch activity of the picked package, or {@code none} when unknown. */
    public static String currentActivity() {
        String value = activityName;
        return (value == null || value.isEmpty()) ? "none" : value;
    }

    /** Current mode spec: {@code off} for full screen, otherwise {@code auto}. */
    public static String currentMode() {
        Spinner spinner = modeSpinner;
        if (spinner == null) return AppLauncher.SPEC_OFF;
        try {
            return spinner.getSelectedItemPosition() == POS_OFF
                    ? AppLauncher.SPEC_OFF : AppLauncher.SPEC_AUTO;
        } catch (Throwable error) {
            Bridge.logError("read mode field", error);
            return AppLauncher.SPEC_OFF;
        }
    }

    /** Key code the open dialog is bound to, or -1. */
    public static int boundKeyCode() {
        return boundKeyCode;
    }

    /** Drops the widget references (called from SwipeSettingsUI.clearStaticRefs). */
    public static void release() {
        pkgField = null;
        modeSpinner = null;
        actionSpinner = null;
        activityName = null;
        boundKeyCode = -1;
    }
}
