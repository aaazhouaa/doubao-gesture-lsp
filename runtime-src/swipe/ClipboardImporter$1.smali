.class Lswipe/ClipboardImporter$1;
.super Ljava/lang/Object;
.source "ClipboardImporter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/ClipboardImporter;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lswipe/ClipboardImporter$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 69
    :try_start_0
    iget-object v0, p0, Lswipe/ClipboardImporter$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lswipe/ClipboardImporter;->access$000(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    goto :goto_0

    .line 70
    :catchall_0
    move-exception v0

    .line 71
    const-string v1, "ClipboardImporter"

    const-string v2, "\u5bfc\u5165\u5f02\u5e38\uff08\u4fdd\u7559 .dat\uff0c\u4e0b\u6b21\u91cd\u8bd5\uff09"

    invoke-static {v1, v2, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    :goto_0
    return-void
.end method
