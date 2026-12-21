.class public Lswipe/SwipeSettingsUI$DictJobTask;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DictJobTask"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final kind:Ljava/lang/String;

.field private final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 2858
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2859
    iput-object p1, p0, Lswipe/SwipeSettingsUI$DictJobTask;->activity:Landroid/app/Activity;

    .line 2860
    iput-object p2, p0, Lswipe/SwipeSettingsUI$DictJobTask;->uri:Landroid/net/Uri;

    .line 2861
    iput-object p3, p0, Lswipe/SwipeSettingsUI$DictJobTask;->kind:Ljava/lang/String;

    .line 2862
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2866
    nop

    .line 2868
    :try_start_0
    const-string v0, "dict_import"

    iget-object v1, p0, Lswipe/SwipeSettingsUI$DictJobTask;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lswipe/SwipeSettingsUI$DictJobTask;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_0

    :try_start_1
    invoke-static {v1}, Lswipe/SwipeSettingsUI$SafHelper;->doDictImport(Landroid/net/Uri;)I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$DictJobTask;->kind:Ljava/lang/String;

    invoke-static {v1, v0}, Lswipe/SwipeSettingsUI$SafHelper;->doDictExport(Landroid/net/Uri;Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2870
    :goto_0
    goto :goto_1

    .line 2869
    :catchall_0
    move-exception v0

    const/4 v0, -0x1

    .line 2871
    :goto_1
    iget-object v1, p0, Lswipe/SwipeSettingsUI$DictJobTask;->activity:Landroid/app/Activity;

    .line 2872
    if-eqz v1, :cond_1

    .line 2873
    new-instance v2, Lswipe/SwipeSettingsUI$DictJobUiTask;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DictJobTask;->kind:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lswipe/SwipeSettingsUI$DictJobUiTask;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2875
    :cond_1
    return-void
.end method
