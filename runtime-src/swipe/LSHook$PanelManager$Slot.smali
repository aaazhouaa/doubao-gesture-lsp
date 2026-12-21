.class abstract Lswipe/LSHook$PanelManager$Slot;
.super Ljava/lang/Object;
.source "LSHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/LSHook$PanelManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "Slot"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lswipe/LSHook$1;)V
    .locals 0

    .line 5199
    invoke-direct {p0}, Lswipe/LSHook$PanelManager$Slot;-><init>()V

    return-void
.end method


# virtual methods
.method blank()V
    .locals 0

    .line 5239
    return-void
.end method

.method childOf()Lswipe/LSHook$PanelManager$Slot;
    .locals 1

    .line 5231
    const/4 v0, 0x0

    return-object v0
.end method

.method abstract close()V
.end method

.method abstract name()Ljava/lang/String;
.end method

.method occupiesBar()Z
    .locals 1

    .line 5219
    const/4 v0, 0x0

    return v0
.end method

.method abstract prio()I
.end method

.method abstract shown()Z
.end method

.method unblank()V
    .locals 0

    .line 5242
    return-void
.end method
