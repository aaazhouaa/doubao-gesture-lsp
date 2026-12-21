.class Lswipe/FunctionManager$1;
.super Ljava/lang/Object;
.source "FunctionManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/FunctionManager;->Clipboard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 53
    const/16 v0, 0x28

    invoke-static {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->DoFunctionKey(I)V

    .line 54
    return-void
.end method
