.class public Lswipe/GlowChainRunnable;
.super Ljava/lang/Object;
.source "GlowChainRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final color:I

.field private final depth:I

.field private final keyRect:Landroid/graphics/Rect;

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/graphics/Rect;II)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lswipe/GlowChainRunnable;->view:Landroid/view/View;

    .line 18
    iput-object p2, p0, Lswipe/GlowChainRunnable;->keyRect:Landroid/graphics/Rect;

    .line 19
    iput p3, p0, Lswipe/GlowChainRunnable;->depth:I

    .line 20
    iput p4, p0, Lswipe/GlowChainRunnable;->color:I

    .line 21
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 25
    iget v0, p0, Lswipe/GlowChainRunnable;->color:I

    .line 26
    const-string v1, "key_effect_random_color"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 27
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    const/16 v1, 0x168

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v1, v0

    const/4 v0, 0x2

    aput v2, v1, v0

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 29
    :cond_0
    iget-object v1, p0, Lswipe/GlowChainRunnable;->view:Landroid/view/View;

    iget-object v2, p0, Lswipe/GlowChainRunnable;->keyRect:Landroid/graphics/Rect;

    iget v3, p0, Lswipe/GlowChainRunnable;->depth:I

    invoke-static {v1, v2, v3, v0}, Lswipe/ThemeManager;->startGlowChain(Landroid/view/View;Landroid/graphics/Rect;II)V

    .line 30
    return-void
.end method
