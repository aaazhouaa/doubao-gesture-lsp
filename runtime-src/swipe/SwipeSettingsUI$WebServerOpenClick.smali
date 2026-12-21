.class Lswipe/SwipeSettingsUI$WebServerOpenClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "WebServerOpenClick"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 3461
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3462
    iput-object p1, p0, Lswipe/SwipeSettingsUI$WebServerOpenClick;->context:Landroid/content/Context;

    .line 3463
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 3467
    invoke-static {}, Lswipe/WebServer;->getLoopbackUrl()Ljava/lang/String;

    move-result-object p1

    .line 3468
    if-nez p1, :cond_0

    .line 3469
    invoke-static {}, Lswipe/WebServer;->getPrimaryUrl()Ljava/lang/String;

    move-result-object p1

    .line 3471
    :cond_0
    if-nez p1, :cond_1

    .line 3472
    iget-object p1, p0, Lswipe/SwipeSettingsUI$WebServerOpenClick;->context:Landroid/content/Context;

    const-string p2, "\u670d\u52a1\u5668\u672a\u542f\u52a8"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 3473
    return-void

    .line 3476
    :cond_1
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 3477
    const/high16 p1, 0x10000000

    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3478
    iget-object p1, p0, Lswipe/SwipeSettingsUI$WebServerOpenClick;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3481
    goto :goto_0

    .line 3479
    :catchall_0
    move-exception p1

    .line 3480
    iget-object p2, p0, Lswipe/SwipeSettingsUI$WebServerOpenClick;->context:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6253\u5f00\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 3482
    :goto_0
    return-void
.end method
