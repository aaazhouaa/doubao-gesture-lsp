.class Lswipe/WebServer$4;
.super Ljava/lang/Object;
.source "WebServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/WebServer;->scheduleRestart()V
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

    .line 2135
    iput-object p1, p0, Lswipe/WebServer$4;->this$0:Lswipe/WebServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2139
    const-wide/16 v0, 0x258

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2141
    goto :goto_0

    .line 2140
    :catch_0
    move-exception v0

    .line 2142
    :goto_0
    const-string v0, "DBI-Web"

    const-string v1, "\u6309\u7f51\u9875\u8bf7\u6c42\u91cd\u542f\u8f93\u5165\u6cd5\u8fdb\u7a0b"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2143
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 2144
    return-void
.end method
