package swipe;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Toast;
import java.io.IOException;
import swipe.SwipeSettingsUI;

/* Decompiled from the original swipe.dex. */
public class SwipeSettingsActivity extends Activity {
    public static void start(Context context) {
        context.startActivity(new Intent(context, (Class<?>) SwipeSettingsActivity.class));
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 5001 && i2 == -1) {
            if (intent == null) {
                Toast.makeText(this, "未选择文件或操作已取消", 1).show();
            } else {
                SwipeSettingsUI.SafHelper.pendingActivity = this;
                SwipeSettingsUI.SafHelper.handleResult(intent);
            }
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        SwipeSettingsUI.createSettingsUI(this);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        SwipeSettingsUI.clearStaticRefs();
        super.onDestroy();
    }
}
