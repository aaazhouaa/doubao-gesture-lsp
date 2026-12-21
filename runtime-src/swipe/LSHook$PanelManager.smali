.class final Lswipe/LSHook$PanelManager;
.super Ljava/lang/Object;
.source "LSHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/LSHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PanelManager"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lswipe/LSHook$PanelManager$Slot;
    }
.end annotation


# static fields
.field private static final ASR:Lswipe/LSHook$PanelManager$Slot;

.field private static final CLIP:Lswipe/LSHook$PanelManager$Slot;

.field private static final CUSTOM_TOOLBAR:Lswipe/LSHook$PanelManager$Slot;

.field static CUSTOM_TOOLBAR_CONTENT:Landroid/view/View; = null

.field private static final EMOJI:Lswipe/LSHook$PanelManager$Slot;

.field private static final HANDWRITE:Lswipe/LSHook$PanelManager$Slot;

.field private static final KEYBOARD:Lswipe/LSHook$PanelManager$Slot;

.field private static final LOOKUP:Lswipe/LSHook$PanelManager$Slot;

.field private static final PANEL:I = 0x46

.field private static final SLOTS:[Lswipe/LSHook$PanelManager$Slot;

.field private static final TOOLBOX:Lswipe/LSHook$PanelManager$Slot;

.field private static final WORD_SEG:Lswipe/LSHook$PanelManager$Slot;

.field private static assocDisabled:Z

.field private static barEnforced:Z

.field private static clipBlanked:Z

.field static phraseEditMode:Z

.field private static reconciling:Z

.field static searchMode:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 5303
    new-instance v0, Lswipe/LSHook$PanelManager$1;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$1;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->CUSTOM_TOOLBAR:Lswipe/LSHook$PanelManager$Slot;

    .line 5317
    new-instance v0, Lswipe/LSHook$PanelManager$2;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$2;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->TOOLBOX:Lswipe/LSHook$PanelManager$Slot;

    .line 5332
    new-instance v0, Lswipe/LSHook$PanelManager$3;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$3;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->WORD_SEG:Lswipe/LSHook$PanelManager$Slot;

    .line 5375
    new-instance v0, Lswipe/LSHook$PanelManager$4;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$4;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->LOOKUP:Lswipe/LSHook$PanelManager$Slot;

    .line 5390
    new-instance v0, Lswipe/LSHook$PanelManager$5;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$5;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->ASR:Lswipe/LSHook$PanelManager$Slot;

    .line 5407
    new-instance v0, Lswipe/LSHook$PanelManager$6;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$6;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->EMOJI:Lswipe/LSHook$PanelManager$Slot;

    .line 5424
    new-instance v0, Lswipe/LSHook$PanelManager$7;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$7;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->CLIP:Lswipe/LSHook$PanelManager$Slot;

    .line 5469
    new-instance v0, Lswipe/LSHook$PanelManager$8;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$8;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->HANDWRITE:Lswipe/LSHook$PanelManager$Slot;

    .line 5484
    new-instance v0, Lswipe/LSHook$PanelManager$9;

    invoke-direct {v0}, Lswipe/LSHook$PanelManager$9;-><init>()V

    sput-object v0, Lswipe/LSHook$PanelManager;->KEYBOARD:Lswipe/LSHook$PanelManager$Slot;

    .line 5498
    const/16 v0, 0x9

    new-array v0, v0, [Lswipe/LSHook$PanelManager$Slot;

    sget-object v1, Lswipe/LSHook$PanelManager;->CUSTOM_TOOLBAR:Lswipe/LSHook$PanelManager$Slot;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    sget-object v3, Lswipe/LSHook$PanelManager;->TOOLBOX:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    const/4 v1, 0x2

    sget-object v3, Lswipe/LSHook$PanelManager;->WORD_SEG:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    const/4 v1, 0x3

    sget-object v3, Lswipe/LSHook$PanelManager;->LOOKUP:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    const/4 v1, 0x4

    sget-object v3, Lswipe/LSHook$PanelManager;->ASR:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    sget-object v3, Lswipe/LSHook$PanelManager;->EMOJI:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    sget-object v3, Lswipe/LSHook$PanelManager;->CLIP:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    const/4 v1, 0x7

    sget-object v3, Lswipe/LSHook$PanelManager;->HANDWRITE:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    const/16 v1, 0x8

    sget-object v3, Lswipe/LSHook$PanelManager;->KEYBOARD:Lswipe/LSHook$PanelManager$Slot;

    aput-object v3, v0, v1

    sput-object v0, Lswipe/LSHook$PanelManager;->SLOTS:[Lswipe/LSHook$PanelManager$Slot;

    .line 5502
    sput-boolean v2, Lswipe/LSHook$PanelManager;->reconciling:Z

    .line 5505
    sput-boolean v2, Lswipe/LSHook$PanelManager;->barEnforced:Z

    .line 5508
    sput-boolean v2, Lswipe/LSHook$PanelManager;->clipBlanked:Z

    .line 5539
    sput-boolean v2, Lswipe/LSHook$PanelManager;->assocDisabled:Z

    .line 5576
    sput-boolean v2, Lswipe/LSHook$PanelManager;->searchMode:Z

    .line 5579
    sput-boolean v2, Lswipe/LSHook$PanelManager;->phraseEditMode:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 5196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lswipe/LSHook$PanelManager$Slot;
    .locals 1

    .line 5196
    sget-object v0, Lswipe/LSHook$PanelManager;->TOOLBOX:Lswipe/LSHook$PanelManager$Slot;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .locals 1

    .line 5196
    invoke-static {}, Lswipe/LSHook$PanelManager;->root()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Ljava/lang/Object;)Z
    .locals 0

    .line 5196
    invoke-static {p0}, Lswipe/LSHook$PanelManager;->isShown(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600()Lswipe/LSHook$PanelManager$Slot;
    .locals 1

    .line 5196
    sget-object v0, Lswipe/LSHook$PanelManager;->CLIP:Lswipe/LSHook$PanelManager$Slot;

    return-object v0
.end method

.method static synthetic access$700()Ljava/lang/Object;
    .locals 1

    .line 5196
    invoke-static {}, Lswipe/LSHook$PanelManager;->clipContainer()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static anyBarOccupyingVisible()Z
    .locals 6

    .line 5554
    sget-object v0, Lswipe/LSHook$PanelManager;->SLOTS:[Lswipe/LSHook$PanelManager$Slot;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 5555
    invoke-virtual {v4}, Lswipe/LSHook$PanelManager$Slot;->shown()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Lswipe/LSHook$PanelManager$Slot;->occupiesBar()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 5556
    const/4 v0, 0x1

    return v0

    .line 5554
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5559
    :cond_1
    return v2
.end method

.method static candidateBarNeeded()Z
    .locals 1

    .line 5589
    sget-boolean v0, Lswipe/LSHook$PanelManager;->searchMode:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lswipe/LSHook$PanelManager;->phraseEditMode:Z

    if-nez v0, :cond_1

    invoke-static {}, Lswipe/LSHook$PanelManager;->clipSearchOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static clipContainer()Ljava/lang/Object;
    .locals 2

    .line 5262
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#X0"

    invoke-static {}, Lswipe/LSHook$PanelManager;->root()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static clipSearchOpen()Z
    .locals 2

    .line 5275
    :try_start_0
    const-string v0, "swipe.ClipboardSearch"

    .line 5276
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a1"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 5277
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 5278
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->isShown(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 5279
    :catchall_0
    move-exception v0

    .line 5280
    const/4 v0, 0x0

    return v0
.end method

.method static interesting()Z
    .locals 1

    .line 5543
    sget-object v0, Lswipe/LSHook$PanelManager;->CLIP:Lswipe/LSHook$PanelManager$Slot;

    invoke-virtual {v0}, Lswipe/LSHook$PanelManager$Slot;->shown()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lswipe/LSHook$PanelManager;->WORD_SEG:Lswipe/LSHook$PanelManager$Slot;

    invoke-virtual {v0}, Lswipe/LSHook$PanelManager$Slot;->shown()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lswipe/LSHook$PanelManager;->CUSTOM_TOOLBAR:Lswipe/LSHook$PanelManager$Slot;

    invoke-virtual {v0}, Lswipe/LSHook$PanelManager$Slot;->shown()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static isAncestorOf(Lswipe/LSHook$PanelManager$Slot;Lswipe/LSHook$PanelManager$Slot;)Z
    .locals 4

    .line 5746
    invoke-virtual {p1}, Lswipe/LSHook$PanelManager$Slot;->childOf()Lswipe/LSHook$PanelManager$Slot;

    move-result-object p1

    .line 5747
    const/4 v0, 0x0

    move v1, v0

    .line 5748
    :goto_0
    if-eqz p1, :cond_1

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x8

    if-ge v1, v3, :cond_1

    .line 5749
    if-ne p1, p0, :cond_0

    .line 5750
    const/4 p0, 0x1

    return p0

    .line 5752
    :cond_0
    invoke-virtual {p1}, Lswipe/LSHook$PanelManager$Slot;->childOf()Lswipe/LSHook$PanelManager$Slot;

    move-result-object p1

    move v1, v2

    goto :goto_0

    .line 5754
    :cond_1
    return v0
.end method

.method private static isShown(Ljava/lang/Object;)Z
    .locals 1

    .line 5266
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$reconcilePosted$0(Ljava/lang/String;)V
    .locals 0

    .line 5599
    invoke-static {p0}, Lswipe/LSHook$PanelManager;->reconcile(Ljava/lang/String;)V

    return-void
.end method

.method private static names(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lswipe/LSHook$PanelManager$Slot;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 5758
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 5759
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lswipe/LSHook$PanelManager$Slot;

    .line 5760
    invoke-virtual {v1}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 5761
    goto :goto_0

    .line 5762
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static onCustomToolbarExited()V
    .locals 3

    .line 5525
    sget-boolean v0, Lswipe/LSHook$PanelManager;->assocDisabled:Z

    if-nez v0, :cond_0

    .line 5526
    return-void

    .line 5529
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "swipe.ThemeManager"

    const-string v2, "hasClipboardCandidate"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 5530
    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v1, "getKeyboardJni"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 5531
    if-eqz v0, :cond_1

    .line 5532
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setAssociationEnabled"

    invoke-static {v0, v2, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5535
    :cond_1
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/LSHook$PanelManager;->assocDisabled:Z

    .line 5536
    return-void
.end method

.method static only(Lswipe/LSHook$PanelManager$Slot;Ljava/lang/String;)V
    .locals 9

    .line 5616
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 5617
    sget-object v1, Lswipe/LSHook$PanelManager;->SLOTS:[Lswipe/LSHook$PanelManager$Slot;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    const-string v4, "LSHook"

    if-ge v3, v2, :cond_2

    aget-object v5, v1, v3

    .line 5619
    if-eq v5, p0, :cond_1

    invoke-virtual {v5}, Lswipe/LSHook$PanelManager$Slot;->shown()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {v5, p0}, Lswipe/LSHook$PanelManager;->isAncestorOf(Lswipe/LSHook$PanelManager$Slot;Lswipe/LSHook$PanelManager$Slot;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 5620
    goto :goto_1

    .line 5623
    :cond_0
    :try_start_0
    invoke-virtual {v5}, Lswipe/LSHook$PanelManager$Slot;->close()V

    .line 5624
    invoke-virtual {v5}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x20

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5627
    goto :goto_1

    .line 5625
    :catchall_0
    move-exception v6

    .line 5626
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[panel] only \u5173 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u5931\u8d25"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v6}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5617
    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5629
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 5630
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[panel] only("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") \u5173\u6389 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 5631
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 5630
    invoke-static {v4, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5633
    :cond_3
    return-void
.end method

.method static reconcile(Ljava/lang/String;)V
    .locals 13

    .line 5637
    const-string v0, "LSHook"

    sget-boolean v1, Lswipe/LSHook$PanelManager;->reconciling:Z

    if-eqz v1, :cond_0

    .line 5638
    return-void

    .line 5640
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lswipe/LSHook$PanelManager;->reconciling:Z

    .line 5642
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 5643
    nop

    .line 5644
    nop

    .line 5645
    sget-object v4, Lswipe/LSHook$PanelManager;->SLOTS:[Lswipe/LSHook$PanelManager$Slot;

    array-length v5, v4

    move v6, v2

    move v7, v6

    move v8, v7

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v9, v4, v6

    .line 5646
    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->shown()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 5647
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5648
    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->prio()I

    move-result v10

    const/16 v11, 0x46

    if-lt v10, v11, :cond_1

    move v10, v1

    goto :goto_1

    :cond_1
    move v10, v2

    :goto_1
    or-int/2addr v7, v10

    .line 5649
    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->occupiesBar()Z

    move-result v9

    or-int/2addr v8, v9

    .line 5645
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 5655
    :cond_3
    sget-boolean v4, Lswipe/LSHook$PanelManager;->clipBlanked:Z

    if-eqz v4, :cond_4

    sget-object v4, Lswipe/LSHook$PanelManager;->WORD_SEG:Lswipe/LSHook$PanelManager$Slot;

    invoke-virtual {v4}, Lswipe/LSHook$PanelManager$Slot;->shown()Z

    move-result v4

    if-nez v4, :cond_4

    .line 5656
    sget-object v4, Lswipe/LSHook$PanelManager;->CLIP:Lswipe/LSHook$PanelManager$Slot;

    invoke-virtual {v4}, Lswipe/LSHook$PanelManager$Slot;->unblank()V

    .line 5657
    sput-boolean v2, Lswipe/LSHook$PanelManager;->clipBlanked:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 5667
    :cond_4
    const-string v4, "\uff09"

    const-string v5, "com.bytedance.android.doubaoime.KeyboardJni"

    if-eqz v8, :cond_5

    .line 5668
    :try_start_1
    const-string v6, "showToolbar"

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v6, v8}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5669
    sget-boolean v6, Lswipe/LSHook$PanelManager;->barEnforced:Z

    if-nez v6, :cond_6

    .line 5670
    sput-boolean v1, Lswipe/LSHook$PanelManager;->barEnforced:Z

    .line 5671
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[panel] \u9762\u677f\u5728\u663e\u793a \u2192 \u6536\u8d77\u5019\u9009\u680f\uff08"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " \u53ef\u89c1 "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 5672
    invoke-static {v3}, Lswipe/LSHook$PanelManager;->names(Ljava/util/List;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 5671
    invoke-static {v0, v6}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 5675
    :cond_5
    sput-boolean v2, Lswipe/LSHook$PanelManager;->barEnforced:Z

    .line 5682
    :cond_6
    :goto_2
    sget-object v6, Lswipe/LSHook$PanelManager;->CUSTOM_TOOLBAR:Lswipe/LSHook$PanelManager$Slot;

    invoke-interface {v3, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    .line 5683
    if-eqz v6, :cond_7

    sget-boolean v8, Lswipe/LSHook$PanelManager;->assocDisabled:Z

    if-nez v8, :cond_7

    .line 5684
    const-string v6, "getKeyboardJni"

    invoke-static {v5, v6}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 5685
    if-eqz v5, :cond_8

    .line 5686
    const-string v6, "setAssociationEnabled"

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v6, v8}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5687
    sput-boolean v1, Lswipe/LSHook$PanelManager;->assocDisabled:Z

    .line 5688
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[panel] \u5b9a\u5236\u5de5\u5177\u680f\u5728\u663e\u793a \u2192 \u5173\u8054\u60f3\uff08"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 5690
    :cond_7
    if-nez v6, :cond_8

    sget-boolean v4, Lswipe/LSHook$PanelManager;->assocDisabled:Z

    if-eqz v4, :cond_8

    .line 5696
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "customtb_exit/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lswipe/LSHook;->restoreUiState(Ljava/lang/String;)V

    goto :goto_4

    .line 5690
    :cond_8
    :goto_3
    nop

    .line 5698
    :goto_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-gt v4, v1, :cond_9

    .line 5740
    sput-boolean v2, Lswipe/LSHook$PanelManager;->reconciling:Z

    .line 5699
    return-void

    .line 5701
    :cond_9
    const-string v4, ") \u53ef\u89c1 "

    const-string v5, "[panel] reconcile("

    if-nez v7, :cond_a

    .line 5702
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v3}, Lswipe/LSHook$PanelManager;->names(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\uff1a\u53ea\u6709\u57fa\u5e95\u91cd\u53e0\uff0c\u4e0d\u63d2\u624b"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 5740
    sput-boolean v2, Lswipe/LSHook$PanelManager;->reconciling:Z

    .line 5704
    return-void

    .line 5706
    :cond_a
    :try_start_3
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lswipe/LSHook$PanelManager$Slot;

    .line 5707
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lswipe/LSHook$PanelManager$Slot;

    .line 5708
    invoke-virtual {v8}, Lswipe/LSHook$PanelManager$Slot;->prio()I

    move-result v9

    invoke-virtual {v6}, Lswipe/LSHook$PanelManager$Slot;->prio()I

    move-result v10

    if-le v9, v10, :cond_b

    .line 5709
    move-object v6, v8

    .line 5711
    :cond_b
    goto :goto_5

    .line 5712
    :cond_c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 5713
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_d
    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_11

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lswipe/LSHook$PanelManager$Slot;

    .line 5714
    if-eq v9, v6, :cond_f

    invoke-static {v9, v6}, Lswipe/LSHook$PanelManager;->isAncestorOf(Lswipe/LSHook$PanelManager$Slot;Lswipe/LSHook$PanelManager$Slot;)Z

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v10, :cond_e

    goto :goto_8

    .line 5729
    :cond_e
    :try_start_4
    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->close()V

    .line 5730
    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v11, 0x20

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 5733
    goto :goto_7

    .line 5731
    :catchall_0
    move-exception v10

    .line 5732
    :try_start_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[panel] \u5173 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " \u5931\u8d25"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9, v10}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5734
    :goto_7
    goto :goto_6

    .line 5718
    :cond_f
    :goto_8
    if-eq v9, v6, :cond_d

    .line 5719
    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->blank()V

    .line 5720
    sget-object v10, Lswipe/LSHook$PanelManager;->CLIP:Lswipe/LSHook$PanelManager$Slot;

    if-ne v9, v10, :cond_10

    .line 5721
    sput-boolean v1, Lswipe/LSHook$PanelManager;->clipBlanked:Z

    .line 5723
    :cond_10
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ") \u4fdd\u7559 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v6}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u7684\u7956\u5148 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 5724
    invoke-virtual {v9}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\uff08\u6e05\u7a7a\u5185\u5bb9\u8ba9\u4f4d\uff09"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 5723
    invoke-static {v0, v9}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 5735
    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v3}, Lswipe/LSHook$PanelManager;->names(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u2192 \u4fdd\u7559 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 5736
    invoke-virtual {v6}, Lswipe/LSHook$PanelManager$Slot;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\uff0c\u5173\u6389 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5735
    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_9

    .line 5737
    :catchall_1
    move-exception v1

    .line 5738
    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[panel] reconcile \u5931\u8d25("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, ")"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 5740
    :goto_9
    sput-boolean v2, Lswipe/LSHook$PanelManager;->reconciling:Z

    .line 5741
    nop

    .line 5742
    return-void

    .line 5740
    :catchall_2
    move-exception p0

    sput-boolean v2, Lswipe/LSHook$PanelManager;->reconciling:Z

    .line 5741
    throw p0
.end method

.method static reconcilePosted(Ljava/lang/String;)V
    .locals 2

    .line 5597
    invoke-static {}, Lswipe/LSHook$PanelManager;->root()Ljava/lang/Object;

    move-result-object v0

    .line 5598
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 5599
    check-cast v0, Landroid/view/View;

    new-instance v1, Lswipe/LSHook$PanelManager$0;

    invoke-direct {v1, p0}, Lswipe/LSHook$PanelManager$0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 5601
    :cond_0
    invoke-static {p0}, Lswipe/LSHook$PanelManager;->reconcile(Ljava/lang/String;)V

    .line 5603
    :goto_0
    return-void
.end method

.method private static root()Ljava/lang/Object;
    .locals 2

    .line 5246
    nop

    .line 5247
    const-string v0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {v0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 5246
    const-string v1, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v1, v0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static unblankClipIfStale(Ljava/lang/String;)V
    .locals 2

    .line 5252
    sget-boolean v0, Lswipe/LSHook$PanelManager;->clipBlanked:Z

    if-nez v0, :cond_0

    .line 5253
    return-void

    .line 5255
    :cond_0
    sget-object v0, Lswipe/LSHook$PanelManager;->CLIP:Lswipe/LSHook$PanelManager$Slot;

    invoke-virtual {v0}, Lswipe/LSHook$PanelManager$Slot;->unblank()V

    .line 5256
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/LSHook$PanelManager;->clipBlanked:Z

    .line 5257
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[panel] \u526a\u8d34\u677f\u5bb9\u5668\u5185\u5bb9\u8fd8\u539f\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5258
    return-void
.end method
