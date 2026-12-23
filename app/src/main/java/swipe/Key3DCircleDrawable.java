package swipe;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.view.View;

/* Decompiled from the original swipe.dex. */
public class Key3DCircleDrawable extends Drawable {
    private final int baseColor;
    private final Paint fillPaint;
    private final float fixedInsetPx;
    private final float radiusPx;
    private final RectF rect;
    private final float strength;
    private final View view;

    public Key3DCircleDrawable(View view, int i) {
        this(view, i, 0.0f, 0.0f, 1.0f);
    }

    public Key3DCircleDrawable(View view, int i, float f, float f2, float f3) {
        this.fillPaint = new Paint(1);
        this.rect = new RectF();
        this.view = view;
        this.baseColor = i;
        this.radiusPx = f;
        this.fixedInsetPx = f2;
        this.strength = f3 <= 0.0f ? 1.0f : f3;
        this.fillPaint.setStyle(Paint.Style.FILL);
        this.fillPaint.setColor(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Rect bounds = getBounds();
        if (bounds.width() <= 2 || bounds.height() <= 2) {
            return;
        }
        float f = this.fixedInsetPx;
        float f2 = bounds.left + f;
        float f3 = bounds.top + f;
        float f4 = bounds.right - f;
        float f5 = bounds.bottom - f;
        float f6 = f4 - f2;
        if (f6 > 2.0f) {
            float f7 = f5 - f3;
            if (f7 <= 2.0f) {
                return;
            }
            float fMin = this.radiusPx > 0.0f ? this.radiusPx : Math.min(f6, f7) * 0.5f;
            Key3DEffect.drawBackdropRounded(canvas, this.view, f2, f3, f4, f5, fMin, this.strength);
            this.rect.set(f2, f3, f4, f5);
            canvas.drawRoundRect(this.rect, fMin, fMin, this.fillPaint);
            Key3DEffect.drawStrokeRounded(canvas, this.view, f2, f3, f4, f5, fMin, this.strength);
        }
    }

    public int getBaseColor() {
        return this.baseColor;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.fillPaint.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.fillPaint.setColorFilter(colorFilter);
    }
}
