package swipe;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.ImageDecoder;
import android.graphics.drawable.AnimatedImageDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.Size;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.bytedance.android.doubaoime.KeyboardJni;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;
import java.io.File;
import java.io.FileInputStream;

/* Decompiled from the original swipe.dex. */
public class CustomToolbar {
    private static final int MAX_GIF_DIM = 256;
    public static LinearLayout bar;
    public static InputViewRoot inst;

    public static void applyTheme() {
        LinearLayout linearLayout = bar;
        if (linearLayout == null) {
            return;
        }
        linearLayout.setBackgroundColor(SwipeManager.isBlurEnabled() ? 0 : !ThemeManager.isDarkMode() ? -2039066 : -14540254);
        int i = ThemeManager.isDarkMode() ? -2039584 : -14540254;
        int childCount = linearLayout.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = linearLayout.getChildAt(i2);
            if (childAt instanceof TextView) {
                ((TextView) childAt).setTextColor(i);
            }
        }
    }

    public static void attach(InputViewRoot inputViewRoot) throws NumberFormatException {
        rebuild(inputViewRoot);
    }

    private static String btnKey(int i, String str) {
        return "toolbar_btn_" + i + str;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v2, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r23v0, types: [android.widget.LinearLayout] */
    private static void buildButton(Context context, int i, LinearLayout linearLayout, float f, boolean z) throws NumberFormatException {
        Object applicationIcon;
        float f2 = 14.0f;
        View view;
        boolean z2;
        Object obj;
        int i2;
        boolean z3;
        float f3 = 8.0f;
        String configValue = SwipeManager.getConfigValue(btnKey(i, "_func"));
        String configValue2 = SwipeManager.getConfigValue(btnKey(i, "_text"));
        String configValue3 = SwipeManager.getConfigValue(btnKey(i, "_icon"));
        if (configValue.equals("none") && configValue2.equals("none") && configValue3.equals("none")) {
            return;
        }
        Object obj2 = null;
        if (configValue3.startsWith("pkg:")) {
            try {
                applicationIcon = context.getPackageManager().getApplicationIcon(configValue3.substring(4));
            } catch (Throwable th) {
                applicationIcon = null;
            }
        } else {
            String strResolveIconPath = resolveIconPath(context, configValue3);
            applicationIcon = strResolveIconPath != null ? isGifPath(strResolveIconPath) ? loadGifDrawable(strResolveIconPath) : loadIconBitmap(strResolveIconPath) : null;
        }
        int i3 = 0;
        if (applicationIcon != null) {
            ImageView imageView = new ImageView(context);
            if (applicationIcon instanceof Bitmap) {
                imageView.setImageBitmap((Bitmap) applicationIcon);
            } else {
                imageView.setImageDrawable((Drawable) applicationIcon);
            }
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            int i4 = (int) (6.0f * f);
            String configValue4 = SwipeManager.getConfigValue(btnKey(i, "_isize"));
            if (!configValue4.equals("none")) {
                try {
                    int i5 = Integer.parseInt(configValue4);
                    if (i5 < 40) {
                        i5 = 40;
                    } else if (i5 > 200) {
                        i5 = 200;
                    }
                    i4 = (int) ((20.0f - (i5 * 0.14f)) * f);
                } catch (NumberFormatException e) {
                }
            }
            int i6 = ((int) (40.0f * f)) - (i4 * 2);
            imageView.setPadding(0, 0, 0, 0);
            LinearLayout.LayoutParams layoutParams = z ? new LinearLayout.LayoutParams(-1, 0, 1.0f) : new LinearLayout.LayoutParams(0, -1, 1.0f);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
            layoutParams2.gravity = 17;
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(i6, i6);
            layoutParams3.gravity = 17;
            imageView.setLayoutParams(layoutParams3);
            FrameLayout frameLayout = new FrameLayout(context);
            frameLayout.setClipChildren(false);
            frameLayout.setClipToPadding(false);
            frameLayout.addView(imageView);
            FrameLayout frameLayout2 = new FrameLayout(context);
            frameLayout2.setClipChildren(false);
            frameLayout2.setClipToPadding(false);
            frameLayout2.addView(frameLayout, layoutParams2);
            linearLayout.addView(frameLayout2, layoutParams);
            obj2 = frameLayout2;
            view = imageView;
        } else {
            TextView textView = new TextView(context);
            if (configValue2.equals("none")) {
                configValue2 = configValue.equals("none") ? "" : configValue.startsWith("cmd:") ? "指令" : FunctionManager.getDisplayName(FunctionManager.getActionIndex(configValue));
            }
            textView.setText(configValue2);
            textView.setGravity(17);
            int i7 = (int) (f * 8.0f);
            int i8 = (int) (4.0f * f);
            textView.setPadding(i7, i8, i7, i8);
            textView.setMinWidth((int) (36.0f * f));
            boolean zIsDarkMode = ThemeManager.isDarkMode();
            String configValue5 = SwipeManager.getConfigValue(btnKey(i, "_tcolor"));
            String configValue6 = SwipeManager.getConfigValue(btnKey(i, "_tcolor_dark"));
            if (zIsDarkMode) {
                configValue5 = configValue6;
            }
            int color = zIsDarkMode ? -2039584 : -14540254;
            if (!configValue5.equals("none")) {
                try {
                    color = Color.parseColor(configValue5);
                } catch (Throwable th2) {
                }
            }
            textView.setTextColor(color);
            String configValue7 = SwipeManager.getConfigValue(btnKey(i, "_tsize"));
            if (configValue7.equals("none")) {
                f2 = 14.0f;
                textView.setTextSize(f2);
                view = textView;
            } else {
                try {
                    f2 = Float.parseFloat(configValue7);
                } catch (NumberFormatException e2) {
                }
                textView.setTextSize(f2);
                view = textView;
            }
        }
        view.setFocusable(true);
        boolean z4 = view instanceof TextView;
        if (z4) {
            boolean zIsDarkMode2 = ThemeManager.isDarkMode();
            String configValue8 = SwipeManager.getConfigValue(btnKey(i, "_bgcolor"));
            String configValue9 = SwipeManager.getConfigValue(btnKey(i, "_bgcolor_dark"));
            if (zIsDarkMode2) {
                configValue8 = configValue9;
            }
            if (!configValue8.equals("none")) {
                GradientDrawable gradientDrawable = new GradientDrawable();
                try {
                    gradientDrawable.setColor(Color.parseColor(configValue8));
                    z3 = true;
                } catch (Throwable th3) {
                    z3 = false;
                }
                if (z3) {
                    String configValue10 = SwipeManager.getConfigValue(btnKey(i, "_radius"));
                    if (configValue10.equals("none")) {
                        f3 = 8.0f;
                        gradientDrawable.setCornerRadius(Math.max(f3, 0.0f) * f);
                        view.setBackground(gradientDrawable);
                    } else {
                        try {
                            f3 = Float.parseFloat(configValue10);
                        } catch (Throwable th4) {
                        }
                        gradientDrawable.setCornerRadius(Math.max(f3, 0.0f) * f);
                        view.setBackground(gradientDrawable);
                    }
                }
            }
        }
        if (Key3DEffect.isSidebarEnabled() && view.getBackground() == null) {
            z2 = z4;
            view.setBackground(new Key3DCircleDrawable(view, 0, Key3DEffect.cornerRadius(), -cfgDp("key_3d_icon_pad", 5.0f, f), cfgFloat("key_3d_icon_strength", 1.6f)));
        } else {
            z2 = z4;
        }
        if (z2) {
            FrameLayout frameLayout3 = new FrameLayout(context);
            frameLayout3.setClipChildren(false);
            frameLayout3.setClipToPadding(false);
            FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-2, -2);
            layoutParams4.gravity = 17;
            view.setLayoutParams(layoutParams4);
            frameLayout3.addView(view);
            linearLayout.addView(frameLayout3, z ? new LinearLayout.LayoutParams(-1, 0, 1.0f) : new LinearLayout.LayoutParams(0, -1, 1.0f));
            obj = frameLayout3;
        } else {
            obj = obj2;
        }
        View r1 = (View) (obj != null ? obj : view);
        try {
            i2 = Integer.parseInt(SwipeManager.getConfigValue(btnKey(i, "_ox")));
        } catch (NumberFormatException e3) {
            i2 = 0;
        }
        r1.setTranslationX(i2 * f);
        try {
            i3 = Integer.parseInt(SwipeManager.getConfigValue(btnKey(i, "_oy")));
        } catch (NumberFormatException e4) {
        }
        r1.setTranslationY(i3 * f);
        view.setClickable(true);
        view.setFocusable(true);
        view.setOnClickListener(new CustomToolbarBtn(configValue));
    }

    private static void buildButtons(Context context, LinearLayout linearLayout, float f, boolean z) throws NumberFormatException {
        for (int i = 1; i <= 12; i++) {
            buildButton(context, i, linearLayout, f, z);
        }
    }

    private static float cfgDp(String str, float f, float f2) {
        try {
            String configValue = SwipeManager.getConfigValue(str);
            if (configValue != null && !configValue.isEmpty() && !configValue.equals("none")) {
                return Float.parseFloat(configValue) * f2;
            }
            return f * f2;
        } catch (Throwable th) {
            return f * f2;
        }
    }

    private static float cfgFloat(String str, float f) {
        try {
            String configValue = SwipeManager.getConfigValue(str);
            if (configValue != null && !configValue.isEmpty() && !configValue.equals("none")) {
                return Float.parseFloat(configValue);
            }
            return f;
        } catch (Throwable th) {
            return f;
        }
    }

    public static void handleButton(String str) {
        KeyboardJni keyboardJni;
        if (str == null || str.equals("none")) {
            return;
        }
        if (str.startsWith("cmd:")) {
            FunctionManager.executeCustomCommand(str.substring(4));
        } else {
            FunctionManager.handleAction(str);
        }
        if (FunctionManager.isCopyAction(str) || (keyboardJni = KeyboardJni.getKeyboardJni()) == null) {
            return;
        }
        keyboardJni.stopInputAndCommitPinyin();
    }

    private static boolean isGifPath(String str) {
        try {
            FileInputStream fileInputStream = new FileInputStream(str);
            byte[] bArr = new byte[3];
            int i = fileInputStream.read(bArr);
            fileInputStream.close();
            if (i >= 3 && bArr[0] == 71 && bArr[1] == 73) {
                return bArr[2] == 70;
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    static /* synthetic */ void lambda$loadGifDrawable$0(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        Size size = imageInfo.getSize();
        int iMax = Math.max(size.getWidth(), size.getHeight());
        if (iMax > MAX_GIF_DIM) {
            double d = 256.0d / iMax;
            imageDecoder.setTargetSize(Math.max(1, (int) Math.round(size.getWidth() * d)), Math.max(1, (int) Math.round(size.getHeight() * d)));
        }
    }

    private static Drawable loadGifDrawable(String str) {
        try {
            Drawable drawableDecodeDrawable = ImageDecoder.decodeDrawable(ImageDecoder.createSource(new File(str)), new ImageDecoder.OnHeaderDecodedListener() { // from class: swipe.CustomToolbar.0
                @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
                public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
                    CustomToolbar.lambda$loadGifDrawable$0(imageDecoder, imageInfo, source);
                }
            });
            if (drawableDecodeDrawable == null) {
                return null;
            }
            if (!(drawableDecodeDrawable instanceof AnimatedImageDrawable)) {
                return drawableDecodeDrawable;
            }
            AnimatedImageDrawable animatedImageDrawable = (AnimatedImageDrawable) drawableDecodeDrawable;
            animatedImageDrawable.start();
            return animatedImageDrawable;
        } catch (Throwable th) {
            return null;
        }
    }

    private static Bitmap loadIconBitmap(String str) {
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            int i = 1;
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(str, options);
            while (true) {
                int i2 = options.outWidth;
                if (options.outHeight > i2) {
                    i2 = options.outHeight;
                }
                if (i2 / i <= 128) {
                    BitmapFactory.Options options2 = new BitmapFactory.Options();
                    options2.inSampleSize = i;
                    return BitmapFactory.decodeFile(str, options2);
                }
                i *= 2;
            }
        } catch (Throwable th) {
            return null;
        }
    }

    public static void rebuild(InputViewRoot inputViewRoot) throws NumberFormatException {
        int i;
        inst = inputViewRoot;
        LinearLayout linearLayout = bar;
        if (linearLayout != null) {
            ViewParent parent = linearLayout.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(linearLayout);
            }
        }
        bar = null;
        if (SwipeManager.getConfigValue("toolbar_enabled").equals("true")) {
            String configValue = SwipeManager.getConfigValue("toolbar_position");
            Context context = inputViewRoot.getContext();
            float f = context.getResources().getDisplayMetrics().density;
            int i2 = 38;
            try {
                i = Integer.parseInt(SwipeManager.getConfigValue("toolbar_side_width"));
            } catch (NumberFormatException e) {
                i = 38;
            }
            try {
                i2 = Integer.parseInt(SwipeManager.getConfigValue("toolbar_hb_height"));
            } catch (NumberFormatException e2) {
            }
            LinearLayout linearLayout2 = new LinearLayout(context);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(17);
            linearLayout2.setClipChildren(false);
            linearLayout2.setClipToPadding(false);
            bar = linearLayout2;
            if (configValue.equals("left")) {
                ((LinearLayout) inputViewRoot.findViewById(Resolved.RES_KEYBOARD_WHOLE_LLM)).addView(linearLayout2, 0, new LinearLayout.LayoutParams((int) (i * f), -2));
                linearLayout2.setOrientation(1);
                linearLayout2.post(new CustomToolbarSize());
            } else if (configValue.equals("right")) {
                ((LinearLayout) inputViewRoot.findViewById(Resolved.RES_KEYBOARD_WHOLE_LLM)).addView(linearLayout2, new LinearLayout.LayoutParams((int) (i * f), -2));
                linearLayout2.setOrientation(1);
                linearLayout2.post(new CustomToolbarSize());
            } else if (configValue.equals("bottom")) {
                LinearLayout linearLayout3 = (LinearLayout) inputViewRoot.findViewById(Resolved.RES_KEYBOARD_WHOLE);
                linearLayout3.addView(linearLayout2, linearLayout3.getChildCount(), new LinearLayout.LayoutParams(-1, (int) (i2 * f)));
            } else {
                ((LinearLayout) inputViewRoot.findViewById(Resolved.RES_KEYBOARD_WHOLE)).addView(linearLayout2, 0, new LinearLayout.LayoutParams(-1, (int) (i2 * f)));
            }
            boolean z = configValue.equals("left") || configValue.equals("right");
            applyTheme();
            buildButtons(context, linearLayout2, f, z);
            relaxClip(linearLayout2, z ? 3 : 2);
        }
    }

    private static void relaxClip(View view, int i) {
        for (int i2 = 0; i2 < i && view != null; i2++) {
            if (view instanceof ViewGroup) {
                ((ViewGroup) view).setClipChildren(false);
            }
            Object parent = view.getParent();
            if (!(parent instanceof View)) {
                return;
            }
            view = (View) parent;
        }
    }

    private static String resolveIconPath(Context context, String str) {
        if (str.equals("none") || str.length() <= 0) {
            return null;
        }
        if (str.charAt(0) != '/') {
            str = context.getFilesDir().getAbsolutePath() + "/" + str;
        }
        if (new File(str).exists()) {
            return str;
        }
        return null;
    }
}
