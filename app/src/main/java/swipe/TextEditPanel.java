package swipe;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.inputmethodservice.InputMethodService;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.view.inputmethod.InputConnection;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.bytedance.android.doubaoime.ImeService;
import com.bytedance.android.doubaoime.KeyboardJni;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import work.doubao.gesture.runtime.Bridge;

/** 文字编辑面板：复用豆包原生工具栏槽位，并挂到原生键盘子面板容器中显示。 */
public class TextEditPanel {
    public static final String ACTION_KEY = "textedit";
    public static final String CFG_TOOLBAR_ICON = "text_edit_toolbar_icon";
    public static final String NATIVE_TOOLBAR_BUTTON = "btn_toolbar_voice_send";
    private static final String BUTTON_NAME = NATIVE_TOOLBAR_BUTTON;
    private static final String PREFS = "doubao_text_edit_toolbar_state";
    private static final String PREF_BUTTON_KEY = "button_key";
    private static final String PREF_REMOVED = "removed";
    private static final String PREF_USER_ORDERED = "user_ordered";
    private static final int RES_MAIN_CONTAINER = 0x7f0a04b0;
    private static final int RES_NATIVE_CANDIDATE_BAR = 0x7f0a058c;
    private static final String TAG_PANEL = "doubao_text_edit_panel";
    private static final String TAG_INDICATOR = "doubao_text_edit_indicator";
    private static final String TAG_ICON = "doubao_text_edit_icon";

    private static WeakReference<View> lastIdleToolbar = new WeakReference<>(null);
    private static WeakReference<View> lastKeyboardRoot = new WeakReference<>(null);
    private static WeakReference<View> lastOverlay = new WeakReference<>(null);
    private static WeakReference<View> lastIconButton = new WeakReference<>(null);
    private static WeakReference<View> lastPanelHost = new WeakReference<>(null);
    private static WeakReference<View> lastToolbarHost = new WeakReference<>(null);
    private static WeakReference<View> lastIndicator = new WeakReference<>(null);
    private static WeakReference<InputViewRoot> lastInputRoot = new WeakReference<>(null);
    private static WeakReference<View> lastAttachedIdle = new WeakReference<>(null);
    private static final ThreadLocal<Boolean> GRID_LABEL_GUARD = new ThreadLocal<>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static Runnable repeatRunnable;
    private static boolean selectMode = false;
    private static int selectionAnchor = -1;
    private static TextView selectLabel;
    private static View selectCenterView;
    private static boolean consumeToolbarTouch = false;
    private static boolean suppressNextToolbarClick = false;

    public static boolean isEnabled() {
        return !"false".equals(SwipeManager.getConfigValue(CFG_TOOLBAR_ICON));
    }

    public static boolean isOpen() {
        View overlay = lastOverlay.get();
        return overlay != null && overlay.getParent() != null
                && overlay.getVisibility() == View.VISIBLE;
    }

    public static void onIdleToolbarRefreshed(Object candidateIdleView) {
        if (!(candidateIdleView instanceof View)) return;
        View view = (View) candidateIdleView;
        lastIdleToolbar = new WeakReference<>(view);
        attachIdleLifecycleHooks(view);
        if (isOpen()) positionOverlay();
    }

    private static void attachIdleLifecycleHooks(final View idleView) {
        if (lastAttachedIdle.get() == idleView) return;
        lastAttachedIdle = new WeakReference<>(idleView);
        idleView.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override
            public void onLayoutChange(View v, int l, int t, int r, int b,
                                       int ol, int ot, int or, int ob) {
                if (isOpen()) positionOverlay();
            }
        });
        idleView.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override
            public void onViewAttachedToWindow(View v) {
                if (isOpen()) positionOverlay();
            }
            @Override
            public void onViewDetachedFromWindow(View v) {
                closeNow();
            }
        });
    }

    public static void refreshToolbarIcon() {
        View icon = lastIconButton.get();
        if (icon != null) icon.invalidate();
    }

    public static Object injectToolbarConfig(Object config) {
        if (!isEnabled() || config == null) return config;
        try {
            Class<?> configClass = config.getClass();
            Field listField = configClass.getDeclaredField("a");
            listField.setAccessible(true);
            Object rawList = listField.get(config);
            if (!(rawList instanceof List)) return config;
            List<?> source = (List<?>) rawList;
            SharedPreferences prefs = prefs();
            boolean removed = prefs != null && prefs.getBoolean(PREF_REMOVED, false);
            boolean userOrdered = prefs != null && prefs.getBoolean(PREF_USER_ORDERED, false);

            Object existing = null;
            int existingIndex = -1;
            for (int i = 0; i < source.size(); i++) {
                Object item = source.get(i);
                if (BUTTON_NAME.equals(readField(item, "a"))) {
                    existing = item;
                    existingIndex = i;
                    break;
                }
            }

            ArrayList<Object> out = new ArrayList<>();
            boolean changed = false;
            if (removed) {
                if (existing == null || !readBooleanField(existing, "c")) return config;
                for (int i = 0; i < source.size(); i++) {
                    Object item = source.get(i);
                    if (i == existingIndex) out.add(cloneButton(existing, false));
                    else out.add(item);
                }
                changed = true;
            } else if (!userOrdered) {
                Object model = existing != null
                        ? cloneButton(existing, true)
                        : createButtonModel(config, true);
                out.add(model);
                for (int i = 0; i < source.size(); i++) {
                    if (i != existingIndex) out.add(source.get(i));
                }
                changed = existing == null || existingIndex != 0 || !readBooleanField(existing, "c");
            } else {
                boolean found = false;
                for (int i = 0; i < source.size(); i++) {
                    Object item = source.get(i);
                    if (i == existingIndex) {
                        found = true;
                        if (readBooleanField(item, "c")) {
                            out.add(item);
                        } else {
                            out.add(cloneButton(item, true));
                            changed = true;
                        }
                    } else {
                        out.add(item);
                    }
                }
                if (!found) {
                    out.add(0, createButtonModel(config, true));
                    changed = true;
                }
            }
            if (!changed) return config;
            Field alignmentField = configClass.getDeclaredField("b");
            alignmentField.setAccessible(true);
            int alignment = alignmentField.getInt(config);
            Constructor<?> ctor = configClass.getDeclaredConstructor(List.class, int.class);
            ctor.setAccessible(true);
            return ctor.newInstance(out, alignment);
        } catch (Throwable error) {
            Bridge.logError("text edit toolbar config", error);
            return config;
        }
    }

    public static void onToolbarReordered(Object names) {
        if (!(names instanceof List)) return;
        List<?> list = (List<?>) names;
        if (!list.contains(BUTTON_NAME)) return;
        SharedPreferences prefs = prefs();
        if (prefs != null) {
            prefs.edit().putBoolean(PREF_USER_ORDERED, true)
                    .putBoolean(PREF_REMOVED, false).apply();
        }
    }

    public static void onToolbarButtonVisibilityChanged(String buttonName, boolean added) {
        if (!BUTTON_NAME.equals(buttonName)) return;
        SharedPreferences prefs = prefs();
        if (prefs != null) {
            prefs.edit().putBoolean(PREF_REMOVED, !added).apply();
        }
    }

    public static boolean handleToolbarButtonClick(String buttonName, Context context) {
        if (!isEnabled() || !BUTTON_NAME.equals(buttonName) || context == null) return false;
        vibrate();
        toggle(context);
        return true;
    }

    public static boolean interceptToolbarTouch(Object host, MotionEvent event) {
        if (event == null) return false;
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            if (isOpen()) {
                closeNow();
                consumeToolbarTouch = true;
                suppressNextToolbarClick = true;
                return true;
            }
            consumeToolbarTouch = false;
            suppressNextToolbarClick = false;
            return false;
        }
        if (consumeToolbarTouch) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                consumeToolbarTouch = false;
            }
            return true;
        }
        return false;
    }

    public static boolean consumeToolbarClickSuppression() {
        if (!suppressNextToolbarClick) return false;
        suppressNextToolbarClick = false;
        return true;
    }

    public static void applyToolbarIcon(ImageView iconView, String buttonName) {
        if (iconView == null || !isEnabled() || !BUTTON_NAME.equals(buttonName)) return;
        iconView.setImageDrawable(new CursorIconDrawable(iconView.getContext()));
        iconView.setTag(TAG_ICON);
        iconView.setContentDescription("文字编辑");
        lastIconButton = new WeakReference<>(iconView);
    }

    public static void onToolbarGridItem(Object itemView, String key) {
        if (itemView == null || !isEnabled() || !BUTTON_NAME.equals(key)) return;
        try {
            Method setLabel = itemView.getClass().getMethod("setLabel", String.class);
            setLabel.invoke(itemView, "文字编辑");
        } catch (Throwable ignored) {
        }
    }

    public static void onToolbarGridLabel(Object itemView) {
        if (itemView == null || !isEnabled()) return;
        if (Boolean.TRUE.equals(GRID_LABEL_GUARD.get())) return;
        try {
            Method getIdKey = itemView.getClass().getMethod("getIdKey");
            Object key = getIdKey.invoke(itemView);
            if (!BUTTON_NAME.equals(key)) return;
            Method setLabel = itemView.getClass().getMethod("setLabel", String.class);
            GRID_LABEL_GUARD.set(Boolean.TRUE);
            try {
                setLabel.invoke(itemView, "文字编辑");
            } finally {
                GRID_LABEL_GUARD.remove();
            }
        } catch (Throwable ignored) {
        }
    }

    public static void onToolbarGridIcon(Object itemView) {
        if (itemView == null || !isEnabled()) return;
        try {
            Method getIdKey = itemView.getClass().getMethod("getIdKey");
            Object key = getIdKey.invoke(itemView);
            if (!BUTTON_NAME.equals(key)) return;
            Field iconField = itemView.getClass().getField("a");
            Object iconView = iconField.get(itemView);
            if (iconView instanceof ImageView) {
                ((ImageView) iconView).setImageDrawable(
                        new CursorIconDrawable(((ImageView) iconView).getContext()));
            }
        } catch (Throwable ignored) {
        }
    }

    private static Object createButtonModel(Object config, boolean visible) throws Exception {
        Class<?> modelClass = Class.forName("fm.b", false, config.getClass().getClassLoader());
        int iconRes = 0;
        Integer disabledRes = null;
        try {
            Field iconMapField = config.getClass().getDeclaredField("c");
            iconMapField.setAccessible(true);
            Object iconMap = iconMapField.get(null);
            if (iconMap instanceof java.util.Map) {
                Object value = ((java.util.Map<?, ?>) iconMap).get(BUTTON_NAME);
                if (value instanceof Integer) iconRes = (Integer) value;
            }
            Field disabledMapField = config.getClass().getDeclaredField("d");
            disabledMapField.setAccessible(true);
            Object disabledMap = disabledMapField.get(null);
            if (disabledMap instanceof java.util.Map) {
                Object value = ((java.util.Map<?, ?>) disabledMap).get(BUTTON_NAME);
                if (value instanceof Integer) disabledRes = (Integer) value;
            }
        } catch (Throwable ignored) {
        }
        if (iconRes == 0) iconRes = 0x7f080372;
        Constructor<?> ctor = modelClass.getDeclaredConstructor(
                int.class, Integer.class, boolean.class, String.class);
        ctor.setAccessible(true);
        return ctor.newInstance(iconRes, disabledRes, visible, BUTTON_NAME);
    }

    private static Object cloneButton(Object item, boolean visible) throws Exception {
        Class<?> modelClass = item.getClass();
        int iconRes = readIntField(item, "b");
        Object disabledRaw = readField(item, "d");
        Integer disabledRes = disabledRaw instanceof Integer ? (Integer) disabledRaw : null;
        String name = String.valueOf(readField(item, "a"));
        Constructor<?> ctor = modelClass.getDeclaredConstructor(
                int.class, Integer.class, boolean.class, String.class);
        ctor.setAccessible(true);
        return ctor.newInstance(iconRes, disabledRes, visible, name);
    }

    private static Object readField(Object target, String name) throws Exception {
        Field field = target.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.get(target);
    }

    private static boolean readBooleanField(Object target, String name) throws Exception {
        Object value = readField(target, name);
        return value instanceof Boolean && (Boolean) value;
    }

    private static int readIntField(Object target, String name) throws Exception {
        Object value = readField(target, name);
        return value instanceof Integer ? (Integer) value : 0;
    }

    private static SharedPreferences prefs() {
        Context context = getAppContext();
        if (context == null) {
            View idle = lastIdleToolbar.get();
            if (idle != null) context = idle.getContext().getApplicationContext();
        }
        if (context == null) return null;
        SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        if (!BUTTON_NAME.equals(prefs.getString(PREF_BUTTON_KEY, null))) {
            prefs.edit().putString(PREF_BUTTON_KEY, BUTTON_NAME)
                    .putBoolean(PREF_REMOVED, false)
                    .putBoolean(PREF_USER_ORDERED, false).apply();
        }
        return prefs;
    }

    private static final class CursorIconDrawable extends Drawable {
        private final Context context;

        CursorIconDrawable(Context context) {
            super();
            this.context = context;
        }

        @Override
        public void draw(Canvas canvas) {
            android.graphics.Rect bounds = getBounds();
            drawCursorIcon(canvas, bounds.width(), bounds.height(), context.getResources());
        }

        @Override
        public void setAlpha(int alpha) {
        }

        @Override
        public void setColorFilter(android.graphics.ColorFilter colorFilter) {
        }

        @Override
        public int getOpacity() {
            return android.graphics.PixelFormat.TRANSLUCENT;
        }
    }

    private static void drawCursorIcon(Canvas canvas, int w, int h, android.content.res.Resources res) {
        if (w == 0 || h == 0) return;
        boolean dark = ThemeManager.isDarkMode();
        boolean selected = isOpen();
        float density = res.getDisplayMetrics().density;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(selected ? Color.rgb(110, 122, 255) : (dark ? 0xFFE8E8EE : 0xFF5B5968));
        p.setStrokeWidth(1.8f * density);
        float cx = w * 0.5f;
        float cy = h * 0.5f;
        float half = 8.5f * density;
        canvas.drawLine(cx, cy - half, cx, cy + half, p);
        float cap = 3f * density;
        canvas.drawLine(cx - cap, cy - half, cx + cap, cy - half, p);
        canvas.drawLine(cx - cap, cy + half, cx + cap, cy + half, p);
        float ax = 8.5f * density;
        Path left = new Path();
        left.moveTo(cx - ax, cy - 3.4f * density);
        left.lineTo(cx - ax - 3.6f * density, cy);
        left.lineTo(cx - ax, cy + 3.4f * density);
        Path right = new Path();
        right.moveTo(cx + ax, cy - 3.4f * density);
        right.lineTo(cx + ax + 3.6f * density, cy);
        right.lineTo(cx + ax, cy + 3.4f * density);
        canvas.drawPath(left, p);
        canvas.drawPath(right, p);
        if (selected) {
            p.setStrokeWidth(1.4f * density);
            p.setColor(Color.argb(170, 110, 122, 255));
            canvas.drawCircle(cx, cy, Math.min(w, h) * 0.45f, p);
        }
    }

    private static void drawGlyph(Canvas canvas, View view, String glyph) {
        int w = view.getWidth();
        int h = view.getHeight();
        if (w == 0 || h == 0) return;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(ThemeManager.isDarkMode() ? 0xFFE0DFE8 : 0xFF6A6874);
        float density = view.getResources().getDisplayMetrics().density;
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(1.9f * density);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        if ("backspace".equals(glyph)) {
            float left = w * 0.22f, right = w * 0.77f, top = h * 0.28f, bottom = h * 0.72f;
            Path path = new Path();
            path.moveTo(left, h * 0.5f);
            path.lineTo(left + 6 * density, top);
            path.lineTo(right, top);
            path.lineTo(right, bottom);
            path.lineTo(left + 6 * density, bottom);
            path.close();
            canvas.drawPath(path, p);
            float mx1 = left + 11f * density, mx2 = mx1 + 6.5f * density;
            canvas.drawLine(mx1, h * 0.42f, mx2, h * 0.58f, p);
            canvas.drawLine(mx2, h * 0.42f, mx1, h * 0.58f, p);
            return;
        }
        if ("return".equals(glyph)) {
            Path path = new Path();
            float left = w * 0.23f, right = w * 0.76f, top = h * 0.31f, bottom = h * 0.68f;
            path.moveTo(right, top);
            path.lineTo(right, bottom);
            path.lineTo(left, bottom);
            path.lineTo(left + 6 * density, bottom - 5 * density);
            path.moveTo(left, bottom);
            path.lineTo(left + 6 * density, bottom + 5 * density);
            canvas.drawPath(path, p);
            return;
        }
        if ("home".equals(glyph) || "end".equals(glyph)) {
            float dir = "home".equals(glyph) ? -1f : 1f;
            float cx = w * 0.5f, cy = h * 0.5f;
            float barX = cx + dir * 7f * density;
            canvas.drawLine(barX, cy - 7 * density, barX, cy + 7 * density, p);
            Path arrow = new Path();
      arrow.moveTo(cx + dir * 1.5f * density, cy - 4.5f * density);
      arrow.lineTo(cx + dir * 6f * density, cy);
      arrow.lineTo(cx + dir * 1.5f * density, cy + 4.5f * density);
            canvas.drawPath(arrow, p);
      canvas.drawLine(cx - dir * 2f * density, cy, cx + dir * 6f * density, cy, p);
            return;
        }
        float cx = w * 0.5f, cy = h * 0.5f, s = 6f * density;
        Path path = new Path();
        if ("up".equals(glyph)) {
            path.moveTo(cx - s, cy + s * 0.6f); path.lineTo(cx, cy - s * 0.4f); path.lineTo(cx + s, cy + s * 0.6f);
        } else if ("down".equals(glyph)) {
            path.moveTo(cx - s, cy - s * 0.6f); path.lineTo(cx, cy + s * 0.4f); path.lineTo(cx + s, cy - s * 0.6f);
        } else if ("left".equals(glyph)) {
            path.moveTo(cx + s * 0.6f, cy - s); path.lineTo(cx - s * 0.4f, cy); path.lineTo(cx + s * 0.6f, cy + s);
        } else {
            path.moveTo(cx - s * 0.6f, cy - s); path.lineTo(cx + s * 0.4f, cy); path.lineTo(cx - s * 0.6f, cy + s);
        }
        canvas.drawPath(path, p);
    }

    private static class GlyphView extends View {
        private final String glyph;
        GlyphView(Context context, String glyph) {
            super(context);
            this.glyph = glyph;
        }
        @Override
        protected void onDraw(Canvas canvas) {
            drawGlyph(canvas, this, glyph);
        }
    }

    private static void vibrate() {
        try {
            Class<?> ksClass = Class.forName("com.bytedance.android.input.keyboard.UserInteractiveManagerNext$KeySound");
            Class<?> kvClass = Class.forName("com.bytedance.android.input.keyboard.UserInteractiveManagerNext$KeyVibrate");
            Object ks = Enum.valueOf((Class<Enum>) ksClass.asSubclass(Enum.class), "NONE");
            Object kv = Enum.valueOf((Class<Enum>) kvClass.asSubclass(Enum.class), "FUNCTION");
            KeyboardJni.PlayKeyClick(((Enum<?>) ks).ordinal(), ((Enum<?>) kv).ordinal());
        } catch (Throwable ignored) {
        }
    }

    public static void toggle(Context context) {
        if (isOpen()) {
            close();
        } else {
            open(context);
        }
    }

    public static void open(final Context context) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                doOpen(context);
            }
        });
    }

    public static void close() {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                closeNow();
            }
        });
    }

    public static void closeNow() {
        stopRepeat();
        boolean wasOpen = isOpen();
        View overlay = lastOverlay.get();
        if (overlay != null && overlay.getParent() instanceof ViewGroup) {
            ((ViewGroup) overlay.getParent()).removeView(overlay);
        }
        lastOverlay.clear();
        View indicator = lastIndicator.get();
        if (indicator != null && indicator.getParent() instanceof ViewGroup) {
            ((ViewGroup) indicator.getParent()).removeView(indicator);
        }
        lastIndicator.clear();
        selectMode = false;
        selectionAnchor = -1;
        selectLabel = null;
        selectCenterView = null;
        if (wasOpen) restoreKeyboard();
        View button = lastIconButton.get();
        if (button != null) button.invalidate();
    }

    private static void doOpen(Context context) {
        closeNow();
        View root = resolveKeyboardRoot();
        if (root == null) return;
        InputViewRoot inputRoot = resolveInputViewRoot(root);
        ViewGroup container = resolveMainContainer(root, inputRoot);
        if (container == null) return;
        View toolbar = resolveToolbar(root, inputRoot, container);
        View keyboardView = resolveKeyboardView(inputRoot, container);
        lastKeyboardRoot = new WeakReference<>(keyboardView);
        lastInputRoot = new WeakReference<>(inputRoot);
        lastPanelHost = new WeakReference<>(container);
        lastToolbarHost = new WeakReference<>(toolbar);
        View idle = findIdleToolbar(root);
        if (idle != null) lastIdleToolbar = new WeakReference<>(idle);

        selectMode = false;
        selectionAnchor = -1;

        View content = isLandscapeLayout(context)
                ? buildLandscapePanelContent(context)
                : buildPanelContent(context);
        content.setTag(TAG_PANEL);
        lastOverlay = new WeakReference<>(content);
        RelativeLayout.LayoutParams panelLp = new RelativeLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        panelLp.topMargin = toolbarHeight(toolbar, inputRoot);
        container.addView(content, panelLp);
        showSubView(inputRoot, content);

        View indicator = new IndicatorView(context);
        indicator.setTag(TAG_INDICATOR);
        RelativeLayout.LayoutParams indicatorLp = new RelativeLayout.LayoutParams(
                dp(context, 12), dp(context, 12));
        container.addView(indicator, indicatorLp);
        lastIndicator = new WeakReference<>(indicator);
        positionOverlay();
        content.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override
            public void onLayoutChange(View v, int l, int t, int r, int b,
                                       int ol, int ot, int or, int ob) {
                if (isOpen()) positionOverlay();
            }
        });
        View button = lastIconButton.get();
        if (button != null) button.invalidate();
    }

    private static View resolveKeyboardRoot() {
        ImeService service = KeyboardJni.getService();
        if (service != null) {
            try {
                View decor = service.getWindow().getWindow().getDecorView();
                View whole = decor.findViewById(Resolved.RES_KEYBOARD_WHOLE);
                if (whole != null) return whole;
            } catch (Throwable ignored) {
            }
        }
        InputViewRoot ivr = CustomToolbar.inst;
        if (ivr != null) {
            View whole = ivr.findViewById(Resolved.RES_KEYBOARD_WHOLE);
            return whole != null ? whole : ivr;
        }
        View idle = lastIdleToolbar.get();
        if (idle != null) {
            View whole = findAncestorWithId(idle, Resolved.RES_KEYBOARD_WHOLE);
            return whole != null ? whole : idle;
        }
        return null;
    }

    private static InputViewRoot resolveInputViewRoot(View root) {
        ViewParent parent = root.getParent();
        while (parent instanceof View) {
            if (parent instanceof InputViewRoot) return (InputViewRoot) parent;
            parent = parent.getParent();
        }
        if (root instanceof InputViewRoot) return (InputViewRoot) root;
        if (CustomToolbar.inst != null) return CustomToolbar.inst;
        return null;
    }

    private static ViewGroup resolveMainContainer(View root, InputViewRoot inputRoot) {
        View container = inputRoot != null ? inputRoot.findViewById(RES_MAIN_CONTAINER) : null;
        if (container == null) container = root.findViewById(RES_MAIN_CONTAINER);
        return container instanceof ViewGroup ? (ViewGroup) container : null;
    }

    private static View resolveToolbar(View root, InputViewRoot inputRoot, ViewGroup container) {
        View toolbar = container.findViewById(RES_NATIVE_CANDIDATE_BAR);
        if (toolbar == null && inputRoot != null) {
            toolbar = inputRoot.findViewById(RES_NATIVE_CANDIDATE_BAR);
        }
        if (toolbar == null) toolbar = root.findViewById(RES_NATIVE_CANDIDATE_BAR);
        return toolbar;
    }

    private static View resolveKeyboardView(InputViewRoot inputRoot, ViewGroup container) {
        if (inputRoot != null) {
            try {
                Field field = inputRoot.getClass().getDeclaredField("o");
                field.setAccessible(true);
                Object value = field.get(inputRoot);
                if (value instanceof View) return (View) value;
            } catch (Throwable ignored) {
            }
        }
        return findViewBySimpleName(container, "KeyboardView");
    }

    private static void showSubView(InputViewRoot inputRoot, View target) {
        if (inputRoot == null || target == null) return;
        try {
            Method method = inputRoot.getClass().getDeclaredMethod(
                    "L0", ViewGroup.class, boolean.class);
            method.setAccessible(true);
            method.invoke(inputRoot, target, true);
        } catch (Throwable error) {
            Bridge.logError("text edit show sub view", error);
        }
    }

    private static void restoreKeyboard() {
        View keyboard = lastKeyboardRoot.get();
        if (keyboard == null) return;
        InputViewRoot inputRoot = lastInputRoot.get();
        if (inputRoot != null) {
            showSubView(inputRoot, keyboard);
        } else {
            keyboard.setVisibility(View.VISIBLE);
        }
    }

    private static View findAncestorWithId(View view, int id) {
        ViewParent p = view.getParent();
        while (p instanceof View) {
            View v = (View) p;
            if (v.getId() == id) return v;
            p = v.getParent();
        }
        return null;
    }

    private static View findIdleToolbar(View root) {
        View cached = lastIdleToolbar.get();
        if (cached != null && cached.getContext() == root.getContext()) return cached;
        return findViewBySimpleName(root, "CandidateIdleView");
    }

    private static View findViewBySimpleName(View view, String simpleName) {
        if (view.getClass().getName().endsWith("." + simpleName)) return view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                View found = findViewBySimpleName(group.getChildAt(i), simpleName);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static void positionOverlay() {
        View overlay = lastOverlay.get();
        View indicator = lastIndicator.get();
        if (overlay == null || !(overlay.getParent() instanceof ViewGroup)) return;
        ViewGroup parent = (ViewGroup) overlay.getParent();
        View toolbar = lastToolbarHost.get();
        InputViewRoot inputRoot = lastInputRoot.get();
        int top = toolbarHeight(toolbar, inputRoot);
        ViewGroup.LayoutParams raw = overlay.getLayoutParams();
        RelativeLayout.LayoutParams lp = raw instanceof RelativeLayout.LayoutParams
                ? (RelativeLayout.LayoutParams) raw
                : new RelativeLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        lp.width = ViewGroup.LayoutParams.MATCH_PARENT;
        lp.height = parent.getHeight() > top
                ? parent.getHeight() - top : ViewGroup.LayoutParams.MATCH_PARENT;
        lp.leftMargin = 0;
        lp.rightMargin = 0;
        lp.topMargin = top;
        overlay.setLayoutParams(lp);

        if (indicator != null) {
            int size = dp(parent.getContext(), 12);
            RelativeLayout.LayoutParams ilp = indicator.getLayoutParams() instanceof RelativeLayout.LayoutParams
                    ? (RelativeLayout.LayoutParams) indicator.getLayoutParams()
                    : new RelativeLayout.LayoutParams(size, size);
            ilp.width = size;
            ilp.height = size;
            ilp.topMargin = Math.max(0, top - size / 2);
            ilp.leftMargin = computeIndicatorLeft(parent, toolbar, size);
            indicator.setLayoutParams(ilp);
            indicator.bringToFront();
        }
    }

    private static int toolbarHeight(View toolbar, InputViewRoot inputRoot) {
        if (toolbar != null) {
            if (toolbar.getHeight() > 0) return toolbar.getHeight();
            if (toolbar.getLayoutParams() != null && toolbar.getLayoutParams().height > 0) {
                return toolbar.getLayoutParams().height;
            }
        }
        if (inputRoot != null) {
            try {
                Method method = inputRoot.getClass().getDeclaredMethod("E");
                method.setAccessible(true);
                Object value = method.invoke(inputRoot);
                if (value instanceof Integer && (Integer) value > 0) return (Integer) value;
            } catch (Throwable ignored) {
            }
        }
        Context context = toolbar != null ? toolbar.getContext() : getAppContext();
        return context != null ? dp(context, 48) : 0;
    }

    private static int computeIndicatorLeft(ViewGroup parent, View toolbar, int size) {
        View icon = findToolbarIcon(toolbar);
        if (icon != null && icon.getWidth() > 0) {
            int[] ir = new int[2];
            int[] pr = new int[2];
            icon.getLocationInWindow(ir);
            parent.getLocationInWindow(pr);
            int center = ir[0] - pr[0] + icon.getWidth() / 2;
            int max = Math.max(0, parent.getWidth() - size);
            return Math.max(0, Math.min(center - size / 2, max));
        }
        return Math.max(0, (parent.getWidth() - size) / 2);
    }

    private static View findToolbarIcon(View toolbar) {
        if (toolbar == null) return null;
        View byTag = findViewByTag(toolbar, TAG_ICON);
        return byTag != null ? byTag : findViewByContentDescription(toolbar, BUTTON_NAME);
    }

    private static View findViewByTag(View view, Object tag) {
        if (tag.equals(view.getTag()) && view.getWidth() > 0) return view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                View found = findViewByTag(group.getChildAt(i), tag);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static View findViewByContentDescription(View view, String description) {
        CharSequence value = view.getContentDescription();
        if (value != null && description.contentEquals(value) && view.getWidth() > 0) return view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                View found = findViewByContentDescription(group.getChildAt(i), description);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static final class IndicatorView extends View {
        IndicatorView(Context context) {
            super(context);
        }
        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth(), h = getHeight();
            boolean dark = ThemeManager.isDarkMode();
            float strokePx = dp(getContext(), 1);
            Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
            fill.setColor(dark ? 0xFF202026 : 0xFFF8F8FA);
            Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setStrokeWidth(strokePx);
            stroke.setColor(dark ? 0x33FFFFFF : 0x22000000);
            Path path = new Path();
            path.moveTo(w / 2, strokePx / 2);
            path.lineTo(w - strokePx, h - strokePx / 2);
            path.lineTo(strokePx, h - strokePx / 2);
            path.close();
            canvas.drawPath(path, fill);
            canvas.drawPath(path, stroke);
        }
    }

    private static View buildPanelContent(final Context context) {
        FrameLayout holder = new FrameLayout(context);
        applySurfaceColor(holder);
        holder.setClickable(true);
        holder.setFocusable(true);

        LinearLayout body = new LinearLayout(context);
        body.setOrientation(LinearLayout.HORIZONTAL);
        body.setGravity(Gravity.CENTER_VERTICAL);
        body.setPadding(dp(context, 14), dp(context, 12), dp(context, 14), dp(context, 12));
        holder.addView(body, new FrameLayout.LayoutParams(-1, -1));

        FrameLayout padArea = new FrameLayout(context);
        LinearLayout.LayoutParams padLp = new LinearLayout.LayoutParams(0, -1, 1.06f);
        padLp.setMargins(dp(context, 4), dp(context, 4), dp(context, 8), dp(context, 4));
        body.addView(padArea, padLp);

        int padSize = dp(context, 170);
        FrameLayout padViewport = new ScaledSquareLayout(context, padSize);
        padArea.addView(padViewport, new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER));
        FrameLayout padStage = new FrameLayout(context);
        padViewport.addView(padStage, new FrameLayout.LayoutParams(padSize, padSize, Gravity.CENTER));

        View ring = new View(context) {
            @Override
            protected void onDraw(Canvas canvas) {
                int w = getWidth(), h = getHeight();
                if (w == 0 || h == 0) return;
                float cx = w * 0.5f, cy = h * 0.51f;
                float radius = Math.min(w * 0.49f, h * 0.44f);
                Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(dp(context, 1));
                paint.setColor(ThemeManager.isDarkMode() ? 0x2EFFFFFF : 0x1A000000);
                canvas.drawCircle(cx, cy, radius, paint);
            }
        };
        padStage.addView(ring, new FrameLayout.LayoutParams(-1, -1));

        addArrowZone(context, padStage, "up", Gravity.TOP | Gravity.CENTER_HORIZONTAL, new Runnable() {
            public void run() { moveVertical(true); }
        });
        addArrowZone(context, padStage, "down", Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL, new Runnable() {
            public void run() { moveVertical(false); }
        });
        addArrowZone(context, padStage, "left", Gravity.START | Gravity.CENTER_VERTICAL, new Runnable() {
            public void run() { moveHorizontal(true); }
        });
        addArrowZone(context, padStage, "right", Gravity.END | Gravity.CENTER_VERTICAL, new Runnable() {
            public void run() { moveHorizontal(false); }
        });

        LinearLayout centerCircle = new LinearLayout(context);
        centerCircle.setOrientation(LinearLayout.VERTICAL);
        centerCircle.setGravity(Gravity.CENTER);
        selectLabel = new TextView(context);
        selectLabel.setText("选择");
        selectLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        selectLabel.setGravity(Gravity.CENTER);
        centerCircle.addView(selectLabel, new LinearLayout.LayoutParams(-2, -2));
        centerCircle.setClickable(true);
        centerCircle.setFocusable(true);
        centerCircle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                vibrate();
                toggleSelectMode();
                styleSelectCenter(centerCircle);
            }
        });
        int centerSize = dp(context, 66);
        FrameLayout.LayoutParams centerLp = new FrameLayout.LayoutParams(centerSize, centerSize, Gravity.CENTER);
        padStage.addView(centerCircle, centerLp);
        selectCenterView = centerCircle;
        styleSelectCenter(centerCircle);

        int smallSize = dp(context, 44);
        FrameLayout homeBtn = createCircleIconButton(context, "home", new Runnable() {
            public void run() { moveLineEdge(true); }
        });
        FrameLayout.LayoutParams homeLp = new FrameLayout.LayoutParams(smallSize, smallSize, Gravity.BOTTOM | Gravity.START);
        padStage.addView(homeBtn, homeLp);
        FrameLayout endBtn = createCircleIconButton(context, "end", new Runnable() {
            public void run() { moveLineEdge(false); }
        });
        FrameLayout.LayoutParams endLp = new FrameLayout.LayoutParams(smallSize, smallSize, Gravity.BOTTOM | Gravity.END);
        padStage.addView(endBtn, endLp);

        LinearLayout rightCol = new LinearLayout(context);
        rightCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams rightLp = new LinearLayout.LayoutParams(0, -1, 1f);
        rightLp.leftMargin = dp(context, 8);
        body.addView(rightCol, rightLp);

        addGridRow(context, rightCol, buildTextCell(context, "全选", new Runnable() {
            public void run() { selectAll(); }
        }), buildIconCell(context, "backspace", "删除，上滑清空", true, new Runnable() {
            public void run() { backspace(); }
        }, new Runnable() {
            public void run() { deleteAll(); }
        }));
        addGridRow(context, rightCol, buildTextCell(context, "复制", new Runnable() {
            public void run() { copySelection(); }
        }), buildIconCell(context, "return", "换行", false, new Runnable() {
            public void run() { newline(); }
        }));
        addGridRow(context, rightCol, buildTextCell(context, "粘贴", new Runnable() {
            public void run() { paste(); }
        }), buildTextCell(context, "剪贴板", new Runnable() {
            public void run() { toggleClipboardPanel(); }
        }));
        return holder;
    }

    private static boolean isLandscapeLayout(Context context) {
        return context.getResources().getConfiguration().orientation
                == Configuration.ORIENTATION_LANDSCAPE;
    }

    private static View buildLandscapePanelContent(final Context context) {
        FrameLayout holder = new FrameLayout(context);
        applySurfaceColor(holder);
        holder.setClickable(true);
        holder.setFocusable(true);

        LinearLayout grid = new LinearLayout(context);
        grid.setOrientation(LinearLayout.VERTICAL);
        grid.setPadding(dp(context, 14), dp(context, 12), dp(context, 14), dp(context, 12));
        holder.addView(grid, new FrameLayout.LayoutParams(-1, -1));

        addGridRow(context, grid,
                buildIconCell(context, "home", "移到开头", false, new Runnable() {
                    public void run() { moveLineEdge(true); }
                }),
                buildIconCell(context, "up", "向上移动", true, new Runnable() {
                    public void run() { moveVertical(true); }
                }),
                buildIconCell(context, "end", "移到末尾", false, new Runnable() {
                    public void run() { moveLineEdge(false); }
                }),
                buildSelectCell(context),
                buildTextCell(context, "全选", new Runnable() {
                    public void run() { selectAll(); }
                }),
                buildIconCell(context, "backspace", "删除，上滑清空", true, new Runnable() {
                    public void run() { backspace(); }
                }, new Runnable() {
                    public void run() { deleteAll(); }
                }));

        addGridRow(context, grid,
                buildIconCell(context, "left", "向左移动", true, new Runnable() {
                    public void run() { moveHorizontal(true); }
                }),
                buildIconCell(context, "down", "向下移动", true, new Runnable() {
                    public void run() { moveVertical(false); }
                }),
                buildIconCell(context, "right", "向右移动", true, new Runnable() {
                    public void run() { moveHorizontal(false); }
                }),
                buildTextCell(context, "粘贴", new Runnable() {
                    public void run() { paste(); }
                }),
                buildTextCell(context, "复制", new Runnable() {
                    public void run() { copySelection(); }
                }),
                buildTextCell(context, "剪贴板", new Runnable() {
                    public void run() { toggleClipboardPanel(); }
                }));
        return holder;
    }

    private static final class ScaledSquareLayout extends FrameLayout {
        private final int designSize;

        ScaledSquareLayout(Context context, int designSize) {
            super(context);
            this.designSize = designSize;
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int widthMode = MeasureSpec.getMode(widthMeasureSpec);
            int heightMode = MeasureSpec.getMode(heightMeasureSpec);
            int side = Math.min(MeasureSpec.getSize(widthMeasureSpec),
                    MeasureSpec.getSize(heightMeasureSpec));
            if (widthMode == MeasureSpec.UNSPECIFIED
                    || heightMode == MeasureSpec.UNSPECIFIED || side <= 0) {
                super.onMeasure(widthMeasureSpec, heightMeasureSpec);
                return;
            }
            int exactSide = MeasureSpec.makeMeasureSpec(side, MeasureSpec.EXACTLY);
            super.onMeasure(exactSide, exactSide);
        }

        @Override
        protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
            super.onLayout(changed, left, top, right, bottom);
            if (getChildCount() == 0) return;
            View content = getChildAt(0);
            float scale = Math.min(1f,
                    Math.min(getWidth(), getHeight()) / (float) designSize);
            content.setPivotX(designSize * 0.5f);
            content.setPivotY(designSize * 0.5f);
            content.setScaleX(scale);
            content.setScaleY(scale);
        }
    }

    private static void addArrowZone(Context context, FrameLayout parent, String dir, int gravity, Runnable action) {
        FrameLayout box = new FrameLayout(context);
        GlyphView icon = new GlyphView(context, dir);
        box.addView(icon, new FrameLayout.LayoutParams(-1, -1));
        box.setClickable(true);
        box.setFocusable(true);
        bindAction(box, true, action);
        int size = dp(context, 48);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(size, size, gravity);
        if (gravity == (Gravity.TOP | Gravity.CENTER_HORIZONTAL)) lp.topMargin = dp(context, 14);
        if (gravity == (Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL)) lp.bottomMargin = dp(context, 12);
        if (gravity == (Gravity.START | Gravity.CENTER_VERTICAL)) lp.leftMargin = dp(context, 12);
        if (gravity == (Gravity.END | Gravity.CENTER_VERTICAL)) lp.rightMargin = dp(context, 12);
        parent.addView(box, lp);
    }

    private static void applySurfaceColor(View view) {
        view.setBackgroundColor(ThemeManager.isDarkMode() ? 0xFF202026 : 0xFFF8F8FA);
    }

    private static void addGridRow(Context context, LinearLayout parent, View... cells) {
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(-1, 0, 1f);
        rowLp.topMargin = parent.getChildCount() == 0 ? 0 : dp(context, 8);
        parent.addView(row, rowLp);
        for (int i = 0; i < cells.length; i++) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -1, 1f);
            if (i > 0) lp.leftMargin = dp(context, 4);
            if (i < cells.length - 1) lp.rightMargin = dp(context, 4);
            row.addView(cells[i], lp);
        }
    }

    private static TextView buildTextCell(Context context, String text, Runnable action) {
        TextView tv = createTextCell(context, text);
        bindAction(tv, false, action);
        return tv;
    }

    private static TextView buildSelectCell(final Context context) {
        final TextView tv = createTextCell(context, "选择");
        tv.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                vibrate();
                toggleSelectMode();
                styleSelectCenter(tv);
            }
        });
        selectLabel = tv;
        selectCenterView = tv;
        styleSelectCenter(tv);
        return tv;
    }

    private static TextView createTextCell(Context context, String text) {
        TextView tv = new TextView(context);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        tv.setGravity(Gravity.CENTER);
        tv.setTextColor(ThemeManager.isDarkMode() ? 0xFFEAEAF0 : 0xFF666571);
        tv.setClickable(true);
        styleCard(tv, context, false);
        return tv;
    }

    private static View buildIconCell(Context context, String glyph, String desc, boolean repeatable, Runnable action) {
        return buildIconCell(context, glyph, desc, repeatable, action, null);
    }

    private static View buildIconCell(Context context, String glyph, String desc,
                                      boolean repeatable, Runnable action, Runnable swipeUp) {
        GlyphView box = new GlyphView(context, glyph);
        box.setContentDescription(desc);
        box.setClickable(true);
        styleCard(box, context, false);
        bindAction(box, repeatable, action, swipeUp);
        return box;
    }

    private static FrameLayout createCircleIconButton(Context context, String glyph, Runnable action) {
        FrameLayout box = new FrameLayout(context);
        GlyphView icon = new GlyphView(context, glyph);
        icon.setBackground(circleBackground(context));
        box.addView(icon, new FrameLayout.LayoutParams(-1, -1));
        box.setClickable(true);
        bindAction(box, false, action);
        return box;
    }

    private static GradientDrawable circleBackground(Context context) {
        GradientDrawable bg = new GradientDrawable();
        bg.setShape(GradientDrawable.OVAL);
        bg.setColor(ThemeManager.isDarkMode() ? 0xFF2B2B33 : 0xFFF8F8FA);
        bg.setStroke(dp(context, 1), ThemeManager.isDarkMode() ? 0x26FFFFFF : 0x14000000);
        return bg;
    }

    private static void styleCard(View view, Context context, boolean active) {
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(dp(context, 8));
        if (active) {
            gd.setColor(Color.rgb(108, 122, 255));
        } else {
            gd.setColor(ThemeManager.isDarkMode() ? 0xFF2B2B33 : 0xFFFFFFFF);
            gd.setStroke(dp(context, 1), ThemeManager.isDarkMode() ? 0x24FFFFFF : 0x14000000);
        }
        view.setBackground(gd);
    }

    private static void styleSelectCenter(View view) {
        Context context = view.getContext();
        if (view instanceof TextView) {
            styleCard(view, context, selectMode);
            if (selectLabel != null) {
                selectLabel.setTextColor(selectMode ? Color.WHITE
                        : (ThemeManager.isDarkMode() ? 0xFFEAEAF0 : 0xFF666571));
            }
            return;
        }
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.OVAL);
        gd.setColor(selectMode ? Color.rgb(108, 122, 255) : (ThemeManager.isDarkMode() ? 0xFF2B2B33 : 0xFFF8F8FA));
        gd.setStroke(dp(context, 1), selectMode ? Color.rgb(108, 122, 255) : (ThemeManager.isDarkMode() ? 0x2EFFFFFF : 0x1A000000));
        view.setBackground(gd);
        if (selectLabel != null) {
            selectLabel.setTextColor(selectMode ? Color.WHITE : (ThemeManager.isDarkMode() ? 0xFFDDDAE2 : 0xFF6B6A75));
        }
    }

    private static void bindAction(View view, final boolean repeatable, final Runnable action) {
        bindAction(view, repeatable, action, null);
    }

    private static void bindAction(View view, final boolean repeatable, final Runnable action,
                                   final Runnable swipeUp) {
        if (!repeatable) {
            view.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    vibrate();
                    action.run();
                }
            });
            return;
        }
        final float[] downY = new float[1];
        final boolean[] swiped = new boolean[1];
        final int threshold = dp(view.getContext(), 28);
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent event) {
                switch (event.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downY[0] = event.getRawY();
                        swiped[0] = false;
                        v.setPressed(true);
                        stopRepeat();
                        vibrate();
                        action.run();
                        Runnable r = new Runnable() {
                            @Override
                            public void run() {
                                action.run();
                                MAIN.postDelayed(this, 55L);
                            }
                        };
                        repeatRunnable = r;
                        MAIN.postDelayed(r, 320L);
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        if (swipeUp != null && !swiped[0]
                                && downY[0] - event.getRawY() >= threshold) {
                            swiped[0] = true;
                            v.setPressed(false);
                            stopRepeat();
                            vibrate();
                        }
                        return true;
                    case MotionEvent.ACTION_UP:
                        if (swiped[0] && swipeUp != null) swipeUp.run();
                        v.setPressed(false);
                        stopRepeat();
                        return true;
                    case MotionEvent.ACTION_CANCEL:
                        v.setPressed(false);
                        stopRepeat();
                        return true;
                    default:
                        return true;
                }
            }
        });
    }

    private static void stopRepeat() {
        if (repeatRunnable != null) {
            MAIN.removeCallbacks(repeatRunnable);
            repeatRunnable = null;
        }
    }

    private static int dp(Context context, float value) {
        return Math.max(1, Math.round(value * context.getResources().getDisplayMetrics().density));
    }

    private interface IcAction {
        void run(InputConnection ic);
    }

    private static void withIc(IcAction action) {
        InputConnection ic = currentIc();
        if (ic == null) return;
        try {
            action.run(ic);
        } catch (Throwable ignored) {
        }
    }

    private static InputConnection currentIc() {
        ImeService service = KeyboardJni.getService();
        if (service == null) return null;
        InputConnection ic = service.getCurrentInputConnection();
        if (ic != null) return ic;
        try {
            return ((InputMethodService) service).getCurrentInputConnection();
        } catch (Throwable t) {
            return null;
        }
    }

    private static void sendKey(InputConnection ic, int keyCode, int meta) {
        long now = SystemClock.uptimeMillis();
        ic.sendKeyEvent(new KeyEvent(now, now, KeyEvent.ACTION_DOWN, keyCode, 0, meta));
        ic.sendKeyEvent(new KeyEvent(now, now + 8, KeyEvent.ACTION_UP, keyCode, 0, meta));
    }

    private static void toggleSelectMode() {
        selectMode = !selectMode;
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                if (selectMode) {
                    ExtractedText et = ic.getExtractedText(new ExtractedTextRequest(), 0);
                    selectionAnchor = et != null ? et.selectionStart : -1;
                } else {
                    selectionAnchor = -1;
                }
            }
        });
    }

    private static void moveHorizontal(final boolean left) {
        final int delta = left ? -1 : 1;
        final int keyCode = left ? KeyEvent.KEYCODE_DPAD_LEFT : KeyEvent.KEYCODE_DPAD_RIGHT;
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                if (!selectMode) {
                    sendKey(ic, keyCode, 0);
                    return;
                }
                ExtractedText et = ic.getExtractedText(new ExtractedTextRequest(), 0);
                if (et != null && et.text != null) {
                    int len = et.text.length();
                    int anchor = selectionAnchor >= 0 && selectionAnchor <= len ? selectionAnchor : et.selectionStart;
                    anchor = Math.max(0, Math.min(len, anchor));
                    selectionAnchor = anchor;
                    int cursor = et.selectionEnd == anchor ? et.selectionStart : et.selectionEnd;
                    int next = Math.max(0, Math.min(len, cursor + delta));
                    ic.setSelection(anchor, next);
                } else {
                    sendKey(ic, keyCode, KeyEvent.META_SHIFT_ON);
                }
            }
        });
    }

    private static void moveVertical(boolean up) {
        final int keyCode = up ? KeyEvent.KEYCODE_DPAD_UP : KeyEvent.KEYCODE_DPAD_DOWN;
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                sendKey(ic, keyCode, selectMode ? KeyEvent.META_SHIFT_ON : 0);
            }
        });
    }

    private static void moveLineEdge(boolean toStart) {
        final int keyCode = toStart ? KeyEvent.KEYCODE_MOVE_HOME : KeyEvent.KEYCODE_MOVE_END;
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                sendKey(ic, keyCode, selectMode ? KeyEvent.META_SHIFT_ON : 0);
            }
        });
    }

    private static void selectAll() {
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                ic.performContextMenuAction(android.R.id.selectAll);
            }
        });
        if (selectMode) {
            selectMode = false;
            if (selectCenterView != null) styleSelectCenter(selectCenterView);
        }
    }

    private static void backspace() {
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                CharSequence sel = ic.getSelectedText(0);
                if (sel != null && sel.length() > 0) {
                    ic.commitText("", 1);
                } else {
                    sendKey(ic, KeyEvent.KEYCODE_DEL, 0);
                }
            }
        });
    }

    private static void deleteAll() {
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                boolean selected = ic.performContextMenuAction(android.R.id.selectAll);
                if (selected) {
                    ic.commitText("", 1);
                }
                ic.deleteSurroundingText(1000000, 1000000);
            }
        });
    }

    private static void copySelection() {
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                CharSequence sel = ic.getSelectedText(0);
                Context ctx = getAppContext();
                if (sel != null && sel.length() > 0 && ctx != null) {
                    ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                    if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("text", sel));
                } else {
                    ic.performContextMenuAction(android.R.id.copy);
                }
            }
        });
    }

    private static void newline() {
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                ic.commitText("\n", 1);
            }
        });
    }

    private static void paste() {
        FunctionManager.Paste();
    }

    private static Context getAppContext() {
        try {
            ImeService service = KeyboardJni.getService();
            if (service != null) return service.getApplicationContext();
        } catch (Throwable ignored) {
        }
        return Bridge.context();
    }

    private static void toggleClipboardPanel() {
        closeNow();
        FunctionManager.Clipboard();
    }
}
