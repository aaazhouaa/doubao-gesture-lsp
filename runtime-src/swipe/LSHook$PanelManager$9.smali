.class Lswipe/LSHook$PanelManager$9;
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

    .line 5484
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lswipe/LSHook$PanelManager$Slot;-><init>(Lswipe/LSHook$1;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 3

    .line 5491
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "swipe.ThemeManager"

    const-string v2, "setKeyboardVisible"

    invoke-static {v1, v2, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5492
    return-void
.end method

.method name()Ljava/lang/String;
    .locals 1

    .line 5485
    const-string v0, "KEYBOARD"

    return-object v0
.end method

.method prio()I
    .locals 1

    .line 5486
    const/16 v0, 0xa

    return v0
.end method

.method shown()Z
    .locals 2

    .line 5488
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->access$500(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
