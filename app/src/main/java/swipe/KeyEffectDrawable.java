package swipe;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/* Decompiled from the original swipe.dex. */
public class KeyEffectDrawable extends Drawable {
    private final int colorCenter;
    private final int colorEdge;
    private final int colorInner;
    private final int colorOuter;
    private final float cx;
    private final float cy;
    private final Paint mPaint;
    private final float maxRadius;
    protected float progress;

    public KeyEffectDrawable(float f, float f2, float f3, int i) {
        int color;
        int color2;
        int color3;
        this.cx = f;
        this.cy = f2;
        this.maxRadius = f3;
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(i);
        this.mPaint = paint;
        boolean zIsDarkMode = ThemeManager.isDarkMode();
        int color4 = -1724972801;
        try {
            color = Color.parseColor(SwipeManager.getColorConfig(zIsDarkMode, "touch_effect_color_center"));
        } catch (IllegalArgumentException e) {
            color = -1724972801;
        }
        this.colorCenter = color;
        try {
            color4 = Color.parseColor(SwipeManager.getColorConfig(zIsDarkMode, "touch_effect_color_inner"));
        } catch (IllegalArgumentException e2) {
        }
        this.colorInner = color4;
        try {
            color2 = Color.parseColor(SwipeManager.getColorConfig(zIsDarkMode, "touch_effect_color_outer"));
        } catch (IllegalArgumentException e3) {
            color2 = 1714356479;
        }
        this.colorOuter = color2;
        try {
            color3 = Color.parseColor(SwipeManager.getColorConfig(zIsDarkMode, "touch_effect_color_edge"));
        } catch (IllegalArgumentException e4) {
            color3 = 3080447;
        }
        this.colorEdge = color3;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        float f = this.progress;
        if (f <= 0.0f) {
            return;
        }
        this.mPaint.setAlpha((int) ((1.0f - f) * 255.0f));
        float f2 = this.maxRadius * ((2.0f * f) - (f * f));
        float f3 = f2 < 1.0f ? 1.0f : f2;
        this.mPaint.setShader(new RadialGradient(this.cx, this.cy, f3, new int[]{this.colorCenter, this.colorInner, this.colorOuter, this.colorEdge}, new float[]{0.0f, 0.3f, 0.7f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawCircle(this.cx, this.cy, f3, this.mPaint);
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    public void recycle() {
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    public void setProgress(float f) {
        this.progress = f;
    }
}
