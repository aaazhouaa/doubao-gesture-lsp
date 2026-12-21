.class final Lswipe/LSHook$PreDrawAttachment;
.super Ljava/lang/Object;
.source "LSHook.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/LSHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PreDrawAttachment"
.end annotation


# instance fields
.field private mListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private final mTick:Lswipe/LSHook$PreDrawTick;

.field private final mView:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Lswipe/LSHook$PreDrawTick;)V
    .locals 0

    .line 3491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3492
    iput-object p1, p0, Lswipe/LSHook$PreDrawAttachment;->mView:Landroid/view/View;

    .line 3493
    iput-object p2, p0, Lswipe/LSHook$PreDrawAttachment;->mTick:Lswipe/LSHook$PreDrawTick;

    .line 3494
    return-void
.end method

.method static synthetic access$100(Lswipe/LSHook$PreDrawAttachment;)Landroid/view/View;
    .locals 0

    .line 3485
    iget-object p0, p0, Lswipe/LSHook$PreDrawAttachment;->mView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lswipe/LSHook$PreDrawAttachment;)Lswipe/LSHook$PreDrawTick;
    .locals 0

    .line 3485
    iget-object p0, p0, Lswipe/LSHook$PreDrawAttachment;->mTick:Lswipe/LSHook$PreDrawTick;

    return-object p0
.end method


# virtual methods
.method attach()V
    .locals 2

    .line 3508
    invoke-virtual {p0}, Lswipe/LSHook$PreDrawAttachment;->detach()V

    .line 3509
    iget-object v0, p0, Lswipe/LSHook$PreDrawAttachment;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 3510
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3511
    return-void

    .line 3513
    :cond_0
    new-instance v1, Lswipe/LSHook$PreDrawAttachment$1;

    invoke-direct {v1, p0}, Lswipe/LSHook$PreDrawAttachment$1;-><init>(Lswipe/LSHook$PreDrawAttachment;)V

    iput-object v1, p0, Lswipe/LSHook$PreDrawAttachment;->mListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 3524
    iget-object v1, p0, Lswipe/LSHook$PreDrawAttachment;->mListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 3525
    return-void
.end method

.method detach()V
    .locals 2

    .line 3529
    iget-object v0, p0, Lswipe/LSHook$PreDrawAttachment;->mListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    if-nez v0, :cond_0

    .line 3530
    return-void

    .line 3532
    :cond_0
    iget-object v0, p0, Lswipe/LSHook$PreDrawAttachment;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 3533
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3534
    iget-object v1, p0, Lswipe/LSHook$PreDrawAttachment;->mListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 3536
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lswipe/LSHook$PreDrawAttachment;->mListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 3537
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 3498
    invoke-virtual {p0}, Lswipe/LSHook$PreDrawAttachment;->attach()V

    .line 3499
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 3503
    invoke-virtual {p0}, Lswipe/LSHook$PreDrawAttachment;->detach()V

    .line 3504
    return-void
.end method
