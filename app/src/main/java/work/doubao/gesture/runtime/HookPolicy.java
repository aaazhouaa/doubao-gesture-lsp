package work.doubao.gesture.runtime;

/**
 * Performance-first policy for the typing hot path.
 *
 * The donor registers ~100 hooks.  Installing that graph into the official
 * host on every key frame made ordinary typing visibly laggy.  The module now
 * registers only the original after-draw callback that paints swipe labels;
 * symbol replacement, key rectangles, touch, sidebar, sound and settings are
 * implemented directly by RuntimeBootstrap with cached reflection.
 */
final class HookPolicy {
    private HookPolicy() {
    }

    static boolean allow(String tag) {
        return "KV.drawText".equals(tag);
    }
}
