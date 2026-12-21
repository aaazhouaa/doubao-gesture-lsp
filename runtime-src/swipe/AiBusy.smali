.class public Lswipe/AiBusy;
.super Ljava/lang/Object;
.source "AiBusy.java"


# static fields
.field private static final DELAY_MS:J = 0x258L

.field private static final H:Landroid/os/Handler;

.field private static final SHOW:Ljava/lang/Runnable;

.field private static sCtx:Landroid/content/Context;

.field private static sToast:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lswipe/AiBusy;->H:Landroid/os/Handler;

    .line 33
    new-instance v0, Lswipe/AiBusy$1;

    invoke-direct {v0}, Lswipe/AiBusy$1;-><init>()V

    sput-object v0, Lswipe/AiBusy;->SHOW:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .locals 1

    .line 24
    sget-object v0, Lswipe/AiBusy;->sCtx:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100()Landroid/widget/Toast;
    .locals 1

    .line 24
    sget-object v0, Lswipe/AiBusy;->sToast:Landroid/widget/Toast;

    return-object v0
.end method

.method static synthetic access$102(Landroid/widget/Toast;)Landroid/widget/Toast;
    .locals 0

    .line 24
    sput-object p0, Lswipe/AiBusy;->sToast:Landroid/widget/Toast;

    return-object p0
.end method

.method static synthetic access$200()V
    .locals 0

    .line 24
    invoke-static {}, Lswipe/AiBusy;->doHide()V

    return-void
.end method

.method private static doHide()V
    .locals 2

    .line 67
    sget-object v0, Lswipe/AiBusy;->H:Landroid/os/Handler;

    sget-object v1, Lswipe/AiBusy;->SHOW:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 68
    sget-object v0, Lswipe/AiBusy;->sToast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 69
    sget-object v0, Lswipe/AiBusy;->sToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 70
    const/4 v0, 0x0

    sput-object v0, Lswipe/AiBusy;->sToast:Landroid/widget/Toast;

    .line 72
    :cond_0
    return-void
.end method

.method public static hide()V
    .locals 2

    .line 54
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 55
    invoke-static {}, Lswipe/AiBusy;->doHide()V

    goto :goto_0

    .line 57
    :cond_0
    sget-object v0, Lswipe/AiBusy;->H:Landroid/os/Handler;

    new-instance v1, Lswipe/AiBusy$2;

    invoke-direct {v1}, Lswipe/AiBusy$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 64
    :goto_0
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .locals 3

    .line 47
    sput-object p0, Lswipe/AiBusy;->sCtx:Landroid/content/Context;

    .line 48
    sget-object p0, Lswipe/AiBusy;->H:Landroid/os/Handler;

    sget-object v0, Lswipe/AiBusy;->SHOW:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 49
    sget-object p0, Lswipe/AiBusy;->H:Landroid/os/Handler;

    sget-object v0, Lswipe/AiBusy;->SHOW:Ljava/lang/Runnable;

    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 50
    return-void
.end method
