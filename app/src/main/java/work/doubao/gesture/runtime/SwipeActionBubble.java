package work.doubao.gesture.runtime;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;

/** Floating label shown above the finger while a swipe-down action is armed. */
public final class SwipeActionBubble extends View {
    private final Paint mBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF mRect = new RectF();
    private final float mPaddingH;
    private final float mPaddingV;
    private final float mRadius;
    private String mLabel = "";
    private int mWidth;
    private int mHeight;

    public SwipeActionBubble(Context context) {
        super(context);
        float density = context.getResources().getDisplayMetrics().density;
        mPaddingH = 12f * density;
        mPaddingV = 7f * density;
        mRadius = 10f * density;
        mBgPaint.setColor(0xE6202020);
        mTextPaint.setColor(Color.WHITE);
        mTextPaint.setTextAlign(Paint.Align.CENTER);
        mTextPaint.setTypeface(Typeface.DEFAULT_BOLD);
        mTextPaint.setTextSize(14f * density);
        setClickable(false);
        setFocusable(false);
        setWillNotDraw(false);
    }

    public void setLabel(String label) {
        mLabel = label == null ? "" : label;
        float textWidth = mTextPaint.measureText(mLabel);
        Paint.FontMetrics fm = mTextPaint.getFontMetrics();
        mWidth = (int) Math.ceil(textWidth + mPaddingH * 2f);
        mHeight = (int) Math.ceil(fm.descent - fm.ascent + mPaddingV * 2f);
        invalidate();
    }

    public int bubbleWidth() {
        return mWidth;
    }

    public int bubbleHeight() {
        return mHeight;
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        setMeasuredDimension(mWidth, mHeight);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        mRect.set(0f, 0f, getWidth(), getHeight());
        canvas.drawRoundRect(mRect, mRadius, mRadius, mBgPaint);
        Paint.FontMetrics fm = mTextPaint.getFontMetrics();
        float baseline = getHeight() / 2f - (fm.ascent + fm.descent) / 2f;
        canvas.drawText(mLabel, getWidth() / 2f, baseline, mTextPaint);
    }
}
