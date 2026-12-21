.class public Lswipe/SwipeSettingsUI$ToolbarAddButtonClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ToolbarAddButtonClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1795
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1796
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarAddButtonClick;->ctx:Landroid/content/Context;

    .line 1797
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1801
    const/4 p1, 0x1

    move v0, p1

    :goto_0
    const/16 v1, 0xc

    if-gt v0, v1, :cond_1

    .line 1802
    const-string v1, "_func"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1803
    const-string v2, "_text"

    invoke-static {v0, v2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1804
    const-string v3, "_icon"

    invoke-static {v0, v3}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1805
    const-string v4, "none"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1806
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarAddButtonClick;->ctx:Landroid/content/Context;

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showToolbarButtonDialog(Landroid/content/Context;I)V

    .line 1807
    return-void

    .line 1801
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1810
    :cond_1
    iget-object v0, p0, Lswipe/SwipeSettingsUI$ToolbarAddButtonClick;->ctx:Landroid/content/Context;

    const-string v1, "\u5de5\u5177\u6761\u6309\u94ae\u5df2\u6ee1\uff08\u6700\u591a12\u4e2a\uff09\uff0c\u8bf7\u5148\u6e05\u9664\u4e0d\u9700\u8981\u7684\u6309\u94ae"

    invoke-static {v0, v1, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1811
    return-void
.end method
