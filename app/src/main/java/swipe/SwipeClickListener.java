package swipe;

import android.content.Context;
import android.view.View;
import com.bytedance.android.input.fragment.settings.AboutFragment;

/* Decompiled from the original swipe.dex. */
public class SwipeClickListener implements View.OnClickListener {
    private final AboutFragment aboutFragment;

    public SwipeClickListener(AboutFragment aboutFragment) {
        this.aboutFragment = aboutFragment;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Context context = this.aboutFragment.getContext();
        if (context != null) {
            SwipeSettingsActivity.start(context);
        }
    }
}
