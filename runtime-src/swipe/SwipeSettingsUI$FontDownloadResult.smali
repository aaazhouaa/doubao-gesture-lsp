.class public Lswipe/SwipeSettingsUI$FontDownloadResult;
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
    name = "FontDownloadResult"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;

.field private message:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;Ljava/lang/String;)V
    .locals 0

    .line 1079
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1080
    iput-object p1, p0, Lswipe/SwipeSettingsUI$FontDownloadResult;->context:Landroid/content/Context;

    .line 1081
    iput-object p2, p0, Lswipe/SwipeSettingsUI$FontDownloadResult;->dialog:Landroid/app/ProgressDialog;

    .line 1082
    iput-object p3, p0, Lswipe/SwipeSettingsUI$FontDownloadResult;->message:Ljava/lang/String;

    .line 1083
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1087
    iget-object v0, p0, Lswipe/SwipeSettingsUI$FontDownloadResult;->dialog:Landroid/app/ProgressDialog;

    .line 1088
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1089
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 1091
    :cond_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$FontDownloadResult;->context:Landroid/content/Context;

    iget-object v1, p0, Lswipe/SwipeSettingsUI$FontDownloadResult;->message:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1092
    return-void
.end method
