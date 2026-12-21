.class Lswipe/ClipboardImporter$2;
.super Ljava/lang/Object;
.source "ClipboardImporter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/ClipboardImporter;->writeInBatches(Landroid/content/Context;Ljava/io/File;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dat:Ljava/io/File;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$stat:[I

.field final synthetic val$step:[Ljava/lang/Runnable;

.field final synthetic val$texts:[Ljava/lang/String;

.field final synthetic val$total:I


# direct methods
.method constructor <init>([II[Ljava/lang/String;Landroid/os/Handler;[Ljava/lang/Runnable;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    iput p2, p0, Lswipe/ClipboardImporter$2;->val$total:I

    iput-object p3, p0, Lswipe/ClipboardImporter$2;->val$texts:[Ljava/lang/String;

    iput-object p4, p0, Lswipe/ClipboardImporter$2;->val$h:Landroid/os/Handler;

    iput-object p5, p0, Lswipe/ClipboardImporter$2;->val$step:[Ljava/lang/Runnable;

    iput-object p6, p0, Lswipe/ClipboardImporter$2;->val$dat:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 218
    iget-object v0, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    add-int/2addr v0, v2

    .line 219
    iget v2, p0, Lswipe/ClipboardImporter$2;->val$total:I

    add-int/lit8 v4, v0, 0x32

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 220
    nop

    :goto_0
    if-ge v0, v2, :cond_2

    .line 221
    iget-object v4, p0, Lswipe/ClipboardImporter$2;->val$texts:[Ljava/lang/String;

    aget-object v4, v4, v0

    .line 223
    :try_start_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/bytedance/android/doubaoime/KeyboardJni;->insertClipboardHistory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    nop

    .line 227
    iget-object v5, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    .line 224
    if-nez v4, :cond_0

    .line 225
    :try_start_1
    aget v4, v5, v3

    add-int/2addr v4, v3

    aput v4, v5, v3

    goto :goto_1

    .line 227
    :cond_0
    aget v4, v5, v1

    add-int/2addr v4, v3

    aput v4, v5, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 234
    :goto_1
    goto :goto_2

    .line 229
    :catchall_0
    move-exception v4

    .line 230
    iget-object v5, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    aget v6, v5, v3

    add-int/2addr v6, v3

    aput v6, v5, v3

    .line 231
    iget-object v5, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    aget v5, v5, v3

    const/4 v6, 0x3

    if-gt v5, v6, :cond_1

    .line 232
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "insert \u5931\u8d25\uff08\u7b2c "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v0, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u6761\uff09"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ClipboardImporter"

    invoke-static {v6, v5, v4}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 220
    :cond_1
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 236
    :cond_2
    iget v0, p0, Lswipe/ClipboardImporter$2;->val$total:I

    if-ge v2, v0, :cond_3

    .line 237
    iget-object v0, p0, Lswipe/ClipboardImporter$2;->val$h:Landroid/os/Handler;

    iget-object v2, p0, Lswipe/ClipboardImporter$2;->val$step:[Ljava/lang/Runnable;

    aget-object v1, v2, v1

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3

    .line 239
    :cond_3
    iget-object v0, p0, Lswipe/ClipboardImporter$2;->val$dat:Ljava/io/File;

    iget-object v2, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    aget v1, v2, v1

    iget-object v2, p0, Lswipe/ClipboardImporter$2;->val$stat:[I

    aget v2, v2, v3

    invoke-static {v0, v1, v2}, Lswipe/ClipboardImporter;->access$100(Ljava/io/File;II)V

    .line 241
    :goto_3
    return-void
.end method
