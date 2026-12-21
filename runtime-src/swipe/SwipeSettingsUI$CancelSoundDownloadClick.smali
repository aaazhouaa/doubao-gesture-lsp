.class public Lswipe/SwipeSettingsUI$CancelSoundDownloadClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CancelSoundDownloadClick"
.end annotation


# instance fields
.field private dialog:Landroid/app/ProgressDialog;

.field private task:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 827
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 828
    iput-object p1, p0, Lswipe/SwipeSettingsUI$CancelSoundDownloadClick;->task:Ljava/lang/Runnable;

    .line 829
    iput-object p2, p0, Lswipe/SwipeSettingsUI$CancelSoundDownloadClick;->dialog:Landroid/app/ProgressDialog;

    .line 830
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 834
    iget-object p1, p0, Lswipe/SwipeSettingsUI$CancelSoundDownloadClick;->task:Ljava/lang/Runnable;

    check-cast p1, Lswipe/SwipeSettingsUI$DownloadSoundTask;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lswipe/SwipeSettingsUI$DownloadSoundTask;->cancelled:Z

    .line 835
    iget-object p1, p0, Lswipe/SwipeSettingsUI$CancelSoundDownloadClick;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 836
    return-void
.end method
