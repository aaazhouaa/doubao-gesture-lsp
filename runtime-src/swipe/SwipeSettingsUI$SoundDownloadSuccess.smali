.class public Lswipe/SwipeSettingsUI$SoundDownloadSuccess;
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
    name = "SoundDownloadSuccess"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/ProgressDialog;

.field private ordinal:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;I)V
    .locals 0

    .line 805
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 806
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;->context:Landroid/content/Context;

    .line 807
    iput-object p2, p0, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;->dialog:Landroid/app/ProgressDialog;

    .line 808
    iput p3, p0, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;->ordinal:I

    .line 809
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 813
    iget-object v0, p0, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;->context:Landroid/content/Context;

    invoke-static {v0}, Lswipe/ThemeManager;->loadCustomSounds(Landroid/content/Context;)V

    .line 814
    iget-object v0, p0, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;->dialog:Landroid/app/ProgressDialog;

    .line 815
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 816
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 818
    :cond_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6309\u952e\u97f3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lswipe/SwipeSettingsUI$SoundDownloadSuccess;->ordinal:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5df2\u4fdd\u5b58\uff0c\u7acb\u5373\u751f\u6548"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 819
    return-void
.end method
