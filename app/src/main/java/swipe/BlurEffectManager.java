package swipe;

import android.app.Dialog;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.Path;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.Window;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import com.bytedance.android.doubaoime.ImeService;
import com.bytedance.android.doubaoime.KeyboardJni;
import java.lang.ref.WeakReference;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Random;

/* Decompiled from the original swipe.dex. */
public class BlurEffectManager {
    private static final String TAG = "LSHook";
    private static float[] sCornerRadii;
    private static Object sCurrentBlurDrawable;
    private static Bitmap sCurrentGrainBitmap;
    private static float sCurrentGrainOpacity;
    public static boolean sGrainIsUpdating;
    static int[] sGrainPixels;
    private static Random sGrainRandom;
    private static Handler sGrainUpdateHandler;
    private static Runnable sGrainUpdateRunnable;
    private static Method sMethodCreateBlurDrawable;
    private static Method sMethodGetViewRootImpl;
    private static Method sMethodSetBlurRadius;
    private static Method sMethodSetCornerRadius;
    private static WeakReference<View> sTargetView;

    static {
        try {
            Method methodLsGetDeclaredMethod = lsGetDeclaredMethod(View.class, "getViewRootImpl", new Class[0]);
            methodLsGetDeclaredMethod.setAccessible(true);
            sMethodGetViewRootImpl = methodLsGetDeclaredMethod;
            Method methodLsGetDeclaredMethod2 = lsGetDeclaredMethod(Class.forName("android.view.ViewRootImpl"), "createBackgroundBlurDrawable", new Class[0]);
            methodLsGetDeclaredMethod2.setAccessible(true);
            sMethodCreateBlurDrawable = methodLsGetDeclaredMethod2;
            Class<?> cls = Class.forName("com.android.internal.graphics.drawable.BackgroundBlurDrawable");
            Method methodLsGetDeclaredMethod3 = lsGetDeclaredMethod(cls, "setBlurRadius", new Class[]{Integer.TYPE});
            methodLsGetDeclaredMethod3.setAccessible(true);
            sMethodSetBlurRadius = methodLsGetDeclaredMethod3;
            Method methodLsGetDeclaredMethod4 = lsGetDeclaredMethod(cls, "setCornerRadius", new Class[]{Float.TYPE});
            methodLsGetDeclaredMethod4.setAccessible(true);
            sMethodSetCornerRadius = methodLsGetDeclaredMethod4;
            sGrainRandom = new Random();
            sGrainIsUpdating = false;
            sTargetView = null;
        } catch (Exception e) {
        }
    }

    public static void applyBlurEffect() throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        View view;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        float f;
        int i7;
        Object objInvoke;
        int color;
        int color2;
        int color3;
        int i8;
        float f2;
        int i9;
        int color4;
        float f3;
        BitmapDrawable bitmapDrawableCreateGrainDrawable;
        int i10;
        Drawable drawable;
        boolean zIsBlurEnabled = SwipeManager.isBlurEnabled();
        ImeService service = KeyboardJni.getService();
        if (service == null) {
            return;
        }
        Window window = service.getWindow().getWindow();
        boolean z = service.getResources().getConfiguration().orientation == 2;
        View decorView = window.getDecorView();
        if (!"true".equals(SwipeManager.getConfigValue("blur_enabled")) && "true".equals(SwipeManager.getConfigValue("custom_keyboard_bg"))) {
            sTargetView = null;
            android.util.Log.i(TAG, "[blur] 有自定义键盘壁纸且 blur 关 → 跳过 blur 背景（避免盖住壁纸层）");
            return;
        }
        if (zIsBlurEnabled && (drawable = (Drawable) sCurrentBlurDrawable) != null) {
            Drawable background = decorView.getBackground();
            if (background instanceof LayerDrawable) {
                background = ((LayerDrawable) background).getDrawable(0);
            }
            if (background == drawable) {
                decorView.setBackground(new ColorDrawable(0));
            }
            View viewFindViewById = decorView.findViewById(Resolved.RES_KEYBOARD_WHOLE);
            if (viewFindViewById != null) {
                Drawable background2 = viewFindViewById.getBackground();
                if (background2 instanceof LayerDrawable) {
                    background2 = ((LayerDrawable) background2).getDrawable(0);
                }
                if (background2 == drawable) {
                    viewFindViewById.setBackground(new ColorDrawable(0));
                }
            }
        }
        if (!z || !KeyboardJni.isFloatingMode()) {
            sTargetView = new WeakReference<>(decorView);
            view = decorView;
        } else if ("true".equals(SwipeManager.getConfigValue("custom_keyboard_bg"))) {
            sTargetView = null;
            android.util.Log.i(TAG, "[blur] 横屏+悬浮 + 自定义键盘壁纸 → 跳过 blur 背景（避免盖住壁纸层）");
            return;
        } else {
            View viewFindViewById2 = decorView.findViewById(Resolved.RES_KEYBOARD_WHOLE);
            if (viewFindViewById2 == null) {
                return;
            }
            sTargetView = new WeakReference<>(viewFindViewById2);
            view = viewFindViewById2;
        }
        if (z) {
            try {
                i = Integer.parseInt(SwipeManager.getConfigValue("blur_landscape_radius"));
            } catch (NumberFormatException e) {
                i = 20;
            }
            float f4 = service.getResources().getDisplayMetrics().density * 16.0f;
            sCornerRadii = new float[]{f4, f4, f4, f4, f4, f4, f4, f4};
            f = f4;
            i3 = 7;
            i7 = 6;
        } else {
            try {
                i = Integer.parseInt(SwipeManager.getConfigValue("blur_portrait_radius"));
            } catch (NumberFormatException e2) {
                i = 20;
            }
            try {
                i2 = Integer.parseInt(SwipeManager.getConfigValue("blur_corner_radius_tl"));
            } catch (NumberFormatException e3) {
                i2 = 0;
            }
            try {
                i3 = 7;
                i4 = Integer.parseInt(SwipeManager.getConfigValue("blur_corner_radius_tr"));
            } catch (NumberFormatException e4) {
                i3 = 7;
                i4 = 0;
            }
            try {
                i5 = Integer.parseInt(SwipeManager.getConfigValue("blur_corner_radius_br"));
            } catch (NumberFormatException e5) {
                i5 = 0;
            }
            try {
                i6 = Integer.parseInt(SwipeManager.getConfigValue("blur_corner_radius_bl"));
            } catch (NumberFormatException e6) {
                i6 = 0;
            }
            float f5 = service.getResources().getDisplayMetrics().density;
            float f6 = i2 * f5;
            float f7 = i4 * f5;
            float f8 = i5 * f5;
            float f9 = i6 * f5;
            f = f7 > f6 ? f7 : f6;
            if (f8 > f) {
                f = f8;
            }
            if (f9 > f) {
                f = f9;
            }
            i7 = 6;
            float[] fArr = new float[8];
            fArr[0] = f6;
            fArr[1] = f6;
            fArr[2] = f7;
            fArr[3] = f7;
            fArr[4] = f8;
            fArr[5] = f8;
            fArr[6] = f9;
            fArr[i3] = f9;
            sCornerRadii = fArr;
        }
        if (zIsBlurEnabled) {
            Method method = sMethodGetViewRootImpl;
            if (method == null) {
                return;
            }
            try {
                Object objInvoke2 = method.invoke(view, new Object[0]);
                if (objInvoke2 == null) {
                    view.post(new Runnable() { // from class: swipe.BlurEffectManager.1
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                BlurEffectManager.applyBlurEffect();
                            } catch (Exception ignored) {
                            }
                        }
                    });
                    return;
                }
                Method method2 = sMethodCreateBlurDrawable;
                if (method2 == null) {
                    return;
                }
                objInvoke = method2.invoke(objInvoke2, new Object[0]);
                sCurrentBlurDrawable = objInvoke;
                Method method3 = sMethodSetBlurRadius;
                if (method3 != null) {
                    try {
                        method3.invoke(objInvoke, Integer.valueOf(i));
                    } catch (ReflectiveOperationException e7) {
                    }
                }
                Method method4 = sMethodSetCornerRadius;
                if (method4 == null) {
                    return;
                }
                try {
                    method4.invoke(objInvoke, Float.valueOf(f));
                } catch (ReflectiveOperationException e8) {
                    return;
                }
            } catch (ReflectiveOperationException e9) {
                return;
            }
        } else {
            objInvoke = null;
        }
        if (f != 0.0f) {
            view.setClipToOutline(true);
            final float[] fArr2 = sCornerRadii;
            view.setOutlineProvider(new ViewOutlineProvider() { // from class: swipe.BlurEffectManager.2
                @Override // android.view.ViewOutlineProvider
                public void getOutline(View view2, Outline outline) {
                    Path path = new Path();
                    path.addRoundRect(0.0f, 0.0f, view2.getWidth(), view2.getHeight(), fArr2, Path.Direction.CW);
                    outline.setConvexPath(path);
                }
            });
        } else {
            view.setClipToOutline(false);
        }
        if (zIsBlurEnabled) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            boolean zIsDarkMode = ThemeManager.isDarkMode();
            try {
                color = Color.parseColor(SwipeManager.getConfigValue(zIsDarkMode ? "blur_gradient_start_dark" : "blur_gradient_start"));
            } catch (Exception e10) {
                color = zIsDarkMode ? -1291845632 : 285147136;
            }
            try {
                color2 = Color.parseColor(SwipeManager.getConfigValue(zIsDarkMode ? "blur_gradient_center_dark" : "blur_gradient_center"));
            } catch (Exception e11) {
                color2 = zIsDarkMode ? -1283357807 : 277521339;
            }
            try {
                color3 = Color.parseColor(SwipeManager.getConfigValue(zIsDarkMode ? "blur_gradient_end_dark" : "blur_gradient_end"));
            } catch (Exception e12) {
                color3 = zIsDarkMode ? -1291824022 : 273646847;
            }
            gradientDrawable.setColors(new int[]{color, color2, color3});
            try {
                i8 = Integer.parseInt(SwipeManager.getConfigValue("blur_gradient_orient"));
            } catch (Exception e13) {
                i8 = i3;
            }
            if (i8 == 8) {
                gradientDrawable.setGradientType(1);
                try {
                    i10 = Integer.parseInt(SwipeManager.getConfigValue("blur_gradient_radius"));
                } catch (Exception e14) {
                    i10 = 500;
                }
                gradientDrawable.setGradientRadius(i10);
            } else if (i8 == 9) {
                gradientDrawable.setGradientType(2);
                float f10 = 0.5f;
                try {
                    f2 = Float.parseFloat(SwipeManager.getConfigValue("blur_gradient_center_x"));
                } catch (Exception e15) {
                    f2 = 0.5f;
                }
                try {
                    f10 = Float.parseFloat(SwipeManager.getConfigValue("blur_gradient_center_y"));
                } catch (Exception e16) {
                }
                gradientDrawable.setGradientCenter(f2, f10);
            } else {
                gradientDrawable.setOrientation(i8 == 0 ? GradientDrawable.Orientation.TOP_BOTTOM : i8 == 1 ? GradientDrawable.Orientation.TR_BL : i8 == 2 ? GradientDrawable.Orientation.RIGHT_LEFT : i8 == 3 ? GradientDrawable.Orientation.BR_TL : i8 == 4 ? GradientDrawable.Orientation.BOTTOM_TOP : i8 == 5 ? GradientDrawable.Orientation.BL_TR : i8 == i7 ? GradientDrawable.Orientation.LEFT_RIGHT : GradientDrawable.Orientation.TL_BR);
            }
            gradientDrawable.setCornerRadii(sCornerRadii);
            try {
                i9 = Integer.parseInt(SwipeManager.getConfigValue("blur_stroke_size"));
            } catch (Exception e17) {
                i9 = 3;
            }
            try {
                color4 = Color.parseColor(SwipeManager.getConfigValue(ThemeManager.isDarkMode() ? "blur_stroke_color_dark" : "blur_stroke_color"));
            } catch (Exception e18) {
                color4 = -2130706433;
            }
            gradientDrawable.setStroke(i9, color4);
            if (SwipeManager.getConfigValue("blur_grain_enabled").equals("true")) {
                try {
                    f3 = Float.parseFloat(SwipeManager.getConfigValue("blur_grain_opacity"));
                } catch (Exception e19) {
                    f3 = 0.05f;
                }
                bitmapDrawableCreateGrainDrawable = createGrainDrawable(f3, view.getResources());
            } else {
                bitmapDrawableCreateGrainDrawable = null;
            }
            Drawable[] drawableArr = new Drawable[bitmapDrawableCreateGrainDrawable == null ? 2 : 3];
            drawableArr[0] = (Drawable) objInvoke;
            drawableArr[1] = gradientDrawable;
            if (bitmapDrawableCreateGrainDrawable != null) {
                drawableArr[2] = bitmapDrawableCreateGrainDrawable;
            }
            View viewFindViewById3 = view.findViewById(Resolved.RES_NATIVE_CANDIDATE_BAR);
            if (viewFindViewById3 != null) {
                viewFindViewById3.setBackgroundColor(0);
            }
            LayerDrawable layerDrawable = new LayerDrawable(drawableArr);
            int i11 = -i9;
            layerDrawable.setLayerInset(1, SwipeManager.getConfigValue("blur_stroke_left").equals("true") ? 0 : i11, SwipeManager.getConfigValue("blur_stroke_top").equals("true") ? 0 : i11, SwipeManager.getConfigValue("blur_stroke_right").equals("true") ? 0 : i11, SwipeManager.getConfigValue("blur_stroke_bottom").equals("true") ? 0 : i11);
            view.setBackground(layerDrawable);
        }
    }

    public static void applyNavigationBarTransparency() {
        ImeService service;
        Dialog window;
        Window window2;
        if (!SwipeManager.isBlurEnabled() || (service = KeyboardJni.getService()) == null || (window = service.getWindow()) == null || (window2 = window.getWindow()) == null) {
            return;
        }
        View decorView = window2.getDecorView();
        if (Build.VERSION.SDK_INT >= 29) {
            int systemUiVisibility = decorView.getSystemUiVisibility();
            if (SwipeManager.getConfigValue("blur_layout_stable").equals("true")) {
                systemUiVisibility |= 512;
            }
            decorView.setSystemUiVisibility(systemUiVisibility | 256);
            window2.setNavigationBarContrastEnforced(false);
        }
        window2.setNavigationBarColor(0);
        WindowInsetsControllerCompat insetsController = WindowCompat.getInsetsController(window2, decorView);
        if (insetsController != null) {
            insetsController.setAppearanceLightNavigationBars(!ThemeManager.isDarkMode());
        }
    }

    public static BitmapDrawable createGrainDrawable(float f, Resources resources) throws NumberFormatException {
        if (sCurrentGrainBitmap == null || sCurrentGrainOpacity != f) {
            int[] iArr = new int[16384];
            Random random = sGrainRandom;
            int i = ((int) (255.0f * f)) << 24;
            for (int i2 = 0; i2 < 16384; i2++) {
                int iNextInt = random.nextInt(256);
                iArr[i2] = iNextInt | (iNextInt << 16) | i | (iNextInt << 8);
            }
            sGrainPixels = iArr;
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(128, 128, Bitmap.Config.ARGB_8888);
            bitmapCreateBitmap.setPixels(iArr, 0, 128, 0, 0, 128, 128);
            sCurrentGrainBitmap = bitmapCreateBitmap;
            sCurrentGrainOpacity = f;
        }
        startGrainDynamicUpdate();
        BitmapDrawable bitmapDrawable = new BitmapDrawable(resources, sCurrentGrainBitmap);
        bitmapDrawable.setTileModeXY(Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
        return bitmapDrawable;
    }

    public static void debugView(String str, View view) {
        if (view == null) {
            android.util.Log.d(str, "view is null");
            return;
        }
        android.util.Log.d(str, view.getClass().getName());
        android.util.Log.d(str, "width=" + view.getWidth());
        android.util.Log.d(str, "height=" + view.getHeight());
        android.util.Log.d(str, "attached=" + view.isAttachedToWindow());
    }

    public static void debugViewGroup(String str, View view) {
        if (view == null) {
            android.util.Log.d(str, "view is null");
            return;
        }
        if (!(view instanceof ViewGroup)) {
            android.util.Log.d(str, "not a ViewGroup");
            return;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        android.util.Log.d(str, "childCount=" + childCount);
        for (int i = 0; i < childCount && i < 10; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt != null) {
                android.util.Log.d(str, "child[" + i + "]=" + childAt.getClass().getSimpleName() + " h=" + childAt.getHeight());
            }
        }
    }

    public static void debugViewTree(String str, View view, int i) {
        if (view == null) {
            return;
        }
        String simpleName = view.getClass().getSimpleName();
        Drawable background = view.getBackground();
        String simpleName2 = background != null ? background.getClass().getSimpleName() : "null";
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        StringBuilder sbAppend = new StringBuilder().append("d=").append(i).append(" ").append(simpleName).append(" bg=").append(simpleName2).append(" h=").append(view.getHeight()).append(" x=");
        android.util.Log.d(str, sbAppend.append(iArr[0]).append(" y=").append(iArr[1]).toString());
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = viewGroup.getChildAt(i2);
                if (childAt != null) {
                    debugViewTree(str, childAt, i + 1);
                }
            }
        }
    }

    private static void logParentChain(View view) {
        Object parent = view.getParent();
        while (parent instanceof View) {
            View view2 = (View) parent;
            Drawable background = view2.getBackground();
            android.util.Log.d("BlurBg", "parent: " + view2.getClass().getSimpleName() + " bg=" + (background != null ? background.getClass().getSimpleName() : "null"));
            parent = view2.getParent();
        }
    }

    private static void logViewBg(View view) {
        if (view == null) {
            return;
        }
        String simpleName = view.getClass().getSimpleName();
        Drawable background = view.getBackground();
        if (background == null) {
            android.util.Log.d("BlurBg", simpleName + " bg=null");
        } else if (background instanceof ColorDrawable) {
            android.util.Log.d("BlurBg", simpleName + " bg=ColorDrawable color=0x" + Integer.toHexString(((ColorDrawable) background).getColor()));
        } else {
            android.util.Log.d("BlurBg", simpleName + " bg=" + background.getClass().getSimpleName());
        }
    }

    private static Method lsGetDeclaredMethod(Class<?> cls, String str, Class<?>[] clsArr) {
        try {
            return LSPass.getDeclaredMethod(cls, str, clsArr);
        } catch (Throwable th) {
            return null;
        }
    }

    public static void startGrainDynamicUpdate() throws NumberFormatException {
        long j;
        if (sGrainIsUpdating) {
            return;
        }
        try {
            j = Long.parseLong(SwipeManager.getConfigValue("blur_grain_interval"));
        } catch (Exception e) {
            j = 1000;
        }
        if (j < 16) {
            sGrainIsUpdating = false;
            return;
        }
        if (sGrainUpdateHandler == null) {
            sGrainUpdateHandler = new Handler(Looper.getMainLooper());
            sGrainUpdateRunnable = new Runnable() { // from class: swipe.BlurEffectManager.3
                @Override // java.lang.Runnable
                public void run() throws NumberFormatException {
                    BlurEffectManager.sGrainIsUpdating = false;
                    BlurEffectManager.updateGrain();
                    BlurEffectManager.startGrainDynamicUpdate();
                }
            };
        }
        sGrainIsUpdating = true;
        sGrainUpdateHandler.postDelayed(sGrainUpdateRunnable, j);
    }

    public static void updateGrain() throws NumberFormatException {
        float f;
        View view;
        if (!SwipeManager.getConfigValue("blur_grain_enabled").equals("true")) {
            sGrainIsUpdating = false;
            return;
        }
        int[] iArr = sGrainPixels;
        if (sCurrentGrainBitmap == null || iArr == null) {
            return;
        }
        try {
            f = Float.parseFloat(SwipeManager.getConfigValue("blur_grain_update_ratio"));
        } catch (Exception e) {
            f = 0.05f;
        }
        int i = (int) (f * 16384.0f);
        Random random = sGrainRandom;
        int i2 = ((int) (sCurrentGrainOpacity * 255.0f)) << 24;
        for (int i3 = 0; i3 < i; i3++) {
            int iNextInt = random.nextInt(16384);
            int iNextInt2 = random.nextInt(256);
            iArr[iNextInt] = iNextInt2 | (iNextInt2 << 16) | i2 | (iNextInt2 << 8);
        }
        sCurrentGrainBitmap.setPixels(iArr, 0, 128, 0, 0, 128, 128);
        WeakReference<View> weakReference = sTargetView;
        if (weakReference == null || (view = weakReference.get()) == null) {
            return;
        }
        view.invalidate();
    }
}
