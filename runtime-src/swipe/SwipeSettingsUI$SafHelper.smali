.class public Lswipe/SwipeSettingsUI$SafHelper;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SafHelper"
.end annotation


# static fields
.field public static pendingActivity:Landroid/app/Activity;

.field private static pendingKind:Ljava/lang/String;

.field public static pendingProgress:Landroid/app/ProgressDialog;

.field private static pendingStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 1185
    sput-object p0, Lswipe/SwipeSettingsUI$SafHelper;->pendingStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method public static dictExportMode(Ljava/lang/String;)I
    .locals 1

    .line 1192
    const-string v0, "dict_export_full"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1193
    const/4 p0, 0x1

    return p0

    .line 1195
    :cond_0
    const-string v0, "dict_export_raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static doDictExport(Landroid/net/Uri;Ljava/lang/String;)I
    .locals 4

    .line 1200
    const/4 v0, -0x1

    :try_start_0
    sget-object v1, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v1}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1201
    const-string v2, "w"

    invoke-virtual {v1, p0, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    .line 1202
    if-nez v2, :cond_0

    .line 1203
    return v0

    .line 1205
    :cond_0
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v3

    invoke-static {p1}, Lswipe/SwipeSettingsUI$SafHelper;->dictExportMode(Ljava/lang/String;)I

    move-result p1

    invoke-static {v3, p1}, Lswipe/NativeManager;->exportUserDictToFd(II)I

    move-result p1

    .line 1206
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 1207
    if-gez p1, :cond_1

    .line 1208
    invoke-static {v1, p0}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1210
    :cond_1
    return p1

    .line 1211
    :catch_0
    move-exception p0

    .line 1212
    return v0
.end method

.method public static doDictImport(Landroid/net/Uri;)I
    .locals 4

    .line 1218
    const/4 v0, -0x1

    :try_start_0
    sget-object v1, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v1}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "r"

    invoke-virtual {v1, p0, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    .line 1219
    if-nez p0, :cond_0

    .line 1220
    return v0

    .line 1222
    :cond_0
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lswipe/NativeManager;->importUserDictFromFd(IZI)I

    move-result v1

    .line 1223
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1224
    return v1

    .line 1225
    :catch_0
    move-exception p0

    .line 1226
    return v0
.end method

.method private static getActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 2

    .line 1231
    nop

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 1232
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 1233
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 1235
    :cond_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_1

    .line 1236
    return-object v0

    .line 1238
    :cond_1
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 1240
    :cond_2
    return-object v0
.end method

.method public static getConfigFileContent()Ljava/lang/String;
    .locals 2

    .line 1245
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-static {}, Lswipe/SwipeSettingsUI$SafHelper;->getConfigFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lswipe/SwipeSettingsUI$SafHelper;->readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1246
    :catch_0
    move-exception v0

    .line 1247
    const-string v0, ""

    return-object v0
.end method

.method private static getConfigFilePath()Ljava/lang/String;
    .locals 3

    .line 1252
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v1}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "shared_prefs/swipe_preferences.xml"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getConfigStatusText()Ljava/lang/String;
    .locals 4

    .line 1256
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeSettingsUI$SafHelper;->getConfigFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1257
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1258
    const-string v0, "\u914d\u7f6e\u6587\u4ef6\u4e0d\u5b58\u5728"

    return-object v0

    .line 1260
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u914d\u7f6e\u6587\u4ef6\u5927\u5c0f\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5b57\u8282"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static handleResult(Landroid/content/Intent;)Ljava/lang/String;
    .locals 20

    .line 1268
    const/4 v1, 0x0

    if-eqz p0, :cond_22

    invoke-virtual/range {p0 .. p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    if-nez v3, :cond_0

    move-object/from16 v19, v1

    goto/16 :goto_f

    .line 1271
    :cond_0
    sget-object v8, Lswipe/SwipeSettingsUI$SafHelper;->pendingKind:Ljava/lang/String;

    .line 1272
    sput-object v1, Lswipe/SwipeSettingsUI$SafHelper;->pendingKind:Ljava/lang/String;

    .line 1273
    sget-object v9, Lswipe/SwipeSettingsUI$SafHelper;->pendingStatus:Landroid/widget/TextView;

    .line 1274
    sput-object v1, Lswipe/SwipeSettingsUI$SafHelper;->pendingStatus:Landroid/widget/TextView;

    .line 1275
    if-nez v8, :cond_1

    .line 1276
    return-object v1

    .line 1278
    :cond_1
    const-string v0, "dict_export"

    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1279
    invoke-static {v3, v8}, Lswipe/SwipeSettingsUI$SafHelper;->startDictJob(Landroid/net/Uri;Ljava/lang/String;)V

    .line 1280
    const-string v0, "\u6b63\u5728\u5bfc\u51fa\u8bcd\u5e93\u2026"

    return-object v0

    .line 1282
    :cond_2
    const-string v0, "dict_import"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1283
    invoke-static {v3, v8}, Lswipe/SwipeSettingsUI$SafHelper;->startDictJob(Landroid/net/Uri;Ljava/lang/String;)V

    .line 1284
    const-string v0, "\u6b63\u5728\u5bfc\u5165\u8bcd\u5e93\u2026"

    return-object v0

    .line 1287
    :cond_3
    :try_start_0
    const-string v0, "config_export"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const-string v10, "\u5df2\u8bbe\u7f6e\uff08\u7acb\u5373\u751f\u6548\uff09"

    const-string v11, "config_import"

    const/16 v2, 0x2000

    const-string v12, "file_import:"

    const-string v13, "file_export:"

    const/4 v14, -0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_5

    .line 1288
    :try_start_1
    invoke-static {}, Lswipe/SwipeSettingsUI$SafHelper;->getConfigFilePath()Ljava/lang/String;

    move-result-object v0

    .line 1289
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 1290
    sget-object v6, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v6}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3

    .line 1291
    new-array v2, v2, [B

    .line 1293
    :goto_0
    invoke-virtual {v5, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    .line 1294
    if-ne v6, v14, :cond_4

    .line 1295
    nop

    .line 1299
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 1300
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 1301
    nop

    .line 1302
    move-object v2, v0

    move-object/from16 v19, v1

    move v1, v4

    const/16 p0, 0x1

    const/4 v4, 0x1

    goto/16 :goto_6

    .line 1297
    :cond_4
    invoke-virtual {v3, v2, v4, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 1298
    goto :goto_0

    .line 1302
    :cond_5
    invoke-virtual {v8, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    const/16 v5, 0xc

    const-string v6, "/"

    if-eqz v0, :cond_7

    .line 1303
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v7}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1304
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 1305
    sget-object v6, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v6}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3

    .line 1306
    new-array v2, v2, [B

    .line 1308
    :goto_1
    invoke-virtual {v5, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    .line 1309
    if-ne v6, v14, :cond_6

    .line 1310
    nop

    .line 1314
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 1315
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 1316
    nop

    .line 1317
    move-object v2, v0

    move-object/from16 v19, v1

    move v1, v4

    const/16 p0, 0x1

    const/4 v4, 0x1

    goto/16 :goto_6

    .line 1312
    :cond_6
    invoke-virtual {v3, v2, v4, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 1313
    goto :goto_1

    .line 1317
    :cond_7
    invoke-virtual {v8, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v2, 0x1000

    if-eqz v0, :cond_c

    .line 1318
    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1319
    return-object v1

    .line 1321
    :cond_8
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v7, "_display_name"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v16, v6

    const/4 v6, 0x0

    move/from16 v17, v4

    move-object v4, v7

    const/4 v7, 0x0

    move/from16 v18, v5

    const/4 v5, 0x0

    move/from16 p0, v2

    move-object v2, v0

    move/from16 v0, p0

    move-object/from16 v19, v1

    move-object/from16 v14, v16

    move/from16 v1, v17

    move/from16 v15, v18

    const/16 p0, 0x1

    :try_start_3
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 1322
    const-string v4, "import.bin"

    if-nez v2, :cond_9

    .line 1323
    goto :goto_2

    .line 1324
    :cond_9
    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1325
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1326
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_2

    .line 1328
    :cond_a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1329
    nop

    .line 1331
    :goto_2
    sget-object v2, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v2}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 1332
    invoke-virtual {v8, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1333
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1334
    sget-object v4, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v4}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    .line 1335
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1336
    new-array v0, v0, [B

    .line 1338
    :goto_3
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 1339
    const/4 v6, -0x1

    if-ne v5, v6, :cond_b

    .line 1340
    nop

    .line 1344
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 1345
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1346
    nop

    .line 1347
    move v4, v1

    goto/16 :goto_6

    .line 1342
    :cond_b
    invoke-virtual {v4, v0, v1, v5}, Ljava/io/FileOutputStream;->write([BII)V

    .line 1343
    goto :goto_3

    .line 1348
    :cond_c
    move-object/from16 v19, v1

    move v0, v2

    move v1, v4

    const/16 p0, 0x1

    const-string v2, "toolbar_icon_"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1349
    invoke-static {v8}, Lswipe/SwipeSettingsUI$SafHelper;->targetPathFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1350
    sget-object v4, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v4}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 1351
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    .line 1352
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1353
    new-array v0, v0, [B

    .line 1355
    :goto_4
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .line 1356
    const/4 v7, -0x1

    if-ne v6, v7, :cond_f

    .line 1357
    nop

    .line 1361
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 1362
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1363
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toolbar_btn_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xd

    invoke-virtual {v8, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_icon"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1364
    sget-object v0, Lswipe/SwipeSettingsUI;->toolbarIconEditText:Landroid/widget/EditText;

    .line 1365
    if-eqz v0, :cond_d

    .line 1366
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1368
    :cond_d
    if-eqz v9, :cond_e

    .line 1369
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1371
    :cond_e
    const-string v0, "\u5df2\u8bbe\u7f6e\u4fa7\u680f\u56fe\u6807"

    invoke-static {v4, v0}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1372
    return-object v2

    .line 1359
    :cond_f
    invoke-virtual {v5, v0, v1, v6}, Ljava/io/FileOutputStream;->write([BII)V

    .line 1360
    goto :goto_4

    .line 1374
    :cond_10
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1375
    invoke-static {v8}, Lswipe/SwipeSettingsUI$SafHelper;->targetPathFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1376
    sget-object v2, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v2}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeSettingsUI$SafHelper;->readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    .line 1377
    invoke-static {v2}, Lswipe/SwipeSettingsUI$SafHelper;->isValidConfigContent(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 1378
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u4e0d\u662f\u6709\u6548\u7684\u914d\u7f6e\u6587\u4ef6\uff08\u7f3a\u5c11 initialized=true\uff09\uff0c\u5df2\u53d6\u6d88\u5bfc\u5165"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1379
    return-object v19

    .line 1381
    :cond_11
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 1382
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1383
    invoke-virtual {v3, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 1384
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 1385
    nop

    .line 1386
    move-object v2, v0

    move v4, v1

    goto :goto_6

    .line 1387
    :cond_12
    invoke-static {v8}, Lswipe/SwipeSettingsUI$SafHelper;->targetPathFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1388
    sget-object v4, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v4}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    .line 1389
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1390
    new-array v0, v0, [B

    .line 1392
    :goto_5
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 1393
    const/4 v6, -0x1

    if-ne v5, v6, :cond_21

    .line 1394
    nop

    .line 1398
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 1399
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1400
    move v4, v1

    .line 1403
    :goto_6
    const-string v0, "custom_font"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    if-eqz v0, :cond_17

    .line 1406
    nop

    .line 1408
    :try_start_5
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 1409
    const/4 v3, 0x4

    new-array v3, v3, [B

    .line 1410
    invoke-virtual {v0, v3}, Ljava/io/FileInputStream;->read([B)I

    .line 1411
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 1412
    aget-byte v0, v3, v1

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-nez v0, :cond_14

    aget-byte v0, v3, p0

    move/from16 v7, p0

    if-ne v0, v7, :cond_14

    aget-byte v0, v3, v6

    if-nez v0, :cond_14

    aget-byte v0, v3, v5

    if-eqz v0, :cond_13

    goto :goto_7

    :cond_13
    const/4 v14, 0x1

    goto :goto_8

    :cond_14
    :goto_7
    aget-byte v0, v3, v1

    const/16 v7, 0x4f

    if-ne v0, v7, :cond_15

    const/4 v14, 0x1

    aget-byte v0, v3, v14

    const/16 v15, 0x54

    if-ne v0, v15, :cond_15

    aget-byte v0, v3, v6

    if-ne v0, v15, :cond_15

    aget-byte v0, v3, v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-ne v0, v7, :cond_15

    .line 1414
    :goto_8
    move v15, v14

    goto :goto_9

    .line 1417
    :cond_15
    move v15, v1

    :goto_9
    goto :goto_a

    .line 1416
    :catch_0
    move-exception v0

    move v15, v1

    .line 1418
    :goto_a
    if-nez v15, :cond_17

    .line 1419
    :try_start_6
    invoke-static {}, Lswipe/SwipeManager;->deleteFontFile()V

    .line 1420
    if-eqz v9, :cond_16

    .line 1421
    const-string v0, "\u672a\u8bbe\u7f6e"

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1423
    :cond_16
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u4e0d\u662f\u6709\u6548\u7684\u5b57\u4f53\u6587\u4ef6"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 1424
    return-object v19

    .line 1427
    :cond_17
    const-string v0, "sound"

    if-nez v4, :cond_18

    :try_start_7
    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1428
    sget-object v1, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v1}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lswipe/ThemeManager;->loadCustomSounds(Landroid/content/Context;)V

    .line 1430
    :cond_18
    if-eqz v9, :cond_1c

    .line 1431
    const-string v1, "config"

    invoke-virtual {v8, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1432
    invoke-static {}, Lswipe/SwipeSettingsUI$SafHelper;->getConfigStatusText()Ljava/lang/String;

    move-result-object v10

    goto :goto_c

    .line 1433
    :cond_19
    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1434
    goto :goto_c

    .line 1436
    :cond_1a
    const-string v0, "wallpaper_bg"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "\u5df2\u8bbe\u7f6e\uff08\u91cd\u65b0\u6253\u5f00\u952e\u76d8\u751f\u6548\uff09"

    goto :goto_b

    :cond_1b
    const-string v0, "\u5df2\u8bbe\u7f6e\uff08\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548\uff09"

    :goto_b
    move-object v10, v0

    .line 1438
    :goto_c
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1440
    :cond_1c
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1441
    if-eqz v4, :cond_1e

    .line 1442
    invoke-virtual {v8, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 1443
    const-string v1, "\u6587\u4ef6\u5df2\u5bfc\u51fa"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_d

    .line 1445
    :cond_1d
    const-string v1, "\u5df2\u5bfc\u51fa\u914d\u7f6e\u6587\u4ef6"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_d

    .line 1447
    :cond_1e
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 1448
    const-string v1, "\u5df2\u5bfc\u5165\u914d\u7f6e\u6587\u4ef6\uff08\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548\uff09"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_d

    .line 1449
    :cond_1f
    invoke-virtual {v8, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1450
    const-string v1, "\u6587\u4ef6\u5df2\u5bfc\u5165\u79c1\u6709\u76ee\u5f55"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_d

    .line 1452
    :cond_20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5bfc\u5165\u672c\u5730\u6587\u4ef6\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1454
    :goto_d
    return-object v2

    .line 1396
    :cond_21
    move/from16 v14, p0

    invoke-virtual {v4, v0, v1, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 1397
    move/from16 p0, v14

    goto/16 :goto_5

    .line 1455
    :catch_1
    move-exception v0

    goto :goto_e

    :catch_2
    move-exception v0

    move-object/from16 v19, v1

    .line 1456
    :goto_e
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1457
    return-object v19

    .line 1268
    :cond_22
    move-object/from16 v19, v1

    .line 1269
    :goto_f
    return-object v19
.end method

.method public static isValidConfigContent(Ljava/lang/String;)Z
    .locals 1

    .line 1462
    const-string v0, "name=\"initialized\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ">true<"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static launch(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 9

    .line 1467
    sput-object p1, Lswipe/SwipeSettingsUI$SafHelper;->pendingKind:Ljava/lang/String;

    .line 1468
    sput-object p2, Lswipe/SwipeSettingsUI$SafHelper;->pendingStatus:Landroid/widget/TextView;

    .line 1469
    invoke-static {p0}, Lswipe/SwipeSettingsUI$SafHelper;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 1470
    if-eqz p0, :cond_10

    .line 1471
    const-string p2, "file_export:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    const-string v0, "application/octet-stream"

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    const-string v2, "android.intent.extra.TITLE"

    const/16 v3, 0x1389

    const-string v4, "android.intent.category.OPENABLE"

    if-eqz p2, :cond_1

    .line 1472
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1473
    invoke-virtual {p2, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1474
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1475
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 1476
    if-gez v0, :cond_0

    .line 1477
    const/16 v0, 0xb

    .line 1479
    :cond_0
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1480
    invoke-virtual {p0, p2, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1481
    return-void

    .line 1483
    :cond_1
    const-string p2, "file_import:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    const-string v5, "android.intent.action.OPEN_DOCUMENT"

    const-string v6, "*/*"

    if-eqz p2, :cond_2

    .line 1484
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1485
    invoke-virtual {p1, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1486
    invoke-virtual {p1, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1487
    invoke-virtual {p0, p1, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1488
    return-void

    .line 1490
    :cond_2
    const-string p2, "config_export"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "dict_export"

    if-nez v7, :cond_4

    invoke-virtual {p1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_0

    :cond_3
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    :goto_0
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v1, v5

    .line 1491
    :goto_1
    invoke-virtual {v1, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1492
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "dict_export_raw"

    if-eqz v4, :cond_5

    .line 1493
    const-string v0, "text/xml"

    goto :goto_3

    .line 1494
    :cond_5
    const-string v4, "config_import"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 1495
    move-object v0, v6

    goto :goto_3

    .line 1496
    :cond_6
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 1497
    goto :goto_3

    .line 1498
    :cond_7
    const-string v0, "dict_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1499
    const-string v0, "text/plain"

    goto :goto_3

    .line 1500
    :cond_8
    const-string v0, "custom_font"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "wallpaper_bg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2

    .line 1503
    :cond_9
    nop

    .line 1504
    const-string v0, "sound"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1505
    const-string v0, "audio/*"

    goto :goto_3

    .line 1504
    :cond_a
    const-string v0, "image/*"

    goto :goto_3

    .line 1501
    :cond_b
    :goto_2
    move-object v0, v6

    .line 1508
    :goto_3
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1509
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 1510
    const-string p1, "swipe_preferences.xml"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_5

    .line 1511
    :cond_c
    invoke-virtual {p1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_f

    .line 1512
    nop

    .line 1513
    const-string p2, "dict_export_full"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 1514
    const-string p1, "user_dict_full.txt"

    goto :goto_4

    .line 1515
    :cond_d
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 1516
    const-string p1, "usr.dat"

    goto :goto_4

    .line 1515
    :cond_e
    const-string p1, "user_dict.txt"

    .line 1518
    :goto_4
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1520
    :cond_f
    :goto_5
    invoke-virtual {p0, v1, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1522
    :cond_10
    return-void
.end method

.method public static readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4

    .line 1526
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1527
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 1529
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    .line 1530
    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    .line 1531
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 1532
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1534
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1535
    goto :goto_0

    .line 1536
    :catch_0
    move-exception p0

    .line 1537
    const-string p0, ""

    return-object p0
.end method

.method public static saveConfigFileContent(Ljava/lang/String;)Z
    .locals 3

    .line 1542
    invoke-static {p0}, Lswipe/SwipeSettingsUI$SafHelper;->isValidConfigContent(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1543
    return v1

    .line 1546
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-static {}, Lswipe/SwipeSettingsUI$SafHelper;->getConfigFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1547
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1548
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1549
    const/4 p0, 0x1

    return p0

    .line 1550
    :catch_0
    move-exception p0

    .line 1551
    return v1
.end method

.method public static showDictRestartDialog(I)V
    .locals 3

    .line 1556
    sget-object v0, Lswipe/SwipeSettingsUI$SafHelper;->pendingActivity:Landroid/app/Activity;

    .line 1557
    if-nez v0, :cond_0

    .line 1558
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1560
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1561
    const-string v0, "\u8bcd\u5e93\u5bfc\u5165\u5b8c\u6210"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1562
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u65b0\u589e/\u66f4\u65b0 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u6761\u3002\n\n\u8bcd\u5e93\u53ea\u5728\u8f93\u5165\u6cd5\u542f\u52a8\u65f6\u8bfb\u53d6\u4e00\u6b21\uff0c\u5fc5\u987b\u91cd\u542f\u624d\u80fd\u751f\u6548\u3002"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1563
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1564
    new-instance p0, Lswipe/SwipeSettingsUI$RestartImeConfirmClick;

    invoke-direct {p0}, Lswipe/SwipeSettingsUI$RestartImeConfirmClick;-><init>()V

    const-string v0, "\u7acb\u5373\u91cd\u542f"

    invoke-virtual {v1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1565
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1566
    return-void
.end method

.method public static startDictJob(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3

    .line 1569
    sget-object v0, Lswipe/SwipeSettingsUI$SafHelper;->pendingActivity:Landroid/app/Activity;

    .line 1570
    if-nez v0, :cond_0

    .line 1571
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 1573
    :cond_0
    if-eqz v0, :cond_2

    .line 1574
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 1575
    const-string v2, "dict_import"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u6b63\u5728\u5bfc\u5165\u7528\u6237\u8bcd\u5e93\u2026"

    goto :goto_0

    :cond_1
    const-string v2, "\u6b63\u5728\u5bfc\u51fa\u7528\u6237\u8bcd\u5e93\u2026"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1576
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 1577
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1578
    invoke-virtual {v1}, Landroid/app/ProgressDialog;->show()V

    .line 1579
    sput-object v1, Lswipe/SwipeSettingsUI$SafHelper;->pendingProgress:Landroid/app/ProgressDialog;

    .line 1581
    :cond_2
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lswipe/SwipeSettingsUI$DictJobTask;

    invoke-direct {v2, v0, p0, p1}, Lswipe/SwipeSettingsUI$DictJobTask;-><init>(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1582
    return-void
.end method

.method private static targetPathFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1585
    const-string v0, "config_import"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lswipe/SwipeSettingsUI$SafHelper;->getConfigFilePath()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v1}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 1589
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1590
    return-void
.end method
