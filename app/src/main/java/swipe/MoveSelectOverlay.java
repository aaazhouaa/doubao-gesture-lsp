package swipe;

import android.content.Context;
import android.os.SystemClock;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.view.inputmethod.InputConnection;
import com.bytedance.android.doubaoime.ImeService;
import com.bytedance.android.doubaoime.KeyboardJni;

/* Decompiled from the original swipe.dex. */
public class MoveSelectOverlay extends View {
    private float lastX;
    private float lastY;
    public boolean selectMode;
    private float thresholdLR;
    private float thresholdUD;
    private boolean multiTouchCancelled;
    private static final int MOVE_STEP_INTERVAL_MS = 60;
    private long lastStepUptime;

    public MoveSelectOverlay(Context context) {
        super(context);
    }

    public void MoveSelectStep(int i) {
        long now = SystemClock.uptimeMillis();
        if (now - lastStepUptime < MOVE_STEP_INTERVAL_MS) {
            return;
        }
        lastStepUptime = now;
        applyStep(i, 1);
    }

    public void MoveSelectStep(int i, int count) {
        applyStep(i, count);
    }

    private void applyStep(int i, int count) {
        InputConnection currentInputConnection;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        int i2 = i == 0 ? 19 : i == 1 ? 20 : i == 2 ? 21 : 22;
        int steps = Math.max(1, Math.min(count, 16));
        for (int s = 0; s < steps; s++) {
            long now = SystemClock.uptimeMillis();
            if (this.selectMode) {
                // Hold SHIFT down across the gesture so consecutive steps extend
                // the same selection instead of collapsing it each step.
                currentInputConnection.sendKeyEvent(new KeyEvent(now, now, 0, 59, 0, 0, -1, 59, 6));
                sendDirectionalKey(currentInputConnection, i2, true);
            } else {
                sendDirectionalKey(currentInputConnection, i2, false);
            }
        }
    }

    public void endSelectMode() {
        if (!this.selectMode) {
            return;
        }
        try {
            ImeService service = KeyboardJni.getService();
            InputConnection ic = service == null ? null : service.getCurrentInputConnection();
            if (ic != null) {
                long now = SystemClock.uptimeMillis();
                ic.sendKeyEvent(new KeyEvent(now, now, 1, 59, 0, 0, -1, 59, 6));
            }
        } catch (Throwable ignored) {
        }
    }

    private static void sendDirectionalKey(InputConnection ic, int keyCode, boolean metaShift) {
        int meta = metaShift ? 1 : 0; // META_SHIFT_ON
        long now = SystemClock.uptimeMillis();
        ic.sendKeyEvent(new KeyEvent(now, now, 0, keyCode, 0, meta, -1, keyCode, 6));
        ic.sendKeyEvent(new KeyEvent(now, now, 1, keyCode, 0, meta, -1, keyCode, 6));
    }

    public void LastMoveReset(float x, float y) {
        this.lastX = x;
        this.lastY = y;
    }

    public void stepByDelta(float dx, float dy, float thresholdUdPx, float thresholdLrPx) {
        if (Math.abs(dx) >= Math.abs(dy)) {
            if (Math.abs(dx) < thresholdLrPx) return;
            MoveSelectStep(dx > 0 ? 3 : 2);
        } else {
            if (Math.abs(dy) < thresholdUdPx) return;
            MoveSelectStep(dy > 0 ? 1 : 0);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        ViewParent parent;
        int actionMasked = motionEvent.getActionMasked();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (actionMasked == 5) {
            this.multiTouchCancelled = true;
        }
        if (actionMasked == 0) {
            this.multiTouchCancelled = false;
            if (SwipeManager.getConfigValue("move_threshold_ud").equals("none")) {
                this.thresholdUD = 25.0f;
            } else {
                try {
                    this.thresholdUD = Integer.parseInt(SwipeManager.getConfigValue("move_threshold_ud"));
                } catch (NumberFormatException e) {
                    this.thresholdUD = 25.0f;
                }
            }
            if (SwipeManager.getConfigValue("move_threshold_lr").equals("none")) {
                this.thresholdLR = 15.0f;
            } else {
                try {
                    this.thresholdLR = Integer.parseInt(SwipeManager.getConfigValue("move_threshold_lr"));
                } catch (NumberFormatException e2) {
                    this.thresholdLR = 15.0f;
                }
            }
            this.lastX = x;
            this.lastY = y;
            return true;
        }
        int i = 2;
        if (actionMasked != 2) {
            if (actionMasked == 1 || actionMasked == 3) {
                endSelectMode();
                if ((parent = getParent()) != null) {
                    ((ViewGroup) parent).removeView(this);
                }
            }
            return true;
        }
        if (this.multiTouchCancelled) return true;
        float f = x - this.lastX;
        float f2 = y - this.lastY;
        float fAbs = Math.abs(f);
        float fAbs2 = Math.abs(f2);
        if (fAbs >= fAbs2) {
            if (fAbs <= this.thresholdLR) {
                return true;
            }
            if (f > 0.0f) {
                i = 3;
            }
        } else {
            if (fAbs2 <= this.thresholdUD) {
                return true;
            }
            i = f2 <= 0.0f ? 0 : 1;
        }
        MoveSelectStep(i);
        this.lastX = x;
        this.lastY = y;
        return true;
    }
}
