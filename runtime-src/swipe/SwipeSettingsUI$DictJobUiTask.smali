.class public Lswipe/SwipeSettingsUI$DictJobUiTask;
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
    name = "DictJobUiTask"
.end annotation


# instance fields
.field private final kind:Ljava/lang/String;

.field private final result:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 2883
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2884
    iput-object p1, p0, Lswipe/SwipeSettingsUI$DictJobUiTask;->kind:Ljava/lang/String;

    .line 2885
    iput p2, p0, Lswipe/SwipeSettingsUI$DictJobUiTask;->result:I

    .line 2886
    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 2891
    sget-object v0, Lswipe/SwipeSettingsUI$SafHelper;->pendingProgress:Landroid/app/ProgressDialog;

    .line 2892
    if-eqz v0, :cond_0

    .line 2893
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 2894
    const/4 v0, 0x0

    sput-object v0, Lswipe/SwipeSettingsUI$SafHelper;->pendingProgress:Landroid/app/ProgressDialog;

    .line 2896
    :cond_0
    const-string v0, "dict_import"

    iget-object v1, p0, Lswipe/SwipeSettingsUI$DictJobUiTask;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 2906
    iget v1, p0, Lswipe/SwipeSettingsUI$DictJobUiTask;->result:I

    .line 2896
    if-eqz v0, :cond_2

    .line 2897
    nop

    .line 2898
    if-ltz v1, :cond_1

    .line 2899
    invoke-static {v1}, Lswipe/SwipeSettingsUI$SafHelper;->showDictRestartDialog(I)V

    .line 2900
    return-void

    .line 2902
    :cond_1
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u5bfc\u5165\u5931\u8d25\uff1a\u6587\u4ef6\u65e0\u6cd5\u89e3\u6790\u6216\u6ca1\u6709\u53ef\u5bfc\u5165\u7684\u8bcd"

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2903
    return-void

    .line 2906
    :cond_2
    nop

    .line 2907
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 2908
    if-gez v1, :cond_4

    .line 2909
    const/4 v2, -0x2

    if-ne v1, v2, :cond_3

    const-string v1, "\u627e\u4e0d\u5230\u7528\u6237\u8bcd\u5e93\uff1a\u5148\u7528\u8f93\u5165\u6cd5\u6253\u51e0\u4e2a\u5b57\uff0c\u751f\u6210\u8bcd\u5e93\u540e\u518d\u5bfc\u51fa"

    goto :goto_0

    :cond_3
    const-string v1, "\u5bfc\u51fa\u5931\u8d25"

    :goto_0
    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2910
    return-void

    .line 2912
    :cond_4
    const-string v2, "dict_export_full"

    iget-object v3, p0, Lswipe/SwipeSettingsUI$DictJobUiTask;->kind:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "\u5b8c\u6574\u8bcd\u5e93\u5df2\u5bfc\u51fa\uff08"

    goto :goto_1

    :cond_5
    const-string v2, "\u7eaf\u8bcd\u6761\u5df2\u5bfc\u51fa\uff08"

    .line 2913
    :goto_1
    const-string v3, "dict_export_raw"

    iget-object v4, p0, Lswipe/SwipeSettingsUI$DictJobUiTask;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 2914
    nop

    .line 2915
    const-string v2, "\u539f\u59cb\u8bcd\u5e93\u5df2\u5bfc\u51fa\uff08"

    const-string v3, " \u5b57\u8282\uff09"

    goto :goto_2

    .line 2917
    :cond_6
    const-string v3, " \u6761\uff09"

    .line 2919
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2920
    return-void
.end method
