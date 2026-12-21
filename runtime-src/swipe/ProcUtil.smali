.class public Lswipe/ProcUtil;
.super Ljava/lang/Object;
.source "ProcUtil.java"


# static fields
.field private static sMain:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isMainProcess()Z
    .locals 3

    .line 27
    sget-object v0, Lswipe/ProcUtil;->sMain:Ljava/lang/Boolean;

    .line 28
    if-eqz v0, :cond_0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 31
    :cond_0
    nop

    .line 33
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Lswipe/ProcUtil;->readProcessName()Ljava/lang/String;

    move-result-object v1

    .line 34
    if-eqz v1, :cond_1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 35
    const/4 v0, 0x0

    .line 38
    :cond_1
    goto :goto_0

    .line 37
    :catchall_0
    move-exception v1

    .line 39
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lswipe/ProcUtil;->sMain:Ljava/lang/Boolean;

    .line 40
    return v0
.end method

.method private static readProcessName()Ljava/lang/String;
    .locals 6

    .line 45
    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 48
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    const-string v3, "/proc/self/cmdline"

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 49
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 50
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    nop

    .line 54
    if-gtz v3, :cond_0

    .line 55
    return-object v1

    .line 57
    :cond_0
    const/4 v2, 0x0

    move v4, v2

    .line 58
    :goto_0
    if-ge v4, v3, :cond_1

    aget-byte v5, v0, v4

    if-eqz v5, :cond_1

    .line 59
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 61
    :cond_1
    if-gtz v4, :cond_2

    .line 62
    return-object v1

    .line 64
    :cond_2
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0, v2, v4}, Ljava/lang/String;-><init>([BII)V

    return-object v1

    .line 51
    :catchall_0
    move-exception v0

    .line 52
    return-object v1
.end method
