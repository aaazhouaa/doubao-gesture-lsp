package swipe;

import android.graphics.Color;
import android.graphics.Rect;
import android.view.View;
import java.util.Random;

/* Decompiled from the original swipe.dex. */
public class GlowChainRunnable implements Runnable {
    private final int color;
    private final int depth;
    private final Rect keyRect;
    private final View view;

    public GlowChainRunnable(View view, Rect rect, int i, int i2) {
        this.view = view;
        this.keyRect = rect;
        this.depth = i;
        this.color = i2;
    }

    @Override // java.lang.Runnable
    public void run() throws NumberFormatException {
        int iHSVToColor = this.color;
        if (SwipeManager.getConfigValue("key_effect_random_color").equals("true")) {
            iHSVToColor = Color.HSVToColor(new float[]{new Random(System.nanoTime()).nextInt(360), 1.0f, 1.0f});
        }
        ThemeManager.startGlowChain(this.view, this.keyRect, this.depth, iHSVToColor);
    }
}
