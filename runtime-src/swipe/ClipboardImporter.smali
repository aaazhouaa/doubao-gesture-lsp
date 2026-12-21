.class public final Lswipe/ClipboardImporter;
.super Ljava/lang/Object;
.source "ClipboardImporter.java"


# static fields
.field private static final BATCH:I = 0x32

.field private static final BATCH_DELAY_MS:J = 0x64L

.field private static final DATA_NAME:Ljava/lang/String; = "self_clipboard.dat"

.field private static final HDR_SIZE:I = 0x20

.field private static final IDX_ENTRY:I = 0x10

.field private static final MAGIC:I = 0x434c5032

.field private static final MAX_CHARS:I = 0xfff00

.field private static final MAX_COUNT:I = 0x3d0900

.field private static final TAG:Ljava/lang/String; = "ClipboardImporter"

.field private static volatile sStarted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/ClipboardImporter;->sStarted:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-static {p0}, Lswipe/ClipboardImporter;->importOnce(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100(Ljava/io/File;II)V
    .locals 0

    .line 26
    invoke-static {p0, p1, p2}, Lswipe/ClipboardImporter;->finish(Ljava/io/File;II)V

    return-void
.end method

.method private static deleteQuietly(Ljava/io/File;)V
    .locals 4

    .line 261
    const-string v0, "ClipboardImporter"

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 262
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    :cond_0
    goto :goto_0

    .line 264
    :catchall_0
    move-exception v1

    .line 265
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " \u5931\u8d25"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v1}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 267
    :goto_0
    return-void
.end method

.method private static finish(Ljava/io/File;II)V
    .locals 2

    .line 248
    invoke-static {}, Lswipe/NativeManager;->endClipImport()V

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u5165\u5b8c\u6210\uff1a\u6210\u529f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " / \u5931\u8d25 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ClipboardImporter"

    invoke-static {v0, p1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    if-lez p2, :cond_0

    .line 252
    const-string p0, "\u6709\u5931\u8d25 \u2192 \u4fdd\u7559 self_clipboard.dat\uff08\u4e0b\u6b21\u542f\u52a8\u91cd\u8bd5\uff09"

    invoke-static {v0, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    return-void

    .line 256
    :cond_0
    invoke-static {p0}, Lswipe/ClipboardImporter;->deleteQuietly(Ljava/io/File;)V

    .line 257
    return-void
.end method

.method private static importOnce(Landroid/content/Context;)V
    .locals 8

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 79
    const-string v1, "ClipboardImporter"

    if-nez v0, :cond_0

    .line 80
    const-string p0, "getFilesDir() == null\uff0c\u8df3\u8fc7"

    invoke-static {v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    return-void

    .line 83
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "self_clipboard.dat"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 85
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 86
    const-string p0, "\u6ca1\u6709 self_clipboard.dat\uff0c\u8df3\u8fc7"

    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    return-void

    .line 93
    :cond_1
    invoke-static {v2}, Lswipe/ClipboardImporter;->readAll(Ljava/io/File;)[Ljava/lang/String;

    move-result-object v0

    .line 94
    if-nez v0, :cond_2

    .line 95
    return-void

    .line 97
    :cond_2
    array-length v3, v0

    .line 98
    if-nez v3, :cond_3

    .line 99
    const-string p0, "self_clipboard.dat \u662f\u7a7a\u7684 \u2192 \u76f4\u63a5\u5220\u9664"

    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-static {v2}, Lswipe/ClipboardImporter;->deleteQuietly(Ljava/io/File;)V

    .line 101
    return-void

    .line 104
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5f00\u59cb\u5bfc\u5165 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u6761\uff08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " KB\uff09"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    invoke-static {}, Lswipe/NativeManager;->beginClipImport()V

    .line 111
    invoke-static {p0, v2, v0}, Lswipe/ClipboardImporter;->writeInBatches(Landroid/content/Context;Ljava/io/File;[Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method private static readAll(Ljava/io/File;)[Ljava/lang/String;
    .locals 23

    .line 124
    const-string v1, "ClipboardImporter"

    .line 126
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v4, p0

    invoke-direct {v3, v4, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 127
    :try_start_1
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x20

    cmp-long v0, v4, v6

    const/4 v4, 0x0

    if-gez v0, :cond_0

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6587\u4ef6\u592a\u5c0f\uff08"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " B\uff09\u2192 \u5f53\u6210\u7a7a"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    new-array v1, v4, [Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 184
    nop

    .line 186
    :try_start_2
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 188
    goto :goto_0

    .line 187
    :catch_0
    move-exception v0

    .line 129
    :goto_0
    return-object v1

    .line 131
    :cond_0
    const-wide/16 v8, 0x0

    :try_start_3
    invoke-static {v3, v8, v9}, Lswipe/ClipboardImporter;->readIntLe(Ljava/io/RandomAccessFile;J)I

    move-result v0

    .line 132
    const v5, 0x434c5032

    if-eq v0, v5, :cond_1

    .line 133
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "magic \u4e0d\u662f CLP2\uff080x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\uff09\u2192 \u8df3\u8fc7"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 134
    nop

    .line 184
    nop

    .line 186
    :try_start_4
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 188
    goto :goto_1

    .line 187
    :catch_1
    move-exception v0

    .line 134
    :goto_1
    return-object v2

    .line 136
    :cond_1
    const-wide/16 v8, 0xc

    :try_start_5
    invoke-static {v3, v8, v9}, Lswipe/ClipboardImporter;->readIntLe(Ljava/io/RandomAccessFile;J)I

    move-result v0

    .line 137
    const-wide/16 v10, 0x10

    invoke-static {v3, v10, v11}, Lswipe/ClipboardImporter;->readIntLe(Ljava/io/RandomAccessFile;J)I

    move-result v5

    .line 138
    if-gtz v0, :cond_2

    .line 139
    new-array v1, v4, [Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 184
    nop

    .line 186
    :try_start_6
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    .line 188
    goto :goto_2

    .line 187
    :catch_2
    move-exception v0

    .line 139
    :goto_2
    return-object v1

    .line 141
    :cond_2
    const v12, 0x3d0900

    if-gt v0, v12, :cond_b

    const/16 v12, 0x20

    if-gt v5, v12, :cond_3

    goto/16 :goto_7

    .line 146
    :cond_3
    :try_start_7
    new-array v12, v0, [Ljava/lang/String;

    .line 147
    nop

    .line 149
    add-int/lit8 v13, v0, -0x1

    move v14, v4

    :goto_3
    if-ltz v13, :cond_9

    .line 150
    move-wide v15, v6

    int-to-long v6, v13

    mul-long/2addr v6, v10

    add-long/2addr v6, v15

    .line 151
    const-wide/16 v17, 0x8

    move-wide/from16 v19, v8

    add-long v8, v6, v17

    invoke-static {v3, v8, v9}, Lswipe/ClipboardImporter;->readIntLe(Ljava/io/RandomAccessFile;J)I

    move-result v8

    .line 152
    add-long v6, v6, v19

    invoke-static {v3, v6, v7}, Lswipe/ClipboardImporter;->readIntLe(Ljava/io/RandomAccessFile;J)I

    move-result v6

    .line 153
    if-lez v6, :cond_8

    if-gez v8, :cond_4

    .line 154
    goto :goto_4

    .line 156
    :cond_4
    int-to-long v10, v5

    int-to-long v7, v8

    add-long/2addr v10, v7

    .line 157
    int-to-long v7, v6

    add-long/2addr v7, v10

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v21

    cmp-long v7, v7, v21

    if-lez v7, :cond_5

    .line 158
    goto :goto_4

    .line 160
    :cond_5
    invoke-virtual {v3, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 161
    new-array v6, v6, [B

    .line 162
    invoke-virtual {v3, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 163
    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, v6, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 164
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    const v8, 0xfff00

    if-le v6, v8, :cond_6

    .line 165
    invoke-virtual {v7, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 167
    :cond_6
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7

    .line 168
    goto :goto_4

    .line 170
    :cond_7
    add-int/lit8 v6, v14, 0x1

    aput-object v7, v12, v14
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move v14, v6

    .line 149
    :cond_8
    :goto_4
    add-int/lit8 v13, v13, -0x1

    move-wide v6, v15

    move-wide/from16 v8, v19

    const-wide/16 v10, 0x10

    goto :goto_3

    .line 172
    :cond_9
    if-ne v14, v0, :cond_a

    .line 173
    nop

    .line 184
    nop

    .line 186
    :try_start_8
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    .line 188
    goto :goto_5

    .line 187
    :catch_3
    move-exception v0

    .line 173
    :goto_5
    return-object v12

    .line 176
    :cond_a
    :try_start_9
    new-array v5, v14, [Ljava/lang/String;

    .line 177
    invoke-static {v12, v4, v5, v4, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 178
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u6709 "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sub-int/2addr v0, v14

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u6761\u635f\u574f/\u7a7a \u2192 \u53ea\u5bfc\u5165 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u6761"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 179
    nop

    .line 184
    nop

    .line 186
    :try_start_a
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_4

    .line 188
    goto :goto_6

    .line 187
    :catch_4
    move-exception v0

    .line 179
    :goto_6
    return-object v5

    .line 142
    :cond_b
    :goto_7
    :try_start_b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5934\u90e8\u5f02\u5e38 count="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " dataOff="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u2192 \u8df3\u8fc7"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 143
    nop

    .line 184
    nop

    .line 186
    :try_start_c
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_5

    .line 188
    goto :goto_8

    .line 187
    :catch_5
    move-exception v0

    .line 143
    :goto_8
    return-object v2

    .line 180
    :catchall_0
    move-exception v0

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object v3, v2

    .line 181
    :goto_9
    :try_start_d
    const-string v4, "\u8bfb self_clipboard.dat \u5931\u8d25\uff08\u4fdd\u7559\uff0c\u4e0b\u6b21\u91cd\u8bd5\uff09"

    invoke-static {v1, v4, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 182
    nop

    .line 184
    if-eqz v3, :cond_c

    .line 186
    :try_start_e
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_6

    .line 188
    goto :goto_a

    .line 187
    :catch_6
    move-exception v0

    .line 182
    :cond_c
    :goto_a
    return-object v2

    .line 184
    :catchall_2
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_d

    .line 186
    :try_start_f
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_7

    .line 188
    goto :goto_b

    .line 187
    :catch_7
    move-exception v0

    .line 190
    :cond_d
    :goto_b
    throw v1
.end method

.method private static readIntLe(Ljava/io/RandomAccessFile;J)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 194
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 195
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    .line 196
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v1

    .line 197
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v2

    .line 198
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result p0

    .line 199
    if-ltz p0, :cond_0

    .line 202
    shl-int/lit8 p1, v1, 0x8

    or-int/2addr p1, v0

    shl-int/lit8 p2, v2, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, p1

    return p0

    .line 200
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8bfb\u8d8a\u754c @"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static start(Landroid/content/Context;)V
    .locals 2

    .line 60
    sget-boolean v0, Lswipe/ClipboardImporter;->sStarted:Z

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lswipe/ClipboardImporter;->sStarted:Z

    .line 65
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lswipe/ClipboardImporter$1;

    invoke-direct {v1, p0}, Lswipe/ClipboardImporter$1;-><init>(Landroid/content/Context;)V

    const-string p0, "dbi-clip-import"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 75
    return-void

    .line 61
    :cond_1
    :goto_0
    return-void
.end method

.method private static writeInBatches(Landroid/content/Context;Ljava/io/File;[Ljava/lang/String;)V
    .locals 7

    .line 210
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-direct {v4, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 211
    const/4 p0, 0x0

    filled-new-array {p0, p0}, [I

    move-result-object v1

    .line 212
    array-length v2, p2

    .line 214
    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/Runnable;

    .line 215
    new-instance v0, Lswipe/ClipboardImporter$2;

    move-object v6, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v6}, Lswipe/ClipboardImporter$2;-><init>([II[Ljava/lang/String;Landroid/os/Handler;[Ljava/lang/Runnable;Ljava/io/File;)V

    aput-object v0, v5, p0

    .line 243
    aget-object p0, v5, p0

    invoke-virtual {v4, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 244
    return-void
.end method
