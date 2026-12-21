.class public Lswipe/SwipeSettingsUI$ToolbarIconClearClick;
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
    name = "ToolbarIconClearClick"
.end annotation


# instance fields
.field private final iconEt:Landroid/widget/EditText;

.field private final stateText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;Landroid/widget/TextView;)V
    .locals 0

    .line 2140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2141
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarIconClearClick;->iconEt:Landroid/widget/EditText;

    .line 2142
    iput-object p2, p0, Lswipe/SwipeSettingsUI$ToolbarIconClearClick;->stateText:Landroid/widget/TextView;

    .line 2143
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2147
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarIconClearClick;->iconEt:Landroid/widget/EditText;

    .line 2148
    if-eqz p1, :cond_0

    .line 2149
    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2151
    :cond_0
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarIconClearClick;->stateText:Landroid/widget/TextView;

    .line 2152
    if-eqz p1, :cond_1

    .line 2153
    const-string v0, "\u6309\u94ae\u56fe\u6807\uff08\u672a\u8bbe\u7f6e\uff09"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2155
    :cond_1
    return-void
.end method
