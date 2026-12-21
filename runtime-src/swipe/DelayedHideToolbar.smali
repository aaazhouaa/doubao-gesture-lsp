.class public Lswipe/DelayedHideToolbar;
.super Ljava/lang/Object;
.source "DelayedHideToolbar.java"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 10
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->showToolbar(Z)V

    .line 11
    return-void
.end method
