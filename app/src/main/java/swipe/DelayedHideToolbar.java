package swipe;

import com.bytedance.android.doubaoime.KeyboardJni;

/* Decompiled from the original swipe.dex. */
public class DelayedHideToolbar implements Runnable {
    @Override // java.lang.Runnable
    public void run() {
        KeyboardJni.showToolbar(false);
    }
}
