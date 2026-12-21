.class public Lswipe/BlurEffectManager;
.super Ljava/lang/Object;
.source "BlurEffectManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LSHook"

.field private static sCornerRadii:[F

.field private static sCurrentBlurDrawable:Ljava/lang/Object;

.field private static sCurrentGrainBitmap:Landroid/graphics/Bitmap;

.field private static sCurrentGrainOpacity:F

.field public static sGrainIsUpdating:Z

.field static sGrainPixels:[I

.field private static sGrainRandom:Ljava/util/Random;

.field private static sGrainUpdateHandler:Landroid/os/Handler;

.field private static sGrainUpdateRunnable:Ljava/lang/Runnable;

.field private static sMethodCreateBlurDrawable:Ljava/lang/reflect/Method;

.field private static sMethodGetViewRootImpl:Ljava/lang/reflect/Method;

.field private static sMethodSetBlurRadius:Ljava/lang/reflect/Method;

.field private static sMethodSetCornerRadius:Ljava/lang/reflect/Method;

.field private static sTargetView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 63
    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "getViewRootImpl"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-static {v0, v1, v3}, Lswipe/BlurEffectManager;->lsGetDeclaredMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 64
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 65
    sput-object v0, Lswipe/BlurEffectManager;->sMethodGetViewRootImpl:Ljava/lang/reflect/Method;

    .line 66
    const-string v0, "android.view.ViewRootImpl"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "createBackgroundBlurDrawable"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-static {v0, v3, v4}, Lswipe/BlurEffectManager;->lsGetDeclaredMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 69
    sput-object v0, Lswipe/BlurEffectManager;->sMethodCreateBlurDrawable:Ljava/lang/reflect/Method;

    .line 70
    const-string v0, "com.android.internal.graphics.drawable.BackgroundBlurDrawable"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 72
    const-string v3, "setBlurRadius"

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    invoke-static {v0, v3, v4}, Lswipe/BlurEffectManager;->lsGetDeclaredMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 73
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 74
    sput-object v3, Lswipe/BlurEffectManager;->sMethodSetBlurRadius:Ljava/lang/reflect/Method;

    .line 75
    const-string v3, "setCornerRadius"

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    invoke-static {v0, v3, v4}, Lswipe/BlurEffectManager;->lsGetDeclaredMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 77
    sput-object v0, Lswipe/BlurEffectManager;->sMethodSetCornerRadius:Ljava/lang/reflect/Method;

    .line 78
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lswipe/BlurEffectManager;->sGrainRandom:Ljava/util/Random;

    .line 79
    sput-boolean v2, Lswipe/BlurEffectManager;->sGrainIsUpdating:Z

    .line 80
    const/4 v0, 0x0

    sput-object v0, Lswipe/BlurEffectManager;->sTargetView:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    goto :goto_0

    .line 81
    :catch_0
    move-exception v0

    .line 83
    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyBlurEffect()V
    .locals 19

    .line 86
    invoke-static {}, Lswipe/SwipeManager;->isBlurEnabled()Z

    move-result v1

    .line 87
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v2

    .line 88
    if-nez v2, :cond_0

    .line 89
    return-void

    .line 91
    :cond_0
    invoke-virtual {v2}, Lcom/bytedance/android/doubaoime/ImeService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 92
    invoke-virtual {v2}, Lcom/bytedance/android/doubaoime/ImeService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ne v3, v5, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v6

    .line 93
    :goto_0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 97
    const-string v7, "blur_enabled"

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "true"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v9, "LSHook"

    const-string v10, "custom_keyboard_bg"

    const/4 v11, 0x0

    if-nez v7, :cond_2

    .line 98
    invoke-static {v10}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 99
    sput-object v11, Lswipe/BlurEffectManager;->sTargetView:Ljava/lang/ref/WeakReference;

    .line 100
    const-string v0, "[blur] \u6709\u81ea\u5b9a\u4e49\u952e\u76d8\u58c1\u7eb8\u4e14 blur \u5173 \u2192 \u8df3\u8fc7 blur \u80cc\u666f\uff08\u907f\u514d\u76d6\u4f4f\u58c1\u7eb8\u5c42\uff09"

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    return-void

    .line 103
    :cond_2
    const v7, 0x7f0a04b9

    if-eqz v1, :cond_6

    .line 104
    sget-object v12, Lswipe/BlurEffectManager;->sCurrentBlurDrawable:Ljava/lang/Object;

    check-cast v12, Landroid/graphics/drawable/Drawable;

    .line 105
    if-eqz v12, :cond_6

    .line 106
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v13

    .line 107
    instance-of v14, v13, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v14, :cond_3

    .line 108
    check-cast v13, Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {v13, v6}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    .line 110
    :cond_3
    if-ne v13, v12, :cond_4

    .line 111
    new-instance v13, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v13, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    :cond_4
    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    .line 114
    if-eqz v13, :cond_6

    .line 115
    invoke-virtual {v13}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v14

    .line 116
    instance-of v15, v14, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v15, :cond_5

    .line 117
    check-cast v14, Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {v14, v6}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    .line 119
    :cond_5
    if-ne v14, v12, :cond_6

    .line 120
    new-instance v12, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v12, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v13, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 125
    :cond_6
    if-eqz v3, :cond_9

    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->isFloatingMode()Z

    move-result v12

    if-eqz v12, :cond_9

    .line 131
    invoke-static {v10}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 132
    sput-object v11, Lswipe/BlurEffectManager;->sTargetView:Ljava/lang/ref/WeakReference;

    .line 133
    const-string v0, "[blur] \u6a2a\u5c4f+\u60ac\u6d6e + \u81ea\u5b9a\u4e49\u952e\u76d8\u58c1\u7eb8 \u2192 \u8df3\u8fc7 blur \u80cc\u666f\uff08\u907f\u514d\u76d6\u4f4f\u58c1\u7eb8\u5c42\uff09"

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    return-void

    .line 136
    :cond_7
    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 137
    if-nez v0, :cond_8

    .line 138
    return-void

    .line 140
    :cond_8
    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v7, Lswipe/BlurEffectManager;->sTargetView:Ljava/lang/ref/WeakReference;

    move-object v7, v0

    goto :goto_1

    .line 142
    :cond_9
    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v7, Lswipe/BlurEffectManager;->sTargetView:Ljava/lang/ref/WeakReference;

    move-object v7, v0

    .line 147
    :goto_1
    const/4 v10, 0x7

    const/4 v12, 0x6

    const/4 v13, 0x5

    const/4 v14, 0x4

    const/16 v15, 0x8

    const/4 v9, 0x3

    if-eqz v3, :cond_a

    .line 148
    nop

    .line 150
    :try_start_0
    const-string v0, "blur_landscape_radius"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    move/from16 v16, v0

    goto :goto_2

    .line 151
    :catch_0
    move-exception v0

    const/16 v16, 0x14

    .line 153
    :goto_2
    nop

    .line 154
    invoke-virtual {v2}, Lcom/bytedance/android/doubaoime/ImeService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v0, v2

    .line 155
    new-array v2, v15, [F

    aput v0, v2, v6

    aput v0, v2, v4

    aput v0, v2, v5

    aput v0, v2, v9

    aput v0, v2, v14

    aput v0, v2, v13

    aput v0, v2, v12

    aput v0, v2, v10

    sput-object v2, Lswipe/BlurEffectManager;->sCornerRadii:[F

    .line 156
    move v2, v0

    move/from16 v17, v10

    move/from16 v18, v12

    goto/16 :goto_9

    .line 157
    :cond_a
    nop

    .line 159
    :try_start_1
    const-string v0, "blur_portrait_radius"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 161
    move/from16 v16, v0

    goto :goto_3

    .line 160
    :catch_1
    move-exception v0

    const/16 v16, 0x14

    .line 162
    :goto_3
    nop

    .line 163
    nop

    .line 165
    :try_start_2
    const-string v0, "blur_corner_radius_tl"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 167
    move v3, v0

    goto :goto_4

    .line 166
    :catch_2
    move-exception v0

    move v3, v6

    .line 168
    :goto_4
    nop

    .line 170
    :try_start_3
    const-string v0, "blur_corner_radius_tr"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_3

    .line 172
    move/from16 v17, v10

    move v10, v0

    goto :goto_5

    .line 171
    :catch_3
    move-exception v0

    move/from16 v17, v10

    move v10, v6

    .line 173
    :goto_5
    nop

    .line 175
    :try_start_4
    const-string v0, "blur_corner_radius_br"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_4

    .line 177
    move v11, v0

    goto :goto_6

    .line 176
    :catch_4
    move-exception v0

    move v11, v6

    .line 178
    :goto_6
    nop

    .line 180
    :try_start_5
    const-string v0, "blur_corner_radius_bl"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_5

    .line 182
    goto :goto_7

    .line 181
    :catch_5
    move-exception v0

    move v0, v6

    .line 183
    :goto_7
    invoke-virtual {v2}, Lcom/bytedance/android/doubaoime/ImeService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 184
    int-to-float v3, v3

    mul-float/2addr v3, v2

    .line 185
    int-to-float v10, v10

    mul-float/2addr v10, v2

    .line 186
    int-to-float v11, v11

    mul-float/2addr v11, v2

    .line 187
    int-to-float v0, v0

    mul-float/2addr v0, v2

    .line 188
    nop

    .line 189
    cmpl-float v2, v10, v3

    if-lez v2, :cond_b

    .line 190
    move v2, v10

    goto :goto_8

    .line 189
    :cond_b
    move v2, v3

    .line 192
    :goto_8
    cmpl-float v18, v11, v2

    if-lez v18, :cond_c

    .line 193
    move v2, v11

    .line 195
    :cond_c
    cmpl-float v18, v0, v2

    if-lez v18, :cond_d

    .line 196
    move v2, v0

    .line 198
    :cond_d
    nop

    .line 199
    move/from16 v18, v12

    new-array v12, v15, [F

    aput v3, v12, v6

    aput v3, v12, v4

    aput v10, v12, v5

    aput v10, v12, v9

    aput v11, v12, v14

    aput v11, v12, v13

    aput v0, v12, v18

    aput v0, v12, v17

    sput-object v12, Lswipe/BlurEffectManager;->sCornerRadii:[F

    .line 202
    :goto_9
    nop

    .line 203
    if-eqz v1, :cond_13

    .line 204
    sget-object v0, Lswipe/BlurEffectManager;->sMethodGetViewRootImpl:Ljava/lang/reflect/Method;

    .line 205
    if-nez v0, :cond_e

    .line 206
    return-void

    .line 209
    :cond_e
    :try_start_6
    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v7, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 210
    if-nez v0, :cond_f

    .line 211
    nop

    .line 212
    new-instance v0, Lswipe/BlurEffectManager$1;

    invoke-direct {v0}, Lswipe/BlurEffectManager$1;-><init>()V

    invoke-virtual {v7, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 218
    return-void

    .line 220
    :cond_f
    sget-object v3, Lswipe/BlurEffectManager;->sMethodCreateBlurDrawable:Ljava/lang/reflect/Method;

    .line 221
    if-nez v3, :cond_10

    .line 222
    return-void

    .line 224
    :cond_10
    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 225
    sput-object v3, Lswipe/BlurEffectManager;->sCurrentBlurDrawable:Ljava/lang/Object;

    .line 226
    sget-object v0, Lswipe/BlurEffectManager;->sMethodSetBlurRadius:Ljava/lang/reflect/Method;
    :try_end_6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_6 .. :try_end_6} :catch_8

    .line 227
    if-eqz v0, :cond_11

    .line 229
    :try_start_7
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v0, v3, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_7 .. :try_end_7} :catch_6

    .line 231
    goto :goto_a

    .line 230
    :catch_6
    move-exception v0

    .line 233
    :cond_11
    :goto_a
    :try_start_8
    sget-object v0, Lswipe/BlurEffectManager;->sMethodSetCornerRadius:Ljava/lang/reflect/Method;
    :try_end_8
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_8 .. :try_end_8} :catch_8

    .line 234
    if-nez v0, :cond_12

    .line 235
    return-void

    .line 238
    :cond_12
    :try_start_9
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v0, v3, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_9} :catch_7

    .line 241
    nop

    .line 244
    goto :goto_b

    .line 239
    :catch_7
    move-exception v0

    .line 240
    return-void

    .line 242
    :catch_8
    move-exception v0

    .line 243
    return-void

    .line 203
    :cond_13
    const/4 v3, 0x0

    .line 247
    :goto_b
    const/4 v0, 0x0

    cmpl-float v0, v2, v0

    if-eqz v0, :cond_14

    .line 248
    invoke-virtual {v7, v4}, Landroid/view/View;->setClipToOutline(Z)V

    .line 249
    sget-object v0, Lswipe/BlurEffectManager;->sCornerRadii:[F

    .line 250
    new-instance v2, Lswipe/BlurEffectManager$2;

    invoke-direct {v2, v0}, Lswipe/BlurEffectManager$2;-><init>([F)V

    invoke-virtual {v7, v2}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 259
    goto :goto_c

    .line 260
    :cond_14
    invoke-virtual {v7, v6}, Landroid/view/View;->setClipToOutline(Z)V

    .line 263
    :goto_c
    if-eqz v1, :cond_2d

    .line 264
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 265
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v2

    .line 269
    if-eqz v2, :cond_15

    :try_start_a
    const-string v0, "blur_gradient_start_dark"

    goto :goto_d

    :cond_15
    const-string v0, "blur_gradient_start"

    .line 268
    :goto_d
    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    .line 272
    move v10, v0

    goto :goto_f

    .line 270
    :catch_9
    move-exception v0

    .line 271
    if-eqz v2, :cond_16

    const/high16 v0, -0x4d000000

    goto :goto_e

    :cond_16
    const/high16 v0, 0x10ff0000

    :goto_e
    move v10, v0

    .line 276
    :goto_f
    if-eqz v2, :cond_17

    :try_start_b
    const-string v0, "blur_gradient_center_dark"

    goto :goto_10

    :cond_17
    const-string v0, "blur_gradient_center"

    .line 275
    :goto_10
    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_a

    .line 279
    move v11, v0

    goto :goto_12

    .line 277
    :catch_a
    move-exception v0

    .line 278
    if-eqz v2, :cond_18

    const v0, -0x4c7e7c6f

    goto :goto_11

    :cond_18
    const v0, 0x108aa3bb

    :goto_11
    move v11, v0

    .line 283
    :goto_12
    if-eqz v2, :cond_19

    :try_start_c
    const-string v0, "blur_gradient_end_dark"

    goto :goto_13

    :cond_19
    const-string v0, "blur_gradient_end"

    .line 282
    :goto_13
    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_b

    .line 286
    goto :goto_14

    .line 284
    :catch_b
    move-exception v0

    .line 285
    if-eqz v2, :cond_1a

    const v0, -0x4cffab96

    goto :goto_14

    :cond_1a
    const v0, 0x104f84ff

    .line 287
    :goto_14
    filled-new-array {v10, v11, v0}, [I

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 290
    :try_start_d
    const-string v0, "blur_gradient_orient"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_c

    .line 293
    goto :goto_15

    .line 291
    :catch_c
    move-exception v0

    .line 292
    move/from16 v10, v17

    .line 294
    :goto_15
    if-ne v10, v15, :cond_1b

    .line 295
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 296
    nop

    .line 298
    :try_start_e
    const-string v0, "blur_gradient_radius"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_d

    .line 300
    goto :goto_16

    .line 299
    :catch_d
    move-exception v0

    const/16 v0, 0x1f4

    .line 301
    :goto_16
    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 302
    goto :goto_1b

    :cond_1b
    const/16 v0, 0x9

    if-ne v10, v0, :cond_1c

    .line 303
    invoke-virtual {v1, v5}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 304
    nop

    .line 306
    const/high16 v2, 0x3f000000    # 0.5f

    :try_start_f
    const-string v0, "blur_gradient_center_x"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_e

    .line 308
    move v10, v0

    goto :goto_17

    .line 307
    :catch_e
    move-exception v0

    move v10, v2

    .line 309
    :goto_17
    nop

    .line 311
    :try_start_10
    const-string v0, "blur_gradient_center_y"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_f

    .line 313
    goto :goto_18

    .line 312
    :catch_f
    move-exception v0

    .line 314
    :goto_18
    invoke-virtual {v1, v10, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientCenter(FF)V

    .line 315
    goto :goto_1b

    .line 317
    :cond_1c
    if-nez v10, :cond_1d

    .line 318
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_1a

    .line 319
    :cond_1d
    if-ne v10, v4, :cond_1e

    .line 320
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TR_BL:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_1a

    .line 321
    :cond_1e
    if-ne v10, v5, :cond_1f

    .line 322
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->RIGHT_LEFT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_1a

    .line 323
    :cond_1f
    if-ne v10, v9, :cond_20

    .line 324
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->BR_TL:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_1a

    .line 325
    :cond_20
    if-ne v10, v14, :cond_21

    .line 326
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_1a

    .line 327
    :cond_21
    if-ne v10, v13, :cond_22

    .line 328
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->BL_TR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_1a

    .line 330
    :cond_22
    move/from16 v2, v18

    if-ne v10, v2, :cond_23

    .line 331
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_19

    .line 332
    :cond_23
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    :goto_19
    nop

    .line 334
    :goto_1a
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    .line 336
    :goto_1b
    sget-object v0, Lswipe/BlurEffectManager;->sCornerRadii:[F

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 339
    :try_start_11
    const-string v0, "blur_stroke_size"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_10

    .line 342
    move v2, v0

    goto :goto_1c

    .line 340
    :catch_10
    move-exception v0

    .line 341
    move v2, v9

    .line 346
    :goto_1c
    :try_start_12
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "blur_stroke_color_dark"

    goto :goto_1d

    :cond_24
    const-string v0, "blur_stroke_color"

    .line 345
    :goto_1d
    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_11

    .line 349
    goto :goto_1e

    .line 347
    :catch_11
    move-exception v0

    .line 348
    const v0, -0x7f000001

    .line 350
    :goto_1e
    invoke-virtual {v1, v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 352
    const-string v0, "blur_grain_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 353
    nop

    .line 355
    :try_start_13
    const-string v0, "blur_grain_opacity"

    .line 356
    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 355
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_12

    .line 358
    goto :goto_1f

    .line 357
    :catch_12
    move-exception v0

    const v0, 0x3d4ccccd    # 0.05f

    .line 359
    :goto_1f
    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-static {v0, v10}, Lswipe/BlurEffectManager;->createGrainDrawable(FLandroid/content/res/Resources;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v11

    .line 360
    goto :goto_20

    .line 361
    :cond_25
    const/4 v11, 0x0

    .line 363
    :goto_20
    if-eqz v11, :cond_26

    goto :goto_21

    :cond_26
    move v9, v5

    :goto_21
    new-array v0, v9, [Landroid/graphics/drawable/Drawable;

    .line 364
    check-cast v3, Landroid/graphics/drawable/Drawable;

    aput-object v3, v0, v6

    .line 365
    aput-object v1, v0, v4

    .line 366
    if-eqz v11, :cond_27

    .line 367
    aput-object v11, v0, v5

    .line 371
    :cond_27
    const v1, 0x7f0a058c

    invoke-virtual {v7, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 372
    if-eqz v1, :cond_28

    .line 373
    invoke-virtual {v1, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 375
    :cond_28
    new-instance v9, Landroid/graphics/drawable/LayerDrawable;

    invoke-direct {v9, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 376
    neg-int v0, v2

    .line 377
    nop

    .line 378
    const-string v1, "blur_stroke_left"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    move v11, v6

    goto :goto_22

    :cond_29
    move v11, v0

    .line 379
    :goto_22
    const-string v1, "blur_stroke_top"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    move v12, v6

    goto :goto_23

    :cond_2a
    move v12, v0

    .line 380
    :goto_23
    const-string v1, "blur_stroke_right"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    move v13, v6

    goto :goto_24

    :cond_2b
    move v13, v0

    .line 381
    :goto_24
    const-string v1, "blur_stroke_bottom"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    move v14, v6

    goto :goto_25

    :cond_2c
    move v14, v0

    .line 377
    :goto_25
    const/4 v10, 0x1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 382
    invoke-virtual {v7, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 384
    :cond_2d
    return-void
.end method

.method public static applyNavigationBarTransparency()V
    .locals 6

    .line 387
    invoke-static {}, Lswipe/SwipeManager;->isBlurEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 388
    return-void

    .line 390
    :cond_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 391
    if-nez v0, :cond_1

    .line 392
    return-void

    .line 394
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    .line 395
    if-nez v0, :cond_2

    .line 396
    return-void

    .line 398
    :cond_2
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 399
    if-nez v0, :cond_3

    .line 400
    return-void

    .line 402
    :cond_3
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 403
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x0

    if-lt v2, v3, :cond_5

    .line 404
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    .line 405
    const-string v3, "blur_layout_stable"

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "true"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 406
    or-int/lit16 v2, v2, 0x200

    .line 408
    :cond_4
    or-int/lit16 v2, v2, 0x100

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 409
    invoke-virtual {v0, v4}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 411
    :cond_5
    invoke-virtual {v0, v4}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 412
    nop

    .line 413
    invoke-static {v0, v1}, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;

    move-result-object v0

    .line 414
    if-eqz v0, :cond_6

    .line 415
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightNavigationBars(Z)V

    .line 417
    :cond_6
    return-void
.end method

.method public static createGrainDrawable(FLandroid/content/res/Resources;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 9

    .line 420
    sget-object v0, Lswipe/BlurEffectManager;->sCurrentGrainBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    sget v0, Lswipe/BlurEffectManager;->sCurrentGrainOpacity:F

    cmpl-float v0, v0, p0

    if-eqz v0, :cond_2

    .line 421
    :cond_0
    const/16 v0, 0x4000

    new-array v2, v0, [I

    .line 422
    sget-object v1, Lswipe/BlurEffectManager;->sGrainRandom:Ljava/util/Random;

    .line 423
    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v3, p0

    float-to-int v3, v3

    shl-int/lit8 v3, v3, 0x18

    .line 424
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    .line 425
    const/16 v5, 0x100

    invoke-virtual {v1, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    .line 426
    shl-int/lit8 v6, v5, 0x10

    or-int/2addr v6, v3

    shl-int/lit8 v7, v5, 0x8

    or-int/2addr v6, v7

    or-int/2addr v5, v6

    aput v5, v2, v4

    .line 424
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 428
    :cond_1
    sput-object v2, Lswipe/BlurEffectManager;->sGrainPixels:[I

    .line 429
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x80

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 430
    const/16 v7, 0x80

    const/16 v8, 0x80

    const/4 v3, 0x0

    const/16 v4, 0x80

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 431
    sput-object v1, Lswipe/BlurEffectManager;->sCurrentGrainBitmap:Landroid/graphics/Bitmap;

    .line 432
    sput p0, Lswipe/BlurEffectManager;->sCurrentGrainOpacity:F

    .line 434
    :cond_2
    invoke-static {}, Lswipe/BlurEffectManager;->startGrainDynamicUpdate()V

    .line 435
    new-instance p0, Landroid/graphics/drawable/BitmapDrawable;

    sget-object v0, Lswipe/BlurEffectManager;->sCurrentGrainBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0, p1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 436
    sget-object p1, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v0, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/BitmapDrawable;->setTileModeXY(Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 437
    return-object p0
.end method

.method public static debugView(Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 441
    if-nez p1, :cond_0

    .line 442
    const-string p1, "view is null"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    return-void

    .line 445
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "attached="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    return-void
.end method

.method public static debugViewGroup(Ljava/lang/String;Landroid/view/View;)V
    .locals 5

    .line 452
    if-nez p1, :cond_0

    .line 453
    const-string p1, "view is null"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    return-void

    .line 456
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    .line 457
    const-string p1, "not a ViewGroup"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    return-void

    .line 460
    :cond_1
    check-cast p1, Landroid/view/ViewGroup;

    .line 461
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 462
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "childCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    const/16 v2, 0xa

    if-ge v1, v2, :cond_3

    .line 464
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 465
    if-eqz v2, :cond_2

    .line 466
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "child["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " h="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 467
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 466
    invoke-static {p0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 470
    :cond_3
    return-void
.end method

.method public static debugViewTree(Ljava/lang/String;Landroid/view/View;I)V
    .locals 5

    .line 473
    if-nez p1, :cond_0

    .line 474
    return-void

    .line 476
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 477
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 478
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, "null"

    .line 479
    :goto_0
    const/4 v2, 0x2

    new-array v2, v2, [I

    .line 480
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 481
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "d="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " bg="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " h="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    aget v3, v2, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " y="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 484
    check-cast p1, Landroid/view/ViewGroup;

    .line 485
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 486
    nop

    :goto_1
    if-ge v1, v0, :cond_3

    .line 487
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 488
    if-eqz v2, :cond_2

    .line 489
    add-int/lit8 v4, p2, 0x1

    invoke-static {p0, v2, v4}, Lswipe/BlurEffectManager;->debugViewTree(Ljava/lang/String;Landroid/view/View;I)V

    .line 486
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 493
    :cond_3
    return-void
.end method

.method private static logParentChain(Landroid/view/View;)V
    .locals 3

    .line 496
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 497
    :goto_0
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 498
    check-cast p0, Landroid/view/View;

    .line 499
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 500
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 501
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_0
    const-string v0, "null"

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 500
    const-string v1, "BlurBg"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 503
    goto :goto_0

    .line 504
    :cond_1
    return-void
.end method

.method private static logViewBg(Landroid/view/View;)V
    .locals 3

    .line 507
    if-nez p0, :cond_0

    .line 508
    return-void

    .line 510
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 511
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 512
    const-string v1, "BlurBg"

    if-nez p0, :cond_1

    .line 513
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " bg=null"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    return-void

    .line 516
    :cond_1
    instance-of v2, p0, Landroid/graphics/drawable/ColorDrawable;

    if-nez v2, :cond_2

    .line 517
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " bg="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    return-void

    .line 520
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " bg=ColorDrawable color=0x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    check-cast p0, Landroid/graphics/drawable/ColorDrawable;

    .line 521
    invoke-virtual {p0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 520
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    return-void
.end method

.method private static lsGetDeclaredMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 589
    :try_start_0
    invoke-static {p0, p1, p2}, Lswipe/LSPass;->getDeclaredMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 590
    :catchall_0
    move-exception p0

    .line 591
    const/4 p0, 0x0

    return-object p0
.end method

.method public static startGrainDynamicUpdate()V
    .locals 4

    .line 525
    sget-boolean v0, Lswipe/BlurEffectManager;->sGrainIsUpdating:Z

    if-eqz v0, :cond_0

    .line 526
    return-void

    .line 528
    :cond_0
    nop

    .line 530
    :try_start_0
    const-string v0, "blur_grain_interval"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 532
    goto :goto_0

    .line 531
    :catch_0
    move-exception v0

    const-wide/16 v0, 0x3e8

    .line 533
    :goto_0
    const-wide/16 v2, 0x10

    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    .line 534
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/BlurEffectManager;->sGrainIsUpdating:Z

    .line 535
    return-void

    .line 537
    :cond_1
    sget-object v2, Lswipe/BlurEffectManager;->sGrainUpdateHandler:Landroid/os/Handler;

    if-nez v2, :cond_2

    .line 538
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lswipe/BlurEffectManager;->sGrainUpdateHandler:Landroid/os/Handler;

    .line 539
    new-instance v2, Lswipe/BlurEffectManager$3;

    invoke-direct {v2}, Lswipe/BlurEffectManager$3;-><init>()V

    sput-object v2, Lswipe/BlurEffectManager;->sGrainUpdateRunnable:Ljava/lang/Runnable;

    .line 548
    :cond_2
    const/4 v2, 0x1

    sput-boolean v2, Lswipe/BlurEffectManager;->sGrainIsUpdating:Z

    .line 549
    sget-object v2, Lswipe/BlurEffectManager;->sGrainUpdateHandler:Landroid/os/Handler;

    sget-object v3, Lswipe/BlurEffectManager;->sGrainUpdateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 550
    return-void
.end method

.method public static updateGrain()V
    .locals 10

    .line 553
    const-string v0, "blur_grain_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 554
    sput-boolean v1, Lswipe/BlurEffectManager;->sGrainIsUpdating:Z

    .line 555
    return-void

    .line 557
    :cond_0
    sget-object v3, Lswipe/BlurEffectManager;->sGrainPixels:[I

    .line 558
    sget-object v0, Lswipe/BlurEffectManager;->sCurrentGrainBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    if-nez v3, :cond_1

    goto :goto_2

    .line 561
    :cond_1
    nop

    .line 563
    :try_start_0
    const-string v0, "blur_grain_update_ratio"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 565
    goto :goto_0

    .line 564
    :catch_0
    move-exception v0

    const v0, 0x3d4ccccd    # 0.05f

    .line 566
    :goto_0
    const/high16 v2, 0x46800000    # 16384.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    .line 567
    sget-object v2, Lswipe/BlurEffectManager;->sGrainRandom:Ljava/util/Random;

    .line 568
    sget v4, Lswipe/BlurEffectManager;->sCurrentGrainOpacity:F

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    shl-int/lit8 v4, v4, 0x18

    .line 569
    nop

    :goto_1
    if-ge v1, v0, :cond_2

    .line 570
    const/16 v5, 0x4000

    invoke-virtual {v2, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    .line 571
    const/16 v6, 0x100

    invoke-virtual {v2, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    .line 572
    shl-int/lit8 v7, v6, 0x10

    or-int/2addr v7, v4

    shl-int/lit8 v8, v6, 0x8

    or-int/2addr v7, v8

    or-int/2addr v6, v7

    aput v6, v3, v5

    .line 569
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 574
    :cond_2
    sget-object v2, Lswipe/BlurEffectManager;->sCurrentGrainBitmap:Landroid/graphics/Bitmap;

    const/16 v8, 0x80

    const/16 v9, 0x80

    const/4 v4, 0x0

    const/16 v5, 0x80

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 575
    sget-object v0, Lswipe/BlurEffectManager;->sTargetView:Ljava/lang/ref/WeakReference;

    .line 576
    if-nez v0, :cond_3

    .line 577
    return-void

    .line 579
    :cond_3
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 580
    if-nez v0, :cond_4

    .line 581
    return-void

    .line 583
    :cond_4
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 584
    return-void

    .line 559
    :cond_5
    :goto_2
    return-void
.end method
