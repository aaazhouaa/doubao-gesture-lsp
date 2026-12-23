package swipe;

import android.content.Context;
import android.widget.Toast;

/* Decompiled from the original swipe.dex. */
public class ToastR implements Runnable {
    public Context c;
    public String m;

    @Override // java.lang.Runnable
    public void run() {
        if (this.c == null || this.m == null) {
            return;
        }
        Toast.makeText(this.c, this.m, 1).show();
    }
}
