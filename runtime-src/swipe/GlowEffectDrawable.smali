.class public Lswipe/GlowEffectDrawable;
.super Lswipe/KeyEffectDrawable;
.source "GlowEffectDrawable.java"


# static fields
.field private static final BLUR_MARGIN:I = 0x30


# instance fields
.field private final drawRect:Landroid/graphics/RectF;

.field private final glowPaint:Landroid/graphics/Paint;

.field private final keyRect:Landroid/graphics/Rect;

.field private mBmp:Landroid/graphics/Bitmap;

.field private mCanvas:Landroid/graphics/Canvas;

.field private mDead:Z

.field private mRenderedProgress:F


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;I)V
    .locals 1

    .line 35
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, v0, p2}, Lswipe/KeyEffectDrawable;-><init>(FFFI)V

    .line 25
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lswipe/GlowEffectDrawable;->drawRect:Landroid/graphics/RectF;

    .line 30
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lswipe/GlowEffectDrawable;->mRenderedProgress:F

    .line 36
    iput-object p1, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    .line 37
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    .line 38
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 39
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 41
    iput-object p1, p0, Lswipe/GlowEffectDrawable;->glowPaint:Landroid/graphics/Paint;

    .line 42
    return-void
.end method

.method private drawGlow(Landroid/graphics/Canvas;F)V
    .locals 4

    .line 92
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->glowPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/BlurMaskFilter;

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, p2

    const/high16 v3, 0x41000000    # 8.0f

    add-float/2addr v2, v3

    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v1, v2, v3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 93
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->glowPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    const/high16 p2, 0x435c0000    # 220.0f

    mul-float/2addr v1, p2

    float-to-int p2, v1

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 94
    iget-object p2, p0, Lswipe/GlowEffectDrawable;->drawRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget-object v1, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    iget-object v2, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget-object v3, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 95
    nop

    .line 97
    const/high16 p2, 0x40c00000    # 6.0f

    :try_start_0
    const-string v0, "key_corner_radius"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    .line 99
    move p2, v0

    .line 102
    :cond_0
    goto :goto_0

    .line 101
    :catch_0
    move-exception v0

    .line 103
    :goto_0
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->drawRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lswipe/GlowEffectDrawable;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 104
    return-void
.end method

.method private renderOffscreen(F)Z
    .locals 4

    .line 59
    iget-boolean v0, p0, Lswipe/GlowEffectDrawable;->mDead:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 60
    return v1

    .line 62
    :cond_0
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    add-int/lit8 v0, v0, 0x60

    .line 63
    iget-object v2, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    add-int/lit8 v2, v2, 0x60

    .line 64
    if-lez v0, :cond_6

    if-gtz v2, :cond_1

    goto :goto_0

    .line 68
    :cond_1
    :try_start_0
    iget-object v3, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-ne v3, v0, :cond_2

    iget-object v3, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-eq v3, v2, :cond_3

    .line 69
    :cond_2
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    .line 70
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lswipe/GlowEffectDrawable;->mRenderedProgress:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    :cond_3
    nop

    .line 76
    iget v0, p0, Lswipe/GlowEffectDrawable;->mRenderedProgress:F

    cmpl-float v0, v0, p1

    const/4 v2, 0x1

    if-nez v0, :cond_4

    .line 77
    return v2

    .line 79
    :cond_4
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    if-nez v0, :cond_5

    .line 80
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    .line 82
    :cond_5
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 83
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 84
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    add-int/lit8 v1, v1, -0x30

    neg-int v1, v1

    int-to-float v1, v1

    iget-object v3, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    add-int/lit8 v3, v3, -0x30

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 85
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    invoke-direct {p0, v0, p1}, Lswipe/GlowEffectDrawable;->drawGlow(Landroid/graphics/Canvas;F)V

    .line 86
    iput p1, p0, Lswipe/GlowEffectDrawable;->mRenderedProgress:F

    .line 87
    return v2

    .line 72
    :catchall_0
    move-exception p1

    .line 73
    const/4 p1, 0x0

    iput-object p1, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    .line 74
    return v1

    .line 65
    :cond_6
    :goto_0
    return v1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 46
    iget v0, p0, Lswipe/GlowEffectDrawable;->progress:F

    .line 47
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-lez v1, :cond_2

    iget-boolean v1, p0, Lswipe/GlowEffectDrawable;->mDead:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0, v0}, Lswipe/GlowEffectDrawable;->renderOffscreen(F)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 51
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    add-int/lit8 v1, v1, -0x30

    int-to-float v1, v1

    iget-object v2, p0, Lswipe/GlowEffectDrawable;->keyRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int/lit8 v2, v2, -0x30

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 52
    return-void

    .line 54
    :cond_1
    invoke-direct {p0, p1, v0}, Lswipe/GlowEffectDrawable;->drawGlow(Landroid/graphics/Canvas;F)V

    .line 55
    return-void

    .line 48
    :cond_2
    :goto_0
    return-void
.end method

.method public recycle()V
    .locals 2

    .line 109
    const/4 v0, 0x1

    iput-boolean v0, p0, Lswipe/GlowEffectDrawable;->mDead:Z

    .line 110
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 112
    iput-object v1, p0, Lswipe/GlowEffectDrawable;->mCanvas:Landroid/graphics/Canvas;

    .line 114
    :cond_0
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 115
    iget-object v0, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 116
    iput-object v1, p0, Lswipe/GlowEffectDrawable;->mBmp:Landroid/graphics/Bitmap;

    .line 117
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lswipe/GlowEffectDrawable;->mRenderedProgress:F

    .line 119
    :cond_1
    return-void
.end method
