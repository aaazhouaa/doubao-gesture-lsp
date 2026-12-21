.class public Lswipe/SwipeSettingsUI$KeyConfigClearClick;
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
    name = "KeyConfigClearClick"
.end annotation


# instance fields
.field private keyCode:I

.field private keyDialog:Landroid/content/DialogInterface;

.field private labelTextView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(ILandroid/widget/TextView;Landroid/content/DialogInterface;)V
    .locals 0

    .line 554
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 555
    iput p1, p0, Lswipe/SwipeSettingsUI$KeyConfigClearClick;->keyCode:I

    .line 556
    iput-object p2, p0, Lswipe/SwipeSettingsUI$KeyConfigClearClick;->labelTextView:Landroid/widget/TextView;

    .line 557
    iput-object p3, p0, Lswipe/SwipeSettingsUI$KeyConfigClearClick;->keyDialog:Landroid/content/DialogInterface;

    .line 558
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 562
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$KeyConfigClearClick;->labelTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 563
    const-string v0, "\u6e05\u9664\u786e\u8ba4"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 564
    const-string v0, "\u786e\u5b9a\u8981\u6e05\u9664\u8be5\u6309\u952e\u7684\u5168\u90e8\u914d\u7f6e\u5417\uff1f"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 565
    new-instance v0, Lswipe/SwipeSettingsUI$KeySwipeConfigSaveClick;

    iget v1, p0, Lswipe/SwipeSettingsUI$KeyConfigClearClick;->keyCode:I

    iget-object v2, p0, Lswipe/SwipeSettingsUI$KeyConfigClearClick;->labelTextView:Landroid/widget/TextView;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$KeyConfigClearClick;->keyDialog:Landroid/content/DialogInterface;

    invoke-direct {v0, v1, v2, v3}, Lswipe/SwipeSettingsUI$KeySwipeConfigSaveClick;-><init>(ILandroid/widget/TextView;Landroid/content/DialogInterface;)V

    const-string v1, "\u786e\u5b9a"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 566
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 567
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 568
    return-void
.end method
