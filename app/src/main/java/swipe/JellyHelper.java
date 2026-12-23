package swipe;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.view.View;
import com.bytedance.android.input.keyboard.KeyboardView;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Iterator;

/* Decompiled from the original swipe.dex. */
public class JellyHelper implements ValueAnimator.AnimatorUpdateListener, Animator.AnimatorListener {
    private static float sBgFactor;
    private static Canvas sCanvas;
    private static boolean sContentMode;
    private static boolean sFullRedraw;
    private static KeyboardView sKbdView;
    public JellySlot slot;
    private static final ArrayList<JellySlot> sSlots = new ArrayList<>();
    private static Rect sDirty = new Rect();

    JellyHelper(JellySlot jellySlot) {
        this.slot = jellySlot;
    }

    public static void clearSlots() {
        while (true) {
            ArrayList<JellySlot> arrayList = sSlots;
            if (arrayList == null || arrayList.isEmpty()) {
                return;
            }
            JellySlot jellySlot = arrayList.get(0);
            ValueAnimator valueAnimator = jellySlot.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            } else {
                arrayList.remove(jellySlot);
            }
        }
    }

    public static void onDrawEnd(boolean z) {
        Canvas canvas;
        if (z && (canvas = sCanvas) != null) {
            canvas.restore();
        }
    }

    public static boolean onDrawStart(int i, int i2, int i3, int i4) {
        int size;
        boolean z = sContentMode;
        sContentMode = false;
        ArrayList<JellySlot> arrayList = sSlots;
        if (arrayList == null || (size = arrayList.size()) <= 0) {
            return false;
        }
        for (int i5 = 0; i5 < size; i5++) {
            JellySlot jellySlot = arrayList.get(i5);
            Rect rect = jellySlot.rect;
            if (i3 - i <= (rect.width() * 3) + 16 && i4 - i2 <= (rect.height() * 3) + 16 && rect.contains((i + i3) >> 1, (i2 + i4) >> 1)) {
                Canvas canvas = sCanvas;
                if (canvas == null) {
                    return false;
                }
                float f = jellySlot.w;
                if (Math.abs(f) < 0.001f) {
                    canvas.save();
                    return true;
                }
                float f2 = !z ? sBgFactor : 1.0f;
                float f3 = f * f2;
                float fMax = Math.max(1.0f - f3, 0.5f);
                float f4 = (f3 * 0.5f) + 1.0f;
                float fExactCenterX = rect.exactCenterX();
                float fExactCenterY = rect.exactCenterY();
                float f5 = jellySlot.tilt * f2;
                canvas.save();
                if (!sFullRedraw && sDirty != null) {
                    sDirty.set(rect);
                    sDirty.inset(-4, -4, -4, -4);
                    canvas.clipRect(sDirty);
                }
                canvas.translate(fExactCenterX, fExactCenterY);
                canvas.rotate(f5);
                canvas.scale(f4, fMax);
                canvas.rotate(-f5);
                canvas.translate(-fExactCenterX, -fExactCenterY);
                return true;
            }
        }
        return false;
    }

    public static boolean onDrawStartRect(Rect rect) {
        sContentMode = true;
        return onDrawStart(rect.left, rect.top, rect.right, rect.bottom);
    }

    public static void onKeyDown(View view, int i, int i2) {
        long j;
        float f;
        float f2;
        if (SwipeManager.getConfigValue("key_jelly_enabled").equals("true") && (view instanceof KeyboardView)) {
            KeyboardView keyboardView = (KeyboardView) view;
            Rect rectFindKeyRect = ThemeManager.findKeyRect(i, i2);
            if (rectFindKeyRect == null || ThemeManager.isContainerRect(rectFindKeyRect)) {
                return;
            }
            sKbdView = keyboardView;
            try {
                Field declaredField = keyboardView.getClass().getDeclaredField("mCurrentCanvas");
                declaredField.setAccessible(true);
                Canvas canvas = (Canvas) declaredField.get(keyboardView);
                sCanvas = canvas;
                if (canvas == null) {
                    return;
                }
                Iterator<JellySlot> it = sSlots.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    JellySlot next = it.next();
                    if (next.rect == rectFindKeyRect) {
                        ValueAnimator valueAnimator = next.anim;
                        if (valueAnimator != null) {
                            valueAnimator.cancel();
                        }
                    }
                }
                if (sSlots.size() >= 10) {
                    JellySlot jellySlot = sSlots.get(0);
                    ValueAnimator valueAnimator2 = jellySlot.anim;
                    if (valueAnimator2 != null) {
                        valueAnimator2.cancel();
                    } else {
                        sSlots.remove(jellySlot);
                    }
                }
                try {
                    j = Long.parseLong(SwipeManager.getConfigValue("key_jelly_duration"));
                } catch (Exception e) {
                    j = 500;
                }
                if (j < 100) {
                    j = 100;
                }
                if (j > 10000) {
                    j = 10000;
                }
                JellySlot jellySlot2 = new JellySlot(rectFindKeyRect);
                jellySlot2.touchX = i;
                jellySlot2.touchY = i2;
                jellySlot2.w = 0.0f;
                try {
                    f = Float.parseFloat(SwipeManager.getConfigValue("key_jelly_tilt"));
                } catch (Exception e2) {
                    f = 0.0f;
                }
                if (f > 90.0f) {
                    f = 90.0f;
                }
                if (f < 0.0f) {
                    f = 0.0f;
                }
                float degrees = (float) Math.toDegrees(Math.atan2(i - ((rectFindKeyRect.right + rectFindKeyRect.left) >> 1), i2 - ((rectFindKeyRect.bottom + rectFindKeyRect.top) >> 1)));
                if (degrees > 90.0f) {
                    degrees -= 180.0f;
                } else if (degrees < -90.0f) {
                    degrees += 180.0f;
                }
                if (degrees <= f) {
                    f = -f;
                    if (degrees >= f) {
                        f = degrees;
                    }
                }
                jellySlot2.tilt = f;
                try {
                    f2 = Float.parseFloat(SwipeManager.getConfigValue("key_jelly_bgsquash"));
                } catch (Exception e3) {
                    f2 = 0.75f;
                }
                if (f2 > 1.0f) {
                    f2 = 1.0f;
                }
                sBgFactor = f2 >= 0.0f ? f2 : 0.0f;
                sFullRedraw = true;
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
                valueAnimatorOfFloat.setDuration(j);
                valueAnimatorOfFloat.setInterpolator(new JellyCurve());
                JellyHelper jellyHelper = new JellyHelper(jellySlot2);
                valueAnimatorOfFloat.addUpdateListener(jellyHelper);
                valueAnimatorOfFloat.addListener(jellyHelper);
                jellySlot2.anim = valueAnimatorOfFloat;
                sSlots.add(jellySlot2);
                valueAnimatorOfFloat.start();
            } catch (Throwable th) {
            }
        }
    }

    public static boolean shouldSkipClip(int i, int i2, int i3, int i4) {
        int size;
        ArrayList<JellySlot> arrayList = sSlots;
        if (!sFullRedraw || arrayList == null || (size = arrayList.size()) <= 0) {
            return false;
        }
        for (int i5 = 0; i5 < size; i5++) {
            JellySlot jellySlot = arrayList.get(i5);
            int i6 = jellySlot.touchX;
            int i7 = jellySlot.touchY;
            if (i6 >= i && i6 < i3 && i7 >= i2 && i7 < i4) {
                return true;
            }
        }
        return false;
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        JellySlot jellySlot = this.slot;
        if (jellySlot == null) {
            return;
        }
        jellySlot.w = 0.0f;
        if (sSlots != null) {
            sSlots.remove(jellySlot);
        }
        KeyboardView keyboardView = sKbdView;
        if (keyboardView == null) {
            return;
        }
        if (!sFullRedraw) {
            if (sDirty == null) {
                sDirty = new Rect();
            }
            sDirty.set(jellySlot.rect);
            sDirty.inset(-4, -4, -4, -4);
            keyboardView.invalidateRect(sDirty);
            return;
        }
        int width = keyboardView.getWidth();
        int height = keyboardView.getHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        sDirty.set(0, 0, width, height);
        keyboardView.invalidateRect(sDirty);
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        JellySlot jellySlot = this.slot;
        if (jellySlot == null) {
            return;
        }
        try {
            jellySlot.w = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        } catch (Exception e) {
            jellySlot.w = 0.0f;
        }
        KeyboardView keyboardView = sKbdView;
        if (keyboardView == null) {
            return;
        }
        if (!sFullRedraw) {
            if (sDirty == null) {
                sDirty = new Rect();
            }
            sDirty.set(jellySlot.rect);
            sDirty.inset(-4, -4, -4, -4);
            keyboardView.invalidateRect(sDirty);
            return;
        }
        ArrayList<JellySlot> arrayList = sSlots;
        if (arrayList.size() <= 0 || arrayList.get(0) != jellySlot) {
            return;
        }
        int width = keyboardView.getWidth();
        int height = keyboardView.getHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        sDirty.set(0, 0, width, height);
        keyboardView.invalidateRect(sDirty);
    }
}
