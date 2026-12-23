package swipe;

import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;

/* Decompiled from the original swipe.dex. */
public class GlowEffectDrawable extends KeyEffectDrawable {
    private static final int BLUR_MARGIN = 48;
    private final RectF drawRect;
    private final Paint glowPaint;
    private final Rect keyRect;
    private Bitmap mBmp;
    private Canvas mCanvas;
    private boolean mDead;
    private float mRenderedProgress;

    public GlowEffectDrawable(Rect rect, int i) {
        super(0.0f, 0.0f, 0.0f, i);
        this.drawRect = new RectF();
        this.mRenderedProgress = -1.0f;
        this.keyRect = rect;
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(i);
        this.glowPaint = paint;
    }

    private void drawGlow(Canvas canvas, float f) throws NumberFormatException {
        this.glowPaint.setMaskFilter(new BlurMaskFilter((24.0f * f) + 8.0f, BlurMaskFilter.Blur.NORMAL));
        this.glowPaint.setAlpha((int) ((1.0f - f) * 220.0f));
        this.drawRect.set(this.keyRect.left, this.keyRect.top, this.keyRect.right, this.keyRect.bottom);
        float f2 = 6.0f;
        try {
            float f3 = Float.parseFloat(SwipeManager.getConfigValue("key_corner_radius"));
            if (f3 >= 0.0f) {
                f2 = f3;
            }
        } catch (NumberFormatException e) {
        }
        canvas.drawRoundRect(this.drawRect, f2, f2, this.glowPaint);
    }

    private boolean renderOffscreen(float f) throws NumberFormatException {
        if (this.mDead) {
            return false;
        }
        int iWidth = this.keyRect.width() + 96;
        int iHeight = this.keyRect.height() + 96;
        if (iWidth <= 0 || iHeight <= 0) {
            return false;
        }
        try {
            if (this.mBmp == null || this.mBmp.getWidth() != iWidth || this.mBmp.getHeight() != iHeight) {
                this.mBmp = Bitmap.createBitmap(iWidth, iHeight, Bitmap.Config.ARGB_8888);
                this.mRenderedProgress = -1.0f;
            }
            if (this.mRenderedProgress == f) {
                return true;
            }
            if (this.mCanvas == null) {
                this.mCanvas = new Canvas();
            }
            this.mCanvas.setBitmap(this.mBmp);
            this.mCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
            this.mCanvas.translate(-(this.keyRect.left - 48), -(this.keyRect.top - 48));
            drawGlow(this.mCanvas, f);
            this.mRenderedProgress = f;
            return true;
        } catch (Throwable th) {
            this.mBmp = null;
            return false;
        }
    }

    @Override // swipe.KeyEffectDrawable, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) throws NumberFormatException {
        float f = this.progress;
        if (f <= 0.0f || this.mDead) {
            return;
        }
        if (canvas.isHardwareAccelerated() && renderOffscreen(f) && this.mBmp != null) {
            canvas.drawBitmap(this.mBmp, this.keyRect.left - 48, this.keyRect.top - 48, (Paint) null);
        } else {
            drawGlow(canvas, f);
        }
    }

    @Override // swipe.KeyEffectDrawable
    public void recycle() {
        this.mDead = true;
        if (this.mCanvas != null) {
            this.mCanvas.setBitmap(null);
            this.mCanvas = null;
        }
        if (this.mBmp != null) {
            this.mBmp.recycle();
            this.mBmp = null;
            this.mRenderedProgress = -1.0f;
        }
    }
}
