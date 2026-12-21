.class public Lswipe/SwipeClickListener;
.super Ljava/lang/Object;
.source "SwipeClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final aboutFragment:Lcom/bytedance/android/input/fragment/settings/AboutFragment;


# direct methods
.method public constructor <init>(Lcom/bytedance/android/input/fragment/settings/AboutFragment;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lswipe/SwipeClickListener;->aboutFragment:Lcom/bytedance/android/input/fragment/settings/AboutFragment;

    .line 14
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 18
    iget-object p1, p0, Lswipe/SwipeClickListener;->aboutFragment:Lcom/bytedance/android/input/fragment/settings/AboutFragment;

    invoke-virtual {p1}, Lcom/bytedance/android/input/fragment/settings/AboutFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 19
    if-eqz p1, :cond_0

    .line 20
    invoke-static {p1}, Lswipe/SwipeSettingsActivity;->start(Landroid/content/Context;)V

    .line 22
    :cond_0
    return-void
.end method
