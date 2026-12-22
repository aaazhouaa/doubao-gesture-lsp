package work.doubao.gesture.runtime;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import work.doubao.gesture.SettingsActivity;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 35)
public class SettingsAugmentTest {
    @Test
    public void backupFilterIncludesGestureAndAppearanceButNotUnrelatedSettings() {
        assertTrue(SettingsAugment.isSwipeKey("67"));
        assertTrue(SettingsAugment.isSwipeKey("52"));
        assertTrue(SettingsAugment.isSwipeKey("label_67"));
        assertTrue(SettingsAugment.isSwipeKey("swipe_symbol_67"));
        assertTrue(SettingsAugment.isSwipeKey("swipe_symbol_display_67"));
        assertTrue(SettingsAugment.isSwipeKey("swipe_custom_command_67"));
        assertTrue(SettingsAugment.isSwipeKey("swipe_label_color_light_67"));
        assertTrue(SettingsAugment.isSwipeKey("show_swipe_label"));
        assertTrue(SettingsAugment.isSwipeKey("swipe_down_threshold"));
        assertFalse(SettingsAugment.isSwipeKey("ai_api_key"));
        assertFalse(SettingsAugment.isSwipeKey("toolbar_enabled"));
        assertFalse(SettingsAugment.isSwipeKey("blur_enabled"));
        assertFalse(SettingsAugment.isSwipeKey("100"));
    }

    @Test
    public void backupSectionRendersTwoButtons() {
        SettingsActivity activity = Robolectric.buildActivity(SettingsActivity.class).setup().get();
        LinearLayout parent = new LinearLayout(activity);
        SettingsAugment.addBackupSection(parent, activity);
        assertTrue("content must be moved below the status-bar inset", parent.getPaddingTop() > 0);
        ViewGroup card = null;
        for (int i = 0; i < parent.getChildCount(); i++) {
            View child = parent.getChildAt(i);
            if (child instanceof ViewGroup && containsButton((ViewGroup) child, "备份配置")) {
                card = (ViewGroup) child;
                break;
            }
        }
        assertNotNull("backup card must still be present below the spacer", card);
        assertTrue(containsButton(card, "恢复配置"));
    }

    private static boolean containsButton(ViewGroup group, String label) {
        for (int i = 0; i < group.getChildCount(); i++) {
            View child = group.getChildAt(i);
            if (child instanceof Button && label.contentEquals(((Button) child).getText())) return true;
            if (child instanceof ViewGroup && containsButton((ViewGroup) child, label)) return true;
        }
        return false;
    }
}
