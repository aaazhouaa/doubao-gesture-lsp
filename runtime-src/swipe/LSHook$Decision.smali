.class public final Lswipe/LSHook$Decision;
.super Ljava/lang/Object;
.source "LSHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/LSHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Decision"
.end annotation


# instance fields
.field public handled:Z

.field public value:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(Ljava/lang/Object;)V
    .locals 1

    .line 103
    const/4 v0, 0x1

    iput-boolean v0, p0, Lswipe/LSHook$Decision;->handled:Z

    .line 104
    iput-object p1, p0, Lswipe/LSHook$Decision;->value:Ljava/lang/Object;

    .line 105
    return-void
.end method
