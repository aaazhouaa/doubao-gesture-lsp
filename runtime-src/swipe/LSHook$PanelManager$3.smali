.class Lswipe/LSHook$PanelManager$3;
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

    .line 5332
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lswipe/LSHook$PanelManager$Slot;-><init>(Lswipe/LSHook$1;)V

    return-void
.end method


# virtual methods
.method childOf()Lswipe/LSHook$PanelManager$Slot;
    .locals 6

    .line 5350
    const-string v0, "w8.l#b"

    invoke-static {v0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 5351
    instance-of v1, v0, Landroid/view/View;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 5352
    return-object v2

    .line 5354
    :cond_0
    nop

    .line 5355
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$400()Ljava/lang/Object;

    move-result-object v1

    .line 5354
    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#X0"

    invoke-static {v3, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 5356
    instance-of v3, v1, Landroid/view/View;

    if-nez v3, :cond_1

    .line 5357
    return-object v2

    .line 5359
    :cond_1
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 5360
    const/4 v3, 0x0

    .line 5361
    :goto_0
    instance-of v4, v0, Landroid/view/View;

    if-eqz v4, :cond_3

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0x10

    if-ge v3, v5, :cond_3

    .line 5362
    if-ne v0, v1, :cond_2

    .line 5363
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$600()Lswipe/LSHook$PanelManager$Slot;

    move-result-object v0

    return-object v0

    .line 5365
    :cond_2
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move v3, v4

    goto :goto_0

    .line 5367
    :cond_3
    return-object v2
.end method

.method close()V
    .locals 2

    .line 5370
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "w8.l#a"

    invoke-static {v1, v0}, Lswipe/LSHook;->callAppStaticResolved(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5371
    return-void
.end method

.method name()Ljava/lang/String;
    .locals 1

    .line 5333
    const-string v0, "WORD_SEG"

    return-object v0
.end method

.method occupiesBar()Z
    .locals 1

    .line 5335
    const/4 v0, 0x1

    return v0
.end method

.method prio()I
    .locals 1

    .line 5334
    const/16 v0, 0x5a

    return v0
.end method

.method shown()Z
    .locals 3

    .line 5337
    const-string v0, "w8.l#b"

    invoke-static {v0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 5338
    instance-of v1, v0, Landroid/view/View;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 5339
    return v2

    .line 5344
    :cond_0
    check-cast v0, Landroid/view/View;

    .line 5345
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method
