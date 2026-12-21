package swipe;

import android.content.Context;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.List;

import work.doubao.gesture.runtime.Bridge;

/**
 * Pure-Java replacement for the donor package's native bridge.  The original
 * NativeManager loaded donor libdbi.so and called 19 custom JNI functions.
 * Official 1.5.10 has no such library, so this class preserves the ABI used by
 * the recovered Java runtime and keeps the small amount of state it needs.
 */
@SuppressWarnings({"unchecked", "rawtypes"})
public final class NativeManager {
    private NativeManager() {
    }

    public static int getCurrentKeycode() {
        return Bridge.getCurrentKeycode();
    }

    public static void resetCurrentKeycode() {
        Bridge.resetCurrentKeycode();
    }

    public static void setSwipeInProgress(boolean inProgress) {
        Bridge.setSwipeInProgress(inProgress);
    }

    public static void setEnglishSingleCharMode(boolean enabled) {
        Bridge.setEnglishSingleCharMode(enabled);
    }

    public static void setClipboardCountLimit(int limit) {
        Bridge.setClipboardCountLimit(limit);
    }

    public static void setConfigCache(String key, String value) {
        Bridge.putConfig(key, value);
    }

    public static void setColorOverride(String name, int light, int dark) {
        Bridge.setColorOverride(name, light, dark);
    }

    public static void setTranslateBoxCursorSurroundText(String before, String after) {
        Bridge.setTranslateCursorText(before, after);
    }

    public static void appendLog(String text) {
        Bridge.log("[donor] " + text);
    }

    public static String getLogPath() {
        Context context = Bridge.context();
        if (context == null) return "";
        return new File(context.getFilesDir(), "doubao_gesture.log").getAbsolutePath();
    }

    public static void notifyKeyboardRebuilt() {
        Bridge.resetCurrentKeycode();
    }

    // ---------------------------------------------------------------------
    // Clipboard compatibility. Official 1.5.10 owns the real clipboard engine;
    // the donor's private native extensions are intentionally not fabricated.
    // ---------------------------------------------------------------------
    public static void beginClipImport() {
    }

    public static void endClipImport() {
    }

    public static int clipEngineLimit() {
        try {
            int limit = Integer.parseInt(Bridge.getConfig("clipboard_count_limit").trim());
            return limit > 0 ? Math.min(limit, 4_000_000) : 2000;
        } catch (Throwable ignored) {
            return 2000;
        }
    }

    public static int clipEngineCount() {
        Object jni = Bridge.keyboardJni();
        if (jni == null) return -1;
        try {
            Object value = jni.getClass().getMethod("getClipboardHistoryCount").invoke(jni);
            return value instanceof Integer ? (Integer) value : -1;
        } catch (Throwable ignored) {
            return -1;
        }
    }

    public static int clipEngineClear() {
        Object jni = Bridge.keyboardJni();
        if (jni == null) return -1;
        try {
            Object value = jni.getClass().getMethod("clearClipboardHistory").invoke(jni);
            return value instanceof Integer ? (Integer) value : -1;
        } catch (Throwable ignored) {
            return -1;
        }
    }

    public static int clipEngineEnforceLimit() {
        return 0;
    }

    public static String clipEngineInsert(String text) {
        Object jni = Bridge.keyboardJni();
        if (jni == null || text == null) return null;
        try {
            Object value = jni.getClass().getMethod("insertClipboardHistory", String.class).invoke(jni, text);
            return value instanceof String ? (String) value : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static boolean clipEngineDelete(String id) {
        Object jni = Bridge.keyboardJni();
        if (jni == null || id == null) return false;
        try {
            Object value = jni.getClass().getMethod("deleteClipboardHistory", String.class).invoke(jni, id);
            return Boolean.TRUE.equals(value);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static String clipEnginePage(int offset, int limit) {
        Object jni = Bridge.keyboardJni();
        if (jni == null) return null;
        try {
            Object value = jni.getClass().getMethod("getClipboardHistoryPage", int.class, int.class)
                    .invoke(jni, offset, limit);
            return value instanceof String ? (String) value : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static long[] clipEngineTimestamps(int offset, int limit) {
        String page = clipEnginePage(offset, limit);
        if (page == null) return new long[0];
        try {
            JSONArray items = new JSONObject(page).optJSONArray("items");
            if (items == null) return new long[0];
            long[] out = new long[items.length()];
            for (int i = 0; i < items.length(); i++) {
                JSONObject item = items.optJSONObject(i);
                out[i] = item == null ? 0L : item.optLong("timestamp", 0L) / 1000L;
            }
            return out;
        } catch (Throwable ignored) {
            return new long[0];
        }
    }

    public static void onNativeClipAdded() {
    }

    public static void invalidateClipSearchSnapshot() {
    }

    public static int addClipboardText(String text) {
        return clipEngineInsert(text) != null ? 0 : -1;
    }

    public static int addClipboardTextAt(String text, long timestamp) {
        return addClipboardText(text);
    }

    public static int getClipboardCount() {
        int count = clipEngineCount();
        return Math.max(count, 0);
    }

    public static String getClipboardEntryAt(int index, int preview) {
        String page = clipEnginePage(index, 1);
        if (page == null) return "";
        try {
            JSONArray items = new JSONObject(page).optJSONArray("items");
            if (items == null || items.length() == 0) return "";
            JSONObject item = items.optJSONObject(0);
            if (item == null) return "";
            String phrase = item.optString("phrase", "");
            long time = item.optLong("timestamp", 0L) / 1000L;
            long length = item.optLong("content_length", phrase.length());
            if (preview > 0 && phrase.length() > preview) {
                phrase = phrase.substring(0, preview);
            }
            return time + "\u0002" + length + "\u0002" + phrase;
        } catch (Throwable ignored) {
            return "";
        }
    }

    public static int moveClipboardEntry(int from, int to) {
        return -1;
    }

    public static int removeClipboardText(String text) {
        if (text == null) return -1;
        int count = clipEngineCount();
        if (count <= 0) return -1;
        for (int offset = 0; offset < count; offset += 50) {
            String page = clipEnginePage(offset, 50);
            if (page == null) break;
            try {
                JSONArray items = new JSONObject(page).optJSONArray("items");
                if (items == null) break;
                for (int i = 0; i < items.length(); i++) {
                    JSONObject item = items.optJSONObject(i);
                    if (item != null && text.equals(item.optString("phrase", ""))) {
                        return clipEngineDelete(item.optString("id", "")) ? 0 : -1;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        return -1;
    }

    public static int removeClipboardEntriesById(List ids) {
        if (ids == null || ids.isEmpty()) return 0;
        int removed = 0;
        for (Object id : ids) {
            if (id != null && !String.valueOf(id).isEmpty() && clipEngineDelete(String.valueOf(id))) {
                removed++;
            }
        }
        return removed;
    }

    public static String searchClipboardHistory(String keyword, int limit) {
        return "[]";
    }

    public static String searchClipboardHistoryEx(String keyword, int limit, int preview) {
        return "{\"items\":[]}";
    }

    // ---------------------------------------------------------------------
    // User dictionary bridge: official app's own dictionary is left untouched.
    // ---------------------------------------------------------------------
    public static int getUserDictCount() {
        return 0;
    }

    public static String getUserDictInfo() {
        return "{}";
    }

    public static String getUserDictStats(int days, int all) {
        return "{}";
    }

    public static String getUserDictEntryAt(int index, int unused) {
        return "";
    }

    public static String getUserDictPage(int offset, int limit, int sort, int order,
                                         String filter, int minLen, long since) {
        return "{\"items\":[],\"total\":0}";
    }

    public static int deleteUserDictEntry(String word) {
        return -1;
    }

    public static int exportUserDictToFd(int fd, int mode) {
        return -1;
    }

    public static int importUserDictFromFd(int fd, boolean merge, int mode) {
        return -1;
    }
}
