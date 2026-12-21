.class public Lswipe/Key3DEffect;
.super Ljava/lang/Object;
.source "Key3DEffect.java"


# static fields
.field private static final sBackdropPaint:Landroid/graphics/Paint;

.field private static sCanvasField:Ljava/lang/reflect/Field;

.field private static final sClipRect:Landroid/graphics/Rect;

.field private static final sGradients:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Landroid/graphics/LinearGradient;",
            ">;"
        }
    .end annotation
.end field

.field private static final sRectF:Landroid/graphics/RectF;

.field private static final sStrokePaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lswipe/Key3DEffect;->sBackdropPaint:Landroid/graphics/Paint;

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lswipe/Key3DEffect;->sStrokePaint:Landroid/graphics/Paint;

    .line 52
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lswipe/Key3DEffect;->sRectF:Landroid/graphics/RectF;

    .line 53
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lswipe/Key3DEffect;->sClipRect:Landroid/graphics/Rect;

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lswipe/Key3DEffect;->sGradients:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cfgPx(Landroid/view/View;Ljava/lang/String;F)F
    .locals 1

    .line 83
    invoke-static {p0}, Lswipe/Key3DEffect;->density(Landroid/view/View;)F

    move-result p0

    .line 85
    :try_start_0
    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 86
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "none"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-float/2addr p1, p0

    return p1

    .line 87
    :cond_1
    :goto_0
    mul-float/2addr p2, p0

    return p2

    .line 90
    :catchall_0
    move-exception p1

    .line 91
    mul-float/2addr p2, p0

    return p2
.end method

.method private static color(ZLjava/lang/String;I)I
    .locals 0

    .line 109
    :try_start_0
    invoke-static {p0, p1}, Lswipe/SwipeManager;->getColorConfig(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 110
    :catchall_0
    move-exception p0

    .line 111
    return p2
.end method

.method public static cornerRadius()F
    .locals 2

    .line 98
    :try_start_0
    const-string v0, "key_corner_radius"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    .line 100
    return v0

    .line 103
    :cond_0
    goto :goto_0

    .line 102
    :catchall_0
    move-exception v0

    .line 104
    :goto_0
    const/high16 v0, 0x40c00000    # 6.0f

    return v0
.end method

.method private static currentCanvas(Landroid/view/View;)Landroid/graphics/Canvas;
    .locals 3

    .line 123
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lswipe/Key3DEffect;->sCanvasField:Ljava/lang/reflect/Field;

    if-nez v1, :cond_0

    .line 124
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mCurrentCanvas"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lswipe/Key3DEffect;->sCanvasField:Ljava/lang/reflect/Field;

    .line 125
    sget-object v1, Lswipe/Key3DEffect;->sCanvasField:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 127
    :cond_0
    sget-object v1, Lswipe/Key3DEffect;->sCanvasField:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 128
    instance-of v1, p0, Landroid/graphics/Canvas;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/graphics/Canvas;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_1
    return-object v0

    .line 129
    :catchall_0
    move-exception p0

    .line 130
    return-object v0
.end method

.method private static density(Landroid/view/View;)F
    .locals 0

    .line 76
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 77
    :catchall_0
    move-exception p0

    .line 78
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public static drawBackdrop(Landroid/graphics/Canvas;Landroid/view/View;FFFFF)V
    .locals 11

    .line 202
    const/4 v0, 0x0

    cmpl-float v1, p6, v0

    if-lez v1, :cond_0

    move/from16 v8, p6

    goto :goto_0

    :cond_0
    move v8, v0

    :goto_0
    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move/from16 v7, p5

    invoke-static/range {v2 .. v10}, Lswipe/Key3DEffect;->drawBackdropShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFFZ)V

    .line 203
    return-void
.end method

.method public static drawBackdropRounded(Landroid/graphics/Canvas;Landroid/view/View;FFFFF)V
    .locals 9

    .line 208
    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v8}, Lswipe/Key3DEffect;->drawBackdropShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFFZ)V

    .line 209
    return-void
.end method

.method public static drawBackdropRounded(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V
    .locals 9

    .line 214
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-static/range {v0 .. v8}, Lswipe/Key3DEffect;->drawBackdropShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFFZ)V

    .line 215
    return-void
.end method

.method private static drawBackdropShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFFZ)V
    .locals 7

    .line 220
    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 223
    :cond_0
    sub-float v0, p4, p2

    const/high16 v1, 0x40000000    # 2.0f

    cmpg-float v0, v0, v1

    if-lez v0, :cond_8

    sub-float v0, p5, p3

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    goto/16 :goto_4

    .line 226
    :cond_1
    :try_start_0
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    .line 227
    const-string v2, "key_3d_shadow_offset"

    invoke-static {p1, v2, v1}, Lswipe/Key3DEffect;->cfgPx(Landroid/view/View;Ljava/lang/String;F)F

    move-result v1

    mul-float/2addr v1, p7

    .line 228
    const-string v2, "key_3d_shadow_blur"

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p1, v2, v3}, Lswipe/Key3DEffect;->cfgPx(Landroid/view/View;Ljava/lang/String;F)F

    move-result v2

    mul-float/2addr v2, p7

    .line 229
    const-string v3, "key_3d_highlight_offset"

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {p1, v3, v4}, Lswipe/Key3DEffect;->cfgPx(Landroid/view/View;Ljava/lang/String;F)F

    move-result v3

    mul-float/2addr v3, p7

    .line 230
    const-string v4, "key_3d_highlight_blur"

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {p1, v4, v5}, Lswipe/Key3DEffect;->cfgPx(Landroid/view/View;Ljava/lang/String;F)F

    move-result p1

    mul-float/2addr p1, p7

    .line 231
    const-string p7, "key_3d_shadow_color"

    if-eqz v0, :cond_2

    const/high16 v4, -0x80000000

    goto :goto_0

    :cond_2
    const/high16 v4, 0x4d000000    # 1.3421773E8f

    :goto_0
    invoke-static {v0, p7, v4}, Lswipe/Key3DEffect;->color(ZLjava/lang/String;I)I

    move-result p7

    .line 232
    const-string v4, "key_3d_highlight_color"

    if-eqz v0, :cond_3

    const v5, 0x40ffffff    # 7.9999995f

    goto :goto_1

    :cond_3
    const v5, 0x59ffffff

    :goto_1
    invoke-static {v0, v4, v5}, Lswipe/Key3DEffect;->color(ZLjava/lang/String;I)I

    move-result v0

    .line 238
    const/4 v4, 0x0

    if-eqz p8, :cond_5

    .line 239
    sget-object p8, Lswipe/Key3DEffect;->sClipRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p8}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    .line 240
    sget-object p8, Lswipe/Key3DEffect;->sClipRect:Landroid/graphics/Rect;

    iget p8, p8, Landroid/graphics/Rect;->bottom:I

    int-to-float p8, p8

    sub-float/2addr p8, p5

    .line 241
    add-float v5, v1, v2

    .line 242
    cmpg-float v6, p8, v4

    if-gtz v6, :cond_4

    .line 243
    move v2, v4

    goto :goto_2

    .line 244
    :cond_4
    cmpl-float v6, v5, p8

    if-lez v6, :cond_5

    .line 245
    div-float/2addr p8, v5

    .line 246
    mul-float/2addr v1, p8

    .line 247
    mul-float/2addr v2, p8

    .line 248
    invoke-static {p7, p8}, Lswipe/Key3DEffect;->scaleAlpha(IF)I

    move-result p7

    .line 252
    :cond_5
    :goto_2
    sget-object p8, Lswipe/Key3DEffect;->sBackdropPaint:Landroid/graphics/Paint;

    .line 253
    const/4 v5, 0x1

    invoke-virtual {p8, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 254
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p8, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 255
    const/4 v5, 0x0

    invoke-virtual {p8, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 256
    const/4 v5, 0x0

    invoke-virtual {p8, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 257
    sget-object v5, Lswipe/Key3DEffect;->sRectF:Landroid/graphics/RectF;

    invoke-virtual {v5, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 259
    cmpl-float p2, v2, v4

    if-lez p2, :cond_6

    .line 260
    invoke-virtual {p8, v2, v4, v1, p7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 261
    sget-object p2, Lswipe/Key3DEffect;->sRectF:Landroid/graphics/RectF;

    invoke-virtual {p0, p2, p6, p6, p8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 263
    :cond_6
    cmpl-float p2, p1, v4

    if-lez p2, :cond_7

    .line 264
    neg-float p2, v3

    invoke-virtual {p8, p1, v4, p2, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 265
    sget-object p1, Lswipe/Key3DEffect;->sRectF:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p6, p6, p8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 267
    :cond_7
    invoke-virtual {p8}, Landroid/graphics/Paint;->clearShadowLayer()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
    goto :goto_3

    .line 268
    :catchall_0
    move-exception p0

    .line 270
    :goto_3
    return-void

    .line 224
    :cond_8
    :goto_4
    return-void

    .line 221
    :cond_9
    :goto_5
    return-void
.end method

.method public static drawKeyBackdrop(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;F)V
    .locals 8

    .line 155
    :try_start_0
    invoke-static {}, Lswipe/Key3DEffect;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    move-object v2, p0

    check-cast v2, Landroid/view/View;

    .line 159
    invoke-static {p1, p2, p3, p4}, Lswipe/Key3DEffect;->rect(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)[I

    move-result-object p0

    .line 160
    if-nez p0, :cond_1

    .line 161
    return-void

    .line 163
    :cond_1
    invoke-static {v2}, Lswipe/Key3DEffect;->currentCanvas(Landroid/view/View;)Landroid/graphics/Canvas;

    move-result-object v1

    .line 164
    if-nez v1, :cond_2

    .line 165
    return-void

    .line 167
    :cond_2
    const/4 p1, 0x0

    aget p1, p0, p1

    int-to-float v3, p1

    const/4 p1, 0x1

    aget p1, p0, p1

    int-to-float v4, p1

    const/4 p1, 0x2

    aget p1, p0, p1

    int-to-float v5, p1

    const/4 p1, 0x3

    aget p0, p0, p1

    int-to-float v6, p0

    move v7, p5

    invoke-static/range {v1 .. v7}, Lswipe/Key3DEffect;->drawBackdrop(Landroid/graphics/Canvas;Landroid/view/View;FFFFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    goto :goto_1

    .line 156
    :cond_3
    :goto_0
    return-void

    .line 168
    :catchall_0
    move-exception v0

    .line 170
    :goto_1
    return-void
.end method

.method public static drawKeyStroke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;F)V
    .locals 8

    .line 176
    :try_start_0
    invoke-static {}, Lswipe/Key3DEffect;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    move-object v2, p0

    check-cast v2, Landroid/view/View;

    .line 180
    invoke-static {p1, p2, p3, p4}, Lswipe/Key3DEffect;->rect(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)[I

    move-result-object p0

    .line 181
    if-nez p0, :cond_1

    .line 182
    return-void

    .line 184
    :cond_1
    invoke-static {v2}, Lswipe/Key3DEffect;->currentCanvas(Landroid/view/View;)Landroid/graphics/Canvas;

    move-result-object v1

    .line 185
    if-nez v1, :cond_2

    .line 186
    return-void

    .line 188
    :cond_2
    const/4 p1, 0x0

    aget p1, p0, p1

    int-to-float v3, p1

    const/4 p1, 0x1

    aget p1, p0, p1

    int-to-float v4, p1

    const/4 p1, 0x2

    aget p1, p0, p1

    int-to-float v5, p1

    const/4 p1, 0x3

    aget p0, p0, p1

    int-to-float v6, p0

    move v7, p5

    invoke-static/range {v1 .. v7}, Lswipe/Key3DEffect;->drawStroke(Landroid/graphics/Canvas;Landroid/view/View;FFFFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    goto :goto_1

    .line 177
    :cond_3
    :goto_0
    return-void

    .line 189
    :catchall_0
    move-exception v0

    .line 191
    :goto_1
    return-void
.end method

.method public static drawStroke(Landroid/graphics/Canvas;Landroid/view/View;FFFFF)V
    .locals 10

    .line 279
    const/4 v0, 0x0

    cmpl-float v1, p6, v0

    if-lez v1, :cond_0

    move/from16 v8, p6

    goto :goto_0

    :cond_0
    move v8, v0

    :goto_0
    const/high16 v9, 0x3f800000    # 1.0f

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-static/range {v2 .. v9}, Lswipe/Key3DEffect;->drawStrokeShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V

    .line 280
    return-void
.end method

.method public static drawStrokeRounded(Landroid/graphics/Canvas;Landroid/view/View;FFFFF)V
    .locals 8

    .line 285
    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v7}, Lswipe/Key3DEffect;->drawStrokeShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V

    .line 286
    return-void
.end method

.method public static drawStrokeRounded(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V
    .locals 0

    .line 291
    invoke-static/range {p0 .. p7}, Lswipe/Key3DEffect;->drawStrokeShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V

    .line 292
    return-void
.end method

.method private static drawStrokeShape(Landroid/graphics/Canvas;Landroid/view/View;FFFFFF)V
    .locals 17

    .line 297
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    move/from16 v5, p5

    if-eqz v0, :cond_8

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 300
    :cond_0
    sub-float v2, p4, p2

    const/high16 v4, 0x40000000    # 2.0f

    cmpg-float v2, v2, v4

    if-lez v2, :cond_7

    sub-float v2, v5, v3

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_1

    goto/16 :goto_4

    .line 303
    :cond_1
    :try_start_0
    const-string v2, "key_3d_stroke_width"

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v1, v2, v4}, Lswipe/Key3DEffect;->cfgPx(Landroid/view/View;Ljava/lang/String;F)F

    move-result v1

    mul-float v1, v1, p7

    .line 304
    const/4 v2, 0x0

    cmpg-float v4, v1, v2

    if-gtz v4, :cond_2

    .line 305
    return-void

    .line 307
    :cond_2
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v4

    .line 308
    const-string v6, "key_3d_stroke_top"

    if-eqz v4, :cond_3

    const v7, 0x4dffffff    # 5.3687088E8f

    goto :goto_0

    :cond_3
    const v7, 0x66ffffff

    :goto_0
    invoke-static {v4, v6, v7}, Lswipe/Key3DEffect;->color(ZLjava/lang/String;I)I

    move-result v6

    .line 309
    const-string v7, "key_3d_stroke_bottom"

    if-eqz v4, :cond_4

    const/high16 v8, 0x59000000

    goto :goto_1

    :cond_4
    const/high16 v8, 0x40000000    # 2.0f

    :goto_1
    invoke-static {v4, v7, v8}, Lswipe/Key3DEffect;->color(ZLjava/lang/String;I)I

    move-result v7

    .line 311
    sget-object v9, Lswipe/Key3DEffect;->sStrokePaint:Landroid/graphics/Paint;

    .line 312
    const/4 v4, 0x1

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 313
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 314
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 315
    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 317
    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v11, v1, v4

    .line 318
    sub-float v1, p6, v11

    .line 319
    cmpl-float v4, v1, v2

    if-lez v4, :cond_5

    move v12, v1

    goto :goto_2

    :cond_5
    move v12, v2

    .line 321
    :goto_2
    float-to-int v1, v3

    int-to-long v1, v1

    const/16 v4, 0x14

    shl-long/2addr v1, v4

    float-to-int v4, v5

    int-to-long v13, v4

    const-wide/32 v15, 0xfffff

    and-long/2addr v13, v15

    xor-long/2addr v13, v1

    .line 322
    sget-object v1, Lswipe/Key3DEffect;->sGradients:Ljava/util/HashMap;

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 323
    if-nez v1, :cond_6

    .line 324
    new-instance v1, Landroid/graphics/LinearGradient;

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 326
    sget-object v2, Lswipe/Key3DEffect;->sGradients:Ljava/util/HashMap;

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    :cond_6
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 329
    sget-object v1, Lswipe/Key3DEffect;->sRectF:Landroid/graphics/RectF;

    add-float v2, p2, v11

    add-float v3, p3, v11

    sub-float v4, p4, v11

    sub-float v5, p5, v11

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 330
    sget-object v1, Lswipe/Key3DEffect;->sRectF:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v12, v12, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 331
    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    goto :goto_3

    .line 332
    :catchall_0
    move-exception v0

    .line 334
    :goto_3
    return-void

    .line 301
    :cond_7
    :goto_4
    return-void

    .line 298
    :cond_8
    :goto_5
    return-void
.end method

.method public static isEnabled()Z
    .locals 2

    .line 59
    const-string v0, "key_3d_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isSidebarEnabled()Z
    .locals 2

    .line 69
    const-string v0, "key_3d_sidebar_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isToolbarEnabled()Z
    .locals 2

    .line 64
    const-string v0, "key_3d_toolbar_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static rect(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)[I
    .locals 0

    .line 136
    :try_start_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    .line 137
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    filled-new-array {p0, p1, p2, p3}, [I

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    return-object p0

    .line 138
    :catchall_0
    move-exception p0

    .line 139
    const/4 p0, 0x0

    return-object p0
.end method

.method private static scaleAlpha(IF)I
    .locals 1

    .line 117
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 118
    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
