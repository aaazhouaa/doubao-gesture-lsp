.class public Lswipe/SwipeSettingsUI$ToolbarPositionClick;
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
    name = "ToolbarPositionClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private valueTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0

    .line 1894
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1895
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPositionClick;->ctx:Landroid/content/Context;

    .line 1896
    iput-object p2, p0, Lswipe/SwipeSettingsUI$ToolbarPositionClick;->valueTv:Landroid/widget/TextView;

    .line 1897
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1901
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPositionClick;->ctx:Landroid/content/Context;

    .line 1902
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1903
    const-string v1, "\u9009\u62e9\u4fa7\u680f\u4f4d\u7f6e"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1904
    const-string v1, "\u5de6\u4fa7"

    const-string v2, "\u53f3\u4fa7"

    const-string v3, "\u9876\u90e8"

    const-string v4, "\u5e95\u90e8"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lswipe/SwipeSettingsUI$ToolbarPositionPickClick;

    iget-object v3, p0, Lswipe/SwipeSettingsUI$ToolbarPositionClick;->valueTv:Landroid/widget/TextView;

    invoke-direct {v2, p1, v3}, Lswipe/SwipeSettingsUI$ToolbarPositionPickClick;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1905
    const/4 p1, 0x0

    move-object v1, p1

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {v0, v1, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1906
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1907
    return-void
.end method
