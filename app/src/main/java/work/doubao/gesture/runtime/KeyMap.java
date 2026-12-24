package work.doubao.gesture.runtime;

import android.graphics.Rect;

import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Pure-Java replacement for the donor's native ButtonBase::PaintText capture.
 * KeyboardView.drawText() exposes the actual key captions and rectangles; we
 * retain the largest rectangle for each caption per keyboard type.
 */
public final class KeyMap {
    private static final ConcurrentHashMap<Integer, ConcurrentHashMap<String, Rect>> KEYS =
            new ConcurrentHashMap<>();

    private KeyMap() {
    }

    public static boolean isNumberBoard(int kbdType) {
        return kbdType == 5 || kbdType == 8 || kbdType == 9 || kbdType == 10;
    }

    public static boolean isSupportedBoard(int kbdType) {
        return kbdType == 0 || kbdType == 1 || kbdType == 2 || kbdType == 7 || kbdType == 11;
    }

    public static void record(int kbdType, String text, Rect rect, int viewWidth, int viewHeight) {
        if (!isSupportedBoard(kbdType) || text == null || rect == null) return;
        String trimmed = text.trim();
        if (kbdType == 0 || kbdType == 2 || kbdType == 7) {
            if (trimmed.length() == 1 && trimmed.charAt(0) >= 'A' && trimmed.charAt(0) <= 'Z') {
                UPPER_CASE.put(kbdType, Boolean.TRUE);
            } else if (trimmed.length() == 1 && trimmed.charAt(0) >= 'a' && trimmed.charAt(0) <= 'z') {
                UPPER_CASE.put(kbdType, Boolean.FALSE);
            }
        }
        String normalized = normalizeCaption(text);
        if (!isMainCaption(kbdType, normalized)) return;
        int code = keycodeForText(normalized);
        if (code == 0 || rect.width() < 12 || rect.height() < 12) return;
        if (viewWidth > 0 && viewHeight > 0) {
            // Small secondary captions drawn inside a key are not key rectangles.
            if (rect.width() < viewWidth * 0.035f || rect.height() < viewHeight * 0.07f) {
                return;
            }
        }
        ConcurrentHashMap<String, Rect> map = KEYS.computeIfAbsent(kbdType,
                ignored -> new ConcurrentHashMap<>());
        Rect old = map.get(normalized);
        if (old != null && old.equals(rect)) return;
        Rect copy = new Rect(rect);
        // Always keep the newest rectangle.  Keyboard views can be recreated
        // or resized after a commit; retaining an older, larger rectangle made
        // gestures and labels vanish after the first successful swipe.
        map.put(normalized, copy);
        RuntimeBootstrap.publishThemeKey(kbdType, normalized, copy);
    }

    public static int lookup(int kbdType, int x, int y) {
        ConcurrentHashMap<String, Rect> map = KEYS.get(kbdType);
        if (map == null) return 0;
        for (Map.Entry<String, Rect> entry : map.entrySet()) {
            if (entry.getValue().contains(x, y)) {
                return keycodeForText(entry.getKey());
            }
        }
        return 0;
    }

    public static void clear() {
        KEYS.clear();
        UPPER_CASE.clear();
    }

    private static final Map<Integer, Boolean> UPPER_CASE = new ConcurrentHashMap<>();

    public static boolean isUpperCase(int kbdType) {
        return Boolean.TRUE.equals(UPPER_CASE.get(kbdType));
    }

    /** Returns the key whose main-caption rectangle owns the supplied point. */
    public static int ownerAt(int kbdType, int x, int y) {
        Entry owner = nearestEntry(kbdType, x, y);
        return owner == null ? 0 : keycodeForText(owner.getKey());
    }

    /** Returns a copy of the owning main-caption rectangle, or null. */
    public static Rect ownerRectAt(int kbdType, int x, int y) {
        Entry owner = nearestEntry(kbdType, x, y);
        return owner == null ? null : new Rect(owner.rect);
    }

    private static Entry nearestEntry(int kbdType, int x, int y) {
        ConcurrentHashMap<String, Rect> map = KEYS.get(kbdType);
        if (map == null || map.isEmpty()) return null;
        Rect best = null;
        String bestKey = null;
        long bestDistance = Long.MAX_VALUE;
        for (Map.Entry<String, Rect> entry : map.entrySet()) {
            Rect rect = entry.getValue();
            if (rect.contains(x, y)) {
                return new Entry(entry.getKey(), rect);
            }
            long dx = (long) rect.centerX() - x;
            long dy = (long) rect.centerY() - y;
            long distance = dx * dx + dy * dy;
            if (distance < bestDistance) {
                bestDistance = distance;
                best = rect;
                bestKey = entry.getKey();
            }
        }
        if (best != null) {
            long reach = Math.max(best.width(), best.height());
            if (bestDistance <= reach * reach) return new Entry(bestKey, best);
        }
        return null;
    }

    private static final class Entry {
        final String key;
        final Rect rect;

        Entry(String key, Rect rect) {
            this.key = key;
            this.rect = rect;
        }

        String getKey() {
            return key;
        }
    }

    public static boolean isMainCaption(int kbdType, String text) {
        String normalized = normalizeCaption(text);
        if (normalized == null || normalized.isEmpty()) return false;
        if (kbdType == 0 || kbdType == 2 || kbdType == 7) {
            if (normalized.length() != 1) return false;
            char c = normalized.charAt(0);
            return c >= 'a' && c <= 'z';
        }
        if (kbdType == 11) {
            if (normalized.length() != 1) return false;
            char c = normalized.charAt(0);
            return c >= '0' && c <= '9';
        }
        // T9 pinyin board (type 1): @# and the eight letter groups.
        return normalized.length() > 1 && keycodeForText(normalized) != 0;
    }

    public static String normalizeCaption(String raw) {
        if (raw == null) return "";
        String text = raw.trim();
        if (text.length() == 1) {
            char c = text.charAt(0);
            if (c >= 'A' && c <= 'Z') return String.valueOf((char) (c - 'A' + 'a'));
            return text;
        }
        String upper = text.toUpperCase(Locale.ROOT);
        switch (upper) {
            case "@#":
            case "ABC":
            case "DEF":
            case "GHI":
            case "JKL":
            case "MNO":
            case "PQRS":
            case "TUV":
            case "WXYZ":
                return upper;
            default:
                return text;
        }
    }

    public static int keycodeForText(String raw) {
        if (raw == null) return 0;
        String text = raw.trim();
        if (text.length() == 1) {
            char c = text.charAt(0);
            if (c >= '0' && c <= '9') return c;
            if (c >= 'A' && c <= 'Z') return c;
            if (c >= 'a' && c <= 'z') return c - 'a' + 'A';
            return 0;
        }
        switch (text.toUpperCase(Locale.ROOT)) {
            case "@#": return 49;
            case "ABC": return 50;
            case "DEF": return 51;
            case "GHI": return 52;
            case "JKL": return 53;
            case "MNO": return 54;
            case "PQRS": return 55;
            case "TUV": return 56;
            case "WXYZ": return 57;
            default: return 0;
        }
    }

    private static long area(Rect rect) {
        return (long) rect.width() * (long) rect.height();
    }
}
