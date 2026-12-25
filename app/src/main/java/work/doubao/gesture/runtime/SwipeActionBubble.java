package work.doubao.gesture.runtime;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;

/**
 * Fixed swipe-down action bubble: anchors to the pressed key and draws the
 * host's stretched-key touch-tip silhouette (ShapeUtils) with host theme colors.
 */
public final class SwipeActionBubble extends View {
    private static final String HOST_PACKAGE = "com.bytedance.android.doubaoime";

    private final Paint mBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mShadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF mBubbleRect = new RectF();
    private final RectF mKeyRect = new RectF();
    private Path mPath;
    private String mLabel = "";
    private float mDensity = 1f;
    private float mRadius;
    private int mWidth;
    private int mHeight;
    private int mOriginX;
    private int mOriginY;

    public SwipeActionBubble(Context context) {
        super(context);
        setClickable(false);
        setFocusable(false);
        setWillNotDraw(false);
    }

    public void configure(String label, Rect keyRect, int viewWidth, int viewHeight) {
        mLabel = label == null ? "" : label;
        mDensity = getContext().getResources().getDisplayMetrics().density;
        float textSize = 15f * mDensity;
        mTextPaint.setTypeface(Typeface.DEFAULT_BOLD);
        mTextPaint.setTextAlign(Paint.Align.CENTER);
        mTextPaint.setTextSize(textSize);
        mTextPaint.setColor(hostColor("ime_key_text_clickable_color", 0xFF000000));

        Paint.FontMetrics fm = mTextPaint.getFontMetrics();
        float textHeight = fm.descent - fm.ascent;
        float textWidth = mTextPaint.measureText(mLabel);
        float padH = 14f * mDensity;
        float padV = 10f * mDensity;

        Rect key = keyRect != null ? new Rect(keyRect) : new Rect();
        if (key.width() <= 0 || key.height() <= 0) {
            int cx = Math.max(1, viewWidth) / 2;
            int cy = Math.max(1, viewHeight) / 2;
            int halfW = Math.round(20f * mDensity);
            int halfH = Math.round(20f * mDensity);
            key.set(cx - halfW, cy - halfH, cx + halfW, cy + halfH);
        }

        float bubbleW = Math.max(key.width() * 1.3f, textWidth + padH * 2f);
        float bubbleH = Math.max(key.height() * 1.15f, textHeight + padV * 2f);
        float centerX = key.exactCenterX();
        float gap = 2f * mDensity;
        float left = centerX - bubbleW / 2f;
        float right = centerX + bubbleW / 2f;
        float bottom = key.top - gap;
        float top = bottom - bubbleH;

        if (left < 0f) {
            left = 0f;
            right = Math.min(viewWidth, bubbleW);
        }
        if (right > viewWidth) {
            right = viewWidth;
            left = Math.max(0f, viewWidth - bubbleW);
        }
        if (top < 0f) {
            bottom += -top;
            top = 0f;
        }
        mBubbleRect.set(left, top, right, bottom);
        mKeyRect.set(key);

        mBgPaint.setColor(hostColor("ime_key_normal_press_bg_color", 0xFFBDC2C8));
        mShadowPaint.setColor(hostColor("ime_key_shadow_color", 0x4D000000));
        mShadowPaint.setMaskFilter(new BlurMaskFilter(4f * mDensity, BlurMaskFilter.Blur.NORMAL));
        mRadius = 12f * mDensity;

        float margin = 8f * mDensity;
        float minX = Math.min(mBubbleRect.left, mKeyRect.left) - margin;
        float minY = Math.min(mBubbleRect.top, mKeyRect.top) - margin;
        float maxX = Math.max(mBubbleRect.right, mKeyRect.right) + margin;
        float maxY = Math.max(mBubbleRect.bottom, mKeyRect.bottom) + margin;
        mOriginX = (int) Math.max(0f, Math.floor(minX));
        mOriginY = (int) Math.max(0f, Math.floor(minY));
        mWidth = Math.max(1, (int) Math.ceil(Math.max(maxX, mOriginX + 1)) - mOriginX);
        mHeight = Math.max(1, (int) Math.ceil(Math.max(maxY, mOriginY + 1)) - mOriginY);

        mBubbleRect.offset(-mOriginX, -mOriginY);
        mKeyRect.offset(-mOriginX, -mOriginY);
        mPath = buildStretchPath(mBubbleRect, mKeyRect);
        invalidate();
    }

    public int contentWidth() {
        return mWidth;
    }

    public int contentHeight() {
        return mHeight;
    }

    public int originX() {
        return mOriginX;
    }

    public int originY() {
        return mOriginY;
    }

    private Path buildStretchPath(RectF bubble, RectF key) {
        try {
            Class<?> cls = Class.forName(
                    "com.bytedance.android.input.keyboard.utils.ShapeUtils", true,
                    getContext().getClassLoader());
            java.lang.reflect.Method method = cls.getMethod("d",
                    float.class, float.class, float.class, float.class, float.class,
                    float.class, float.class, float.class, float.class, float.class);
            Object value = method.invoke(null,
                    mRadius, 8f * mDensity,
                    bubble.left, bubble.top, bubble.right, bubble.bottom,
                    key.left, key.top, key.right, key.bottom);
            if (value instanceof Path) return (Path) value;
        } catch (Throwable ignored) {
        }
        return null;
    }

    private int hostColor(String name, int fallback) {
        try {
            Resources resources = getContext().getResources();
            int id = resources.getIdentifier(name, "color", HOST_PACKAGE);
            if (id != 0) return resources.getColor(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        setMeasuredDimension(mWidth, mHeight);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        if (mLabel.isEmpty()) return;
        if (mPath != null) {
            canvas.save();
            canvas.translate(0f, 2f * mDensity);
            canvas.drawPath(mPath, mShadowPaint);
            canvas.restore();
            canvas.drawPath(mPath, mBgPaint);
        } else {
            float radius = 10f * mDensity;
            canvas.save();
            canvas.translate(0f, 2f * mDensity);
            canvas.drawRoundRect(mBubbleRect, radius, radius, mShadowPaint);
            canvas.restore();
            canvas.drawRoundRect(mBubbleRect, radius, radius, mBgPaint);
        }
        Paint.FontMetrics fm = mTextPaint.getFontMetrics();
        float baseline = mBubbleRect.centerY() - (fm.ascent + fm.descent) / 2f;
        canvas.drawText(mLabel, mBubbleRect.centerX(), baseline, mTextPaint);
    }
}
