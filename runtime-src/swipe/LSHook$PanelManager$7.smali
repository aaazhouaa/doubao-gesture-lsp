.class Lswipe/LSHook$PanelManager$7;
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

    .line 5424
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lswipe/LSHook$PanelManager$Slot;-><init>(Lswipe/LSHook$1;)V

    return-void
.end method


# virtual methods
.method blank()V
    .locals 3

    .line 5452
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$700()Ljava/lang/Object;

    move-result-object v0

    .line 5453
    if-eqz v0, :cond_0

    .line 5454
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "h"

    invoke-static {v0, v2, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5455
    const-string v0, "LSHook"

    const-string v1, "[panel] \u526a\u8d34\u677f\u5bb9\u5668\u4fdd\u7559\u53ef\u89c1\u3001\u5185\u5bb9\u5df2\u6e05\u7a7a\uff08\u8ba9\u4f4d\u7ed9\u62c6\u8bcd\u9762\u677f\uff09"

    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5457
    :cond_0
    return-void
.end method

.method close()V
    .locals 2

    .line 5437
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v0

    .line 5438
    if-eqz v0, :cond_0

    .line 5439
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lswipe/LSHook;->ivrShowClipboardHistory(Ljava/lang/Object;Z)V

    .line 5440
    invoke-static {v0, v1, v1, v1}, Lswipe/LSHook;->ivrShowClipboardPhrase(Ljava/lang/Object;ZIZ)V

    .line 5442
    :cond_0
    return-void
.end method

.method name()Ljava/lang/String;
    .locals 1

    .line 5425
    const-string v0, "CLIP"

    return-object v0
.end method

.method occupiesBar()Z
    .locals 1

    .line 5431
    invoke-static {}, Lswipe/LSHook$PanelManager;->candidateBarNeeded()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method prio()I
    .locals 1

    .line 5426
    const/16 v0, 0x46

    return v0
.end method

.method shown()Z
    .locals 2

    .line 5434
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#X0"

    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->access$500(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method unblank()V
    .locals 3

    .line 5460
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$700()Ljava/lang/Object;

    move-result-object v0

    .line 5461
    if-eqz v0, :cond_0

    .line 5462
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "h"

    invoke-static {v0, v2, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5463
    const-string v0, "LSHook"

    const-string v1, "[panel] \u526a\u8d34\u677f\u5bb9\u5668\u5185\u5bb9\u5df2\u8fd8\u539f"

    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5465
    :cond_0
    return-void
.end method
