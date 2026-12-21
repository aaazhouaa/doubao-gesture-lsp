.class Lswipe/SwipeSettingsUI$MonetPickClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MonetPickClick"
.end annotation


# instance fields
.field private final check:Landroid/widget/CheckBox;

.field private final label:Landroid/widget/Button;

.field private final preview:Landroid/view/View;

.field private final type:I


# direct methods
.method constructor <init>(ILandroid/widget/Button;Landroid/view/View;Landroid/widget/CheckBox;)V
    .locals 0

    .line 2660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2661
    iput p1, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->type:I

    .line 2662
    iput-object p2, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->label:Landroid/widget/Button;

    .line 2663
    iput-object p3, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->preview:Landroid/view/View;

    .line 2664
    iput-object p4, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->check:Landroid/widget/CheckBox;

    .line 2665
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 2671
    iget-object p1, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->check:Landroid/widget/CheckBox;

    .line 2672
    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2673
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 2675
    :cond_0
    iget p1, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->type:I

    if-nez p1, :cond_1

    .line 2676
    sget p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    add-int/2addr p1, v0

    rem-int/lit8 p1, p1, 0x5

    .line 2677
    sput p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    .line 2678
    invoke-static {p1}, Lswipe/SwipeSettingsUI;->getMonetPrefixLabel(I)Ljava/lang/String;

    move-result-object p1

    .line 2679
    nop

    .line 2680
    const-string v0, "\u989c\u8272\u7ec4\uff1a"

    goto :goto_0

    .line 2681
    :cond_1
    sget p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    add-int/2addr p1, v0

    rem-int/lit8 p1, p1, 0xd

    .line 2682
    sput p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    .line 2683
    invoke-static {p1}, Lswipe/SwipeSettingsUI;->getMonetToneName(I)Ljava/lang/String;

    move-result-object p1

    .line 2684
    const-string v0, "\u4eae\u5ea6\uff1a"

    .line 2686
    :goto_0
    iget-object v1, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->label:Landroid/widget/Button;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "  >"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2687
    iget-object p1, p0, Lswipe/SwipeSettingsUI$MonetPickClick;->preview:Landroid/view/View;

    invoke-static {}, Lswipe/SwipeSettingsUI;->getMonetPreviewColor()I

    move-result v0

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 2688
    sget-object p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 2689
    if-eqz p1, :cond_2

    .line 2690
    invoke-static {}, Lswipe/SwipeSettingsUI;->buildMonetToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2692
    :cond_2
    return-void
.end method
