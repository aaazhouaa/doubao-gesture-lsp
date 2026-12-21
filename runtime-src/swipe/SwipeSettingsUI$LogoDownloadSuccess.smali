.class public Lswipe/SwipeSettingsUI$LogoDownloadSuccess;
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
    name = "LogoDownloadSuccess"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 330
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 331
    iput-object p1, p0, Lswipe/SwipeSettingsUI$LogoDownloadSuccess;->context:Landroid/content/Context;

    .line 332
    iput-object p2, p0, Lswipe/SwipeSettingsUI$LogoDownloadSuccess;->dialog:Landroid/app/ProgressDialog;

    .line 333
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 337
    iget-object v0, p0, Lswipe/SwipeSettingsUI$LogoDownloadSuccess;->dialog:Landroid/app/ProgressDialog;

    .line 338
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 339
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 341
    :cond_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$LogoDownloadSuccess;->context:Landroid/content/Context;

    const-string v1, "Logo\u5df2\u4fdd\u5b58\uff0c\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 342
    return-void
.end method
