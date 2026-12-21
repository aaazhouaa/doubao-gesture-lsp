.class public Lswipe/JellyCurve;
.super Ljava/lang/Object;
.source "JellyCurve.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# instance fields
.field private amp:F


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    nop

    .line 13
    const/high16 v0, 0x3f000000    # 0.5f

    :try_start_0
    const-string v1, "key_jelly_scale"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    const v2, 0x3f4ccccd    # 0.8f

    cmpl-float v2, v1, v2

    if-gtz v2, :cond_1

    const v2, 0x3dcccccd    # 0.1f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    .line 15
    :cond_1
    :goto_0
    nop

    .line 17
    :goto_1
    nop

    .line 19
    goto :goto_2

    .line 18
    :catch_0
    move-exception v1

    .line 20
    :goto_2
    iput v0, p0, Lswipe/JellyCurve;->amp:F

    .line 21
    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 6

    .line 25
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    float-to-double v0, p1

    .line 29
    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    mul-double/2addr v2, v0

    neg-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x4026000000000000L    # 11.0

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v2, v0

    iget p1, p0, Lswipe/JellyCurve;->amp:F

    float-to-double v0, p1

    mul-double/2addr v2, v0

    double-to-float p1, v2

    return p1

    .line 26
    :cond_1
    :goto_0
    return v0
.end method
