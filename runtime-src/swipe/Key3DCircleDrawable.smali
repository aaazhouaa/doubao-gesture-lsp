.class public Lswipe/Key3DCircleDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "Key3DCircleDrawable.java"


# instance fields
.field private final baseColor:I

.field private final fillPaint:Landroid/graphics/Paint;

.field private final fixedInsetPx:F

.field private final radiusPx:F

.field private final rect:Landroid/graphics/RectF;

.field private final strength:F

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;I)V
    .locals 6

    .line 46
    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lswipe/Key3DCircleDrawable;-><init>(Landroid/view/View;IFFF)V

    .line 47
    return-void
.end method

.method public constructor <init>(Landroid/view/View;IFFF)V
    .locals 2

    .line 55
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 41
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lswipe/Key3DCircleDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 42
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lswipe/Key3DCircleDrawable;->rect:Landroid/graphics/RectF;

    .line 56
    iput-object p1, p0, Lswipe/Key3DCircleDrawable;->view:Landroid/view/View;

    .line 57
    iput p2, p0, Lswipe/Key3DCircleDrawable;->baseColor:I

    .line 58
    iput p3, p0, Lswipe/Key3DCircleDrawable;->radiusPx:F

    .line 59
    iput p4, p0, Lswipe/Key3DCircleDrawable;->fixedInsetPx:F

    .line 60
    const/4 p1, 0x0

    cmpl-float p1, p5, p1

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p5, 0x3f800000    # 1.0f

    :goto_0
    iput p5, p0, Lswipe/Key3DCircleDrawable;->strength:F

    .line 61
    iget-object p1, p0, Lswipe/Key3DCircleDrawable;->fillPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 62
    iget-object p1, p0, Lswipe/Key3DCircleDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 63
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 72
    invoke-virtual {p0}, Lswipe/Key3DCircleDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gt v1, v2, :cond_0

    goto :goto_2

    .line 76
    :cond_0
    iget v1, p0, Lswipe/Key3DCircleDrawable;->fixedInsetPx:F

    .line 77
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float v5, v2, v1

    .line 78
    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    add-float v6, v2, v1

    .line 79
    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float v7, v2, v1

    .line 80
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    sub-float v8, v0, v1

    .line 81
    sub-float v0, v7, v5

    const/high16 v1, 0x40000000    # 2.0f

    cmpg-float v2, v0, v1

    if-lez v2, :cond_3

    sub-float v2, v8, v6

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_1

    goto :goto_1

    .line 84
    :cond_1
    iget v1, p0, Lswipe/Key3DCircleDrawable;->radiusPx:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_2

    iget v0, p0, Lswipe/Key3DCircleDrawable;->radiusPx:F

    goto :goto_0

    :cond_2
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    :goto_0
    move v9, v0

    .line 86
    iget-object v4, p0, Lswipe/Key3DCircleDrawable;->view:Landroid/view/View;

    iget v10, p0, Lswipe/Key3DCircleDrawable;->strength:F

    move-object v3, p1

    invoke-static/range {v3 .. v10}, Lswipe/Key3DEffect;->drawBackdropRounded(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V

    .line 88
    iget-object p1, p0, Lswipe/Key3DCircleDrawable;->rect:Landroid/graphics/RectF;

    invoke-virtual {p1, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 89
    iget-object p1, p0, Lswipe/Key3DCircleDrawable;->rect:Landroid/graphics/RectF;

    iget-object v0, p0, Lswipe/Key3DCircleDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, p1, v9, v9, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 91
    iget-object v4, p0, Lswipe/Key3DCircleDrawable;->view:Landroid/view/View;

    iget v10, p0, Lswipe/Key3DCircleDrawable;->strength:F

    invoke-static/range {v3 .. v10}, Lswipe/Key3DEffect;->drawStrokeRounded(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V

    .line 92
    return-void

    .line 82
    :cond_3
    :goto_1
    return-void

    .line 74
    :cond_4
    :goto_2
    return-void
.end method

.method public getBaseColor()I
    .locals 1

    .line 67
    iget v0, p0, Lswipe/Key3DCircleDrawable;->baseColor:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 106
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 96
    iget-object v0, p0, Lswipe/Key3DCircleDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 97
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 101
    iget-object v0, p0, Lswipe/Key3DCircleDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 102
    return-void
.end method
