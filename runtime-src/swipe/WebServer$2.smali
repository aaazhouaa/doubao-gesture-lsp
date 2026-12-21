.class Lswipe/WebServer$2;
.super Ljava/lang/Object;
.source "WebServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/WebServer;->acceptLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lswipe/WebServer;

.field final synthetic val$s:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lswipe/WebServer;Ljava/net/Socket;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 281
    iput-object p2, p0, Lswipe/WebServer$2;->val$s:Ljava/net/Socket;

    iput-object p1, p0, Lswipe/WebServer$2;->this$0:Lswipe/WebServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 284
    iget-object v0, p0, Lswipe/WebServer$2;->this$0:Lswipe/WebServer;

    iget-object v1, p0, Lswipe/WebServer$2;->val$s:Ljava/net/Socket;

    invoke-static {v0, v1}, Lswipe/WebServer;->access$100(Lswipe/WebServer;Ljava/net/Socket;)V

    .line 285
    return-void
.end method
