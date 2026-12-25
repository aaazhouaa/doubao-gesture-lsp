package work.doubao.gesture.runtime;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import android.graphics.Rect;

import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import swipe.NativeManager;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 35)
public class KeyMapTest {
    @Before
    public void clear() {
        KeyMap.clear();
    }

    @Test
    public void twentySixKeyCapturesLargestCaptionRectAndMapsAscii() {
        KeyMap.record(0, "A", new Rect(5, 5, 35, 35), 1000, 800); // secondary caption
        KeyMap.record(0, "A", new Rect(0, 300, 100, 420), 1000, 800);
        KeyMap.record(0, "B", new Rect(100, 300, 200, 420), 1000, 800);

        assertEquals('A', KeyMap.lookup(0, 45, 360));
        assertEquals('B', KeyMap.lookup(0, 150, 360));
        assertEquals(0, KeyMap.lookup(0, 450, 360));
        assertEquals('A', KeyMap.ownerAt(0, 50, 315));
        assertEquals('B', KeyMap.ownerAt(0, 150, 315));
    }

    @Test
    public void newestRectangleReplacesOldGeometryAfterKeyboardRebuild() {
        KeyMap.record(0, "C", new Rect(0, 0, 100, 100), 1000, 800);
        KeyMap.record(0, "C", new Rect(0, 40, 80, 110), 800, 640);
        assertEquals('C', KeyMap.lookup(0, 40, 75));
        assertEquals(0, KeyMap.lookup(0, 95, 95));
        assertEquals(0, KeyMap.lookup(0, 90, 90));
    }

    @Test
    public void keyPreviewBubbleRectDoesNotReplaceKeyRect() {
        KeyMap.record(0, "s", new Rect(400, 500, 500, 620), 1000, 800);
        // Touch-tip bubble drawn above the pressed key with the same caption.
        KeyMap.record(0, "s", new Rect(390, 360, 510, 510), 1000, 800);

        assertEquals('S', KeyMap.lookup(0, 450, 560));
        assertEquals(0, KeyMap.lookup(0, 450, 380));
        assertEquals('S', KeyMap.ownerAt(0, 450, 560));
    }

    @Test
    public void nineKeyGroupCaptionsMapToDigitKeycodes() {
        KeyMap.record(1, "ABC", new Rect(0, 0, 120, 120), 1000, 800);
        KeyMap.record(1, "@#", new Rect(120, 0, 240, 120), 1000, 800);
        KeyMap.record(1, "WXYZ", new Rect(240, 0, 360, 120), 1000, 800);

        assertEquals(50, KeyMap.lookup(1, 60, 60));
        assertEquals(49, KeyMap.lookup(1, 180, 60));
        assertEquals(57, KeyMap.lookup(1, 300, 60));
    }

    @Test
    public void nineKeyDigitBadgeIsSecondaryWhileLetterGroupIsPrimary() {
        // The 9-key upper badge ("2") shares the group keycode (50), but it is
        // not the primary caption and must stay eligible for up-swipe symbol
        // rewriting.  The primary caption is the letter group itself.
        assertTrue(KeyMap.isMainCaption(1, "ABC"));
        assertTrue(KeyMap.isMainCaption(1, "@#"));
        assertFalse(KeyMap.isMainCaption(1, "2"));
        assertFalse(KeyMap.isMainCaption(1, "1"));
        // 26-key rules are unchanged.
        assertTrue(KeyMap.isMainCaption(0, "A"));
        assertTrue(KeyMap.isMainCaption(0, "c"));
        assertFalse(KeyMap.isMainCaption(0, "1"));
    }

    @Test
    public void nineKeyBadgeAboveGroupResolvesToThatGroupOwner() {
        KeyMap.record(1, "ABC", new Rect(100, 100, 220, 180), 1000, 800);
        KeyMap.record(1, "DEF", new Rect(240, 100, 360, 180), 1000, 800);
        assertEquals(50, KeyMap.ownerAt(1, 110, 80));
        assertEquals(50, KeyMap.lookup(1, 160, 140));
    }

    @Test
    public void keyboardTypesAreIsolatedAndNumbersUnsupported() {
        KeyMap.record(0, "Q", new Rect(0, 0, 100, 100), 1000, 800);
        assertEquals('Q', KeyMap.lookup(0, 50, 50));
        assertEquals(0, KeyMap.lookup(2, 50, 50));
        assertTrue(KeyMap.isNumberBoard(8));
        assertFalse(KeyMap.isSupportedBoard(8));
    }

    @Test
    public void nativeManagerCompatibilityDelegatesToBridgeState() {
        NativeManager.setConfigCache("swipe_down_threshold", "44");
        assertEquals("44", Bridge.getConfig("swipe_down_threshold"));
        NativeManager.setConfigCache("swipe_down_threshold", "none");
        assertEquals("none", Bridge.getConfig("swipe_down_threshold"));
    }

    @Test
    public void englishCaptionCaseTracksShiftCapsState() {
        assertFalse(KeyMap.isUpperCase(2));
        KeyMap.record(2, "A", new Rect(0, 0, 100, 100), 1000, 800);
        assertTrue(KeyMap.isUpperCase(2));
        KeyMap.record(2, "a", new Rect(0, 0, 100, 100), 1000, 800);
        assertFalse(KeyMap.isUpperCase(2));
    }

}
