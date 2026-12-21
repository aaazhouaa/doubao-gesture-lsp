.class Lswipe/SwipeSettingsUI$MonetToggleListener;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MonetToggleListener"
.end annotation


# instance fields
.field private final preview:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 2699
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2700
    iput-object p1, p0, Lswipe/SwipeSettingsUI$MonetToggleListener;->preview:Landroid/view/View;

    .line 2701
    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 2705
    sput-boolean p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    .line 2706
    if-eqz p2, :cond_1

    .line 2707
    iget-object p1, p0, Lswipe/SwipeSettingsUI$MonetToggleListener;->preview:Landroid/view/View;

    invoke-static {}, Lswipe/SwipeSettingsUI;->getMonetPreviewColor()I

    move-result p2

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 2708
    sget-object p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 2709
    if-eqz p1, :cond_0

    .line 2710
    invoke-static {}, Lswipe/SwipeSettingsUI;->buildMonetToken()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2711
    return-void

    .line 2713
    :cond_0
    return-void

    .line 2715
    :cond_1
    sget p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    const/4 p2, 0x3

    new-array p2, p2, [F

    sget v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    const/4 v1, 0x0

    aput v0, p2, v1

    sget v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentS:F

    const/4 v1, 0x1

    aput v0, p2, v1

    sget v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentV:F

    const/4 v1, 0x2

    aput v0, p2, v1

    invoke-static {p1, p2}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    .line 2716
    iget-object p2, p0, Lswipe/SwipeSettingsUI$MonetToggleListener;->preview:Landroid/view/View;

    invoke-static {p2, p1}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 2717
    sget-object p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 2718
    if-eqz p2, :cond_2

    .line 2719
    invoke-static {p1}, Lswipe/SwipeSettingsUI;->formatColorHex(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2721
    :cond_2
    return-void
.end method
