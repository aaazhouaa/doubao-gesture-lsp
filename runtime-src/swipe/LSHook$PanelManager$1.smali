.class Lswipe/LSHook$PanelManager$1;
.super Lswipe/LSHook$PanelManager$Slot;
.source "LSHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/LSHook$PanelManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    .line 5303
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lswipe/LSHook$PanelManager$Slot;-><init>(Lswipe/LSHook$1;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    .line 5312
    const-string v0, "LSHook"

    const-string v1, "[panel] CUSTOM_TOOLBAR \u88ab\u8981\u6c42\u5173\u95ed\uff08\u4e0d\u5904\u7406\uff0c\u4ea4\u7ed9 app\uff09"

    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5313
    return-void
.end method

.method name()Ljava/lang/String;
    .locals 1

    .line 5304
    const-string v0, "CUSTOM_TOOLBAR"

    return-object v0
.end method

.method prio()I
    .locals 1

    .line 5305
    const/16 v0, 0x6e

    return v0
.end method

.method shown()Z
    .locals 1

    .line 5307
    sget-object v0, Lswipe/LSHook$PanelManager;->CUSTOM_TOOLBAR_CONTENT:Landroid/view/View;

    .line 5308
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
