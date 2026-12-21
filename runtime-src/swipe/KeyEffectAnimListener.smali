.class public Lswipe/KeyEffectAnimListener;
.super Ljava/lang/Object;
.source "KeyEffectAnimListener.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field private final drawable:Lswipe/KeyEffectDrawable;

.field private glowRect:Landroid/graphics/Rect;

.field private final underlayer:Z

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lswipe/KeyEffectDrawable;Landroid/view/View;Z)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lswipe/KeyEffectAnimListener;->drawable:Lswipe/KeyEffectDrawable;

    .line 20
    iput-object p2, p0, Lswipe/KeyEffectAnimListener;->view:Landroid/view/View;

    .line 21
    iput-boolean p3, p0, Lswipe/KeyEffectAnimListener;->underlayer:Z

    .line 22
    return-void
.end method

.method public constructor <init>(Lswipe/KeyEffectDrawable;Landroid/view/View;ZLandroid/graphics/Rect;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lswipe/KeyEffectAnimListener;-><init>(Lswipe/KeyEffectDrawable;Landroid/view/View;Z)V

    .line 27
    iput-object p4, p0, Lswipe/KeyEffectAnimListener;->glowRect:Landroid/graphics/Rect;

    .line 28
    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 63
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 46
    iget-object p1, p0, Lswipe/KeyEffectAnimListener;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object p1

    iget-object v0, p0, Lswipe/KeyEffectAnimListener;->drawable:Lswipe/KeyEffectDrawable;

    invoke-virtual {p1, v0}, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    .line 47
    iget-object p1, p0, Lswipe/KeyEffectAnimListener;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 48
    instance-of v0, p1, Lswipe/KeyEffectContainerDrawable;

    if-eqz v0, :cond_0

    .line 49
    check-cast p1, Lswipe/KeyEffectContainerDrawable;

    iget-object v0, p0, Lswipe/KeyEffectAnimListener;->drawable:Lswipe/KeyEffectDrawable;

    invoke-virtual {p1, v0}, Lswipe/KeyEffectContainerDrawable;->removeEffect(Lswipe/KeyEffectDrawable;)V

    .line 51
    :cond_0
    iget-object p1, p0, Lswipe/KeyEffectAnimListener;->drawable:Lswipe/KeyEffectDrawable;

    invoke-virtual {p1}, Lswipe/KeyEffectDrawable;->recycle()V

    .line 52
    iget-object p1, p0, Lswipe/KeyEffectAnimListener;->glowRect:Landroid/graphics/Rect;

    if-eqz p1, :cond_1

    .line 53
    sget-object p1, Lswipe/ThemeManager;->sActiveGlowRects:Ljava/util/HashSet;

    iget-object v0, p0, Lswipe/KeyEffectAnimListener;->glowRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 54
    sget p1, Lswipe/ThemeManager;->sActiveGlowCount:I

    add-int/lit8 p1, p1, -0x1

    .line 55
    if-ltz p1, :cond_1

    .line 56
    sput p1, Lswipe/ThemeManager;->sActiveGlowCount:I

    .line 59
    :cond_1
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 67
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 38
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 32
    iget-object v0, p0, Lswipe/KeyEffectAnimListener;->drawable:Lswipe/KeyEffectDrawable;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Lswipe/KeyEffectDrawable;->setProgress(F)V

    .line 33
    iget-object p1, p0, Lswipe/KeyEffectAnimListener;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 34
    return-void
.end method
