package work.doubao.gesture.runtime;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;

import java.util.concurrent.atomic.AtomicInteger;

/**
 * Starts an application from the module's own process.
 *
 * <p>The IME process cannot see most installed packages (Android 11+ package
 * visibility), so {@code getLaunchIntentForPackage()} returns {@code null}
 * there and even an explicit component launch can be refused.  This receiver
 * runs in the module process, which declares {@code QUERY_ALL_PACKAGES}, so it
 * can always resolve the launch intent; with {@code SYSTEM_ALERT_WINDOW}
 * granted it may also start activities from the background.
 *
 * <p>Result code of the ordered broadcast: {@link #RESULT_OK} on success,
 * {@link #RESULT_FAILED} otherwise (the caller then falls back to its own
 * strategies).
 */
public class LaunchReceiver extends BroadcastReceiver {
    public static final String ACTION_LAUNCH = "work.doubao.gesture.action.LAUNCH";
    public static final String EXTRA_PKG = "pkg";
    public static final String EXTRA_ACTIVITY = "activity";
    public static final String EXTRA_MODE = "mode";
    public static final String EXTRA_URI = "uri";

    public static final int RESULT_OK = 1;
    public static final int RESULT_FAILED = 0;

    private static final AtomicInteger LAST_ERROR = new AtomicInteger(0);

    @Override
    public void onReceive(Context context, Intent intent) {
        if (context == null || intent == null || !ACTION_LAUNCH.equals(intent.getAction())) {
            return;
        }
        final PendingResult pending = goAsync();
        final Context app = context.getApplicationContext();
        final String pkg = intent.getStringExtra(EXTRA_PKG);
        final String activity = intent.getStringExtra(EXTRA_ACTIVITY);
        final int mode = intent.getIntExtra(EXTRA_MODE, 0);
        final String uri = intent.getStringExtra(EXTRA_URI);
        new Thread(() -> {
            int result;
            try {
                result = start(app, pkg, activity, mode, uri);
            } catch (Throwable error) {
                Bridge.logError("module launch", error);
                result = RESULT_FAILED;
            }
            pending.setResultCode(result);
            pending.finish();
        }, "doubao-module-launch").start();
    }

    private static int start(Context context, String pkg, String activity, int mode, String uri) {
        if (uri != null && !uri.isEmpty()) {
            Intent uriIntent = null;
            try {
                uriIntent = Intent.parseUri(uri, 0);
            } catch (Throwable error) {
                Bridge.logError("module uri parse", error);
            }
            if (uriIntent == null) {
                Bridge.log("module uri launch: no intent for " + uri);
                return RESULT_FAILED;
            }
            uriIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (mode > 0) {
                Bundle options = AppLauncher.buildFreeformOptions(context, mode);
                if (options != null) {
                    try {
                        context.startActivity(uriIntent, options);
                        Bridge.log("module freeform uri launch " + uri + " mode=" + mode);
                        return RESULT_OK;
                    } catch (Throwable error) {
                        Bridge.logError("module freeform uri launch failed", error);
                    }
                }
            }
            try {
                context.startActivity(uriIntent);
                Bridge.log("module uri launch " + uri);
                return RESULT_OK;
            } catch (Throwable error) {
                LAST_ERROR.incrementAndGet();
                Bridge.logError("module uri launch failed " + uri, error);
                return RESULT_FAILED;
            }
        }
        if (pkg == null || pkg.isEmpty() || "none".equals(pkg)) {
            return RESULT_FAILED;
        }
        Intent launch = null;
        if (activity != null && !activity.isEmpty() && !"none".equals(activity)) {
            try {
                launch = new Intent(Intent.ACTION_MAIN);
                launch.addCategory(Intent.CATEGORY_LAUNCHER);
                launch.setComponent(new ComponentName(pkg, activity));
            } catch (Throwable error) {
                Bridge.logError("module launch component", error);
            }
        }
        if (launch == null) {
            try {
                launch = context.getPackageManager().getLaunchIntentForPackage(pkg);
            } catch (Throwable error) {
                Bridge.logError("module launch intent", error);
            }
        }
        if (launch == null) {
            Bridge.log("module launch: no intent for " + pkg);
            return RESULT_FAILED;
        }
        launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);

        if (mode > 0) {
            Bundle options = AppLauncher.buildFreeformOptions(context, mode);
            if (options != null) {
                try {
                    context.startActivity(launch, options);
                    Bridge.log("module freeform launch " + pkg + " mode=" + mode);
                    return RESULT_OK;
                } catch (Throwable error) {
                    Bridge.logError("module freeform launch failed", error);
                }
            }
        }
        try {
            context.startActivity(launch);
            Bridge.log("module launch " + pkg);
            return RESULT_OK;
        } catch (Throwable error) {
            LAST_ERROR.incrementAndGet();
            Bridge.logError("module launch failed " + pkg, error);
            return RESULT_FAILED;
        }
    }
}
