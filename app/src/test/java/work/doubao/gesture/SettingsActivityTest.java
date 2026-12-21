package work.doubao.gesture;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 35)
public class SettingsActivityTest {
    @Test
    public void launcherRendersTitleAndOpenButton() {
        SettingsActivity activity = Robolectric.buildActivity(SettingsActivity.class).setup().get();
        View root = activity.findViewById(android.R.id.content);
        assertNotNull(root);
        assertTrue(containsText(root, "豆包下滑手势"));
        assertTrue(containsText(root, "打开下滑手势设置"));
    }

    private static boolean containsText(View view, String expected) {
        if (view instanceof TextView && expected.contentEquals(((TextView) view).getText())) return true;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                if (containsText(group.getChildAt(i), expected)) return true;
            }
        }
        return false;
    }
}
