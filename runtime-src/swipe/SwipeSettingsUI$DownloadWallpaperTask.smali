.class public Lswipe/SwipeSettingsUI$DownloadWallpaperTask;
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
    name = "DownloadWallpaperTask"
.end annotation


# instance fields
.field public cancelled:Z

.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;

.field private url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 661
    iput-object p1, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->context:Landroid/content/Context;

    .line 662
    iput-object p2, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->url:Ljava/lang/String;

    .line 663
    iput-object p3, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->dialog:Landroid/app/ProgressDialog;

    .line 664
    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 668
    iget-object v0, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->url:Ljava/lang/String;

    .line 669
    iget-object v1, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->context:Landroid/content/Context;

    .line 671
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    .line 672
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-static {}, Lswipe/SwipeManager;->getWallpaperFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 673
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 674
    :goto_0
    iget-boolean v4, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->cancelled:Z

    if-nez v4, :cond_6

    .line 675
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 676
    const/4 v5, -0x1

    const/4 v6, 0x0

    if-ne v4, v5, :cond_5

    .line 677
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 678
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 679
    const/16 v0, 0x8

    new-array v0, v0, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 681
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-static {}, Lswipe/SwipeManager;->getWallpaperFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 682
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    .line 683
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 684
    const/4 v2, 0x4

    aget-byte v2, v0, v2

    const/16 v3, 0x66

    if-ne v2, v3, :cond_0

    const/4 v2, 0x5

    aget-byte v2, v0, v2

    const/16 v3, 0x74

    if-ne v2, v3, :cond_0

    const/4 v2, 0x6

    aget-byte v2, v0, v2

    const/16 v3, 0x79

    if-ne v2, v3, :cond_0

    const/4 v2, 0x7

    aget-byte v2, v0, v2

    const/16 v3, 0x70

    if-eq v2, v3, :cond_3

    :cond_0
    aget-byte v2, v0, v6

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v5, :cond_1

    aget-byte v2, v0, v4

    const/16 v7, -0x28

    if-ne v2, v7, :cond_1

    aget-byte v2, v0, v3

    if-eq v2, v5, :cond_3

    :cond_1
    aget-byte v2, v0, v6

    const/16 v5, 0x47

    if-ne v2, v5, :cond_2

    aget-byte v2, v0, v4

    const/16 v7, 0x49

    if-ne v2, v7, :cond_2

    aget-byte v2, v0, v3

    const/16 v7, 0x46

    if-eq v2, v7, :cond_3

    :cond_2
    aget-byte v2, v0, v6

    const/16 v6, -0x77

    if-ne v2, v6, :cond_4

    aget-byte v2, v0, v4

    const/16 v4, 0x50

    if-ne v2, v4, :cond_4

    aget-byte v2, v0, v3

    const/16 v3, 0x4e

    if-ne v2, v3, :cond_4

    const/4 v2, 0x3

    aget-byte v0, v0, v2

    if-ne v0, v5, :cond_4

    .line 685
    :cond_3
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 686
    return-void

    .line 689
    :cond_4
    goto :goto_1

    .line 688
    :catch_0
    move-exception v0

    .line 690
    :goto_1
    :try_start_2
    invoke-static {}, Lswipe/SwipeManager;->deleteWallpaperFile()V

    .line 691
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$InvalidImageToast;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$InvalidImageToast;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 692
    return-void

    .line 694
    :cond_5
    invoke-virtual {v2, v3, v6, v4}, Ljava/io/FileOutputStream;->write([BII)V

    .line 695
    goto/16 :goto_0

    .line 696
    :cond_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 697
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 698
    invoke-static {}, Lswipe/SwipeManager;->deleteWallpaperFile()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 701
    goto :goto_2

    .line 699
    :catch_1
    move-exception v0

    .line 700
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$DownloadFailedToast;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$DownloadFailedToast;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 702
    :goto_2
    return-void
.end method
