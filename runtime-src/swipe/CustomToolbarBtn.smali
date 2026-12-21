.class public Lswipe/CustomToolbarBtn;
.super Ljava/lang/Object;
.source "CustomToolbarBtn.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final action:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lswipe/CustomToolbarBtn;->action:Ljava/lang/String;

    .line 12
    return-void
.end method

.method private static enumOrdinal(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    .line 44
    const/4 v0, -0x1

    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object p0

    .line 45
    if-nez p0, :cond_0

    .line 46
    return v0

    .line 48
    :cond_0
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 49
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 50
    return v1

    .line 48
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_2
    goto :goto_1

    .line 53
    :catchall_0
    move-exception p0

    .line 55
    :goto_1
    return v0
.end method

.method private static vibrateKey()V
    .locals 3

    .line 29
    :try_start_0
    const-string v0, "com.bytedance.android.input.keyboard.UserInteractiveManagerNext$KeySound"

    const-string v1, "NONE"

    invoke-static {v0, v1}, Lswipe/CustomToolbarBtn;->enumOrdinal(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 31
    const-string v1, "com.bytedance.android.input.keyboard.UserInteractiveManagerNext$KeyVibrate"

    const-string v2, "FUNCTION"

    invoke-static {v1, v2}, Lswipe/CustomToolbarBtn;->enumOrdinal(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 33
    if-ltz v0, :cond_1

    if-gez v1, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    invoke-static {v0, v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->PlayKeyClick(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    goto :goto_1

    .line 34
    :cond_1
    :goto_0
    return-void

    .line 37
    :catchall_0
    move-exception v0

    .line 39
    :goto_1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 16
    invoke-static {}, Lswipe/CustomToolbarBtn;->vibrateKey()V

    .line 17
    iget-object p1, p0, Lswipe/CustomToolbarBtn;->action:Ljava/lang/String;

    invoke-static {p1}, Lswipe/CustomToolbar;->handleButton(Ljava/lang/String;)V

    .line 18
    return-void
.end method
