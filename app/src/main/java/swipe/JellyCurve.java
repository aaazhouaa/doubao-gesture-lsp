package swipe;

import android.animation.TimeInterpolator;

/* Decompiled from the original swipe.dex. */
public class JellyCurve implements TimeInterpolator {
    private float amp;

    public JellyCurve() throws NumberFormatException {
        float f = 0.5f;
        try {
            float f2 = Float.parseFloat(SwipeManager.getConfigValue("key_jelly_scale"));
            if (f2 <= 0.8f && f2 >= 0.1f) {
                f = f2;
            }
        } catch (Exception e) {
        }
        this.amp = f;
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f) {
        if (f < 0.0f || f > 1.0f) {
            return 0.0f;
        }
        double d = f;
        return (float) (Math.exp(-(4.0d * d)) * Math.sin(d * 11.0d) * this.amp);
    }
}
