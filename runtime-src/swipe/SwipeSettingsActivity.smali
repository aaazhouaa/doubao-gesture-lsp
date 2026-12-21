.class public Lswipe/SwipeSettingsActivity;
.super Landroid/app/Activity;
.source "SwipeSettingsActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .locals 2

    .line 18
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lswipe/SwipeSettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 19
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 36
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 37
    const/16 v0, 0x1389

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 38
    if-nez p3, :cond_0

    .line 39
    const-string p1, "\u672a\u9009\u62e9\u6587\u4ef6\u6216\u64cd\u4f5c\u5df2\u53d6\u6d88"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 43
    :cond_0
    sput-object p0, Lswipe/SwipeSettingsUI$SafHelper;->pendingActivity:Landroid/app/Activity;

    .line 44
    invoke-static {p3}, Lswipe/SwipeSettingsUI$SafHelper;->handleResult(Landroid/content/Intent;)Ljava/lang/String;

    .line 47
    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 23
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-static {p0}, Lswipe/SwipeSettingsUI;->createSettingsUI(Landroid/app/Activity;)V

    .line 25
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 30
    invoke-static {}, Lswipe/SwipeSettingsUI;->clearStaticRefs()V

    .line 31
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 32
    return-void
.end method
