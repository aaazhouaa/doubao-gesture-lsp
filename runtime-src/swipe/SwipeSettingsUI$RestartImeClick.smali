.class public Lswipe/SwipeSettingsUI$RestartImeClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RestartImeClick"
.end annotation


# instance fields
.field final val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 942
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 943
    iput-object p1, p0, Lswipe/SwipeSettingsUI$RestartImeClick;->val$context:Landroid/content/Context;

    .line 944
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 948
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$RestartImeClick;->val$context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 949
    const-string v0, "\u91cd\u542f\u8f93\u5165\u6cd5"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 950
    const-string v0, "\u786e\u5b9a\u8981\u91cd\u542f\u8f93\u5165\u6cd5\u5417\uff1f"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 951
    new-instance v0, Lswipe/SwipeSettingsUI$RestartImeConfirmClick;

    invoke-direct {v0}, Lswipe/SwipeSettingsUI$RestartImeConfirmClick;-><init>()V

    const-string v1, "\u786e\u5b9a"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 952
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 953
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 954
    return-void
.end method
