.class Lswipe/SwipeSettingsUI$WebServerCopyClick;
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
    name = "WebServerCopyClick"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 3436
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3437
    iput-object p1, p0, Lswipe/SwipeSettingsUI$WebServerCopyClick;->context:Landroid/content/Context;

    .line 3438
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 3442
    invoke-static {}, Lswipe/WebServer;->getPrimaryUrl()Ljava/lang/String;

    move-result-object p1

    .line 3443
    nop

    .line 3448
    iget-object p2, p0, Lswipe/SwipeSettingsUI$WebServerCopyClick;->context:Landroid/content/Context;

    .line 3443
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 3444
    const-string p1, "\u670d\u52a1\u5668\u672a\u542f\u52a8"

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 3445
    return-void

    .line 3448
    :cond_0
    :try_start_0
    const-string v1, "clipboard"

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/ClipboardManager;

    .line 3449
    const-string v1, "dbi-web"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 3450
    iget-object p1, p0, Lswipe/SwipeSettingsUI$WebServerCopyClick;->context:Landroid/content/Context;

    const-string p2, "\u5730\u5740\u5df2\u590d\u5236"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3453
    goto :goto_0

    .line 3451
    :catchall_0
    move-exception p1

    .line 3452
    iget-object p2, p0, Lswipe/SwipeSettingsUI$WebServerCopyClick;->context:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u590d\u5236\u5931\u8d25\uff1a"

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

    .line 3454
    :goto_0
    return-void
.end method
