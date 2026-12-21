.class public Lswipe/SwipeSettingsUI$DownloadFontTask;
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
    name = "DownloadFontTask"
.end annotation


# instance fields
.field public cancelled:Z

.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;

.field private url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 1028
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1029
    iput-object p1, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->context:Landroid/content/Context;

    .line 1030
    iput-object p2, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->url:Ljava/lang/String;

    .line 1031
    iput-object p3, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->dialog:Landroid/app/ProgressDialog;

    .line 1032
    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1036
    iget-object v0, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->url:Ljava/lang/String;

    .line 1037
    iget-object v1, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->context:Landroid/content/Context;

    .line 1039
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1040
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-static {}, Lswipe/SwipeManager;->getFontFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1041
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 1042
    :goto_0
    iget-boolean v4, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->cancelled:Z

    if-nez v4, :cond_4

    .line 1043
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 1044
    const/4 v5, -0x1

    const/4 v6, 0x0

    if-ne v4, v5, :cond_3

    .line 1045
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1046
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1047
    const/4 v0, 0x4

    new-array v0, v0, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1049
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-static {}, Lswipe/SwipeManager;->getFontFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 1050
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    .line 1051
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 1052
    aget-byte v2, v0, v6

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-nez v2, :cond_0

    aget-byte v2, v0, v5

    if-ne v2, v5, :cond_0

    aget-byte v2, v0, v4

    if-nez v2, :cond_0

    aget-byte v2, v0, v3

    if-eqz v2, :cond_1

    :cond_0
    aget-byte v2, v0, v6

    const/16 v6, 0x4f

    if-ne v2, v6, :cond_2

    aget-byte v2, v0, v5

    const/16 v5, 0x54

    if-ne v2, v5, :cond_2

    aget-byte v2, v0, v4

    if-ne v2, v5, :cond_2

    aget-byte v0, v0, v3

    if-ne v0, v6, :cond_2

    .line 1053
    :cond_1
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$FontDownloadResult;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->dialog:Landroid/app/ProgressDialog;

    const-string v4, "\u5b57\u4f53\u5df2\u4fdd\u5b58\uff0c\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548"

    invoke-direct {v2, v1, v3, v4}, Lswipe/SwipeSettingsUI$FontDownloadResult;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1054
    return-void

    .line 1057
    :cond_2
    goto :goto_1

    .line 1056
    :catch_0
    move-exception v0

    .line 1058
    :goto_1
    :try_start_2
    invoke-static {}, Lswipe/SwipeManager;->deleteFontFile()V

    .line 1059
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$FontDownloadResult;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->dialog:Landroid/app/ProgressDialog;

    const-string v4, "\u5b57\u4f53\u683c\u5f0f\u4e0d\u652f\u6301\uff08\u4ec5\u652f\u6301TTF/OTF\uff09\uff0c\u8bf7\u68c0\u67e5\u94fe\u63a5\u662f\u5426\u76f4\u63a5\u6307\u5411\u5b57\u4f53\u6587\u4ef6"

    invoke-direct {v2, v1, v3, v4}, Lswipe/SwipeSettingsUI$FontDownloadResult;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1060
    return-void

    .line 1062
    :cond_3
    invoke-virtual {v2, v3, v6, v4}, Ljava/io/FileOutputStream;->write([BII)V

    .line 1063
    goto :goto_0

    .line 1064
    :cond_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1065
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1066
    invoke-static {}, Lswipe/SwipeManager;->deleteFontFile()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 1069
    goto :goto_2

    .line 1067
    :catch_1
    move-exception v0

    .line 1068
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lswipe/SwipeSettingsUI$DownloadFailedToast;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DownloadFontTask;->dialog:Landroid/app/ProgressDialog;

    invoke-direct {v2, v1, v3}, Lswipe/SwipeSettingsUI$DownloadFailedToast;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1070
    :goto_2
    return-void
.end method
