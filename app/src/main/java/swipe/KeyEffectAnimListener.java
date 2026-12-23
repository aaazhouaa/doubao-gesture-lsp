package swipe;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;

/* Decompiled from the original swipe.dex. */
public class KeyEffectAnimListener implements ValueAnimator.AnimatorUpdateListener, Animator.AnimatorListener {
    private final KeyEffectDrawable drawable;
    private Rect glowRect;
    private final boolean underlayer;
    private final View view;

    public KeyEffectAnimListener(KeyEffectDrawable keyEffectDrawable, View view, boolean z) {
        this.drawable = keyEffectDrawable;
        this.view = view;
        this.underlayer = z;
    }

    public KeyEffectAnimListener(KeyEffectDrawable keyEffectDrawable, View view, boolean z, Rect rect) {
        this(keyEffectDrawable, view, z);
        this.glowRect = rect;
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        this.view.getOverlay().remove(this.drawable);
        Drawable background = this.view.getBackground();
        if (background instanceof KeyEffectContainerDrawable) {
            ((KeyEffectContainerDrawable) background).removeEffect(this.drawable);
        }
        this.drawable.recycle();
        if (this.glowRect != null) {
            ThemeManager.sActiveGlowRects.remove(this.glowRect);
            int i = ThemeManager.sActiveGlowCount - 1;
            if (i >= 0) {
                ThemeManager.sActiveGlowCount = i;
            }
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        this.drawable.setProgress(((Float) valueAnimator.getAnimatedValue()).floatValue());
        this.view.invalidate();
    }
}
