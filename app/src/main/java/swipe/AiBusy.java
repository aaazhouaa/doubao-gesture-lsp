package swipe;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

/* Decompiled from the original swipe.dex. */
public class AiBusy {
    private static final long DELAY_MS = 600;
    private static final Handler H = new Handler(Looper.getMainLooper());
    private static final Runnable SHOW = new Runnable() { // from class: swipe.AiBusy.1
        @Override // java.lang.Runnable
        public void run() {
            Context context = AiBusy.sCtx;
            if (context == null) {
                return;
            }
            Toast unused = AiBusy.sToast = Toast.makeText(context, "AI 处理中…", 1);
            AiBusy.sToast.show();
        }
    };
    private static Context sCtx;
    private static Toast sToast;

    /* JADX INFO: Access modifiers changed from: private */
    public static void doHide() {
        H.removeCallbacks(SHOW);
        if (sToast != null) {
            sToast.cancel();
            sToast = null;
        }
    }

    public static void hide() {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            doHide();
        } else {
            H.post(new Runnable() { // from class: swipe.AiBusy.2
                @Override // java.lang.Runnable
                public void run() {
                    AiBusy.doHide();
                }
            });
        }
    }

    public static void show(Context context) {
        sCtx = context;
        H.removeCallbacks(SHOW);
        H.postDelayed(SHOW, DELAY_MS);
    }
}
