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

    public MoveSelectOverlay(Context context) {
        super(context);
    }

    public void MoveSelectStep(int i) {
        InputConnection currentInputConnection;
        ImeService service = KeyboardJni.getService();
        if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
            return;
        }
        int i2 = i == 0 ? 19 : i == 1 ? 20 : i == 2 ? 21 : 22;
        long jUptimeMillis = SystemClock.uptimeMillis();
        if (this.selectMode) {
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, 59, 0, 0, -1, 59, 6));
            int i3 = i2;
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, i2, 0, 65, -1, i3, 6));
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, i2, 0, 65, -1, i3, 6));
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, 59, 0, 0, -1, 59, 6));
            return;
        }
        if (i == 1 || i == 3) {
            int i4 = i2;
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, i2, 0, 0, -1, i4, 6));
            currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, i2, 0, 0, -1, i4, 6));
            return;
        }
        ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
        if (extractedText == null || extractedText.selectionStart <= 0) {
            return;
        }
        int i5 = i2;
        currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, i2, 0, 0, -1, i5, 6));
        currentInputConnection.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, i2, 0, 0, -1, i5, 6));
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        ViewParent parent;
        int actionMasked = motionEvent.getActionMasked();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (actionMasked == 0) {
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
            if (actionMasked == 1 && (parent = getParent()) != null) {
                ((ViewGroup) parent).removeView(this);
            }
            return true;
        }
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
