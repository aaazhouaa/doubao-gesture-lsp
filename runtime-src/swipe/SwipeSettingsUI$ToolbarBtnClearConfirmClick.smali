.class public Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ToolbarBtnClearConfirmClick"
.end annotation


# instance fields
.field private final configDialog:Landroid/content/DialogInterface;

.field private final ctx:Landroid/content/Context;

.field private final idx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/content/DialogInterface;)V
    .locals 0

    .line 2109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2110
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;->ctx:Landroid/content/Context;

    .line 2111
    iput p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;->idx:I

    .line 2112
    iput-object p3, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;->configDialog:Landroid/content/DialogInterface;

    .line 2113
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 2117
    iget-object v0, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;->configDialog:Landroid/content/DialogInterface;

    .line 2118
    if-eqz v0, :cond_0

    .line 2119
    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    .line 2121
    :cond_0
    new-instance v0, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;

    iget-object v1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;->ctx:Landroid/content/Context;

    iget v2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;->idx:I

    invoke-direct {v0, v1, v2}, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, p1, p2}, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;->onClick(Landroid/content/DialogInterface;I)V

    .line 2122
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2126
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2127
    const-string v0, "\u6e05\u9664\u786e\u8ba4"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2128
    const-string v0, "\u786e\u5b9a\u8981\u6e05\u9664\u8be5\u6309\u94ae\u7684\u5168\u90e8\u914d\u7f6e\u5417\uff1f"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2129
    const-string v0, "\u786e\u5b9a"

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2130
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2131
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2132
    return-void
.end method
