.class public final synthetic Lswipe/LSHook$PanelManager$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lswipe/LSHook$PanelManager;"
    method = "lambda$reconcilePosted$0"
    proto = "(Ljava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lswipe/LSHook$PanelManager$0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lswipe/LSHook$PanelManager$0;->f$0:Ljava/lang/String;

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->lambda$reconcilePosted$0(Ljava/lang/String;)V

    return-void
.end method
