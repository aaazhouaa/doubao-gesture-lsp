package swipe;

import android.animation.ValueAnimator;
import android.graphics.Rect;

/* Decompiled from the original swipe.dex. */
public class JellySlot {
    public ValueAnimator anim;
    public Rect rect;
    public float tilt;
    public int touchX;
    public int touchY;
    public float w;

    public JellySlot(Rect rect) {
        this.rect = rect;
    }
}
