.class public Lswipe/SwipeSettingsUI$DownloadFailedToast;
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
    name = "DownloadFailedToast"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 351
    iput-object p1, p0, Lswipe/SwipeSettingsUI$DownloadFailedToast;->context:Landroid/content/Context;

    .line 352
    iput-object p2, p0, Lswipe/SwipeSettingsUI$DownloadFailedToast;->dialog:Landroid/app/ProgressDialog;

    .line 353
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 357
    iget-object v0, p0, Lswipe/SwipeSettingsUI$DownloadFailedToast;->dialog:Landroid/app/ProgressDialog;

    .line 358
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 359
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 361
    :cond_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$DownloadFailedToast;->context:Landroid/content/Context;

    const-string v1, "\u4e0b\u8f7d\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5URL\u548c\u7f51\u7edc\u662f\u5426\u6b63\u5e38"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 362
    return-void
.end method
