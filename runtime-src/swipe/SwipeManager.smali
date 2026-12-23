.class public Lswipe/SwipeManager;
.super Ljava/lang/Object;
.source "SwipeManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lswipe/SwipeManager$WallpaperReceiver;
    }
.end annotation


# static fields
.field public static final DEFAULT_AI_API_URL:Ljava/lang/String; = "https://index-translate.bilibili.com/v1"

.field public static final DEFAULT_AI_MODEL:Ljava/lang/String; = "Index-Translate-35B-A3B"

.field private static final KEY_ALPHA_DEF_DARK:[I

.field private static final KEY_ALPHA_DEF_LIGHT:[I

.field private static final KEY_ALPHA_NAMES:[Ljava/lang/String;

.field private static final KEY_ALPHA_TARGETS:[I

.field public static handwritingColorCacheDark:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static handwritingColorCacheLight:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final keyCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mStartX:I

.field private static mStartY:I

.field private static mSwipeProcessed:Z

.field private static sLastSkinValues:Ljava/lang/String;

.field private static sScreenDensity:F

.field private static sWsPattern:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 48
    const-string v0, "android.intent.action.WALLPAPER_CHANGED"

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lswipe/SwipeManager;->keyCache:Ljava/util/HashMap;

    .line 49
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lswipe/SwipeManager;->handwritingColorCacheLight:Ljava/util/HashMap;

    .line 50
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lswipe/SwipeManager;->handwritingColorCacheDark:Ljava/util/HashMap;

    .line 68
    :try_start_0
    invoke-static {}, Lswipe/SwipeManager;->loadConfigToMemory()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    goto :goto_0

    .line 69
    :catchall_0
    move-exception v1

    .line 70
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadConfigToMemory \u5931\u8d25\uff08\u975e\u4e3b\u8fdb\u7a0b\uff1f\uff09: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SwipeManager"

    invoke-static {v2, v1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :goto_0
    :try_start_1
    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lswipe/SwipeManager$WallpaperReceiver;

    invoke-direct {v2}, Lswipe/SwipeManager$WallpaperReceiver;-><init>()V

    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 80
    goto :goto_1

    .line 76
    :catchall_1
    move-exception v1

    .line 78
    :try_start_2
    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lswipe/SwipeManager$WallpaperReceiver;

    invoke-direct {v2}, Lswipe/SwipeManager$WallpaperReceiver;-><init>()V

    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x4

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 82
    :goto_1
    goto :goto_2

    .line 81
    :catchall_2
    move-exception v0

    .line 464
    :goto_2
    const-string v0, "keybutton_white_shadow"

    const-string v1, "keybutton_gray_shadow"

    const-string v2, "keybutton_bk"

    const-string v3, "keybutton_func_bk"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lswipe/SwipeManager;->KEY_ALPHA_NAMES:[Ljava/lang/String;

    .line 466
    const/4 v0, -0x1

    const v1, -0x423d38

    const/high16 v2, 0x4d000000    # 1.3421773E8f

    filled-new-array {v0, v1, v2, v2}, [I

    move-result-object v0

    sput-object v0, Lswipe/SwipeManager;->KEY_ALPHA_DEF_LIGHT:[I

    .line 468
    const v0, 0x47ffffff

    const v1, 0x14ffffff

    const/high16 v2, 0x66000000

    filled-new-array {v0, v1, v2, v2}, [I

    move-result-object v0

    sput-object v0, Lswipe/SwipeManager;->KEY_ALPHA_DEF_DARK:[I

    .line 478
    const/16 v0, 0x80

    const/4 v1, 0x0

    filled-new-array {v0, v0, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lswipe/SwipeManager;->KEY_ALPHA_TARGETS:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aiEffortSave(I)V
    .locals 4

    .line 294
    const-string v0, "ai_reasoning_effort"

    if-nez p0, :cond_0

    .line 295
    const-string p0, ""

    invoke-static {v0, p0}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    return-void

    .line 298
    :cond_0
    invoke-static {}, Lswipe/SwipeManager;->aiEffortValues()[Ljava/lang/String;

    move-result-object v1

    .line 299
    if-ltz p0, :cond_2

    array-length v2, v1

    if-lt p0, v2, :cond_1

    goto :goto_0

    .line 302
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "effort:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object p0, v1, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    return-void

    .line 300
    :cond_2
    :goto_0
    return-void
.end method

.method public static aiEffortValue()Ljava/lang/String;
    .locals 2

    .line 289
    const-string v0, "ai_reasoning_effort"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 290
    const-string v1, "effort:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public static aiEffortValues()[Ljava/lang/String;
    .locals 9

    .line 285
    const-string v7, "max"

    const-string v8, "ultra"

    const-string v0, ""

    const-string v1, "none"

    const-string v2, "minimal"

    const-string v3, "low"

    const-string v4, "medium"

    const-string v5, "high"

    const-string v6, "xhigh"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static alphaValue(Ljava/lang/String;II)Ljava/lang/String;
    .locals 5

    .line 547
    const-string v0, ":"

    if-eqz p0, :cond_1

    :try_start_0
    const-string v1, "monet:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 548
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 549
    const-string v2, "%02X"

    and-int/lit16 v3, p2, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 550
    array-length v3, v1

    const/4 v4, 0x3

    if-lt v3, v4, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 552
    :cond_1
    invoke-static {p0}, Lswipe/SwipeManager;->tryParseSkinColor(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    .line 553
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_1

    :cond_2
    move p0, p1

    :goto_1
    invoke-static {p0, p2}, Lswipe/SwipeManager;->hexAlpha(II)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 554
    :catchall_0
    move-exception p0

    .line 555
    invoke-static {p1, p2}, Lswipe/SwipeManager;->hexAlpha(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static appContext()Landroid/content/Context;
    .locals 1

    .line 700
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private static applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/content/res/Resources;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 166
    const-string v0, "color"

    invoke-virtual {p2, p4, v0, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 167
    if-nez p2, :cond_0

    .line 168
    return-void

    .line 170
    :cond_0
    invoke-static {p4}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 171
    const-string v0, "none"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 172
    return-void

    .line 175
    :cond_1
    :try_start_0
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    .line 176
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, "_dark"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 178
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_2

    .line 179
    goto :goto_0

    .line 182
    :cond_2
    :try_start_1
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 185
    goto :goto_1

    .line 183
    :catch_0
    move-exception p4

    .line 184
    nop

    .line 187
    :goto_0
    move p4, p3

    :goto_1
    :try_start_2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p0, v0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 190
    goto :goto_2

    .line 189
    :catch_1
    move-exception p0

    .line 191
    :goto_2
    return-void
.end method

.method public static applySkinColorOverrides()V
    .locals 1

    .line 453
    const/4 v0, 0x0

    invoke-static {v0}, Lswipe/SwipeManager;->applySkinColorOverridesEx(Z)Z

    .line 454
    return-void
.end method

.method private static applySkinColorOverridesEx(Z)Z
    .locals 13

    .line 401
    const-string v0, ";"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 403
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    invoke-static {}, Lswipe/SwipeManager;->readColorConf()Ljava/lang/String;

    move-result-object v4

    .line 404
    if-eqz v4, :cond_8

    const-string v5, "none"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 405
    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v6, v2

    :goto_0
    if-ge v6, v5, :cond_8

    aget-object v7, v4, v6

    .line 406
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 407
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "#"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_7

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 408
    goto/16 :goto_3

    .line 410
    :cond_0
    sget-object v8, Lswipe/SwipeManager;->sWsPattern:Ljava/util/regex/Pattern;

    .line 411
    if-nez v8, :cond_1

    .line 412
    const-string v8, "\\s+"

    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v8

    .line 413
    sput-object v8, Lswipe/SwipeManager;->sWsPattern:Ljava/util/regex/Pattern;

    .line 415
    :cond_1
    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v7

    .line 416
    array-length v8, v7

    const/4 v9, 0x2

    if-ge v8, v9, :cond_2

    .line 417
    goto :goto_3

    .line 419
    :cond_2
    aget-object v8, v7, v2

    .line 420
    aget-object v10, v7, v3

    invoke-static {v10}, Lswipe/SwipeManager;->tryParseSkinColor(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    .line 421
    array-length v11, v7

    const/4 v12, 0x3

    if-lt v11, v12, :cond_3

    aget-object v7, v7, v9

    invoke-static {v7}, Lswipe/SwipeManager;->tryParseSkinColor(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    .line 422
    :goto_1
    const-string v9, ","

    const-string v11, "="

    if-eqz v10, :cond_5

    .line 423
    if-nez v7, :cond_4

    .line 424
    move-object v7, v10

    .line 426
    :cond_4
    :try_start_1
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 427
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 428
    invoke-static {v8, v10, v7}, Lswipe/SwipeManager;->nmSetColorOverride(Ljava/lang/String;II)V

    .line 429
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 430
    :cond_5
    if-eqz v7, :cond_6

    .line 431
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 432
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 433
    invoke-static {v8, v10, v7}, Lswipe/SwipeManager;->nmSetColorOverride(Ljava/lang/String;II)V

    .line 434
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 430
    :cond_6
    :goto_2
    nop

    .line 405
    :cond_7
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 439
    :cond_8
    goto :goto_4

    .line 438
    :catchall_0
    move-exception v0

    .line 440
    :goto_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 441
    sget-object v1, Lswipe/SwipeManager;->sLastSkinValues:Ljava/lang/String;

    .line 442
    if-eqz v1, :cond_9

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 443
    return v2

    .line 445
    :cond_9
    if-nez p0, :cond_a

    .line 446
    return v3

    .line 448
    :cond_a
    sput-object v0, Lswipe/SwipeManager;->sLastSkinValues:Ljava/lang/String;

    .line 449
    return v3
.end method

.method public static applySkinColorOverridesIfNeeded()Z
    .locals 1

    .line 457
    const/4 v0, 0x1

    invoke-static {v0}, Lswipe/SwipeManager;->applySkinColorOverridesEx(Z)Z

    move-result v0

    return v0
.end method

.method public static deleteFontFile()V
    .locals 2

    .line 631
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getFontFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 632
    return-void
.end method

.method public static deleteLogoFile()V
    .locals 2

    .line 574
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getLogoFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 575
    return-void
.end method

.method public static deleteSoundFile(I)V
    .locals 1

    .line 618
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lswipe/SwipeManager;->getSoundFilePath(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 619
    return-void
.end method

.method public static deleteWallpaperFile()V
    .locals 2

    .line 586
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getWallpaperFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 587
    return-void
.end method

.method public static downloadAndSaveFont(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)Ljava/lang/Runnable;
    .locals 1

    .line 635
    new-instance v0, Lswipe/SwipeSettingsUI$DownloadFontTask;

    invoke-direct {v0, p0, p1, p2}, Lswipe/SwipeSettingsUI$DownloadFontTask;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)V

    invoke-static {v0}, Lswipe/SwipeManager;->startDownload(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method public static downloadAndSaveLogo(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)Ljava/lang/Runnable;
    .locals 1

    .line 578
    new-instance v0, Lswipe/SwipeSettingsUI$DownloadLogoTask;

    invoke-direct {v0, p0, p1, p2}, Lswipe/SwipeSettingsUI$DownloadLogoTask;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)V

    invoke-static {v0}, Lswipe/SwipeManager;->startDownload(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method public static downloadAndSaveSound(Landroid/content/Context;Ljava/lang/String;ILandroid/app/ProgressDialog;)Ljava/lang/Runnable;
    .locals 1

    .line 623
    new-instance v0, Lswipe/SwipeSettingsUI$DownloadSoundTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lswipe/SwipeSettingsUI$DownloadSoundTask;-><init>(Landroid/content/Context;Ljava/lang/String;ILandroid/app/ProgressDialog;)V

    invoke-static {v0}, Lswipe/SwipeManager;->startDownload(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method public static downloadAndSaveWallpaper(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)Ljava/lang/Runnable;
    .locals 1

    .line 610
    new-instance v0, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;

    invoke-direct {v0, p0, p1, p2}, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)V

    invoke-static {v0}, Lswipe/SwipeManager;->startDownload(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method public static forceKeyButtonColorsAlpha()V
    .locals 19

    .line 490
    sget-object v0, Lswipe/SwipeManager;->KEY_ALPHA_NAMES:[Ljava/lang/String;

    .line 491
    sget-object v1, Lswipe/SwipeManager;->KEY_ALPHA_DEF_LIGHT:[I

    .line 492
    sget-object v2, Lswipe/SwipeManager;->KEY_ALPHA_DEF_DARK:[I

    .line 493
    sget-object v3, Lswipe/SwipeManager;->KEY_ALPHA_TARGETS:[I

    .line 495
    :try_start_0
    invoke-static {}, Lswipe/SwipeManager;->readColorConf()Ljava/lang/String;

    move-result-object v4

    .line 496
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 497
    array-length v6, v0

    new-array v6, v6, [Z

    .line 498
    const/16 v9, 0x20

    if-eqz v4, :cond_8

    const-string v10, "none"

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    .line 499
    const-string v10, "\n"

    invoke-virtual {v4, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v10, v4

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v10, :cond_7

    aget-object v12, v4, v11

    .line 500
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 501
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_6

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_6

    const-string v14, ";"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_0

    const/16 v16, 0x0

    goto/16 :goto_3

    .line 505
    :cond_0
    const-string v14, "\\s+"

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 506
    nop

    .line 507
    const/4 v14, -0x1

    const/4 v15, 0x0

    :goto_1
    const/16 v16, 0x0

    array-length v8, v0

    if-ge v15, v8, :cond_2

    .line 508
    aget-object v8, v0, v15

    aget-object v7, v13, v16

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 509
    move v14, v15

    .line 507
    :cond_1
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    .line 512
    :cond_2
    if-ltz v14, :cond_5

    array-length v7, v13

    const/4 v8, 0x2

    if-lt v7, v8, :cond_5

    .line 513
    aget-object v7, v0, v14

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v12, 0x1

    aget-object v15, v13, v12

    move/from16 v17, v8

    aget v8, v1, v14

    move/from16 v18, v12

    aget v12, v3, v14

    .line 514
    invoke-static {v15, v8, v12}, Lswipe/SwipeManager;->alphaValue(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    array-length v7, v13

    const/4 v8, 0x3

    if-lt v7, v8, :cond_3

    .line 516
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v12, v13, v17

    aget v15, v2, v14

    aget v8, v3, v14

    invoke-static {v12, v15, v8}, Lswipe/SwipeManager;->alphaValue(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    :cond_3
    const/4 v8, 0x3

    :goto_2
    array-length v7, v13

    if-ge v8, v7, :cond_4

    .line 519
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v12, v13, v8

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 521
    :cond_4
    const/16 v7, 0xa

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 522
    aput-boolean v18, v6, v14

    goto :goto_4

    .line 524
    :cond_5
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0xa

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 501
    :cond_6
    const/16 v16, 0x0

    .line 502
    :goto_3
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0xa

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 503
    nop

    .line 499
    :goto_4
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    :cond_7
    const/16 v16, 0x0

    goto :goto_5

    .line 498
    :cond_8
    const/16 v16, 0x0

    .line 528
    :goto_5
    move/from16 v8, v16

    :goto_6
    array-length v4, v0

    if-ge v8, v4, :cond_a

    .line 529
    aget-boolean v4, v6, v8

    if-nez v4, :cond_9

    .line 530
    aget-object v4, v0, v8

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v7, v1, v8

    aget v10, v3, v8

    invoke-static {v7, v10}, Lswipe/SwipeManager;->hexAlpha(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 531
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v7, v2, v8

    aget v10, v3, v8

    invoke-static {v7, v10}, Lswipe/SwipeManager;->hexAlpha(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v7, 0xa

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 529
    :cond_9
    const/16 v7, 0xa

    .line 528
    :goto_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 534
    :cond_a
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->writeColorConf(Ljava/lang/String;)V

    .line 535
    invoke-static {}, Lswipe/SwipeManager;->applySkinColorOverrides()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 537
    goto :goto_8

    .line 536
    :catchall_0
    move-exception v0

    .line 538
    :goto_8
    return-void
.end method

.method public static getCandidateTypeface()Landroid/graphics/Typeface;
    .locals 3

    .line 639
    const-string v0, "use_custom_font"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 640
    return-object v1

    .line 642
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getFontFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 643
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 644
    return-object v1

    .line 647
    :cond_1
    :try_start_0
    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 648
    :catch_0
    move-exception v0

    .line 649
    return-object v1
.end method

.method public static getColorConfig(ZLjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 156
    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "_dark"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getConfigValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 112
    sget-object v0, Lswipe/SwipeManager;->keyCache:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 113
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, "none"

    :goto_1
    return-object p0
.end method

.method public static getConfigValueOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 123
    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 124
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p0

    :cond_1
    :goto_0
    return-object p1
.end method

.method public static getFontFilePath()Ljava/lang/String;
    .locals 3

    .line 627
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "custom_font"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getLogoFilePath()Ljava/lang/String;
    .locals 3

    .line 570
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "logo_normal"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPinyinTypeface()Landroid/graphics/Typeface;
    .locals 2

    .line 654
    invoke-static {}, Lswipe/SwipeManager;->getCandidateTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    .line 655
    if-eqz v0, :cond_0

    .line 656
    return-object v0

    .line 658
    :cond_0
    const-string v0, "use_system_font"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 659
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object v0

    .line 661
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static getScreenDensity()F
    .locals 2

    .line 99
    sget v0, Lswipe/SwipeManager;->sScreenDensity:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 100
    sget v0, Lswipe/SwipeManager;->sScreenDensity:F

    return v0

    .line 103
    :cond_0
    :try_start_0
    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sput v0, Lswipe/SwipeManager;->sScreenDensity:F

    .line 104
    sget v0, Lswipe/SwipeManager;->sScreenDensity:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 105
    :catch_0
    move-exception v0

    .line 106
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lswipe/SwipeManager;->sScreenDensity:F

    .line 107
    return v0
.end method

.method public static getSoundFilePath(I)Ljava/lang/String;
    .locals 4

    .line 614
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sound_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSwipeConfigRaw(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 128
    invoke-static {}, Lswipe/SwipeManager;->getSwipePreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "none"

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 129
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    return-object v1
.end method

.method public static getSwipePreferences()Landroid/content/SharedPreferences;
    .locals 3

    .line 160
    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "swipe_preferences"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static getWallpaperFilePath()Ljava/lang/String;
    .locals 3

    .line 582
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "wallpaper_bg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getWallpaperVideoPath()Ljava/lang/String;
    .locals 5

    .line 591
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lswipe/SwipeManager;->getWallpaperFilePath()Ljava/lang/String;

    move-result-object v1

    .line 592
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 593
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 594
    return-object v0

    .line 596
    :cond_0
    const/16 v3, 0x8

    new-array v3, v3, [B

    .line 597
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 598
    invoke-virtual {v4, v3}, Ljava/io/FileInputStream;->read([B)I

    .line 599
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 600
    const/4 v2, 0x4

    aget-byte v2, v3, v2

    const/16 v4, 0x66

    if-ne v2, v4, :cond_1

    const/4 v2, 0x5

    aget-byte v2, v3, v2

    const/16 v4, 0x74

    if-ne v2, v4, :cond_1

    const/4 v2, 0x6

    aget-byte v2, v3, v2

    const/16 v4, 0x79

    if-ne v2, v4, :cond_1

    const/4 v2, 0x7

    aget-byte v2, v3, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0x70

    if-ne v2, v3, :cond_1

    .line 601
    return-object v1

    .line 603
    :cond_1
    return-object v0

    .line 604
    :catchall_0
    move-exception v1

    .line 605
    return-object v0
.end method

.method public static handleSwipe(III)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 306
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 307
    sput p1, Lswipe/SwipeManager;->mStartX:I

    .line 308
    sput p2, Lswipe/SwipeManager;->mStartY:I

    .line 309
    sput-boolean v0, Lswipe/SwipeManager;->mSwipeProcessed:Z

    .line 310
    invoke-static {v0}, Lswipe/SwipeManager;->nmSetSwipeInProgress(Z)V

    .line 311
    return-void

    .line 315
    :cond_0
    invoke-static {}, Lswipe/ThemeManager;->isNumberBoard()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 316
    return-void

    .line 318
    :cond_1
    const/4 p1, 0x2

    const/4 v1, 0x1

    if-ne p0, p1, :cond_6

    .line 319
    sget-boolean p0, Lswipe/SwipeManager;->mSwipeProcessed:Z

    if-nez p0, :cond_5

    invoke-static {}, Lswipe/SwipeManager;->nmGetCurrentKeycode()I

    move-result p0

    if-nez p0, :cond_2

    goto :goto_1

    .line 322
    :cond_2
    sget p0, Lswipe/SwipeManager;->mStartY:I

    sub-int/2addr p2, p0

    .line 323
    if-gtz p2, :cond_3

    .line 324
    return-void

    .line 326
    :cond_3
    nop

    .line 328
    :try_start_0
    const-string p0, "swipe_down_threshold"

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 330
    goto :goto_0

    .line 329
    :catch_0
    move-exception p0

    const/high16 p0, 0x41f00000    # 30.0f

    .line 331
    :goto_0
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {}, Lswipe/SwipeManager;->getScreenDensity()F

    move-result p2

    mul-float/2addr p2, p0

    float-to-int p0, p2

    if-lt p1, p0, :cond_4

    .line 332
    sput-boolean v1, Lswipe/SwipeManager;->mSwipeProcessed:Z

    .line 333
    invoke-static {v1}, Lswipe/SwipeManager;->nmSetSwipeInProgress(Z)V

    .line 335
    :cond_4
    return-void

    .line 320
    :cond_5
    :goto_1
    return-void

    .line 337
    :cond_6
    if-eq p0, v1, :cond_7

    .line 338
    return-void

    .line 340
    :cond_7
    sget-boolean p0, Lswipe/SwipeManager;->mSwipeProcessed:Z

    if-eqz p0, :cond_a

    .line 341
    invoke-static {}, Lswipe/SwipeManager;->nmGetCurrentKeycode()I

    move-result p0

    .line 342
    if-eqz p0, :cond_a

    .line 343
    move v2, p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    .line 344
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "swipe_custom_command_"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 345
    const-string p2, "none"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 346
    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 347
    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 348
    const-string v1, "openapp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_openapp_plain

    invoke-static {v2}, Lswipe/FunctionManager;->OpenApp(I)V

    .line 349
    invoke-static {}, Lswipe/SwipeManager;->keyboardJniStopInputAndCommitPinyin()V

    goto :goto_2

    :cond_openapp_plain
    invoke-static {p0}, Lswipe/FunctionManager;->handleAction(Ljava/lang/String;)V

    invoke-static {p0}, Lswipe/FunctionManager;->isCopyAction(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_skip_commit

    invoke-static {}, Lswipe/SwipeManager;->keyboardJniStopInputAndCommitPinyin()V

    :cond_skip_commit
    .line 351
    :cond_8
    goto :goto_2

    .line 352
    :cond_9
    invoke-static {p1, v2}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;I)V

    .line 353
    invoke-static {}, Lswipe/SwipeManager;->keyboardJniStopInputAndCommitPinyin()V

    .line 357
    :cond_a
    :goto_2
    sput-boolean v0, Lswipe/SwipeManager;->mSwipeProcessed:Z

    .line 358
    invoke-static {}, Lswipe/SwipeManager;->nmResetCurrentKeycode()V

    .line 359
    return-void
.end method

.method public static hasCustomKeyboardWallpaper()Z
    .locals 3

    .line 685
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "custom_keyboard_bg"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 686
    return v0

    .line 688
    :cond_0
    invoke-static {}, Lswipe/SwipeManager;->getWallpaperVideoPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 689
    const/4 v0, 0x1

    return v0

    .line 691
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getWallpaperFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 692
    :catchall_0
    move-exception v1

    .line 693
    return v0
.end method

.method private static hexAlpha(II)Ljava/lang/String;
    .locals 1

    .line 561
    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    .line 562
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 561
    const-string p1, "#%08X"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isBlurEnabled()Z
    .locals 2

    .line 665
    const-string v0, "blur_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 666
    const/4 v0, 0x1

    return v0

    .line 674
    :cond_0
    invoke-static {}, Lswipe/SwipeManager;->hasCustomKeyboardWallpaper()Z

    move-result v0

    return v0
.end method

.method public static isVoicePolishActive()Z
    .locals 3

    .line 91
    invoke-static {}, Lswipe/SwipeManager;->isVoicePolishOn()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 92
    return v1

    .line 94
    :cond_0
    const-string v0, "ai_voice_prompt"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    const-string v2, "none"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static isVoicePolishOn()Z
    .locals 2

    .line 87
    const-string v0, "ai_voice_polish"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static keyboardJniStopInputAndCommitPinyin()V
    .locals 1

    .line 763
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->stopInputAndCommitPinyin()V

    .line 764
    return-void
.end method

.method public static loadConfigToMemory()V
    .locals 9

    .line 211
    sget-object v0, Lswipe/SwipeManager;->keyCache:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 212
    invoke-static {}, Lswipe/SwipeManager;->getSwipePreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 213
    const-string v1, "initialized"

    const-string v2, "false"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "true"

    if-eqz v3, :cond_0

    .line 214
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 215
    const-string v5, "52"

    const-string v6, "copyall"

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 216
    const-string v5, "53"

    const-string v7, "cutall"

    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 217
    const-string v5, "54"

    const-string v8, "paste"

    invoke-interface {v3, v5, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 218
    const-string v5, "67"

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 219
    const-string v5, "88"

    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 220
    const-string v5, "86"

    invoke-interface {v3, v5, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 221
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 222
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 224
    :cond_0
    const-string v1, "english_single_char_mode"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Lswipe/SwipeManager;->nmSetEnglishSingleCharMode(Z)V

    .line 228
    :try_start_0
    const-string v1, "clipboard_count_limit"

    const-string v2, "2000"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    goto :goto_0

    .line 229
    :catch_0
    move-exception v1

    .line 230
    const/16 v1, 0x1f4

    .line 232
    :goto_0
    invoke-static {v1}, Lswipe/SwipeManager;->nmSetClipboardCountLimit(I)V

    .line 233
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 234
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 235
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 236
    sget-object v3, Lswipe/SwipeManager;->keyCache:Ljava/util/HashMap;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    :cond_1
    goto :goto_1

    .line 239
    :cond_2
    invoke-static {}, Lswipe/SwipeManager;->parseHandwritingColorConfig()V

    .line 240
    invoke-static {}, Lswipe/SwipeManager;->applySkinColorOverrides()V

    .line 241
    invoke-static {}, Lswipe/SwipeManager;->pushConfigToNative()V

    .line 242
    return-void
.end method

.method public static monetRestyleToggle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 566
    const-string v0, "dark"

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static nmGetCurrentKeycode()I
    .locals 1

    .line 728
    invoke-static {}, Lswipe/SwipeManager;->nmReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 729
    const/4 v0, 0x0

    return v0

    .line 731
    :cond_0
    invoke-static {}, Lswipe/NativeManager;->getCurrentKeycode()I

    move-result v0

    return v0
.end method

.method private static nmReady()Z
    .locals 1

    .line 710
    invoke-static {}, Lswipe/ProcUtil;->isMainProcess()Z

    move-result v0

    return v0
.end method

.method private static nmResetCurrentKeycode()V
    .locals 1

    .line 735
    invoke-static {}, Lswipe/SwipeManager;->nmReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 736
    return-void

    .line 738
    :cond_0
    invoke-static {}, Lswipe/NativeManager;->resetCurrentKeycode()V

    .line 739
    return-void
.end method

.method private static nmSetClipboardCountLimit(I)V
    .locals 1

    .line 749
    invoke-static {}, Lswipe/SwipeManager;->nmReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 750
    return-void

    .line 752
    :cond_0
    invoke-static {p0}, Lswipe/NativeManager;->setClipboardCountLimit(I)V

    .line 753
    return-void
.end method

.method private static nmSetColorOverride(Ljava/lang/String;II)V
    .locals 1

    .line 714
    invoke-static {}, Lswipe/SwipeManager;->nmReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 715
    return-void

    .line 717
    :cond_0
    invoke-static {p0, p1, p2}, Lswipe/NativeManager;->setColorOverride(Ljava/lang/String;II)V

    .line 718
    return-void
.end method

.method private static nmSetConfigCache(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 756
    invoke-static {}, Lswipe/SwipeManager;->nmReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 757
    return-void

    .line 759
    :cond_0
    invoke-static {p0, p1}, Lswipe/NativeManager;->setConfigCache(Ljava/lang/String;Ljava/lang/String;)V

    .line 760
    return-void
.end method

.method private static nmSetEnglishSingleCharMode(Z)V
    .locals 1

    .line 742
    invoke-static {}, Lswipe/SwipeManager;->nmReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 743
    return-void

    .line 745
    :cond_0
    invoke-static {p0}, Lswipe/NativeManager;->setEnglishSingleCharMode(Z)V

    .line 746
    return-void
.end method

.method private static nmSetSwipeInProgress(Z)V
    .locals 1

    .line 721
    invoke-static {}, Lswipe/SwipeManager;->nmReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 722
    return-void

    .line 724
    :cond_0
    invoke-static {p0}, Lswipe/NativeManager;->setSwipeInProgress(Z)V

    .line 725
    return-void
.end method

.method public static parseHandwritingColorConfig()V
    .locals 5

    .line 194
    sget-object v0, Lswipe/SwipeManager;->handwritingColorCacheLight:Ljava/util/HashMap;

    .line 195
    sget-object v1, Lswipe/SwipeManager;->handwritingColorCacheDark:Ljava/util/HashMap;

    .line 196
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 197
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 198
    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v2

    .line 199
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 200
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 201
    const-string v4, "ime_key_blue_clickable_bg_color"

    invoke-static {v0, v1, v3, v2, v4}, Lswipe/SwipeManager;->applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    const-string v4, "ime_key_blue_clickable_press_bg_color"

    invoke-static {v0, v1, v3, v2, v4}, Lswipe/SwipeManager;->applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    const-string v4, "ime_key_gray_clickable_bg_color"

    invoke-static {v0, v1, v3, v2, v4}, Lswipe/SwipeManager;->applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    const-string v4, "ime_key_gray_clickable_press_bg_color"

    invoke-static {v0, v1, v3, v2, v4}, Lswipe/SwipeManager;->applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    const-string v4, "ime_key_normal_bg_color"

    invoke-static {v0, v1, v3, v2, v4}, Lswipe/SwipeManager;->applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v4, "ime_key_normal_press_bg_color"

    invoke-static {v0, v1, v3, v2, v4}, Lswipe/SwipeManager;->applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    const-string v4, "ime_key_shadow_color"

    invoke-static {v0, v1, v3, v2, v4}, Lswipe/SwipeManager;->applyHandwritingColor(Ljava/util/HashMap;Ljava/util/HashMap;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    return-void
.end method

.method public static pushConfigToNative()V
    .locals 3

    .line 245
    sget-object v0, Lswipe/SwipeManager;->keyCache:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 246
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lswipe/SwipeManager;->nmSetConfigCache(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    goto :goto_0

    .line 248
    :cond_0
    return-void
.end method

.method public static readColorConf()Ljava/lang/String;
    .locals 5

    .line 362
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "skin_color_overrides.conf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 363
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "none"

    if-nez v1, :cond_0

    .line 364
    return-object v2

    .line 367
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 370
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 371
    if-nez v3, :cond_1

    .line 372
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 373
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 375
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 376
    goto :goto_0

    .line 377
    :catch_0
    move-exception v0

    .line 378
    return-object v2
.end method

.method public static resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 133
    if-eqz p0, :cond_4

    const-string v0, "monet:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 137
    :cond_0
    :try_start_0
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 138
    array-length v1, v0

    .line 139
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    .line 140
    return-object p0

    .line 142
    :cond_1
    const/4 v3, 0x1

    aget-object v3, v0, v3

    .line 143
    const/4 v4, 0x3

    const/16 v5, 0xff

    if-lt v1, v4, :cond_2

    aget-object v0, v0, v2

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    and-int/2addr v5, v0

    .line 144
    :cond_2
    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v0

    .line 145
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "color"

    const-string v4, "android"

    invoke-virtual {v1, v3, v2, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 146
    if-nez v1, :cond_3

    .line 147
    return-object p0

    .line 149
    :cond_3
    const-string v2, "#%08X"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    shl-int/lit8 v1, v5, 0x18

    or-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 150
    :catch_0
    move-exception v0

    .line 151
    return-object p0

    .line 134
    :cond_4
    :goto_0
    return-object p0
.end method

.method public static saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 251
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "none"

    if-eqz v0, :cond_0

    .line 252
    move-object p1, v1

    .line 254
    :cond_0
    invoke-static {}, Lswipe/SwipeManager;->getSwipePreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 255
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 256
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 258
    :cond_1
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 260
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 261
    const-string v0, "english_single_char_mode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 262
    const-string v0, "true"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lswipe/SwipeManager;->nmSetEnglishSingleCharMode(Z)V

    .line 264
    :cond_2
    const-string v0, "clipboard_count_limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 267
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 270
    goto :goto_1

    .line 268
    :catch_0
    move-exception v0

    .line 269
    const/16 v0, 0x1f4

    .line 271
    :goto_1
    invoke-static {v0}, Lswipe/SwipeManager;->nmSetClipboardCountLimit(I)V

    .line 273
    :cond_3
    invoke-static {p0, p1}, Lswipe/SwipeManager;->updateCache(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    const-string p1, "ime_key_"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 275
    invoke-static {}, Lswipe/SwipeManager;->parseHandwritingColorConfig()V

    .line 277
    :cond_4
    return-void
.end method

.method private static startDownload(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 1

    .line 768
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 769
    return-object p0
.end method

.method private static tryParseSkinColor(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 0

    .line 394
    :try_start_0
    invoke-static {p0}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 395
    :catchall_0
    move-exception p0

    .line 396
    const/4 p0, 0x0

    return-object p0
.end method

.method public static updateCache(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 280
    sget-object v0, Lswipe/SwipeManager;->keyCache:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    invoke-static {p0, p1}, Lswipe/SwipeManager;->nmSetConfigCache(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    return-void
.end method

.method public static writeColorConf(Ljava/lang/String;)V
    .locals 4

    .line 384
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    new-instance v1, Ljava/io/File;

    .line 385
    invoke-static {}, Lswipe/SwipeManager;->appContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "skin_color_overrides.conf"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 386
    invoke-virtual {v0, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 387
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 389
    goto :goto_0

    .line 388
    :catch_0
    move-exception p0

    .line 390
    :goto_0
    return-void
.end method
