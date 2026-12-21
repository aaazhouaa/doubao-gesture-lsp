.class Lswipe/BlurEffectManager$3;
.super Ljava/lang/Object;
.source "BlurEffectManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/BlurEffectManager;->startGrainDynamicUpdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 539
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 542
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/BlurEffectManager;->sGrainIsUpdating:Z

    .line 543
    invoke-static {}, Lswipe/BlurEffectManager;->updateGrain()V

    .line 544
    invoke-static {}, Lswipe/BlurEffectManager;->startGrainDynamicUpdate()V

    .line 545
    return-void
.end method
