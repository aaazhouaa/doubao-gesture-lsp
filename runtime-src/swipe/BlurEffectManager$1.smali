.class Lswipe/BlurEffectManager$1;
.super Ljava/lang/Object;
.source "BlurEffectManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/BlurEffectManager;->applyBlurEffect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 215
    invoke-static {}, Lswipe/BlurEffectManager;->applyBlurEffect()V

    .line 216
    return-void
.end method
