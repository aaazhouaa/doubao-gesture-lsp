.class Lswipe/FunctionManager$2;
.super Ljava/lang/Object;
.source "FunctionManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/FunctionManager;->CommonPhrase()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 62
    const/16 v0, 0x1d

    invoke-static {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->DoFunctionKey(I)V

    .line 63
    return-void
.end method
