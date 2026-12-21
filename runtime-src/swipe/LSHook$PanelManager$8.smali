.class Lswipe/LSHook$PanelManager$8;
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

    .line 5469
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lswipe/LSHook$PanelManager$Slot;-><init>(Lswipe/LSHook$1;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    .line 5476
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S0"

    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 5477
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 5478
    check-cast v0, Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 5480
    :cond_0
    return-void
.end method

.method name()Ljava/lang/String;
    .locals 1

    .line 5470
    const-string v0, "HANDWRITE"

    return-object v0
.end method

.method prio()I
    .locals 1

    .line 5471
    const/16 v0, 0xa

    return v0
.end method

.method shown()Z
    .locals 2

    .line 5473
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S0"

    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->access$500(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
