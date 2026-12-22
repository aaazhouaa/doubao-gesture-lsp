package work.doubao.gesture.runtime;

import android.app.ActivityOptions;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Launches an installed application from a down-swipe gesture, optionally in a
 * small (free-form / floating) window.
 *
 * <p>Small-window launch is attempted through two strategies, in order:
 *
 * <ol>
 *   <li><b>shell</b> — {@code su -c "am start --windowingMode <mode> -n <component>"}.
 *       ColorOS only honours {@code windowingMode} when the caller has shell /
 *       root identity; a plain application call is accepted but silently
 *       downgraded to a full-screen launch.</li>
 *   <li><b>direct</b> — {@code ActivityOptions.makeBasic()} +
 *       {@code setLaunchBounds()} + the hidden
 *       {@code ActivityOptions#setLaunchWindowingMode(int)} reached by
 *       reflection after exempting {@code Landroid/app/} from the hidden-API
 *       block list.  Works on ROMs that accept the option from ordinary apps.</li>
 * </ol>
 *
 * <p>Vendor window-mode values (same table the WeType swipe module uses):
 *
 * <pre>
 *   ColorOS / realme UI / OnePlus / OPPO : 100
 *   HyperOS / MIUI / OriginOS / AOSP     : 5
 *   Flyme                                : 11
 *   MagicOS / EMUI                       : 102
 * </pre>
 *
 * <p>Every failure degrades to a plain full-screen launch, so a gesture never
 * leaves the keyboard without feedback.
 */
public final class AppLauncher {
    private static final String TAG = "DoubaoGestureApp";

    /** No small window: plain full-screen launch. */
    public static final int MODE_FULLSCREEN = 0;

    /** Stored mode value meaning "detect from the running ROM". */
    public static final String SPEC_AUTO = "auto";
    /** Stored mode value meaning "do not use a small window". */
    public static final String SPEC_OFF = "off";

    private static final float BOUNDS_WIDTH_RATIO = 0.73f;
    private static final float BOUNDS_HEIGHT_RATIO = 0.62f;

    private static volatile Boolean rootAvailable;
    private static volatile boolean hiddenApiExempted;

    private AppLauncher() {
    }

    // ------------------------------------------------------------------
    // Vendor detection
    // ------------------------------------------------------------------

    private static boolean matches(String brand, String manufacturer, String... keys) {
        for (String key : keys) {
            if (brand.contains(key) || manufacturer.contains(key)) {
                return true;
            }
        }
        return false;
    }

    /** Window mode value that the current ROM uses for its small window. */
    public static int detectMode() {
        String brand = lower(Build.BRAND);
        String manufacturer = lower(Build.MANUFACTURER);
        if (matches(brand, manufacturer, "realme")) return 100;
        if (matches(brand, manufacturer, "oneplus")) return 100;
        if (matches(brand, manufacturer, "oppo", "oplus")) return 100;
        if (matches(brand, manufacturer, "meizu")) return 11;
        if (matches(brand, manufacturer, "redmi", "xiaomi", "poco")) return 5;
        if (matches(brand, manufacturer, "iqoo", "vivo")) return 5;
        if (matches(brand, manufacturer, "honor")) return 102;
        if (matches(brand, manufacturer, "huawei")) return 102;
        return 5;
    }

    /** Human readable ROM name used by the settings page. */
    public static String detectVendorName() {
        String brand = lower(Build.BRAND);
        String manufacturer = lower(Build.MANUFACTURER);
        if (matches(brand, manufacturer, "realme")) return "realme UI";
        if (matches(brand, manufacturer, "oneplus")) return "ColorOS";
        if (matches(brand, manufacturer, "oppo", "oplus")) return "ColorOS";
        if (matches(brand, manufacturer, "meizu")) return "Flyme";
        if (matches(brand, manufacturer, "redmi", "xiaomi", "poco")) return "HyperOS";
        if (matches(brand, manufacturer, "iqoo", "vivo")) return "OriginOS";
        if (matches(brand, manufacturer, "honor")) return "MagicOS";
        if (matches(brand, manufacturer, "huawei")) return "EMUI";
        return "AOSP";
    }

    /** "ColorOS · 100" style label for the auto-detect entry. */
    public static String describeAuto() {
        return detectVendorName() + " · " + detectMode();
    }

    private static String lower(String value) {
        return value == null ? "" : value.toLowerCase(Locale.ROOT);
    }

    /**
     * Turns a stored mode spec into a windowing mode.
     *
     * @return {@link #MODE_FULLSCREEN} for full screen, otherwise the mode value
     */
    public static int resolveMode(String spec) {
        if (spec == null || spec.isEmpty() || SPEC_OFF.equals(spec) || "none".equals(spec)) {
            return MODE_FULLSCREEN;
        }
        if (SPEC_AUTO.equals(spec)) {
            return detectMode();
        }
        try {
            int parsed = Integer.parseInt(spec.trim());
            return parsed > 0 ? parsed : MODE_FULLSCREEN;
        } catch (Throwable ignored) {
            return detectMode();
        }
    }

    /** True when {@code su} is usable, i.e. the shell strategy can run. */
    public static boolean hasRoot() {
        Boolean cached = rootAvailable;
        if (cached != null) return cached;
        boolean available = false;
        try {
            ProcessBuilder builder = new ProcessBuilder("su", "-c", "id -u");
            builder.redirectErrorStream(true);
            Process process = builder.start();
            String output = readAll(process.getInputStream());
            process.waitFor(2, TimeUnit.SECONDS);
            available = output.trim().startsWith("0");
        } catch (Throwable error) {
            available = false;
        }
        rootAvailable = available;
        return available;
    }

    /** Short capability description shown in the settings block. */
    public static String capabilityHint() {
        if (hasRoot()) {
            return "小窗通过 root shell 启动（am start --windowingMode），已检测到 su 可用。";
        }
        return "未检测到 root：部分 ROM（如 ColorOS）会忽略普通应用的小窗参数，"
                + "此时会以全屏打开；需要 root 才能强制小窗。";
    }

    // ------------------------------------------------------------------
    // Launch
    // ------------------------------------------------------------------

    /** Launches {@code pkg} using the module context. */
    public static void launch(String pkg, String modeSpec) {
        launch(Bridge.context(), pkg, null, modeSpec);
    }

    /**
     * Launches {@code pkg}.
     *
     * @param context  host context (IME service or application context)
     * @param pkg      target package name
     * @param modeSpec {@code off} / {@code none} for full screen, {@code auto} for
     *                 ROM detection, or an explicit windowing mode value
     */
    public static void launch(Context context, String pkg, String modeSpec) {
        launch(context, pkg, null, modeSpec);
    }

    /**
     * Launches {@code pkg}, optionally through an explicit launch activity.
     *
     * <p>{@code PackageManager.getLaunchIntentForPackage()} returns {@code null}
     * for packages this process cannot see (Android 11+ package visibility),
     * which is why apps discovered through the module's full list failed to
     * start.  The explicit component — and the root shell — bypass that.
     *
     * @param activity fully qualified launch activity class, or {@code null}
     */
    public static void launch(Context context, String pkg, String activity, String modeSpec) {
        if (context == null || pkg == null || pkg.isEmpty() || "none".equals(pkg)) {
            return;
        }
        new Thread(() -> {
            int mode = resolveMode(modeSpec);
            // Preferred: the module process can see every package.
            if (launchViaModule(context, pkg, activity, mode)) {
                return;
            }
            launchInternal(context, pkg, activity, modeSpec);
        }, "doubao-app-launch").start();
    }

    /**
     * Launches a bare-URI custom command (for example {@code aitoolbar://scan}),
     * optionally in a small window.
     *
     * <p>Bare URI commands used to call {@code Context.startActivity(Intent)}
     * directly, so the per-key small-window mode never applied.  This mirrors
     * {@link #launch(Context, String, String, String)}: module process first,
     * then in-process fallbacks.
     */
    public static void launchUri(Context context, String uri, String modeSpec) {
        if (context == null || uri == null || uri.isEmpty()) {
            return;
        }
        new Thread(() -> {
            int mode = resolveMode(modeSpec);
            if (launchUriViaModule(context, uri, mode)) {
                return;
            }
            launchUriInternal(context, uri, modeSpec);
        }, "doubao-uri-launch").start();
    }

    /** Asks the module process to start a URI (ordered broadcast). */
    private static boolean launchUriViaModule(Context context, String uri, int mode) {
        try {
            Intent intent = new Intent(LaunchReceiver.ACTION_LAUNCH);
            intent.setComponent(new ComponentName("work.doubao.gesture",
                    "work.doubao.gesture.runtime.LaunchReceiver"));
            intent.addFlags(Intent.FLAG_INCLUDE_STOPPED_PACKAGES);
            intent.putExtra(LaunchReceiver.EXTRA_URI, uri);
            intent.putExtra(LaunchReceiver.EXTRA_MODE, mode);
            final CountDownLatch latch = new CountDownLatch(1);
            final AtomicInteger result = new AtomicInteger(LaunchReceiver.RESULT_FAILED);
            context.sendOrderedBroadcast(intent, null, new BroadcastReceiver() {
                @Override
                public void onReceive(Context ctx, Intent received) {
                    result.set(getResultCode());
                    latch.countDown();
                }
            }, null, 0, null, null);
            if (!latch.await(4, TimeUnit.SECONDS)) {
                Bridge.log("module uri launch: timeout");
                return false;
            }
            return result.get() == LaunchReceiver.RESULT_OK;
        } catch (Throwable error) {
            Bridge.logError("module uri launch broadcast", error);
            return false;
        }
    }

    private static void launchUriInternal(Context context, String uri, String modeSpec) {
        int mode = resolveMode(modeSpec);
        Intent intent = null;
        try {
            intent = Intent.parseUri(uri, 0);
        } catch (Throwable error) {
            Bridge.logError("parse uri " + uri, error);
        }
        if (intent == null) {
            Bridge.log("uri launch failed for " + uri);
            return;
        }
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        if (hasRoot() && startViaShellUri(uri, mode)) {
            return;
        }
        if (startWithMode(context, intent, mode)) {
            return;
        }
        Bridge.log("uri launch failed for " + uri);
        toast(context, "无法打开链接：" + uri);
    }

    /**
     * Asks the module process to start the app (ordered broadcast, result code
     * tells whether it worked).
     */
    private static boolean launchViaModule(Context context, String pkg, String activity, int mode) {
        try {
            Intent intent = new Intent(LaunchReceiver.ACTION_LAUNCH);
            intent.setComponent(new ComponentName("work.doubao.gesture",
                    "work.doubao.gesture.runtime.LaunchReceiver"));
            intent.addFlags(Intent.FLAG_INCLUDE_STOPPED_PACKAGES);
            intent.putExtra(LaunchReceiver.EXTRA_PKG, pkg);
            intent.putExtra(LaunchReceiver.EXTRA_ACTIVITY, activity);
            intent.putExtra(LaunchReceiver.EXTRA_MODE, mode);
            final CountDownLatch latch = new CountDownLatch(1);
            final AtomicInteger result = new AtomicInteger(LaunchReceiver.RESULT_FAILED);
            context.sendOrderedBroadcast(intent, null, new BroadcastReceiver() {
                @Override
                public void onReceive(Context ctx, Intent received) {
                    result.set(getResultCode());
                    latch.countDown();
                }
            }, null, 0, null, null);
            if (!latch.await(4, TimeUnit.SECONDS)) {
                Bridge.log("module launch: timeout");
                return false;
            }
            return result.get() == LaunchReceiver.RESULT_OK;
        } catch (Throwable error) {
            Bridge.logError("module launch broadcast", error);
            return false;
        }
    }

    private static void launchInternal(Context context, String pkg, String activity, String modeSpec) {
        int mode = resolveMode(modeSpec);
        ComponentName component = resolveComponent(context, pkg, activity);

        // 1) root shell — works for packages this process cannot even see
        if (component != null && hasRoot() && startViaShell(component, mode)) {
            return;
        }

        // 2) explicit component launch
        if (component != null) {
            Intent explicit = new Intent(Intent.ACTION_MAIN);
            explicit.addCategory(Intent.CATEGORY_LAUNCHER);
            explicit.setComponent(component);
            explicit.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (startWithMode(context, explicit, mode)) {
                return;
            }
        }

        // 3) launcher intent — only for packages visible to this process
        Intent launcher = null;
        try {
            launcher = context.getPackageManager().getLaunchIntentForPackage(pkg);
        } catch (Throwable error) {
            Bridge.logError("resolve launch intent " + pkg, error);
        }
        if (launcher != null) {
            launcher.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (startWithMode(context, launcher, mode)) {
                return;
            }
        }

        // 4) root monkey — needs no component at all
        if (hasRoot() && startViaMonkey(pkg)) {
            return;
        }

        Bridge.log("launch failed for " + pkg);
        toast(context, "无法打开应用：" + pkg);
    }

    private static ComponentName resolveComponent(Context context, String pkg, String activity) {
        if (activity != null && !activity.isEmpty() && !"none".equals(activity)) {
            try {
                return new ComponentName(pkg, activity);
            } catch (Throwable ignored) {
            }
        }
        try {
            Intent intent = context.getPackageManager().getLaunchIntentForPackage(pkg);
            if (intent != null && intent.getComponent() != null) {
                return intent.getComponent();
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static boolean startWithMode(Context context, Intent intent, int mode) {
        if (mode > MODE_FULLSCREEN) {
            Bundle options = buildFreeformOptions(context, mode);
            if (options != null) {
                try {
                    context.startActivity(intent, options);
                    Bridge.log("freeform(direct) launch mode=" + mode);
                    return true;
                } catch (Throwable error) {
                    Bridge.logError("direct freeform launch failed", error);
                }
            }
        }
        try {
            context.startActivity(intent);
            return true;
        } catch (Throwable error) {
            Bridge.logError("start activity failed", error);
            return false;
        }
    }

    private static boolean startViaMonkey(String pkg) {
        String output = runSu("monkey -p " + pkg + " -c android.intent.category.LAUNCHER 1", 6);
        if (output == null) {
            return false;
        }
        Bridge.log("monkey: " + output.replace('\n', ' '));
        return output.contains("Events injected") || output.contains("allow package");
    }

    // ------------------------------------------------------------------
    // Strategy 1: shell (root) launch
    // ------------------------------------------------------------------

    private static boolean startViaShell(ComponentName component, int mode) {
        String flat = component.flattenToShortString();
        String[] commands;
        if (mode > MODE_FULLSCREEN) {
            commands = new String[]{
                    "am start --windowingMode " + mode
                            + " -a android.intent.action.MAIN"
                            + " -c android.intent.category.LAUNCHER"
                            + " -n " + flat,
                    "cmd activity start-activity --windowingMode " + mode + " -n " + flat,
            };
        } else {
            commands = new String[]{
                    "am start -a android.intent.action.MAIN"
                            + " -c android.intent.category.LAUNCHER"
                            + " -n " + flat,
            };
        }
        for (String command : commands) {
            String output = runSu(command, 4);
            if (output == null) {
                continue;
            }
            Bridge.log("shell: " + command + " => " + output.replace('\n', ' '));
            if (output.contains("Starting: Intent") || output.contains("Starting activity")) {
                return true;
            }
            if (output.contains("Unknown option") || output.contains("Error")) {
                continue;
            }
        }
        Bridge.log("shell freeform launch failed for " + flat);
        return false;
    }

    private static boolean startViaShellUri(String uri, int mode) {
        String quoted = "'" + uri.replace("'", "'\\''") + "'";
        String[] commands;
        if (mode > MODE_FULLSCREEN) {
            commands = new String[]{
                    "am start --windowingMode " + mode
                            + " -a android.intent.action.VIEW -d " + quoted,
                    "cmd activity start-activity --windowingMode " + mode
                            + " -a android.intent.action.VIEW -d " + quoted,
            };
        } else {
            commands = new String[]{
                    "am start -a android.intent.action.VIEW -d " + quoted,
            };
        }
        for (String command : commands) {
            String output = runSu(command, 4);
            if (output == null) {
                continue;
            }
            Bridge.log("shell: " + command + " => " + output.replace('\n', ' '));
            if (output.contains("Starting: Intent") || output.contains("Starting activity")) {
                return true;
            }
            if (output.contains("Unknown option") || output.contains("Error")) {
                continue;
            }
        }
        Bridge.log("shell uri launch failed for " + uri);
        return false;
    }

    /** Runs a shell command through {@code su}; {@code null} when it fails. */
    public static String runSuCommand(String command, int timeoutSeconds) {
        return runSu(command, timeoutSeconds);
    }

    private static String runSu(String command, int timeoutSeconds) {
        Process process = null;
        try {
            ProcessBuilder builder = new ProcessBuilder("su", "-c", command);
            builder.redirectErrorStream(true);
            process = builder.start();
            final Process running = process;
            final StringBuilder output = new StringBuilder();
            Thread reader = new Thread(() -> output.append(readAll(running.getInputStream())),
                    "doubao-su-reader");
            reader.setDaemon(true);
            reader.start();
            if (!process.waitFor(timeoutSeconds, TimeUnit.SECONDS)) {
                process.destroy();
                return null;
            }
            reader.join(1500);
            return output.toString();
        } catch (Throwable error) {
            return null;
        } finally {
            if (process != null) {
                process.destroy();
            }
        }
    }

    private static String readAll(InputStream stream) {
        StringBuilder builder = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(stream, StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) {
                builder.append(line).append('\n');
            }
        } catch (Throwable ignored) {
        }
        return builder.toString();
    }

    // ------------------------------------------------------------------
    // Strategy 2: direct free-form options
    // ------------------------------------------------------------------

    /** Builds the free-form launch options, or {@code null} when unsupported. */
    public static Bundle buildFreeformOptions(Context context, int mode) {
        try {
            ActivityOptions options = ActivityOptions.makeBasic();
            Rect bounds = computeBounds(context);
            if (bounds != null) {
                try {
                    options.setLaunchBounds(bounds);
                } catch (Throwable error) {
                    Bridge.logError("setLaunchBounds rejected", error);
                }
            }
            Method setter = resolveSetLaunchWindowingMode();
            if (setter == null) {
                Bridge.log("setLaunchWindowingMode not found on this ROM");
                return null;
            }
            setter.setAccessible(true);
            setter.invoke(options, Integer.valueOf(mode));
            return options.toBundle();
        } catch (Throwable error) {
            Bridge.logError("build freeform options", error);
            return null;
        }
    }

    private static Rect computeBounds(Context context) {
        try {
            DisplayMetrics metrics = context.getResources().getDisplayMetrics();
            int width = metrics.widthPixels;
            int height = metrics.heightPixels;
            if (width <= 0 || height <= 0) {
                return null;
            }
            int targetWidth = (int) (width * BOUNDS_WIDTH_RATIO);
            int targetHeight = (int) (height * BOUNDS_HEIGHT_RATIO);
            if (targetWidth <= 0 || targetHeight <= 0) {
                return null;
            }
            int left = (width - targetWidth) / 2;
            int top = (height - targetHeight) / 2;
            return new Rect(left, top, left + targetWidth, top + targetHeight);
        } catch (Throwable error) {
            Bridge.logError("compute freeform bounds", error);
            return null;
        }
    }

    private static Method resolveSetLaunchWindowingMode() {
        exemptHiddenApi();
        Class<?> type = ActivityOptions.class;
        try {
            return type.getDeclaredMethod("setLaunchWindowingMode", int.class);
        } catch (Throwable ignored) {
            // Fall through to a scan: some ROMs declare the method with a
            // different signature ordering or after obfuscation-free patches.
        }
        try {
            for (Method method : type.getDeclaredMethods()) {
                if (!"setLaunchWindowingMode".equals(method.getName())) continue;
                Class<?>[] params = method.getParameterTypes();
                if (params.length == 1 && params[0] == int.class) {
                    return method;
                }
            }
        } catch (Throwable error) {
            Bridge.logError("scan setLaunchWindowingMode", error);
        }
        return null;
    }

    private static void exemptHiddenApi() {
        if (hiddenApiExempted) return;
        hiddenApiExempted = true;
        try {
            Class<?> vmRuntime = Class.forName("dalvik.system.VMRuntime");
            Method getRuntime = vmRuntime.getDeclaredMethod("getRuntime");
            Object runtime = getRuntime.invoke(null);
            if (runtime == null) return;
            Method exempt = vmRuntime.getDeclaredMethod("setHiddenApiExemptions", String[].class);
            exempt.setAccessible(true);
            exempt.invoke(runtime, (Object) new String[]{"Landroid/app/"});
        } catch (Throwable error) {
            Bridge.log("hidden api exemption skipped: " + error.getClass().getSimpleName());
        }
    }

    private static void toast(Context context, String message) {
        try {
            Toast.makeText(context, message, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }
}
