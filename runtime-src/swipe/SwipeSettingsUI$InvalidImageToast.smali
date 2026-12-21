.class public Lswipe/SwipeSettingsUI$InvalidImageToast;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InvalidImageToast"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 576
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 577
    iput-object p1, p0, Lswipe/SwipeSettingsUI$InvalidImageToast;->context:Landroid/content/Context;

    .line 578
    iput-object p2, p0, Lswipe/SwipeSettingsUI$InvalidImageToast;->dialog:Landroid/app/ProgressDialog;

    .line 579
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 583
    iget-object v0, p0, Lswipe/SwipeSettingsUI$InvalidImageToast;->dialog:Landroid/app/ProgressDialog;

    .line 584
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 585
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 587
    :cond_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$InvalidImageToast;->context:Landroid/content/Context;

    const-string v1, "\u56fe\u7247\u683c\u5f0f\u4e0d\u652f\u6301\uff08\u4ec5\u652f\u6301PNG/GIF/JPG\uff09\uff0c\u8bf7\u68c0\u67e5\u94fe\u63a5\u662f\u5426\u76f4\u63a5\u6307\u5411\u56fe\u7247"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 588
    return-void
.end method
