.class Lswipe/LSHook$PanelManager$2;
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

    .line 5317
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lswipe/LSHook$PanelManager$Slot;-><init>(Lswipe/LSHook$1;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 3

    .line 5324
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v0

    .line 5325
    if-eqz v0, :cond_0

    .line 5326
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v2, 0x0

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K0"

    invoke-static {v2, v0, v1}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5328
    :cond_0
    return-void
.end method

.method name()Ljava/lang/String;
    .locals 1

    .line 5318
    const-string v0, "TOOLBOX"

    return-object v0
.end method

.method prio()I
    .locals 1

    .line 5319
    const/16 v0, 0x64

    return v0
.end method

.method shown()Z
    .locals 2

    .line 5321
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#Y0"

    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->access$500(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
