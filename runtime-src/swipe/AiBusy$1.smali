.class Lswipe/AiBusy$1;
.super Ljava/lang/Object;
.source "AiBusy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/AiBusy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 36
    invoke-static {}, Lswipe/AiBusy;->access$000()Landroid/content/Context;

    move-result-object v0

    .line 37
    if-nez v0, :cond_0

    .line 38
    return-void

    .line 40
    :cond_0
    const-string v1, "AI \u5904\u7406\u4e2d\u2026"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-static {v0}, Lswipe/AiBusy;->access$102(Landroid/widget/Toast;)Landroid/widget/Toast;

    .line 41
    invoke-static {}, Lswipe/AiBusy;->access$100()Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 42
    return-void
.end method
