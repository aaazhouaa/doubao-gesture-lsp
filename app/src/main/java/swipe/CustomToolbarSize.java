package swipe;

import android.view.View;
import android.view.ViewParent;
import android.widget.LinearLayout;

/* Decompiled from the original swipe.dex. */
public class CustomToolbarSize implements Runnable {
    @Override // java.lang.Runnable
    public void run() {
        int height;
        LinearLayout linearLayout = CustomToolbar.bar;
        if (linearLayout == null) {
            return;
        }
        ViewParent parent = linearLayout.getParent();
        if (parent instanceof LinearLayout) {
            LinearLayout linearLayout2 = (LinearLayout) parent;
            int childCount = linearLayout2.getChildCount();
            for (int i = 0; i < childCount; i++) {
                View childAt = linearLayout2.getChildAt(i);
                if (childAt != linearLayout && (height = childAt.getHeight()) > 0) {
                    CustomToolbar.bar.getLayoutParams().height = height;
                    CustomToolbar.bar.requestLayout();
                    return;
                }
            }
        }
    }
}
