package swipe;

import android.R;
import android.content.ClipData;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ImageDecoder;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.AnimatedImageDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Bundle;
import android.util.AttributeSet;
import android.util.Size;
import android.util.SparseArray;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.google.android.material.tabs.TabLayout;
import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;
import work.doubao.gesture.runtime.Bridge;

/* Decompiled from the original swipe.dex. */
public final class LSHook {
    private static final String CFG_CUSTOM_KEYBOARD_BG = "custom_keyboard_bg";
    private static final String CFG_HANDWRITE_HEIGHT_EQUAL = "handwrite_height_equal";
    private static final String IME_SERVICE = "com.bytedance.android.doubaoime.ImeService";
    private static final String INPUT_VIEW_ROOT = "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot";
    private static final int IVRBG_CLEAR = 1;
    private static final int JELLY_MAX_DEPTH = 32;
    private static final String KEYBOARD_JNI = "com.bytedance.android.doubaoime.KeyboardJni";
    private static final String KV = "com.bytedance.android.input.keyboard.KeyboardView";
    private static final long MAX_WALLPAPER_PX = 4000000;
    private static Method M_DRAW_SWIPE_LABEL = null;
    private static Method M_GET_CONFIG_VALUE = null;
    private static Method M_JELLY_ON_DRAW_END = null;
    private static Method M_JELLY_ON_DRAW_START = null;
    private static Method M_JELLY_ON_DRAW_START_RECT = null;
    private static Method M_JELLY_SHOULD_SKIP_CLIP = null;
    private static Method M_PREPARE_SWIPE_SYMBOL = null;
    private static final String SEGMENTED_BAR = "com.bytedance.android.input.keyboard.component.SegmentedBar";
    private static final String SWIPE_MANAGER = "swipe.SwipeManager";
    private static final String SYLLABLE_HOLDER = "com.bytedance.common_biz.more_candidate.MoreCandidateSyllableAdapter$SyllableHolder";
    private static final String TAG = "LSHook";
    private static final String THEME = "swipe.ThemeManager";
    private static final String TOOLBAR_CLIPBOARD = "com.bytedance.android.input.keyboard.toolbar.clipboard.ToolbarClipboardLayoutImpl";
    private static final String TOOLBAR_TYPE = "com.bytedance.android.input.keyboard.toolbar.entity.ToolbarType";
    private static final String TOOLBOX_BINDING = "com.bytedance.android.input.common_biz.tool_box.databinding.LayoutToolboxKeyboardBinding";
    private static Drawable WALLPAPER_CACHE = null;
    private static String WALLPAPER_CACHE_KEY = null;
    private static final String WALLPAPER_VIDEO_TAG = "swipe_wallpaper_video";
    public Action after;
    public Method backup;
    public Before before;
    public Class<?> declaringClass;
    public int expectedArity;
    public Class<?> returnType;
    public String tag;
    public boolean targetStatic;
    private static final int IVRBG_ORIGINAL = 0;
    public static int callCount = IVRBG_ORIGINAL;
    private static final HashMap<String, Method> METHOD_CACHE = new HashMap<>();
    private static final HashMap<String, Field> FIELD_CACHE = new HashMap<>();
    private static Set<String> SKIP = null;
    private static List<String> SKIP_PREFIX = null;
    private static boolean SKIP_ALL = false;
    private static String skipFromProp = "";
    private static final HashMap<String, String> TARGET_OVERRIDES = new HashMap<>();
    private static int installedCount = IVRBG_ORIGINAL;
    private static int skippedCount = IVRBG_ORIGINAL;
    private static int failedCount = IVRBG_ORIGINAL;
    private static boolean VERBOSE = false;
    private static final ArrayDeque<Boolean> JELLY_SAVES = new ArrayDeque<>();
    private static int jellyPushCount = IVRBG_ORIGINAL;
    private static int jellyPopCount = IVRBG_ORIGINAL;
    private static final int IVRBG_VIDEO = 3;
    private static int jellyLogQuota = IVRBG_VIDEO;
    private static int sLastViewX = Integer.MIN_VALUE;
    private static int sLastViewY = Integer.MIN_VALUE;
    private static final ThreadLocal<Object> ENDING_CLICK_VIEW = new ThreadLocal<>();
    private static final Set<String> CONFIG_LOGGED = Collections.synchronizedSet(new HashSet());
    private static final WeakHashMap<View, Boolean> CAND_BAR_PREDRAW = new WeakHashMap<>();
    private static final WeakHashMap<View, Boolean> SELECT_HIDE_WATCH = new WeakHashMap<>();
    private static final WeakHashMap<View, Boolean> SEARCH_HIDE_WATCH = new WeakHashMap<>();
    private static final Set<String> TB_KEEP_MENU_FLAG = new HashSet(Arrays.asList("EMOJI", "KEYBOARD_SELECT", "KEYBOARD_TYPE_PY9", "KEYBOARD_TYPE_PY26", "KEYBOARD_TYPE_HANDWRITING", "KEYBOARD_TYPE_STROKE", "KEYBOARD_TYPE_DOUBLE_SPELL", "KEYBOARD_TYPE_WUBI", "COMMON_PHRASE", "CLIPBOARD", "KEYBOARD_ADJUST", "VOICE_INPUT", "TEXT_ORGANIZE", "TRANSLATE", "HANT", "ONE_HAND", "MORE_SETTINGS", "FEEDBACK"));
    private static final Set<String> TB_HIDE_HW_ONLY = new HashSet(Arrays.asList("EMOJI", "KEYBOARD_TYPE_DOUBLE_SPELL", "COMMON_PHRASE", "CLIPBOARD"));
    private static boolean KEY_BG_ACTIVE = false;
    private static int KEY_BG_CALLS = IVRBG_ORIGINAL;
    private static final int IVRBG_WALLPAPER = 2;
    private static final int[] KEY_BG_IDS = new int[IVRBG_WALLPAPER];
    private static final WeakHashMap<View, Boolean> BASEKEY_3D_APPLIED = new WeakHashMap<>();
    private static final HashMap<View, View.OnLayoutChangeListener> WALLPAPER_VIDEO_LISTENERS = new HashMap<>();
    private static final ArrayDeque<IvrBgState> IVRBG_STATES = new ArrayDeque<>();
    private static final ArrayDeque<Boolean> W_HEIGHT_EQUAL = new ArrayDeque<>();
    private static final ArrayDeque<Boolean> IN_SO_VOICE_ENTRY = new ArrayDeque<>();

    public interface Action {
        void after(Object[] objArr) throws Throwable;
    }

    public interface Before {
        void before(Object[] objArr, Decision decision) throws Throwable;
    }

    public static final class Decision {
        public boolean handled;
        public Object value;

        public void set(Object obj) {
            this.handled = true;
            this.value = obj;
        }
    }

    private static final class IvrBgState {
        boolean fieldNulled;
        int mode;
        String videoPath;
        ImageView view;
        Drawable wallpaper;

        private IvrBgState() {
            this.mode = LSHook.IVRBG_ORIGINAL;
        }
    }

    private static final class PanelManager {
        static View CUSTOM_TOOLBAR_CONTENT = null;
        private static final int PANEL = 70;
        private static final Slot CUSTOM_TOOLBAR = new Slot() { // from class: swipe.LSHook.PanelManager.1
            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                Log.i(LSHook.TAG, "[panel] CUSTOM_TOOLBAR 被要求关闭（不处理，交给 app）");
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "CUSTOM_TOOLBAR";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return 110;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                View view = PanelManager.CUSTOM_TOOLBAR_CONTENT;
                return view != null && view.isShown();
            }
        };
        private static final Slot TOOLBOX = new Slot() { // from class: swipe.LSHook.PanelManager.2
            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                Object objRoot = PanelManager.root();
                if (objRoot != null) {
                    LSHook.callAppInstanceResolved(Resolved.IVR_TOOLBOX_SHOW, objRoot, Boolean.FALSE, null);
                }
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "TOOLBOX";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return 100;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                return PanelManager.isShown(LSHook.getAppFieldResolved(Resolved.IVR_TOOLBOX_VIEW_FIELD, PanelManager.root()));
            }
        };
        private static final Slot WORD_SEG = new Slot() { // from class: swipe.LSHook.PanelManager.3
            @Override // swipe.LSHook.PanelManager.Slot
            Slot childOf() {
                Object appStaticFieldResolved = LSHook.getAppStaticFieldResolved("w8.l#b");
                if (!(appStaticFieldResolved instanceof View)) {
                    return null;
                }
                Object appFieldResolved = LSHook.getAppFieldResolved(Resolved.IVR_CLIPBOARD_PHRASE_FIELD, PanelManager.root());
                if (!(appFieldResolved instanceof View)) {
                    return null;
                }
                Object parent = ((View) appStaticFieldResolved).getParent();
                int i = LSHook.IVRBG_ORIGINAL;
                while (parent instanceof View) {
                    int i2 = i + LSHook.IVRBG_CLEAR;
                    if (i >= 16) {
                        break;
                    }
                    if (parent == appFieldResolved) {
                        return PanelManager.CLIP;
                    }
                    parent = ((View) parent).getParent();
                    i = i2;
                }
                return null;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                LSHook.callAppStaticResolved(Resolved.WS_CLOSE, new Object[LSHook.IVRBG_ORIGINAL]);
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "WORD_SEG";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean occupiesBar() {
                return true;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return 90;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                Object appStaticFieldResolved = LSHook.getAppStaticFieldResolved("w8.l#b");
                if (!(appStaticFieldResolved instanceof View)) {
                    return false;
                }
                View view = (View) appStaticFieldResolved;
                return view.getVisibility() == 0 && view.isShown();
            }
        };
        private static final Slot LOOKUP = new Slot() { // from class: swipe.LSHook.PanelManager.4
            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                Object objRoot = PanelManager.root();
                if (objRoot != null) {
                    LSHook.callAppInstanceResolved("com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K", objRoot, Boolean.FALSE);
                }
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "LOOKUP";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return 85;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                return PanelManager.isShown(LSHook.getAppFieldResolved(Resolved.IVR_LOOKUP_BOARD_FIELD, PanelManager.root()));
            }
        };
        private static final Slot ASR = new Slot() { // from class: swipe.LSHook.PanelManager.5
            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                Object objRoot = PanelManager.root();
                if (objRoot != null) {
                    LSHook.callAppInstanceResolved(Resolved.IVR_ASR_LONG_PRESS, objRoot, Boolean.FALSE);
                }
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "ASR";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return 80;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                return PanelManager.isShown(LSHook.getAppFieldResolved(Resolved.IVR_ASR_LONG_PRESS_VIEW_FIELD, PanelManager.root()));
            }
        };
        private static final Slot EMOJI = new Slot() { // from class: swipe.LSHook.PanelManager.6
            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                Object objRoot = PanelManager.root();
                if (objRoot != null) {
                    LSHook.callAppInstanceResolved(Resolved.IVR_EMOJI_SHOW, objRoot, Boolean.FALSE, "", "");
                }
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "EMOJI";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return PanelManager.PANEL;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                return PanelManager.isShown(LSHook.getAppFieldResolved(Resolved.IVR_EMOJI_LAYOUT_FIELD, PanelManager.root()));
            }
        };
        private static final Slot CLIP = new Slot() { // from class: swipe.LSHook.PanelManager.7
            @Override // swipe.LSHook.PanelManager.Slot
            void blank() {
                Object objClipContainer = PanelManager.clipContainer();
                if (objClipContainer != null) {
                    LSHook.callAppInstanceR(objClipContainer, "h", Boolean.TRUE);
                    Log.i(LSHook.TAG, "[panel] 剪贴板容器保留可见、内容已清空（让位给拆词面板）");
                }
            }

            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                Object objRoot = PanelManager.root();
                if (objRoot != null) {
                    LSHook.ivrShowClipboardHistory(objRoot, false);
                    LSHook.ivrShowClipboardPhrase(objRoot, false, LSHook.IVRBG_ORIGINAL, false);
                }
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "CLIP";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean occupiesBar() {
                return !PanelManager.candidateBarNeeded();
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return PanelManager.PANEL;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                return PanelManager.isShown(LSHook.getAppFieldResolved(Resolved.IVR_CLIPBOARD_PHRASE_FIELD, PanelManager.root()));
            }

            @Override // swipe.LSHook.PanelManager.Slot
            void unblank() {
                Object objClipContainer = PanelManager.clipContainer();
                if (objClipContainer != null) {
                    LSHook.callAppInstanceR(objClipContainer, "h", Boolean.FALSE);
                    Log.i(LSHook.TAG, "[panel] 剪贴板容器内容已还原");
                }
            }
        };
        private static final Slot HANDWRITE = new Slot() { // from class: swipe.LSHook.PanelManager.8
            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                Object appFieldResolved = LSHook.getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, PanelManager.root());
                if (appFieldResolved instanceof View) {
                    ((View) appFieldResolved).setVisibility(8);
                }
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "HANDWRITE";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return 10;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                return PanelManager.isShown(LSHook.getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, PanelManager.root()));
            }
        };
        private static final Slot KEYBOARD = new Slot() { // from class: swipe.LSHook.PanelManager.9
            @Override // swipe.LSHook.PanelManager.Slot
            void close() {
                LSHook.callAppStaticR(LSHook.THEME, "setKeyboardVisible", Boolean.FALSE);
            }

            @Override // swipe.LSHook.PanelManager.Slot
            String name() {
                return "KEYBOARD";
            }

            @Override // swipe.LSHook.PanelManager.Slot
            int prio() {
                return 10;
            }

            @Override // swipe.LSHook.PanelManager.Slot
            boolean shown() {
                return PanelManager.isShown(LSHook.getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, PanelManager.root()));
            }
        };
        private static final Slot[] SLOTS = {CUSTOM_TOOLBAR, TOOLBOX, WORD_SEG, LOOKUP, ASR, EMOJI, CLIP, HANDWRITE, KEYBOARD};
        private static boolean reconciling = false;
        private static boolean barEnforced = false;
        private static boolean clipBlanked = false;
        private static boolean assocDisabled = false;
        static boolean searchMode = false;
        static boolean phraseEditMode = false;

        private static abstract class Slot {
            private Slot() {
            }

            void blank() {
            }

            Slot childOf() {
                return null;
            }

            abstract void close();

            abstract String name();

            boolean occupiesBar() {
                return false;
            }

            abstract int prio();

            abstract boolean shown();

            void unblank() {
            }
        }

        private PanelManager() {
        }

        static boolean anyBarOccupyingVisible() {
            Slot[] slotArr = SLOTS;
            int length = slotArr.length;
            for (int i = LSHook.IVRBG_ORIGINAL; i < length; i += LSHook.IVRBG_CLEAR) {
                Slot slot = slotArr[i];
                if (slot.shown() && slot.occupiesBar()) {
                    return true;
                }
            }
            return false;
        }

        static boolean candidateBarNeeded() {
            return searchMode || phraseEditMode || clipSearchOpen();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static Object clipContainer() {
            return LSHook.getAppFieldResolved(Resolved.IVR_CLIPBOARD_PHRASE_FIELD, root());
        }

        private static boolean clipSearchOpen() {
            try {
                Field declaredField = Class.forName("swipe.ClipboardSearch").getDeclaredField("a1");
                declaredField.setAccessible(true);
                return isShown(declaredField.get(null));
            } catch (Throwable th) {
                return false;
            }
        }

        static boolean interesting() {
            return CLIP.shown() || WORD_SEG.shown() || CUSTOM_TOOLBAR.shown();
        }

        private static boolean isAncestorOf(Slot slot, Slot slot2) {
            Slot slotChildOf = slot2.childOf();
            int i = LSHook.IVRBG_ORIGINAL;
            while (slotChildOf != null) {
                int i2 = i + LSHook.IVRBG_CLEAR;
                if (i >= 8) {
                    break;
                }
                if (slotChildOf == slot) {
                    return true;
                }
                slotChildOf = slotChildOf.childOf();
                i = i2;
            }
            return false;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static boolean isShown(Object obj) {
            return (obj instanceof View) && ((View) obj).getVisibility() == 0;
        }

        private static String names(List<Slot> list) {
            StringBuilder sb = new StringBuilder();
            Iterator<Slot> it = list.iterator();
            while (it.hasNext()) {
                sb.append(it.next().name()).append(' ');
            }
            return sb.toString().trim();
        }

        static void onCustomToolbarExited() {
            Object objCallAppStaticR;
            if (assocDisabled) {
                if (!Boolean.TRUE.equals(LSHook.callAppStaticR(LSHook.THEME, "hasClipboardCandidate")) && (objCallAppStaticR = LSHook.callAppStaticR(LSHook.KEYBOARD_JNI, "getKeyboardJni")) != null) {
                    LSHook.callAppInstanceR(objCallAppStaticR, "setAssociationEnabled", Boolean.TRUE);
                }
                assocDisabled = false;
            }
        }

        static void only(Slot slot, String str) {
            StringBuilder sb = new StringBuilder();
            Slot[] slotArr = SLOTS;
            int length = slotArr.length;
            for (int i = LSHook.IVRBG_ORIGINAL; i < length; i += LSHook.IVRBG_CLEAR) {
                Slot slot2 = slotArr[i];
                if (slot2 != slot && slot2.shown() && !isAncestorOf(slot2, slot)) {
                    try {
                        slot2.close();
                        sb.append(slot2.name()).append(' ');
                    } catch (Throwable th) {
                        Log.e(LSHook.TAG, "[panel] only 关 " + slot2.name() + " 失败", th);
                    }
                }
            }
            if (sb.length() > 0) {
                Log.i(LSHook.TAG, "[panel] only(" + slot.name() + ", " + str + ") 关掉 " + sb.toString().trim());
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r6v1, types: [int] */
        /* JADX WARN: Type inference failed for: r6v22 */
        /* JADX WARN: Type inference failed for: r6v23 */
        public static void reconcile(String str) {
            ArrayList<Slot> arrayList;
            boolean z;
            if (reconciling) {
                return;
            }
            reconciling = true;
            try {
                arrayList = new ArrayList();
                Slot[] slotArr = SLOTS;
                int length = slotArr.length;
                boolean z2 = false;
                z = z2;
                boolean zOccupiesBar = z;
                for (int r6 = 0; r6 < length; r6 += LSHook.IVRBG_CLEAR) {
                    Slot slot = slotArr[r6];
                    if (slot.shown()) {
                        arrayList.add(slot);
                        if (slot.prio() >= PANEL) {
                            z = true;
                        }
                        zOccupiesBar |= slot.occupiesBar();
                    }
                }
                if (clipBlanked && !WORD_SEG.shown()) {
                    CLIP.unblank();
                    clipBlanked = false;
                }
                if (zOccupiesBar) {
                    LSHook.callAppStaticR(LSHook.KEYBOARD_JNI, "showToolbar", Boolean.FALSE);
                    if (!barEnforced) {
                        barEnforced = true;
                        Log.i(LSHook.TAG, "[panel] 面板在显示 → 收起候选栏（" + str + " 可见 " + names(arrayList) + "）");
                    }
                } else {
                    barEnforced = false;
                }
                boolean zContains = arrayList.contains(CUSTOM_TOOLBAR);
                if (zContains && !assocDisabled) {
                    Object objCallAppStaticR = LSHook.callAppStaticR(LSHook.KEYBOARD_JNI, "getKeyboardJni");
                    if (objCallAppStaticR != null) {
                        LSHook.callAppInstanceR(objCallAppStaticR, "setAssociationEnabled", Boolean.FALSE);
                        assocDisabled = true;
                        Log.i(LSHook.TAG, "[panel] 定制工具栏在显示 → 关联想（" + str + "）");
                    }
                } else if (!zContains && assocDisabled) {
                    LSHook.restoreUiState("customtb_exit/" + str);
                }
            } finally {
                try {
                } finally {
                }
            }
            if (arrayList.size() <= LSHook.IVRBG_CLEAR) {
                return;
            }
            if (!z) {
                Log.i(LSHook.TAG, "[panel] reconcile(" + str + ") 可见 " + names(arrayList) + "：只有基底重叠，不插手");
                return;
            }
            Slot slot2 = (Slot) arrayList.get(LSHook.IVRBG_ORIGINAL);
            for (Slot slot3 : arrayList) {
                if (slot3.prio() > slot2.prio()) {
                    slot2 = slot3;
                }
            }
            StringBuilder sb = new StringBuilder();
            for (Slot slot4 : arrayList) {
                if (slot4 != slot2 && !isAncestorOf(slot4, slot2)) {
                    try {
                        slot4.close();
                        sb.append(slot4.name()).append(' ');
                    } catch (Throwable th) {
                        Log.e(LSHook.TAG, "[panel] 关 " + slot4.name() + " 失败", th);
                    }
                } else if (slot4 != slot2) {
                    slot4.blank();
                    if (slot4 == CLIP) {
                        clipBlanked = true;
                    }
                    Log.i(LSHook.TAG, "[panel] reconcile(" + str + ") 保留 " + slot2.name() + " 的祖先 " + slot4.name() + "（清空内容让位）");
                }
            }
            Log.i(LSHook.TAG, "[panel] reconcile(" + str + ") 可见 " + names(arrayList) + " → 保留 " + slot2.name() + "，关掉 " + sb.toString().trim());
        }

        static void reconcilePosted(final String str) {
            Object objRoot = root();
            if (objRoot instanceof View) {
                ((View) objRoot).post(new Runnable() { // from class: swipe.LSHook.PanelManager.0
                    @Override // java.lang.Runnable
                    public final void run() {
                        PanelManager.reconcile(str);
                    }
                });
            } else {
                reconcile(str);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static Object root() {
            return LSHook.getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, LSHook.getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD));
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public static void unblankClipIfStale(String str) {
            if (clipBlanked) {
                CLIP.unblank();
                clipBlanked = false;
                Log.i(LSHook.TAG, "[panel] 剪贴板容器内容还原（" + str + "）");
            }
        }
    }

    private static final class PreDrawAttachment implements View.OnAttachStateChangeListener {
        private ViewTreeObserver.OnPreDrawListener mListener;
        private final PreDrawTick mTick;
        private final View mView;

        PreDrawAttachment(View view, PreDrawTick preDrawTick) {
            this.mView = view;
            this.mTick = preDrawTick;
        }

        void attach() {
            detach();
            ViewTreeObserver viewTreeObserver = this.mView.getViewTreeObserver();
            if (viewTreeObserver.isAlive()) {
                this.mListener = new ViewTreeObserver.OnPreDrawListener() { // from class: swipe.LSHook.PreDrawAttachment.1
                    @Override // android.view.ViewTreeObserver.OnPreDrawListener
                    public boolean onPreDraw() {
                        try {
                            PreDrawAttachment.this.mTick.onTick(PreDrawAttachment.this.mView);
                            return true;
                        } catch (Throwable th) {
                            return true;
                        }
                    }
                };
                viewTreeObserver.addOnPreDrawListener(this.mListener);
            }
        }

        void detach() {
            if (this.mListener == null) {
                return;
            }
            ViewTreeObserver viewTreeObserver = this.mView.getViewTreeObserver();
            if (viewTreeObserver.isAlive()) {
                viewTreeObserver.removeOnPreDrawListener(this.mListener);
            }
            this.mListener = null;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(View view) {
            attach();
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(View view) {
            detach();
        }
    }

    private interface PreDrawTick {
        void onTick(View view);
    }

    public LSHook(String str) {
        this.tag = str;
    }

    private static void applyCcpcButtonTint(View view) {
        Object objCallAppStaticR = callAppStaticR(THEME, "getToolbarIconBgColor");
        if (objCallAppStaticR instanceof Number) {
            ColorStateList colorStateListValueOf = ColorStateList.valueOf(((Number) objCallAppStaticR).intValue());
            int[] iArr = {Resolved.RES_CCPC_DEL, Resolved.RES_CCPC_ADD, Resolved.RES_CCPC_SELECT, Resolved.RES_CCPC_SELECT_PHRASE, Resolved.RES_CCPC_SEL_ALL, Resolved.RES_CCPC_SEL_DONE, Resolved.RES_CCPC_SEL_ALL_PHRASE, Resolved.RES_CCPC_SEL_DONE_PHRASE};
            for (int i = IVRBG_ORIGINAL; i < 8; i += IVRBG_CLEAR) {
                Object objCallAppInstanceR = callAppInstanceR(view, "findViewById", Integer.valueOf(iArr[i]));
                if (objCallAppInstanceR instanceof View) {
                    View view2 = (View) objCallAppInstanceR;
                    view2.setBackgroundResource(Resolved.RES_BG_TOOLBAR_BTN);
                    view2.setBackgroundTintList(colorStateListValueOf);
                }
            }
        }
    }

    private static void applyKey3DCircle(Object obj, int i) {
        if (obj instanceof View) {
            View view = (View) obj;
            Drawable background = view.getBackground();
            if ((background instanceof GradientDrawable) || (background instanceof Key3DCircleDrawable)) {
                if ((background instanceof Key3DCircleDrawable) && ((Key3DCircleDrawable) background).getBaseColor() == i) {
                    return;
                }
                view.setBackground(new Key3DCircleDrawable(view, i));
            }
        }
    }

    private static void applyKey3DToBaseKey(View view) throws NumberFormatException {
        LayerDrawable layerDrawable;
        int iGradientColorOf;
        if (view != null && Key3DEffect.isEnabled()) {
            Drawable background = view.getBackground();
            if ((background instanceof LayerDrawable) && (iGradientColorOf = gradientColorOf((layerDrawable = (LayerDrawable) background), IVRBG_ORIGINAL)) != 0) {
                float f = view.getResources().getDisplayMetrics().density;
                float fCornerRadius = cornerRadius();
                float fGradientRadiusOf = (Float.isNaN(fCornerRadius) || fCornerRadius < 0.0f) ? gradientRadiusOf(layerDrawable, IVRBG_ORIGINAL) : fCornerRadius * f;
                if ((background instanceof Key3DCircleDrawable) && ((Key3DCircleDrawable) background).getBaseColor() == iGradientColorOf) {
                    return;
                }
                view.setBackground(new Key3DCircleDrawable(view, iGradientColorOf, fGradientRadiusOf, 0.0f, 1.0f));
                relaxParentClip(view);
                synchronized (BASEKEY_3D_APPLIED) {
                    if (!BASEKEY_3D_APPLIED.containsKey(view)) {
                        BASEKEY_3D_APPLIED.put(view, Boolean.TRUE);
                        Log.i(TAG, "[basekey.3d] 手写键盘按钮已贴立体 color=0x" + Integer.toHexString(iGradientColorOf) + " radiusPx=" + ((int) fGradientRadiusOf));
                    }
                }
            }
        }
    }

    private static void applyKey3DToIdleToolbar(Object obj) {
        if (obj == null) {
            return;
        }
        boolean zIsToolbarEnabled = Key3DEffect.isToolbarEnabled();
        relaxIdleToolbarClip(obj, zIsToolbarEnabled);
        if (zIsToolbarEnabled) {
            int i = toolbarIconBgColor();
            applyKey3DCircle(getAppField(obj, "b"), i);
            applyKey3DCircle(getAppField(obj, "f"), i);
            if (!hasCustomLogo()) {
                applyKey3DCircle(getAppField(obj, "d"), i);
            }
            Object appField = getAppField(obj, "i");
            if (appField instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) appField;
                for (int i2 = IVRBG_ORIGINAL; i2 < viewGroup.getChildCount(); i2 += IVRBG_CLEAR) {
                    applyKey3DCircle(viewGroup.getChildAt(i2), i);
                }
            }
        }
    }

    private static void applyWallpaperVideo(View view, String str) {
        ViewParent parent = view.getParent();
        if (!(parent instanceof ViewGroup)) {
            Log.w(TAG, "[wallpaper.video] anchor 的 parent 不是 ViewGroup: " + (parent == null ? "null" : parent.getClass().getName()));
            return;
        }
        ViewGroup viewGroup = (ViewGroup) parent;
        WallpaperVideoView wallpaperVideoView = null;
        for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = viewGroup.getChildAt(childCount);
            if (childAt instanceof WallpaperVideoView) {
                WallpaperVideoView wallpaperVideoView2 = (WallpaperVideoView) childAt;
                if (wallpaperVideoView == null && wallpaperVideoView2.sameSource(str)) {
                    wallpaperVideoView = wallpaperVideoView2;
                } else {
                    wallpaperVideoView2.release();
                    viewGroup.removeViewAt(childCount);
                }
            }
        }
        if (str == null) {
            detachVideoSync(view);
            return;
        }
        boolean zIsConstrainedOverlay = isConstrainedOverlay(viewGroup, view);
        if (wallpaperVideoView == null) {
            wallpaperVideoView = new WallpaperVideoView(view.getContext());
            wallpaperVideoView.setTag(WALLPAPER_VIDEO_TAG);
            ViewGroup.LayoutParams layoutParamsBuildVideoLayoutParams = buildVideoLayoutParams(viewGroup, view);
            int iIndexOfChild = viewGroup.indexOfChild(view);
            if (iIndexOfChild >= 0) {
                viewGroup.addView(wallpaperVideoView, iIndexOfChild, layoutParamsBuildVideoLayoutParams);
            } else {
                viewGroup.addView(wallpaperVideoView, layoutParamsBuildVideoLayoutParams);
            }
        }
        wallpaperVideoView.setVideoPath(str);
        wallpaperVideoView.ensurePlaying();
        if (zIsConstrainedOverlay) {
            detachVideoSync(view);
        } else {
            syncVideoBounds(wallpaperVideoView, view);
            attachVideoSync(view, wallpaperVideoView);
        }
    }

    private static float argFloat(Object[] objArr, int i) {
        return ((Number) objArr[i]).floatValue();
    }

    private boolean argsShapeOk(Object[] objArr) {
        int length = objArr == null ? IVRBG_ORIGINAL : objArr.length;
        if (length != this.expectedArity) {
            return false;
        }
        if (this.targetStatic || length == 0) {
            return true;
        }
        return this.declaringClass != null && this.declaringClass.isInstance(objArr[IVRBG_ORIGINAL]);
    }

    private static FrameLayout asFrameLayout(Object obj, String str) {
        if (obj == null || (obj instanceof FrameLayout)) {
            return (FrameLayout) obj;
        }
        Log.e(TAG, "访问器类型不符: " + str + " 期望 FrameLayout，实际 " + obj.getClass().getName());
        return null;
    }

    private static void attachVideoSync(final View view, final View view2) {
        detachVideoSync(view);
        View.OnLayoutChangeListener onLayoutChangeListener = new View.OnLayoutChangeListener() { // from class: swipe.LSHook.3
            @Override // android.view.View.OnLayoutChangeListener
            public void onLayoutChange(View view3, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                LSHook.syncVideoBounds(view2, view);
            }
        };
        WALLPAPER_VIDEO_LISTENERS.put(view, onLayoutChangeListener);
        view.addOnLayoutChangeListener(onLayoutChangeListener);
    }

    private static void bindPreDraw(View view, PreDrawTick preDrawTick) {
        PreDrawAttachment preDrawAttachment = new PreDrawAttachment(view, preDrawTick);
        view.addOnAttachStateChangeListener(preDrawAttachment);
        if (view.isAttachedToWindow()) {
            preDrawAttachment.attach();
        }
    }

    private static Class<?> box(Class<?> cls) {
        return cls == Integer.TYPE ? Integer.class : cls == Boolean.TYPE ? Boolean.class : cls == Long.TYPE ? Long.class : cls == Float.TYPE ? Float.class : cls == Double.TYPE ? Double.class : cls == Short.TYPE ? Short.class : cls == Byte.TYPE ? Byte.class : cls == Character.TYPE ? Character.class : cls;
    }

    private static ViewGroup.LayoutParams buildVideoLayoutParams(ViewGroup viewGroup, View view) {
        if (!isConstrainedOverlay(viewGroup, view)) {
            return new ViewGroup.LayoutParams(Math.max(IVRBG_CLEAR, view.getWidth()), Math.max(IVRBG_CLEAR, view.getHeight()));
        }
        ConstraintLayout.LayoutParams layoutParams = new ConstraintLayout.LayoutParams(IVRBG_ORIGINAL, IVRBG_ORIGINAL);
        int id = view.getId();
        layoutParams.topToTop = id;
        layoutParams.bottomToBottom = id;
        layoutParams.startToStart = id;
        layoutParams.endToEnd = id;
        return layoutParams;
    }

    private static void calibrateWordSegFlags(String str) {
        if (wordSegPanelShowing()) {
            return;
        }
        boolean z = getAppStaticField(THEME, "wordSegToolbar") != null;
        boolean zEquals = Boolean.TRUE.equals(getAppStaticField(THEME, "wordSegActive"));
        if (z || zEquals) {
            setAppStaticField(THEME, "wordSegToolbar", null);
            setAppStaticField(THEME, "wordSegActive", Boolean.FALSE);
            detachWordSegPanel();
            callAppStaticR(THEME, "setKeyboardVisible", Boolean.TRUE);
            Log.i(TAG, "[wordseg.calibrate] 面板已不在 → 清残留代理 + 恢复键盘（" + str + " wsToolbar=" + z + " wsActive=" + zEquals + "）");
        }
    }

    public static Object callAppInstanceR(Object obj, String str, Object... objArr) {
        if (obj == null) {
            return null;
        }
        String str2 = obj.getClass().getName() + "." + str + "/" + (objArr == null ? IVRBG_ORIGINAL : objArr.length);
        try {
            Method methodFindInstance = METHOD_CACHE.get(str2);
            if (methodFindInstance == null) {
                methodFindInstance = findInstance(obj.getClass(), str, objArr);
                if (methodFindInstance == null) {
                    Log.e(TAG, "找不到实例方法 " + str2 + describeArgs(objArr));
                    return null;
                }
                methodFindInstance.setAccessible(true);
                METHOD_CACHE.put(str2, methodFindInstance);
            }
            return methodFindInstance.invoke(obj, objArr);
        } catch (Throwable th) {
            METHOD_CACHE.remove(str2);
            Log.e(TAG, "调用 " + str2 + " 失败", th);
            return null;
        }
    }

    public static Object callAppInstanceResolved(String str, Object obj, Object... objArr) {
        if (str != null && str.indexOf(35) > 0) {
            return callAppInstanceR(obj, str.substring(str.indexOf(35) + IVRBG_CLEAR), objArr);
        }
        Log.e(TAG, "靶点无可用解析结果: " + str);
        return null;
    }

    public static void callAppStatic(String str, String str2) {
        callAppStaticR(str, str2);
    }

    public static Object callAppStaticR(String str, String str2) {
        return callAppStaticR(str, str2, new Object[IVRBG_ORIGINAL]);
    }

    public static Object callAppStaticR(String str, String str2, Object... objArr) {
        String str3 = str + "#" + str2 + "/" + (objArr == null ? IVRBG_ORIGINAL : objArr.length);
        try {
            Method methodFindStatic = METHOD_CACHE.get(str3);
            if (methodFindStatic == null) {
                methodFindStatic = findStatic(Class.forName(str), str2, objArr);
                if (methodFindStatic == null) {
                    Log.e(TAG, "找不到方法 " + str3 + describeArgs(objArr));
                    return null;
                }
                methodFindStatic.setAccessible(true);
                METHOD_CACHE.put(str3, methodFindStatic);
            }
            return methodFindStatic.invoke(null, objArr);
        } catch (Throwable th) {
            METHOD_CACHE.remove(str3);
            Log.e(TAG, "调用 " + str3 + " 失败", th);
            return null;
        }
    }

    public static Object callAppStaticResolved(String str, Object... objArr) {
        int iIndexOf = str == null ? -1 : str.indexOf(35);
        if (iIndexOf > 0) {
            return callAppStaticR(str.substring(IVRBG_ORIGINAL, iIndexOf), str.substring(iIndexOf + IVRBG_CLEAR), objArr);
        }
        Log.e(TAG, "靶点无可用解析结果: " + str);
        return null;
    }

    public static Object callAppStaticT(String str, String str2, Class<?>[] clsArr, Object... objArr) {
        String str3 = str + "#" + str2 + "/T" + clsArr.length;
        try {
            Method declaredMethod = METHOD_CACHE.get(str3);
            if (declaredMethod == null) {
                declaredMethod = Class.forName(str).getDeclaredMethod(str2, clsArr);
                declaredMethod.setAccessible(true);
                METHOD_CACHE.put(str3, declaredMethod);
            }
            return declaredMethod.invoke(null, objArr);
        } catch (Throwable th) {
            METHOD_CACHE.remove(str3);
            Log.e(TAG, "调用 " + str3 + " 失败", th);
            return null;
        }
    }

    private static float candidateCornerRadius() {
        Object objInvokeStatic = invokeStatic(M_GET_CONFIG_VALUE, SWIPE_MANAGER, "getConfigValue", "candidate_corner_radius");
        if (!(objInvokeStatic instanceof String)) {
            return 6.0f;
        }
        try {
            return Float.parseFloat((String) objInvokeStatic);
        } catch (NumberFormatException e) {
            return 6.0f;
        }
    }

    private Object checkedReturn(Object obj) {
        Class<?> cls = this.returnType;
        if (cls == null || cls == Void.TYPE) {
            return null;
        }
        if (obj == null) {
            Log.e(TAG, "[" + this.tag + "] before 想返回 null，但目标返回类型是 " + cls.getName());
            return defaultValue();
        }
        if (cls.isPrimitive() ? unbox(obj.getClass()).equals(cls) : cls.isInstance(obj)) {
            return obj;
        }
        Log.e(TAG, "[" + this.tag + "] before 返回值类型不对：期望 " + cls.getName() + "，实际 " + obj.getClass().getName());
        return defaultValue();
    }

    private static String classNameOf(String str) {
        if (str == null || str.indexOf(35) <= 0) {
            return null;
        }
        return str.substring(IVRBG_ORIGINAL, str.indexOf(35));
    }

    private static int clearBackgroundsDeep(View view) {
        ArrayDeque arrayDeque = new ArrayDeque();
        arrayDeque.add(view);
        int i = IVRBG_ORIGINAL;
        int i2 = i;
        while (!arrayDeque.isEmpty()) {
            int i3 = i + IVRBG_CLEAR;
            if (i >= 512) {
                break;
            }
            View view2 = (View) arrayDeque.poll();
            if (view2.getBackground() != null) {
                view2.setBackgroundColor(IVRBG_ORIGINAL);
                i2 += IVRBG_CLEAR;
            }
            if (view2 instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view2;
                for (int i4 = IVRBG_ORIGINAL; i4 < viewGroup.getChildCount(); i4 += IVRBG_CLEAR) {
                    View childAt = viewGroup.getChildAt(i4);
                    if (childAt != null) {
                        arrayDeque.add(childAt);
                    }
                }
            }
            i = i3;
        }
        return i2;
    }

    private static void clearCandidateBarBg(Object obj) {
        View viewFindViewById;
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled")) && (obj instanceof View) && (viewFindViewById = ((View) obj).findViewById(Resolved.RES_NATIVE_CANDIDATE_BAR)) != null) {
            viewFindViewById.setBackgroundColor(IVRBG_ORIGINAL);
        }
    }

    private static void clearHandwritingLookupBg(Object obj) {
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled")) && (obj instanceof View)) {
            View view = (View) obj;
            int[] iArr = {Resolved.RES_LOOKUP_TOOL_BAR_PLACEHOLDER, Resolved.RES_LOOKUP_BTN_KEY_LAYOUT, Resolved.RES_LOOKUP_WRITE_FILLER};
            for (int i = IVRBG_ORIGINAL; i < IVRBG_VIDEO; i += IVRBG_CLEAR) {
                Object objCallAppInstanceR = callAppInstanceR(view, "findViewById", Integer.valueOf(iArr[i]));
                if (objCallAppInstanceR instanceof View) {
                    ((View) objCallAppInstanceR).setBackground(null);
                }
            }
            view.setBackground(null);
            Log.i(TAG, "[handwriting_lookup] blur 开：已清掉候选栏/按键栏/分割线/根背景");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void clearToolbarClipboardBg(Object[] objArr) {
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
            try {
                Object appField = getAppField(getAppField(objArr[IVRBG_ORIGINAL], "a"), "a");
                if (appField instanceof View) {
                    ((View) appField).setBackgroundColor(IVRBG_ORIGINAL);
                }
            } catch (Throwable th) {
                Log.e(TAG, "[toolbar.clipboard.blur] 清背景失败", th);
            }
        }
    }

    private static String clipDataText(Object obj) {
        CharSequence text;
        if (!(obj instanceof ClipData)) {
            return null;
        }
        ClipData clipData = (ClipData) obj;
        if (clipData.getItemCount() > 0 && (text = clipData.getItemAt(IVRBG_ORIGINAL).getText()) != null) {
            return text.toString();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void closeLookupIfOverlappingKeyboard() {
        Object appFieldResolved;
        Object appStaticFieldResolved = getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD);
        if (appStaticFieldResolved == null || (appFieldResolved = getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, appStaticFieldResolved)) == null) {
            return;
        }
        Object appFieldResolved2 = getAppFieldResolved(Resolved.IVR_LOOKUP_BOARD_FIELD, appFieldResolved);
        if ((appFieldResolved2 instanceof View) && ((View) appFieldResolved2).getVisibility() == 0) {
            Object appFieldResolved3 = getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, appFieldResolved);
            if ((appFieldResolved3 instanceof View) && ((View) appFieldResolved3).getVisibility() == 0) {
                Log.i(TAG, "[lookup_overlap_fix] 找字板还在显示但主键盘已可见 → 关找字板");
                callAppInstanceResolved("com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K", appFieldResolved, Boolean.FALSE);
            }
        }
    }

    public static Class<?> cls(String str) {
        try {
            return Class.forName(str);
        } catch (Throwable th) {
            Log.e(TAG, "cls 解析失败: " + str, th);
            return null;
        }
    }

    private static float cornerRadius() throws NumberFormatException {
        Object objInvokeStatic = invokeStatic(M_GET_CONFIG_VALUE, SWIPE_MANAGER, "getConfigValue", "key_corner_radius");
        if (!(objInvokeStatic instanceof String) || "none".equals(objInvokeStatic)) {
            return Float.NaN;
        }
        try {
            float f = Float.parseFloat((String) objInvokeStatic);
            if (f >= 0.0f) {
                return f;
            }
            return Float.NaN;
        } catch (NumberFormatException e) {
            return Float.NaN;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void cornerRadius2(Object[] objArr) throws NumberFormatException {
        float fCornerRadius = cornerRadius();
        if (Float.isNaN(fCornerRadius)) {
            return;
        }
        setFloat(objArr, IVRBG_CLEAR, fCornerRadius);
        setFloat(objArr, IVRBG_WALLPAPER, fCornerRadius);
    }

    private static void cornerRadius4(Object[] objArr, int i) throws NumberFormatException {
        float fCornerRadius = cornerRadius();
        if (Float.isNaN(fCornerRadius)) {
            return;
        }
        for (int i2 = i; i2 < i + 4; i2 += IVRBG_CLEAR) {
            setFloat(objArr, i2, fCornerRadius);
        }
    }

    private static void cornerRadiusFill1(Object[] objArr) throws NumberFormatException {
        float fCornerRadius = cornerRadius();
        if (Float.isNaN(fCornerRadius)) {
            return;
        }
        float fArgFloat = argFloat(objArr, 6);
        if (!Boolean.TRUE.equals(objArr[7])) {
            setFloat(objArr, 6, fCornerRadius);
        } else if (fArgFloat >= fCornerRadius || Float.isNaN(fArgFloat)) {
            setFloat(objArr, 6, fCornerRadius);
        }
    }

    private static void cornerRadiusFill4(Object[] objArr) throws NumberFormatException {
        float fCornerRadius = cornerRadius();
        if (Float.isNaN(fCornerRadius)) {
            return;
        }
        boolean zEquals = Boolean.TRUE.equals(objArr[10]);
        for (int i = 6; i <= 9; i += IVRBG_CLEAR) {
            if (!zEquals || argFloat(objArr, i) >= fCornerRadius) {
                setFloat(objArr, i, fCornerRadius);
            }
        }
    }

    private Object defaultValue() {
        Class<?> cls = this.returnType;
        if (cls == null || cls == Void.TYPE) {
            return null;
        }
        if (cls == Boolean.TYPE) {
            return Boolean.FALSE;
        }
        if (cls == Integer.TYPE) {
            return Integer.valueOf(IVRBG_ORIGINAL);
        }
        if (cls == Long.TYPE) {
            return 0L;
        }
        if (cls == Float.TYPE) {
            return Float.valueOf(0.0f);
        }
        if (cls == Double.TYPE) {
            return Double.valueOf(0.0d);
        }
        if (cls == Short.TYPE) {
            return (short) 0;
        }
        if (cls == Byte.TYPE) {
            return (byte) 0;
        }
        return cls == Character.TYPE ? (char) 0 : null;
    }

    private static String describeArgs(Object[] objArr) {
        if (objArr == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder(" [");
        for (int i = IVRBG_ORIGINAL; i < objArr.length; i += IVRBG_CLEAR) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(i).append('=');
            sb.append(objArr[i] == null ? "null" : objArr[i].getClass().getSimpleName());
        }
        return sb.append(']').toString();
    }

    private static void detachVideoSync(View view) {
        View.OnLayoutChangeListener onLayoutChangeListenerRemove = WALLPAPER_VIDEO_LISTENERS.remove(view);
        if (onLayoutChangeListenerRemove != null) {
            view.removeOnLayoutChangeListener(onLayoutChangeListenerRemove);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void detachWordSegPanel() {
        Object appStaticFieldResolved = getAppStaticFieldResolved("w8.l#b");
        if (appStaticFieldResolved instanceof View) {
            View view = (View) appStaticFieldResolved;
            ViewParent parent = view.getParent();
            if (parent instanceof ViewGroup) {
                try {
                    ((ViewGroup) parent).removeView(view);
                } catch (Throwable th) {
                    Log.e(TAG, "[word_seg.close] removeView 失败", th);
                }
            }
        }
    }

    private static void doCandidateEndingClose(Object obj) {
        try {
            Object objCallAppInstanceR = callAppInstanceR(getAppFieldResolved(Resolved.CAND_LIST_RECYCLER_FIELD, obj), "getAdapter", new Object[IVRBG_ORIGINAL]);
            if (objCallAppInstanceR != null) {
                callAppInstanceResolved(Resolved.CAND_LIST_ADAPTER_COMMIT, objCallAppInstanceR, new Object[IVRBG_ORIGINAL]);
            }
            setAppField(obj, "H", null);
            Object appFieldResolved = getAppFieldResolved(Resolved.CAND_LIST_DIVIDER_ARROW_FIELD, obj);
            if (appFieldResolved instanceof View) {
                ((View) appFieldResolved).setVisibility(8);
            }
            Log.i(TAG, "[ending_close] 清掉当前候选快照 + 隐藏结束箭头");
        } catch (Throwable th) {
            Log.e(TAG, "[ending_close] 失败", th);
        }
    }

    private static Object doHook(Object obj, LSHook lSHook, Method method) {
        return Bridge.install((Member) obj, lSHook);
    }

    private static boolean doIsHooked(Method method) {
        return false;
    }

    private static boolean doUnhook(Method method) {
        return true;
    }

    private static void drawSwipeLabel(Object obj, Object obj2, Object obj3) {
        if (M_DRAW_SWIPE_LABEL == null) {
            callAppStaticT(THEME, "drawSwipeLabel", new Class[]{obj.getClass(), String.class, Rect.class}, obj, obj2, obj3);
            return;
        }
        try {
            M_DRAW_SWIPE_LABEL.invoke(null, obj, obj2, obj3);
        } catch (Throwable th) {
            Log.e(TAG, "drawSwipeLabel 失败", th);
        }
    }

    private static Method findAssignable(Class<?> cls, String str, Object[] objArr, boolean z) throws SecurityException {
        int length = objArr == null ? IVRBG_ORIGINAL : objArr.length;
        Class<?> superclass = cls;
        while (superclass != null) {
            Method[] declaredMethods = superclass.getDeclaredMethods();
            int length2 = declaredMethods.length;
            Method method = null;
            for (int i = IVRBG_ORIGINAL; i < length2; i += IVRBG_CLEAR) {
                Method method2 = declaredMethods[i];
                if (method2.getName().equals(str)) {
                    Class<?>[] parameterTypes = method2.getParameterTypes();
                    if (parameterTypes.length != length) {
                        continue;
                    } else {
                        boolean zIsPrimitive = true;
                        for (int i2 = IVRBG_ORIGINAL; i2 < length && zIsPrimitive; i2 += IVRBG_CLEAR) {
                            Object obj = objArr[i2];
                            zIsPrimitive = obj == null ? !parameterTypes[i2].isPrimitive() : parameterTypes[i2].isPrimitive() ? box(parameterTypes[i2]) == obj.getClass() : parameterTypes[i2].isAssignableFrom(obj.getClass());
                        }
                        if (!zIsPrimitive) {
                            continue;
                        } else {
                            if (method != null) {
                                Log.w(TAG, "方法 " + str + " 有多个重载都能接住实参，不猜：" + describeArgs(objArr));
                                return null;
                            }
                            method = method2;
                        }
                    }
                }
            }
            if (method != null || !z) {
                return method;
            }
            superclass = z ? superclass.getSuperclass() : null;
        }
        return null;
    }

    private static Method findInstance(Class<?> cls, String str, Object[] objArr) {
        int length = objArr == null ? IVRBG_ORIGINAL : objArr.length;
        Class[] clsArr = new Class[length];
        Class[] clsArr2 = new Class[length];
        for (int i = IVRBG_ORIGINAL; i < length; i += IVRBG_CLEAR) {
            Class<?> cls2 = objArr[i] == null ? Object.class : objArr[i].getClass();
            clsArr[i] = cls2;
            clsArr2[i] = unbox(cls2);
        }
        for (Class<?> superclass = cls; superclass != null; superclass = superclass.getSuperclass()) {
            Method methodTryDeclared = tryDeclared(superclass, str, clsArr);
            if (methodTryDeclared == null) {
                methodTryDeclared = tryDeclared(superclass, str, clsArr2);
            }
            if (methodTryDeclared != null) {
                return methodTryDeclared;
            }
        }
        return findAssignable(cls, str, objArr, true);
    }

    private static Method findStatic(Class<?> cls, String str, Object[] objArr) {
        int length = objArr == null ? IVRBG_ORIGINAL : objArr.length;
        Class[] clsArr = new Class[length];
        Class[] clsArr2 = new Class[length];
        for (int i = IVRBG_ORIGINAL; i < length; i += IVRBG_CLEAR) {
            Class<?> cls2 = objArr[i] == null ? Object.class : objArr[i].getClass();
            clsArr[i] = cls2;
            clsArr2[i] = unbox(cls2);
        }
        Method methodTryDeclared = tryDeclared(cls, str, clsArr);
        if (methodTryDeclared == null) {
            methodTryDeclared = tryDeclared(cls, str, clsArr2);
        }
        return methodTryDeclared == null ? findAssignable(cls, str, objArr, false) : methodTryDeclared;
    }

    private static boolean firstTimeFor(String str) {
        return CONFIG_LOGGED.add(str);
    }

    static Object firstViewFieldOf(Object obj) {
        if (obj == null) {
            return null;
        }
        Field[] declaredFields = obj.getClass().getDeclaredFields();
        int length = declaredFields.length;
        for (int i = IVRBG_ORIGINAL; i < length; i += IVRBG_CLEAR) {
            Field field = declaredFields[i];
            if (!Modifier.isStatic(field.getModifiers())) {
                try {
                    field.setAccessible(true);
                    Object obj2 = field.get(obj);
                    if (obj2 instanceof View) {
                        return obj2;
                    }
                } catch (Throwable th) {
                }
            }
        }
        return null;
    }

    public static Object getAppField(Object obj, String str) {
        if (obj == null) {
            return null;
        }
        String str2 = obj.getClass().getName() + "@" + str;
        try {
            Field declaredField = FIELD_CACHE.get(str2);
            if (declaredField == null) {
                for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
                    try {
                        declaredField = superclass.getDeclaredField(str);
                        break;
                    } catch (NoSuchFieldException e) {
                    }
                }
                if (declaredField == null) {
                    Log.e(TAG, "找不到字段 " + str2);
                    return null;
                }
                declaredField.setAccessible(true);
                FIELD_CACHE.put(str2, declaredField);
            }
            return declaredField.get(obj);
        } catch (Throwable th) {
            FIELD_CACHE.remove(str2);
            Log.e(TAG, "读字段 " + str2 + " 失败", th);
            return null;
        }
    }

    public static Object getAppFieldResolved(String str, Object obj) {
        String strMemberName = memberName(str);
        if (strMemberName == null) {
            return null;
        }
        return getAppField(obj, strMemberName);
    }

    public static Object getAppStaticField(String str, String str2) {
        String str3 = str + "#" + str2 + "(static)";
        try {
            Field declaredField = FIELD_CACHE.get(str3);
            if (declaredField == null) {
                declaredField = Class.forName(str).getDeclaredField(str2);
                declaredField.setAccessible(true);
                FIELD_CACHE.put(str3, declaredField);
            }
            return declaredField.get(null);
        } catch (Throwable th) {
            FIELD_CACHE.remove(str3);
            Log.e(TAG, "读静态字段 " + str3 + " 失败", th);
            return null;
        }
    }

    public static Object getAppStaticFieldResolved(String str) {
        if (str == null || str.indexOf(35) <= 0) {
            Log.e(TAG, "字段靶点无可用解析结果: " + str);
            return null;
        }
        int iIndexOf = str.indexOf(35);
        return getAppStaticField(str.substring(IVRBG_ORIGINAL, iIndexOf), str.substring(iIndexOf + IVRBG_CLEAR));
    }

    private static int gradientColorOf(LayerDrawable layerDrawable, int i) {
        ColorStateList color;
        try {
            Drawable drawable = layerDrawable.getDrawable(i);
            return (!(drawable instanceof GradientDrawable) || (color = ((GradientDrawable) drawable).getColor()) == null) ? IVRBG_ORIGINAL : color.getDefaultColor();
        } catch (Throwable th) {
            return IVRBG_ORIGINAL;
        }
    }

    private static float gradientRadiusOf(LayerDrawable layerDrawable, int i) {
        try {
            Drawable drawable = layerDrawable.getDrawable(i);
            if (drawable instanceof GradientDrawable) {
                float[] cornerRadii = ((GradientDrawable) drawable).getCornerRadii();
                if (cornerRadii != null && cornerRadii.length > 0 && cornerRadii[IVRBG_ORIGINAL] > 0.0f) {
                    return cornerRadii[IVRBG_ORIGINAL];
                }
                float cornerRadius = ((GradientDrawable) drawable).getCornerRadius();
                if (cornerRadius > 0.0f) {
                    return cornerRadius;
                }
            }
        } catch (Throwable th) {
        }
        return 0.0f;
    }

    private static boolean handwriteHeightEqual() {
        return "true".equals(callAppStaticR(SWIPE_MANAGER, "getConfigValue", CFG_HANDWRITE_HEIGHT_EQUAL));
    }

    private static boolean hasCustomLogo() {
        try {
            String logoFilePath = SwipeManager.getLogoFilePath();
            if (logoFilePath == null || logoFilePath.isEmpty()) {
                return false;
            }
            return new File(logoFilePath).exists();
        } catch (Throwable th) {
            return false;
        }
    }

    private static void hideIdleViewForLookup(Object obj) {
        if (obj == null) {
            return;
        }
        Object appFieldResolved = getAppFieldResolved(Resolved.CAND_VIEW_LOOKUP_GUARD_MODE_FIELD, obj);
        if ((appFieldResolved instanceof Integer) && ((Integer) appFieldResolved).intValue() == 0) {
            Object appFieldResolved2 = getAppFieldResolved(Resolved.CAND_VIEW_LOOKUP_GUARD_VIEWS_FIELD, obj);
            if (appFieldResolved2 instanceof SparseArray) {
                Object obj2 = ((SparseArray) appFieldResolved2).get(IVRBG_ORIGINAL);
                if (obj2 instanceof View) {
                    ((View) obj2).setVisibility(4);
                }
            }
        }
    }

    private static void hideSelectButtons(View view) {
        pressSelectHidden(view, Resolved.RES_CCPC_SELECT);
    }

    private static void hideView(Object obj) {
        if (obj instanceof View) {
            ((View) obj).setVisibility(8);
        }
    }

    private static void initHotReflection() {
        M_JELLY_ON_DRAW_START = resolveStatic("swipe.JellyHelper", "onDrawStart", Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE);
        M_JELLY_ON_DRAW_START_RECT = resolveStatic("swipe.JellyHelper", "onDrawStartRect", Rect.class);
        M_JELLY_ON_DRAW_END = resolveStatic("swipe.JellyHelper", "onDrawEnd", Boolean.TYPE);
        M_JELLY_SHOULD_SKIP_CLIP = resolveStatic("swipe.JellyHelper", "shouldSkipClip", Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE);
        M_GET_CONFIG_VALUE = resolveStatic(SWIPE_MANAGER, "getConfigValue", String.class);
        try {
            Class<?> cls = Class.forName(KV);
            M_PREPARE_SWIPE_SYMBOL = resolveStatic(THEME, "prepareSwipeSymbol", cls, String.class, Rect.class, Integer.TYPE);
            M_DRAW_SWIPE_LABEL = resolveStatic(THEME, "drawSwipeLabel", cls, String.class, Rect.class);
        } catch (Throwable th) {
            Log.e(TAG, "找不到 KeyboardView 类 com.bytedance.android.input.keyboard.KeyboardView", th);
        }
    }

    public static LSHook install(String str, String str2, Class<?>[] clsArr, String str3) {
        return install(str, str2, clsArr, str3, null, null);
    }

    public static LSHook install(String str, String str2, Class<?>[] clsArr, String str3, Action action) {
        return install(str, str2, clsArr, str3, null, action);
    }

    public static LSHook install(String str, String str2, Class<?>[] clsArr, String str3, Before before, Action action) {
        LSHook lSHook;
        if (skipListContains(str3)) {
            Log.i(TAG, "按跳过清单跳过: " + str3);
            skippedCount += IVRBG_CLEAR;
            return null;
        }
        try {
            Class<?> cls = Class.forName(str);
            Class<?>[] clsArr2 = clsArr == null ? new Class[IVRBG_ORIGINAL] : clsArr;
            boolean zEquals = "<init>".equals(str2);
            Member declaredConstructor = zEquals ? cls.getDeclaredConstructor(clsArr2) : clsArr2.length == 0 ? cls.getDeclaredMethod(str2, new Class[IVRBG_ORIGINAL]) : cls.getDeclaredMethod(str2, clsArr2);
            lSHook = null;
            try {
                Method declaredMethod = LSHook.class.getDeclaredMethod("onCall", Object[].class);
                LSHook lSHook2 = new LSHook(str3);
                lSHook2.before = before;
                lSHook2.after = action;
                lSHook2.targetStatic = Modifier.isStatic(declaredConstructor.getModifiers());
                lSHook2.returnType = zEquals ? Void.TYPE : ((Method) declaredConstructor).getReturnType();
                lSHook2.declaringClass = declaredConstructor.getDeclaringClass();
                lSHook2.expectedArity = clsArr2.length + (lSHook2.targetStatic ? IVRBG_ORIGINAL : IVRBG_CLEAR);
                Object objDoHook = doHook(declaredConstructor, lSHook2, declaredMethod);
                if (objDoHook == null) {
                    Log.e(TAG, "doHook 返回 null（hook 未装上）: " + str + "." + str2);
                    failedCount += IVRBG_CLEAR;
                    return null;
                }
                lSHook2.backup = (Method) objDoHook;
                installedCount += IVRBG_CLEAR;
                Log.i(TAG, "已 hook[" + installedCount + "]: " + str3 + " -> " + cls.getName() + "." + str2 + (zEquals ? "(构造函数)" : "") + "  before=" + (before != null ? IVRBG_CLEAR : IVRBG_ORIGINAL) + " after=" + (action != null ? IVRBG_CLEAR : false));
                if (VERBOSE) {
                    Log.i(TAG, "    targetStatic=" + lSHook2.targetStatic + " arity=" + lSHook2.expectedArity + " backup=" + lSHook2.backup);
                }
                return lSHook2;
            } catch (Throwable th) {
                th = th;
                Log.e(TAG, "install 异常: " + str + "." + str2, th);
                failedCount += IVRBG_CLEAR;
                return lSHook;
            }
        } catch (Throwable th2) {
            Throwable th = th2;
            lSHook = null;
            return null;
        }
    }

    private static void installAboutFragmentSwipeEntryHook() {
        install("com.bytedance.android.input.fragment.settings.AboutFragment", "onCreateView", new Class[]{LayoutInflater.class, ViewGroup.class, Bundle.class}, "about_fragment.swipe_entry", null, new Action() { // from class: swipe.LSHook.64
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installAboutFragmentSwipeEntryHook$0(objArr);
            }
        });
    }

    public static LSHook installAiVoicePolishHook() {
        return installResolved("settings.ai_voice_polish", Resolved.AI_VOICE_POLISH, Resolved.AI_VOICE_POLISH_PARAMS, new Before() { // from class: swipe.LSHook.115
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installAiVoicePolishHook$0(objArr, decision);
            }
        }, null);
    }

    public static void installAll(String str, String str2) {
        initHotReflection();
        if (str == null) {
            str = "";
        }
        skipFromProp = str;
        SKIP = null;
        parseTargetOverrides(str2);
        installBlurHook();
        installBackspaceHook();
        installDeleteSurroundingHook();
        installAiVoicePolishHook();
        installKeyboardViewHooks();
        installMiscHooks();
        installRemainingHooks();
        installCandidateEndingClickHooks();
        installCandidateIdleSwitchWindowHook();
        installCandidateIdleMainMenuHook();
        installCandidateItemBackgroundHooks();
        installCandidateItemTextColorHook();
        installMoreCandidateClearBgHook();
        installMoreCandidateTabSelectedHook();
        installPinyin9SplitClearBgHook();
        installPopupCustomToolbarBlurHook();
        installWordSegmentationBlurHook();
        installImeOnKeyDownHook();
        installInputViewHideTopBorderHook();
        installInputViewRootAttachBgHook();
        installEmojiLayoutRefreshBgHook();
        installWordSegTruncateHook();
        installCreateTypeFaceHook();
        installHandwriteTextKeyFontHook();
        installEmojiToolbarIconsHook();
        installEmojiSendButtonHook();
        installCommonPhraseItemClickHook();
        installClipboardItemTruncateHook();
        installClipboardLongTextFixHook();
        installRemoteClipboardToHistoryHook();
        installCcpcToolbarInitHook();
        installHandwritingLookupClearBgHook();
        installToolboxBackClickHook();
        installImeNavBarTransparencyHook();
        installImeOnConfigurationChangedHook();
        installImeOnStartInputViewTailHook();
        installIvrToolboxItemHook();
        installIvrRefreshImageBgHook();
        installIvrToolboxShowHideHook();
        installImeOnViewClickedFixStaleHook();
        installImeOnConfigureWindowHook();
        installWordSegEnterHook();
        installWordSegCloseHook();
        installIvrAsrLongPressHook();
        installTcbWordSegClickHook();
        installIvrEmojiShowHook();
        installSegmentedBarSelectedBgHook();
        installIvrSetImageBgHook();
        installSuperAssociationBlurHook();
        installWHeightHooks();
        installSmartOrganizeVoiceHooks();
        installBaseKeyComponentColorHooks();
        installBaseKey3DHook();
        Log.i(TAG, "==== 安装汇总：成功 " + installedCount + " / 按清单跳过 " + skippedCount + " / 失败 " + failedCount + " ====");
    }

    public static LSHook installBackspaceHook() {
        return install(KEYBOARD_JNI, "backspaceClickEvent", null, "KeyboardJni.backspaceClickEvent", new Before() { // from class: swipe.LSHook.99
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installBackspaceHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installBaseKey3DHook() {
        installResolved("basekey.apply_bg", Resolved.BASEKEY_APPLY_BG, Resolved.BASEKEY_APPLY_BG_PARAMS, null, new Action() { // from class: swipe.LSHook.13
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installBaseKey3DHook$0(objArr);
            }
        });
    }

    private static void installBaseKeyComponentColorHooks() {
        installResolved("basekey.key_bg", Resolved.BASEKEY_KEY_BG, Resolved.BASEKEY_KEY_BG_PARAMS, new Before() { // from class: swipe.LSHook.14
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installBaseKeyComponentColorHooks$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.15
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installBaseKeyComponentColorHooks$1(objArr);
            }
        });
    }

    public static LSHook installBlurHook() {
        return install("android.inputmethodservice.InputMethodService", "onStartInputView", new Class[]{EditorInfo.class, Boolean.TYPE}, "IMS.onStartInputView", null, new Action() { // from class: swipe.LSHook.38
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installBlurHook$0(objArr);
            }
        });
    }

    public static LSHook installByArity(String str, String str2, int i, String str3, Before before, Action action) {
        String str4;
        String str5;
        Throwable th;
        try {
            Method[] declaredMethods = Class.forName(str).getDeclaredMethods();
            int length = declaredMethods.length;
            Method method = null;
            for (int i2 = IVRBG_ORIGINAL; i2 < length; i2 += IVRBG_CLEAR) {
                try {
                    Method method2 = declaredMethods[i2];
                    if (method2.getName().equals(str2) && method2.getParameterTypes().length == i) {
                        if (method != null) {
                            Log.e(TAG, "installByArity: " + str + "." + str2 + "/" + i + " 不唯一，跳过");
                            failedCount += IVRBG_CLEAR;
                            return null;
                        }
                        method = method2;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    str4 = str;
                    str5 = str2;
                    Log.e(TAG, "installByArity 异常: " + str4 + "." + str5, th);
                    failedCount += IVRBG_CLEAR;
                    return null;
                }
            }
            if (method == null) {
                Log.e(TAG, "installByArity: 找不到 " + str + "." + str2 + "/" + i);
                failedCount += IVRBG_CLEAR;
                return null;
            }
            str4 = str;
            str5 = str2;
            try {
                return install(str4, str5, method.getParameterTypes(), str3, before, action);
            } catch (Throwable th3) {
                th = th3;
                th = th;
                Log.e(TAG, "installByArity 异常: " + str4 + "." + str5, th);
                failedCount += IVRBG_CLEAR;
                return null;
            }
        } catch (Throwable th4) {
            th = th4;
            str4 = str;
            str5 = str2;
            Log.e(TAG, "installByArity 异常: " + str4 + "." + str5, th);
            failedCount += IVRBG_CLEAR;
            return null;
        }
    }

    private static void installCandBarPreDrawClear(View view) {
        View viewFindViewById = view.findViewById(Resolved.RES_NATIVE_CANDIDATE_BAR);
        if (viewFindViewById == null) {
            return;
        }
        synchronized (CAND_BAR_PREDRAW) {
            if (CAND_BAR_PREDRAW.containsKey(viewFindViewById)) {
                return;
            }
            CAND_BAR_PREDRAW.put(viewFindViewById, Boolean.TRUE);
            bindPreDraw(viewFindViewById, new PreDrawTick() { // from class: swipe.LSHook.20
                @Override // swipe.LSHook.PreDrawTick
                public final void onTick(View view2) {
                    LSHook.lambda$installCandBarPreDrawClear$0(view2);
                }
            });
        }
    }

    private static void installCandidateEndingClickHooks() {
        final Class<?> cls = cls(Resolved.KOTLIN_FUNCTION1);
        if (cls != null) {
            install("com.bytedance.common_biz.tool_bar.view.views.CandidateListView", "setOnCloseClickListener", new Class[]{cls}, "candidate_list.ending_close", new Before() { // from class: swipe.LSHook.17
                @Override // swipe.LSHook.Before
                public final void before(Object[] objArr, Decision decision) throws Throwable {
                    LSHook.lambda$installCandidateEndingClickHooks$0(cls, objArr, decision);
                }
            }, null);
        } else {
            Log.e(TAG, "[ending_close] 找不到 ii0.l，跳过");
            failedCount += IVRBG_CLEAR;
        }
    }

    private static void installCandidateIdleMainMenuHook() {
        installResolved("candidate_idle.main_menu_open", Resolved.CAND_IDLE_MAIN_MENU_OPEN, Resolved.CAND_IDLE_MAIN_MENU_OPEN_PARAMS, new Before() { // from class: swipe.LSHook.111
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installCandidateIdleMainMenuHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installCandidateIdleSwitchWindowHook() {
        installResolved("candidate_idle.switch_window", Resolved.CAND_IDLE_SWITCH_WINDOW, Resolved.CAND_IDLE_SWITCH_WINDOW_PARAMS, null, new Action() { // from class: swipe.LSHook.117
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installCandidateIdleSwitchWindowHook$0(objArr);
            }
        });
    }

    private static void installCandidateItemBackgroundHooks() {
        install("androidx.core.content.ContextCompat", "getDrawable", new Class[]{Context.class, Integer.TYPE}, "candidate_item.bg_overrides", new Before() { // from class: swipe.LSHook.12
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installCandidateItemBackgroundHooks$0(objArr, decision);
            }
        }, null);
    }

    private static void installCandidateItemTextColorHook() {
        installResolved("candidate_item.text_colors", Resolved.CAND_ITEM_O, Resolved.CAND_ITEM_O_PARAMS, null, new Action() { // from class: swipe.LSHook.6
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installCandidateItemTextColorHook$0(objArr);
            }
        });
    }

    private static void installCcpcToolbarInitHook() {
        installResolved("ccpc.toolbar_init", Resolved.CCPC_TOOLBAR_INIT, Resolved.CCPC_TOOLBAR_INIT_PARAMS, null, new Action() { // from class: swipe.LSHook.19
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installCcpcToolbarInitHook$0(objArr);
            }
        });
    }

    private static void installClipboardItemTruncateHook() {
        installResolvedByArity("clipboard_item.set_data", Resolved.CLIP_ITEM_SET_DATA, IVRBG_CLEAR, null, new Action() { // from class: swipe.LSHook.39
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installClipboardItemTruncateHook$0(objArr);
            }
        });
    }

    private static void installClipboardLongTextFixHook() {
        installResolvedByArity("clip_fix.skip_url_regex", Resolved.CLIP_FIX_SKIP_URL_REGEX, IVRBG_WALLPAPER, new Before() { // from class: swipe.LSHook.118
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installClipboardLongTextFixHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installCommonPhraseItemClickHook() {
        installResolved("common_phrase.item_click", Resolved.CP_ITEM_CLICK, Resolved.CP_ITEM_CLICK_PARAMS, null, new Action() { // from class: swipe.LSHook.41
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installCommonPhraseItemClickHook$0(objArr);
            }
        });
    }

    private static void installCreateTypeFaceHook() {
        install(KV, "createTypeFace", new Class[]{String.class, Boolean.TYPE, Integer.TYPE}, "keyboard_view.system_font", new Before() { // from class: swipe.LSHook.16
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installCreateTypeFaceHook$0(objArr, decision);
            }
        }, null);
    }

    public static LSHook installDeleteSurroundingHook() {
        return installResolved("editor.deleteSurroundingText", Resolved.EDITOR_DELETE_SURROUNDING, Resolved.EDITOR_DELETE_SURROUNDING_PARAMS, new Before() { // from class: swipe.LSHook.119
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installDeleteSurroundingHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installEmojiLayoutRefreshBgHook() {
        installResolved("emoji.refresh_bg", Resolved.EMOJI_REFRESH_BG, Resolved.EMOJI_REFRESH_BG_PARAMS, new Before() { // from class: swipe.LSHook.30
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installEmojiLayoutRefreshBgHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installEmojiSendButtonHook() {
        installResolved("emoji.send_enabled", Resolved.EMOJI_SEND_ENABLED, Resolved.EMOJI_SEND_ENABLED_PARAMS, null, new Action() { // from class: swipe.LSHook.37
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installEmojiSendButtonHook$0(objArr);
            }
        });
    }

    private static void installEmojiToolbarIconsHook() {
        installResolved("emoji.toolbar_icons", "com.bytedance.android.input.keyboard.emoji.EmojiLayout#e", Resolved.EMOJI_TOOLBAR_ICONS_PARAMS, null, new Action() { // from class: swipe.LSHook.114
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installEmojiToolbarIconsHook$0(objArr);
            }
        });
    }

    private static void installHandwriteTextKeyFontHook() {
        install("com.bytedance.android.input.keyboard.component.base.BaseTextKeyComponent", "<init>", new Class[]{Context.class, AttributeSet.class, Integer.TYPE}, "handwrite_textkey.font", null, new Action() { // from class: swipe.LSHook.113
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installHandwriteTextKeyFontHook$0(objArr);
            }
        });
    }

    private static void installHandwritingLookupClearBgHook() {
        install("com.bytedance.android.input.keyboard.handwriting.HandWritingLookupBoardView", "<init>", new Class[]{Context.class, AttributeSet.class}, "handwriting_lookup.clear_bg", null, new Action() { // from class: swipe.LSHook.4
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installHandwritingLookupClearBgHook$0(objArr);
            }
        });
        installResolved("handwriting_lookup.candidate_state", Resolved.HW_LOOKUP_CAND_STATE, Resolved.HW_LOOKUP_CAND_STATE_PARAMS, null, new Action() { // from class: swipe.LSHook.5
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installHandwritingLookupClearBgHook$1(objArr);
            }
        });
    }

    private static void installImeNavBarTransparencyHook() {
        installResolved("ime_service.nav_bar_color", Resolved.IME_NAV_BAR_COLOR, Resolved.IME_NAV_BAR_COLOR_PARAMS, null, new Action() { // from class: swipe.LSHook.60
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installImeNavBarTransparencyHook$0(objArr);
            }
        });
    }

    private static void installImeOnConfigurationChangedHook() {
        install(IME_SERVICE, "onConfigurationChanged", new Class[]{Configuration.class}, "ime.on_config_changed", null, new Action() { // from class: swipe.LSHook.108
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installImeOnConfigurationChangedHook$0(objArr);
            }
        });
    }

    private static void installImeOnConfigureWindowHook() {
        install(IME_SERVICE, "onConfigureWindow", new Class[]{Window.class, Boolean.TYPE, Boolean.TYPE}, "ime.on_configure_window", new Before() { // from class: swipe.LSHook.36
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installImeOnConfigureWindowHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installImeOnKeyDownHook() {
        install(IME_SERVICE, "onKeyDown", new Class[]{Integer.TYPE, KeyEvent.class}, "ime.on_key_down", new Before() { // from class: swipe.LSHook.105
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installImeOnKeyDownHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installImeOnStartInputViewTailHook() {
        install(IME_SERVICE, "onStartInputView", new Class[]{EditorInfo.class, Boolean.TYPE}, "ime.on_start_input_view_tail", null, new Action() { // from class: swipe.LSHook.21
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installImeOnStartInputViewTailHook$0(objArr);
            }
        });
    }

    private static void installImeOnViewClickedFixStaleHook() {
        install(IME_SERVICE, "onViewClicked", new Class[]{Boolean.TYPE}, "ime.on_view_clicked_fix_stale", new Before() { // from class: swipe.LSHook.102
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installImeOnViewClickedFixStaleHook$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.103
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installImeOnViewClickedFixStaleHook$1(objArr);
            }
        });
    }

    public static LSHook installImeServiceHook() {
        return install(IME_SERVICE, "onStartInputView", new Class[]{EditorInfo.class, Boolean.TYPE}, "ImeService.onStartInputView");
    }

    private static void installInputViewHideTopBorderHook() {
        install("com.bytedance.android.input.keyboard.InputView", "setTopBorderVisible", new Class[]{Boolean.TYPE}, "input_view.hide_top_border", new Before() { // from class: swipe.LSHook.116
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installInputViewHideTopBorderHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installInputViewRootAttachBgHook() {
        install(INPUT_VIEW_ROOT, "setFloatingInputMode", new Class[]{Boolean.TYPE}, "input_view_root.attach_bg", null, new Action() { // from class: swipe.LSHook.33
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installInputViewRootAttachBgHook$0(objArr);
            }
        });
    }

    private static void installIvrAsrLongPressHook() {
        installResolved("ivr.asr_long_press", Resolved.IVR_ASR_LONG_PRESS, Resolved.IVR_ASR_LONG_PRESS_PARAMS, new Before() { // from class: swipe.LSHook.123
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installIvrAsrLongPressHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installIvrEmojiShowHook() {
        installResolved("ivr.emoji_show", Resolved.IVR_EMOJI_SHOW, Resolved.IVR_EMOJI_SHOW_PARAMS, new Before() { // from class: swipe.LSHook.31
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installIvrEmojiShowHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installIvrRefreshImageBgHook() {
        installResolved("ivr.refresh_image_bg", Resolved.IVR_REFRESH_IMAGE_BG, Resolved.IVR_REFRESH_IMAGE_BG_PARAMS, null, new Action() { // from class: swipe.LSHook.0
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installIvrRefreshImageBgHook$0(objArr);
            }
        });
    }

    private static void installIvrSetImageBgHook() {
        install(INPUT_VIEW_ROOT, "setInputViewImageBg", new Class[IVRBG_ORIGINAL], "ivr.set_image_bg", new Before() { // from class: swipe.LSHook.94
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installIvrSetImageBgHook$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.95
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installIvrSetImageBgHook$1(objArr);
            }
        });
    }

    private static void installIvrToolboxItemHook() {
        installResolved("input_view_root.toolbox_item", Resolved.IVR_TOOLBOX_ITEM, Resolved.IVR_TOOLBOX_ITEM_PARAMS, new Before() { // from class: swipe.LSHook.106
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installIvrToolboxItemHook$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.107
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installIvrToolboxItemHook$1(objArr);
            }
        });
    }

    private static void installIvrToolboxShowHideHook() {
        installResolved("ivr.toolbox_show", Resolved.IVR_TOOLBOX_SHOW, Resolved.IVR_TOOLBOX_SHOW_PARAMS, null, new Action() { // from class: swipe.LSHook.121
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installIvrToolboxShowHideHook$0(objArr);
            }
        });
    }

    private static void installKeyboardViewBubbleCornerHooks() {
        install(KV, "drawTouchTipBubble", new Class[]{Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Integer.TYPE}, "KV.drawTouchTipBubble", new Before() { // from class: swipe.LSHook.34
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws NumberFormatException {
                LSHook.cornerRadius2(objArr);
            }
        }, null);
        install(KV, "drawTouchTipBubbleShadow", new Class[]{Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Integer.TYPE, Float.TYPE}, "KV.drawTouchTipBubbleShadow", new Before() { // from class: swipe.LSHook.35
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws NumberFormatException {
                LSHook.cornerRadius2(objArr);
            }
        }, null);
    }

    private static void installKeyboardViewClipHooks() {
        Before before = new Before() { // from class: swipe.LSHook.125
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewClipHooks$0(objArr, decision);
            }
        };
        install(KV, "generateClip", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE}, "KV.generateClip/IIII", before, null);
        install(KV, "generateClip", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE}, "KV.generateClip/IIIIFFFF", before, null);
        install(KV, "drawText", new Class[]{String.class, Typeface.class, Integer.TYPE, Integer.TYPE, Boolean.TYPE, Float.TYPE, Float.TYPE, Rect.class, Boolean.TYPE}, "KV.drawText.private", new Before() { // from class: swipe.LSHook.126
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewClipHooks$1(objArr, decision);
            }
        }, null);
        install(KV, "onSizeChanged", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE}, "KV.onSizeChanged", new Before() { // from class: swipe.LSHook.127
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewClipHooks$2(objArr, decision);
            }
        }, null);
        install(KV, "onTouchEvent", new Class[]{MotionEvent.class}, "KV.onTouchEvent.window_move", new Before() { // from class: swipe.LSHook.128
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewClipHooks$3(objArr, decision);
            }
        }, null);
    }

    private static void installKeyboardViewDrawHooks() {
        install(KV, "drawImage", new Class[]{Bitmap.class, Rect.class, Rect.class, Integer.TYPE}, "KV.drawImage", new Before() { // from class: swipe.LSHook.42
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.51
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.jellyEnd();
            }
        });
        install(KV, "drawLinerGradientText", new Class[]{String.class, Typeface.class, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Boolean.TYPE, Float.TYPE, Float.TYPE, Rect.class, Boolean.TYPE}, "KV.drawLinerGradientText", new Before() { // from class: swipe.LSHook.52
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$2(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.53
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.jellyEnd();
            }
        });
        install(KV, "drawRect", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Float.TYPE}, "KV.drawRect", new Before() { // from class: swipe.LSHook.54
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$4(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.55
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.jellyEnd();
            }
        });
        install(KV, "drawShadow", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Integer.TYPE, Float.TYPE}, "KV.drawShadow", new Before() { // from class: swipe.LSHook.56
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$6(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.57
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.jellyEnd();
            }
        });
        install(KV, "drawText", new Class[]{String.class, Typeface.class, Integer.TYPE, Integer.TYPE, Integer.TYPE, Boolean.TYPE, Float.TYPE, Float.TYPE, Rect.class, Boolean.TYPE}, "KV.drawText", new Before() { // from class: swipe.LSHook.58
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$8(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.59
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$9(objArr);
            }
        });
        install(KV, "drawXYAxisShadow", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Integer.TYPE, Float.TYPE, Float.TYPE}, "KV.drawXYAxisShadow", new Before() { // from class: swipe.LSHook.43
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$10(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.44
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$11(objArr);
            }
        });
        install(KV, "fillRect", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Boolean.TYPE}, "KV.fillRect/IIIIIFFFFZ", new Before() { // from class: swipe.LSHook.45
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$12(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.46
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.jellyEnd();
            }
        });
        install(KV, "fillRect", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Float.TYPE, Boolean.TYPE}, "KV.fillRect/IIIIIFZ", new Before() { // from class: swipe.LSHook.47
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installKeyboardViewDrawHooks$14(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.48
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.jellyEnd();
            }
        });
        install(KV, "fillRect", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Boolean.TYPE, Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE}, "KV.fillRect/IIIIIIZFFFF", new Before() { // from class: swipe.LSHook.49
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) {
                LSHook.jellyStart(objArr, LSHook.IVRBG_CLEAR, LSHook.IVRBG_WALLPAPER, LSHook.IVRBG_VIDEO, 4);
            }
        }, new Action() { // from class: swipe.LSHook.50
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.jellyEnd();
            }
        });
    }

    public static void installKeyboardViewHooks() {
        installKeyboardViewDrawHooks();
        installKeyboardViewBubbleCornerHooks();
        installKeyboardViewClipHooks();
    }

    private static void installMiscHooks() {
        install(IME_SERVICE, "onUpdateSelection", new Class[]{Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE}, "ImeService.onUpdateSelection", null, new Action() { // from class: swipe.LSHook.22
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installMiscHooks$0(objArr);
            }
        });
        install(IME_SERVICE, "onWindowShown", null, "ImeService.onWindowShown", null, new Action() { // from class: swipe.LSHook.23
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installMiscHooks$1(objArr);
            }
        });
        install(TOOLBAR_CLIPBOARD, "dismiss", null, "ToolbarClipboardLayoutImpl.dismiss", null, new Action() { // from class: swipe.LSHook.24
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installMiscHooks$2(objArr);
            }
        });
        install(INPUT_VIEW_ROOT, "setNativeCandidateBarVisible", new Class[]{Boolean.TYPE, String.class}, "InputViewRoot.setNativeCandidateBarVisible", new Before() { // from class: swipe.LSHook.25
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installMiscHooks$3(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.26
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installMiscHooks$4(objArr);
            }
        });
        install(INPUT_VIEW_ROOT, "showClipboardSearch", new Class[]{Boolean.TYPE}, "ivr.showClipboardSearch.search_mode", new Before() { // from class: swipe.LSHook.27
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installMiscHooks$5(objArr, decision);
            }
        }, null);
        install("swipe.ClipboardSearch", "close", null, "clipboard.search.close", null, new Action() { // from class: swipe.LSHook.28
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                PanelManager.searchMode = false;
            }
        });
        install(INPUT_VIEW_ROOT, "setCommonPhraseEditViewEnabled", new Class[]{Boolean.TYPE, String[].class}, "ivr.phrase_edit.mode", new Before() { // from class: swipe.LSHook.29
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installMiscHooks$7(objArr, decision);
            }
        }, null);
    }

    private static void installMoreCandidateClearBgHook() {
        installResolved("more_candidate.clear_root_bg", Resolved.MORE_CANDIDATE_VIEW_INIT, Resolved.MORE_CANDIDATE_VIEW_INIT_PARAMS, null, new Action() { // from class: swipe.LSHook.93
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installMoreCandidateClearBgHook$0(objArr);
            }
        });
    }

    private static void installMoreCandidateTabSelectedHook() {
        installResolved("more_candidate.tab_selected", Resolved.MORE_CANDIDATE_TAB_SELECT, Resolved.MORE_CANDIDATE_TAB_SELECT_PARAMS, null, new Action() { // from class: swipe.LSHook.110
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installMoreCandidateTabSelectedHook$0(objArr);
            }
        });
    }

    private static void installPinyin9SplitClearBgHook() {
        installResolved("pinyin9_split.clear_root_bg", Resolved.PINYIN9_SPLIT_VIEW_INIT, Resolved.PINYIN9_SPLIT_VIEW_INIT_PARAMS, null, new Action() { // from class: swipe.LSHook.61
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installPinyin9SplitClearBgHook$0(objArr);
            }
        });
    }

    private static void installPopupCustomToolbarBlurHook() {
        installResolved("popup.custom_toolbar_blur", Resolved.POPUP_CUSTOM_TOOLBAR_INIT, Resolved.POPUP_CUSTOM_TOOLBAR_INIT_PARAMS, null, new Action() { // from class: swipe.LSHook.11
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installPopupCustomToolbarBlurHook$0(objArr);
            }
        });
    }

    private static void installRemainingHooks() {
        installResolved("ime.no_auto_upgrade", Resolved.IME_NO_AUTO_UPGRADE, Resolved.IME_NO_AUTO_UPGRADE_PARAMS, new Before() { // from class: swipe.LSHook.65
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) {
                decision.set(null);
            }
        }, null);
        installResolved("editor.commitText", Resolved.EDITOR_COMMIT_TEXT, Resolved.EDITOR_COMMIT_TEXT_PARAMS, new Before() { // from class: swipe.LSHook.76
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$1(objArr, decision);
            }
        }, null);
        installResolved("inputviewroot.showClipboardCommonPhrase", Resolved.IVR_SHOW_CLIPBOARD_PHRASE, Resolved.IVR_SHOW_CLIPBOARD_PHRASE_PARAMS, new Before() { // from class: swipe.LSHook.78
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$2(objArr, decision);
            }
        }, null);
        installResolved("clipboard.common_phrase.blur", Resolved.CCPC_BLUR, Resolved.CCPC_BLUR_PARAMS, new Before() { // from class: swipe.LSHook.79
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$3(objArr, decision);
            }
        }, null);
        installResolved("toolbar.attach.guard", Resolved.TOOLBAR_ATTACH_GUARD, Resolved.TOOLBAR_ATTACH_GUARD_PARAMS, new Before() { // from class: swipe.LSHook.80
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$4(objArr, decision);
            }
        }, null);
        installResolved("customtoolbar.enter", Resolved.CUSTOM_TOOLBAR_ENTER, Resolved.CUSTOM_TOOLBAR_ENTER_PARAMS, null, new Action() { // from class: swipe.LSHook.81
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$5(objArr);
            }
        });
        installResolved("customtoolbar.finish", Resolved.CUSTOM_TOOLBAR_FINISH, Resolved.CUSTOM_TOOLBAR_FINISH_PARAMS, null, new Action() { // from class: swipe.LSHook.82
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$6(objArr);
            }
        });
        installResolvedByArity("toolbar.clipboard.blur_show", Resolved.TCB_BLUR_SHOW, IVRBG_CLEAR, new Before() { // from class: swipe.LSHook.83
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) {
                LSHook.clearToolbarClipboardBg(objArr);
            }
        }, new Action() { // from class: swipe.LSHook.84
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$8(objArr);
            }
        });
        installResolved("candidate.idle.icon", Resolved.CANDIDATE_IDLE_ICON, Resolved.CANDIDATE_IDLE_ICON_PARAMS, null, new Action() { // from class: swipe.LSHook.85
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$9(objArr);
            }
        });
        installResolved("candidate_idle.populate", Resolved.CAND_IDLE_POPULATE, Resolved.CAND_IDLE_POPULATE_PARAMS, null, new Action() { // from class: swipe.LSHook.66
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$10(objArr);
            }
        });
        installResolved("candidate.list.typeface", Resolved.CANDIDATE_LIST_TYPEFACE, Resolved.CANDIDATE_LIST_TYPEFACE_PARAMS, new Before() { // from class: swipe.LSHook.67
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$11(objArr, decision);
            }
        }, null);
        installResolved("inputviewroot.attach_toolbar", Resolved.IVR_ATTACH_TOOLBAR, Resolved.IVR_ATTACH_TOOLBAR_PARAMS, null, new Action() { // from class: swipe.LSHook.68
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$12(objArr);
            }
        });
        installResolved("input_view_root.add_keyboard_view", Resolved.IVR_ADD_KEYBOARD_VIEW, Resolved.IVR_ADD_KEYBOARD_VIEW_PARAMS, null, new Action() { // from class: swipe.LSHook.69
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$13(objArr);
            }
        });
        install(KEYBOARD_JNI, "showHandwritingLookup", new Class[]{String.class, Boolean.TYPE}, "KeyboardJni.showHandwritingLookup", null, new Action() { // from class: swipe.LSHook.70
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$14(objArr);
            }
        });
        installResolved("account.login_entry.auth_flag", Resolved.ACCOUNT_LOGIN_AUTH_FLAG, Resolved.ACCOUNT_LOGIN_AUTH_FLAG_PARAMS, new Before() { // from class: swipe.LSHook.71
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$15(objArr, decision);
            }
        }, null);
        install(SYLLABLE_HOLDER, "<init>", new Class[]{TextView.class}, "more_candidate.syllable_typeface", null, new Action() { // from class: swipe.LSHook.72
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$16(objArr);
            }
        });
        installResolved("candidate_view.lookup_idle_guard", Resolved.CAND_VIEW_LOOKUP_GUARD, Resolved.CAND_VIEW_LOOKUP_GUARD_PARAMS, null, new Action() { // from class: swipe.LSHook.73
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$17(objArr);
            }
        });
        install(TOOLBOX_BINDING, "<init>", new Class[]{RelativeLayout.class, ImageView.class, ImageView.class, FrameLayout.class, FrameLayout.class, LinearLayout.class, cls("com.bytedance.common_biz.ui.widget.ImeAnimatedStatusView"), cls("androidx.viewpager2.widget.ViewPager2")}, "toolbox.binding_init", null, new Action() { // from class: swipe.LSHook.74
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installRemainingHooks$18(objArr);
            }
        });
        installResolvedByArity("candidate_list.first_item_offset", Resolved.CAND_LIST_FIRST_ITEM_OFFSET, IVRBG_CLEAR, new Before() { // from class: swipe.LSHook.75
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$19(objArr, decision);
            }
        }, null);
        install("androidx.core.content.ContextCompat", "getColor", new Class[]{Context.class, Integer.TYPE}, "theme.toolbar_icon_bg_color", new Before() { // from class: swipe.LSHook.77
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemainingHooks$20(objArr, decision);
            }
        }, null);
        startClipboardImport();
    }

    private static void installRemoteClipboardToHistoryHook() {
        installResolvedByArity("remote_clipboard.to_history", Resolved.REMOTE_CLIP_TO_HISTORY, IVRBG_VIDEO, new Before() { // from class: swipe.LSHook.122
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installRemoteClipboardToHistoryHook$0(objArr, decision);
            }
        }, null);
    }

    public static LSHook installResolved(String str, String str2, Class<?>[] clsArr, Before before, Action action) {
        String str3 = TARGET_OVERRIDES.get(str);
        String str4 = str3 != null ? str3 : str2;
        if (str4 == null || str4.indexOf(35) <= 0) {
            String str5 = str;
            Log.e(TAG, "靶点 " + str5 + " 无可用解析结果 (resolved=" + str2 + ", override=" + str3 + ")，跳过");
            return null;
        }
        int iIndexOf = str4.indexOf(35);
        String strSubstring = str4.substring(IVRBG_ORIGINAL, iIndexOf);
        String strSubstring2 = str4.substring(iIndexOf + IVRBG_CLEAR);
        if (str3 != null) {
            Log.i(TAG, "靶点 " + str + " 用运行时覆盖 -> " + strSubstring + "." + strSubstring2);
        }
        return install(strSubstring, strSubstring2, clsArr, str, before, action);
    }

    public static LSHook installResolvedByArity(String str, String str2, int i, Before before, Action action) {
        String str3 = TARGET_OVERRIDES.get(str);
        if (str3 != null) {
            str2 = str3;
        }
        if (str2 != null && str2.indexOf(35) > 0) {
            int iIndexOf = str2.indexOf(35);
            return installByArity(str2.substring(IVRBG_ORIGINAL, iIndexOf), str2.substring(iIndexOf + IVRBG_CLEAR), i, str, before, action);
        }
        String str4 = str;
        Log.e(TAG, "靶点 " + str4 + " 无可用解析结果，跳过");
        return null;
    }

    private static void installSegmentedBarSelectedBgHook() {
        install(SEGMENTED_BAR, "<init>", new Class[]{Context.class, AttributeSet.class, Integer.TYPE}, "segbar.selected_bg", null, new Action() { // from class: swipe.LSHook.32
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installSegmentedBarSelectedBgHook$0(objArr);
            }
        });
    }

    private static void installSmartOrganizeVoiceHooks() {
        install(Resolved.SO_VOICE_ENTRY_LAMBDA, "invokeSuspend", new Class[]{Object.class}, "smart_organize.voice_entry", new Before() { // from class: swipe.LSHook.7
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installSmartOrganizeVoiceHooks$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.8
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installSmartOrganizeVoiceHooks$1(objArr);
            }
        });
        installResolved("smart_organize.enabled_switch", Resolved.SO_ENABLED_SWITCH, Resolved.SO_ENABLED_SWITCH_PARAMS, new Before() { // from class: swipe.LSHook.9
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installSmartOrganizeVoiceHooks$2(objArr, decision);
            }
        }, null);
        installResolved("smart_organize.worker", Resolved.SO_WORKER, Resolved.SO_WORKER_PARAMS, new Before() { // from class: swipe.LSHook.10
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installSmartOrganizeVoiceHooks$3(objArr, decision);
            }
        }, null);
    }

    private static void installSuperAssociationBlurHook() {
        installResolved("ivr.super_association_show", Resolved.IVR_SUPER_ASSOCIATION_SHOW, Resolved.IVR_SUPER_ASSOCIATION_SHOW_PARAMS, null, new Action() { // from class: swipe.LSHook.120
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installSuperAssociationBlurHook$0(objArr);
            }
        });
    }

    private static void installTcbWordSegClickHook() {
        installResolved("tcb.item_click", Resolved.TCB_ITEM_CLICK, Resolved.TCB_ITEM_CLICK_PARAMS, new Before() { // from class: swipe.LSHook.100
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installTcbWordSegClickHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installToolboxBackClickHook() {
        final Class<?> cls = cls(Resolved.KOTLIN_FUNCTION0);
        if (cls != null) {
            install("com.bytedance.common_biz.tool_box.ToolboxKeyboardView", "setOnBackClick", new Class[]{cls}, "ivr.toolbox_back_restore", new Before() { // from class: swipe.LSHook.124
                @Override // swipe.LSHook.Before
                public final void before(Object[] objArr, Decision decision) throws Throwable {
                    LSHook.lambda$installToolboxBackClickHook$0(cls, objArr, decision);
                }
            }, null);
        } else {
            Log.e(TAG, "[toolbox_back] 找不到 kotlin.u.b.a，跳过");
            failedCount += IVRBG_CLEAR;
        }
    }

    private static void installWHeightHooks() {
        installResolved("areacontrol.w.keyboard_whole_height", Resolved.W_KEYBOARD_WHOLE_HEIGHT, Resolved.W_KEYBOARD_WHOLE_HEIGHT_PARAMS, new Before() { // from class: swipe.LSHook.86
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installWHeightHooks$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.87
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installWHeightHooks$1(objArr);
            }
        });
        installResolved("areacontrol.w.keyboard_area_height", Resolved.W_KEYBOARD_AREA_HEIGHT, Resolved.W_KEYBOARD_AREA_HEIGHT_PARAMS, new Before() { // from class: swipe.LSHook.88
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installWHeightHooks$2(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.89
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installWHeightHooks$3(objArr);
            }
        });
        installResolved("areacontrol.w.keyboard_key_height", Resolved.W_KEYBOARD_KEY_HEIGHT, Resolved.W_KEYBOARD_KEY_HEIGHT_PARAMS, new Before() { // from class: swipe.LSHook.90
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installWHeightHooks$4(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.91
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installWHeightHooks$5(objArr);
            }
        });
        installResolved("areacontrol.w.handwrite_mode", Resolved.W_HANDWRITE_MODE, Resolved.W_HANDWRITE_MODE_PARAMS, new Before() { // from class: swipe.LSHook.92
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installWHeightHooks$6(objArr, decision);
            }
        }, null);
    }

    private static void installWordSegCloseHook() {
        installResolved("word_seg.close", Resolved.WS_CLOSE, Resolved.WS_CLOSE_PARAMS, new Before() { // from class: swipe.LSHook.97
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installWordSegCloseHook$0(objArr, decision);
            }
        }, new Action() { // from class: swipe.LSHook.98
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) {
                LSHook.detachWordSegPanel();
            }
        });
    }

    private static void installWordSegEnterHook() {
        installResolved("word_seg.enter", "w8.l#d", Resolved.WORD_SEG_ENTER_PARAMS, new Before() { // from class: swipe.LSHook.62
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) {
                PanelManager.unblankClipIfStale("word_seg.enter");
            }
        }, new Action() { // from class: swipe.LSHook.63
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installWordSegEnterHook$1(objArr);
            }
        });
    }

    private static void installWordSegTruncateHook() {
        installResolved("word_seg.data_submit", Resolved.WORD_SEG_DATA_SUBMIT, Resolved.WORD_SEG_DATA_SUBMIT_PARAMS, new Before() { // from class: swipe.LSHook.18
            @Override // swipe.LSHook.Before
            public final void before(Object[] objArr, Decision decision) throws Throwable {
                LSHook.lambda$installWordSegTruncateHook$0(objArr, decision);
            }
        }, null);
    }

    private static void installWordSegmentationBlurHook() {
        installResolved("word_seg.blur_clear_bg", Resolved.WORD_SEG_TITLE_BAR_INIT, Resolved.WORD_SEG_TITLE_BAR_INIT_PARAMS, null, new Action() { // from class: swipe.LSHook.109
            @Override // swipe.LSHook.Action
            public final void after(Object[] objArr) throws Throwable {
                LSHook.lambda$installWordSegmentationBlurHook$0(objArr);
            }
        });
    }

    private static Object invokeStatic(Method method, String str, String str2, Object... objArr) {
        if (method == null) {
            return callAppStaticR(str, str2, objArr);
        }
        try {
            return method.invoke(null, objArr);
        } catch (Throwable th) {
            Log.e(TAG, "调用 " + str + "#" + str2 + " 失败", th);
            return null;
        }
    }

    private static boolean isConstrainedOverlay(ViewGroup viewGroup, View view) {
        return (viewGroup instanceof ConstraintLayout) && view.getId() != -1;
    }

    public static boolean ivrAsrLongPressVisible(Object obj) {
        Object appFieldResolved = getAppFieldResolved(Resolved.IVR_ASR_LONG_PRESS_VIEW_FIELD, obj);
        return (appFieldResolved instanceof View) && ((View) appFieldResolved).getVisibility() == 0;
    }

    public static FrameLayout ivrClipboardPhrase(Object obj) {
        return asFrameLayout(getAppFieldResolved(Resolved.IVR_CLIPBOARD_PHRASE_FIELD, obj), Resolved.IVR_CLIPBOARD_PHRASE_FIELD);
    }

    public static FrameLayout ivrEmojiLayout(Object obj) {
        return asFrameLayout(getAppFieldResolved(Resolved.IVR_EMOJI_LAYOUT_FIELD, obj), Resolved.IVR_EMOJI_LAYOUT_FIELD);
    }

    public static FrameLayout ivrHandwritingBoard(Object obj) {
        return asFrameLayout(getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, obj), Resolved.IVR_HANDWRITING_BOARD_FIELD);
    }

    public static RelativeLayout ivrKeyboardView(Object obj) {
        Object appFieldResolved = getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, obj);
        if (appFieldResolved == null || (appFieldResolved instanceof RelativeLayout)) {
            return (RelativeLayout) appFieldResolved;
        }
        Log.e(TAG, "访问器类型不符: com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o 期望 RelativeLayout，实际 " + appFieldResolved.getClass().getName());
        return null;
    }

    public static FrameLayout ivrLookupBoard(Object obj) {
        return asFrameLayout(getAppFieldResolved(Resolved.IVR_LOOKUP_BOARD_FIELD, obj), Resolved.IVR_LOOKUP_BOARD_FIELD);
    }

    public static void ivrShowClipboardHistory(Object obj, boolean z) {
        callAppInstanceResolved(Resolved.IVR_SHOW_CLIPBOARD_HISTORY, obj, Boolean.valueOf(z));
    }

    public static void ivrShowClipboardPhrase(Object obj, boolean z, int i, boolean z2) {
        callAppInstanceResolved(Resolved.IVR_SHOW_CLIPBOARD_PHRASE, obj, Integer.valueOf(i), Boolean.valueOf(z), Boolean.valueOf(z2));
    }

    private static String ivrState(Object obj) {
        return "kv=" + vis(getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, obj)) + " hw=" + vis(getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, obj)) + " y0=" + vis(getAppFieldResolved(Resolved.IVR_TOOLBOX_VIEW_FIELD, obj)) + " emoji=" + vis(getAppFieldResolved(Resolved.IVR_EMOJI_LAYOUT_FIELD, obj)) + " clip=" + vis(getAppFieldResolved(Resolved.IVR_CLIPBOARD_PHRASE_FIELD, obj)) + " lookup=" + vis(getAppFieldResolved(Resolved.IVR_LOOKUP_BOARD_FIELD, obj)) + " p=" + vis(getAppField(obj, "p")) + " o1=" + vis(getAppField(obj, "o1")) + " n=" + vis(getAppField(obj, "n")) + " menu=" + getAppStaticField(THEME, "isMainMenuOpen") + " hwMenu=" + getAppStaticField(THEME, "isHandwriteBeforeMenu");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void jellyEnd() {
        invokeStatic(M_JELLY_ON_DRAW_END, "swipe.JellyHelper", "onDrawEnd", Boolean.valueOf(jellyPop()));
    }

    private static boolean jellyPop() {
        synchronized (JELLY_SAVES) {
            jellyPopCount += IVRBG_CLEAR;
            if (!JELLY_SAVES.isEmpty()) {
                return JELLY_SAVES.pop().booleanValue();
            }
            int i = jellyLogQuota;
            jellyLogQuota = i - 1;
            if (i > 0) {
                Log.e(TAG, "[jelly] 栈下溢：onDrawEnd 没有配对的 onDrawStart（push " + jellyPushCount + " / pop " + jellyPopCount + "）");
            }
            return false;
        }
    }

    private static void jellyPush(boolean z) {
        synchronized (JELLY_SAVES) {
            jellyPushCount += IVRBG_CLEAR;
            if (JELLY_SAVES.size() > JELLY_MAX_DEPTH) {
                JELLY_SAVES.clear();
                int i = jellyLogQuota;
                jellyLogQuota = i - 1;
                if (i > 0) {
                    Log.e(TAG, "[jelly] save/restore 栈深度异常，整体清空自愈（push " + jellyPushCount + " / pop " + jellyPopCount + "）");
                }
            }
            JELLY_SAVES.push(Boolean.valueOf(z));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void jellyStart(Object[] objArr, int i, int i2, int i3, int i4) {
        jellyPush(Boolean.TRUE.equals(invokeStatic(M_JELLY_ON_DRAW_START, "swipe.JellyHelper", "onDrawStart", objArr[i], objArr[i2], objArr[i3], objArr[i4])));
    }

    private static void jellyStartRect(Object obj) {
        jellyPush(Boolean.TRUE.equals(invokeStatic(M_JELLY_ON_DRAW_START_RECT, "swipe.JellyHelper", "onDrawStartRect", obj)));
    }

    static /* synthetic */ void lambda$installAboutFragmentSwipeEntryHook$0(Object[] objArr) throws Throwable {
        Object appFieldResolved = getAppFieldResolved(Resolved.ABOUT_FRAGMENT_ROOT_FIELD, objArr[IVRBG_ORIGINAL]);
        if (!(appFieldResolved instanceof View)) {
            Log.e(TAG, "[about_fragment] 根 View 读不到（字段 com.bytedance.android.input.fragment.settings.AboutFragment#h = " + appFieldResolved + "），跳过");
            return;
        }
        View viewFindViewById = ((View) appFieldResolved).findViewById(2131382272);
        if (viewFindViewById == null) {
            Log.e(TAG, "[about_fragment] 找不到 id/swipe_settings 那一项，跳过");
            return;
        }
        try {
            viewFindViewById.setOnClickListener((View.OnClickListener) Class.forName("swipe.SwipeClickListener").getDeclaredConstructor(objArr[IVRBG_ORIGINAL].getClass()).newInstance(objArr[IVRBG_ORIGINAL]));
            Log.i(TAG, "[about_fragment] 已给「Swipe 设置」入口装上点击监听");
        } catch (Throwable th) {
            Log.e(TAG, "[about_fragment] 装点击监听失败", th);
        }
    }

    static /* synthetic */ void lambda$installAiVoicePolishHook$0(Object[] objArr, Decision decision) throws Throwable {
        if ("true".equals(callAppStaticR(SWIPE_MANAGER, "getConfigValue", "ai_voice_polish"))) {
            Log.i(TAG, "[ai_voice_polish] 强制打开，跳过原方法");
            decision.set(Integer.valueOf(IVRBG_CLEAR));
        }
    }

    static /* synthetic */ void lambda$installBackspaceHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR("swipe.ClipboardSearch", "searchDelete"))) {
            Log.i(TAG, "[backspace] 搜索模式：吃掉这次退格，跳过原方法");
            decision.set(Boolean.TRUE);
        }
    }

    static /* synthetic */ void lambda$installBaseKey3DHook$0(Object[] objArr) throws Throwable {
        try {
            Object objFirstViewFieldOf = firstViewFieldOf(objArr[IVRBG_ORIGINAL]);
            if (objFirstViewFieldOf instanceof View) {
                applyKey3DToBaseKey((View) objFirstViewFieldOf);
            }
        } catch (Throwable th) {
            Log.w(TAG, "[basekey.3d] 取按钮失败", th);
        }
    }

    static /* synthetic */ void lambda$installBaseKeyComponentColorHooks$0(Object[] objArr, Decision decision) throws Throwable {
        float fCornerRadius = cornerRadius();
        if (!Float.isNaN(fCornerRadius)) {
            objArr[IVRBG_WALLPAPER] = Float.valueOf(fCornerRadius);
        }
        KEY_BG_IDS[IVRBG_ORIGINAL] = objArr[IVRBG_VIDEO] instanceof Number ? ((Number) objArr[IVRBG_VIDEO]).intValue() : IVRBG_ORIGINAL;
        KEY_BG_IDS[IVRBG_CLEAR] = objArr[4] instanceof Number ? ((Number) objArr[4]).intValue() : IVRBG_ORIGINAL;
        KEY_BG_CALLS = IVRBG_ORIGINAL;
        KEY_BG_ACTIVE = true;
    }

    static /* synthetic */ void lambda$installBaseKeyComponentColorHooks$1(Object[] objArr) throws Throwable {
        KEY_BG_ACTIVE = false;
        KEY_BG_CALLS = IVRBG_ORIGINAL;
    }

    static /* synthetic */ void lambda$installBlurHook$0(Object[] objArr) throws Throwable {
        Log.i(TAG, "[blur] hook 触发，替代 ImeService.smali 的 applyBlurEffect 插桩");
        callAppStatic("swipe.BlurEffectManager", "applyBlurEffect");
    }

    static /* synthetic */ void lambda$installCandBarPreDrawClear$0(View view) {
        if (view.getVisibility() == 0 && view.isShown() && Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled")) && view.getBackground() != null) {
            view.setBackgroundColor(IVRBG_ORIGINAL);
        }
    }

    static /* synthetic */ void lambda$installCandidateEndingClickHooks$0(Class cls, Object[] objArr, Decision decision) throws Throwable {
        final Object obj = objArr[IVRBG_CLEAR];
        if (obj == null || Proxy.isProxyClass(obj.getClass())) {
            return;
        }
        final Object obj2 = objArr[IVRBG_ORIGINAL];
        objArr[IVRBG_CLEAR] = Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, new InvocationHandler() { // from class: swipe.LSHook.40
            @Override // java.lang.reflect.InvocationHandler
            public final Object invoke(Object obj3, Method method, Object[] objArr2) throws Throwable {
                return LSHook.lambda$installCandidateEndingClickHooks$1(obj, obj2, obj3, method, objArr2);
            }
        });
    }

    static /* synthetic */ Object lambda$installCandidateEndingClickHooks$1(Object obj, Object obj2, Object obj3, Method method, Object[] objArr) throws Throwable {
        Object objInvoke = method.invoke(obj, objArr);
        if ("invoke".equals(method.getName())) {
            doCandidateEndingClose(obj2);
        }
        return objInvoke;
    }

    static /* synthetic */ void lambda$installCandidateIdleMainMenuHook$0(Object[] objArr, Decision decision) throws Throwable {
        String str;
        if ("btn_logo".equals(objArr[IVRBG_CLEAR] instanceof String ? (String) objArr[IVRBG_CLEAR] : null)) {
            callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.FALSE);
            setAppStaticField(THEME, "isMainMenuOpen", Boolean.TRUE);
            Object appFieldResolved = getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD)));
            if (appFieldResolved instanceof View) {
                boolean z = ((View) appFieldResolved).getVisibility() == 0;
                setAppStaticField(THEME, "isHandwriteBeforeMenu", Boolean.valueOf(z));
                str = z ? "原可见→已隐藏" : "原不可见";
            } else {
                str = "未找到";
            }
            PanelManager.only(PanelManager.TOOLBOX, "main_menu_open");
            Log.i(TAG, "[main_menu_open] 隐藏键盘/工具栏；手写键盘 " + str);
        }
    }

    static /* synthetic */ void lambda$installCandidateIdleSwitchWindowHook$0(Object[] objArr) throws Throwable {
        Object objCallAppInstanceR;
        Object objCallAppStaticR = callAppStaticR(KEYBOARD_JNI, "getService");
        if (objCallAppStaticR == null || (objCallAppInstanceR = callAppInstanceR(callAppInstanceR(objCallAppStaticR, "getWindow", new Object[IVRBG_ORIGINAL]), "getWindow", new Object[IVRBG_ORIGINAL])) == null) {
            return;
        }
        boolean zEquals = Boolean.TRUE.equals(callAppStaticR(KEYBOARD_JNI, "isFloatingMode"));
        callAppInstanceR(objCallAppInstanceR, "setLayout", -1, Integer.valueOf(zEquals ? -1 : -2));
        callAppStaticR("swipe.BlurEffectManager", "applyBlurEffect");
        Log.i(TAG, "[switch_window] 同步窗口布局 floating=" + zEquals + "（setLayout " + (zEquals ? -1 : -2) + " + applyBlurEffect）");
    }

    static /* synthetic */ void lambda$installCandidateItemBackgroundHooks$0(Object[] objArr, Decision decision) throws Throwable {
        String str;
        int i;
        boolean z = false;
        if ((objArr[IVRBG_ORIGINAL] instanceof Context) && (objArr[IVRBG_CLEAR] instanceof Number)) {
            Context context = (Context) objArr[IVRBG_ORIGINAL];
            int iIntValue = ((Number) objArr[IVRBG_CLEAR]).intValue();
            if (iIntValue == 2131100375 || iIntValue == 2131231044) {
                if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
                    decision.set(new ColorDrawable(IVRBG_ORIGINAL));
                    if (firstTimeFor(iIntValue == 2131100375 ? "pinyin9_split.syllable_bg.rv" : "pinyin9_split.syllable_bg.item")) {
                        Log.i(TAG, "[pinyin9_split] blur 开：音节列背景已清成透明 id=0x" + Integer.toHexString(iIntValue));
                        return;
                    }
                    return;
                }
                return;
            }
            if (iIntValue == 2131231033) {
                if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
                    Drawable drawable = context.getDrawable(iIntValue);
                    if (drawable != null) {
                        Drawable drawableMutate = drawable.mutate();
                        drawableMutate.setTint(toolbarIconBgColor());
                        decision.set(drawableMutate);
                    }
                    if (firstTimeFor("more_candidate.seg_selected")) {
                        Log.i(TAG, "[pinyin9_split] blur 开：tab 选中胶囊已 tint 成 toolbar_icon_bg 色（分离面板）");
                        return;
                    }
                    return;
                }
                return;
            }
            if (iIntValue == 2131230954) {
                str = "bg_candidate_item_pressed";
                i = 872415231;
            } else {
                if (iIntValue != 2131230952) {
                    return;
                }
                str = "bg_candidate_item_highlighted";
                i = -867203841;
            }
            Drawable drawable2 = context.getDrawable(iIntValue);
            if (drawable2 instanceof GradientDrawable) {
                GradientDrawable gradientDrawable = (GradientDrawable) drawable2;
                Object objCallAppStaticR = callAppStaticR(THEME, "getColorByConfig", str, -1, Integer.valueOf(i));
                boolean z2 = objCallAppStaticR instanceof Number;
                if (z2) {
                    gradientDrawable.setColor(((Number) objCallAppStaticR).intValue());
                }
                float fCandidateCornerRadius = candidateCornerRadius();
                gradientDrawable.setCornerRadius(context.getResources().getDisplayMetrics().density * fCandidateCornerRadius);
                decision.set(gradientDrawable);
                int iIntValue2 = z2 ? ((Number) objCallAppStaticR).intValue() : -1;
                if (iIntValue2 != -1 && iIntValue2 != i) {
                    z = true;
                }
                if ((z || fCandidateCornerRadius != 6.0f) && firstTimeFor(str)) {
                    Log.i(TAG, "[candidate_item.bg] " + str + " 色 0x" + Integer.toHexString(iIntValue2) + " 圆角 " + fCandidateCornerRadius + "dp（×density=" + (fCandidateCornerRadius * context.getResources().getDisplayMetrics().density) + "）");
                }
            }
        }
    }

    static /* synthetic */ void lambda$installCandidateItemTextColorHook$0(Object[] objArr) throws Throwable {
        if ((objArr[IVRBG_ORIGINAL] instanceof TextView) && (objArr[IVRBG_CLEAR] instanceof Number)) {
            TextView textView = (TextView) objArr[IVRBG_ORIGINAL];
            String str = ((Number) objArr[IVRBG_CLEAR]).intValue() == IVRBG_CLEAR ? "candidate_item_text_highlighted" : "candidate_item_text_normal";
            int currentTextColor = textView.getCurrentTextColor();
            Object objCallAppStaticR = callAppStaticR(THEME, "getColorByConfig", str, Integer.valueOf(currentTextColor), Integer.valueOf(currentTextColor));
            if (objCallAppStaticR instanceof Number) {
                int iIntValue = ((Number) objCallAppStaticR).intValue();
                textView.setTextColor(iIntValue);
                if (iIntValue == currentTextColor || !firstTimeFor(str)) {
                    return;
                }
                Log.i(TAG, "[candidate_item.text] " + str + " 覆盖为 0x" + Integer.toHexString(iIntValue) + "（原 0x" + Integer.toHexString(currentTextColor) + "）");
            }
        }
    }

    static /* synthetic */ void lambda$installCcpcToolbarInitHook$0(Object[] objArr) throws Throwable {
        if (objArr[IVRBG_ORIGINAL] instanceof View) {
            View view = (View) objArr[IVRBG_ORIGINAL];
            Object objCallAppInstanceR = callAppInstanceR(view, "findViewById", Integer.valueOf(Resolved.RES_CCPC_CLOSE));
            if (objCallAppInstanceR instanceof ImageView) {
                callAppStaticR(THEME, "applyLogo", objCallAppInstanceR);
            }
            Object objCallAppInstanceR2 = callAppInstanceR(view, "findViewById", Integer.valueOf(Resolved.RES_CCPC_TOOLBAR));
            if (objCallAppInstanceR2 instanceof RelativeLayout) {
                RelativeLayout relativeLayout = (RelativeLayout) objCallAppInstanceR2;
                TextView textView = new TextView(view.getContext());
                textView.setText("🔍");
                try {
                    textView.setOnClickListener((View.OnClickListener) Class.forName("swipe.ClipboardSearchButton").getDeclaredConstructor(objArr[IVRBG_CLEAR].getClass()).newInstance(objArr[IVRBG_CLEAR]));
                    RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
                    layoutParams.addRule(11);
                    layoutParams.addRule(15);
                    float f = view.getResources().getDisplayMetrics().density;
                    layoutParams.setMargins(IVRBG_ORIGINAL, IVRBG_ORIGINAL, IVRBG_ORIGINAL, IVRBG_ORIGINAL);
                    relativeLayout.addView(textView, layoutParams);
                    watchSearchVisibility(relativeLayout, textView);
                } catch (Throwable th) {
                    Log.e(TAG, "[ccpc] 建搜索按钮失败（跳过）", th);
                    return;
                }
            }
            applyCcpcButtonTint(view);
            hideSelectButtons(view);
            Log.i(TAG, "[ccpc] LOGO / 搜索按钮 / 工具栏背景已处理");
        }
    }

    static /* synthetic */ void lambda$installClipboardItemTruncateHook$0(Object[] objArr) throws Throwable {
        TextView textView;
        CharSequence text;
        Object appFieldResolved = getAppFieldResolved(Resolved.CLIP_ITEM_TEXT_FIELD, objArr[IVRBG_ORIGINAL]);
        if ((appFieldResolved instanceof TextView) && (text = (textView = (TextView) appFieldResolved).getText()) != null && text.length() > 500) {
            textView.setText(((Object) text.subSequence(IVRBG_ORIGINAL, 500)) + "...");
            Log.i(TAG, "[clip_item] 显示截断到 500 字（原 " + text.length() + "）");
        }
    }

    static /* synthetic */ void lambda$installClipboardLongTextFixHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (objArr[IVRBG_CLEAR] instanceof String) {
            String str = (String) objArr[IVRBG_CLEAR];
            if (str.length() <= 2000 || str.indexOf(46) >= 0) {
                return;
            }
            Log.i(TAG, "[clip_fix] 跳过 p() 的 URL 正则（长且无点号），len=" + str.length());
            decision.set(null);
        }
    }

    static /* synthetic */ void lambda$installCommonPhraseItemClickHook$0(Object[] objArr) throws Throwable {
        Object appFieldResolved = getAppFieldResolved(Resolved.CP_ITEM_CLICK_HOLDER_FIELD, objArr[IVRBG_ORIGINAL]);
        Object appFieldResolved2 = getAppFieldResolved(Resolved.CP_ITEM_CLICK_ADAPTER_FIELD, objArr[IVRBG_ORIGINAL]);
        if (appFieldResolved == null || appFieldResolved2 == null || !"com.bytedance.android.input.keyboard.commonphrase.CommonPhraseItemAdapter$ItemHolder".equals(appFieldResolved.getClass().getName())) {
            return;
        }
        callAppStaticR(THEME, "moveCommonPhraseToTop", appFieldResolved, appFieldResolved2);
        callAppStaticR(THEME, "closeCommonPhrasePanel", appFieldResolved2);
        Log.i(TAG, "[common_phrase.item_click] 置顶 + 关面板");
    }

    static /* synthetic */ void lambda$installCreateTypeFaceHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (objArr[IVRBG_ORIGINAL] instanceof String) {
            String str = (String) objArr[IVRBG_ORIGINAL];
            if (str.endsWith(".ttf") || str.equalsIgnoreCase("oimeui2023") || str.equalsIgnoreCase("oimeui2025") || !"true".equals(callAppStaticR(SWIPE_MANAGER, "getConfigValue", "use_system_font"))) {
                return;
            }
            Log.i(TAG, "[system_font] 走系统字体: " + str);
            decision.set(Typeface.create(str, IVRBG_ORIGINAL));
        }
    }

    static /* synthetic */ void lambda$installDeleteSurroundingHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR("swipe.ClipboardSearch", "searchDelete"))) {
            Log.i(TAG, "[deleteSurrounding] 搜索模式：吃掉这次删除，跳过原方法");
            decision.set(Boolean.TRUE);
        }
    }

    static /* synthetic */ void lambda$installEmojiLayoutRefreshBgHook$0(Object[] objArr, Decision decision) throws Throwable {
        Object appFieldResolved;
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled")) && (appFieldResolved = getAppFieldResolved("com.bytedance.android.input.keyboard.emoji.EmojiLayout#e", objArr[IVRBG_ORIGINAL])) != null) {
            Object objCallAppInstanceR = callAppInstanceR(appFieldResolved, "getRoot", new Object[IVRBG_ORIGINAL]);
            if (objCallAppInstanceR instanceof View) {
                ((View) objCallAppInstanceR).setBackground(null);
                Log.i(TAG, "[emoji] blur 开：已清掉表情面板背景");
            }
            decision.set(null);
        }
    }

    static /* synthetic */ void lambda$installEmojiSendButtonHook$0(Object[] objArr) throws Throwable {
        Object obj = objArr[IVRBG_ORIGINAL];
        if (obj instanceof View) {
            View view = (View) callAppInstanceR(obj, "findViewById", Integer.valueOf(Resolved.RES_EMOJI_BTN_SEND));
            if (view instanceof TextView) {
                ((TextView) view).setTextColor(ThemeManager.getEmojiSendTextColor());
            }
        }
    }

    static /* synthetic */ void lambda$installEmojiToolbarIconsHook$0(Object[] objArr) throws Throwable {
        Object objCallAppStaticR = callAppStaticR(THEME, "getToolbarIconBgColor");
        if ((objCallAppStaticR instanceof Number) && (objArr[IVRBG_ORIGINAL] instanceof View)) {
            View view = (View) objArr[IVRBG_ORIGINAL];
            ColorStateList colorStateListValueOf = ColorStateList.valueOf(((Number) objCallAppStaticR).intValue());
            View view2 = (View) callAppInstanceR(view, "findViewById", Integer.valueOf(Resolved.RES_EMOJI_BTN_CLOSE));
            if (view2 != null) {
                view2.setBackgroundResource(Resolved.RES_EMOJI_BTN_LIGHT_BG);
                view2.setBackgroundTintList(colorStateListValueOf);
            }
            View view3 = (View) callAppInstanceR(view, "findViewById", Integer.valueOf(Resolved.RES_EMOJI_BTN_BACKSPACE));
            if (view3 != null) {
                view3.setBackgroundResource(Resolved.RES_EMOJI_BTN_BACKSPACE_BG);
                view3.setBackgroundTintList(colorStateListValueOf);
            }
            tintEmojiBottomRow(view);
            Log.i(TAG, "[emoji.toolbar_icons] 关闭/退格键背景已贴 toolbar_icon_bg 色");
        }
    }

    static /* synthetic */ void lambda$installHandwriteTextKeyFontHook$0(Object[] objArr) throws Throwable {
        if (objArr[IVRBG_ORIGINAL] instanceof View) {
            Object objCallAppStaticR = callAppStaticR(SWIPE_MANAGER, "getPinyinTypeface");
            if (objCallAppStaticR instanceof Typeface) {
                View viewFindViewById = ((View) objArr[IVRBG_ORIGINAL]).findViewById(Resolved.RES_KEYBOARD_TEXT);
                if (viewFindViewById instanceof TextView) {
                    ((TextView) viewFindViewById).setTypeface((Typeface) objCallAppStaticR);
                }
            }
        }
    }

    static /* synthetic */ void lambda$installHandwritingLookupClearBgHook$0(Object[] objArr) throws Throwable {
        clearHandwritingLookupBg(objArr[IVRBG_ORIGINAL]);
    }

    static /* synthetic */ void lambda$installHandwritingLookupClearBgHook$1(Object[] objArr) throws Throwable {
        clearHandwritingLookupBg(objArr[IVRBG_ORIGINAL]);
    }

    static /* synthetic */ void lambda$installImeNavBarTransparencyHook$0(Object[] objArr) throws Throwable {
        callAppStatic("swipe.BlurEffectManager", "applyNavigationBarTransparency");
        if (firstTimeFor("nav_bar")) {
            Log.i(TAG, "[nav_bar] 设完导航栏颜色后重新贴透明");
        }
    }

    static /* synthetic */ void lambda$installImeOnConfigurationChangedHook$0(Object[] objArr) throws Throwable {
        if (objArr[IVRBG_ORIGINAL] instanceof Context) {
            boolean z = ((Context) objArr[IVRBG_ORIGINAL]).getResources().getConfiguration().orientation == IVRBG_WALLPAPER;
            Object objCallAppInstanceR = callAppInstanceR(callAppInstanceR(objArr[IVRBG_ORIGINAL], "getWindow", new Object[IVRBG_ORIGINAL]), "getWindow", new Object[IVRBG_ORIGINAL]);
            if (objCallAppInstanceR == null) {
                return;
            }
            boolean zEquals = Boolean.TRUE.equals(callAppStaticR(KEYBOARD_JNI, "isFloatingMode"));
            int i = (z && zEquals) ? -1 : -2;
            callAppInstanceR(objCallAppInstanceR, "setLayout", -1, Integer.valueOf(i));
            Log.i(TAG, "[on_config_changed] " + (z ? "landscape" : "portrait") + " floating=" + zEquals + " → setLayout(-1," + i + ")");
        }
    }

    static /* synthetic */ void lambda$installImeOnConfigureWindowHook$0(Object[] objArr, Decision decision) throws Throwable {
        Object objCallAppInstanceR = callAppInstanceR(callAppInstanceR(objArr[IVRBG_ORIGINAL], "getWindow", new Object[IVRBG_ORIGINAL]), "getWindow", new Object[IVRBG_ORIGINAL]);
        if (objCallAppInstanceR == null) {
            decision.set(null);
            return;
        }
        if (callAppInstanceR(callAppInstanceR(objCallAppInstanceR, "getDecorView", new Object[IVRBG_ORIGINAL]), "getParent", new Object[IVRBG_ORIGINAL]) == null) {
            decision.set(null);
            return;
        }
        Object objCallAppInstanceR2 = callAppInstanceR(objCallAppInstanceR, "getAttributes", new Object[IVRBG_ORIGINAL]);
        if (!((objCallAppInstanceR2 instanceof WindowManager.LayoutParams) && ((WindowManager.LayoutParams) objCallAppInstanceR2).height == -1)) {
            boolean z = ((Context) objArr[IVRBG_ORIGINAL]).getResources().getConfiguration().orientation == IVRBG_WALLPAPER;
            boolean zEquals = Boolean.TRUE.equals(callAppStaticR(KEYBOARD_JNI, "isFloatingMode"));
            int i = (z && zEquals) ? -1 : -2;
            callAppInstanceR(objCallAppInstanceR, "setLayout", -1, Integer.valueOf(i));
            Log.i(TAG, "[on_configure_window] " + (z ? "landscape" : "portrait") + " floating=" + zEquals + " → setLayout(-1," + i + ")");
        }
        decision.set(null);
    }

    static /* synthetic */ void lambda$installImeOnKeyDownHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR("swipe.ClipboardSearch", "handleSearchKey", objArr[IVRBG_CLEAR], objArr[IVRBG_WALLPAPER]))) {
            Log.i(TAG, "[on_key_down] 剪贴板搜索模式：吃掉按键 keyCode=" + objArr[IVRBG_CLEAR]);
            decision.set(Boolean.TRUE);
        }
    }

    static /* synthetic */ void lambda$installImeOnStartInputViewTailHook$0(Object[] objArr) throws Throwable {
        Object appFieldResolved;
        PanelManager.reconcilePosted("osiv_tail");
        PanelManager.searchMode = false;
        PanelManager.phraseEditMode = false;
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "applySkinColorOverridesIfNeeded"))) {
            Object appStaticFieldResolved = getAppStaticFieldResolved(Resolved.IAPPGLOBALS_INSTANCE_FIELD);
            Object objCallAppStaticR = callAppStaticR(KEYBOARD_JNI, "getKeyboardJni");
            if (appStaticFieldResolved != null && objCallAppStaticR != null) {
                Object objCallAppInstanceResolved = callAppInstanceResolved(Resolved.IAPPGLOBALS_CONF, appStaticFieldResolved, new Object[IVRBG_ORIGINAL]);
                callAppInstanceR(objCallAppStaticR, "updateColorSchemeConf", callAppStaticR(SWIPE_MANAGER, "monetRestyleToggle", objCallAppInstanceResolved));
                callAppInstanceR(objCallAppStaticR, "updateColorSchemeConf", callAppInstanceResolved(Resolved.IAPPGLOBALS_CONF, appStaticFieldResolved, new Object[IVRBG_ORIGINAL]));
                Log.i(TAG, "[on_start_input_view.restyle] 皮肤色有变化 → 重推 + 来回切方案 conf=" + objCallAppInstanceResolved);
            }
        }
        callAppStaticR(THEME, "setClipboardCandidateVisible", callAppStaticR(THEME, "hasClipboardCandidate"));
        if (Boolean.TRUE.equals(getAppStaticField(THEME, "isMainMenuOpen"))) {
            Log.i(TAG, "[on_start_input_view_tail] → menu=true：清标志 + 恢复键盘");
            setAppStaticField(THEME, "isMainMenuOpen", Boolean.FALSE);
            restoreUiState("osiv_tail");
        }
        if (Boolean.TRUE.equals(callAppInstanceR(callAppStaticR(KEYBOARD_JNI, "getKeyboardJni"), "isHandwritingLookupActive", new Object[IVRBG_ORIGINAL])) && (appFieldResolved = getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD))) != null) {
            Log.i(TAG, "[on_start_input_view_tail] 手写找字激活 → 关面板回主键盘");
            logVisibleChildren(appFieldResolved);
            callAppInstanceResolved("com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K", appFieldResolved, Boolean.FALSE);
        }
    }

    static /* synthetic */ void lambda$installImeOnViewClickedFixStaleHook$0(Object[] objArr, Decision decision) throws Throwable {
        Object appFieldResolved;
        Object appStaticField = getAppStaticField(THEME, "wordSegToolbar");
        boolean zEquals = Boolean.TRUE.equals(getAppStaticField(THEME, "wordSegActive"));
        if (appStaticField != null || zEquals) {
            Object appStaticFieldResolved = getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD);
            if (appStaticFieldResolved != null && (appFieldResolved = getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, appStaticFieldResolved)) != null) {
                Object appFieldResolved2 = getAppFieldResolved(Resolved.IVR_LOOKUP_BOARD_FIELD, appFieldResolved);
                if ((appFieldResolved2 instanceof View) && ((View) appFieldResolved2).getVisibility() == 0) {
                    return;
                }
            }
            if (appStaticField instanceof View) {
                ((View) appStaticField).setVisibility(IVRBG_ORIGINAL);
            }
            if (!Boolean.TRUE.equals(callAppStaticR(THEME, "hasClipboardCandidate"))) {
                callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.TRUE);
            }
            restoreUiState("ovc_fix_stale");
            Log.i(TAG, "[on_view_clicked] 修掉 wordSegToolbar 残留（面板已不在）");
        }
    }

    static /* synthetic */ void lambda$installImeOnViewClickedFixStaleHook$1(Object[] objArr) throws Throwable {
        if (!Boolean.TRUE.equals(objArr[IVRBG_CLEAR]) && Boolean.TRUE.equals(callAppInstanceR(objArr[IVRBG_ORIGINAL], "isInputViewShown", new Object[IVRBG_ORIGINAL]))) {
            if (Boolean.TRUE.equals(getAppStaticField(THEME, "isMainMenuOpen"))) {
                setAppStaticField(THEME, "isMainMenuOpen", Boolean.FALSE);
                restoreUiState("ovc_restore");
            }
            Object appFieldResolved = getAppFieldResolved(Resolved.IVR_LOOKUP_BOARD_FIELD, getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD)));
            if (appFieldResolved != null) {
                callAppInstanceR(getAppFieldResolved(Resolved.HWLOOKUP_BACK_LISTENER_FIELD, appFieldResolved), "invoke", new Object[IVRBG_ORIGINAL]);
            }
        }
    }

    static /* synthetic */ void lambda$installInputViewHideTopBorderHook$0(Object[] objArr, Decision decision) throws Throwable {
        if ("true".equals(callAppStaticR(SWIPE_MANAGER, "getConfigValue", "hide_top_border"))) {
            Object appFieldResolved = getAppFieldResolved(Resolved.INPUT_VIEW_TOP_BORDER_FIELD, objArr[IVRBG_ORIGINAL]);
            if (appFieldResolved instanceof View) {
                View view = (View) appFieldResolved;
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                if (layoutParams != null) {
                    layoutParams.height = IVRBG_ORIGINAL;
                    view.setLayoutParams(layoutParams);
                }
                Log.i(TAG, "[hide_top_border] 顶栏高度置 0（跳过原 setVisibility）");
                decision.set(null);
            }
        }
    }

    static /* synthetic */ void lambda$installInputViewRootAttachBgHook$0(Object[] objArr) throws Throwable {
        if (!Boolean.TRUE.equals(objArr[IVRBG_CLEAR]) && Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
            Object appField = getAppField(objArr[IVRBG_ORIGINAL], "E");
            if (appField instanceof View) {
                ((View) appField).setBackgroundColor(IVRBG_ORIGINAL);
                Log.i(TAG, "[attach_bg] blur 开 → 清掉 InputViewRoot.E 背景色");
            }
        }
    }

    static /* synthetic */ void lambda$installIvrAsrLongPressHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(objArr[IVRBG_CLEAR])) {
            Object appFieldResolved = getAppFieldResolved(Resolved.IVR_HANDWRITE_LOOKUP_FLAG_FIELD, objArr[IVRBG_ORIGINAL]);
            boolean zEquals = Boolean.TRUE.equals(appFieldResolved);
            if (!zEquals) {
                zEquals = Boolean.TRUE.equals(callAppInstanceR(callAppStaticR(KEYBOARD_JNI, "getKeyboardJni"), "isHandwritingLookupActive", new Object[IVRBG_ORIGINAL]));
            }
            if (zEquals) {
                callAppInstanceResolved("com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K", objArr[IVRBG_ORIGINAL], Boolean.FALSE);
                Log.i(TAG, "[asr_long_press] 手写找字面板在显示 → 先关掉（W0=" + appFieldResolved + "）");
            }
        }
    }

    static /* synthetic */ void lambda$installIvrEmojiShowHook$0(Object[] objArr, Decision decision) throws Throwable {
        calibrateWordSegFlags("emoji.a2");
        PanelManager.reconcilePosted("emoji.a2");
        if (!Boolean.TRUE.equals(objArr[IVRBG_CLEAR]) && (objArr[IVRBG_ORIGINAL] instanceof View)) {
            ((View) objArr[IVRBG_ORIGINAL]).post(new Runnable() { // from class: swipe.LSHook.129
                @Override // java.lang.Runnable
                public final void run() {
                    LSHook.closeLookupIfOverlappingKeyboard();
                }
            });
        }
        if (Boolean.TRUE.equals(objArr[IVRBG_CLEAR]) && (objArr[IVRBG_ORIGINAL] instanceof View)) {
            try {
                ((View) objArr[IVRBG_ORIGINAL]).post((Runnable) Class.forName("swipe.DelayedHideToolbar").getDeclaredConstructor(new Class[IVRBG_ORIGINAL]).newInstance(new Object[IVRBG_ORIGINAL]));
            } catch (Throwable th) {
                Log.e(TAG, "[emoji_show] post DelayedHideToolbar 失败", th);
            }
        }
    }

    static /* synthetic */ void lambda$installIvrRefreshImageBgHook$0(Object[] objArr) throws Throwable {
        if (Boolean.TRUE.equals(callAppInstanceResolved(Resolved.IVR_HALF_SCREEN, objArr[IVRBG_ORIGINAL], new Object[IVRBG_ORIGINAL]))) {
            return;
        }
        Object appFieldResolved = getAppFieldResolved(Resolved.IVR_IMAGE_BG_VIEW_FIELD, objArr[IVRBG_ORIGINAL]);
        if (appFieldResolved instanceof ImageView) {
            ImageView imageView = (ImageView) appFieldResolved;
            if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
                imageView.setImageDrawable(null);
            } else {
                imageView.setImageDrawable(imageView.getContext().getDrawable(Resolved.RES_SPEECH_LONG_PRESS_BG));
            }
        }
    }

    static /* synthetic */ void lambda$installIvrSetImageBgHook$0(Object[] objArr, Decision decision) throws Throwable {
        IvrBgState ivrBgState = new IvrBgState();
        IVRBG_STATES.push(ivrBgState);
        if (objArr[IVRBG_ORIGINAL] instanceof View) {
            Object obj = objArr[IVRBG_ORIGINAL];
            Object appFieldResolved = getAppFieldResolved(Resolved.IVR_IMAGE_BG_VIEW_FIELD, obj);
            if (appFieldResolved instanceof ImageView) {
                Object appFieldResolved2 = getAppFieldResolved(Resolved.IVR_ASR_LONG_PRESS_VIEW_FIELD, obj);
                if ((appFieldResolved2 instanceof View) && ((View) appFieldResolved2).getVisibility() == 0) {
                    return;
                }
                ivrBgState.view = (ImageView) appFieldResolved;
                boolean zEquals = Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"));
                boolean zEquals2 = "true".equals(callAppStaticR(SWIPE_MANAGER, "getConfigValue", CFG_CUSTOM_KEYBOARD_BG));
                if (zEquals && !zEquals2) {
                    ivrBgState.mode = IVRBG_CLEAR;
                    setAppFieldResolved(Resolved.IVR_IMAGE_BG_VIEW_FIELD, obj, null);
                    ivrBgState.fieldNulled = true;
                    return;
                }
                if (zEquals2) {
                    Object objCallAppStaticR = callAppStaticR(SWIPE_MANAGER, "getWallpaperVideoPath");
                    if (objCallAppStaticR instanceof String) {
                        ivrBgState.mode = IVRBG_VIDEO;
                        ivrBgState.videoPath = (String) objCallAppStaticR;
                        setAppFieldResolved(Resolved.IVR_IMAGE_BG_VIEW_FIELD, obj, null);
                        ivrBgState.fieldNulled = true;
                        return;
                    }
                    Drawable drawableLoadWallpaperOrNull = loadWallpaperOrNull();
                    if (drawableLoadWallpaperOrNull == null) {
                        return;
                    }
                    ivrBgState.mode = IVRBG_WALLPAPER;
                    ivrBgState.wallpaper = drawableLoadWallpaperOrNull;
                    setAppFieldResolved(Resolved.IVR_IMAGE_BG_VIEW_FIELD, obj, null);
                    ivrBgState.fieldNulled = true;
                }
            }
        }
    }

    static /* synthetic */ void lambda$installIvrSetImageBgHook$1(Object[] objArr) throws Throwable {
        IvrBgState ivrBgStatePop = IVRBG_STATES.isEmpty() ? null : IVRBG_STATES.pop();
        if (ivrBgStatePop == null || ivrBgStatePop.view == null) {
            return;
        }
        if (ivrBgStatePop.fieldNulled && (objArr[IVRBG_ORIGINAL] instanceof View)) {
            setAppFieldResolved(Resolved.IVR_IMAGE_BG_VIEW_FIELD, objArr[IVRBG_ORIGINAL], ivrBgStatePop.view);
        }
        if (ivrBgStatePop.mode == 0) {
            applyWallpaperVideo(ivrBgStatePop.view, null);
            return;
        }
        if (ivrBgStatePop.mode == IVRBG_CLEAR) {
            applyWallpaperVideo(ivrBgStatePop.view, null);
            ivrBgStatePop.view.setBackgroundColor(IVRBG_ORIGINAL);
            ivrBgStatePop.view.setImageDrawable(null);
            Log.i(TAG, "[ivr.set_image_bg] blur 开 + 静态关：图片背景已清掉");
            return;
        }
        if (ivrBgStatePop.mode != IVRBG_WALLPAPER || ivrBgStatePop.wallpaper == null) {
            if (ivrBgStatePop.mode != IVRBG_VIDEO || ivrBgStatePop.videoPath == null) {
                return;
            }
            ivrBgStatePop.view.setBackgroundColor(IVRBG_ORIGINAL);
            ivrBgStatePop.view.setImageDrawable(null);
            applyWallpaperVideo(ivrBgStatePop.view, ivrBgStatePop.videoPath);
            return;
        }
        applyWallpaperVideo(ivrBgStatePop.view, null);
        ivrBgStatePop.view.setImageDrawable(ivrBgStatePop.wallpaper);
        if (ivrBgStatePop.wallpaper instanceof AnimatedImageDrawable) {
            AnimatedImageDrawable animatedImageDrawable = (AnimatedImageDrawable) ivrBgStatePop.wallpaper;
            animatedImageDrawable.setRepeatCount(-1);
            animatedImageDrawable.start();
        }
        ivrBgStatePop.view.setScaleType(ImageView.ScaleType.CENTER_CROP);
        Log.i(TAG, "[ivr.set_image_bg] 静态壁纸已贴上（centerCrop）");
    }

    static /* synthetic */ void lambda$installIvrToolboxItemHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (objArr[IVRBG_CLEAR] instanceof Enum) {
            int iOrdinal = ((Enum) objArr[IVRBG_CLEAR]).ordinal();
            String strTbActionName = tbActionName(objArr[IVRBG_CLEAR]);
            if (strTbActionName == null) {
                return;
            }
            if (!TB_KEEP_MENU_FLAG.contains(strTbActionName)) {
                setAppStaticField(THEME, "isMainMenuOpen", Boolean.FALSE);
                if ("CUSTOMIZE_TOOLBAR".equals(strTbActionName)) {
                    setAppStaticField(THEME, "isHandwriteBeforeMenu", Boolean.FALSE);
                }
            }
            Log.i(TAG, "[toolbox_item] before " + strTbActionName + "(ord=" + iOrdinal + ")");
        }
    }

    static /* synthetic */ void lambda$installIvrToolboxItemHook$1(Object[] objArr) throws Throwable {
        if (objArr[IVRBG_CLEAR] instanceof Enum) {
            int iOrdinal = ((Enum) objArr[IVRBG_CLEAR]).ordinal();
            String strTbActionName = tbActionName(objArr[IVRBG_CLEAR]);
            if (strTbActionName == null) {
                return;
            }
            if ("HANDWRITING_LOOKUP".equals(strTbActionName)) {
                hideView(getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, objArr[IVRBG_ORIGINAL]));
                callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.FALSE);
            }
            if ("CUSTOMIZE_TOOLBAR".equals(strTbActionName)) {
                hideView(getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, objArr[IVRBG_ORIGINAL]));
                hideView(getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, objArr[IVRBG_ORIGINAL]));
            } else if (TB_HIDE_HW_ONLY.contains(strTbActionName)) {
                hideView(getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, objArr[IVRBG_ORIGINAL]));
            }
            Log.i(TAG, "[toolbox_item] after " + strTbActionName + "(ord=" + iOrdinal + ")");
            logVisibleChildren(objArr[IVRBG_ORIGINAL]);
        }
    }

    static /* synthetic */ void lambda$installIvrToolboxShowHideHook$0(Object[] objArr) throws Throwable {
        PanelManager.reconcilePosted("toolbox_show");
        if (getAppFieldResolved(Resolved.IVR_TOOLBOX_VIEW_FIELD, objArr[IVRBG_ORIGINAL]) == null) {
            return;
        }
        if (!Boolean.TRUE.equals(objArr[IVRBG_WALLPAPER])) {
            if (Boolean.TRUE.equals(getAppStaticField(THEME, "isMainMenuOpen"))) {
                restoreToolboxUi("toolbox_hide", objArr[IVRBG_ORIGINAL]);
                return;
            } else {
                Log.i(TAG, "[toolbox_show] → menu=false：跳过恢复键盘");
                restoreHandwriteBeforeMenu(objArr[IVRBG_ORIGINAL]);
                return;
            }
        }
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
            Object appFieldResolved = getAppFieldResolved(Resolved.IVR_TOOLBOX_VIEW_FIELD, objArr[IVRBG_ORIGINAL]);
            if (appFieldResolved instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) appFieldResolved;
                if (viewGroup.getChildCount() > 0) {
                    setBackgroundNull(viewGroup.getChildAt(IVRBG_ORIGINAL));
                }
                setBackgroundNull(viewGroup.findViewById(Resolved.RES_TOOLBOX_HEADER_CONTAINER));
                setBackgroundNull(viewGroup.findViewById(Resolved.RES_TOOLBOX_CONTENT_CONTAINER));
            }
        }
        setAppStaticField(THEME, "isMainMenuOpen", Boolean.TRUE);
        if (getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, objArr[IVRBG_ORIGINAL]) instanceof View) {
            callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.FALSE);
        }
        PanelManager.only(PanelManager.TOOLBOX, "toolbox_show");
    }

    static /* synthetic */ void lambda$installKeyboardViewClipHooks$0(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(invokeStatic(M_JELLY_SHOULD_SKIP_CLIP, "swipe.JellyHelper", "shouldSkipClip", objArr[IVRBG_CLEAR], objArr[IVRBG_WALLPAPER], objArr[IVRBG_VIDEO], objArr[4]))) {
            Object appField = getAppField(objArr[IVRBG_ORIGINAL], "mCurrentCanvas");
            if (appField instanceof Canvas) {
                ((Canvas) appField).save();
            }
            decision.set(null);
        }
    }

    static /* synthetic */ void lambda$installKeyboardViewClipHooks$1(Object[] objArr, Decision decision) throws Throwable {
        Object[] objArrPrepareSwipeSymbol;
        if (objArr[IVRBG_CLEAR] == null || objArr[8] == null || (objArrPrepareSwipeSymbol = prepareSwipeSymbol(objArr[IVRBG_ORIGINAL], objArr[IVRBG_CLEAR], objArr[8], objArr[IVRBG_VIDEO])) == null || objArrPrepareSwipeSymbol.length < IVRBG_WALLPAPER) {
            return;
        }
        objArr[IVRBG_CLEAR] = objArrPrepareSwipeSymbol[IVRBG_ORIGINAL];
        objArr[IVRBG_VIDEO] = objArrPrepareSwipeSymbol[IVRBG_CLEAR];
    }

    static /* synthetic */ void lambda$installKeyboardViewClipHooks$2(Object[] objArr, Decision decision) throws Throwable {
        callAppStatic(THEME, "resetKeyRects");
        callAppStatic("swipe.NativeManager", "notifyKeyboardRebuilt");
    }

    static /* synthetic */ void lambda$installKeyboardViewClipHooks$3(Object[] objArr, Decision decision) throws Throwable {
        try {
            if (objArr[IVRBG_ORIGINAL] instanceof View) {
                int[] iArr = new int[IVRBG_WALLPAPER];
                ((View) objArr[IVRBG_ORIGINAL]).getLocationOnScreen(iArr);
                if (iArr[IVRBG_ORIGINAL] == sLastViewX && iArr[IVRBG_CLEAR] == sLastViewY) {
                    return;
                }
                Log.i(TAG, "[space_longpress] 悬浮窗位移 viewLoc=(" + iArr[IVRBG_ORIGINAL] + "," + iArr[IVRBG_CLEAR] + ") → notifyKeyboardRebuilt");
                callAppStatic("swipe.NativeManager", "notifyKeyboardRebuilt");
                sLastViewX = iArr[IVRBG_ORIGINAL];
                sLastViewY = iArr[IVRBG_CLEAR];
            }
        } catch (Throwable th) {
        }
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$0(Object[] objArr, Decision decision) throws Throwable {
        jellyStartRect(objArr[IVRBG_VIDEO]);
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$10(Object[] objArr, Decision decision) throws Throwable {
        jellyStart(objArr, IVRBG_CLEAR, IVRBG_WALLPAPER, IVRBG_VIDEO, 4);
        cornerRadius4(objArr, 5);
        ThemeManager.recordDrawRect(objArr[IVRBG_CLEAR], objArr[IVRBG_WALLPAPER], objArr[IVRBG_VIDEO], objArr[4]);
        Key3DEffect.drawKeyBackdrop(objArr[IVRBG_ORIGINAL], objArr[IVRBG_CLEAR], objArr[IVRBG_WALLPAPER], objArr[IVRBG_VIDEO], objArr[4], ((Number) objArr[5]).floatValue());
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$11(Object[] objArr) throws Throwable {
        Key3DEffect.drawKeyStroke(objArr[IVRBG_ORIGINAL], objArr[IVRBG_CLEAR], objArr[IVRBG_WALLPAPER], objArr[IVRBG_VIDEO], objArr[4], ((Number) objArr[5]).floatValue());
        jellyEnd();
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$12(Object[] objArr, Decision decision) throws Throwable {
        jellyStart(objArr, IVRBG_CLEAR, IVRBG_WALLPAPER, IVRBG_VIDEO, 4);
        cornerRadiusFill4(objArr);
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$14(Object[] objArr, Decision decision) throws Throwable {
        jellyStart(objArr, IVRBG_CLEAR, IVRBG_WALLPAPER, IVRBG_VIDEO, 4);
        cornerRadiusFill1(objArr);
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$2(Object[] objArr, Decision decision) throws Throwable {
        jellyStartRect(objArr[11]);
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$4(Object[] objArr, Decision decision) throws Throwable {
        ThemeManager.recordBorderRect(objArr[IVRBG_CLEAR], objArr[IVRBG_WALLPAPER], objArr[IVRBG_VIDEO], objArr[4]);
        if (Key3DEffect.isEnabled()) {
            decision.set(null);
        }
        jellyStart(objArr, IVRBG_CLEAR, IVRBG_WALLPAPER, IVRBG_VIDEO, 4);
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$6(Object[] objArr, Decision decision) throws Throwable {
        jellyStart(objArr, IVRBG_CLEAR, IVRBG_WALLPAPER, IVRBG_VIDEO, 4);
        cornerRadius4(objArr, 5);
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$8(Object[] objArr, Decision decision) throws Throwable {
        jellyStartRect(objArr[9]);
    }

    static /* synthetic */ void lambda$installKeyboardViewDrawHooks$9(Object[] objArr) throws Throwable {
        drawSwipeLabel(objArr[IVRBG_ORIGINAL], objArr[IVRBG_CLEAR], objArr[9]);
        jellyEnd();
    }

    static /* synthetic */ void lambda$installMiscHooks$0(Object[] objArr) throws Throwable {
        Object appFieldResolved;
        if (PanelManager.interesting()) {
            PanelManager.reconcilePosted("ovc_sel");
        }
        if (Boolean.TRUE.equals(callAppInstanceR(callAppStaticR(KEYBOARD_JNI, "getKeyboardJni"), "isHandwritingLookupActive", new Object[IVRBG_ORIGINAL]))) {
            Object objCallAppStaticResolved = callAppStaticResolved(Resolved.HW_LOOKUP_INPUT_TEXT, new Object[IVRBG_ORIGINAL]);
            if (!(objCallAppStaticResolved instanceof CharSequence) || ((CharSequence) objCallAppStaticResolved).length() > 0 || (appFieldResolved = getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD))) == null) {
                return;
            }
            callAppInstanceResolved("com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K", appFieldResolved, Boolean.FALSE);
        }
    }

    static /* synthetic */ void lambda$installMiscHooks$1(Object[] objArr) throws Throwable {
        callAppStaticR(THEME, "setClipboardCandidateVisible", callAppStaticR(THEME, "hasClipboardCandidate"));
        PanelManager.reconcilePosted("window_shown");
    }

    static /* synthetic */ void lambda$installMiscHooks$2(Object[] objArr) throws Throwable {
        callAppStaticR(THEME, "setClipboardCandidateVisible", Boolean.FALSE);
    }

    static /* synthetic */ void lambda$installMiscHooks$3(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(objArr[IVRBG_CLEAR])) {
            clearCandidateBarBg(objArr[IVRBG_ORIGINAL]);
            calibrateWordSegFlags("cb.guard");
            PanelManager.reconcilePosted("cb.guard");
            boolean zEquals = Boolean.TRUE.equals(callAppStaticR(THEME, "hasClipboardCandidate"));
            if (!zEquals) {
                zEquals = getAppStaticField(THEME, "wordSegToolbar") != null;
            }
            if (!zEquals) {
                Object appFieldResolved = getAppFieldResolved(Resolved.IVR_CLIPBOARD_PHRASE_FIELD, objArr[IVRBG_ORIGINAL]);
                zEquals = (appFieldResolved instanceof View) && ((View) appFieldResolved).getVisibility() == 0 && !PanelManager.candidateBarNeeded();
            }
            if (!zEquals) {
                Object appFieldResolved2 = getAppFieldResolved(Resolved.IVR_EMOJI_LAYOUT_FIELD, objArr[IVRBG_ORIGINAL]);
                if (!(appFieldResolved2 instanceof View) || ((View) appFieldResolved2).getVisibility() != 0) {
                    return;
                } else {
                    zEquals = true;
                }
            }
            if (zEquals) {
                objArr[IVRBG_CLEAR] = Boolean.FALSE;
            }
        }
    }

    static /* synthetic */ void lambda$installMiscHooks$4(Object[] objArr) throws Throwable {
        clearCandidateBarBg(objArr[IVRBG_ORIGINAL]);
        Object obj = objArr[IVRBG_ORIGINAL];
        if (obj instanceof View) {
            installCandBarPreDrawClear((View) obj);
        }
    }

    static /* synthetic */ void lambda$installMiscHooks$5(Object[] objArr, Decision decision) throws Throwable {
        PanelManager.searchMode = Boolean.TRUE.equals(objArr[IVRBG_CLEAR]);
    }

    static /* synthetic */ void lambda$installMiscHooks$7(Object[] objArr, Decision decision) throws Throwable {
        PanelManager.phraseEditMode = Boolean.TRUE.equals(objArr[IVRBG_CLEAR]);
    }

    static /* synthetic */ void lambda$installMoreCandidateClearBgHook$0(Object[] objArr) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
            Object objCallAppInstanceR = callAppInstanceR(getAppFieldResolved(Resolved.MORE_CANDIDATE_BINDING_FIELD, objArr[IVRBG_ORIGINAL]), "getRoot", new Object[IVRBG_ORIGINAL]);
            if (objCallAppInstanceR instanceof View) {
                View view = (View) objCallAppInstanceR;
                view.setBackground(null);
                View viewFindViewById = view.findViewById(Resolved.RES_MORE_CANDIDATE_DELETE);
                if (viewFindViewById != null) {
                    viewFindViewById.setBackground(new ColorDrawable(toolbarIconBgColor()));
                }
                tintMoreCandidateSelectedTab(view);
                Log.i(TAG, "[more_candidate] blur 开：已清掉面板 root 背景" + (viewFindViewById != null ? " + 删除键/tab 胶囊改 toolbar_icon_bg 色" : "（未找到删除键）"));
            }
        }
    }

    static /* synthetic */ void lambda$installMoreCandidateTabSelectedHook$0(Object[] objArr) throws Throwable {
        if (objArr[IVRBG_ORIGINAL] instanceof View) {
            tintMoreCandidateSelectedTab((View) objArr[IVRBG_ORIGINAL]);
        }
    }

    static /* synthetic */ void lambda$installPinyin9SplitClearBgHook$0(Object[] objArr) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled")) && (objArr[IVRBG_ORIGINAL] instanceof View)) {
            ((View) objArr[IVRBG_ORIGINAL]).setBackground(null);
            Log.i(TAG, "[pinyin9_split] blur 开：已清掉分离键盘候选面板背景");
        }
    }

    static /* synthetic */ void lambda$installPopupCustomToolbarBlurHook$0(Object[] objArr) throws Throwable {
        View contentView;
        if ((objArr[IVRBG_ORIGINAL] instanceof PopupWindow) && (contentView = ((PopupWindow) objArr[IVRBG_ORIGINAL]).getContentView()) != null) {
            PanelManager.CUSTOM_TOOLBAR_CONTENT = contentView;
            if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
                contentView.setBackgroundColor(IVRBG_ORIGINAL);
                Log.i(TAG, "[popup] blur 开：已清掉自定义工具栏弹窗的内容背景");
            }
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$1(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR("swipe.ClipboardSearch", "searchInput", objArr[IVRBG_CLEAR]))) {
            decision.set(Boolean.TRUE);
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$10(Object[] objArr) throws Throwable {
        applyKey3DToIdleToolbar(getAppField(objArr[IVRBG_ORIGINAL], "a"));
    }

    static /* synthetic */ void lambda$installRemainingHooks$11(Object[] objArr, Decision decision) throws Throwable {
        Object objCallAppStaticR = callAppStaticR(SWIPE_MANAGER, "getPinyinTypeface");
        if (objCallAppStaticR != null) {
            decision.set(objCallAppStaticR);
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$12(Object[] objArr) throws Throwable {
        callAppStaticT("swipe.CustomToolbar", "attach", new Class[]{objArr[IVRBG_ORIGINAL].getClass()}, objArr[IVRBG_ORIGINAL]);
    }

    static /* synthetic */ void lambda$installRemainingHooks$13(Object[] objArr) throws Throwable {
        callAppStaticT("swipe.CustomToolbar", "rebuild", new Class[]{objArr[IVRBG_ORIGINAL].getClass()}, objArr[IVRBG_ORIGINAL]);
    }

    static /* synthetic */ void lambda$installRemainingHooks$14(Object[] objArr) throws Throwable {
        callAppStaticR(THEME, "setKeyboardVisible", Boolean.FALSE);
        callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.FALSE);
    }

    static /* synthetic */ void lambda$installRemainingHooks$15(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(objArr[IVRBG_WALLPAPER])) {
            objArr[IVRBG_WALLPAPER] = Boolean.FALSE;
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$16(Object[] objArr) throws Throwable {
        if (objArr[IVRBG_CLEAR] instanceof TextView) {
            Object objCallAppStaticR = callAppStaticR(SWIPE_MANAGER, "getPinyinTypeface");
            if (objCallAppStaticR instanceof Typeface) {
                ((TextView) objArr[IVRBG_CLEAR]).setTypeface((Typeface) objCallAppStaticR);
            }
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$17(Object[] objArr) throws Throwable {
        Object objCallAppStaticR = callAppStaticR(KEYBOARD_JNI, "getKeyboardJni");
        if (objCallAppStaticR != null && Boolean.TRUE.equals(callAppInstanceR(objCallAppStaticR, "isHandwritingLookupActive", new Object[IVRBG_ORIGINAL]))) {
            hideIdleViewForLookup(objArr[IVRBG_ORIGINAL]);
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$18(Object[] objArr) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
            setBackgroundNull(objArr[IVRBG_CLEAR]);
            setBackgroundNull(objArr[4]);
            setBackgroundNull(objArr[5]);
        }
        if (objArr[IVRBG_VIDEO] instanceof ImageView) {
            callAppStaticR(THEME, "applyLogo", objArr[IVRBG_VIDEO]);
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$19(Object[] objArr, Decision decision) throws Throwable {
        if (objArr[IVRBG_ORIGINAL] instanceof Enum) {
            String strName = ((Enum) objArr[IVRBG_ORIGINAL]).name();
            String str = "PORTRAIT".equals(strName) ? "candidate_offset_portrait" : "LANDSCAPE".equals(strName) ? "candidate_offset_landscape" : "FLOATING".equals(strName) ? "candidate_offset_floating" : null;
            if (str == null) {
                return;
            }
            Object objCallAppStaticR = callAppStaticR(SWIPE_MANAGER, "getConfigValue", str);
            if (objCallAppStaticR instanceof String) {
                try {
                    decision.set(Integer.valueOf(Integer.parseInt((String) objCallAppStaticR)));
                } catch (NumberFormatException e) {
                }
            }
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$2(Object[] objArr, Decision decision) throws Throwable {
        callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.valueOf(!Boolean.TRUE.equals(objArr[IVRBG_WALLPAPER])));
    }

    static /* synthetic */ void lambda$installRemainingHooks$20(Object[] objArr, Decision decision) throws Throwable {
        if (KEY_BG_ACTIVE) {
            int i = KEY_BG_CALLS;
            KEY_BG_CALLS = i + IVRBG_CLEAR;
            if (i <= IVRBG_CLEAR) {
                Object appStaticField = getAppStaticField(SWIPE_MANAGER, Boolean.TRUE.equals(callAppStaticR(THEME, "isDarkMode")) ? "handwritingColorCacheDark" : "handwritingColorCacheLight");
                if (appStaticField instanceof Map) {
                    Object obj = ((Map) appStaticField).get(Integer.valueOf(KEY_BG_IDS[i]));
                    if (obj instanceof Number) {
                        int iIntValue = ((Number) obj).intValue();
                        decision.set(Integer.valueOf(iIntValue));
                        Log.i(TAG, "[basekey.key_bg_color] 手写键盘颜色覆盖 layer=" + i + " id=0x" + Integer.toHexString(KEY_BG_IDS[i]) + " → 0x" + Integer.toHexString(iIntValue));
                        return;
                    }
                }
            }
        }
        if ((objArr[IVRBG_CLEAR] instanceof Number) && ((Number) objArr[IVRBG_CLEAR]).intValue() == 2131100415) {
            Object objCallAppStaticR = callAppStaticR(THEME, "getToolbarIconBgColor");
            if (objCallAppStaticR instanceof Number) {
                decision.set(Integer.valueOf(((Number) objCallAppStaticR).intValue()));
            }
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$3(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
            Object appField = getAppField(objArr[IVRBG_ORIGINAL], "b");
            if (appField instanceof View) {
                ((View) appField).setBackgroundColor(IVRBG_ORIGINAL);
                decision.set(null);
            }
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$4(Object[] objArr, Decision decision) throws Throwable {
        closeLookupIfOverlappingKeyboard();
        if (objArr[IVRBG_CLEAR] != getAppStaticField(TOOLBAR_TYPE, "CLIPBOARD")) {
            return;
        }
        Object appFieldResolved = getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD)));
        if ((appFieldResolved instanceof View) && ((View) appFieldResolved).getVisibility() != 0) {
            Log.i(TAG, "[toolbar.attach.guard] 主键盘不可见，拦下剪贴板候选条 attach");
            decision.set(null);
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$5(Object[] objArr) throws Throwable {
        callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.TRUE);
    }

    static /* synthetic */ void lambda$installRemainingHooks$6(Object[] objArr) throws Throwable {
        PanelManager.onCustomToolbarExited();
        Object appFieldResolved = getAppFieldResolved(Resolved.IVR_KEYBOARD_VIEW_FIELD, getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD)));
        if (appFieldResolved instanceof View) {
            ((View) appFieldResolved).setVisibility(IVRBG_ORIGINAL);
            Log.i(TAG, "[customtoolbar.finish] 退出定制工具栏 → 主键盘 VISIBLE");
        }
    }

    static /* synthetic */ void lambda$installRemainingHooks$8(Object[] objArr) throws Throwable {
        clearToolbarClipboardBg(objArr);
        if (!PanelManager.anyBarOccupyingVisible()) {
            callAppStaticR(THEME, "setClipboardCandidateVisible", Boolean.TRUE);
            return;
        }
        hideView(objArr[IVRBG_ORIGINAL]);
        PanelManager.reconcilePosted("tcb.strip");
        Log.i(TAG, "[toolbar.clipboard.blur_show] 占栏面板在显示 → 不显示内容条");
    }

    static /* synthetic */ void lambda$installRemainingHooks$9(Object[] objArr) throws Throwable {
        Object appField = getAppField(objArr[IVRBG_ORIGINAL], "a");
        if (appField == null) {
            return;
        }
        Object appField2 = getAppField(appField, "d");
        if (appField2 instanceof ImageView) {
            callAppStaticR(THEME, "applyLogo", appField2);
        }
        if (Key3DEffect.isToolbarEnabled()) {
            applyKey3DToIdleToolbar(appField);
            return;
        }
        Object objCallAppStaticR = callAppStaticR(THEME, "getToolbarIconBgColor");
        if (objCallAppStaticR instanceof Number) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(IVRBG_CLEAR);
            gradientDrawable.setColor(((Number) objCallAppStaticR).intValue());
            Object appField3 = getAppField(appField, "b");
            if (appField3 instanceof View) {
                ((View) appField3).setBackground(gradientDrawable);
            }
            Object appField4 = getAppField(appField, "f");
            if (appField4 instanceof View) {
                ((View) appField4).setBackground(gradientDrawable);
            }
        }
    }

    static /* synthetic */ void lambda$installRemoteClipboardToHistoryHook$0(Object[] objArr, Decision decision) throws Throwable {
        int identifier;
        if ("true".equals(callAppStaticR(SWIPE_MANAGER, "getConfigValue", "remote_clipboard_to_history"))) {
            boolean z = false;
            String strClipDataText = clipDataText(objArr[IVRBG_ORIGINAL]);
            if (strClipDataText == null || strClipDataText.trim().isEmpty()) {
                return;
            }
            boolean z2 = true;
            try {
                Object objCallAppInstanceR = callAppInstanceR(getAppStaticFieldResolved(Resolved.IAPPGLOBALS_INSTANCE_FIELD), "getContext", new Object[IVRBG_ORIGINAL]);
                try {
                    identifier = ((Context) objCallAppInstanceR).getResources().getIdentifier("enable_clipboard_history", "string", "com.bytedance.android.doubaoime");
                } catch (Throwable th) {
                    identifier = IVRBG_ORIGINAL;
                }
                if (identifier == 0) {
                    identifier = 2131821000;
                }
                Object objCallAppStaticR = callAppStaticR("com.bytedance.android.input.common.SettingsConfigNext", "d", callAppInstanceR(objCallAppInstanceR, "getString", Integer.valueOf(identifier)));
                if (objCallAppStaticR instanceof Boolean) {
                    if (((Boolean) objCallAppStaticR).booleanValue()) {
                        z = true;
                    }
                }
                z2 = z;
            } catch (Throwable th2) {
                Log.e(TAG, "[remote_clip] 读剪贴板历史开关失败，默认 true", th2);
            }
            if (!z2) {
                Log.i(TAG, "[remote_clip] 剪贴板历史开关关着，不写入 len=" + strClipDataText.length());
                return;
            }
            try {
                String strClipEngineInsert = NativeManager.clipEngineInsert(strClipDataText);
                if (strClipEngineInsert == null) {
                    Log.w(TAG, "[remote_clip] 写入剪贴板历史返回 null（引擎未加载/超限）len=" + strClipDataText.length());
                } else {
                    Log.i(TAG, "[remote_clip] 已写入本机剪贴板历史 id=" + strClipEngineInsert + " len=" + strClipDataText.length());
                }
            } catch (Throwable th3) {
                Log.e(TAG, "[remote_clip] 写入剪贴板历史失败", th3);
            }
        }
    }

    static /* synthetic */ void lambda$installSegmentedBarSelectedBgHook$0(Object[] objArr) throws Throwable {
        Object appFieldResolved = getAppFieldResolved(Resolved.SEGBAR_SELECTED_VIEW_FIELD, objArr[IVRBG_ORIGINAL]);
        if (appFieldResolved instanceof View) {
            Object objCallAppStaticR = callAppStaticR(THEME, "getToolbarIconBgColor");
            if (objCallAppStaticR instanceof Number) {
                View view = (View) appFieldResolved;
                view.setBackgroundResource(Resolved.RES_BG_SEG_BAR_ITEM_SELECTED);
                view.setBackgroundTintList(ColorStateList.valueOf(((Number) objCallAppStaticR).intValue()));
                Log.i(TAG, "[segbar.selected_bg] 选中块背景已贴 + tint 成 toolbar_icon_bg 色");
            }
        }
    }

    static /* synthetic */ void lambda$installSmartOrganizeVoiceHooks$0(Object[] objArr, Decision decision) throws Throwable {
        IN_SO_VOICE_ENTRY.push(Boolean.TRUE);
    }

    static /* synthetic */ void lambda$installSmartOrganizeVoiceHooks$1(Object[] objArr) throws Throwable {
        if (IN_SO_VOICE_ENTRY.isEmpty()) {
            return;
        }
        IN_SO_VOICE_ENTRY.pop();
    }

    static /* synthetic */ void lambda$installSmartOrganizeVoiceHooks$2(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(IN_SO_VOICE_ENTRY.peek()) && Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isVoicePolishActive"))) {
            decision.handled = true;
            decision.value = Boolean.TRUE;
        }
    }

    static /* synthetic */ void lambda$installSmartOrganizeVoiceHooks$3(Object[] objArr, Decision decision) throws Throwable {
        String str;
        Object objMakeDisabledFallback;
        if (Boolean.TRUE.equals(IN_SO_VOICE_ENTRY.peek())) {
            int i = IVRBG_CLEAR;
            while (true) {
                if (i >= objArr.length) {
                    str = null;
                    break;
                } else {
                    if (objArr[i] instanceof String) {
                        str = (String) objArr[i];
                        break;
                    }
                    i += IVRBG_CLEAR;
                }
            }
            if (str == null || !Boolean.TRUE.equals(callAppStaticR("swipe.AITask", "launchVoicePolish", str)) || (objMakeDisabledFallback = makeDisabledFallback()) == null) {
                return;
            }
            decision.handled = true;
            decision.value = objMakeDisabledFallback;
            Log.i(TAG, "[smart_organize.voice_bypass] 润色已接管，抑制原生整理");
        }
    }

    static /* synthetic */ void lambda$installSuperAssociationBlurHook$0(Object[] objArr) throws Throwable {
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled"))) {
            Object appFieldResolved = getAppFieldResolved(Resolved.IVR_SUPER_ASSOCIATION_VIEW_FIELD_FIELD, objArr[IVRBG_ORIGINAL]);
            if (appFieldResolved instanceof View) {
                Log.i(TAG, "[super_assoc] blur 开 → 已清 " + clearBackgroundsDeep((View) appFieldResolved) + " 处背景（含面板本体）");
            }
        }
    }

    static /* synthetic */ void lambda$installTcbWordSegClickHook$0(Object[] objArr, Decision decision) throws Throwable {
        Object obj = objArr[IVRBG_ORIGINAL];
        Object appFieldResolved = getAppFieldResolved(Resolved.TCB_ACTION_TYPE_FIELD, obj);
        if (!(appFieldResolved instanceof Enum) || !"SEGMENTATION_WORD_ACTION".equals(((Enum) appFieldResolved).name()) || getAppFieldResolved(Resolved.TCB_WORD_SEG_DATA_FIELD, obj) == null || getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD) == null) {
            return;
        }
        callAppStaticR(THEME, "setKeyboardVisible", Boolean.FALSE);
        if (obj instanceof View) {
            ((View) obj).setVisibility(8);
        }
        callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.FALSE);
        setAppStaticField(THEME, "wordSegToolbar", obj);
        Log.i(TAG, "[tcb.item_click] 进拆词：隐藏键盘/内容条/工具栏 + 置 wordSegToolbar");
    }

    static /* synthetic */ void lambda$installToolboxBackClickHook$0(Class cls, Object[] objArr, Decision decision) throws Throwable {
        final Object obj = objArr[IVRBG_CLEAR];
        if (obj == null || Proxy.isProxyClass(obj.getClass())) {
            return;
        }
        objArr[IVRBG_CLEAR] = Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, new InvocationHandler() { // from class: swipe.LSHook.96
            @Override // java.lang.reflect.InvocationHandler
            public final Object invoke(Object obj2, Method method, Object[] objArr2) throws Throwable {
                return LSHook.lambda$installToolboxBackClickHook$1(obj, obj2, method, objArr2);
            }
        });
    }

    static /* synthetic */ Object lambda$installToolboxBackClickHook$1(Object obj, Object obj2, Method method, Object[] objArr) throws Throwable {
        Object objInvoke = method.invoke(obj, objArr);
        if ("invoke".equals(method.getName())) {
            restoreAfterToolboxBack();
        }
        return objInvoke;
    }

    static /* synthetic */ void lambda$installWHeightHooks$0(Object[] objArr, Decision decision) throws Throwable {
        W_HEIGHT_EQUAL.push(Boolean.valueOf(handwriteHeightEqual()));
    }

    static /* synthetic */ void lambda$installWHeightHooks$1(Object[] objArr) throws Throwable {
        if (W_HEIGHT_EQUAL.isEmpty()) {
            return;
        }
        W_HEIGHT_EQUAL.pop();
    }

    static /* synthetic */ void lambda$installWHeightHooks$2(Object[] objArr, Decision decision) throws Throwable {
        W_HEIGHT_EQUAL.push(Boolean.valueOf(handwriteHeightEqual()));
    }

    static /* synthetic */ void lambda$installWHeightHooks$3(Object[] objArr) throws Throwable {
        if (W_HEIGHT_EQUAL.isEmpty()) {
            return;
        }
        W_HEIGHT_EQUAL.pop();
    }

    static /* synthetic */ void lambda$installWHeightHooks$4(Object[] objArr, Decision decision) throws Throwable {
        W_HEIGHT_EQUAL.push(Boolean.valueOf(handwriteHeightEqual()));
    }

    static /* synthetic */ void lambda$installWHeightHooks$5(Object[] objArr) throws Throwable {
        if (W_HEIGHT_EQUAL.isEmpty()) {
            return;
        }
        W_HEIGHT_EQUAL.pop();
    }

    static /* synthetic */ void lambda$installWHeightHooks$6(Object[] objArr, Decision decision) throws Throwable {
        if (Boolean.TRUE.equals(W_HEIGHT_EQUAL.peek()) && handwriteHeightEqual()) {
            decision.handled = true;
            decision.value = Boolean.FALSE;
        }
    }

    static /* synthetic */ void lambda$installWordSegCloseHook$0(Object[] objArr, Decision decision) throws Throwable {
        if (wordSegPanelShowing()) {
            return;
        }
        setAppStaticFieldResolved("w8.l#d", null);
        Log.i(TAG, "[word_seg.close] 面板已不在 → 丢弃残留回调（避免误跳来源面板）");
    }

    static /* synthetic */ void lambda$installWordSegEnterHook$1(Object[] objArr) throws Throwable {
        PanelManager.reconcilePosted("word_seg.enter");
        if ("candidate_bar".equals(objArr[IVRBG_WALLPAPER])) {
            return;
        }
        callAppStaticR(THEME, "setKeyboardVisible", Boolean.FALSE);
        setAppStaticField(THEME, "wordSegActive", Boolean.TRUE);
        callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.FALSE);
        Log.i(TAG, "[word_seg.enter] 非候选栏入口（showFrom=" + objArr[IVRBG_WALLPAPER] + "）：隐藏键盘/工具栏 + 置 wordSegActive");
    }

    static /* synthetic */ void lambda$installWordSegTruncateHook$0(Object[] objArr, Decision decision) throws Throwable {
        int i = 5000;
        if (objArr[IVRBG_CLEAR] instanceof String) {
            Object objCallAppStaticR = callAppStaticR(SWIPE_MANAGER, "getConfigValue", "word_seg_limit");
            if (objCallAppStaticR instanceof String) {
                try {
                    i = Integer.parseInt((String) objCallAppStaticR);
                } catch (NumberFormatException e) {
                }
            } else {
                i = 5000;
            }
            String str = (String) objArr[IVRBG_CLEAR];
            if (i <= 0 || str.length() <= i) {
                return;
            }
            objArr[IVRBG_CLEAR] = str.substring(IVRBG_ORIGINAL, i);
        }
    }

    static /* synthetic */ void lambda$installWordSegmentationBlurHook$0(Object[] objArr) throws Throwable {
        Object appFieldResolved;
        if (Boolean.TRUE.equals(callAppStaticR(SWIPE_MANAGER, "isBlurEnabled")) && (appFieldResolved = getAppFieldResolved(Resolved.WORD_SEG_BINDING_FIELD, objArr[IVRBG_ORIGINAL])) != null) {
            Object objCallAppInstanceR = callAppInstanceR(appFieldResolved, "getRoot", new Object[IVRBG_ORIGINAL]);
            if (objCallAppInstanceR instanceof View) {
                ((View) objCallAppInstanceR).setBackgroundColor(IVRBG_ORIGINAL);
            }
            Object objCallAppInstanceR2 = callAppInstanceR(getAppFieldResolved(Resolved.WORD_SEG_TITLE_BAR_FIELD, appFieldResolved), "getChildAt", Integer.valueOf(IVRBG_ORIGINAL));
            if (objCallAppInstanceR2 instanceof View) {
                ((View) objCallAppInstanceR2).setBackgroundColor(IVRBG_ORIGINAL);
            }
            Log.i(TAG, "[word_seg] blur 开：已清掉面板根布局 + 标题栏内部背景");
        }
    }

    static /* synthetic */ void lambda$loadWallpaperOrNull$0(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        Size size = imageInfo.getSize();
        long width = size.getWidth() * size.getHeight();
        if (width > MAX_WALLPAPER_PX) {
            double dSqrt = Math.sqrt(4000000.0d / width);
            imageDecoder.setTargetSize(Math.max(IVRBG_CLEAR, (int) Math.round(size.getWidth() * dSqrt)), Math.max(IVRBG_CLEAR, (int) Math.round(size.getHeight() * dSqrt)));
        }
    }

    static /* synthetic */ void lambda$pressSelectHidden$0(View view) {
        if (view.getVisibility() != 8) {
            view.setVisibility(8);
        }
    }

    static /* synthetic */ void lambda$watchSearchVisibility$0(RelativeLayout relativeLayout, View view) {
        Object objCallAppInstanceR = callAppInstanceR(relativeLayout, "findViewById", Integer.valueOf(Resolved.RES_CCPC_ADD));
        boolean z = objCallAppInstanceR instanceof View;
        boolean z2 = true;
        int i = IVRBG_ORIGINAL;
        boolean z3 = z && ((View) objCallAppInstanceR).getVisibility() == 0;
        Object objCallAppInstanceR2 = callAppInstanceR(relativeLayout, "findViewById", Integer.valueOf(Resolved.RES_CCPC_SELECTION_BAR));
        boolean z4 = (objCallAppInstanceR2 instanceof View) && ((View) objCallAppInstanceR2).getVisibility() == 0;
        Object objCallAppInstanceR3 = callAppInstanceR(relativeLayout, "findViewById", Integer.valueOf(Resolved.RES_CCPC_SELECTION_BAR_PHRASE));
        boolean z5 = (objCallAppInstanceR3 instanceof View) && ((View) objCallAppInstanceR3).getVisibility() == 0;
        if (!z4 && !z5) {
            z2 = false;
        }
        if (z3 || z2) {
            i = 8;
        }
        if (view.getVisibility() != i) {
            view.setVisibility(i);
        }
    }

    private static Drawable loadWallpaperOrNull() {
        try {
            Object objCallAppStaticR = callAppStaticR(SWIPE_MANAGER, "getWallpaperFilePath");
            if (!(objCallAppStaticR instanceof String)) {
                return null;
            }
            File file = new File((String) objCallAppStaticR);
            if (!file.exists()) {
                return null;
            }
            String str = objCallAppStaticR + ":" + file.length() + ":" + file.lastModified();
            if (str.equals(WALLPAPER_CACHE_KEY) && WALLPAPER_CACHE != null) {
                return WALLPAPER_CACHE;
            }
            Drawable drawableDecodeDrawable = ImageDecoder.decodeDrawable(ImageDecoder.createSource(file), new ImageDecoder.OnHeaderDecodedListener() { // from class: swipe.LSHook.101
                @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
                public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
                    LSHook.lambda$loadWallpaperOrNull$0(imageDecoder, imageInfo, source);
                }
            });
            if (drawableDecodeDrawable != null) {
                WALLPAPER_CACHE_KEY = str;
                WALLPAPER_CACHE = drawableDecodeDrawable;
            }
            return drawableDecodeDrawable;
        } catch (Throwable th) {
            Log.i(TAG, "[ivr.set_image_bg] 壁纸加载失败，回落原逻辑: " + th);
            return null;
        }
    }

    private static void logVisibleChildren(Object obj) {
        if (obj instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) obj;
            StringBuilder sb = new StringBuilder();
            for (int i = IVRBG_ORIGINAL; i < viewGroup.getChildCount() && i < 40; i += IVRBG_CLEAR) {
                View childAt = viewGroup.getChildAt(i);
                if (childAt != null && childAt.getVisibility() == 0) {
                    sb.append(" | ").append(childAt.getClass().getSimpleName()).append(" id=0x").append(Integer.toHexString(childAt.getId())).append(' ').append(childAt.getWidth()).append('x').append(childAt.getHeight());
                }
            }
            if (sb.length() > 0) {
                Log.i(TAG, "[ivr.children]" + ((Object) sb));
            }
        }
    }

    private static Object makeDisabledFallback() {
        int iIndexOf = Resolved.SO_DISABLED_FALLBACK.indexOf(35);
        if (iIndexOf <= 0) {
            Log.e(TAG, "[smart_organize.voice_bypass] 靶点无可用解析结果: com.bytedance.android.input.smart_organize.j3$a#<init>");
            return null;
        }
        try {
            Class<?> cls = Class.forName(Resolved.SO_DISABLED_FALLBACK.substring(IVRBG_ORIGINAL, iIndexOf));
            Constructor<?>[] declaredConstructors = cls.getDeclaredConstructors();
            int length = declaredConstructors.length;
            char c = 65535;
            Constructor<?> constructor = null;
            Enum r9 = null;
            int i = IVRBG_ORIGINAL;
            while (true) {
                char c2 = 1;
                if (i >= length) {
                    break;
                }
                Constructor<?> constructor2 = declaredConstructors[i];
                Class<?>[] parameterTypes = constructor2.getParameterTypes();
                if (parameterTypes.length >= IVRBG_CLEAR && parameterTypes[IVRBG_ORIGINAL].isEnum()) {
                    try {
                        Enum enumValueOf = Enum.valueOf((Class) parameterTypes[IVRBG_ORIGINAL], "DISABLED");
                        if (parameterTypes[parameterTypes.length - IVRBG_CLEAR] == Integer.TYPE) {
                            c2 = 2;
                        } else if (parameterTypes.length < 4) {
                            c2 = IVRBG_ORIGINAL;
                        }
                        if (c2 > c) {
                            c = c2;
                            constructor = constructor2;
                            r9 = enumValueOf;
                        }
                    } catch (Throwable th) {
                    }
                }
                i += IVRBG_CLEAR;
            }
            if (constructor == null) {
                Log.e(TAG, "[smart_organize.voice_bypass] 找不到「首参为枚举」的构造器: " + cls.getName());
                return null;
            }
            Class<?>[] parameterTypes2 = constructor.getParameterTypes();
            Object[] objArr = new Object[parameterTypes2.length];
            objArr[IVRBG_ORIGINAL] = r9;
            int i2 = IVRBG_CLEAR;
            while (i2 < parameterTypes2.length) {
                Class<?> cls2 = parameterTypes2[i2];
                if (!cls2.isPrimitive()) {
                    objArr[i2] = null;
                } else if (cls2 == Integer.TYPE) {
                    objArr[i2] = Integer.valueOf(i2 == parameterTypes2.length - IVRBG_CLEAR ? 14 : 6);
                } else if (cls2 == Long.TYPE) {
                    objArr[i2] = 0L;
                } else if (cls2 == Boolean.TYPE) {
                    objArr[i2] = Boolean.FALSE;
                } else if (cls2 == Short.TYPE) {
                    objArr[i2] = (short) 0;
                } else if (cls2 == Byte.TYPE) {
                    objArr[i2] = (byte) 0;
                } else if (cls2 == Character.TYPE) {
                    objArr[i2] = (char) 0;
                } else if (cls2 == Float.TYPE) {
                    objArr[i2] = Float.valueOf(0.0f);
                } else if (cls2 == Double.TYPE) {
                    objArr[i2] = Double.valueOf(0.0d);
                } else {
                    objArr[i2] = null;
                }
                i2 += IVRBG_CLEAR;
            }
            constructor.setAccessible(true);
            Object objNewInstance = constructor.newInstance(objArr);
            Log.i(TAG, "[smart_organize.voice_bypass] DISABLED fallback 已构造（" + parameterTypes2.length + " 参, 掩码=" + objArr[parameterTypes2.length - IVRBG_CLEAR] + "）");
            return objNewInstance;
        } catch (Throwable th2) {
            Log.e(TAG, "[smart_organize.voice_bypass] 构造 DISABLED fallback 失败", th2);
            return null;
        }
    }

    private static String memberName(String str) {
        if (str != null && str.indexOf(35) > 0) {
            return str.substring(str.indexOf(35) + IVRBG_CLEAR);
        }
        Log.e(TAG, "靶点无可用解析结果: " + str);
        return null;
    }

    private static void parseTargetOverrides(String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        String[] strArrSplit = str.split(";");
        int length = strArrSplit.length;
        for (int i = IVRBG_ORIGINAL; i < length; i += IVRBG_CLEAR) {
            String str2 = strArrSplit[i];
            int iIndexOf = str2.indexOf(61);
            if (iIndexOf > 0) {
                String strTrim = str2.substring(IVRBG_ORIGINAL, iIndexOf).trim();
                String strTrim2 = str2.substring(iIndexOf + IVRBG_CLEAR).trim();
                if (!strTrim.isEmpty() && strTrim2.indexOf(35) > 0) {
                    TARGET_OVERRIDES.put(strTrim, strTrim2);
                }
            }
        }
        Log.i(TAG, "靶点覆盖: " + TARGET_OVERRIDES);
    }

    private static Object[] prepareSwipeSymbol(Object obj, Object obj2, Object obj3, Object obj4) {
        Object objInvoke;
        if (M_PREPARE_SWIPE_SYMBOL != null) {
            try {
                objInvoke = M_PREPARE_SWIPE_SYMBOL.invoke(null, obj, obj2, obj3, obj4);
            } catch (Throwable th) {
                Log.e(TAG, "prepareSwipeSymbol 失败", th);
                return null;
            }
        } else {
            objInvoke = callAppStaticT(THEME, "prepareSwipeSymbol", new Class[]{obj.getClass(), String.class, Rect.class, Integer.TYPE}, obj, obj2, obj3, obj4);
        }
        if (objInvoke instanceof Object[]) {
            return (Object[]) objInvoke;
        }
        return null;
    }

    private static void pressSelectHidden(View view, int i) {
        if (i == 0) {
            Log.w(TAG, "[ccpc] 压制多选按钮跳过：resId=0");
            return;
        }
        try {
            Object objCallAppInstanceR = callAppInstanceR(view, "findViewById", Integer.valueOf(i));
            Log.i(TAG, "[ccpc] 压制 id=0x" + Integer.toHexString(i) + " root=" + view.getClass().getSimpleName() + " found=" + (objCallAppInstanceR != null) + (objCallAppInstanceR instanceof View ? " vis=" + ((View) objCallAppInstanceR).getVisibility() : ""));
            if (!(objCallAppInstanceR instanceof View)) {
                Log.w(TAG, "[ccpc] 压制失败：findViewById 没拿到 View（id=0x" + Integer.toHexString(i) + "）");
                return;
            }
            View view2 = (View) objCallAppInstanceR;
            synchronized (SELECT_HIDE_WATCH) {
                if (SELECT_HIDE_WATCH.containsKey(view2)) {
                    Log.i(TAG, "[ccpc] 压制：该 View 已挂过监听，跳过");
                    return;
                }
                SELECT_HIDE_WATCH.put(view2, Boolean.TRUE);
                bindPreDraw(view2, new PreDrawTick() { // from class: swipe.LSHook.112
                    @Override // swipe.LSHook.PreDrawTick
                    public final void onTick(View view3) {
                        LSHook.lambda$pressSelectHidden$0(view3);
                    }
                });
                view2.setVisibility(8);
                Log.i(TAG, "[ccpc] 已压制多选按钮 id=0x" + Integer.toHexString(i) + "（含 pre-draw 每帧保持 GONE）");
            }
        } catch (Throwable th) {
            Log.w(TAG, "[ccpc] 压制多选按钮异常 id=0x" + Integer.toHexString(i) + ": " + th);
        }
    }

    private static void relaxIdleToolbarClip(Object obj, boolean z) {
        try {
            Object appField = getAppField(obj, "a");
            boolean z2 = true;
            if (appField instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) appField;
                viewGroup.setClipToPadding(!z);
                viewGroup.setClipChildren(!z);
            }
            Object appField2 = getAppField(obj, "i");
            if (appField2 instanceof ViewGroup) {
                ViewGroup viewGroup2 = (ViewGroup) appField2;
                int iRound = z ? Math.round(viewGroup2.getResources().getDisplayMetrics().density * 4.0f) : IVRBG_ORIGINAL;
                viewGroup2.setPadding(iRound, viewGroup2.getPaddingTop(), iRound, viewGroup2.getPaddingBottom());
                viewGroup2.setClipToPadding(!z);
                if (z) {
                    z2 = false;
                }
                viewGroup2.setClipChildren(z2);
            }
        } catch (Throwable th) {
        }
    }

    private static void relaxParentClip(View view) {
        try {
            ViewParent parent = view.getParent();
            if (parent instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) parent;
                if (viewGroup.getClipChildren()) {
                    viewGroup.setClipChildren(false);
                }
                if (viewGroup.getClipToPadding()) {
                    viewGroup.setClipToPadding(false);
                }
            }
        } catch (Throwable th) {
        }
    }

    private static Method resolveStatic(String str, String str2, Class<?>... clsArr) {
        try {
            Method declaredMethod = Class.forName(str).getDeclaredMethod(str2, clsArr);
            declaredMethod.setAccessible(true);
            return declaredMethod;
        } catch (Throwable th) {
            Log.e(TAG, "热路径反射解析失败 " + str + "#" + str2, th);
            return null;
        }
    }

    private static void restoreAfterToolboxBack() {
        try {
            Object appFieldResolved = getAppFieldResolved(Resolved.INPUT_VIEW_ROOT_FIELD, getAppStaticFieldResolved(Resolved.IME_SERVICE_INPUT_VIEW_FIELD));
            if (appFieldResolved == null) {
                return;
            }
            restoreToolboxUi("toolbox_back", appFieldResolved);
            Log.i(TAG, "[toolbox_back] 已恢复键盘/工具栏（+手写板）");
        } catch (Throwable th) {
            Log.e(TAG, "[toolbox_back] 恢复失败", th);
        }
    }

    static void restoreHandwriteBeforeMenu(Object obj) {
        if (Boolean.TRUE.equals(getAppStaticField(THEME, "isHandwriteBeforeMenu"))) {
            setAppStaticField(THEME, "isHandwriteBeforeMenu", Boolean.FALSE);
            Object appFieldResolved = getAppFieldResolved(Resolved.IVR_HANDWRITING_BOARD_FIELD, obj);
            if (appFieldResolved instanceof View) {
                ((View) appFieldResolved).setVisibility(IVRBG_ORIGINAL);
            }
        }
    }

    static void restoreToolboxUi(String str, Object obj) {
        restoreUiState(str);
        callAppStaticR(KEYBOARD_JNI, "showToolbar", Boolean.TRUE);
        restoreHandwriteBeforeMenu(obj);
    }

    static void restoreUiState(String str) {
        calibrateWordSegFlags(str);
        PanelManager.onCustomToolbarExited();
        callAppStaticR(THEME, "setKeyboardVisible", Boolean.TRUE);
        Log.i(TAG, "[restore] " + str);
    }

    public static boolean runSelfTest() {
        try {
            callCount = IVRBG_ORIGINAL;
            Method declaredMethod = LSHook.class.getDeclaredMethod("selfTest", new Class[IVRBG_ORIGINAL]);
            Method declaredMethod2 = LSHook.class.getDeclaredMethod("onCall", Object[].class);
            LSHook lSHook = new LSHook("selfTest");
            lSHook.targetStatic = true;
            lSHook.returnType = String.class;
            lSHook.declaringClass = LSHook.class;
            lSHook.expectedArity = IVRBG_ORIGINAL;
            Object objDoHook = doHook(declaredMethod, lSHook, declaredMethod2);
            if (objDoHook == null) {
                Log.e(TAG, "selfTest: doHook 返回 null，LSPlant 没装上 hook");
                return false;
            }
            lSHook.backup = (Method) objDoHook;
            Log.i(TAG, "selfTest: callCount=" + callCount + ", 返回值=" + selfTest());
            return callCount > 0;
        } catch (Throwable th) {
            Log.e(TAG, "selfTest 异常", th);
            return false;
        }
    }

    public static String selfTest() {
        return "ORIGINAL";
    }

    public static void setAppField(Object obj, String str, Object obj2) {
        if (obj == null) {
            return;
        }
        String str2 = obj.getClass().getName() + "@" + str + "(iput)";
        try {
            Field declaredField = FIELD_CACHE.get(str2);
            if (declaredField == null) {
                for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
                    try {
                        declaredField = superclass.getDeclaredField(str);
                        break;
                    } catch (NoSuchFieldException e) {
                    }
                }
                if (declaredField == null) {
                    Log.e(TAG, "找不到字段 " + str2);
                    return;
                } else {
                    declaredField.setAccessible(true);
                    FIELD_CACHE.put(str2, declaredField);
                }
            }
            declaredField.set(obj, obj2);
        } catch (Throwable th) {
            FIELD_CACHE.remove(str2);
            Log.e(TAG, "写字段 " + str2 + " 失败", th);
        }
    }

    public static void setAppFieldResolved(String str, Object obj, Object obj2) {
        String strMemberName = memberName(str);
        if (strMemberName != null) {
            setAppField(obj, strMemberName, obj2);
        }
    }

    public static void setAppStaticField(String str, String str2, Object obj) {
        String str3 = str + "#" + str2 + "(sput)";
        try {
            Field declaredField = FIELD_CACHE.get(str3);
            if (declaredField == null) {
                declaredField = Class.forName(str).getDeclaredField(str2);
                declaredField.setAccessible(true);
                FIELD_CACHE.put(str3, declaredField);
            }
            declaredField.set(null, obj);
        } catch (Throwable th) {
            FIELD_CACHE.remove(str3);
            Log.e(TAG, "写静态字段 " + str3 + " 失败", th);
        }
    }

    public static void setAppStaticFieldResolved(String str, Object obj) {
        if (str == null || str.indexOf(35) <= 0) {
            Log.e(TAG, "字段靶点无可用解析结果: " + str);
        } else {
            int iIndexOf = str.indexOf(35);
            setAppStaticField(str.substring(IVRBG_ORIGINAL, iIndexOf), str.substring(iIndexOf + IVRBG_CLEAR), obj);
        }
    }

    private static void setBackgroundNull(Object obj) {
        if (obj instanceof View) {
            ((View) obj).setBackground(null);
        }
    }

    private static void setFloat(Object[] objArr, int i, float f) {
        objArr[i] = Float.valueOf(f);
    }

    public static void setVerbose(boolean z) {
        VERBOSE = z;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v1, types: [int] */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v4 */
    private static boolean skipListContains(String str) {
        boolean z;
        if (SKIP == null) {
            HashSet hashSet = new HashSet();
            ArrayList arrayList = new ArrayList();
            if (skipFromProp != null) {
                String[] strArrSplit = skipFromProp.split("[,\\s]+");
                int length = strArrSplit.length;
                boolean z2 = false;
                z = z2;
                for (int r6 = 0; r6 < length; r6 += IVRBG_CLEAR) {
                    String str2 = strArrSplit[r6];
                    if (!str2.isEmpty()) {
                        if ("*".equals(str2)) {
                            z = true;
                        } else if (str2.endsWith("*")) {
                            arrayList.add(str2.substring(IVRBG_ORIGINAL, str2.length() - IVRBG_CLEAR));
                        } else {
                            hashSet.add(str2);
                        }
                    }
                }
            } else {
                z = false;
            }
            SKIP = hashSet;
            SKIP_PREFIX = arrayList;
            SKIP_ALL = z;
            if (z || !hashSet.isEmpty() || !arrayList.isEmpty()) {
                Log.i(TAG, "跳过清单（debug.dbi.skip）= " + skipFromProp + (z ? "  → 全跳（一个 Java hook 都不装）" : ""));
            }
        }
        if (SKIP_ALL || SKIP.contains(str)) {
            return true;
        }
        for (int i = IVRBG_ORIGINAL; i < SKIP_PREFIX.size(); i += IVRBG_CLEAR) {
            if (str.startsWith(SKIP_PREFIX.get(i))) {
                return true;
            }
        }
        return false;
    }

    private static void startClipboardImport() {
        try {
            if (ProcUtil.isMainProcess()) {
                Object objCallAppInstanceR = callAppInstanceR(getAppStaticFieldResolved(Resolved.IAPPGLOBALS_INSTANCE_FIELD), "getContext", new Object[IVRBG_ORIGINAL]);
                if (objCallAppInstanceR instanceof Context) {
                    ClipboardImporter.start((Context) objCallAppInstanceR);
                } else {
                    Log.w(TAG, "[clip_import] 拿不到 Context，跳过");
                }
            }
        } catch (Throwable th) {
            Log.e(TAG, "[clip_import] 启动失败", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void syncVideoBounds(View view, View view2) {
        if (view.getParent() == null) {
            return;
        }
        view.setX(view2.getX());
        view.setY(view2.getY());
        int iMax = Math.max(IVRBG_CLEAR, view2.getWidth());
        int iMax2 = Math.max(IVRBG_CLEAR, view2.getHeight());
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams != null) {
            if (layoutParams.width == iMax && layoutParams.height == iMax2) {
                return;
            }
            layoutParams.width = iMax;
            layoutParams.height = iMax2;
            view.setLayoutParams(layoutParams);
        }
    }

    private static String tbActionName(Object obj) {
        if (obj instanceof Enum) {
            return ((Enum) obj).name();
        }
        return null;
    }

    private static void tintEmojiBottomRow(View view) {
        try {
            int emojiTabBgColor = ThemeManager.getEmojiTabBgColor();
            int emojiTabSelectBgColor = ThemeManager.getEmojiTabSelectBgColor();
            int emojiTabTextColor = ThemeManager.getEmojiTabTextColor();
            int emojiSendBgColor = ThemeManager.getEmojiSendBgColor();
            int emojiSendTextColor = ThemeManager.getEmojiSendTextColor();
            View view2 = (View) callAppInstanceR(view, "findViewById", Integer.valueOf(Resolved.RES_EMOJI_BTN_HISTORY));
            if (view2 != null) {
                view2.setBackgroundTintList(ColorStateList.valueOf(emojiTabBgColor));
                if (view2 instanceof ImageView) {
                    ((ImageView) view2).setImageTintList(ColorStateList.valueOf(ThemeManager.getEmojiHistoryIconColor()));
                }
            }
            tintEmojiTab(view, Resolved.RES_EMOJI_TAB, emojiTabBgColor, emojiTabSelectBgColor, emojiTabTextColor);
            tintEmojiTab(view, Resolved.RES_EMOJI_KAOMOJI_TAB, emojiTabBgColor, emojiTabSelectBgColor, emojiTabTextColor);
            View view3 = (View) callAppInstanceR(view, "findViewById", Integer.valueOf(Resolved.RES_EMOJI_BTN_SEND));
            if (view3 != null) {
                view3.setBackgroundTintList(ColorStateList.valueOf(emojiSendBgColor));
                if (view3 instanceof TextView) {
                    ((TextView) view3).setTextColor(emojiSendTextColor);
                }
            }
            Log.i(TAG, "[emoji.bottom_row] 历史/分类/发送 已贴自定义色");
        } catch (Throwable th) {
            Log.e(TAG, "[emoji.bottom_row] failed", th);
        }
    }

    private static void tintEmojiTab(View view, int i, int i2, int i3, final int i4) {
        Object objCallAppInstanceR = callAppInstanceR(view, "findViewById", Integer.valueOf(i));
        if (objCallAppInstanceR instanceof TabLayout) {
            final TabLayout tabLayout = (TabLayout) objCallAppInstanceR;
            final ColorStateList colorStateList = new ColorStateList(new int[][]{new int[]{R.attr.state_selected}, new int[]{R.attr.state_pressed}, new int[IVRBG_ORIGINAL]}, new int[]{i3, i3, i2});
            final Runnable runnable = new Runnable() { // from class: swipe.LSHook.1
                @Override // java.lang.Runnable
                public void run() {
                    View customView;
                    int tabCount = tabLayout.getTabCount();
                    for (int i5 = LSHook.IVRBG_ORIGINAL; i5 < tabCount; i5 += LSHook.IVRBG_CLEAR) {
                        TabLayout.Tab tabAt = tabLayout.getTabAt(i5);
                        if (tabAt != null && (customView = tabAt.getCustomView()) != null) {
                            customView.setBackgroundTintList(colorStateList);
                            if (customView instanceof TextView) {
                                ((TextView) customView).setTextColor(i4);
                            }
                        }
                    }
                }
            };
            runnable.run();
            tabLayout.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: swipe.LSHook.2
                @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                public void onGlobalLayout() {
                    runnable.run();
                }
            });
        }
    }

    private static void tintMoreCandidateSelectedTab(View view) {
        View viewFindViewById = view.findViewById(Resolved.RES_MORE_CANDIDATE_TAB_CONTAINER);
        if (viewFindViewById instanceof ViewGroup) {
            ColorStateList colorStateListValueOf = ColorStateList.valueOf(toolbarIconBgColor());
            ViewGroup viewGroup = (ViewGroup) viewFindViewById;
            for (int i = IVRBG_ORIGINAL; i < viewGroup.getChildCount(); i += IVRBG_CLEAR) {
                View childAt = viewGroup.getChildAt(i);
                if (childAt.getBackground() != null) {
                    childAt.setBackgroundTintList(colorStateListValueOf);
                }
            }
        }
    }

    private static int toolbarIconBgColor() {
        Object objCallAppStaticR = callAppStaticR(THEME, "getToolbarIconBgColor");
        boolean z = objCallAppStaticR instanceof Number;
        int iIntValue = z ? ((Number) objCallAppStaticR).intValue() : IVRBG_ORIGINAL;
        if (firstTimeFor("toolbar_icon_bg.value")) {
            Log.i(TAG, "[cfg] toolbar_icon_bg = 0x" + Integer.toHexString(iIntValue) + (z ? "" : "（取不到 → 回退透明）"));
        }
        return iIntValue;
    }

    private static Method tryDeclared(Class<?> cls, String str, Class<?>[] clsArr) {
        try {
            return cls.getDeclaredMethod(str, clsArr);
        } catch (NoSuchMethodException e) {
            return null;
        }
    }

    private static Class<?> unbox(Class<?> cls) {
        return cls == Integer.class ? Integer.TYPE : cls == Boolean.class ? Boolean.TYPE : cls == Long.class ? Long.TYPE : cls == Float.class ? Float.TYPE : cls == Double.class ? Double.TYPE : cls == Short.class ? Short.TYPE : cls == Byte.class ? Byte.TYPE : cls == Character.class ? Character.TYPE : cls;
    }

    private static String vis(Object obj) {
        return obj instanceof View ? String.valueOf(((View) obj).getVisibility()) : obj == null ? "null" : "非View";
    }

    private static void watchSearchVisibility(final RelativeLayout relativeLayout, View view) {
        synchronized (SEARCH_HIDE_WATCH) {
            if (SEARCH_HIDE_WATCH.containsKey(view)) {
                return;
            }
            SEARCH_HIDE_WATCH.put(view, Boolean.TRUE);
            bindPreDraw(view, new PreDrawTick() { // from class: swipe.LSHook.104
                @Override // swipe.LSHook.PreDrawTick
                public final void onTick(View view2) {
                    LSHook.lambda$watchSearchVisibility$0(relativeLayout, view2);
                }
            });
            view.setVisibility(IVRBG_ORIGINAL);
        }
    }

    private static boolean wordSegPanelShowing() {
        Object appStaticFieldResolved = getAppStaticFieldResolved("w8.l#b");
        if (!(appStaticFieldResolved instanceof View)) {
            return false;
        }
        View view = (View) appStaticFieldResolved;
        return view.getVisibility() == 0 && view.isShown();
    }

    public Object onCall(Object[] objArr) throws Throwable {
        Throwable th;
        Object objInvoke;
        callCount += IVRBG_CLEAR;
        boolean zSkipListContains = skipListContains(this.tag);
        Method method = this.backup;
        if (method == null) {
            Log.e(TAG, "[" + this.tag + "] backup 为空，无法调回原方法");
            return defaultValue();
        }
        if (!argsShapeOk(objArr)) {
            Log.e(TAG, "[" + this.tag + "] 回调参数形状不对，跳过本次调用：期望 " + this.expectedArity + " 个（" + (this.targetStatic ? "静态" : "实例，args[0] 应为 this") + "），实际 " + (objArr == null ? "null" : String.valueOf(objArr.length)) + describeArgs(objArr));
            return defaultValue();
        }
        Before before = zSkipListContains ? null : this.before;
        if (before != null) {
            Decision decision = new Decision();
            try {
                before.before(objArr, decision);
            } catch (Throwable th2) {
                Log.e(TAG, "[" + this.tag + "] before 动作异常", th2);
            }
            if (decision.handled) {
                Object objCheckedReturn = checkedReturn(decision.value);
                if (VERBOSE) {
                    Log.i(TAG, "[" + this.tag + "] before 拦截，跳过原方法，返回 " + objCheckedReturn);
                }
                return objCheckedReturn;
            }
        }
        try {
            objInvoke = this.targetStatic ? method.invoke(null, objArr) : method.invoke(objArr[IVRBG_ORIGINAL], Arrays.copyOfRange(objArr, IVRBG_CLEAR, objArr.length));
            th = null;
        } catch (Throwable th3) {
            th = th3;
            objInvoke = null;
        }
        Action action = zSkipListContains ? null : this.after;
        if (action != null) {
            try {
                action.after(objArr);
            } catch (Throwable th4) {
                Log.e(TAG, "[" + this.tag + "] after 动作异常", th4);
            }
        }
        if (th == null) {
            return objInvoke;
        }
        Log.e(TAG, "[" + this.tag + "] 调用原方法抛出异常，原样往外传", th);
        throw th;
    }
}
