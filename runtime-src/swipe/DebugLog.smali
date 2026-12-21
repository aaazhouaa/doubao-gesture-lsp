.class public final Lswipe/DebugLog;
.super Ljava/lang/Object;
.source "DebugLog.java"


# static fields
.field private static final ENABLED:Z = false

.field public static final FILE_NAME:Ljava/lang/String; = "doubaoime_dbi_debug.txt"

.field private static final FILE_NAME_PREFIX:Ljava/lang/String; = "doubaoime_dbi_debug"

.field private static final INTERVAL_MS:J = 0x3a98L

.field private static final MAX_BYTES:J = 0x400000L

.field private static final THROTTLE_MS:J = 0xbb8L

.field private static sDiag:Z

.field private static sLastPublish:J

.field private static sStarted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 54
    const-wide/16 v0, 0x0

    sput-wide v0, Lswipe/DebugLog;->sLastPublish:J

    .line 55
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/DebugLog;->sStarted:Z

    .line 56
    sput-boolean v0, Lswipe/DebugLog;->sDiag:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    return-void
.end method

.method private static diag(Ljava/lang/String;)V
    .locals 2

    .line 116
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DebugLog: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lswipe/NativeManager;->appendLog(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    goto :goto_0

    .line 117
    :catchall_0
    move-exception p0

    .line 119
    :goto_0
    return-void
.end method

.method private static publishLegacy([B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 199
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 200
    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 201
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 202
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "doubaoime_dbi_debug.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 203
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 205
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 206
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 209
    nop

    .line 210
    return-void

    .line 208
    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 209
    throw p0
.end method

.method public static publishToDownloads()V
    .locals 0

    .line 81
    return-void
.end method

.method private static publishViaMediaStore(Landroid/content/Context;[B)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 123
    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 129
    nop

    .line 130
    nop

    .line 132
    const/4 p0, 0x0

    :try_start_0
    const-string v0, "_id"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "_display_name LIKE ?"

    const-string v0, "doubaoime_dbi_debug%"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 135
    move-object v4, p0

    if-eqz v3, :cond_1

    .line 136
    :goto_0
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 137
    const/4 v0, 0x0

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 138
    if-nez v4, :cond_0

    .line 139
    move-object v4, v0

    goto :goto_1

    .line 142
    :cond_0
    :try_start_2
    invoke-virtual {v1, v0, p0, p0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 144
    goto :goto_1

    .line 143
    :catchall_0
    move-exception v0

    .line 146
    :goto_1
    goto :goto_0

    .line 149
    :catchall_1
    move-exception v0

    move-object p0, v0

    goto/16 :goto_4

    :cond_1
    if-eqz v3, :cond_2

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 152
    :cond_2
    if-eqz v4, :cond_4

    .line 154
    :try_start_3
    const-string v0, "wt"

    invoke-virtual {v1, v4, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 155
    if-eqz v3, :cond_3

    .line 157
    :try_start_4
    invoke-virtual {v3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 158
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 160
    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 161
    nop

    .line 162
    return-void

    .line 160
    :catchall_2
    move-exception v0

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 161
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 165
    :cond_3
    goto :goto_2

    .line 164
    :catchall_3
    move-exception v0

    .line 168
    :goto_2
    :try_start_6
    invoke-virtual {v1, v4, p0, p0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 170
    goto :goto_3

    .line 169
    :catchall_4
    move-exception v0

    .line 171
    :goto_3
    nop

    .line 174
    :cond_4
    new-instance p0, Landroid/content/ContentValues;

    invoke-direct {p0}, Landroid/content/ContentValues;-><init>()V

    .line 175
    const-string v0, "_display_name"

    const-string v3, "doubaoime_dbi_debug.txt"

    invoke-virtual {p0, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string v0, "mime_type"

    const-string v3, "text/plain"

    invoke-virtual {p0, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string v0, "relative_path"

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p0, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-virtual {v1, v2, p0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0

    .line 179
    if-nez p0, :cond_5

    .line 180
    const-string p0, "insert \u8fd4\u56de null"

    invoke-static {p0}, Lswipe/DebugLog;->diag(Ljava/lang/String;)V

    .line 181
    return-void

    .line 184
    :cond_5
    const-string v0, "w"

    invoke-virtual {v1, p0, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p0

    .line 185
    if-nez p0, :cond_6

    .line 186
    const-string p0, "openOutputStream \u8fd4\u56de null"

    invoke-static {p0}, Lswipe/DebugLog;->diag(Ljava/lang/String;)V

    .line 187
    return-void

    .line 190
    :cond_6
    :try_start_7
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 191
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 193
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 194
    nop

    .line 195
    return-void

    .line 193
    :catchall_5
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 194
    throw p1

    .line 149
    :catchall_6
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    move-object p0, p1

    :goto_4
    if-eqz v3, :cond_7

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 150
    :cond_7
    throw p0
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x400000

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 214
    long-to-int v0, v0

    new-array v1, v0, [B

    .line 215
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 217
    const/4 p0, 0x0

    move v3, p0

    .line 218
    :goto_0
    if-ge v3, v0, :cond_1

    .line 219
    sub-int v4, v0, v3

    :try_start_0
    invoke-virtual {v2, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    if-gtz v4, :cond_0

    goto :goto_1

    .line 221
    :cond_0
    add-int/2addr v3, v4

    .line 222
    goto :goto_0

    .line 228
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 223
    :cond_1
    :goto_1
    if-ne v3, v0, :cond_2

    .line 228
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 223
    return-object v1

    .line 224
    :cond_2
    :try_start_1
    new-array v0, v3, [B

    .line 225
    invoke-static {v1, p0, v0, p0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 226
    nop

    .line 228
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 226
    return-object v0

    .line 228
    :goto_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 229
    throw p0
.end method

.method public static declared-synchronized start()V
    .locals 1

    const-class v0, Lswipe/DebugLog;

    monitor-enter v0

    .line 60
    monitor-exit v0

    return-void
.end method
