.class public Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;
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
    name = "WallpaperDownloadSuccess"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 710
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 711
    iput-object p1, p0, Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;->context:Landroid/content/Context;

    .line 712
    iput-object p2, p0, Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;->dialog:Landroid/app/ProgressDialog;

    .line 713
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 717
    iget-object v0, p0, Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;->dialog:Landroid/app/ProgressDialog;

    .line 718
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 719
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 721
    :cond_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;->context:Landroid/content/Context;

    const-string v1, "\u58c1\u7eb8\u5df2\u4fdd\u5b58\uff0c\u91cd\u65b0\u6253\u5f00\u952e\u76d8\u5373\u53ef\u751f\u6548"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 722
    return-void
.end method
