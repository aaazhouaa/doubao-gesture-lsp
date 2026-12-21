.class public Lswipe/KeyEffectDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "KeyEffectDrawable.java"


# instance fields
.field private final colorCenter:I

.field private final colorEdge:I

.field private final colorInner:I

.field private final colorOuter:I

.field private final cx:F

.field private final cy:F

.field private final mPaint:Landroid/graphics/Paint;

.field private final maxRadius:F

.field protected progress:F


# direct methods
.method public constructor <init>(FFFI)V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 26
    iput p1, p0, Lswipe/KeyEffectDrawable;->cx:F

    .line 27
    iput p2, p0, Lswipe/KeyEffectDrawable;->cy:F

    .line 28
    iput p3, p0, Lswipe/KeyEffectDrawable;->maxRadius:F

    .line 29
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    .line 30
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 31
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 33
    iput-object p1, p0, Lswipe/KeyEffectDrawable;->mPaint:Landroid/graphics/Paint;

    .line 35
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result p1

    .line 38
    const p2, -0x66d0ff01

    :try_start_0
    const-string p3, "touch_effect_color_center"

    invoke-static {p1, p3}, Lswipe/SwipeManager;->getColorConfig(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    goto :goto_0

    .line 39
    :catch_0
    move-exception p3

    .line 40
    move p3, p2

    .line 42
    :goto_0
    iput p3, p0, Lswipe/KeyEffectDrawable;->colorCenter:I

    .line 44
    :try_start_1
    const-string p3, "touch_effect_color_inner"

    invoke-static {p1, p3}, Lswipe/SwipeManager;->getColorConfig(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 47
    goto :goto_1

    .line 45
    :catch_1
    move-exception p3

    .line 46
    nop

    .line 48
    :goto_1
    iput p2, p0, Lswipe/KeyEffectDrawable;->colorInner:I

    .line 50
    :try_start_2
    const-string p2, "touch_effect_color_outer"

    invoke-static {p1, p2}, Lswipe/SwipeManager;->getColorConfig(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 53
    goto :goto_2

    .line 51
    :catch_2
    move-exception p2

    .line 52
    const p2, 0x662f00ff

    .line 54
    :goto_2
    iput p2, p0, Lswipe/KeyEffectDrawable;->colorOuter:I

    .line 56
    :try_start_3
    const-string p2, "touch_effect_color_edge"

    invoke-static {p1, p2}, Lswipe/SwipeManager;->getColorConfig(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_3

    .line 59
    goto :goto_3

    .line 57
    :catch_3
    move-exception p1

    .line 58
    const p1, 0x2f00ff

    .line 60
    :goto_3
    iput p1, p0, Lswipe/KeyEffectDrawable;->colorEdge:I

    .line 61
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 73
    iget v0, p0, Lswipe/KeyEffectDrawable;->progress:F

    .line 74
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    .line 75
    return-void

    .line 77
    :cond_0
    iget-object v1, p0, Lswipe/KeyEffectDrawable;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, v0

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 78
    iget v1, p0, Lswipe/KeyEffectDrawable;->maxRadius:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    mul-float/2addr v0, v0

    sub-float/2addr v3, v0

    mul-float/2addr v1, v3

    .line 79
    cmpg-float v0, v1, v2

    if-gez v0, :cond_1

    .line 80
    move v6, v2

    goto :goto_0

    .line 79
    :cond_1
    move v6, v1

    .line 82
    :goto_0
    iget-object v0, p0, Lswipe/KeyEffectDrawable;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RadialGradient;

    iget v4, p0, Lswipe/KeyEffectDrawable;->cx:F

    iget v5, p0, Lswipe/KeyEffectDrawable;->cy:F

    iget v1, p0, Lswipe/KeyEffectDrawable;->colorCenter:I

    iget v2, p0, Lswipe/KeyEffectDrawable;->colorInner:I

    iget v7, p0, Lswipe/KeyEffectDrawable;->colorOuter:I

    iget v8, p0, Lswipe/KeyEffectDrawable;->colorEdge:I

    filled-new-array {v1, v2, v7, v8}, [I

    move-result-object v7

    const/4 v1, 0x4

    new-array v8, v1, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 85
    iget v0, p0, Lswipe/KeyEffectDrawable;->cx:F

    iget v1, p0, Lswipe/KeyEffectDrawable;->cy:F

    iget-object v2, p0, Lswipe/KeyEffectDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v6, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 86
    return-void

    :array_0
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 90
    const/4 v0, -0x3

    return v0
.end method

.method public recycle()V
    .locals 0

    .line 69
    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 95
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 99
    return-void
.end method

.method public setProgress(F)V
    .locals 0

    .line 64
    iput p1, p0, Lswipe/KeyEffectDrawable;->progress:F

    .line 65
    return-void
.end method
