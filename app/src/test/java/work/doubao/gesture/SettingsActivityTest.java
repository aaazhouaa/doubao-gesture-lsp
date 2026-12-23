package work.doubao.gesture;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.assertEquals;

import android.content.Intent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.Shadows;

import work.doubao.gesture.runtime.RuntimeBootstrap;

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

    @Test
    public void openButtonStartsTargetSettingsTrampoline() {
        SettingsActivity activity = Robolectric.buildActivity(SettingsActivity.class).setup().get();
        Button open = findButton(activity.findViewById(android.R.id.content), "打开下滑手势设置");
        assertNotNull(open);
        open.performClick();

        Intent intent = Shadows.shadowOf(activity).getNextStartedActivity();
        assertNotNull(intent);
        assertNotNull(intent.getComponent());
        assertEquals(RuntimeBootstrap.TARGET_PACKAGE, intent.getComponent().getPackageName());
        assertEquals(RuntimeBootstrap.SETTINGS_ACTIVITY, intent.getComponent().getClassName());
        assertTrue(intent.getBooleanExtra(RuntimeBootstrap.EXTRA_OPEN, false));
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

    private static Button findButton(View view, String text) {
        if (view instanceof Button && text.contentEquals(((Button) view).getText())) return (Button) view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                Button found = findButton(group.getChildAt(i), text);
                if (found != null) return found;
            }
        }
        return null;
    }
}
