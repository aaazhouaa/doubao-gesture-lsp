package swipe;

import android.view.View;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;

/* Decompiled from the original swipe.dex. */
public final class ClipboardSearchClose implements View.OnClickListener {
    public final InputViewRoot a;

    public ClipboardSearchClose(InputViewRoot inputViewRoot) {
        this.a = inputViewRoot;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        ClipboardSearch.close();
    }
}
