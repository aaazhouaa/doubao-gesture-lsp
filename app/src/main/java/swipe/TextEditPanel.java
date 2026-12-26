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
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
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
    private static int lastBuiltOrientation = Configuration.ORIENTATION_UNDEFINED;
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
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(selected ? Color.rgb(108, 122, 255) : (dark ? 0xFFD8D8DF : 0xFF808080));
        float unit = Math.min(w, h);
        p.setStrokeWidth(unit * 0.065f);
        float cx = w * 0.5f, cy = h * 0.5f;
        float half = unit * 0.28f;
        canvas.drawLine(cx, cy - half, cx, cy + half, p);
        float cap = unit * 0.085f;
        canvas.drawLine(cx - cap, cy - half, cx + cap, cy - half, p);
        canvas.drawLine(cx - cap, cy + half, cx + cap, cy + half, p);
        float outerX = unit * 0.33f;
        float innerX = unit * 0.21f;
        float tipY = unit * 0.12f;
        Path left = new Path();
        left.moveTo(cx - innerX, cy - tipY);
        left.lineTo(cx - outerX, cy);
        left.lineTo(cx - innerX, cy + tipY);
        Path right = new Path();
        right.moveTo(cx + innerX, cy - tipY);
        right.lineTo(cx + outerX, cy);
        right.lineTo(cx + innerX, cy + tipY);
        canvas.drawPath(left, p);
        canvas.drawPath(right, p);
    }

    private static void drawGlyph(Canvas canvas, View view, String glyph) {
        int w = view.getWidth();
        int h = view.getHeight();
        if (w == 0 || h == 0) return;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        boolean dark = isDarkTheme();
        p.setColor(dark ? 0xFFF2F2F6 : 0xFF26262B);
        float density = view.getResources().getDisplayMetrics().density;
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        if ("up".equals(glyph) || "down".equals(glyph)
                || "left".equals(glyph) || "right".equals(glyph)) {
            drawSolidTriangle(canvas, w, h, glyph, p.getColor());
            return;
        }
        p.setStyle(Paint.Style.STROKE);
        float size = Math.min(w, h);
        p.setStrokeWidth(Math.max(2f * density, size * 0.052f));
        if ("backspace".equals(glyph)) {
            float iconW = size * 0.62f, iconH = size * 0.38f;
            float left = (w - iconW) * 0.5f, right = left + iconW;
            float top = (h - iconH) * 0.5f, bottom = top + iconH;
            float tip = left + iconW * 0.32f;
            Path path = new Path();
            float cy = h * 0.5f;
            path.moveTo(tip, top + iconH * 0.06f);
            path.lineTo(left + iconW * 0.04f, cy);
            path.quadTo(left - iconW * 0.02f, cy + iconH * 0.05f, left + iconW * 0.05f, cy + iconH * 0.1f);
            path.lineTo(tip, bottom - iconH * 0.06f);
            path.lineTo(right - iconH * 0.3f, bottom);
            path.quadTo(right, bottom, right, bottom - iconH * 0.3f);
            path.lineTo(right, top + iconH * 0.3f);
            path.quadTo(right, top, right - iconH * 0.3f, top);
            path.close();
            canvas.drawPath(path, p);
            float crossCx = (tip + right) * 0.5f + iconW * 0.03f;
            float cross = iconH * 0.14f;
            p.setStrokeWidth(Math.max(2f * density, Math.min(w, h) * 0.05f));
            canvas.drawLine(crossCx - cross, cy - cross, crossCx + cross, cy + cross, p);
            canvas.drawLine(crossCx + cross, cy - cross, crossCx - cross, cy + cross, p);
            return;
        }
        if ("return".equals(glyph)) {
            float cx = w * 0.5f, cy = h * 0.5f;
            float halfW = size * 0.21f;
            float left = cx - halfW, right = cx + halfW;
            float top = cy - size * 0.17f, bottom = cy + size * 0.16f;
            float wing = size * 0.095f;
            Path path = new Path();
            path.moveTo(right, top);
            path.lineTo(right, bottom);
            path.lineTo(left, bottom);
            path.moveTo(left, bottom);
            path.lineTo(left + wing, bottom - wing * 0.85f);
            path.moveTo(left, bottom);
            path.lineTo(left + wing, bottom + wing * 0.85f);
            canvas.drawPath(path, p);
            return;
        }
        if ("space".equals(glyph)) {
            float cx = w * 0.5f, cy = h * 0.5f;
            float barW = size * 0.56f, barH = size * 0.23f;
            float left = cx - barW * 0.5f, top = cy - barH * 0.5f;
            android.graphics.RectF rect = new android.graphics.RectF(
                    left, top, left + barW, top + barH);
            canvas.drawRoundRect(rect, barH * 0.34f, barH * 0.34f, p);
            return;
        }
        if ("home".equals(glyph) || "end".equals(glyph)) {
            float dir = "home".equals(glyph) ? -1f : 1f;
            float cx = w * 0.5f, cy = h * 0.5f;
            float s = Math.min(w, h) * 0.15f;
            float barX = cx + dir * s * 1.15f;
            canvas.drawLine(barX, cy - s, barX, cy + s, p);
            Path arrow = new Path();
            arrow.moveTo(cx + dir * 0.2f * s, cy - s * 0.62f);
            arrow.lineTo(cx + dir * s * 0.85f, cy);
            arrow.lineTo(cx + dir * 0.2f * s, cy + s * 0.62f);
            canvas.drawPath(arrow, p);
            canvas.drawLine(cx - dir * s * 0.4f, cy, cx + dir * s * 0.85f, cy, p);
            return;
        }
    }

    private static void drawSolidTriangle(Canvas canvas, int w, int h, String dir, int color) {
        Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        fill.setStyle(Paint.Style.FILL_AND_STROKE);
        fill.setColor(color);
        fill.setStrokeJoin(Paint.Join.ROUND);
        fill.setStrokeCap(Paint.Cap.ROUND);
        float unit = Math.min(w, h);
        fill.setStrokeWidth(unit * 0.11f);
        float cx = w * 0.5f, cy = h * 0.5f;
        float half = unit * 0.19f;
        Path path = new Path();
        if ("up".equals(dir)) {
            path.moveTo(cx, cy - half);
            path.lineTo(cx + half * 1.15f, cy + half * 0.8f);
            path.lineTo(cx - half * 1.15f, cy + half * 0.8f);
        } else if ("down".equals(dir)) {
            path.moveTo(cx, cy + half);
            path.lineTo(cx + half * 1.15f, cy - half * 0.8f);
            path.lineTo(cx - half * 1.15f, cy - half * 0.8f);
        } else if ("left".equals(dir)) {
            path.moveTo(cx - half, cy);
            path.lineTo(cx + half * 0.8f, cy - half * 1.15f);
            path.lineTo(cx + half * 0.8f, cy + half * 1.15f);
        } else {
            path.moveTo(cx + half, cy);
            path.lineTo(cx - half * 0.8f, cy - half * 1.15f);
            path.lineTo(cx - half * 0.8f, cy + half * 1.15f);
        }
        path.close();
        canvas.drawPath(path, fill);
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
        lastBuiltOrientation = Configuration.ORIENTATION_UNDEFINED;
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

    public static void onConfigurationChanged(Configuration newConfig) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                handleConfigChanged(null);
            }
        });
    }

    private static void handleConfigChanged(Configuration newConfig) {
        if (!isOpen()) return;
        int nextOrientation = resolveOrientation(null, null);
        if (nextOrientation != Configuration.ORIENTATION_PORTRAIT
                && nextOrientation != Configuration.ORIENTATION_LANDSCAPE) {
            return;
        }
        if (lastBuiltOrientation == nextOrientation) return;
        final View expectedOverlay = lastOverlay.get();
        final boolean prevSelectMode = selectMode;
        final int prevAnchor = selectionAnchor;
        MAIN.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (!isOpen() || lastOverlay.get() != expectedOverlay) return;
                // 延迟后再次读取实时屏幕方向，防止宿主延迟应用 Configuration 时拿到中间态
                int confirmed = resolveOrientation(null, null);
                if (confirmed == lastBuiltOrientation) return;
                doOpen(null, prevSelectMode, prevAnchor);
            }
        }, 100L);
    }

    private static void doOpen(Context context) {
        doOpen(context, false, -1);
    }

    private static void doOpen(Context context, boolean keepSelectMode, int keepAnchor) {
        closeNow();
        View root = resolveKeyboardRoot();
        if (root == null) return;
        InputViewRoot inputRoot = resolveInputViewRoot(root);
        ViewGroup container = resolveMainContainer(root, inputRoot);
        if (container == null) return;
        View toolbar = resolveToolbar(root, inputRoot, container);
        View keyboardView = resolveKeyboardView(inputRoot, container);
        Context serviceContext = KeyboardJni.getService();
        lastKeyboardRoot = new WeakReference<>(keyboardView);
        lastInputRoot = new WeakReference<>(inputRoot);
        lastPanelHost = new WeakReference<>(container);
        lastToolbarHost = new WeakReference<>(toolbar);
        View idle = findIdleToolbar(root);
        if (idle != null) lastIdleToolbar = new WeakReference<>(idle);

        Context baseForPanel = serviceContext != null ? serviceContext
                : (context != null ? context : container.getContext());
        int orientation = resolveOrientation(baseForPanel, root);
        boolean landscape = orientation == Configuration.ORIENTATION_LANDSCAPE;
        Context panelContext = contextForOrientation(baseForPanel, orientation);

        selectMode = keepSelectMode;
        selectionAnchor = keepSelectMode ? keepAnchor : -1;

        View content = landscape
                ? buildLandscapePanelContent(panelContext)
                : buildPanelContent(panelContext);
        content.setTag(TAG_PANEL);
        lastBuiltOrientation = orientation;
        lastOverlay = new WeakReference<>(content);
        RelativeLayout.LayoutParams panelLp = new RelativeLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        panelLp.topMargin = toolbarHeight(toolbar, inputRoot);
        container.addView(content, panelLp);
        showSubView(inputRoot, content);

        View indicator = new IndicatorView(panelContext);
        indicator.setTag(TAG_INDICATOR);
        RelativeLayout.LayoutParams indicatorLp = new RelativeLayout.LayoutParams(
                dp(panelContext, 12), dp(panelContext, 12));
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
        return container != null ? findViewBySimpleName(container, "KeyboardView") : null;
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
        InputViewRoot inputRoot = lastInputRoot.get();
        View hostView = lastPanelHost.get();
        View keyboard = resolveKeyboardView(inputRoot, hostView instanceof ViewGroup ? (ViewGroup) hostView : null);
        if (keyboard == null) keyboard = lastKeyboardRoot.get();
        if (keyboard == null) return;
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

        int outerH = dp(context, 14);
        int outerV = dp(context, 10);
        LinearLayout upper = horizontalRow(context);
        LinearLayout bottomRow = horizontalRow(context);
        PanelColumnLayout column = new PanelColumnLayout(context, upper, bottomRow, 3, KEY_GAP_DP);
        column.setPadding(outerH, outerV, outerH, outerV);
        holder.addView(column, new FrameLayout.LayoutParams(-1, -1));

        FrameLayout padArea = new FrameLayout(context);
        LinearLayout.LayoutParams padLp = new LinearLayout.LayoutParams(0, -1, PAD_WIDTH_WEIGHT);
        padLp.rightMargin = dp(context, PAD_SIDE_GAP_DP);
        upper.addView(padArea, padLp);
        buildDirectionPad(context, padArea);

        LinearLayout rightGrid = new LinearLayout(context);
        rightGrid.setOrientation(LinearLayout.VERTICAL);
        upper.addView(rightGrid, new LinearLayout.LayoutParams(0, -1, 1f));
        addKeyRow(context, rightGrid, buildTextCell(context, "全选", new Runnable() {
            public void run() { selectAll(); }
        }), buildIconCell(context, "backspace", "删除，上滑清空", true, new Runnable() {
            public void run() { backspace(); }
        }, new Runnable() {
            public void run() { deleteAll(); }
        }));
        addKeyRow(context, rightGrid, buildTextCell(context, "复制", new Runnable() {
            public void run() { copySelection(); }
        }), buildIconCell(context, "space", "空格", true, new Runnable() {
            public void run() { inputSpace(); }
        }));
        addKeyRow(context, rightGrid, buildTextCell(context, "粘贴", new Runnable() {
            public void run() { paste(); }
        }), buildIconCell(context, "return", "回车", false, new Runnable() {
            public void run() { newline(); }
        }));

        LinearLayout leftBottom = horizontalRow(context);
        LinearLayout.LayoutParams leftBottomLp = new LinearLayout.LayoutParams(0, -1, PAD_WIDTH_WEIGHT);
        leftBottomLp.rightMargin = dp(context, PAD_SIDE_GAP_DP);
        bottomRow.addView(leftBottom, leftBottomLp);
        addRowCells(context, leftBottom, buildTextCell(context, "开头", new Runnable() {
            public void run() { moveLineEdge(true); }
        }), buildTextCell(context, "结尾", new Runnable() {
            public void run() { moveLineEdge(false); }
        }));

        LinearLayout rightBottom = horizontalRow(context);
        bottomRow.addView(rightBottom, new LinearLayout.LayoutParams(0, -1, 1f));
        addRowCells(context, rightBottom, buildTextCell(context, "剪切", new Runnable() {
            public void run() { cutSelection(); }
        }), buildTextCell(context, "剪贴板", new Runnable() {
            public void run() { toggleClipboardPanel(); }
        }));
        return holder;
    }

    private static final float PAD_WIDTH_WEIGHT = 1.42f;
    private static final float PAD_SIDE_GAP_DP = 10f;
    private static final float KEY_GAP_DP = 6f;

    private static void buildDirectionPad(Context context, FrameLayout padArea) {
        int padSize = dp(context, 170);
        FrameLayout padViewport = new ScaledSquareLayout(context, padSize);
        padArea.addView(padViewport, new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER));
        FrameLayout padStage = new FrameLayout(context);
        padViewport.addView(padStage, new FrameLayout.LayoutParams(padSize, padSize, Gravity.CENTER));

        View disc = new PadDiscView(context);
        FrameLayout.LayoutParams discLp = new FrameLayout.LayoutParams(padSize, padSize, Gravity.CENTER);
        padStage.addView(disc, discLp);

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

        FrameLayout centerCircle = new FrameLayout(context);
        selectLabel = new TextView(context);
        selectLabel.setText("选择");
        selectLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        selectLabel.setGravity(Gravity.CENTER);
        centerCircle.addView(selectLabel, new FrameLayout.LayoutParams(
                -2, -2, Gravity.CENTER));
        centerCircle.setClickable(true);
        centerCircle.setFocusable(true);
        centerCircle.setContentDescription("选择模式");
        centerCircle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                vibrate();
                toggleSelectMode();
                refreshSelectCenter(centerCircle);
            }
        });
        int centerSize = dp(context, 72);
        FrameLayout.LayoutParams centerLp = new FrameLayout.LayoutParams(
                centerSize, centerSize, Gravity.CENTER);
        padStage.addView(centerCircle, centerLp);
        selectCenterView = centerCircle;
        refreshSelectCenter(centerCircle);
    }

    private static final class PadDiscView extends View {
        PadDiscView(Context context) {
            super(context);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth(), h = getHeight();
            if (w == 0 || h == 0) return;
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setColor(cardColor(getContext()));
            canvas.drawCircle(w * 0.5f, h * 0.5f, Math.min(w, h) * 0.49f, p);
        }
    }

    private static int resolveOrientation(Context preferredContext, View root) {
        // 不用 CandidateIdleView / InputViewRoot 的 Context 判断方向：它们是 createConfigurationContext
        // 生成的快照副本，宿主只在 onConfigurationChanged 里手改 orientation 字段，容易残留旧横屏值。
        // 也不用屏幕宽高比去量键盘子面板 View（竖屏子面板本身也是宽大于高的矩形）。
        // 首选直接向 WindowManager 查询显示器实时物理宽高：不受快照缓存和宿主延迟回调影响。
        int fromDisplay = orientationFromWindowManager(root, preferredContext);
        if (fromDisplay != Configuration.ORIENTATION_UNDEFINED) return fromDisplay;

        int fromCfg = preferredContext != null
                ? orientationFromConfig(preferredContext.getResources().getConfiguration())
                : Configuration.ORIENTATION_UNDEFINED;
        if (fromCfg != Configuration.ORIENTATION_UNDEFINED) return fromCfg;

        Context appCtx = getAppContext();
        if (appCtx != null) {
            int fromApp = orientationFromConfig(appCtx.getResources().getConfiguration());
            if (fromApp != Configuration.ORIENTATION_UNDEFINED) return fromApp;
        }
        return Configuration.ORIENTATION_PORTRAIT;
    }

    private static int orientationFromWindowManager(View root, Context context) {
        Context[] sources = new Context[]{
                context,
                root != null ? root.getContext() : null,
                getAppContext()
        };
        for (Context ctx : sources) {
            if (ctx == null) continue;
            try {
                WindowManager wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
                if (wm == null || wm.getDefaultDisplay() == null) continue;
                DisplayMetrics metrics = new DisplayMetrics();
                wm.getDefaultDisplay().getRealMetrics(metrics);
                if (metrics.widthPixels > 0 && metrics.heightPixels > 0
                        && metrics.widthPixels != metrics.heightPixels) {
                    return metrics.widthPixels > metrics.heightPixels
                            ? Configuration.ORIENTATION_LANDSCAPE
                            : Configuration.ORIENTATION_PORTRAIT;
                }
            } catch (Throwable ignored) {
            }
        }
        return Configuration.ORIENTATION_UNDEFINED;
    }

    private static int orientationFromConfig(Configuration cfg) {
        if (cfg == null) return Configuration.ORIENTATION_UNDEFINED;
        if (cfg.screenWidthDp > 0 && cfg.screenHeightDp > 0
                && cfg.screenWidthDp != cfg.screenHeightDp) {
            return cfg.screenWidthDp > cfg.screenHeightDp
                    ? Configuration.ORIENTATION_LANDSCAPE : Configuration.ORIENTATION_PORTRAIT;
        }
        if (cfg.orientation == Configuration.ORIENTATION_LANDSCAPE
                || cfg.orientation == Configuration.ORIENTATION_PORTRAIT) {
            return cfg.orientation;
        }
        return Configuration.ORIENTATION_UNDEFINED;
    }

    private static Context contextForOrientation(Context base, int orientation) {
        if (base == null) return null;
        try {
            Configuration current = base.getResources().getConfiguration();
            if (current.orientation == orientation
                    && (current.screenWidthDp <= 0 || current.screenHeightDp <= 0
                        || (orientation == Configuration.ORIENTATION_LANDSCAPE) == (current.screenWidthDp > current.screenHeightDp))) {
                return base;
            }
            Configuration cfg = new Configuration(base.getResources().getConfiguration());
            cfg.orientation = orientation;
            if (cfg.screenWidthDp > 0 && cfg.screenHeightDp > 0) {
                if (orientation == Configuration.ORIENTATION_LANDSCAPE && cfg.screenWidthDp < cfg.screenHeightDp) {
                    int tmp = cfg.screenWidthDp;
                    cfg.screenWidthDp = cfg.screenHeightDp;
                    cfg.screenHeightDp = tmp;
                } else if (orientation == Configuration.ORIENTATION_PORTRAIT && cfg.screenWidthDp > cfg.screenHeightDp) {
                    int tmp = cfg.screenWidthDp;
                    cfg.screenWidthDp = cfg.screenHeightDp;
                    cfg.screenHeightDp = tmp;
                }
            }
            return base.createConfigurationContext(cfg);
        } catch (Throwable ignored) {
            return base;
        }
    }

    private static View buildLandscapePanelContent(final Context context) {
        FrameLayout holder = new FrameLayout(context);
        applySurfaceColor(holder);
        holder.setClickable(true);
        holder.setFocusable(true);

        LinearLayout grid = new LinearLayout(context);
        grid.setOrientation(LinearLayout.VERTICAL);
        int outerH = dp(context, 10);
        int outerV = dp(context, 6);
        LinearLayout column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        column.addView(grid, new LinearLayout.LayoutParams(-1, -1));
        column.setPadding(outerH, outerV, outerH, outerV);
        holder.addView(column, new FrameLayout.LayoutParams(-1, -1));

        addLandscapeRow(context, grid, new float[]{1, 1, 1, 1, 1, 1},
                buildBlankCell(context),
                buildIconCell(context, "up", "向上移动", true, new Runnable() {
                    public void run() { moveVertical(true); }
                }),
                buildBlankCell(context),
                buildTextCell(context, "全选", new Runnable() {
                    public void run() { selectAll(); }
                }),
                buildTextCell(context, "复制", new Runnable() {
                    public void run() { copySelection(); }
                }),
                buildIconCell(context, "backspace", "删除，上滑清空", true, new Runnable() {
                    public void run() { backspace(); }
                }, new Runnable() {
                    public void run() { deleteAll(); }
                }));

        addLandscapeRow(context, grid, new float[]{1, 1, 1, 1, 1, 1},
                buildIconCell(context, "left", "向左移动", true, new Runnable() {
                    public void run() { moveHorizontal(true); }
                }),
                buildSelectCell(context),
                buildIconCell(context, "right", "向右移动", true, new Runnable() {
                    public void run() { moveHorizontal(false); }
                }),
                buildTextCell(context, "剪切", new Runnable() {
                    public void run() { cutSelection(); }
                }),
                buildTextCell(context, "粘贴", new Runnable() {
                    public void run() { paste(); }
                }),
                buildTextCell(context, "回车", new Runnable() {
                    public void run() { newline(); }
                }));

        addLandscapeRow(context, grid, new float[]{1, 1, 1, 2, 1},
                buildIconCell(context, "home", "移到开头", false, new Runnable() {
                    public void run() { moveLineEdge(true); }
                }),
                buildIconCell(context, "down", "向下移动", true, new Runnable() {
                    public void run() { moveVertical(false); }
                }),
                buildIconCell(context, "end", "移到末尾", false, new Runnable() {
                    public void run() { moveLineEdge(false); }
                }),
                buildTextCell(context, "空格", true, new Runnable() {
                    public void run() { inputSpace(); }
                }),
                buildTextCell(context, "剪贴板", new Runnable() {
                    public void run() { toggleClipboardPanel(); }
                }));
        return holder;
    }

    private static View buildBlankCell(Context context) {
        View view = new View(context);
        view.setClickable(false);
        view.setFocusable(false);
        return view;
    }

    private static void addLandscapeRow(Context context, LinearLayout grid,
                                        float[] spans, View... cells) {
        LandscapeRowLayout row = new LandscapeRowLayout(context, spans);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(-1, 0, 1f);
        rowLp.topMargin = grid.getChildCount() == 0 ? 0 : dp(context, KEY_GAP_DP);
        grid.addView(row, rowLp);
        for (int i = 0; i < cells.length; i++) {
            row.addView(cells[i], new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        }
    }

    private static final class LandscapeRowLayout extends ViewGroup {
        private final float[] spans;
        private final int[] measuredWidths = new int[8];

        LandscapeRowLayout(Context context, float[] spans) {
            super(context);
            this.spans = spans;
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int width = MeasureSpec.getSize(widthMeasureSpec);
            int height = MeasureSpec.getSize(heightMeasureSpec);
            int gap = dp(getContext(), KEY_GAP_DP);
            float totalSpan = 0f;
            for (float s : spans) totalSpan += s;
            for (int i = 0; i < getChildCount() && i < spans.length; i++) {
                float spanRatio = spans[i] / totalSpan;
                int extraGap = Math.round((spans[i] - 1f) * gap);
                int measuredWidth = Math.max(0,
                        Math.round((width - gap * 5f) * spanRatio) + extraGap);
                measuredWidths[i] = measuredWidth;
                getChildAt(i).measure(
                        MeasureSpec.makeMeasureSpec(measuredWidth, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(height, MeasureSpec.EXACTLY));
            }
            setMeasuredDimension(width, height);
        }

        @Override
        protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
            int gap = dp(getContext(), KEY_GAP_DP);
            int x = 0;
            for (int i = 0; i < getChildCount() && i < spans.length; i++) {
                int w = measuredWidths[i];
                getChildAt(i).layout(x, 0, x + w, bottom - top);
                x += w + gap;
            }
        }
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

    private static final class PanelColumnLayout extends LinearLayout {
        private final View upper;
        private final View bottomRow;
        private final int upperRows;
        private final int gapPx;

        PanelColumnLayout(Context context, View upper, View bottomRow, int upperRows, float gapDp) {
            super(context);
            this.upper = upper;
            this.bottomRow = bottomRow;
            this.upperRows = upperRows;
            this.gapPx = dp(context, gapDp);
            setOrientation(VERTICAL);
            addView(upper, new LayoutParams(-1, -2));
            addView(bottomRow, new LayoutParams(-1, -2));
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int width = MeasureSpec.getSize(widthMeasureSpec);
            int height = MeasureSpec.getSize(heightMeasureSpec);
            int innerWidth = Math.max(0, width - getPaddingLeft() - getPaddingRight());
            int innerHeight = Math.max(0, height - getPaddingTop() - getPaddingBottom());
            int totalRows = upperRows + 1;
            int rowHeight = Math.max(0, (innerHeight - totalRows * gapPx + gapPx) / totalRows);
            int upperHeight = upperRows * rowHeight + (upperRows - 1) * gapPx;
            upper.measure(MeasureSpec.makeMeasureSpec(innerWidth, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(upperHeight, MeasureSpec.EXACTLY));
            bottomRow.measure(MeasureSpec.makeMeasureSpec(innerWidth, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(rowHeight, MeasureSpec.EXACTLY));
            setMeasuredDimension(MeasureSpec.getSize(widthMeasureSpec),
                    MeasureSpec.getSize(heightMeasureSpec));
        }

        @Override
        protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
            int innerLeft = getPaddingLeft();
            int upperWidth = innerLeft + (right - left - getPaddingLeft() - getPaddingRight());
            upper.layout(innerLeft, getPaddingTop(), upperWidth,
                    getPaddingTop() + upper.getMeasuredHeight());
            int bottomTop = getPaddingTop() + upper.getMeasuredHeight() + gapPx;
            bottomRow.layout(innerLeft, bottomTop, upperWidth,
                    bottomTop + bottomRow.getMeasuredHeight());
        }
    }

    private static void addArrowZone(Context context, FrameLayout parent, String dir, int gravity, Runnable action) {
        FrameLayout box = new FrameLayout(context);
        GlyphView icon = new GlyphView(context, dir);
        box.addView(icon, new FrameLayout.LayoutParams(-1, -1));
        box.setClickable(true);
        box.setFocusable(true);
        bindAction(box, true, action);
        int size = dp(context, 52);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(size, size, gravity);
        if (gravity == (Gravity.TOP | Gravity.CENTER_HORIZONTAL)) lp.topMargin = dp(context, 9);
        if (gravity == (Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL)) lp.bottomMargin = dp(context, 9);
        if (gravity == (Gravity.START | Gravity.CENTER_VERTICAL)) lp.leftMargin = dp(context, 9);
        if (gravity == (Gravity.END | Gravity.CENTER_VERTICAL)) lp.rightMargin = dp(context, 9);
        parent.addView(box, lp);
    }

    private static void applySurfaceColor(View view) {
        view.setBackgroundColor(isDarkTheme() ? 0xFF171A1F : 0xFFEFF3F6);
    }

    private static void addKeyRow(Context context, LinearLayout parent, View... cells) {
        addGridRow(context, parent, KEY_GAP_DP, cells);
    }

    private static LinearLayout horizontalRow(Context context) {
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        return row;
    }

    private static void addRowCells(Context context, LinearLayout row, View... cells) {
        for (int i = 0; i < cells.length; i++) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -1, 1f);
            if (i > 0) lp.leftMargin = dp(context, KEY_GAP_DP * 0.5f);
            if (i < cells.length - 1) lp.rightMargin = dp(context, KEY_GAP_DP * 0.5f);
            row.addView(cells[i], lp);
        }
    }

    private static void addGridRow(Context context, LinearLayout parent, float gapDp, View... cells) {
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(-1, 0, 1f);
        rowLp.topMargin = parent.getChildCount() == 0 ? 0 : dp(context, gapDp);
        parent.addView(row, rowLp);
        for (int i = 0; i < cells.length; i++) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -1, 1f);
            if (i > 0) lp.leftMargin = dp(context, gapDp * 0.5f);
            if (i < cells.length - 1) lp.rightMargin = dp(context, gapDp * 0.5f);
            row.addView(cells[i], lp);
        }
    }

    private static TextView buildTextCell(Context context, String text, Runnable action) {
        return buildTextCell(context, text, false, action);
    }

    private static TextView buildTextCell(Context context, String text, boolean repeatable, Runnable action) {
        TextView tv = createTextCell(context, text);
        bindAction(tv, repeatable, action);
        return tv;
    }

    private static TextView buildTextCell(Context context, String text, String desc,
                                          boolean repeatable, Runnable action) {
        TextView tv = buildTextCell(context, text, repeatable, action);
        tv.setContentDescription(desc);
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
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17);
        tv.setGravity(Gravity.CENTER);
        tv.setTextColor(isDarkTheme() ? 0xFFF2F2F6 : 0xFF1F1F24);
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

    private static void styleCard(View view, Context context, boolean active) {
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(dp(context, 11));
        if (active) {
            gd.setColor(Color.rgb(108, 122, 255));
        } else {
            gd.setColor(cardColor(context));
        }
        view.setBackground(gd);
    }

    private static int cardColor(Context context) {
        return isDarkTheme() ? 0xFF2A2E36 : Color.WHITE;
    }

    private static void styleSelectCenter(View view) {
        refreshSelectCenter(view);
    }

    private static void refreshSelectCenter(View view) {
        if (view instanceof TextView) {
            styleCard(view, view.getContext(), selectMode);
            if (selectLabel != null) {
                selectLabel.setTextColor(selectMode ? Color.WHITE
                        : (isDarkTheme() ? 0xFFF2F2F6 : 0xFF1F1F24));
            }
            return;
        }
        view.setBackground(null);
        SelectCircleView ring = (SelectCircleView) view.getTag();
        if (ring == null) {
            ring = new SelectCircleView(view.getContext());
            view.setTag(ring);
            ((ViewGroup) view).addView(ring, 0, new FrameLayout.LayoutParams(-1, -1));
        }
        ring.invalidate();
        if (selectLabel != null) {
            selectLabel.setTextColor(selectMode ? Color.WHITE
                    : (isDarkTheme() ? 0xFFF2F2F6 : 0xFF1F1F24));
        }
    }

    private static final class SelectCircleView extends View {
        SelectCircleView(Context context) {
            super(context);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth(), h = getHeight();
            if (w == 0 || h == 0) return;
            Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
            float cx = w * 0.5f, cy = h * 0.5f, radius = Math.min(w, h) * 0.5f;
            if (!selectMode) {
                fill.setColor(isDarkTheme() ? 0xFF20242B : 0xFFEEF2F5);
                canvas.drawCircle(cx, cy, radius, fill);
                fill.setColor(cardColor(getContext()));
                canvas.drawCircle(cx, cy, radius - dp(getContext(), 5), fill);
            } else {
                fill.setColor(Color.rgb(108, 122, 255));
                canvas.drawCircle(cx, cy, radius, fill);
            }
        }
    }

    private static boolean isDarkTheme() {
        return ThemeManager.isDarkMode();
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

    private static boolean sendKey(InputConnection ic, int keyCode, int meta) {
        long now = SystemClock.uptimeMillis();
        boolean down = ic.sendKeyEvent(new KeyEvent(now, now, KeyEvent.ACTION_DOWN, keyCode, 0, meta));
        boolean up = ic.sendKeyEvent(new KeyEvent(now, now + 8, KeyEvent.ACTION_UP, keyCode, 0, meta));
        return down && up;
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
            if (selectCenterView != null) refreshSelectCenter(selectCenterView);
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
                if (!sendKey(ic, KeyEvent.KEYCODE_ENTER, 0)) {
                    ic.commitText("\n", 1);
                }
            }
        });
    }

    private static void inputSpace() {
        withIc(new IcAction() {
            @Override
            public void run(InputConnection ic) {
                ic.commitText(" ", 1);
            }
        });
    }

    private static void cutSelection() {
        FunctionManager.Cut();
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
