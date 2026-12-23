.class public Lswipe/CustomToolbar;
.super Ljava/lang/Object;
.source "CustomToolbar.java"


# static fields
.field private static final MAX_GIF_DIM:I = 0x100

.field public static bar:Landroid/widget/LinearLayout;

.field public static inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyTheme()V
    .locals 6

    .line 55
    sget-object v0, Lswipe/CustomToolbar;->bar:Landroid/widget/LinearLayout;

    .line 56
    if-nez v0, :cond_0

    .line 57
    return-void

    .line 59
    :cond_0
    invoke-static {}, Lswipe/SwipeManager;->isBlurEnabled()Z

    move-result v1

    const v2, -0xddddde

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 60
    move v1, v3

    goto :goto_0

    .line 61
    :cond_1
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v1

    if-nez v1, :cond_2

    const v1, -0x1f1d1a

    goto :goto_0

    :cond_2
    move v1, v2

    .line 59
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 62
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    const v2, -0x1f1f20

    .line 63
    :goto_1
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    .line 64
    nop

    :goto_2
    if-ge v3, v1, :cond_5

    .line 65
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 66
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_4

    .line 67
    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 70
    :cond_5
    return-void
.end method

.method public static attach(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V
    .locals 0

    .line 47
    invoke-static {p0}, Lswipe/CustomToolbar;->rebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 48
    return-void
.end method

.method private static btnKey(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toolbar_btn_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildButton(Landroid/content/Context;ILandroid/widget/LinearLayout;FZ)V
    .locals 21

    .line 74
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    const-string v0, "_func"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 75
    const-string v0, "_text"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 76
    const-string v0, "_icon"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    const-string v7, "none"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 79
    return-void

    .line 83
    :cond_0
    nop

    .line 84
    const-string v8, "pkg:"

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_1

    .line 86
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    const/4 v10, 0x4

    invoke-virtual {v0, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    goto :goto_0

    .line 87
    :catchall_0
    move-exception v0

    .line 88
    nop

    .line 89
    move-object v0, v9

    goto :goto_0

    .line 91
    :cond_1
    invoke-static {v1, v0}, Lswipe/CustomToolbar;->resolveIconPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 92
    if-eqz v0, :cond_3

    .line 93
    invoke-static {v0}, Lswipe/CustomToolbar;->isGifPath(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-static {v0}, Lswipe/CustomToolbar;->loadGifDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lswipe/CustomToolbar;->loadIconBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 92
    :cond_3
    move-object v0, v9

    .line 101
    :goto_0
    nop

    .line 102
    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/16 v11, 0x11

    const/4 v12, -0x1

    const/4 v13, 0x0

    if-eqz v0, :cond_9

    .line 104
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 105
    instance-of v9, v0, Landroid/graphics/Bitmap;

    if-eqz v9, :cond_4

    .line 106
    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    .line 108
    :cond_4
    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 110
    :goto_1
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 113
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float/2addr v0, v4

    float-to-int v9, v0

    .line 114
    const-string v0, "_isize"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 115
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_7

    .line 117
    :try_start_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 121
    const/16 v9, 0x28

    if-ge v0, v9, :cond_5

    .line 122
    move v0, v9

    goto :goto_2

    .line 123
    :cond_5
    const/16 v9, 0xc8

    if-le v0, v9, :cond_6

    .line 124
    move v0, v9

    .line 126
    :cond_6
    :goto_2
    int-to-float v0, v0

    const v9, 0x3e0f5c29    # 0.14f

    mul-float/2addr v0, v9

    const/high16 v9, 0x41a00000    # 20.0f

    sub-float/2addr v9, v0

    mul-float/2addr v9, v4

    float-to-int v9, v9

    .line 128
    goto :goto_3

    .line 127
    :catch_0
    move-exception v0

    .line 131
    :cond_7
    :goto_3
    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr v0, v4

    float-to-int v0, v0

    mul-int/lit8 v9, v9, 0x2

    sub-int/2addr v0, v9

    .line 132
    invoke-virtual {v6, v13, v13, v13, v13}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 135
    if-eqz p4, :cond_8

    .line 136
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v12, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_4

    .line 137
    :cond_8
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v13, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 139
    :goto_4
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 140
    iput v11, v14, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 142
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v15, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 143
    iput v11, v15, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 144
    invoke-virtual {v6, v15}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 147
    invoke-virtual {v0, v13}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 148
    invoke-virtual {v0, v13}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 149
    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 151
    new-instance v15, Landroid/widget/FrameLayout;

    invoke-direct {v15, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 152
    invoke-virtual {v15, v13}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 153
    invoke-virtual {v15, v13}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 154
    invoke-virtual {v15, v0, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    invoke-virtual {v3, v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    nop

    .line 157
    nop

    .line 158
    move-object v9, v15

    goto/16 :goto_9

    .line 160
    :cond_9
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 162
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 163
    goto :goto_5

    .line 164
    :cond_a
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 165
    const-string v6, ""

    goto :goto_5

    .line 166
    :cond_b
    const-string v0, "cmd:"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 167
    const-string v6, "\u6307\u4ee4"

    goto :goto_5

    .line 169
    :cond_c
    invoke-static {v5}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object v6

    .line 171
    :goto_5
    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    invoke-virtual {v14, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 174
    mul-float v0, v4, v8

    float-to-int v0, v0

    .line 175
    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v6, v4

    float-to-int v6, v6

    .line 176
    invoke-virtual {v14, v0, v6, v0, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 178
    const/high16 v0, 0x42100000    # 36.0f

    mul-float/2addr v0, v4

    float-to-int v0, v0

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 181
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    .line 182
    const-string v6, "_tcolor"

    invoke-static {v2, v6}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 183
    const-string v15, "_tcolor_dark"

    invoke-static {v2, v15}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 184
    if-eqz v0, :cond_d

    .line 185
    move-object v6, v15

    .line 187
    :cond_d
    if-eqz v0, :cond_e

    const v0, -0x1f1f20

    goto :goto_6

    :cond_e
    const v0, -0xddddde

    :goto_6
    move v15, v0

    .line 188
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 190
    :try_start_2
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 192
    goto :goto_7

    .line 191
    :catchall_1
    move-exception v0

    .line 194
    :cond_f
    :goto_7
    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 196
    nop

    .line 197
    const-string v0, "_tsize"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 198
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_10

    .line 200
    :try_start_3
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1

    .line 202
    goto :goto_8

    .line 201
    :catch_1
    move-exception v0

    .line 204
    :cond_10
    const/high16 v0, 0x41600000    # 14.0f

    :goto_8
    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 205
    move-object v6, v14

    .line 209
    :goto_9
    const/4 v14, 0x1

    invoke-virtual {v6, v14}, Landroid/view/View;->setFocusable(Z)V

    .line 212
    instance-of v15, v6, Landroid/widget/TextView;

    if-eqz v15, :cond_13

    .line 213
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    .line 214
    const-string v8, "_bgcolor"

    invoke-static {v2, v8}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 215
    const-string v14, "_bgcolor_dark"

    invoke-static {v2, v14}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 216
    if-eqz v0, :cond_11

    .line 217
    move-object v8, v14

    .line 219
    :cond_11
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 220
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 221
    nop

    .line 223
    :try_start_4
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 226
    const/4 v0, 0x1

    goto :goto_a

    .line 224
    :catchall_2
    move-exception v0

    .line 225
    move v0, v13

    .line 227
    :goto_a
    if-eqz v0, :cond_13

    .line 228
    nop

    .line 229
    const-string v0, "_radius"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 230
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_12

    .line 232
    :try_start_5
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 234
    goto :goto_b

    .line 233
    :catchall_3
    move-exception v0

    .line 236
    :cond_12
    const/high16 v8, 0x41000000    # 8.0f

    :goto_b
    const/4 v0, 0x0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 237
    mul-float/2addr v0, v4

    invoke-virtual {v14, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 238
    invoke-virtual {v6, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 247
    :cond_13
    invoke-static {}, Lswipe/Key3DEffect;->isSidebarEnabled()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {v6}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_14

    .line 248
    const-string v0, "key_3d_icon_pad"

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-static {v0, v7, v4}, Lswipe/CustomToolbar;->cfgDp(Ljava/lang/String;FF)F

    move-result v0

    .line 249
    const-string v7, "key_3d_icon_strength"

    const v8, 0x3fcccccd    # 1.6f

    invoke-static {v7, v8}, Lswipe/CustomToolbar;->cfgFloat(Ljava/lang/String;F)F

    move-result v20

    .line 250
    move v7, v15

    new-instance v15, Lswipe/Key3DCircleDrawable;

    .line 251
    invoke-static {}, Lswipe/Key3DEffect;->cornerRadius()F

    move-result v18

    neg-float v0, v0

    const/16 v17, 0x0

    move/from16 v19, v0

    move-object/from16 v16, v6

    invoke-direct/range {v15 .. v20}, Lswipe/Key3DCircleDrawable;-><init>(Landroid/view/View;IFFF)V

    .line 250
    invoke-virtual {v6, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_c

    .line 247
    :cond_14
    move v7, v15

    .line 255
    :goto_c
    if-eqz v7, :cond_16

    .line 256
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 257
    invoke-virtual {v0, v13}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 258
    invoke-virtual {v0, v13}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 259
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 260
    iput v11, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 261
    invoke-virtual {v6, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 263
    if-eqz p4, :cond_15

    .line 264
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_d

    .line 265
    :cond_15
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 266
    :goto_d
    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    goto :goto_e

    .line 255
    :cond_16
    move-object v0, v9

    .line 275
    :goto_e
    if-eqz v0, :cond_17

    move-object v1, v0

    goto :goto_f

    :cond_17
    move-object v1, v6

    .line 276
    :goto_f
    nop

    .line 278
    :try_start_6
    const-string v0, "_ox"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_2

    .line 280
    goto :goto_10

    .line 279
    :catch_2
    move-exception v0

    move v0, v13

    .line 281
    :goto_10
    int-to-float v0, v0

    mul-float/2addr v0, v4

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 282
    nop

    .line 284
    :try_start_7
    const-string v0, "_oy"

    invoke-static {v2, v0}, Lswipe/CustomToolbar;->btnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_7} :catch_3

    .line 286
    goto :goto_11

    .line 285
    :catch_3
    move-exception v0

    .line 287
    :goto_11
    int-to-float v0, v13

    mul-float/2addr v0, v4

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 293
    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Landroid/view/View;->setClickable(Z)V

    .line 294
    invoke-virtual {v6, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 295
    new-instance v0, Lswipe/CustomToolbarBtn;

    invoke-direct {v0, v5}, Lswipe/CustomToolbarBtn;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    return-void
.end method

.method private static buildButtons(Landroid/content/Context;Landroid/widget/LinearLayout;FZ)V
    .locals 2

    .line 300
    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0xc

    if-gt v0, v1, :cond_0

    .line 301
    invoke-static {p0, v0, p1, p2, p3}, Lswipe/CustomToolbar;->buildButton(Landroid/content/Context;ILandroid/widget/LinearLayout;FZ)V

    .line 300
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 303
    :cond_0
    return-void
.end method

.method private static cfgDp(Ljava/lang/String;FF)F
    .locals 1

    .line 461
    :try_start_0
    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 462
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 465
    :cond_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-float/2addr p0, p2

    return p0

    .line 463
    :cond_1
    :goto_0
    mul-float/2addr p1, p2

    return p1

    .line 466
    :catchall_0
    move-exception p0

    .line 467
    mul-float/2addr p1, p2

    return p1
.end method

.method private static cfgFloat(Ljava/lang/String;F)F
    .locals 1

    .line 474
    :try_start_0
    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 475
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 478
    :cond_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 476
    :cond_1
    :goto_0
    return p1

    .line 479
    :catchall_0
    move-exception p0

    .line 480
    return p1
.end method

.method public static handleButton(Ljava/lang/String;)V
    .locals 2

    move-object v1, p0

    .line 306
    if-eqz p0, :cond_3

    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 309
    :cond_0
    const-string v0, "cmd:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 310
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;)V

    goto :goto_0

    .line 312
    :cond_1
    invoke-static {p0}, Lswipe/FunctionManager;->handleAction(Ljava/lang/String;)V

    .line 314
    :goto_0
    invoke-static {v1}, Lswipe/FunctionManager;->isCopyAction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object p0

    .line 315
    if-eqz p0, :cond_2

    .line 316
    invoke-virtual {p0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->stopInputAndCommitPinyin()V

    .line 318
    :cond_2
    return-void

    .line 307
    :cond_3
    :goto_1
    return-void
.end method

.method private static isGifPath(Ljava/lang/String;)Z
    .locals 4

    .line 322
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 323
    const/4 p0, 0x3

    new-array v2, p0, [B

    .line 324
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    .line 325
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 326
    if-lt v3, p0, :cond_0

    aget-byte p0, v2, v0

    const/16 v1, 0x47

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    aget-byte v1, v2, p0

    const/16 v3, 0x49

    if-ne v1, v3, :cond_0

    const/4 v1, 0x2

    aget-byte v1, v2, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x46

    if-ne v1, v2, :cond_0

    move v0, p0

    :cond_0
    return v0

    .line 327
    :catchall_0
    move-exception p0

    .line 328
    return v0
.end method

.method static synthetic lambda$loadGifDrawable$0(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 5

    .line 338
    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p1

    .line 339
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 340
    const/16 v0, 0x100

    if-le p2, v0, :cond_0

    .line 341
    const-wide/high16 v0, 0x4070000000000000L    # 256.0

    int-to-double v2, p2

    div-double/2addr v0, v2

    .line 342
    nop

    .line 343
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p2

    int-to-double v2, p2

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p2, v2

    const/4 v2, 0x1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 344
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-double v3, p1

    mul-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 342
    invoke-virtual {p0, p2, p1}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    .line 346
    :cond_0
    return-void
.end method

.method private static loadGifDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 334
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 335
    invoke-static {v1}, Landroid/graphics/ImageDecoder;->createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p0

    new-instance v1, Lswipe/CustomToolbar$0;

    invoke-direct {v1}, Lswipe/CustomToolbar$0;-><init>()V

    .line 334
    invoke-static {p0, v1}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 347
    if-nez p0, :cond_0

    .line 348
    return-object v0

    .line 350
    :cond_0
    instance-of v1, p0, Landroid/graphics/drawable/AnimatedImageDrawable;

    if-nez v1, :cond_1

    .line 351
    return-object p0

    .line 353
    :cond_1
    check-cast p0, Landroid/graphics/drawable/AnimatedImageDrawable;

    .line 354
    invoke-virtual {p0}, Landroid/graphics/drawable/AnimatedImageDrawable;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 355
    return-object p0

    .line 356
    :catchall_0
    move-exception p0

    .line 357
    return-object v0
.end method

.method private static loadIconBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    .line 363
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 364
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 365
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 366
    nop

    .line 368
    :goto_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 369
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v3, v2, :cond_0

    .line 370
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 372
    :cond_0
    div-int/2addr v2, v1

    const/16 v3, 0x80

    if-gt v2, v3, :cond_1

    .line 373
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 374
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 375
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 377
    :cond_1
    mul-int/lit8 v1, v1, 0x2

    .line 378
    goto :goto_0

    .line 379
    :catchall_0
    move-exception p0

    .line 380
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V
    .locals 13

    .line 385
    sput-object p0, Lswipe/CustomToolbar;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 386
    sget-object v0, Lswipe/CustomToolbar;->bar:Landroid/widget/LinearLayout;

    .line 387
    if-eqz v0, :cond_0

    .line 388
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 389
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    .line 390
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 393
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lswipe/CustomToolbar;->bar:Landroid/widget/LinearLayout;

    .line 394
    const-string v0, "toolbar_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 395
    return-void

    .line 397
    :cond_1
    const-string v0, "toolbar_position"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 398
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 399
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 402
    const/16 v3, 0x26

    :try_start_0
    const-string v4, "toolbar_side_width"

    invoke-static {v4}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 405
    goto :goto_0

    .line 403
    :catch_0
    move-exception v4

    .line 404
    move v4, v3

    .line 408
    :goto_0
    :try_start_1
    const-string v5, "toolbar_hb_height"

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 411
    goto :goto_1

    .line 409
    :catch_1
    move-exception v5

    .line 410
    nop

    .line 412
    :goto_1
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 413
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 414
    const/16 v7, 0x11

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 415
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 416
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 417
    sput-object v5, Lswipe/CustomToolbar;->bar:Landroid/widget/LinearLayout;

    .line 418
    const-string v7, "left"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, -0x2

    const v10, 0x7f0a04bc

    const-string v11, "right"

    const/4 v12, 0x1

    if-eqz v8, :cond_2

    .line 419
    invoke-virtual {p0, v10}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v4, v4

    mul-float/2addr v4, v2

    float-to-int v4, v4

    invoke-direct {v3, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 420
    invoke-virtual {p0, v5, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 421
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 422
    new-instance p0, Lswipe/CustomToolbarSize;

    invoke-direct {p0}, Lswipe/CustomToolbarSize;-><init>()V

    invoke-virtual {v5, p0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 423
    :cond_2
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 424
    invoke-virtual {p0, v10}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v4, v4

    mul-float/2addr v4, v2

    float-to-int v4, v4

    invoke-direct {v3, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 425
    invoke-virtual {p0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 427
    new-instance p0, Lswipe/CustomToolbarSize;

    invoke-direct {p0}, Lswipe/CustomToolbarSize;-><init>()V

    invoke-virtual {v5, p0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 428
    :cond_3
    const-string v4, "bottom"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v8, -0x1

    const v9, 0x7f0a04b9

    if-eqz v4, :cond_4

    .line 429
    invoke-virtual {p0, v9}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    .line 431
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-direct {v9, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v5, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 433
    goto :goto_2

    .line 434
    :cond_4
    invoke-virtual {p0, v9}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-direct {v4, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 435
    invoke-virtual {p0, v5, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 437
    :goto_2
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    :cond_5
    move v6, v12

    .line 438
    :cond_6
    invoke-static {}, Lswipe/CustomToolbar;->applyTheme()V

    .line 439
    invoke-static {v1, v5, v2, v6}, Lswipe/CustomToolbar;->buildButtons(Landroid/content/Context;Landroid/widget/LinearLayout;FZ)V

    .line 440
    if-eqz v6, :cond_7

    const/4 p0, 0x3

    goto :goto_3

    :cond_7
    const/4 p0, 0x2

    :goto_3
    invoke-static {v5, p0}, Lswipe/CustomToolbar;->relaxClip(Landroid/view/View;I)V

    .line 441
    return-void
.end method

.method private static relaxClip(Landroid/view/View;I)V
    .locals 3

    .line 445
    nop

    .line 446
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p1, :cond_2

    if-eqz p0, :cond_2

    .line 447
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    .line 448
    move-object v2, p0

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 450
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 451
    instance-of v2, p0, Landroid/view/View;

    if-nez v2, :cond_1

    .line 452
    return-void

    .line 454
    :cond_1
    check-cast p0, Landroid/view/View;

    .line 446
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 456
    :cond_2
    return-void
.end method

.method private static resolveIconPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 485
    const-string v0, "none"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    .line 489
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2f

    if-eq v0, v2, :cond_1

    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 492
    :cond_1
    nop

    .line 494
    :goto_0
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 495
    return-object p1

    .line 497
    :cond_2
    return-object v1

    .line 486
    :cond_3
    :goto_1
    return-object v1
.end method
