.class public Lswipe/JellySlot;
.super Ljava/lang/Object;
.source "JellySlot.java"


# instance fields
.field public anim:Landroid/animation/ValueAnimator;

.field public rect:Landroid/graphics/Rect;

.field public tilt:F

.field public touchX:I

.field public touchY:I

.field public w:F


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lswipe/JellySlot;->rect:Landroid/graphics/Rect;

    .line 18
    return-void
.end method
