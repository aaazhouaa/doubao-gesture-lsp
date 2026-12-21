.class public Lswipe/SwipeSettingsUI$DownloadLogoTask;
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
    name = "DownloadLogoTask"
.end annotation


# instance fields
.field public cancelled:Z

.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;

.field private url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 281
    iput-object p1, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->context:Landroid/content/Context;

    .line 282
    iput-object p2, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->url:Ljava/lang/String;

    .line 283
    iput-object p3, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->dialog:Landroid/app/ProgressDialog;

    .line 284
    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 288
    iget-object v0, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->url:Ljava/lang/String;

    .line 289
    iget-object v1, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->context:Landroid/content/Context;

    .line 291
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    .line 292
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-static {}, Lswipe/SwipeManager;->getLogoFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 293
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 294
    :goto_0
    iget-boolean v4, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->cancelled:Z

    if-nez v4, :cond_5

    .line 295
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 296
    const/4 v5, -0x1

    const/4 v6, 0x0

    if-ne v4, v5, :cond_4

    .line 297
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 298
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 299
    const/4 v0, 0x4

    new-array v0, v0, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 301
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-static {}, Lswipe/SwipeManager;->getLogoFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 302
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    .line 303
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 304
    aget-byte v2, v0, v6

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v5, :cond_0

    aget-byte v2, v0, v4

    const/16 v7, -0x28

    if-ne v2, v7, :cond_0

    aget-byte v2, v0, v3

    if-eq v2, v5, :cond_2

    :cond_0
    aget-byte v2, v0, v6

    const/16 v5, 0x47

    if-ne v2, v5, :cond_1

    aget-byte v2, v0, v4

    const/16 v7, 0x49

    if-ne v2, v7, :cond_1

    aget-byte v2, v0, v3

    const/16 v7, 0x46

    if-eq v2, v7, :cond_2

    :cond_1
    aget-byte v2, v0, v6

    const/16 v6, -0x77

    if-ne v2, v6, :cond_3

    aget-byte v2, v0, v4

    const/16 v4, 0x50

    if-ne v2, v4, :cond_3

    aget-byte v2, v0, v3

    const/16 v3, 0x4e

    if-ne v2, v3, :cond_3

    const/4 v2, 0x3

    aget-byte v0, v0, v2

    if-ne v0, v5, :cond_3

    .line 305
    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$LogoDownloadSuccess;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$LogoDownloadSuccess;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 306
    return-void

    .line 309
    :cond_3
    goto :goto_1

    .line 308
    :catch_0
    move-exception v0

    .line 310
    :goto_1
    :try_start_2
    invoke-static {}, Lswipe/SwipeManager;->deleteLogoFile()V

    .line 311
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$InvalidImageToast;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$InvalidImageToast;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 312
    return-void

    .line 314
    :cond_4
    invoke-virtual {v2, v3, v6, v4}, Ljava/io/FileOutputStream;->write([BII)V

    .line 315
    goto/16 :goto_0

    .line 316
    :cond_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 317
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 318
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getLogoFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 321
    goto :goto_2

    .line 319
    :catch_1
    move-exception v0

    .line 320
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$DownloadFailedToast;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadLogoTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$DownloadFailedToast;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 322
    :goto_2
    return-void
.end method
