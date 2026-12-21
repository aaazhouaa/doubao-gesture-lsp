.class public Lswipe/JellyHelper;
.super Ljava/lang/Object;
.source "JellyHelper.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.implements Landroid/animation/Animator$AnimatorListener;


# static fields
.field private static sBgFactor:F

.field private static sCanvas:Landroid/graphics/Canvas;

.field private static sContentMode:Z

.field private static sDirty:Landroid/graphics/Rect;

.field private static sFullRedraw:Z

.field private static sKbdView:Lcom/bytedance/android/input/keyboard/KeyboardView;

.field private static final sSlots:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lswipe/JellySlot;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public slot:Lswipe/JellySlot;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    .line 27
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    return-void
.end method

.method constructor <init>(Lswipe/JellySlot;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lswipe/JellyHelper;->slot:Lswipe/JellySlot;

    .line 31
    return-void
.end method

.method public static clearSlots()V
    .locals 3

    .line 35
    nop

    :goto_0
    sget-object v0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    .line 36
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 39
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lswipe/JellySlot;

    .line 40
    iget-object v2, v1, Lswipe/JellySlot;->anim:Landroid/animation/ValueAnimator;

    .line 41
    if-eqz v2, :cond_1

    .line 42
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_1

    .line 44
    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 46
    :goto_1
    goto :goto_0

    .line 37
    :cond_2
    :goto_2
    return-void
.end method

.method public static onDrawEnd(Z)V
    .locals 0

    .line 50
    if-nez p0, :cond_0

    .line 51
    return-void

    .line 53
    :cond_0
    sget-object p0, Lswipe/JellyHelper;->sCanvas:Landroid/graphics/Canvas;

    .line 54
    if-eqz p0, :cond_1

    .line 55
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 57
    :cond_1
    return-void
.end method

.method public static onDrawStart(IIII)Z
    .locals 10

    .line 60
    sget-boolean v0, Lswipe/JellyHelper;->sContentMode:Z

    .line 61
    const/4 v1, 0x0

    sput-boolean v1, Lswipe/JellyHelper;->sContentMode:Z

    .line 62
    sget-object v2, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    .line 63
    if-nez v2, :cond_0

    .line 64
    return v1

    .line 66
    :cond_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 67
    if-gtz v3, :cond_1

    .line 68
    return v1

    .line 70
    :cond_1
    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_7

    .line 71
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lswipe/JellySlot;

    .line 72
    iget-object v6, v5, Lswipe/JellySlot;->rect:Landroid/graphics/Rect;

    .line 73
    sub-int v7, p2, p0

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v8

    mul-int/lit8 v8, v8, 0x3

    add-int/lit8 v8, v8, 0x10

    if-gt v7, v8, :cond_6

    sub-int v7, p3, p1

    .line 74
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v8

    mul-int/lit8 v8, v8, 0x3

    add-int/lit8 v8, v8, 0x10

    if-gt v7, v8, :cond_6

    add-int v7, p0, p2

    const/4 v8, 0x1

    shr-int/2addr v7, v8

    add-int v9, p1, p3

    shr-int/2addr v9, v8

    .line 75
    invoke-virtual {v6, v7, v9}, Landroid/graphics/Rect;->contains(II)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 76
    sget-object p0, Lswipe/JellyHelper;->sCanvas:Landroid/graphics/Canvas;

    .line 77
    if-nez p0, :cond_2

    .line 78
    return v1

    .line 80
    :cond_2
    iget p1, v5, Lswipe/JellySlot;->w:F

    .line 81
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const p3, 0x3a83126f    # 0.001f

    cmpg-float p2, p2, p3

    if-gez p2, :cond_3

    .line 82
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 83
    return v8

    .line 85
    :cond_3
    const/high16 p2, 0x3f800000    # 1.0f

    if-nez v0, :cond_4

    sget p3, Lswipe/JellyHelper;->sBgFactor:F

    goto :goto_1

    :cond_4
    move p3, p2

    .line 86
    :goto_1
    mul-float/2addr p1, p3

    .line 87
    sub-float v0, p2, p1

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 88
    mul-float/2addr p1, v1

    add-float/2addr p1, p2

    .line 89
    invoke-virtual {v6}, Landroid/graphics/Rect;->exactCenterX()F

    move-result p2

    .line 90
    invoke-virtual {v6}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    .line 91
    iget v2, v5, Lswipe/JellySlot;->tilt:F

    mul-float/2addr v2, p3

    .line 92
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 93
    sget-boolean p3, Lswipe/JellyHelper;->sFullRedraw:Z

    if-nez p3, :cond_5

    sget-object p3, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    if-eqz p3, :cond_5

    .line 94
    sget-object p3, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    invoke-virtual {p3, v6}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 95
    sget-object p3, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    const/4 v3, -0x4

    invoke-virtual {p3, v3, v3, v3, v3}, Landroid/graphics/Rect;->inset(IIII)V

    .line 96
    sget-object p3, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 98
    :cond_5
    invoke-virtual {p0, p2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 99
    invoke-virtual {p0, v2}, Landroid/graphics/Canvas;->rotate(F)V

    .line 100
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 101
    neg-float p1, v2

    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->rotate(F)V

    .line 102
    neg-float p1, p2

    neg-float p2, v1

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 103
    return v8

    .line 70
    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 106
    :cond_7
    return v1
.end method

.method public static onDrawStartRect(Landroid/graphics/Rect;)Z
    .locals 3

    .line 110
    const/4 v0, 0x1

    sput-boolean v0, Lswipe/JellyHelper;->sContentMode:Z

    .line 111
    iget v0, p0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Landroid/graphics/Rect;->top:I

    iget v2, p0, Landroid/graphics/Rect;->right:I

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-static {v0, v1, v2, p0}, Lswipe/JellyHelper;->onDrawStart(IIII)Z

    move-result p0

    return p0
.end method

.method public static onKeyDown(Landroid/view/View;II)V
    .locals 9

    .line 115
    const-string v0, "key_jelly_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    instance-of v0, p0, Lcom/bytedance/android/input/keyboard/KeyboardView;

    if-nez v0, :cond_0

    goto/16 :goto_a

    .line 119
    :cond_0
    check-cast p0, Lcom/bytedance/android/input/keyboard/KeyboardView;

    .line 120
    invoke-static {p1, p2}, Lswipe/ThemeManager;->findKeyRect(II)Landroid/graphics/Rect;

    move-result-object v0

    .line 121
    if-nez v0, :cond_1

    .line 122
    return-void

    .line 126
    :cond_1
    invoke-static {v0}, Lswipe/ThemeManager;->isContainerRect(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 127
    return-void

    .line 129
    :cond_2
    sput-object p0, Lswipe/JellyHelper;->sKbdView:Lcom/bytedance/android/input/keyboard/KeyboardView;

    .line 131
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mCurrentCanvas"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 132
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 133
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Canvas;

    .line 134
    sput-object p0, Lswipe/JellyHelper;->sCanvas:Landroid/graphics/Canvas;

    .line 135
    if-nez p0, :cond_3

    .line 136
    return-void

    .line 138
    :cond_3
    sget-object p0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lswipe/JellySlot;

    .line 139
    iget-object v3, v1, Lswipe/JellySlot;->rect:Landroid/graphics/Rect;

    if-ne v3, v0, :cond_4

    .line 140
    iget-object p0, v1, Lswipe/JellySlot;->anim:Landroid/animation/ValueAnimator;

    .line 141
    if-eqz p0, :cond_5

    .line 142
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_1

    .line 146
    :cond_4
    goto :goto_0

    .line 147
    :cond_5
    :goto_1
    sget-object p0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v1, 0xa

    if-lt p0, v1, :cond_7

    .line 148
    sget-object p0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lswipe/JellySlot;

    .line 149
    iget-object v1, p0, Lswipe/JellySlot;->anim:Landroid/animation/ValueAnimator;

    .line 150
    if-eqz v1, :cond_6

    .line 151
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_2

    .line 153
    :cond_6
    sget-object v1, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    :cond_7
    :goto_2
    :try_start_1
    const-string p0, "key_jelly_duration"

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 161
    goto :goto_3

    .line 159
    :catch_0
    move-exception p0

    .line 160
    const-wide/16 v3, 0x1f4

    .line 162
    :goto_3
    const-wide/16 v5, 0x64

    cmp-long p0, v3, v5

    if-gez p0, :cond_8

    .line 163
    move-wide v3, v5

    .line 165
    :cond_8
    const-wide/16 v5, 0x2710

    cmp-long p0, v3, v5

    if-lez p0, :cond_9

    .line 166
    move-wide v3, v5

    .line 168
    :cond_9
    :try_start_2
    new-instance p0, Lswipe/JellySlot;

    invoke-direct {p0, v0}, Lswipe/JellySlot;-><init>(Landroid/graphics/Rect;)V

    .line 169
    iput p1, p0, Lswipe/JellySlot;->touchX:I

    .line 170
    iput p2, p0, Lswipe/JellySlot;->touchY:I

    .line 171
    const/4 v1, 0x0

    iput v1, p0, Lswipe/JellySlot;->w:F
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 174
    :try_start_3
    const-string v5, "key_jelly_tilt"

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 177
    goto :goto_4

    .line 175
    :catch_1
    move-exception v5

    .line 176
    move v5, v1

    .line 178
    :goto_4
    const/high16 v6, 0x42b40000    # 90.0f

    cmpl-float v7, v5, v6

    if-lez v7, :cond_a

    .line 179
    move v5, v6

    .line 181
    :cond_a
    cmpg-float v7, v5, v1

    if-gez v7, :cond_b

    .line 182
    move v5, v1

    .line 184
    :cond_b
    :try_start_4
    iget v7, v0, Landroid/graphics/Rect;->right:I

    iget v8, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr v7, v8

    shr-int/2addr v7, v2

    sub-int/2addr p1, v7

    int-to-double v7, p1

    iget p1, v0, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, v0

    shr-int/2addr p1, v2

    sub-int/2addr p2, p1

    int-to-double p1, p2

    invoke-static {v7, v8, p1, p2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p1

    double-to-float p1, p1

    .line 187
    cmpl-float p2, p1, v6

    const/high16 v0, 0x43340000    # 180.0f

    if-lez p2, :cond_c

    .line 188
    sub-float/2addr p1, v0

    goto :goto_5

    .line 189
    :cond_c
    const/high16 p2, -0x3d4c0000    # -90.0f

    cmpg-float p2, p1, p2

    if-gez p2, :cond_d

    .line 190
    add-float/2addr p1, v0

    .line 192
    :cond_d
    :goto_5
    cmpl-float p2, p1, v5

    if-lez p2, :cond_e

    .line 193
    goto :goto_6

    .line 194
    :cond_e
    neg-float v5, v5

    cmpg-float p2, p1, v5

    if-gez p2, :cond_f

    .line 195
    goto :goto_6

    .line 194
    :cond_f
    move v5, p1

    .line 197
    :goto_6
    iput v5, p0, Lswipe/JellySlot;->tilt:F
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 200
    :try_start_5
    const-string p1, "key_jelly_bgsquash"

    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 203
    goto :goto_7

    .line 201
    :catch_2
    move-exception p1

    .line 202
    const/high16 p1, 0x3f400000    # 0.75f

    .line 204
    :goto_7
    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p2

    if-lez v0, :cond_10

    .line 205
    move p1, p2

    .line 207
    :cond_10
    cmpg-float p2, p1, v1

    if-gez p2, :cond_11

    .line 208
    goto :goto_8

    .line 207
    :cond_11
    move v1, p1

    .line 210
    :goto_8
    :try_start_6
    sput v1, Lswipe/JellyHelper;->sBgFactor:F

    .line 211
    sput-boolean v2, Lswipe/JellyHelper;->sFullRedraw:Z

    .line 212
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 213
    invoke-virtual {p1, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 214
    new-instance p2, Lswipe/JellyCurve;

    invoke-direct {p2}, Lswipe/JellyCurve;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 215
    new-instance p2, Lswipe/JellyHelper;

    invoke-direct {p2, p0}, Lswipe/JellyHelper;-><init>(Lswipe/JellySlot;)V

    .line 216
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 217
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 218
    iput-object p1, p0, Lswipe/JellySlot;->anim:Landroid/animation/ValueAnimator;

    .line 219
    sget-object p2, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 222
    goto :goto_9

    .line 221
    :catchall_0
    move-exception p0

    .line 223
    :goto_9
    return-void

    .line 117
    :cond_12
    :goto_a
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static shouldSkipClip(IIII)Z
    .locals 6

    .line 226
    sget-object v0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    .line 227
    sget-boolean v1, Lswipe/JellyHelper;->sFullRedraw:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    if-nez v0, :cond_0

    goto :goto_1

    .line 230
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 231
    if-gtz v1, :cond_1

    .line 232
    return v2

    .line 234
    :cond_1
    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    .line 235
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lswipe/JellySlot;

    .line 236
    iget v5, v4, Lswipe/JellySlot;->touchX:I

    .line 237
    iget v4, v4, Lswipe/JellySlot;->touchY:I

    .line 238
    if-lt v5, p0, :cond_2

    if-ge v5, p2, :cond_2

    if-lt v4, p1, :cond_2

    if-ge v4, p3, :cond_2

    .line 239
    const/4 p0, 0x1

    return p0

    .line 234
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 242
    :cond_3
    return v2

    .line 228
    :cond_4
    :goto_1
    return v2
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 320
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 4

    .line 288
    iget-object p1, p0, Lswipe/JellyHelper;->slot:Lswipe/JellySlot;

    .line 289
    if-nez p1, :cond_0

    .line 290
    return-void

    .line 292
    :cond_0
    const/4 v0, 0x0

    iput v0, p1, Lswipe/JellySlot;->w:F

    .line 293
    sget-object v0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 294
    sget-object v0, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 296
    :cond_1
    sget-object v0, Lswipe/JellyHelper;->sKbdView:Lcom/bytedance/android/input/keyboard/KeyboardView;

    .line 297
    if-nez v0, :cond_2

    .line 298
    return-void

    .line 300
    :cond_2
    sget-boolean v1, Lswipe/JellyHelper;->sFullRedraw:Z

    if-nez v1, :cond_4

    .line 301
    sget-object v1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    if-nez v1, :cond_3

    .line 302
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    sput-object v1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    .line 304
    :cond_3
    sget-object v1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    iget-object p1, p1, Lswipe/JellySlot;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 305
    sget-object p1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    const/4 v1, -0x4

    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/graphics/Rect;->inset(IIII)V

    .line 306
    sget-object p1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Lcom/bytedance/android/input/keyboard/KeyboardView;->invalidateRect(Landroid/graphics/Rect;)V

    .line 307
    return-void

    .line 309
    :cond_4
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/KeyboardView;->getWidth()I

    move-result p1

    .line 310
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/KeyboardView;->getHeight()I

    move-result v1

    .line 311
    if-lez p1, :cond_6

    if-gtz v1, :cond_5

    goto :goto_0

    .line 314
    :cond_5
    sget-object v2, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, p1, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 315
    sget-object p1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Lcom/bytedance/android/input/keyboard/KeyboardView;->invalidateRect(Landroid/graphics/Rect;)V

    .line 316
    return-void

    .line 312
    :cond_6
    :goto_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 324
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 284
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 247
    iget-object v0, p0, Lswipe/JellyHelper;->slot:Lswipe/JellySlot;

    .line 248
    if-nez v0, :cond_0

    .line 249
    return-void

    .line 252
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, v0, Lswipe/JellySlot;->w:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 255
    goto :goto_0

    .line 253
    :catch_0
    move-exception p1

    .line 254
    const/4 p1, 0x0

    iput p1, v0, Lswipe/JellySlot;->w:F

    .line 256
    :goto_0
    sget-object p1, Lswipe/JellyHelper;->sKbdView:Lcom/bytedance/android/input/keyboard/KeyboardView;

    .line 257
    if-nez p1, :cond_1

    .line 258
    return-void

    .line 260
    :cond_1
    sget-boolean v1, Lswipe/JellyHelper;->sFullRedraw:Z

    if-nez v1, :cond_3

    .line 261
    sget-object v1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    if-nez v1, :cond_2

    .line 262
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    sput-object v1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    .line 264
    :cond_2
    sget-object v1, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    iget-object v0, v0, Lswipe/JellySlot;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 265
    sget-object v0, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    const/4 v1, -0x4

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;->inset(IIII)V

    .line 266
    sget-object v0, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Lcom/bytedance/android/input/keyboard/KeyboardView;->invalidateRect(Landroid/graphics/Rect;)V

    .line 267
    return-void

    .line 269
    :cond_3
    sget-object v1, Lswipe/JellyHelper;->sSlots:Ljava/util/ArrayList;

    .line 270
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_7

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v0, :cond_4

    goto :goto_2

    .line 273
    :cond_4
    invoke-virtual {p1}, Lcom/bytedance/android/input/keyboard/KeyboardView;->getWidth()I

    move-result v0

    .line 274
    invoke-virtual {p1}, Lcom/bytedance/android/input/keyboard/KeyboardView;->getHeight()I

    move-result v1

    .line 275
    if-lez v0, :cond_6

    if-gtz v1, :cond_5

    goto :goto_1

    .line 278
    :cond_5
    sget-object v3, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    invoke-virtual {v3, v2, v2, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 279
    sget-object v0, Lswipe/JellyHelper;->sDirty:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Lcom/bytedance/android/input/keyboard/KeyboardView;->invalidateRect(Landroid/graphics/Rect;)V

    .line 280
    return-void

    .line 276
    :cond_6
    :goto_1
    return-void

    .line 271
    :cond_7
    :goto_2
    return-void
.end method
