.class public Lswipe/SwipeSettingsUI$DownloadSoundTask;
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
    name = "DownloadSoundTask"
.end annotation


# instance fields
.field public cancelled:Z

.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;

.field private ordinal:I

.field private url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;ILandroid/app/ProgressDialog;)V
    .locals 0

    .line 765
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 766
    iput-object p1, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->context:Landroid/content/Context;

    .line 767
    iput-object p2, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->url:Ljava/lang/String;

    .line 768
    iput p3, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->ordinal:I

    .line 769
    iput-object p4, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->dialog:Landroid/app/ProgressDialog;

    .line 770
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 774
    iget-object v0, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->url:Ljava/lang/String;

    .line 775
    iget-object v1, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->context:Landroid/content/Context;

    .line 777
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    .line 778
    new-instance v2, Ljava/io/FileOutputStream;

    iget v3, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->ordinal:I

    invoke-static {v3}, Lswipe/SwipeManager;->getSoundFilePath(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 779
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 780
    :goto_0
    iget-boolean v4, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->cancelled:Z

    if-nez v4, :cond_1

    .line 781
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 782
    const/4 v5, -0x1

    if-ne v4, v5, :cond_0

    .line 783
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 784
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 785
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->dialog:Landroid/app/ProgressDialog;

    iget v4, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->ordinal:I

    invoke-direct {v2, v1, v3, v4}, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 786
    return-void

    .line 788
    :cond_0
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V

    .line 789
    goto :goto_0

    .line 790
    :cond_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 791
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 792
    iget v0, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->ordinal:I

    invoke-static {v0}, Lswipe/SwipeManager;->deleteSoundFile(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 795
    goto :goto_1

    .line 793
    :catch_0
    move-exception v0

    .line 794
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$DownloadFailedToast;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadSoundTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$DownloadFailedToast;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 796
    :goto_1
    return-void
.end method
