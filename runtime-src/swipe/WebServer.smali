.class public final Lswipe/WebServer;
.super Ljava/lang/Object;
.source "WebServer.java"


# static fields
.field private static final DEFAULT_PORT:I = 0x46a1

.field private static volatile INSTANCE:Lswipe/WebServer; = null

.field private static final MAX_BODY_TEXT:J = 0x4000000L

.field private static final MAX_DOWNLOAD_BYTES:J = 0x4000000L

.field private static final MAX_UPLOAD:J = 0x10000000L

.field private static final TAG:Ljava/lang/String; = "DBI-Web"


# instance fields
.field private final appCtx:Landroid/content/Context;

.field private final assetCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private final filesDir:Ljava/io/File;

.field private final filesRoot:Ljava/io/File;

.field private volatile port:I

.field private volatile running:Z

.field private server:Ljava/net/ServerSocket;

.field private final token:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;)V
    .locals 1

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lswipe/WebServer;->assetCache:Ljava/util/HashMap;

    .line 99
    iput-object p1, p0, Lswipe/WebServer;->token:Ljava/lang/String;

    .line 100
    iput-object p2, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    .line 101
    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    .line 102
    :goto_0
    if-eqz p1, :cond_1

    move-object p2, p1

    :cond_1
    iput-object p2, p0, Lswipe/WebServer;->filesRoot:Ljava/io/File;

    .line 103
    iput-object p3, p0, Lswipe/WebServer;->appCtx:Landroid/content/Context;

    .line 104
    return-void
.end method

.method private acceptLoop()V
    .locals 3

    .line 270
    nop

    :goto_0
    iget-boolean v0, p0, Lswipe/WebServer;->running:Z

    if-eqz v0, :cond_1

    .line 273
    :try_start_0
    iget-object v0, p0, Lswipe/WebServer;->server:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    nop

    .line 280
    nop

    .line 281
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lswipe/WebServer$2;

    invoke-direct {v2, p0, v0}, Lswipe/WebServer$2;-><init>(Lswipe/WebServer;Ljava/net/Socket;)V

    const-string v0, "dbi-web-conn"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 287
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 288
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 289
    goto :goto_0

    .line 274
    :catch_0
    move-exception v0

    .line 275
    iget-boolean v1, p0, Lswipe/WebServer;->running:Z

    if-eqz v1, :cond_0

    .line 276
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "accept \u9000\u51fa: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DBI-Web"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    :cond_0
    nop

    .line 290
    :cond_1
    return-void
.end method

.method static synthetic access$000(Lswipe/WebServer;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lswipe/WebServer;->acceptLoop()V

    return-void
.end method

.method static synthetic access$100(Lswipe/WebServer;Ljava/net/Socket;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lswipe/WebServer;->handle(Ljava/net/Socket;)V

    return-void
.end method

.method private bind(I)Z
    .locals 3

    .line 232
    :try_start_0
    new-instance v0, Ljava/net/ServerSocket;

    invoke-direct {v0}, Ljava/net/ServerSocket;-><init>()V

    .line 233
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 234
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p1}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v0, v2}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V

    .line 235
    iput-object v0, p0, Lswipe/WebServer;->server:Ljava/net/ServerSocket;

    .line 236
    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0

    iput v0, p0, Lswipe/WebServer;->port:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 237
    return v1

    .line 238
    :catch_0
    move-exception v0

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bind("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ") \u5931\u8d25: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DBI-Web"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    const/4 p1, 0x0

    return p1
.end method

.method private static clamp(III)I
    .locals 0

    .line 2389
    if-ge p0, p1, :cond_0

    .line 2390
    return p1

    .line 2392
    :cond_0
    if-le p0, p2, :cond_1

    .line 2393
    return p2

    .line 2395
    :cond_1
    return p0
.end method

.method private clipCountJson()Ljava/lang/String;
    .locals 3

    .line 1005
    :try_start_0
    invoke-static {}, Lswipe/NativeManager;->getClipboardCount()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1008
    nop

    .line 1009
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"ok\":true,\"total\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1006
    :catchall_0
    move-exception v0

    .line 1007
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clipboard \u4e0d\u53ef\u7528: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clipExport(Ljava/net/Socket;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1782
    invoke-static {}, Lswipe/NativeManager;->getClipboardCount()I

    move-result v0

    .line 1783
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1784
    nop

    .line 1785
    const/4 v2, 0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_6

    .line 1786
    invoke-static {v4, v3}, Lswipe/NativeManager;->getClipboardEntryAt(II)Ljava/lang/String;

    move-result-object v5

    .line 1787
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1788
    goto :goto_1

    .line 1790
    :cond_0
    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 1791
    if-gez v7, :cond_1

    .line 1792
    goto :goto_1

    .line 1794
    :cond_1
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 1795
    if-gez v6, :cond_2

    .line 1796
    goto :goto_1

    .line 1798
    :cond_2
    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const-wide/16 v8, 0x0

    invoke-static {v7, v8, v9}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 1799
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1800
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1801
    goto :goto_1

    .line 1803
    :cond_3
    if-nez v2, :cond_4

    .line 1804
    const/16 v2, 0x2c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1806
    :cond_4
    nop

    .line 1807
    const-string v2, "{\"ts\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ",\"text\":"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v5}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v5, 0x7d

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, v3

    .line 1785
    :cond_5
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1809
    :cond_6
    const/16 v0, 0x5d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1810
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 1811
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 1812
    array-length p1, v0

    int-to-long v4, p1

    .line 1813
    const-string p1, "clipboard.json"

    invoke-static {p1}, Lswipe/WebServer;->contentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1812
    const/16 v2, 0xc8

    const-string v3, "application/json; charset=utf-8"

    const-string v6, "no-store"

    invoke-static/range {v1 .. v7}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 1814
    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 1815
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 1816
    return-void
.end method

.method private clipImport(Ljava/net/Socket;Ljava/io/InputStream;J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1826
    invoke-static {p2, p3, p4}, Lswipe/WebServer;->readBodyBytes(Ljava/io/InputStream;J)[B

    move-result-object p2

    .line 1827
    const-string p3, "application/json; charset=utf-8"

    if-nez p2, :cond_0

    .line 1828
    const-string p2, "\u6587\u4ef6\u8fc7\u5927"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p4, 0x19d

    invoke-direct {p0, p1, p4, p3, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1829
    return-void

    .line 1831
    :cond_0
    nop

    .line 1834
    invoke-static {}, Lswipe/NativeManager;->beginClipImport()V

    .line 1837
    :try_start_0
    new-instance p4, Lorg/json/JSONArray;

    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p2, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p4, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1838
    invoke-virtual {p4}, Lorg/json/JSONArray;->length()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x0

    :goto_0
    if-ltz p2, :cond_3

    .line 1839
    invoke-virtual {p4, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 1840
    const-string v2, "text"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1841
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1842
    goto :goto_1

    .line 1844
    :cond_1
    const-string v3, "ts"

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 1845
    cmp-long v1, v6, v4

    if-gtz v1, :cond_2

    .line 1846
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long v6, v3, v5

    .line 1848
    :cond_2
    invoke-static {v2, v6, v7}, Lswipe/NativeManager;->addClipboardTextAt(Ljava/lang/String;J)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1849
    add-int/lit8 v0, v0, 0x1

    .line 1838
    :goto_1
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 1854
    :cond_3
    nop

    .line 1856
    invoke-static {}, Lswipe/NativeManager;->endClipImport()V

    .line 1857
    nop

    .line 1858
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "{\"ok\":true,\"added\":"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, "}"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 p4, 0xc8

    invoke-direct {p0, p1, p4, p3, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1859
    return-void

    .line 1851
    :catchall_0
    move-exception p2

    .line 1852
    :try_start_1
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "JSON \u89e3\u6790\u5931\u8d25: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p4, 0x190

    invoke-direct {p0, p1, p4, p3, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1856
    invoke-static {}, Lswipe/NativeManager;->endClipImport()V

    .line 1853
    return-void

    .line 1856
    :catchall_1
    move-exception p1

    invoke-static {}, Lswipe/NativeManager;->endClipImport()V

    .line 1857
    throw p1
.end method

.method private clipItemJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 1080
    const-string v0, "index"

    invoke-static {p1, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 1081
    if-gez v0, :cond_0

    .line 1082
    const-string p1, "index \u5fc5\u586b"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1084
    :cond_0
    const-string v1, "preview"

    invoke-static {p1, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    const v2, 0x5f5e100

    invoke-static {p1, v1, v2}, Lswipe/WebServer;->clamp(III)I

    move-result p1

    .line 1087
    :try_start_0
    invoke-static {v0, p1}, Lswipe/NativeManager;->getClipboardEntryAt(II)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1090
    nop

    .line 1091
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    .line 1094
    :cond_1
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 1095
    nop

    .line 1096
    nop

    .line 1097
    nop

    .line 1098
    const-wide/16 v4, 0x0

    if-ltz v3, :cond_3

    .line 1099
    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4, v5}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 1100
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 1101
    if-ltz v1, :cond_2

    .line 1102
    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4, v5}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 1103
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move-wide v1, v4

    move-wide v4, v6

    goto :goto_0

    .line 1105
    :cond_2
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move-wide v1, v4

    move-wide v4, v6

    goto :goto_0

    .line 1098
    :cond_3
    move-wide v1, v4

    .line 1108
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "{\"ok\":true,\"i\":"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ",\"ts\":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ",\"orig\":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"text\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1109
    invoke-static {p1}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1108
    return-object p1

    .line 1092
    :cond_4
    :goto_1
    const-string p1, "\u8d8a\u754c\u6216\u7a7a\u6761\u76ee"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1088
    :catchall_0
    move-exception p1

    .line 1089
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "clipboard \u4e0d\u53ef\u7528: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private clipListJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 18

    .line 1018
    move-object/from16 v0, p1

    const-string v1, "offset"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1019
    const-string v3, "limit"

    invoke-static {v0, v3}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x32

    invoke-static {v3, v4}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    const/16 v4, 0x1f4

    const/4 v5, 0x1

    invoke-static {v3, v5, v4}, Lswipe/WebServer;->clamp(III)I

    move-result v3

    .line 1020
    const-string v4, "preview"

    invoke-static {v0, v4}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0xc8

    invoke-static {v0, v4}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const v4, 0x186a0

    invoke-static {v0, v2, v4}, Lswipe/WebServer;->clamp(III)I

    move-result v4

    .line 1024
    :try_start_0
    invoke-static {}, Lswipe/NativeManager;->getClipboardCount()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1027
    nop

    .line 1029
    nop

    .line 1030
    const/4 v7, 0x0

    if-ge v1, v6, :cond_1

    .line 1032
    sub-int v0, v6, v1

    :try_start_1
    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Lswipe/NativeManager;->clipEnginePage(II)Ljava/lang/String;

    move-result-object v0

    .line 1033
    if-eqz v0, :cond_0

    .line 1034
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "items"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v7, v0

    .line 1037
    :cond_0
    goto :goto_0

    .line 1036
    :catchall_0
    move-exception v0

    .line 1040
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1041
    nop

    .line 1042
    if-eqz v7, :cond_8

    .line 1043
    move v8, v2

    move v9, v8

    :goto_1
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_7

    if-ge v9, v3, :cond_7

    .line 1044
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 1045
    if-nez v10, :cond_2

    .line 1046
    goto :goto_2

    .line 1048
    :cond_2
    const-string v11, "phrase"

    const-string v12, ""

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1049
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_3

    .line 1050
    nop

    .line 1043
    :goto_2
    move/from16 v17, v3

    move/from16 p1, v6

    goto/16 :goto_4

    .line 1052
    :cond_3
    const-string v13, "timestamp"

    const-wide/16 v14, 0x0

    invoke-virtual {v10, v13, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    const-wide/16 v15, 0x3e8

    div-long/2addr v13, v15

    .line 1053
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    move/from16 p1, v6

    int-to-long v5, v15

    const-string v15, "content_length"

    invoke-virtual {v10, v15, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 1054
    if-lez v4, :cond_4

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    if-le v15, v4, :cond_4

    .line 1055
    invoke-virtual {v11, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 1060
    :cond_4
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    move/from16 v17, v3

    int-to-long v2, v15

    cmp-long v2, v5, v2

    if-lez v2, :cond_5

    const/4 v2, 0x1

    goto :goto_3

    :cond_5
    const/4 v2, 0x0

    .line 1061
    :goto_3
    if-lez v9, :cond_6

    .line 1062
    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1064
    :cond_6
    const-string v3, "{\"i\":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int v15, v1, v8

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1065
    const-string v15, ",\"id\":"

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, "id"

    invoke-virtual {v10, v15, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1066
    const-string v10, ",\"ts\":"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1067
    const-string v10, ",\"len\":"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1068
    const-string v10, ",\"orig\":"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1069
    const-string v5, ",\"truncated\":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1070
    const-string v3, ",\"text\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v11}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1071
    const/16 v3, 0x7d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1072
    add-int/lit8 v9, v9, 0x1

    .line 1043
    :goto_4
    add-int/lit8 v8, v8, 0x1

    move/from16 v6, p1

    move/from16 v3, v17

    const/4 v2, 0x0

    const/4 v5, 0x1

    goto/16 :goto_1

    :cond_7
    move/from16 v17, v3

    move/from16 p1, v6

    goto :goto_5

    .line 1042
    :cond_8
    move/from16 v17, v3

    move/from16 p1, v6

    .line 1075
    :goto_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"ok\":true,\"total\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"offset\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"limit\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, v17

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"items\":["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1025
    :catchall_1
    move-exception v0

    .line 1026
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clipboard \u4e0d\u53ef\u7528: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clipSearchJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 17

    .line 1196
    move-object/from16 v0, p1

    const-string v1, "q"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1197
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1198
    const-string v0, "q \u5fc5\u586b"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1200
    :cond_0
    const-string v2, "limit"

    invoke-static {v0, v2}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x32

    invoke-static {v2, v3}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x3e8

    const/4 v4, 0x1

    invoke-static {v2, v4, v3}, Lswipe/WebServer;->clamp(III)I

    move-result v2

    .line 1201
    const-string v3, "preview"

    invoke-static {v0, v3}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0xc8

    invoke-static {v0, v3}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const v3, 0x186a0

    const/4 v5, 0x0

    invoke-static {v0, v5, v3}, Lswipe/WebServer;->clamp(III)I

    move-result v0

    .line 1205
    :try_start_0
    invoke-static {v1, v2, v0}, Lswipe/NativeManager;->searchClipboardHistoryEx(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1208
    nop

    .line 1210
    const/4 v2, -0x1

    if-nez v0, :cond_1

    new-array v0, v5, [Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v3, "\u0001"

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 1211
    :goto_0
    array-length v3, v0

    if-lez v3, :cond_2

    aget-object v3, v0, v5

    invoke-static {v3, v5}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_1

    :cond_2
    move v3, v5

    .line 1213
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1214
    nop

    .line 1215
    move v7, v4

    move v8, v5

    :goto_2
    if-gt v7, v3, :cond_6

    array-length v9, v0

    if-ge v7, v9, :cond_6

    .line 1217
    aget-object v9, v0, v7

    const-string v10, "\u0002"

    const/4 v11, 0x5

    invoke-virtual {v9, v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    .line 1218
    array-length v10, v9

    if-ge v10, v11, :cond_3

    .line 1219
    goto/16 :goto_4

    .line 1221
    :cond_3
    aget-object v10, v9, v5

    invoke-static {v10, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v10

    .line 1222
    aget-object v11, v9, v4

    const-wide/16 v12, 0x0

    invoke-static {v11, v12, v13}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 1223
    const/4 v11, 0x2

    aget-object v11, v9, v11

    invoke-static {v11, v12, v13}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v11

    .line 1224
    const/4 v13, 0x3

    aget-object v13, v9, v13

    .line 1225
    const/16 v16, 0x4

    aget-object v9, v9, v16

    .line 1226
    if-lez v8, :cond_4

    .line 1227
    const/16 v2, 0x2c

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1229
    :cond_4
    const-string v2, "{\"i\":"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1230
    const-string v10, ",\"id\":"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v13}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1231
    const-string v10, ",\"ts\":"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1232
    const-string v10, ",\"previewLen\":"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1233
    const-string v10, ",\"orig\":"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1234
    const-string v10, ",\"truncated\":"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    int-to-long v13, v10

    cmp-long v10, v11, v13

    if-lez v10, :cond_5

    move v10, v4

    goto :goto_3

    :cond_5
    move v10, v5

    :goto_3
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1235
    const-string v10, ",\"text\":"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v9}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1236
    const/16 v9, 0x7d

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1237
    add-int/lit8 v8, v8, 0x1

    .line 1215
    :goto_4
    add-int/lit8 v7, v7, 0x1

    const/4 v2, -0x1

    goto/16 :goto_2

    .line 1239
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"ok\":true,\"q\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"count\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"shown\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"items\":["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1206
    :catchall_0
    move-exception v0

    .line 1207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clipboard \u4e0d\u53ef\u7528: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clipStatsJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 21

    .line 1117
    move-object/from16 v0, p1

    const-string v1, "all"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1

    const-string v2, "true"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v4

    .line 1118
    :goto_1
    const-string v2, "days"

    invoke-static {v0, v2}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xe

    invoke-static {v0, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v2, 0x16e

    invoke-static {v0, v4, v2}, Lswipe/WebServer;->clamp(III)I

    move-result v5

    .line 1121
    :try_start_0
    invoke-static {}, Lswipe/NativeManager;->getClipboardCount()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1124
    nop

    .line 1128
    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v0

    .line 1129
    invoke-virtual {v0}, Ljava/time/LocalDate;->toEpochDay()J

    move-result-wide v7

    .line 1134
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v9, v0, [J

    .line 1135
    nop

    .line 1136
    nop

    .line 1138
    const-wide v10, 0x7fffffffffffffffL

    move v12, v3

    move v13, v12

    :goto_2
    if-ge v12, v6, :cond_8

    .line 1141
    const/16 v3, 0x32

    :try_start_1
    invoke-static {v12, v3}, Lswipe/NativeManager;->clipEngineTimestamps(II)[J

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1144
    nop

    .line 1145
    if-eqz v3, :cond_7

    const-wide/16 v16, 0x0

    array-length v14, v3

    if-nez v14, :cond_2

    .line 1146
    goto :goto_5

    .line 1148
    :cond_2
    array-length v14, v3

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v14, :cond_6

    aget-wide v18, v3, v15

    .line 1149
    cmp-long v20, v18, v16

    if-gtz v20, :cond_3

    goto :goto_4

    .line 1150
    :cond_3
    if-ge v13, v0, :cond_4

    add-int/lit8 v20, v13, 0x1

    aput-wide v18, v9, v13

    move/from16 v13, v20

    .line 1151
    :cond_4
    cmp-long v20, v18, v10

    if-gez v20, :cond_5

    move-wide/from16 v10, v18

    .line 1148
    :cond_5
    :goto_4
    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 1138
    :cond_6
    add-int/lit8 v12, v12, 0x32

    const/4 v3, 0x0

    goto :goto_2

    .line 1145
    :cond_7
    const-wide/16 v16, 0x0

    goto :goto_5

    .line 1142
    :catchall_0
    move-exception v0

    const-wide/16 v16, 0x0

    .line 1143
    goto :goto_5

    .line 1138
    :cond_8
    const-wide/16 v16, 0x0

    .line 1156
    :goto_5
    if-eqz v1, :cond_b

    if-lez v13, :cond_b

    .line 1158
    invoke-static {v10, v11}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object v0

    .line 1159
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0

    .line 1160
    invoke-virtual {v0}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/LocalDate;->toEpochDay()J

    move-result-wide v0

    .line 1161
    sub-long v0, v7, v0

    long-to-int v0, v0

    add-int/2addr v0, v4

    .line 1162
    if-ge v0, v4, :cond_9

    .line 1163
    goto :goto_6

    .line 1162
    :cond_9
    move v4, v0

    .line 1165
    :goto_6
    if-le v4, v2, :cond_a

    .line 1166
    goto :goto_7

    .line 1165
    :cond_a
    move v2, v4

    goto :goto_7

    .line 1170
    :cond_b
    move v2, v5

    :goto_7
    new-array v0, v2, [J

    .line 1171
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    .line 1172
    const/4 v3, 0x0

    :goto_8
    if-ge v3, v13, :cond_d

    .line 1174
    aget-wide v4, v9, v3

    invoke-static {v4, v5}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object v4

    .line 1175
    invoke-virtual {v4, v1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/LocalDate;->toEpochDay()J

    move-result-wide v4

    .line 1176
    sub-long v4, v7, v4

    .line 1177
    cmp-long v10, v4, v16

    if-ltz v10, :cond_c

    int-to-long v10, v2

    cmp-long v10, v4, v10

    if-gez v10, :cond_c

    .line 1178
    add-int/lit8 v10, v2, -0x1

    int-to-long v10, v10

    sub-long/2addr v10, v4

    long-to-int v4, v10

    aget-wide v10, v0, v4

    const-wide/16 v14, 0x1

    add-long/2addr v10, v14

    aput-wide v10, v0, v4

    .line 1172
    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 1181
    :cond_d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1182
    const/4 v4, 0x0

    :goto_9
    if-ge v4, v2, :cond_f

    .line 1184
    add-int/lit8 v5, v2, -0x1

    sub-int/2addr v5, v4

    int-to-long v9, v5

    sub-long v9, v7, v9

    .line 1185
    invoke-static {v9, v10}, Ljava/time/LocalDate;->ofEpochDay(J)Ljava/time/LocalDate;

    move-result-object v5

    .line 1186
    invoke-virtual {v5, v1}, Ljava/time/LocalDate;->atStartOfDay(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/ZonedDateTime;->toEpochSecond()J

    move-result-wide v9

    .line 1187
    if-lez v4, :cond_e

    .line 1188
    const/16 v5, 0x2c

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1190
    :cond_e
    const-string v5, "{\"t\":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, ",\"c\":"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-wide v9, v0, v4

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v9, 0x7d

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1182
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 1192
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":true,\"total\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"days\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"buckets\":["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1122
    :catchall_1
    move-exception v0

    .line 1123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clipboard \u4e0d\u53ef\u7528: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static collectFiles(Ljava/io/File;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 692
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 693
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 694
    const-string v1, ".webtmp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".web_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 697
    :cond_0
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 698
    return-void

    .line 695
    :cond_1
    :goto_0
    return-void

    .line 700
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 701
    if-nez p0, :cond_3

    .line 702
    return-void

    .line 704
    :cond_3
    invoke-static {p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 705
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_4

    aget-object v2, p0, v1

    .line 706
    invoke-static {v2, p1}, Lswipe/WebServer;->collectFiles(Ljava/io/File;Ljava/util/List;)V

    .line 705
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 708
    :cond_4
    return-void
.end method

.method private static commonPrefix(Ljava/util/List;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 712
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 713
    const-string p0, ""

    return-object p0

    .line 715
    :cond_0
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 716
    array-length v2, v1

    .line 717
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 718
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 719
    array-length v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 720
    move v4, v0

    .line 721
    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    aget-object v6, v3, v4

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 722
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 724
    :cond_1
    nop

    .line 725
    move v2, v4

    goto :goto_0

    .line 726
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 727
    nop

    :goto_2
    if-ge v0, v2, :cond_4

    .line 728
    if-lez v0, :cond_3

    .line 729
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 731
    :cond_3
    aget-object v3, v1, v0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 727
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 733
    :cond_4
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private configExport(Ljava/net/Socket;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2075
    invoke-direct {p0}, Lswipe/WebServer;->configFile()Ljava/io/File;

    move-result-object v0

    .line 2076
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 2080
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 2081
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 2082
    nop

    .line 2083
    const-string p1, "swipe_preferences.xml"

    invoke-static {p1}, Lswipe/WebServer;->contentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2082
    const/16 v3, 0xc8

    const-string v4, "text/xml; charset=utf-8"

    const-string v7, "no-store"

    invoke-static/range {v2 .. v8}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 2084
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 2086
    const/16 v0, 0x4000

    :try_start_0
    new-array v0, v0, [B

    .line 2088
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_1

    .line 2089
    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2092
    :cond_1
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 2093
    nop

    .line 2094
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 2095
    return-void

    .line 2092
    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 2093
    throw v0

    .line 2077
    :cond_2
    :goto_1
    const-string v0, "text/plain; charset=utf-8"

    const-string v1, "\u914d\u7f6e\u6587\u4ef6\u4e0d\u5b58\u5728"

    const/16 v2, 0x194

    invoke-direct {p0, p1, v2, v0, v1}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 2078
    return-void
.end method

.method private configFile()Ljava/io/File;
    .locals 4

    .line 1944
    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1945
    return-object v1

    .line 1947
    :cond_0
    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1948
    if-nez v0, :cond_1

    .line 1949
    return-object v1

    .line 1951
    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    const-string v3, "shared_prefs"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "swipe_preferences.xml"

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private configGetJson()Ljava/lang/String;
    .locals 7

    .line 2010
    invoke-direct {p0}, Lswipe/WebServer;->configFile()Ljava/io/File;

    move-result-object v0

    .line 2011
    if-nez v0, :cond_0

    .line 2012
    const-string v0, "\u914d\u7f6e\u63a5\u53e3\u4e0d\u53ef\u7528\uff08\u542f\u52a8\u65f6\u6ca1\u6709 Context\uff09"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2014
    :cond_0
    nop

    .line 2015
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2017
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v2, v1, [B

    .line 2018
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2019
    const/4 v4, 0x0

    move v5, v4

    .line 2021
    :goto_0
    if-ge v5, v1, :cond_2

    .line 2022
    sub-int v6, v1, v5

    :try_start_1
    invoke-virtual {v3, v2, v5, v6}, Ljava/io/FileInputStream;->read([BII)I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2023
    if-gez v6, :cond_1

    .line 2024
    goto :goto_1

    .line 2026
    :cond_1
    add-int/2addr v5, v6

    .line 2027
    goto :goto_0

    .line 2029
    :catchall_0
    move-exception v0

    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 2030
    throw v0

    .line 2029
    :cond_2
    :goto_1
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 2030
    nop

    .line 2031
    new-instance v1, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v4, v5, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 2034
    goto :goto_2

    .line 2032
    :catch_0
    move-exception v0

    .line 2033
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2015
    :cond_3
    const-string v1, ""

    .line 2036
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"ok\":true,\"exists\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"bytes\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"text\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2037
    invoke-static {v1}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2036
    return-object v0
.end method

.method private configSet(Ljava/net/Socket;Ljava/io/InputStream;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2041
    invoke-direct {p0}, Lswipe/WebServer;->configFile()Ljava/io/File;

    move-result-object v0

    .line 2042
    const/16 v1, 0x1f4

    const-string v2, "application/json; charset=utf-8"

    if-nez v0, :cond_0

    .line 2043
    const-string p2, "\u914d\u7f6e\u63a5\u53e3\u4e0d\u53ef\u7528\uff08\u542f\u52a8\u65f6\u6ca1\u6709 Context\uff09"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 2044
    return-void

    .line 2046
    :cond_0
    invoke-static {p2, p3, p4}, Lswipe/WebServer;->readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;

    move-result-object p2

    .line 2047
    if-nez p2, :cond_1

    .line 2048
    const-string p2, "\u5185\u5bb9\u8fc7\u5927"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x19d

    invoke-direct {p0, p1, p3, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 2049
    return-void

    .line 2051
    :cond_1
    invoke-static {p2}, Lswipe/WebServer;->configValidationError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 2052
    if-eqz p3, :cond_2

    .line 2053
    const/16 p2, 0x190

    invoke-static {p3}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, v2, p3}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 2054
    return-void

    .line 2057
    :cond_2
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p3

    .line 2058
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p4

    if-nez p4, :cond_3

    .line 2059
    invoke-virtual {p3}, Ljava/io/File;->mkdirs()Z

    .line 2061
    :cond_3
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2063
    :try_start_1
    const-string p4, "UTF-8"

    invoke-virtual {p2, p4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2065
    :try_start_2
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 2066
    nop

    .line 2070
    nop

    .line 2071
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "{\"ok\":true,\"bytes\":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide p3

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "}"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0xc8

    invoke-direct {p0, p1, p3, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 2072
    return-void

    .line 2065
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V

    .line 2066
    throw p2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 2067
    :catch_0
    move-exception p2

    .line 2068
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u5199\u5165\u5931\u8d25: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 2069
    return-void
.end method

.method private static configValidationError(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 1965
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 1968
    :cond_0
    nop

    .line 1969
    nop

    .line 1971
    :try_start_0
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 1972
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 1973
    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 1974
    nop

    .line 1975
    nop

    .line 1976
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    const/4 v1, 0x0

    move-object v4, v1

    move-object v5, v4

    move v3, v2

    :goto_0
    const/4 v6, 0x1

    if-eq p0, v6, :cond_8

    .line 1977
    const/4 v7, 0x2

    if-ne p0, v7, :cond_4

    .line 1978
    if-nez v3, :cond_2

    .line 1979
    nop

    .line 1980
    const-string p0, "map"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 1981
    const-string p0, "\u6839\u5143\u7d20\u5fc5\u987b\u662f <map>"

    return-object p0

    .line 1980
    :cond_1
    move v3, v6

    .line 1984
    :cond_2
    const-string p0, "name"

    invoke-interface {v0, v1, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1985
    if-nez v5, :cond_3

    move-object v4, v1

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v4, p0

    goto :goto_1

    .line 1986
    :cond_4
    const/4 v7, 0x4

    if-ne p0, v7, :cond_5

    .line 1987
    if-eqz v4, :cond_7

    .line 1988
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1990
    :cond_5
    const/4 v7, 0x3

    if-ne p0, v7, :cond_7

    .line 1991
    if-eqz v5, :cond_6

    const-string p0, "initialized"

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "true"

    .line 1992
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 1993
    move v2, v6

    .line 1995
    :cond_6
    nop

    .line 1996
    move-object v4, v1

    move-object v5, v4

    .line 1976
    :cond_7
    :goto_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2002
    :cond_8
    nop

    .line 2003
    if-nez v2, :cond_9

    .line 2004
    const-string p0, "\u4e0d\u662f\u6709\u6548\u7684\u914d\u7f6e\uff08\u7f3a\u5c11 initialized=true\uff09"

    return-object p0

    .line 2006
    :cond_9
    return-object v1

    .line 1999
    :catch_0
    move-exception p0

    .line 2000
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u914d\u7f6e\u6587\u4ef6\u89e3\u6790\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DBI-Web"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2001
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XML \u8bed\u6cd5\u9519\u8bef\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1966
    :cond_a
    :goto_2
    const-string p0, "\u914d\u7f6e\u5185\u5bb9\u4e3a\u7a7a"

    return-object p0
.end method

.method private static contentDisposition(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2224
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2225
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 2226
    const/16 v3, 0x20

    if-lt v2, v3, :cond_1

    const/16 v3, 0x7e

    if-gt v2, v3, :cond_1

    const/16 v3, 0x22

    if-eq v2, v3, :cond_1

    const/16 v3, 0x5c

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 2229
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2227
    :cond_1
    :goto_1
    const/16 v2, 0x5f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2224
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2232
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Content-Disposition: attachment; filename=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"; filename*=UTF-8\'\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2233
    invoke-static {p0}, Lswipe/WebServer;->urlEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\r\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2232
    return-object p0
.end method

.method private static contentType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1436
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1437
    const-string v0, ".txt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, ".log"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, ".md"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, ".dat"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 1440
    :cond_0
    const-string v0, ".json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "application/json; charset=utf-8"

    if-eqz v0, :cond_1

    .line 1441
    return-object v1

    .line 1443
    :cond_1
    const-string v0, ".xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1444
    const-string p0, "application/xml; charset=utf-8"

    return-object p0

    .line 1446
    :cond_2
    const-string v0, ".html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, ".htm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_2

    .line 1449
    :cond_3
    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1450
    const-string p0, "image/png"

    return-object p0

    .line 1452
    :cond_4
    const-string v0, ".jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, ".jpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto/16 :goto_1

    .line 1455
    :cond_5
    const-string v0, ".gif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1456
    const-string p0, "image/gif"

    return-object p0

    .line 1458
    :cond_6
    const-string v0, ".webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1459
    const-string p0, "image/webp"

    return-object p0

    .line 1461
    :cond_7
    const-string v0, ".svg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1462
    const-string p0, "image/svg+xml"

    return-object p0

    .line 1464
    :cond_8
    const-string v0, ".mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1465
    const-string p0, "video/mp4"

    return-object p0

    .line 1467
    :cond_9
    const-string v0, ".apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1468
    const-string p0, "application/vnd.android.package-archive"

    return-object p0

    .line 1470
    :cond_a
    const-string v0, ".js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, ".mjs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_0

    .line 1473
    :cond_b
    const-string v0, ".css"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1474
    const-string p0, "text/css; charset=utf-8"

    return-object p0

    .line 1476
    :cond_c
    const-string v0, ".woff2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1477
    const-string p0, "font/woff2"

    return-object p0

    .line 1479
    :cond_d
    const-string v0, ".woff"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1480
    const-string p0, "font/woff"

    return-object p0

    .line 1482
    :cond_e
    const-string v0, ".ico"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1483
    const-string p0, "image/x-icon"

    return-object p0

    .line 1485
    :cond_f
    const-string v0, ".map"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    .line 1486
    return-object v1

    .line 1488
    :cond_10
    const-string p0, "application/octet-stream"

    return-object p0

    .line 1471
    :cond_11
    :goto_0
    const-string p0, "text/javascript; charset=utf-8"

    return-object p0

    .line 1453
    :cond_12
    :goto_1
    const-string p0, "image/jpeg"

    return-object p0

    .line 1447
    :cond_13
    :goto_2
    const-string p0, "text/html; charset=utf-8"

    return-object p0

    .line 1438
    :cond_14
    :goto_3
    const-string p0, "text/plain; charset=utf-8"

    return-object p0
.end method

.method private static css()Ljava/lang/String;
    .locals 1

    .line 1590
    const-string v0, "<style>:root{color-scheme:light dark}*{box-sizing:border-box}body{margin:0;background:#f5f6f8;color:#111827;font:15px/1.6 -apple-system,BlinkMacSystemFont,\'Segoe UI\',Roboto,\'PingFang SC\',\'Microsoft YaHei\',sans-serif}.wrap{max-width:720px;margin:0 auto;padding:28px 18px 48px}header{display:flex;align-items:center;gap:10px;margin-bottom:4px}h1{font-size:20px;margin:0;font-weight:650;letter-spacing:.2px}.badge{font-size:11px;font-weight:600;color:#4f46e5;background:#eef2ff;border:1px solid #e0e7ff;border-radius:999px;padding:1px 8px}.sub{color:#6b7280;margin:2px 0 18px}.card{background:#fff;border:1px solid #e5e7eb;border-radius:12px;padding:16px 18px;margin-bottom:14px}.card h2{font-size:14px;margin:0 0 10px;font-weight:600;color:#374151}dl{display:grid;grid-template-columns:96px 1fr;gap:6px 12px;margin:0}dt{color:#6b7280}dd{margin:0;font-variant-numeric:tabular-nums}ul{margin:0;padding-left:18px}li{margin:2px 0}code{background:#f3f4f6;border:1px solid #e5e7eb;border-radius:6px;padding:1px 6px;font-size:13px}.muted{color:#6b7280}.foot{color:#9ca3af;font-size:13px;margin-top:18px}@media(prefers-color-scheme:dark){body{background:#0b0d12;color:#e5e7eb}.card{background:#141821;border-color:#232a36}.card h2{color:#cbd5e1}dt,.sub,.muted{color:#94a3b8}code{background:#1b2130;border-color:#2a3242}.badge{color:#a5b4fc;background:#1e1b4b;border-color:#312e81}}</style>"

    return-object v0
.end method

.method private dictExport(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1335
    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const/16 v1, 0x1f4

    const-string v2, "text/plain; charset=utf-8"

    if-nez v0, :cond_0

    .line 1336
    const-string p2, "\u6587\u4ef6\u63a5\u53e3\u4e0d\u53ef\u7528\uff08\u542f\u52a8\u65f6\u6ca1\u6709 Context\uff09"

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1337
    return-void

    .line 1339
    :cond_0
    const-string v0, "format"

    invoke-static {p2, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1343
    const-string v0, "full"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 1344
    nop

    .line 1345
    nop

    .line 1346
    const/4 p2, 0x1

    const-string v0, "user_dict_full.txt"

    move-object v4, v0

    move-object v7, v2

    goto :goto_0

    .line 1347
    :cond_1
    const-string v0, "raw"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1348
    nop

    .line 1349
    nop

    .line 1350
    const/4 p2, 0x2

    const-string v0, "usr.dat"

    const-string v4, "application/octet-stream"

    move-object v7, v4

    move-object v4, v0

    goto :goto_0

    .line 1352
    :cond_2
    nop

    .line 1353
    nop

    .line 1354
    const-string v0, "user_dict.txt"

    move-object v4, v0

    move-object v7, v2

    move p2, v3

    .line 1356
    :goto_0
    new-instance v12, Ljava/io/File;

    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const-string v5, ".web_dict_export.tmp"

    invoke-direct {v12, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1358
    nop

    .line 1360
    const/4 v5, 0x0

    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1361
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 1362
    const/high16 v0, 0x30000000

    invoke-static {v12, v0}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v5

    .line 1363
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    invoke-static {v0, p2}, Lswipe/NativeManager;->exportUserDictToFd(II)I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1369
    if-eqz v5, :cond_3

    .line 1370
    :try_start_1
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1373
    :cond_3
    :goto_1
    if-gez p2, :cond_4

    .line 1374
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 1375
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bfc\u51fa\u5931\u8d25\uff08"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1376
    return-void

    .line 1378
    :cond_4
    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v8

    .line 1379
    const-wide/32 v0, 0x4000000

    cmp-long p2, v8, v0

    if-lez p2, :cond_5

    .line 1380
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 1381
    const/16 p2, 0x19d

    const-string v0, "\u6587\u4ef6\u8fc7\u5927"

    invoke-direct {p0, p1, p2, v2, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1382
    return-void

    .line 1384
    :cond_5
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    .line 1385
    const-string v10, "no-store"

    invoke-static {v4}, Lswipe/WebServer;->contentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v6, 0xc8

    invoke-static/range {v5 .. v11}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 1386
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v12}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1388
    const/16 p2, 0x4000

    :try_start_2
    new-array p2, p2, [B

    .line 1390
    :goto_2
    invoke-virtual {p1, p2}, Ljava/io/FileInputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_6

    .line 1391
    invoke-virtual {v5, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 1394
    :cond_6
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 1395
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 1396
    nop

    .line 1397
    invoke-virtual {v5}, Ljava/io/OutputStream;->flush()V

    .line 1398
    return-void

    .line 1394
    :catchall_0
    move-exception v0

    move-object p2, v0

    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 1395
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 1396
    throw p2

    .line 1364
    :catchall_1
    move-exception v0

    move-object p2, v0

    .line 1365
    :try_start_3
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 1366
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bfc\u51fa\u5931\u8d25: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1369
    if-eqz v5, :cond_7

    .line 1370
    :try_start_4
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 1367
    :cond_7
    :goto_3
    return-void

    .line 1369
    :catchall_2
    move-exception v0

    move-object p1, v0

    if-eqz v5, :cond_8

    .line 1370
    :try_start_5
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 1372
    :cond_8
    :goto_4
    throw p1
.end method

.method private static dictInfo()[Ljava/lang/String;
    .locals 5

    .line 877
    const-string v0, "0"

    const-string v1, "-1"

    :try_start_0
    invoke-static {}, Lswipe/NativeManager;->getUserDictInfo()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 881
    nop

    .line 882
    if-nez v2, :cond_0

    .line 883
    filled-new-array {v1, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 885
    :cond_0
    const-string v3, "\u0001"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 886
    array-length v3, v2

    const/4 v4, 0x3

    if-ge v3, v4, :cond_1

    .line 887
    filled-new-array {v1, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 889
    :cond_1
    return-object v2

    .line 878
    :catchall_0
    move-exception v2

    .line 879
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getUserDictInfo \u8c03\u7528\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DBI-Web"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    filled-new-array {v1, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private dictInfoJson()Ljava/lang/String;
    .locals 6

    .line 893
    invoke-static {}, Lswipe/WebServer;->dictInfo()[Ljava/lang/String;

    move-result-object v0

    .line 894
    const/4 v1, 0x2

    aget-object v1, v0, v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    .line 895
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"ok\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v2

    :goto_0
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ",\"count\":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v2, v0, v2

    .line 896
    const/4 v5, -0x1

    invoke-static {v2, v5}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"bytes\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v0, v0, v4

    .line 897
    invoke-static {v0, v5}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"state\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 895
    return-object v0
.end method

.method private dictListJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 16

    .line 907
    move-object/from16 v0, p1

    const-string v1, "offset"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 908
    const-string v1, "limit"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x32

    invoke-static {v1, v4}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v4, 0x3e8

    const/4 v11, 0x1

    invoke-static {v1, v11, v4}, Lswipe/WebServer;->clamp(III)I

    move-result v4

    .line 909
    const-string v1, "preview"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v5, 0xc8

    invoke-static {v1, v5}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    const v5, 0x186a0

    invoke-static {v1, v2, v5}, Lswipe/WebServer;->clamp(III)I

    move-result v8

    .line 910
    const-string v1, "q"

    invoke-static {v0, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 911
    const-string v5, "sort"

    invoke-static {v0, v5}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/WebServer;->sortIndex(Ljava/lang/String;)I

    move-result v5

    .line 912
    const-string v6, "order"

    invoke-static {v0, v6}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "desc"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    .line 913
    const-string v7, "days"

    invoke-static {v0, v7}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "all"

    invoke-static {v0, v9}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lswipe/WebServer;->timeFloor(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v9

    .line 917
    nop

    .line 918
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move-object v7, v0

    goto :goto_0

    :cond_0
    move-object v7, v1

    .line 917
    :goto_0
    invoke-static/range {v3 .. v10}, Lswipe/NativeManager;->getUserDictPage(IIIILjava/lang/String;IJ)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 921
    nop

    .line 923
    if-nez v0, :cond_1

    new-array v0, v2, [Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v5, "\u0001"

    const/4 v6, -0x1

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 924
    :goto_1
    array-length v5, v0

    if-lez v5, :cond_2

    aget-object v5, v0, v2

    invoke-static {v5, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    goto :goto_2

    :cond_2
    move v5, v2

    .line 926
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 927
    nop

    .line 928
    move v8, v2

    move v7, v11

    :goto_3
    array-length v9, v0

    if-ge v7, v9, :cond_5

    .line 929
    aget-object v9, v0, v7

    const-string v10, "\u0002"

    const/4 v12, 0x5

    invoke-virtual {v9, v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    .line 930
    array-length v10, v9

    if-ge v10, v12, :cond_3

    .line 931
    move v15, v11

    goto :goto_4

    .line 933
    :cond_3
    if-lez v8, :cond_4

    .line 934
    const/16 v10, 0x2c

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 936
    :cond_4
    const-string v10, "{\"i\":"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    add-int v12, v3, v8

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 937
    const-string v12, ",\"freq\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v12, v9, v2

    const-wide/16 v13, 0x0

    move v15, v11

    invoke-static {v12, v13, v14}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 938
    const-string v11, ",\"seq\":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v11, v9, v15

    invoke-static {v11, v13, v14}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 939
    const-string v11, ",\"ts\":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x2

    aget-object v11, v9, v11

    invoke-static {v11, v13, v14}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 940
    const-string v11, ",\"pinyin\":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x3

    aget-object v11, v9, v11

    invoke-static {v11}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 941
    const-string v11, ",\"word\":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x4

    aget-object v9, v9, v11

    invoke-static {v9}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 942
    const/16 v10, 0x7d

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 943
    add-int/lit8 v8, v8, 0x1

    .line 928
    :goto_4
    add-int/lit8 v7, v7, 0x1

    move v11, v15

    goto/16 :goto_3

    .line 945
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"ok\":true,\"total\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"offset\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"limit\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"q\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 946
    invoke-static {v1}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"items\":["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 945
    return-object v0

    .line 919
    :catchall_0
    move-exception v0

    .line 920
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bcd\u5e93\u4e0d\u53ef\u7528: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private dictStatsJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 975
    const-string v0, "all"

    invoke-static {p1, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const-string v1, "true"

    invoke-static {p1, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 976
    :goto_1
    const-string v1, "days"

    invoke-static {p1, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0xe

    invoke-static {p1, v1}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v1, 0x16e

    invoke-static {p1, v2, v1}, Lswipe/WebServer;->clamp(III)I

    move-result p1

    .line 979
    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v3

    :goto_2
    :try_start_0
    invoke-static {p1, v0}, Lswipe/NativeManager;->getUserDictStats(II)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 982
    nop

    .line 983
    if-nez p1, :cond_3

    new-array p1, v3, [Ljava/lang/String;

    goto :goto_3

    :cond_3
    const-string v0, "\u0001"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 984
    :goto_3
    array-length v0, p1

    if-lez v0, :cond_4

    aget-object v0, p1, v3

    invoke-static {v0, v3}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_4

    :cond_4
    move v0, v3

    .line 985
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 986
    move v4, v2

    :goto_5
    array-length v5, p1

    if-ge v4, v5, :cond_7

    .line 987
    aget-object v5, p1, v4

    const-string v6, "\u0002"

    const/4 v7, 0x2

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 988
    array-length v6, v5

    if-ge v6, v7, :cond_5

    .line 989
    goto :goto_6

    .line 991
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_6

    .line 992
    const/16 v6, 0x2c

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 994
    :cond_6
    const-string v6, "{\"t\":"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, v5, v3

    const-wide/16 v8, 0x0

    invoke-static {v7, v8, v9}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v10

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 995
    const-string v7, ",\"c\":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v5, v5, v2

    invoke-static {v5, v8, v9}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x7d

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 986
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 997
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"ok\":true,\"days\":"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"buckets\":["

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "]}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 980
    :catchall_0
    move-exception p1

    .line 981
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8bcd\u5e93\u4e0d\u53ef\u7528: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static errorJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":false,\"error\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static esc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2399
    if-nez p0, :cond_0

    .line 2400
    const-string p0, ""

    return-object p0

    .line 2402
    :cond_0
    const-string v0, "&"

    const-string v1, "&amp;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "<"

    const-string v1, "&lt;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ">"

    const-string v1, "&gt;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fallbackIndexPage()Ljava/lang/String;
    .locals 7

    .line 1532
    invoke-static {}, Lswipe/WebServer;->dictInfo()[Ljava/lang/String;

    move-result-object v0

    .line 1533
    const/4 v1, 0x2

    aget-object v1, v0, v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    .line 1535
    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    .line 1536
    const-string v5, "\u6b63\u5e38"

    goto :goto_0

    .line 1537
    :cond_0
    if-ne v1, v3, :cond_1

    .line 1538
    const-string v5, "\u672a\u627e\u5230\u8bcd\u5e93\u6587\u4ef6\uff08\u8fd8\u6ca1\u8f93\u5165\u8fc7\u8bcd\uff09"

    goto :goto_0

    .line 1539
    :cond_1
    const/4 v5, -0x2

    if-ne v1, v5, :cond_2

    .line 1540
    const-string v5, "\u8bcd\u5e93\u89e3\u6790\u5931\u8d25"

    goto :goto_0

    .line 1542
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u4e0d\u53ef\u7528\uff08"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\uff09"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1544
    :goto_0
    const-string v6, "\u2014"

    if-ne v1, v4, :cond_3

    aget-object v2, v0, v2

    goto :goto_1

    :cond_3
    move-object v2, v6

    .line 1545
    :goto_1
    if-ne v1, v4, :cond_4

    aget-object v6, v0, v4

    .line 1549
    :cond_4
    :try_start_0
    invoke-static {}, Lswipe/NativeManager;->getClipboardCount()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1552
    goto :goto_2

    .line 1550
    :catchall_0
    move-exception v0

    .line 1551
    nop

    .line 1554
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1555
    const-string v1, "<!doctype html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1556
    const-string v1, "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1557
    const-string v1, "<title>\u8c46\u5305\u8f93\u5165\u6cd5 \u00b7 \u672c\u5730\u7ba1\u7406</title>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lswipe/WebServer;->css()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "</head><body>"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1558
    const-string v1, "<div class=\"wrap\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1559
    const-string v1, "<header><h1>\u8c46\u5305\u8f93\u5165\u6cd5 \u00b7 \u672c\u5730\u7ba1\u7406</h1><span class=\"badge\">P2</span></header>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1560
    const-string v1, "<p class=\"sub\">\u672c\u9875\u9762\u7531\u624b\u673a\u4e0a\u7684\u8f93\u5165\u6cd5\u8fdb\u7a0b\u76f4\u63a5\u63d0\u4f9b\uff0c\u5c40\u57df\u7f51\u4e0e\u672c\u673a\u6d4f\u89c8\u5668\u5747\u53ef\u8bbf\u95ee\u3002</p>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1562
    const-string v1, "<section class=\"card\"><h2>\u7528\u6237\u8bcd\u5e93</h2><dl>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1563
    const-string v1, "<dt>\u72b6\u6001</dt><dd>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v5}, Lswipe/WebServer;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "</dd>"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1564
    const-string v1, "<dt>\u8bcd\u6761\u6570</dt><dd>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Lswipe/WebServer;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1565
    const-string v1, "<dt>\u6587\u4ef6\u5b57\u8282</dt><dd>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v6}, Lswipe/WebServer;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1566
    const-string v1, "</dl></section>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1568
    const-string v2, "<section class=\"card\"><h2>\u526a\u8d34\u677f</h2><dl>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1569
    const-string v2, "<dt>\u6761\u76ee\u6570</dt><dd>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-gez v3, :cond_5

    const-string v3, "\u4e0d\u53ef\u7528"

    goto :goto_3

    :cond_5
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1570
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1572
    const-string v1, "<section class=\"card\"><h2>\u53ea\u8bfb\u63a5\u53e3</h2><ul>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1573
    const-string v1, "<li><code>GET /api/dict/info</code></li>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1574
    const-string v1, "<li><code>GET /api/clip/count</code> \u00b7 <code>/api/clip/list</code> \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1575
    const-string v1, "<code>/api/clip/item</code> \u00b7 <code>/api/clip/search</code></li>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1576
    const-string v1, "<li><code>GET /api/files/list?path=</code> \u00b7 <code>/api/files/download?path=</code></li>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1577
    const-string v1, "</ul><p class=\"muted\">\u90fd\u9700\u5e26 <code>?token=</code>\u3002</p></section>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1579
    const-string v1, "<section class=\"card\"><h2>\u5373\u5c06\u63a5\u5165\uff08P3\uff09</h2><ul>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1580
    const-string v1, "<li>\u524d\u7aef\u9875\u9762\uff1a\u8bcd\u5e93\u8868\u683c / \u526a\u8d34\u677f\u65f6\u95f4\u7ebf / \u6587\u4ef6\u6d4f\u89c8\u5668</li>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1581
    const-string v1, "<li>\u5199\u64cd\u4f5c\uff1a\u7f16\u8f91 / \u5bfc\u5165 / \u5bfc\u51fa / \u4e0a\u4f20 / \u5220\u9664</li>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1582
    const-string v1, "</ul></section>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1584
    const-string v1, "<p class=\"foot\">token: <code>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lswipe/WebServer;->token:Ljava/lang/String;

    invoke-static {v2}, Lswipe/WebServer;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "</code></p>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1585
    const-string v1, "</div></body></html>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1586
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private filesDelete(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 3

    .line 811
    const-string v0, "path"

    invoke-static {p2, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 812
    invoke-direct {p0, p2}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 813
    const/16 v1, 0x190

    const-string v2, "application/json; charset=utf-8"

    if-eqz v0, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 817
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_1

    .line 818
    const-string p2, "\u4e0d\u5b58\u5728"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x194

    invoke-direct {p0, p1, v0, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 819
    return-void

    .line 821
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 822
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    .line 823
    if-eqz p2, :cond_2

    array-length p2, p2

    if-lez p2, :cond_2

    .line 824
    const-string p2, "\u76ee\u5f55\u975e\u7a7a\uff08\u6682\u4e0d\u652f\u6301\u9012\u5f52\u5220\u9664\uff09"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 825
    return-void

    .line 828
    :cond_2
    nop

    .line 829
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-static {}, Lswipe/WebServer;->okJson()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_3
    const-string p2, "\u5220\u9664\u5931\u8d25"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 828
    :goto_0
    const/16 v0, 0xc8

    invoke-direct {p0, p1, v0, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 830
    return-void

    .line 814
    :cond_4
    :goto_1
    const-string p2, "\u8def\u5f84\u975e\u6cd5"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 815
    return-void
.end method

.method private filesListJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 1246
    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 1247
    const-string p1, "\u6587\u4ef6\u63a5\u53e3\u4e0d\u53ef\u7528\uff08\u542f\u52a8\u65f6\u6ca1\u6709 Context\uff09"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1249
    :cond_0
    const-string v0, "path"

    invoke-static {p1, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1250
    invoke-direct {p0, p1}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 1251
    if-nez p1, :cond_1

    .line 1252
    const-string p1, "\u8def\u5f84\u8d8a\u754c\u6216\u975e\u6cd5"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1254
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1255
    const-string p1, "\u8def\u5f84\u4e0d\u5b58\u5728"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1257
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1258
    const-string p1, "\u4e0d\u662f\u76ee\u5f55"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1260
    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1261
    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 1262
    new-array v0, v1, [Ljava/io/File;

    .line 1264
    :cond_4
    new-instance v2, Lswipe/WebServer$3;

    invoke-direct {v2, p0}, Lswipe/WebServer$3;-><init>(Lswipe/WebServer;)V

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 1276
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1277
    const-string v3, "{\"ok\":true,\"path\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0, p1}, Lswipe/WebServer;->relPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1278
    const-string v3, ",\"root\":"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v3, p0, Lswipe/WebServer;->filesRoot:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1279
    const-string v3, ",\"entries\":["

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1280
    nop

    :goto_0
    array-length p1, v0

    if-ge v1, p1, :cond_7

    .line 1281
    aget-object p1, v0, v1

    .line 1282
    if-lez v1, :cond_5

    .line 1283
    const/16 v3, 0x2c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1285
    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    .line 1286
    const-string v4, "{\"name\":"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1287
    const-string v5, ",\"dir\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1288
    const-string v5, ",\"size\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_6

    const-wide/16 v5, 0x0

    goto :goto_1

    :cond_6
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    :goto_1
    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1289
    const-string v4, ",\"mtime\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1290
    const-string v4, ",\"path\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0, p1}, Lswipe/WebServer;->relPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1291
    const/16 v3, 0x7d

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1280
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1293
    :cond_7
    const-string p1, "]}"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1294
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private filesMkdir(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 3

    .line 858
    const-string v0, "path"

    invoke-static {p2, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 859
    invoke-direct {p0, p2}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 860
    const/16 v1, 0x190

    const-string v2, "application/json; charset=utf-8"

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 864
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 865
    const-string p2, "\u5df2\u5b58\u5728"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 866
    return-void

    .line 868
    :cond_1
    nop

    .line 869
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {}, Lswipe/WebServer;->okJson()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_2
    const-string p2, "\u521b\u5efa\u5931\u8d25"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 868
    :goto_0
    const/16 v0, 0xc8

    invoke-direct {p0, p1, v0, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 870
    return-void

    .line 861
    :cond_3
    :goto_1
    const-string p2, "\u8def\u5f84\u975e\u6cd5"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 862
    return-void
.end method

.method private filesRename(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 5

    .line 833
    const-string v0, "from"

    invoke-static {p2, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 834
    const-string v1, "to"

    invoke-static {p2, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 835
    invoke-direct {p0, v0}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 836
    invoke-direct {p0, p2}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 837
    const/16 v3, 0x190

    const-string v4, "application/json; charset=utf-8"

    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 841
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_1

    .line 842
    const-string p2, "\u6e90\u4e0d\u5b58\u5728"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x194

    invoke-direct {p0, p1, v0, v4, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 843
    return-void

    .line 845
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 846
    const-string p2, "\u76ee\u6807\u5df2\u5b58\u5728"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v3, v4, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 847
    return-void

    .line 849
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    .line 850
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    .line 851
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 853
    :cond_3
    nop

    .line 854
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-static {}, Lswipe/WebServer;->okJson()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_4
    const-string p2, "\u91cd\u547d\u540d\u5931\u8d25"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 853
    :goto_0
    const/16 v0, 0xc8

    invoke-direct {p0, p1, v0, v4, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 855
    return-void

    .line 838
    :cond_5
    :goto_1
    const-string p2, "\u8def\u5f84\u975e\u6cd5"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v3, v4, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 839
    return-void
.end method

.method private filesZip(Ljava/net/Socket;Ljava/io/InputStream;J)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 603
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const/16 v3, 0x1f4

    const-string v4, "application/json; charset=utf-8"

    if-nez v0, :cond_0

    .line 604
    const-string v0, "\u6587\u4ef6\u63a5\u53e3\u4e0d\u53ef\u7528"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v4, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 605
    return-void

    .line 607
    :cond_0
    invoke-static/range {p2 .. p4}, Lswipe/WebServer;->readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;

    move-result-object v0

    .line 608
    const/16 v5, 0x19d

    if-nez v0, :cond_1

    .line 609
    const-string v0, "\u8bf7\u6c42\u8fc7\u5927"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v5, v4, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 610
    return-void

    .line 613
    :cond_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 614
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 615
    nop

    .line 616
    const-string v8, "\n"

    invoke-virtual {v0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v8, v0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    move v12, v9

    :goto_0
    if-ge v12, v8, :cond_6

    aget-object v13, v0, v12

    .line 617
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 618
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_2

    .line 619
    goto :goto_3

    .line 621
    :cond_2
    invoke-direct {v1, v13}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object v13

    .line 622
    if-eqz v13, :cond_5

    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v14

    if-nez v14, :cond_3

    .line 623
    goto :goto_3

    .line 625
    :cond_3
    invoke-virtual {v13}, Ljava/io/File;->isDirectory()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    goto :goto_1

    :cond_4
    invoke-static {v13}, Lswipe/WebServer;->parentPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v14

    :goto_1
    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 626
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v14

    .line 627
    invoke-static {v13, v6}, Lswipe/WebServer;->collectFiles(Ljava/io/File;Ljava/util/List;)V

    .line 628
    nop

    :goto_2
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v13

    if-ge v14, v13, :cond_5

    .line 629
    invoke-interface {v6, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/io/File;

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v15

    add-long/2addr v10, v15

    .line 628
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 616
    :cond_5
    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 632
    :cond_6
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 633
    const-string v0, "\u6ca1\u6709\u53ef\u6253\u5305\u7684\u6587\u4ef6"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x190

    invoke-direct {v1, v2, v3, v4, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 634
    return-void

    .line 636
    :cond_7
    const-wide/32 v12, 0x4000000

    cmp-long v0, v10, v12

    if-lez v0, :cond_8

    .line 637
    const-string v0, "\u6240\u9009\u5185\u5bb9\u8fc7\u5927\uff08>64MB\uff09"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v5, v4, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 638
    return-void

    .line 640
    :cond_8
    invoke-static {v7}, Lswipe/WebServer;->commonPrefix(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 641
    new-instance v5, Ljava/io/File;

    iget-object v7, v1, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const-string v8, ".web_zip.tmp"

    invoke-direct {v5, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 642
    nop

    .line 644
    const/4 v7, 0x0

    :try_start_0
    new-instance v8, Ljava/util/zip/ZipOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v8, v10}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 645
    const/16 v7, 0x4000

    :try_start_1
    new-array v10, v7, [B

    .line 646
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/File;

    .line 647
    new-instance v12, Ljava/util/zip/ZipEntry;

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lswipe/WebServer;->relEntryName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 648
    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 651
    :goto_5
    :try_start_2
    invoke-virtual {v12, v10}, Ljava/io/FileInputStream;->read([B)I

    move-result v11

    if-lez v11, :cond_9

    .line 652
    invoke-virtual {v8, v10, v9, v11}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    .line 655
    :cond_9
    :try_start_3
    invoke-virtual {v12}, Ljava/io/FileInputStream;->close()V

    .line 656
    nop

    .line 657
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 658
    goto :goto_4

    .line 655
    :catchall_0
    move-exception v0

    invoke-virtual {v12}, Ljava/io/FileInputStream;->close()V

    .line 656
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 664
    :cond_a
    nop

    .line 665
    :try_start_4
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    .line 668
    :goto_6
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v13

    .line 669
    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v10

    .line 670
    const-string v0, "files.zip"

    invoke-static {v0}, Lswipe/WebServer;->contentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const/16 v11, 0xc8

    const-string v12, "application/zip"

    const-string v15, "no-store"

    invoke-static/range {v10 .. v16}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 671
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 673
    :try_start_5
    new-array v0, v7, [B

    .line 675
    :goto_7
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_b

    .line 676
    invoke-virtual {v10, v0, v9, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_7

    .line 679
    :cond_b
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 680
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 681
    nop

    .line 682
    invoke-virtual {v10}, Ljava/io/OutputStream;->flush()V

    .line 683
    return-void

    .line 679
    :catchall_1
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 680
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 681
    throw v0

    .line 659
    :catchall_2
    move-exception v0

    move-object v7, v8

    goto :goto_8

    :catchall_3
    move-exception v0

    .line 660
    :goto_8
    :try_start_6
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 661
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u6253\u5305\u5931\u8d25: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v4, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 664
    if-eqz v7, :cond_c

    .line 665
    :try_start_7
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_9

    :catch_1
    move-exception v0

    .line 662
    :cond_c
    :goto_9
    return-void

    .line 664
    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz v7, :cond_d

    .line 665
    :try_start_8
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_a

    :catch_2
    move-exception v0

    .line 667
    :cond_d
    :goto_a
    throw v2
.end method

.method private static findLanIpv4s()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2164
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    .line 2165
    if-eqz v1, :cond_4

    .line 2166
    invoke-static {v1}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;

    .line 2167
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2168
    goto :goto_0

    .line 2170
    :cond_1
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/InetAddress;

    .line 2171
    instance-of v4, v3, Ljava/net/Inet4Address;

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v4

    if-nez v4, :cond_2

    .line 2172
    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2174
    :cond_2
    goto :goto_1

    .line 2175
    :cond_3
    goto :goto_0

    .line 2179
    :cond_4
    goto :goto_2

    .line 2177
    :catch_0
    move-exception v1

    .line 2178
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u679a\u4e3e\u7f51\u5361\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DBI-Web"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2180
    :goto_2
    return-object v0
.end method

.method public static declared-synchronized getLanUrl()Ljava/lang/String;
    .locals 5

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 165
    :try_start_0
    sget-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 166
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-boolean v3, v1, Lswipe/WebServer;->running:Z

    if-nez v3, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    invoke-static {}, Lswipe/WebServer;->findLanIpv4s()Ljava/util/List;

    move-result-object v3

    .line 170
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    .line 171
    monitor-exit v0

    return-object v2

    .line 173
    :cond_1
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lswipe/WebServer;->port:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/?token="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v1, v1, Lswipe/WebServer;->token:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 167
    :cond_2
    :goto_0
    monitor-exit v0

    return-object v2

    .line 164
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getLoopbackUrl()Ljava/lang/String;
    .locals 4

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 178
    :try_start_0
    sget-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 179
    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lswipe/WebServer;->running:Z

    if-nez v2, :cond_0

    goto :goto_0

    .line 182
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://127.0.0.1:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lswipe/WebServer;->port:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/?token="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v1, v1, Lswipe/WebServer;->token:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 180
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 177
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getPort()I
    .locals 3

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 159
    :try_start_0
    sget-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 160
    if-eqz v1, :cond_0

    iget-boolean v2, v1, Lswipe/WebServer;->running:Z

    if-eqz v2, :cond_0

    iget v1, v1, Lswipe/WebServer;->port:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    monitor-exit v0

    return v1

    .line 158
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getPrimaryUrl()Ljava/lang/String;
    .locals 2

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 187
    :try_start_0
    invoke-static {}, Lswipe/WebServer;->getLanUrl()Ljava/lang/String;

    move-result-object v1

    .line 188
    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lswipe/WebServer;->getLoopbackUrl()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object v1

    .line 186
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getToken()Ljava/lang/String;
    .locals 3

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 153
    :try_start_0
    sget-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 154
    if-eqz v1, :cond_0

    iget-boolean v2, v1, Lswipe/WebServer;->running:Z

    if-eqz v2, :cond_0

    iget-object v1, v1, Lswipe/WebServer;->token:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return-object v1

    .line 152
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private handle(Ljava/net/Socket;)V
    .locals 17

    .line 296
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/16 v0, 0x4e20

    :try_start_0
    invoke-virtual {v2, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 297
    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 298
    invoke-static {v3}, Lswipe/WebServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 299
    if-nez v0, :cond_0

    .line 347
    :try_start_1
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 349
    goto :goto_0

    .line 348
    :catch_0
    move-exception v0

    .line 300
    :goto_0
    return-void

    .line 302
    :cond_0
    nop

    .line 303
    :try_start_2
    const-string v4, "/"

    .line 304
    const/16 v5, 0x20

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 305
    const-string v7, ""

    const/4 v8, 0x0

    if-lez v6, :cond_2

    .line 306
    :try_start_3
    invoke-virtual {v0, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 307
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 308
    if-lez v5, :cond_1

    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 309
    :cond_1
    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object/from16 v16, v4

    move-object v4, v0

    move-object/from16 v0, v16

    goto :goto_2

    .line 305
    :cond_2
    move-object v0, v7

    .line 312
    :goto_2
    const-wide/16 v5, 0x0

    move-wide v9, v5

    .line 314
    :goto_3
    invoke-static {v3}, Lswipe/WebServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_4

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_4

    .line 315
    const/16 v12, 0x3a

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 316
    if-lez v12, :cond_3

    const-string v13, "content-length"

    .line 317
    invoke-virtual {v11, v8, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    .line 316
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 318
    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v5, v6}, Lswipe/WebServer;->parseLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 320
    :cond_3
    goto :goto_3

    .line 322
    :cond_4
    nop

    .line 323
    nop

    .line 324
    const/16 v5, 0x3f

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 325
    if-ltz v5, :cond_5

    .line 326
    invoke-virtual {v4, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 327
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    move-object v4, v6

    move-object v5, v7

    goto :goto_4

    .line 325
    :cond_5
    move-object v5, v7

    .line 331
    :goto_4
    const-string v6, "/api/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v6, v1, Lswipe/WebServer;->token:Ljava/lang/String;

    const-string v7, "token"

    invoke-static {v5, v7}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 332
    const-string v0, "text/html; charset=utf-8"

    invoke-direct {v1}, Lswipe/WebServer;->unauthorizedPage()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x191

    invoke-direct {v1, v2, v4, v0, v3}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 347
    :try_start_4
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 349
    goto :goto_5

    .line 348
    :catch_1
    move-exception v0

    .line 333
    :goto_5
    return-void

    .line 336
    :cond_6
    :try_start_5
    const-string v6, "GET"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 337
    invoke-direct {v1, v2, v4, v5}, Lswipe/WebServer;->handleGet(Ljava/net/Socket;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 338
    :cond_7
    const-string v6, "POST"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 339
    move-wide v6, v9

    invoke-direct/range {v1 .. v7}, Lswipe/WebServer;->handlePost(Ljava/net/Socket;Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_6

    .line 341
    :cond_8
    const-string v0, "text/plain; charset=utf-8"

    const-string v3, "Method Not Allowed"

    const/16 v4, 0x195

    invoke-direct {v1, v2, v4, v0, v3}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_6

    .line 346
    :catchall_0
    move-exception v0

    move-object v3, v0

    goto :goto_8

    .line 343
    :catch_2
    move-exception v0

    .line 344
    :try_start_6
    const-string v3, "DBI-Web"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5904\u7406\u8bf7\u6c42\u51fa\u9519: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 347
    :goto_6
    :try_start_7
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    .line 349
    goto :goto_7

    .line 348
    :catch_3
    move-exception v0

    .line 350
    nop

    .line 351
    :goto_7
    return-void

    .line 347
    :goto_8
    :try_start_8
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    .line 349
    goto :goto_9

    .line 348
    :catch_4
    move-exception v0

    .line 350
    :goto_9
    throw v3
.end method

.method private handleGet(Ljava/net/Socket;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 354
    const-string v0, "/api/ping"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "application/json; charset=utf-8"

    const/16 v2, 0xc8

    if-eqz v0, :cond_0

    .line 355
    const-string p2, "{\"ok\":true,\"service\":\"doubao-ime-web\",\"phase\":\"P5\"}"

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 357
    :cond_0
    const-string v0, "/api/dict/info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 358
    invoke-direct {p0}, Lswipe/WebServer;->dictInfoJson()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 359
    :cond_1
    const-string v0, "/api/dict/list"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 360
    invoke-direct {p0, p3}, Lswipe/WebServer;->dictListJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 361
    :cond_2
    const-string v0, "/api/dict/stats"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 362
    invoke-direct {p0, p3}, Lswipe/WebServer;->dictStatsJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 363
    :cond_3
    const-string v0, "/api/dict/export"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 364
    invoke-direct {p0, p1, p3}, Lswipe/WebServer;->dictExport(Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 365
    :cond_4
    const-string v0, "/api/clip/count"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 366
    invoke-direct {p0}, Lswipe/WebServer;->clipCountJson()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 367
    :cond_5
    const-string v0, "/api/clip/list"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 368
    invoke-direct {p0, p3}, Lswipe/WebServer;->clipListJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 369
    :cond_6
    const-string v0, "/api/clip/item"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 370
    invoke-direct {p0, p3}, Lswipe/WebServer;->clipItemJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 371
    :cond_7
    const-string v0, "/api/clip/search"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 372
    invoke-direct {p0, p3}, Lswipe/WebServer;->clipSearchJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 373
    :cond_8
    const-string v0, "/api/clip/stats"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 374
    invoke-direct {p0, p3}, Lswipe/WebServer;->clipStatsJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 375
    :cond_9
    const-string v0, "/api/files/list"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 376
    invoke-direct {p0, p3}, Lswipe/WebServer;->filesListJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 377
    :cond_a
    const-string v0, "/api/files/download"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 378
    invoke-direct {p0, p1, p3}, Lswipe/WebServer;->serveDownload(Ljava/net/Socket;Ljava/lang/String;)V

    goto :goto_0

    .line 379
    :cond_b
    const-string p3, "/api/phrase/list"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_c

    .line 380
    invoke-direct {p0}, Lswipe/WebServer;->phraseListJson()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 381
    :cond_c
    const-string p3, "/api/clip/export"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_d

    .line 382
    invoke-direct {p0, p1}, Lswipe/WebServer;->clipExport(Ljava/net/Socket;)V

    goto :goto_0

    .line 383
    :cond_d
    const-string p3, "/api/phrase/export"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e

    .line 384
    invoke-direct {p0, p1}, Lswipe/WebServer;->phraseExport(Ljava/net/Socket;)V

    goto :goto_0

    .line 385
    :cond_e
    const-string p3, "/api/config"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_f

    .line 386
    invoke-direct {p0}, Lswipe/WebServer;->configGetJson()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, v1, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 387
    :cond_f
    const-string p3, "/api/config/export"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_10

    .line 388
    invoke-direct {p0, p1}, Lswipe/WebServer;->configExport(Ljava/net/Socket;)V

    goto :goto_0

    .line 390
    :cond_10
    invoke-direct {p0, p1, p2}, Lswipe/WebServer;->serveStatic(Ljava/net/Socket;Ljava/lang/String;)V

    .line 392
    :goto_0
    return-void
.end method

.method private handlePost(Ljava/net/Socket;Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 14

    .line 399
    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move-wide/from16 v4, p5

    const-string v7, "application/json; charset=utf-8"

    const/16 v8, 0x1f4

    :try_start_0
    const-string v1, "/api/clip/add"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0x190

    const-string v6, "\u5185\u5bb9\u8fc7\u5927"

    const/16 v9, 0x19d

    const/16 v10, 0xc8

    if-eqz v1, :cond_3

    .line 400
    :try_start_1
    invoke-static {v3, v4, v5}, Lswipe/WebServer;->readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;

    move-result-object v0

    .line 401
    if-nez v0, :cond_0

    invoke-static {v6}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v9, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 402
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "\u5185\u5bb9\u4e3a\u7a7a"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v2, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 403
    :cond_1
    invoke-static {v0}, Lswipe/NativeManager;->addClipboardText(Ljava/lang/String;)I

    move-result v0

    .line 404
    if-nez v0, :cond_2

    invoke-static {}, Lswipe/WebServer;->okJson()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, "\u6dfb\u52a0\u5931\u8d25"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 405
    goto/16 :goto_4

    :cond_3
    const-string v1, "/api/clip/delete"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 406
    invoke-static {v3, v4, v5}, Lswipe/WebServer;->readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;

    move-result-object v0

    .line 407
    if-nez v0, :cond_4

    invoke-static {v6}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v9, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 408
    :cond_4
    invoke-static {v0}, Lswipe/NativeManager;->removeClipboardText(Ljava/lang/String;)I

    move-result v0

    .line 409
    if-nez v0, :cond_5

    invoke-static {}, Lswipe/WebServer;->okJson()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_5
    const-string v0, "\u5220\u9664\u5931\u8d25"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 410
    goto/16 :goto_4

    :cond_6
    const-string v1, "/api/clip/delete_ids"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v11, "}"

    if-eqz v1, :cond_9

    .line 413
    :try_start_2
    invoke-static {v3, v4, v5}, Lswipe/WebServer;->readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;

    move-result-object v0

    .line 414
    if-nez v0, :cond_7

    invoke-static {v6}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v9, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    .line 418
    :cond_7
    :try_start_3
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 419
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 420
    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_8

    .line 421
    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 423
    :cond_8
    invoke-static {v0}, Lswipe/NativeManager;->removeClipboardEntriesById(Ljava/util/List;)I

    move-result v1

    .line 424
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sub-int/2addr v0, v1

    .line 428
    nop

    .line 429
    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"ok\":true,\"deleted\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"failed\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 431
    goto/16 :goto_4

    .line 425
    :catchall_0
    move-exception v0

    .line 426
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "id \u5217\u8868\u65e0\u6548: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v2, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 427
    return-void

    .line 431
    :cond_9
    const-string v1, "/api/files/upload"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 432
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lswipe/WebServer;->serveUpload(Ljava/net/Socket;Ljava/io/InputStream;JLjava/lang/String;)V

    goto/16 :goto_4

    .line 433
    :cond_a
    move-object/from16 v6, p4

    move-wide v12, v4

    move-object v4, v3

    const-string v5, "/api/files/zip"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 434
    invoke-direct {p0, p1, v4, v12, v13}, Lswipe/WebServer;->filesZip(Ljava/net/Socket;Ljava/io/InputStream;J)V

    goto/16 :goto_4

    .line 435
    :cond_b
    const-string v5, "/api/files/delete"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 436
    invoke-direct {p0, p1, v6}, Lswipe/WebServer;->filesDelete(Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 437
    :cond_c
    const-string v5, "/api/files/rename"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 438
    invoke-direct {p0, p1, v6}, Lswipe/WebServer;->filesRename(Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 439
    :cond_d
    const-string v5, "/api/files/mkdir"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 440
    invoke-direct {p0, p1, v6}, Lswipe/WebServer;->filesMkdir(Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 441
    :cond_e
    const-string v5, "/api/dict/import"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 442
    move-object v1, p0

    move-object v2, p1

    move-object v3, v4

    move-wide v4, v12

    invoke-direct/range {v1 .. v6}, Lswipe/WebServer;->serveDictImport(Ljava/net/Socket;Ljava/io/InputStream;JLjava/lang/String;)V

    goto/16 :goto_4

    .line 443
    :cond_f
    const-string v5, "/api/dict/delete"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 444
    const-string v0, "word"

    invoke-static {v6, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 445
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_10

    const-string v0, "word \u5fc5\u586b"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v2, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    .line 448
    :cond_10
    :try_start_5
    invoke-static {v0}, Lswipe/NativeManager;->deleteUserDictEntry(Ljava/lang/String;)I

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 452
    nop

    .line 453
    if-gez v0, :cond_11

    :try_start_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5220\u9664\u5931\u8d25\uff08"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 454
    :cond_11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"ok\":true,\"removed\":"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 455
    goto/16 :goto_4

    .line 449
    :catchall_1
    move-exception v0

    .line 450
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8bcd\u5e93\u4e0d\u53ef\u7528: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v8, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 451
    return-void

    .line 455
    :cond_12
    const-string v2, "/api/phrase/add"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 456
    invoke-direct {p0, v6}, Lswipe/WebServer;->phraseAddJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 457
    :cond_13
    const-string v2, "/api/phrase/delete"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 458
    invoke-direct {p0, v6}, Lswipe/WebServer;->phraseDeleteJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 459
    :cond_14
    const-string v2, "/api/phrase/update"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 460
    invoke-direct {p0, v6}, Lswipe/WebServer;->phraseUpdateJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 461
    :cond_15
    const-string v2, "/api/phrase/reorder"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 462
    invoke-static {v4, v12, v13}, Lswipe/WebServer;->readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;

    move-result-object v0

    .line 463
    if-nez v0, :cond_16

    const-string v0, "body \u8fc7\u5927"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v9, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 464
    :cond_16
    invoke-direct {p0, v0}, Lswipe/WebServer;->phraseReorderJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 465
    goto/16 :goto_4

    :cond_17
    const-string v2, "/api/clip/import"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 466
    invoke-direct {p0, p1, v4, v12, v13}, Lswipe/WebServer;->clipImport(Ljava/net/Socket;Ljava/io/InputStream;J)V

    goto/16 :goto_4

    .line 467
    :cond_18
    const-string v2, "/api/phrase/import"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 468
    invoke-direct {p0, p1, v4, v12, v13}, Lswipe/WebServer;->phraseImport(Ljava/net/Socket;Ljava/io/InputStream;J)V

    goto/16 :goto_4

    .line 469
    :cond_19
    const-string v2, "/api/config"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 470
    invoke-direct {p0, p1, v4, v12, v13}, Lswipe/WebServer;->configSet(Ljava/net/Socket;Ljava/io/InputStream;J)V

    goto :goto_4

    .line 471
    :cond_1a
    const-string v2, "/api/clip/move"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 472
    const-string v0, "from"

    invoke-static {v6, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, -0x1

    invoke-static {v0, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 473
    const-string v4, "to"

    invoke-static {v6, v4}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 476
    :try_start_7
    invoke-static {v0, v2}, Lswipe/NativeManager;->moveClipboardEntry(II)I

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 480
    nop

    .line 481
    if-nez v0, :cond_1b

    :try_start_8
    invoke-static {}, Lswipe/WebServer;->okJson()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_1b
    const-string v0, "\u79fb\u52a8\u5931\u8d25"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 482
    goto :goto_4

    .line 477
    :catchall_2
    move-exception v0

    .line 478
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u526a\u8d34\u677f\u4e0d\u53ef\u7528: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v8, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 479
    return-void

    .line 482
    :cond_1c
    const-string v2, "/api/restart"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 483
    const-string v0, "{\"ok\":true,\"restarting\":true}"

    invoke-direct {p0, p1, v10, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 484
    invoke-direct {p0}, Lswipe/WebServer;->scheduleRestart()V

    goto :goto_4

    .line 486
    :cond_1d
    const-string v0, "text/plain; charset=utf-8"

    const-string v2, "Not Found"

    const/16 v4, 0x194

    invoke-direct {p0, p1, v4, v0, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 491
    :goto_4
    goto :goto_5

    .line 488
    :catch_0
    move-exception v0

    .line 489
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "POST \u5904\u7406\u51fa\u9519: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "DBI-Web"

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v8, v7, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 492
    :goto_5
    return-void
.end method

.method public static declared-synchronized isRunning()Z
    .locals 2

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 147
    :try_start_0
    sget-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 148
    if-eqz v1, :cond_0

    iget-boolean v1, v1, Lswipe/WebServer;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    .line 146
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static jsonStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 2335
    if-nez p0, :cond_0

    .line 2336
    const-string p0, "null"

    return-object p0

    .line 2338
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2339
    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2340
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2341
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 2342
    sparse-switch v3, :sswitch_data_0

    .line 2351
    const/16 v4, 0x20

    if-ge v3, v4, :cond_1

    .line 2352
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "\\u%04x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2344
    :sswitch_0
    const-string v3, "\\\\"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2343
    :sswitch_1
    const-string v3, "\\\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2346
    :sswitch_2
    const-string v3, "\\r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2349
    :sswitch_3
    const-string v3, "\\f"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2345
    :sswitch_4
    const-string v3, "\\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2347
    :sswitch_5
    const-string v3, "\\t"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2348
    :sswitch_6
    const-string v3, "\\b"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2354
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2340
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2358
    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2359
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_6
        0x9 -> :sswitch_5
        0xa -> :sswitch_4
        0xc -> :sswitch_3
        0xd -> :sswitch_2
        0x22 -> :sswitch_1
        0x5c -> :sswitch_0
    .end sparse-switch
.end method

.method private logEndpoints()V
    .locals 6

    .line 2153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u670d\u52a1\u5df2\u542f\u52a8 port="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lswipe/WebServer;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " token="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lswipe/WebServer;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DBI-Web"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u672c\u673a: http://127.0.0.1:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lswipe/WebServer;->port:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/?token="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lswipe/WebServer;->token:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2155
    invoke-static {}, Lswipe/WebServer;->findLanIpv4s()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2156
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5c40\u57df\u7f51: http://"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lswipe/WebServer;->port:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lswipe/WebServer;->token:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2157
    goto :goto_0

    .line 2158
    :cond_0
    return-void
.end method

.method private static newToken()Ljava/lang/String;
    .locals 7

    .line 2363
    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 2364
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 2365
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2366
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    aget-byte v4, v1, v3

    .line 2367
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "%02x"

    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2366
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2369
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static okJson()Ljava/lang/String;
    .locals 1

    .line 2274
    const-string v0, "{\"ok\":true}"

    return-object v0
.end method

.method private static param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2279
    const-string v0, ""

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 2282
    :cond_0
    const-string v1, "&"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 2283
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 2284
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 2285
    if-lez v5, :cond_1

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 2286
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2283
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2289
    :cond_2
    return-object v0

    .line 2280
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static parentPath(Ljava/io/File;)Ljava/lang/String;
    .locals 1

    .line 686
    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    .line 687
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 2374
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 2375
    :catch_0
    move-exception p0

    .line 2376
    return p1
.end method

.method private static parseLong(Ljava/lang/String;J)J
    .locals 0

    .line 2382
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    .line 2383
    :catch_0
    move-exception p0

    .line 2384
    return-wide p1
.end method

.method private phraseAddJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1664
    const-string v0, "phrase"

    invoke-static {p1, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1665
    const-string v1, "input"

    invoke-static {p1, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1666
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1667
    const-string p1, "phrase \u5fc5\u586b"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1670
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    .line 1671
    if-nez v1, :cond_1

    .line 1672
    const-string p1, "\u5e38\u7528\u8bed\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1674
    :cond_1
    invoke-virtual {v1, p1, v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->insertCommonPhrase(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1675
    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->saveCommonPhraseToDict()I

    .line 1676
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":true,\"status\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1677
    :catchall_0
    move-exception p1

    .line 1678
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6dfb\u52a0\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private phraseArrayJson()Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1912
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    .line 1913
    if-eqz v0, :cond_5

    .line 1916
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCommonPhraseCount()I

    move-result v1

    .line 1917
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1918
    nop

    .line 1919
    const/4 v3, 0x1

    move v4, v3

    move v5, v4

    :goto_0
    if-gt v4, v1, :cond_4

    .line 1920
    invoke-virtual {v0, v4, v3}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCommonPhraseItem(II)Ljava/lang/String;

    move-result-object v6

    .line 1921
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1922
    goto :goto_1

    .line 1924
    :cond_0
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1925
    const-string v6, "phrase"

    const-string v8, ""

    invoke-virtual {v7, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1926
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 1927
    goto :goto_1

    .line 1929
    :cond_1
    if-nez v5, :cond_2

    .line 1930
    const/16 v5, 0x2c

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1932
    :cond_2
    nop

    .line 1933
    const-string v5, "{\"phrase\":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v6}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1934
    const-string v6, ",\"input\":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "input"

    invoke-virtual {v7, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x7d

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    .line 1919
    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1936
    :cond_4
    const/16 v0, 0x5d

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1937
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1914
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u5e38\u7528\u8bed\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private phraseDeleteJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1683
    const-string v0, "phrase"

    invoke-static {p1, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1684
    const-string v1, "input"

    invoke-static {p1, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1685
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1686
    const-string p1, "phrase \u5fc5\u586b"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1689
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    .line 1690
    if-nez v1, :cond_1

    .line 1691
    const-string p1, "\u5e38\u7528\u8bed\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1693
    :cond_1
    invoke-virtual {v1, p1, v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->deleteCommonPhrase(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1694
    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->saveCommonPhraseToDict()I

    .line 1695
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":true,\"status\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1696
    :catchall_0
    move-exception p1

    .line 1697
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5220\u9664\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private phraseExport(Ljava/net/Socket;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1865
    :try_start_0
    invoke-direct {p0}, Lswipe/WebServer;->phraseArrayJson()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1869
    nop

    .line 1870
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 1871
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 1872
    array-length p1, v0

    int-to-long v4, p1

    .line 1873
    const-string p1, "phrases.json"

    invoke-static {p1}, Lswipe/WebServer;->contentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1872
    const/16 v2, 0xc8

    const-string v3, "application/json; charset=utf-8"

    const-string v6, "no-store"

    invoke-static/range {v1 .. v7}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 1874
    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 1875
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 1876
    return-void

    .line 1866
    :catchall_0
    move-exception v0

    .line 1867
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u51fa\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1f4

    const-string v2, "application/json; charset=utf-8"

    invoke-direct {p0, p1, v1, v2, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1868
    return-void
.end method

.method private phraseImport(Ljava/net/Socket;Ljava/io/InputStream;J)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1880
    const-string v0, ""

    invoke-static {p2, p3, p4}, Lswipe/WebServer;->readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;

    move-result-object p2

    .line 1881
    const-string p3, "application/json; charset=utf-8"

    if-nez p2, :cond_0

    .line 1882
    const-string p2, "\u5185\u5bb9\u8fc7\u5927"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p4, 0x19d

    invoke-direct {p0, p1, p4, p3, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1883
    return-void

    .line 1886
    :cond_0
    const/16 p4, 0xc8

    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1887
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object p2

    .line 1888
    if-nez p2, :cond_1

    .line 1889
    const-string p2, "\u5e38\u7528\u8bed\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p4, p3, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1890
    return-void

    .line 1892
    :cond_1
    nop

    .line 1893
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ltz v2, :cond_3

    .line 1894
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1895
    const-string v5, "phrase"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1896
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1897
    goto :goto_1

    .line 1899
    :cond_2
    const-string v6, "input"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4, v5}, Lcom/bytedance/android/doubaoime/KeyboardJni;->insertCommonPhrase(Ljava/lang/String;Ljava/lang/String;)I

    .line 1900
    add-int/lit8 v3, v3, 0x1

    .line 1901
    const-wide/16 v4, 0x3c

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 1893
    :goto_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 1903
    :cond_3
    invoke-virtual {p2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->saveCommonPhraseToDict()I

    .line 1904
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "{\"ok\":true,\"added\":"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "}"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p4, p3, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1907
    goto :goto_2

    .line 1905
    :catchall_0
    move-exception p2

    .line 1906
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u5165\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p4, p3, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1908
    :goto_2
    return-void
.end method

.method private phraseListJson()Ljava/lang/String;
    .locals 11

    .line 1628
    const-string v0, ""

    :try_start_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    .line 1629
    if-nez v1, :cond_0

    .line 1630
    const-string v0, "\u5e38\u7528\u8bed\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1632
    :cond_0
    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCommonPhraseCount()I

    move-result v2

    .line 1633
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1634
    nop

    .line 1635
    const/4 v4, 0x1

    const/4 v5, 0x0

    move v6, v4

    :goto_0
    if-gt v6, v2, :cond_4

    .line 1636
    invoke-virtual {v1, v6, v4}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCommonPhraseItem(II)Ljava/lang/String;

    move-result-object v7

    .line 1637
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v8, :cond_1

    .line 1638
    goto :goto_2

    .line 1640
    :cond_1
    nop

    .line 1641
    nop

    .line 1643
    :try_start_1
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1644
    const-string v9, "phrase"

    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1645
    const-string v9, "input"

    invoke-virtual {v8, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1647
    goto :goto_1

    .line 1646
    :catchall_0
    move-exception v8

    move-object v8, v0

    .line 1648
    :goto_1
    if-lez v5, :cond_2

    .line 1649
    const/16 v9, 0x2c

    :try_start_2
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1651
    :cond_2
    const-string v9, "{\"i\":"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ",\"phrase\":"

    .line 1652
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v7}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ",\"input\":"

    .line 1653
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v8}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1654
    const/16 v8, 0x7d

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1655
    add-int/lit8 v5, v5, 0x1

    .line 1635
    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1657
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":true,\"total\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"items\":["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    .line 1658
    :catchall_1
    move-exception v0

    .line 1659
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5e38\u7528\u8bed\u4e0d\u53ef\u7528: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private phraseReorderJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 1729
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1730
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object p1

    .line 1731
    if-nez p1, :cond_0

    .line 1732
    const-string p1, "\u5e38\u7528\u8bed\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1734
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCommonPhraseCount()I

    move-result v1

    .line 1735
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1736
    const/4 v3, 0x1

    move v4, v3

    :goto_0
    const-string v5, "phrase"

    const-string v6, "input"

    const-string v7, ""

    if-gt v4, v1, :cond_3

    .line 1737
    :try_start_1
    invoke-virtual {p1, v4, v3}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCommonPhraseItem(II)Ljava/lang/String;

    move-result-object v8

    .line 1738
    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v9, :cond_1

    .line 1739
    goto :goto_2

    .line 1741
    :cond_1
    nop

    .line 1742
    nop

    .line 1744
    :try_start_2
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1745
    invoke-virtual {v9, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1746
    invoke-virtual {v9, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1748
    goto :goto_1

    .line 1747
    :catchall_0
    move-exception v5

    .line 1749
    :goto_1
    :try_start_3
    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1736
    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1751
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 1752
    const/4 v4, 0x0

    aget-object v4, v2, v4

    aget-object v2, v2, v3

    invoke-virtual {p1, v4, v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->deleteCommonPhrase(Ljava/lang/String;Ljava/lang/String;)I

    .line 1753
    goto :goto_3

    .line 1754
    :cond_4
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    sub-int/2addr v1, v3

    :goto_4
    if-ltz v1, :cond_6

    .line 1755
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 1756
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v3, v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->insertCommonPhrase(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1759
    if-lez v1, :cond_5

    .line 1761
    const-wide/16 v2, 0x3c

    :try_start_4
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1763
    goto :goto_5

    .line 1762
    :catch_0
    move-exception v2

    .line 1754
    :cond_5
    :goto_5
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 1766
    :cond_6
    :try_start_5
    invoke-virtual {p1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->saveCommonPhraseToDict()I

    .line 1767
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":true,\"total\":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    return-object p1

    .line 1768
    :catchall_1
    move-exception p1

    .line 1769
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6392\u5e8f\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private phraseUpdateJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1702
    const-string v0, "oldPhrase"

    invoke-static {p1, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1703
    const-string v1, "oldInput"

    invoke-static {p1, v1}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1704
    const-string v2, "phrase"

    invoke-static {p1, v2}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1705
    const-string v3, "input"

    invoke-static {p1, v3}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1706
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1707
    const-string p1, "phrase \u5fc5\u586b"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1710
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v3

    .line 1711
    if-nez v3, :cond_1

    .line 1712
    const-string p1, "\u5e38\u7528\u8bed\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1714
    :cond_1
    invoke-virtual {v3, v1, v0, p1, v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->updateCommonPhrase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1715
    invoke-virtual {v3}, Lcom/bytedance/android/doubaoime/KeyboardJni;->saveCommonPhraseToDict()I

    .line 1716
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":true,\"status\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lswipe/WebServer;->jsonStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1717
    :catchall_0
    move-exception p1

    .line 1718
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4fee\u6539\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private readAsset(Ljava/lang/String;)[B
    .locals 6

    .line 195
    iget-object v0, p0, Lswipe/WebServer;->assetCache:Ljava/util/HashMap;

    monitor-enter v0

    .line 196
    :try_start_0
    iget-object v1, p0, Lswipe/WebServer;->assetCache:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 197
    if-eqz v1, :cond_0

    .line 198
    monitor-exit v0

    return-object v1

    .line 200
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 201
    iget-object v0, p0, Lswipe/WebServer;->appCtx:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 202
    return-object v1

    .line 204
    :cond_1
    nop

    .line 206
    :try_start_1
    iget-object v0, p0, Lswipe/WebServer;->appCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 207
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 208
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 210
    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_2

    .line 211
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 213
    :cond_2
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 214
    iget-object v3, p0, Lswipe/WebServer;->assetCache:Ljava/util/HashMap;

    monitor-enter v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 215
    :try_start_3
    iget-object v4, p0, Lswipe/WebServer;->assetCache:Ljava/util/HashMap;

    invoke-virtual {v4, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 217
    nop

    .line 221
    if-eqz v0, :cond_3

    .line 223
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 225
    goto :goto_1

    .line 224
    :catch_0
    move-exception p1

    .line 217
    :cond_3
    :goto_1
    return-object v2

    .line 216
    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 218
    :catchall_1
    move-exception p1

    goto :goto_2

    :catchall_2
    move-exception p1

    move-object v0, v1

    .line 219
    :goto_2
    nop

    .line 221
    if-eqz v0, :cond_4

    .line 223
    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    .line 225
    goto :goto_3

    .line 224
    :catch_1
    move-exception p1

    .line 219
    :cond_4
    :goto_3
    return-object v1

    .line 200
    :catchall_3
    move-exception p1

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw p1
.end method

.method private static readBodyBytes(Ljava/io/InputStream;J)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2099
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    .line 2100
    new-array p0, v1, [B

    return-object p0

    .line 2102
    :cond_0
    const-wide/32 v2, 0x10000000

    cmp-long v0, p1, v2

    if-lez v0, :cond_1

    .line 2103
    const/4 p0, 0x0

    return-object p0

    .line 2105
    :cond_1
    long-to-int p1, p1

    new-array p2, p1, [B

    .line 2106
    move v0, v1

    .line 2107
    :goto_0
    if-ge v0, p1, :cond_3

    .line 2108
    sub-int v2, p1, v0

    invoke-virtual {p0, p2, v0, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 2109
    if-gez v2, :cond_2

    .line 2110
    goto :goto_1

    .line 2112
    :cond_2
    add-int/2addr v0, v2

    .line 2113
    goto :goto_0

    .line 2114
    :cond_3
    :goto_1
    if-ne v0, p1, :cond_4

    .line 2115
    return-object p2

    .line 2117
    :cond_4
    new-array p0, v0, [B

    .line 2118
    invoke-static {p2, v1, p0, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2119
    return-object p0
.end method

.method private static readBytesBody(Ljava/io/InputStream;J)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 524
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    .line 525
    new-array p0, v1, [B

    return-object p0

    .line 527
    :cond_0
    const-wide/32 v2, 0x4000000

    cmp-long v0, p1, v2

    if-lez v0, :cond_1

    .line 528
    const/4 p0, 0x0

    return-object p0

    .line 530
    :cond_1
    long-to-int p1, p1

    new-array p2, p1, [B

    .line 531
    move v0, v1

    .line 532
    :goto_0
    if-ge v0, p1, :cond_3

    .line 533
    sub-int v2, p1, v0

    invoke-virtual {p0, p2, v0, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 534
    if-gez v2, :cond_2

    .line 535
    goto :goto_1

    .line 537
    :cond_2
    add-int/2addr v0, v2

    .line 538
    goto :goto_0

    .line 539
    :cond_3
    :goto_1
    if-ne v0, p1, :cond_4

    .line 540
    return-object p2

    .line 542
    :cond_4
    new-array p0, v0, [B

    .line 543
    invoke-static {p2, v1, p0, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 544
    return-object p0
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 495
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 497
    const/4 v1, 0x0

    move v2, v1

    .line 498
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 499
    nop

    .line 500
    const/16 v2, 0xa

    const/4 v4, 0x1

    if-ne v3, v2, :cond_0

    .line 501
    move v2, v4

    goto :goto_1

    .line 503
    :cond_0
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    move v2, v4

    goto :goto_0

    .line 505
    :cond_1
    :goto_1
    if-nez v2, :cond_2

    .line 506
    const/4 p0, 0x0

    return-object p0

    .line 508
    :cond_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 509
    array-length v0, p0

    .line 510
    if-lez v0, :cond_3

    add-int/lit8 v2, v0, -0x1

    aget-byte v2, p0, v2

    const/16 v3, 0xd

    if-ne v2, v3, :cond_3

    .line 511
    add-int/lit8 v0, v0, -0x1

    .line 513
    :cond_3
    new-instance v2, Ljava/lang/String;

    const-string v3, "ISO-8859-1"

    invoke-direct {v2, p0, v1, v0, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v2
.end method

.method private static readTextBody(Ljava/io/InputStream;J)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 518
    invoke-static {p0, p1, p2}, Lswipe/WebServer;->readBytesBody(Ljava/io/InputStream;J)[B

    move-result-object p0

    .line 519
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/String;

    const-string p2, "UTF-8"

    invoke-direct {p1, p0, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method private static reason(I)Ljava/lang/String;
    .locals 1

    .line 2258
    const-string v0, "OK"

    sparse-switch p0, :sswitch_data_0

    .line 2265
    return-object v0

    .line 2264
    :sswitch_0
    const-string p0, "Internal Server Error"

    return-object p0

    .line 2263
    :sswitch_1
    const-string p0, "Payload Too Large"

    return-object p0

    .line 2262
    :sswitch_2
    const-string p0, "Method Not Allowed"

    return-object p0

    .line 2261
    :sswitch_3
    const-string p0, "Not Found"

    return-object p0

    .line 2260
    :sswitch_4
    const-string p0, "Unauthorized"

    return-object p0

    .line 2259
    :sswitch_5
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0xc8 -> :sswitch_5
        0x191 -> :sswitch_4
        0x194 -> :sswitch_3
        0x195 -> :sswitch_2
        0x19d -> :sswitch_1
        0x1f4 -> :sswitch_0
    .end sparse-switch
.end method

.method private static relEntryName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 738
    nop

    .line 739
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 740
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 742
    :cond_0
    :goto_0
    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 743
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 745
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 746
    const-string p1, "file"

    .line 748
    :cond_2
    sget-char p0, Ljava/io/File;->separatorChar:C

    const/16 v0, 0x2f

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private relPath(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 1424
    iget-object v0, p0, Lswipe/WebServer;->filesRoot:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 1425
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 1426
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1427
    const-string p1, "/"

    return-object p1

    .line 1429
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1430
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1432
    :cond_1
    return-object p1
.end method

.method private resolveInside(Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 1402
    iget-object v0, p0, Lswipe/WebServer;->filesRoot:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1403
    return-object v1

    .line 1406
    :cond_0
    if-nez p1, :cond_1

    :try_start_0
    const-string p1, ""

    goto :goto_0

    .line 1417
    :catch_0
    move-exception p1

    goto :goto_3

    .line 1407
    :cond_1
    :goto_0
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1408
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1410
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p0, Lswipe/WebServer;->filesRoot:Ljava/io/File;

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lswipe/WebServer;->filesRoot:Ljava/io/File;

    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p1, v0

    .line 1411
    :goto_1
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    .line 1412
    iget-object v2, p0, Lswipe/WebServer;->filesRoot:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    .line 1413
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_4

    goto :goto_2

    .line 1416
    :cond_4
    return-object v1

    .line 1414
    :cond_5
    :goto_2
    return-object p1

    .line 1418
    :goto_3
    return-object v1
.end method

.method private respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 2185
    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    const-string v6, "no-store"

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, Lswipe/WebServer;->respondBytes(Ljava/net/Socket;ILjava/lang/String;[BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2188
    goto :goto_0

    .line 2186
    :catch_0
    move-exception v0

    move-object p1, v0

    .line 2187
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5199\u54cd\u5e94\u5931\u8d25: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DBI-Web"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2189
    :goto_0
    return-void
.end method

.method private respondBytes(Ljava/net/Socket;ILjava/lang/String;[BLjava/lang/String;)V
    .locals 6

    .line 2193
    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 2194
    array-length p1, p4

    int-to-long v3, p1

    move v1, p2

    move-object v2, p3

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;)V

    .line 2195
    invoke-virtual {v0, p4}, Ljava/io/OutputStream;->write([B)V

    .line 2196
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2199
    goto :goto_0

    .line 2197
    :catch_0
    move-exception v0

    move-object p1, v0

    .line 2198
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5199\u54cd\u5e94\u5931\u8d25: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DBI-Web"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2200
    :goto_0
    return-void
.end method

.method private scheduleRestart()V
    .locals 3

    .line 2135
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lswipe/WebServer$4;

    invoke-direct {v1, p0}, Lswipe/WebServer$4;-><init>(Lswipe/WebServer;)V

    const-string v2, "dbi-web-restart"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2146
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2147
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2148
    return-void
.end method

.method private serve()V
    .locals 4

    .line 245
    const/4 v0, 0x1

    iput-boolean v0, p0, Lswipe/WebServer;->running:Z

    .line 246
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lswipe/WebServer$1;

    invoke-direct {v2, p0}, Lswipe/WebServer$1;-><init>(Lswipe/WebServer;)V

    const-string v3, "dbi-web-accept"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 252
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 253
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 254
    invoke-direct {p0}, Lswipe/WebServer;->logEndpoints()V

    .line 255
    return-void
.end method

.method private serveDictImport(Ljava/net/Socket;Ljava/io/InputStream;JLjava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 758
    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const/16 v1, 0x1f4

    const-string v2, "application/json; charset=utf-8"

    if-nez v0, :cond_0

    .line 759
    const-string p2, "\u6587\u4ef6\u63a5\u53e3\u4e0d\u53ef\u7528"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 760
    return-void

    .line 763
    :cond_0
    invoke-static {p2, p3, p4}, Lswipe/WebServer;->readBytesBody(Ljava/io/InputStream;J)[B

    move-result-object p2

    .line 764
    if-nez p2, :cond_1

    .line 765
    const-string p2, "\u8bcd\u8868\u8fc7\u5927"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x19d

    invoke-direct {p0, p1, p3, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 766
    return-void

    .line 768
    :cond_1
    array-length p3, p2

    if-nez p3, :cond_2

    .line 769
    const-string p2, "\u5185\u5bb9\u4e3a\u7a7a"

    invoke-static {p2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x190

    invoke-direct {p0, p1, p3, v2, p2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 770
    return-void

    .line 772
    :cond_2
    const-string p3, "replace"

    invoke-static {p5, p3}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 773
    const-string p4, "1"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/4 v0, 0x1

    if-nez p4, :cond_4

    const-string p4, "true"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    goto :goto_0

    :cond_3
    const/4 p3, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    move p3, v0

    .line 775
    :goto_1
    const-string p4, "freq"

    invoke-static {p5, p4}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4, v0}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result p4

    const p5, 0xf4240

    invoke-static {p4, v0, p5}, Lswipe/WebServer;->clamp(III)I

    move-result p4

    .line 776
    new-instance p5, Ljava/io/File;

    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const-string v3, ".web_dict_import.tmp"

    invoke-direct {p5, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 778
    nop

    .line 779
    nop

    .line 781
    const/4 v0, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 782
    :try_start_1
    invoke-virtual {v3, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 783
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 784
    nop

    .line 785
    const/high16 p2, 0x10000000

    :try_start_2
    invoke-static {p5, p2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 786
    :try_start_3
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v3

    invoke-static {v3, p3, p4}, Lswipe/NativeManager;->importUserDictFromFd(IZI)I

    move-result p4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 791
    if-eqz p2, :cond_5

    .line 792
    :try_start_4
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    :catch_0
    move-exception p2

    .line 794
    :cond_5
    :goto_2
    nop

    .line 797
    invoke-virtual {p5}, Ljava/io/File;->delete()Z

    .line 798
    nop

    .line 799
    const/16 p2, 0xc8

    if-gez p4, :cond_7

    .line 800
    const/4 p3, -0x2

    if-ne p4, p3, :cond_6

    .line 801
    const-string p3, "\u6ca1\u6709\u89e3\u6790\u51fa\u4efb\u4f55\u8bcd\u6761\uff1a\u8bf7\u786e\u8ba4\u9009\u7684\u662f\u6587\u672c\u8bcd\u8868\uff0c\u6216\u5b8c\u6574\u7684\u539f\u59cb usr.dat"

    goto :goto_3

    .line 802
    :cond_6
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "\u5bfc\u5165\u5931\u8d25\uff08"

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "\uff09"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 803
    :goto_3
    invoke-static {p3}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, v2, p3}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 804
    return-void

    .line 806
    :cond_7
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "{\"ok\":true,\"changed\":"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, ",\"replace\":"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "}"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, v2, p3}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 808
    return-void

    .line 787
    :catchall_0
    move-exception p3

    goto :goto_4

    :catchall_1
    move-exception p3

    move-object p2, v0

    move-object v0, v3

    goto :goto_4

    :catchall_2
    move-exception p3

    move-object p2, v0

    .line 788
    :goto_4
    :try_start_5
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bfc\u5165\u5931\u8d25: "

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, v1, v2, p3}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 791
    if-eqz p2, :cond_8

    .line 792
    :try_start_6
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_5

    :catch_1
    move-exception p1

    .line 794
    :cond_8
    :goto_5
    if-eqz v0, :cond_9

    .line 795
    :try_start_7
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_6

    :catch_2
    move-exception p1

    .line 797
    :cond_9
    :goto_6
    invoke-virtual {p5}, Ljava/io/File;->delete()Z

    .line 789
    return-void

    .line 791
    :catchall_3
    move-exception p1

    if-eqz p2, :cond_a

    .line 792
    :try_start_8
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    goto :goto_7

    :catch_3
    move-exception p2

    .line 794
    :cond_a
    :goto_7
    if-eqz v0, :cond_b

    .line 795
    :try_start_9
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_8

    :catch_4
    move-exception p2

    .line 797
    :cond_b
    :goto_8
    invoke-virtual {p5}, Ljava/io/File;->delete()Z

    .line 798
    throw p1
.end method

.method private serveDownload(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1298
    iget-object v0, p0, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const-string v1, "text/plain; charset=utf-8"

    if-nez v0, :cond_0

    .line 1299
    const/16 p2, 0x1f4

    const-string v0, "\u6587\u4ef6\u63a5\u53e3\u4e0d\u53ef\u7528\uff08\u542f\u52a8\u65f6\u6ca1\u6709 Context\uff09"

    invoke-direct {p0, p1, p2, v1, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1300
    return-void

    .line 1302
    :cond_0
    const-string v0, "path"

    invoke-static {p2, v0}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1303
    invoke-direct {p0, p2}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 1304
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 1308
    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 1309
    const-wide/32 v2, 0x4000000

    cmp-long v0, v5, v2

    if-lez v0, :cond_2

    .line 1310
    const/16 p2, 0x19d

    const-string v0, "\u6587\u4ef6\u8fc7\u5927\uff08>64MB\uff09"

    invoke-direct {p0, p1, p2, v1, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1312
    return-void

    .line 1314
    :cond_2
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 1315
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->contentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1316
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/WebServer;->contentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1315
    const/16 v3, 0xc8

    const-string v7, "no-store"

    invoke-static/range {v2 .. v8}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 1317
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1319
    const/16 p2, 0x4000

    :try_start_0
    new-array p2, p2, [B

    .line 1321
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/FileInputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_3

    .line 1322
    const/4 v1, 0x0

    invoke-virtual {v2, p2, v1, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1325
    :cond_3
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 1326
    nop

    .line 1327
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 1328
    return-void

    .line 1325
    :catchall_0
    move-exception v0

    move-object p2, v0

    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 1326
    throw p2

    .line 1305
    :cond_4
    :goto_1
    const/16 p2, 0x194

    const-string v0, "Not Found"

    invoke-direct {p0, p1, p2, v1, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1306
    return-void
.end method

.method private serveStatic(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 11

    .line 1507
    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 1508
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "index.html"

    if-eqz v0, :cond_1

    .line 1509
    move-object p2, v1

    .line 1511
    :cond_1
    const-string v0, ".."

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v2, "Not Found"

    const-string v3, "text/plain; charset=utf-8"

    const/16 v4, 0x194

    if-eqz v0, :cond_2

    .line 1512
    invoke-direct {p0, p1, v4, v3, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1513
    return-void

    .line 1515
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "web/"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lswipe/WebServer;->readAsset(Ljava/lang/String;)[B

    move-result-object v9

    .line 1516
    if-nez v9, :cond_4

    .line 1517
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1518
    const-string p2, "text/html; charset=utf-8"

    invoke-direct {p0}, Lswipe/WebServer;->fallbackIndexPage()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc8

    invoke-direct {p0, p1, v1, p2, v0}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1519
    return-void

    .line 1521
    :cond_3
    invoke-direct {p0, p1, v4, v3, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 1522
    return-void

    .line 1524
    :cond_4
    const-string v0, "assets/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1525
    const-string v0, "public, max-age=31536000, immutable"

    move-object v10, v0

    goto :goto_0

    .line 1526
    :cond_5
    const-string v0, "no-store"

    move-object v10, v0

    .line 1527
    :goto_0
    const/16 v7, 0xc8

    invoke-static {p2}, Lswipe/WebServer;->contentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lswipe/WebServer;->respondBytes(Ljava/net/Socket;ILjava/lang/String;[BLjava/lang/String;)V

    .line 1528
    return-void
.end method

.method private serveUpload(Ljava/net/Socket;Ljava/io/InputStream;JLjava/lang/String;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 550
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lswipe/WebServer;->filesDir:Ljava/io/File;

    const/16 v3, 0x1f4

    const-string v4, "application/json; charset=utf-8"

    if-nez v2, :cond_0

    .line 551
    const-string v2, "\u6587\u4ef6\u63a5\u53e3\u4e0d\u53ef\u7528"

    invoke-static {v2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v3, v4, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 552
    return-void

    .line 554
    :cond_0
    const-string v2, "path"

    move-object/from16 v5, p5

    invoke-static {v5, v2}, Lswipe/WebServer;->param(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/WebServer;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 555
    invoke-direct {v1, v2}, Lswipe/WebServer;->resolveInside(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 556
    const/16 v6, 0x190

    if-eqz v5, :cond_9

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 560
    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 561
    const-string v2, "\u76ee\u6807\u662f\u76ee\u5f55"

    invoke-static {v2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v6, v4, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 562
    return-void

    .line 564
    :cond_2
    const-wide/16 v6, 0x0

    cmp-long v2, p3, v6

    if-ltz v2, :cond_8

    const-wide/32 v8, 0x10000000

    cmp-long v2, p3, v8

    if-lez v2, :cond_3

    goto/16 :goto_2

    .line 568
    :cond_3
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 569
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_4

    .line 570
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 574
    :cond_4
    new-instance v2, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".webtmp"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v2, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 575
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 576
    nop

    .line 577
    nop

    .line 578
    const/16 v9, 0x4000

    new-array v9, v9, [B

    move-wide/from16 v10, p3

    move-wide v12, v6

    .line 580
    :goto_0
    cmp-long v14, v10, v6

    if-lez v14, :cond_6

    .line 581
    const-wide/16 v14, 0x4000

    :try_start_0
    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v14

    long-to-int v14, v14

    const/4 v15, 0x0

    move-object/from16 v6, p2

    invoke-virtual {v6, v9, v15, v14}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    .line 582
    if-gez v7, :cond_5

    .line 583
    goto :goto_1

    .line 585
    :cond_5
    invoke-virtual {v8, v9, v15, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 586
    int-to-long v14, v7

    add-long/2addr v12, v14

    .line 587
    sub-long/2addr v10, v14

    .line 588
    const-wide/16 v6, 0x0

    goto :goto_0

    .line 590
    :catchall_0
    move-exception v0

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 591
    throw v0

    .line 590
    :cond_6
    :goto_1
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 591
    nop

    .line 592
    invoke-virtual {v2, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 593
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 594
    const-string v2, "\u5199\u5165\u5931\u8d25"

    invoke-static {v2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v3, v4, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 595
    return-void

    .line 597
    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"ok\":true,\"bytes\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc8

    invoke-direct {v1, v0, v3, v4, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 599
    return-void

    .line 565
    :cond_8
    :goto_2
    const-string v2, "\u6587\u4ef6\u8fc7\u5927"

    invoke-static {v2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x19d

    invoke-direct {v1, v0, v3, v4, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 566
    return-void

    .line 557
    :cond_9
    :goto_3
    const-string v2, "\u8def\u5f84\u975e\u6cd5"

    invoke-static {v2}, Lswipe/WebServer;->errorJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v6, v4, v2}, Lswipe/WebServer;->respond(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 558
    return-void
.end method

.method private shutdown()V
    .locals 2

    .line 258
    const/4 v0, 0x0

    iput-boolean v0, p0, Lswipe/WebServer;->running:Z

    .line 259
    iget-object v0, p0, Lswipe/WebServer;->server:Ljava/net/ServerSocket;

    .line 260
    if-eqz v0, :cond_0

    .line 262
    :try_start_0
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 264
    goto :goto_0

    .line 263
    :catch_0
    move-exception v0

    .line 266
    :cond_0
    :goto_0
    const-string v0, "DBI-Web"

    const-string v1, "\u670d\u52a1\u5df2\u505c\u6b62"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    return-void
.end method

.method private static sortIndex(Ljava/lang/String;)I
    .locals 1

    .line 951
    const-string v0, "pinyin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 952
    :cond_0
    const-string v0, "freq"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x2

    return p0

    .line 953
    :cond_1
    const-string v0, "ts"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x3

    return p0

    .line 954
    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized start(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 113
    :try_start_0
    sget-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 114
    if-eqz v1, :cond_0

    iget-boolean v2, v1, Lswipe/WebServer;->running:Z

    if-eqz v2, :cond_0

    .line 115
    iget-object p0, v1, Lswipe/WebServer;->token:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    return-object p0

    .line 117
    :cond_0
    nop

    .line 118
    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 120
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    goto :goto_0

    .line 121
    :catchall_0
    move-exception v2

    .line 122
    :try_start_2
    const-string v3, "DBI-Web"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u53d6 getFilesDir \u5931\u8d25: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_1
    move-object v2, v1

    :goto_0
    invoke-static {}, Lswipe/WebServer;->newToken()Ljava/lang/String;

    move-result-object v3

    .line 126
    new-instance v4, Lswipe/WebServer;

    if-nez p0, :cond_2

    move-object p0, v1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :goto_1
    invoke-direct {v4, v3, v2, p0}, Lswipe/WebServer;-><init>(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;)V

    .line 127
    const/16 p0, 0x46a1

    invoke-direct {v4, p0}, Lswipe/WebServer;->bind(I)Z

    move-result p0

    if-nez p0, :cond_3

    const/4 p0, 0x0

    invoke-direct {v4, p0}, Lswipe/WebServer;->bind(I)Z

    move-result p0

    if-nez p0, :cond_3

    .line 128
    const-string p0, "DBI-Web"

    const-string v2, "\u542f\u52a8\u5931\u8d25\uff1a\u6ca1\u6709\u53ef\u7528\u7aef\u53e3"

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 129
    monitor-exit v0

    return-object v1

    .line 131
    :cond_3
    :try_start_3
    sput-object v4, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 132
    invoke-direct {v4}, Lswipe/WebServer;->serve()V

    .line 133
    iget-object p0, v4, Lswipe/WebServer;->token:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v0

    return-object p0

    .line 112
    :catchall_1
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method

.method public static declared-synchronized stop()V
    .locals 2

    const-class v0, Lswipe/WebServer;

    monitor-enter v0

    .line 138
    :try_start_0
    sget-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;

    .line 139
    if-eqz v1, :cond_0

    .line 140
    invoke-direct {v1}, Lswipe/WebServer;->shutdown()V

    .line 142
    :cond_0
    const/4 v1, 0x0

    sput-object v1, Lswipe/WebServer;->INSTANCE:Lswipe/WebServer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    monitor-exit v0

    return-void

    .line 137
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static timeFloor(Ljava/lang/String;Ljava/lang/String;)J
    .locals 3

    .line 959
    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_2

    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 962
    :cond_0
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lswipe/WebServer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x16e

    invoke-static {p0, p1, v0}, Lswipe/WebServer;->clamp(III)I

    move-result p0

    .line 963
    if-gtz p0, :cond_1

    .line 964
    return-wide v1

    .line 968
    :cond_1
    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object p1

    .line 969
    add-int/lit8 p0, p0, -0x1

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;

    move-result-object p0

    .line 970
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/time/LocalDate;->atStartOfDay(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/ZonedDateTime;->toEpochSecond()J

    move-result-wide p0

    return-wide p0

    .line 960
    :cond_2
    :goto_0
    return-wide v1
.end method

.method private static u32([BI)J
    .locals 7

    .line 2124
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static u64([BI)J
    .locals 3

    .line 2130
    invoke-static {p0, p1}, Lswipe/WebServer;->u32([BI)J

    move-result-wide v0

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lswipe/WebServer;->u32([BI)J

    move-result-wide p0

    const/16 v2, 0x20

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private unauthorizedPage()Ljava/lang/String;
    .locals 2

    .line 1494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<!doctype html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width,initial-scale=1\"><title>\u9700\u8981 token</title>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1496
    invoke-static {}, Lswipe/WebServer;->css()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</head><body><div class=\"wrap\"><header><h1>\u8c46\u5305\u8f93\u5165\u6cd5 \u00b7 \u672c\u5730\u7ba1\u7406</h1></header><section class=\"card\"><h2>\u9700\u8981\u8bbf\u95ee token</h2><p>\u8bf7\u5728\u5730\u5740\u540e\u9762\u52a0\u4e0a\u542f\u52a8\u670d\u52a1\u65f6\u751f\u6210\u7684 token\uff0c\u4f8b\u5982\uff1a</p><p><code>http://&lt;\u672c\u673a\u6216\u5c40\u57df\u7f51IP&gt;:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lswipe/WebServer;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/?token=&lt;token&gt;</code></p><p class=\"muted\">token \u4f1a\u6253\u5370\u5728 logcat\uff08\u6807\u7b7e <code>DBI-Web</code>\uff09\u3002</p></section></div></body></html>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1494
    return-object v0
.end method

.method private static urlDecode(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 2301
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 2304
    :cond_0
    const/16 v0, 0x2b

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 2305
    :cond_1
    const/16 v0, 0x25

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_2

    .line 2306
    return-object p0

    .line 2308
    :cond_2
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 2309
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, "UTF-8"

    if-ge v3, v4, :cond_4

    .line 2310
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 2311
    if-ne v4, v0, :cond_3

    add-int/lit8 v6, v3, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 2312
    add-int/lit8 v7, v3, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x10

    invoke-static {v7, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v7

    .line 2313
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v8

    .line 2314
    if-ltz v7, :cond_3

    if-ltz v8, :cond_3

    .line 2315
    shl-int/lit8 v3, v7, 0x4

    or-int/2addr v3, v8

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 2316
    nop

    .line 2317
    move v3, v6

    goto :goto_1

    .line 2321
    :cond_3
    :try_start_0
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    .line 2322
    array-length v6, v5

    invoke-virtual {v1, v5, v2, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2325
    goto :goto_1

    .line 2323
    :catch_0
    move-exception v5

    .line 2324
    int-to-byte v4, v4

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 2309
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2328
    :cond_4
    :try_start_1
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    .line 2329
    :catch_1
    move-exception v0

    .line 2330
    return-object p0

    .line 2302
    :cond_5
    :goto_2
    const-string p0, ""

    return-object p0
.end method

.method private static urlEncode(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2239
    :try_start_0
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 2240
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-byte v4, v1, v3

    .line 2241
    and-int/lit16 v4, v4, 0xff

    .line 2242
    const/16 v5, 0x41

    if-lt v4, v5, :cond_0

    const/16 v5, 0x5a

    if-le v4, v5, :cond_4

    :cond_0
    const/16 v5, 0x61

    if-lt v4, v5, :cond_1

    const/16 v5, 0x7a

    if-le v4, v5, :cond_4

    :cond_1
    const/16 v5, 0x30

    if-lt v4, v5, :cond_2

    const/16 v5, 0x39

    if-le v4, v5, :cond_4

    :cond_2
    const/16 v5, 0x2d

    if-eq v4, v5, :cond_4

    const/16 v5, 0x5f

    if-eq v4, v5, :cond_4

    const/16 v5, 0x2e

    if-eq v4, v5, :cond_4

    const/16 v5, 0x7e

    if-ne v4, v5, :cond_3

    goto :goto_1

    .line 2246
    :cond_3
    const/16 v5, 0x25

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2247
    shr-int/lit8 v5, v4, 0x4

    and-int/lit8 v5, v5, 0xf

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2248
    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2244
    :cond_4
    :goto_1
    int-to-char v4, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2240
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2253
    :cond_5
    nop

    .line 2254
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2251
    :catch_0
    move-exception v0

    .line 2252
    return-object p0
.end method

.method private static writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2204
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-static/range {v0 .. v6}, Lswipe/WebServer;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 2205
    return-void
.end method

.method private static writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2210
    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lswipe/WebServer;->reason(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2211
    const-string p1, "Content-Type: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2212
    const-string p1, "Content-Length: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2213
    const-string p1, "Cache-Control: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2214
    if-eqz p6, :cond_0

    .line 2215
    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2217
    :cond_0
    const-string p1, "Connection: close\r\n\r\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2218
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 2219
    return-void
.end method
