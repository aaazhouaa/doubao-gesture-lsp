.class Lswipe/WebServer$1;
.super Ljava/lang/Object;
.source "WebServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/WebServer;->serve()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lswipe/WebServer;


# direct methods
.method constructor <init>(Lswipe/WebServer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lswipe/WebServer$1;->this$0:Lswipe/WebServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 249
    iget-object v0, p0, Lswipe/WebServer$1;->this$0:Lswipe/WebServer;

    invoke-static {v0}, Lswipe/WebServer;->access$000(Lswipe/WebServer;)V

    .line 250
    return-void
.end method
