package swipe;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.view.View;
import java.lang.reflect.Field;
import java.util.HashMap;

/* Decompiled from the original swipe.dex. */
public class Key3DEffect {
    private static Field sCanvasField;
    private static final Paint sBackdropPaint = new Paint();
    private static final Paint sStrokePaint = new Paint();
    private static final RectF sRectF = new RectF();
    private static final Rect sClipRect = new Rect();
    private static final HashMap<Long, LinearGradient> sGradients = new HashMap<>();

    private static float cfgPx(View view, String str, float f) {
        float fDensity = density(view);
        try {
            String configValue = SwipeManager.getConfigValue(str);
            if (configValue != null && !configValue.isEmpty() && !configValue.equals("none")) {
                return Float.parseFloat(configValue) * fDensity;
            }
            return f * fDensity;
        } catch (Throwable th) {
            return f * fDensity;
        }
    }

    private static int color(boolean z, String str, int i) {
        try {
            return Color.parseColor(SwipeManager.getColorConfig(z, str));
        } catch (Throwable th) {
            return i;
        }
    }

    public static float cornerRadius() {
        try {
            float f = Float.parseFloat(SwipeManager.getConfigValue("key_corner_radius"));
            if (f >= 0.0f) {
                return f;
            }
            return 6.0f;
        } catch (Throwable th) {
            return 6.0f;
        }
    }

    private static Canvas currentCanvas(View view) {
        try {
            if (sCanvasField == null) {
                sCanvasField = view.getClass().getDeclaredField("mCurrentCanvas");
                sCanvasField.setAccessible(true);
            }
            Object obj = sCanvasField.get(view);
            if (obj instanceof Canvas) {
                return (Canvas) obj;
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    private static float density(View view) {
        try {
            return view.getResources().getDisplayMetrics().density;
        } catch (Throwable th) {
            return 1.0f;
        }
    }

    public static void drawBackdrop(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5) {
        drawBackdropShape(canvas, view, f, f2, f3, f4, f5 > 0.0f ? f5 : 0.0f, 1.0f, true);
    }

    public static void drawBackdropRounded(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5) {
        drawBackdropShape(canvas, view, f, f2, f3, f4, f5, 1.0f, false);
    }

    public static void drawBackdropRounded(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5, float f6) {
        drawBackdropShape(canvas, view, f, f2, f3, f4, f5, f6, false);
    }

    private static void drawBackdropShape(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5, float f6, boolean z) {
        if (canvas == null || view == null || f3 - f <= 2.0f || f4 - f2 <= 2.0f) {
            return;
        }
        try {
            boolean zIsDarkMode = ThemeManager.isDarkMode();
            float fCfgPx = cfgPx(view, "key_3d_shadow_offset", 2.0f) * f6;
            float fCfgPx2 = cfgPx(view, "key_3d_shadow_blur", 4.0f) * f6;
            float fCfgPx3 = cfgPx(view, "key_3d_highlight_offset", 1.5f) * f6;
            float fCfgPx4 = cfgPx(view, "key_3d_highlight_blur", 3.0f) * f6;
            int iColor = color(zIsDarkMode, "key_3d_shadow_color", zIsDarkMode ? Integer.MIN_VALUE : 1291845632);
            int iColor2 = color(zIsDarkMode, "key_3d_highlight_color", zIsDarkMode ? 1090519039 : 1509949439);
            if (z) {
                canvas.getClipBounds(sClipRect);
                float f7 = sClipRect.bottom - f4;
                float f8 = fCfgPx + fCfgPx2;
                if (f7 <= 0.0f) {
                    fCfgPx2 = 0.0f;
                } else if (f8 > f7) {
                    float f9 = f7 / f8;
                    fCfgPx *= f9;
                    fCfgPx2 *= f9;
                    iColor = scaleAlpha(iColor, f9);
                }
            }
            Paint paint = sBackdropPaint;
            paint.setAntiAlias(true);
            paint.setStyle(Paint.Style.FILL);
            paint.setShader(null);
            paint.setColor(0);
            sRectF.set(f, f2, f3, f4);
            if (fCfgPx2 > 0.0f) {
                paint.setShadowLayer(fCfgPx2, 0.0f, fCfgPx, iColor);
                canvas.drawRoundRect(sRectF, f5, f5, paint);
            }
            if (fCfgPx4 > 0.0f) {
                paint.setShadowLayer(fCfgPx4, 0.0f, -fCfgPx3, iColor2);
                canvas.drawRoundRect(sRectF, f5, f5, paint);
            }
            paint.clearShadowLayer();
        } catch (Throwable th) {
        }
    }

    public static void drawKeyBackdrop(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, float f) {
        Canvas canvasCurrentCanvas;
        int[] rect;
        try {
            if (isEnabled() && (obj instanceof View)) {
                View view = (View) obj;
                if ((rect = rect(obj2, obj3, obj4, obj5)) == null || (canvasCurrentCanvas = currentCanvas(view)) == null) {
                    return;
                }
                drawBackdrop(canvasCurrentCanvas, view, rect[0], rect[1], rect[2], rect[3], f);
            }
        } catch (Throwable th) {
        }
    }

    public static void drawKeyStroke(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, float f) {
        Canvas canvasCurrentCanvas;
        int[] rect;
        try {
            if (isEnabled() && (obj instanceof View)) {
                View view = (View) obj;
                if ((rect = rect(obj2, obj3, obj4, obj5)) == null || (canvasCurrentCanvas = currentCanvas(view)) == null) {
                    return;
                }
                drawStroke(canvasCurrentCanvas, view, rect[0], rect[1], rect[2], rect[3], f);
            }
        } catch (Throwable th) {
        }
    }

    public static void drawStroke(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5) {
        drawStrokeShape(canvas, view, f, f2, f3, f4, f5 > 0.0f ? f5 : 0.0f, 1.0f);
    }

    public static void drawStrokeRounded(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5) {
        drawStrokeShape(canvas, view, f, f2, f3, f4, f5, 1.0f);
    }

    public static void drawStrokeRounded(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5, float f6) {
        drawStrokeShape(canvas, view, f, f2, f3, f4, f5, f6);
    }

    private static void drawStrokeShape(Canvas canvas, View view, float f, float f2, float f3, float f4, float f5, float f6) {
        if (canvas == null || view == null || f3 - f <= 2.0f || f4 - f2 <= 2.0f) {
            return;
        }
        try {
            float fCfgPx = cfgPx(view, "key_3d_stroke_width", 1.5f) * f6;
            if (fCfgPx <= 0.0f) {
                return;
            }
            boolean zIsDarkMode = ThemeManager.isDarkMode();
            int iColor = color(zIsDarkMode, "key_3d_stroke_top", zIsDarkMode ? 1308622847 : 1728053247);
            int iColor2 = color(zIsDarkMode, "key_3d_stroke_bottom", zIsDarkMode ? 1493172224 : 1073741824);
            Paint paint = sStrokePaint;
            paint.setAntiAlias(true);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(fCfgPx);
            paint.setMaskFilter(null);
            float f7 = fCfgPx * 0.5f;
            float f8 = f5 - f7;
            float f9 = f8 > 0.0f ? f8 : 0.0f;
            long j = (((int) f4) & 1048575) ^ (((int) f2) << 20);
            LinearGradient linearGradient = sGradients.get(Long.valueOf(j));
            if (linearGradient == null) {
                linearGradient = new LinearGradient(0.0f, f2, 0.0f, f4, iColor, iColor2, Shader.TileMode.CLAMP);
                sGradients.put(Long.valueOf(j), linearGradient);
            }
            paint.setShader(linearGradient);
            sRectF.set(f + f7, f2 + f7, f3 - f7, f4 - f7);
            canvas.drawRoundRect(sRectF, f9, f9, paint);
            paint.setShader(null);
        } catch (Throwable th) {
        }
    }

    public static boolean isEnabled() {
        return "true".equals(SwipeManager.getConfigValue("key_3d_enabled"));
    }

    public static boolean isSidebarEnabled() {
        return "true".equals(SwipeManager.getConfigValue("key_3d_sidebar_enabled"));
    }

    public static boolean isToolbarEnabled() {
        return "true".equals(SwipeManager.getConfigValue("key_3d_toolbar_enabled"));
    }

    private static int[] rect(Object obj, Object obj2, Object obj3, Object obj4) {
        try {
            return new int[]{((Number) obj).intValue(), ((Number) obj2).intValue(), ((Number) obj3).intValue(), ((Number) obj4).intValue()};
        } catch (Throwable th) {
            return null;
        }
    }

    private static int scaleAlpha(int i, float f) {
        return (i & 16777215) | (Math.max(0, Math.min(255, Math.round(Color.alpha(i) * f))) << 24);
    }
}
