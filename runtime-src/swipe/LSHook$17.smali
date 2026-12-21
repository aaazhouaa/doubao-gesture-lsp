.class public final synthetic Lswipe/LSHook$17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lswipe/LSHook$Before;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lswipe/LSHook;"
    method = "lambda$installCandidateEndingClickHooks$0"
    proto = "(Ljava/lang/Class;[Ljava/lang/Object;Lswipe/LSHook$Decision;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/Class;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Class;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lswipe/LSHook$17;->f$0:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final before([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lswipe/LSHook$17;->f$0:Ljava/lang/Class;

    invoke-static {v0, p1, p2}, Lswipe/LSHook;->lambda$installCandidateEndingClickHooks$0(Ljava/lang/Class;[Ljava/lang/Object;Lswipe/LSHook$Decision;)V

    return-void
.end method
