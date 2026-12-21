.class Lswipe/SwipeSettingsUI$ColorSeekBarListener;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ColorSeekBarListener"
.end annotation


# static fields
.field public static currentA:I

.field public static currentH:F

.field public static currentS:F

.field public static currentV:F

.field public static dialogCheck:Landroid/widget/CheckBox;

.field public static dialogEdit:Landroid/widget/EditText;

.field public static hueSeekBar:Landroid/widget/SeekBar;

.field public static monetMode:Z

.field public static monetPrefix:I

.field public static monetTone:I

.field public static saturationSeekBar:Landroid/widget/SeekBar;


# instance fields
.field private final preview:Landroid/view/View;

.field private final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/SeekBar;Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 1830
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1831
    iput-object p2, p0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->preview:Landroid/view/View;

    .line 1832
    iput-object p3, p0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->type:Ljava/lang/String;

    .line 1833
    const-string p2, "\u8272\u76f8 (Hue)"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1834
    sput-object p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->hueSeekBar:Landroid/widget/SeekBar;

    goto :goto_0

    .line 1835
    :cond_0
    const-string p2, "\u9971\u548c\u5ea6 (Saturation)"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1836
    sput-object p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->saturationSeekBar:Landroid/widget/SeekBar;

    .line 1838
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 6

    .line 1843
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->type:Ljava/lang/String;

    .line 1844
    const-string p3, "\u900f\u660e\u5ea6 (Alpha)"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogCheck:Landroid/widget/CheckBox;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1845
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1847
    :cond_0
    const-string v0, "\u8272\u76f8 (Hue)"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1848
    int-to-float p2, p2

    sput p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    goto :goto_0

    .line 1849
    :cond_1
    const-string v2, "\u9971\u548c\u5ea6 (Saturation)"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    if-eqz v2, :cond_2

    .line 1850
    int-to-float p2, p2

    div-float/2addr p2, v3

    sput p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentS:F

    goto :goto_0

    .line 1851
    :cond_2
    const-string v2, "\u4eae\u5ea6 (Value)"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1852
    int-to-float p2, p2

    div-float/2addr p2, v3

    sput p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentV:F

    goto :goto_0

    .line 1853
    :cond_3
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 1854
    sput p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    .line 1856
    :cond_4
    :goto_0
    sget-boolean p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    if-eqz p2, :cond_6

    .line 1857
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->preview:Landroid/view/View;

    invoke-static {}, Lswipe/SwipeSettingsUI;->getMonetPreviewColor()I

    move-result p2

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 1858
    sget-object p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 1859
    if-eqz p1, :cond_5

    .line 1860
    invoke-static {}, Lswipe/SwipeSettingsUI;->buildMonetToken()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1861
    return-void

    .line 1863
    :cond_5
    return-void

    .line 1865
    :cond_6
    sget p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    const/4 p3, 0x3

    new-array v2, p3, [F

    sget v3, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    aput v3, v2, v1

    sget v3, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentS:F

    const/4 v4, 0x1

    aput v3, v2, v4

    sget v3, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentV:F

    const/4 v5, 0x2

    aput v3, v2, v5

    invoke-static {p2, v2}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p2

    .line 1866
    iget-object v2, p0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->preview:Landroid/view/View;

    invoke-static {v2, p2}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 1867
    sget-object v2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 1868
    if-eqz v2, :cond_7

    .line 1869
    invoke-static {p2}, Lswipe/SwipeSettingsUI;->formatColorHex(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1871
    :cond_7
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 1872
    new-array p1, p3, [F

    sget p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    aput p2, p1, v1

    const/high16 p2, 0x3f800000    # 1.0f

    aput p2, p1, v4

    aput p2, p1, v5

    const/16 p2, 0xff

    invoke-static {p2, p1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    .line 1873
    sget-object p2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->saturationSeekBar:Landroid/widget/SeekBar;

    .line 1874
    if-eqz p2, :cond_8

    .line 1875
    invoke-static {p2, p1}, Lswipe/SwipeSettingsUI;->updateSaturationBackground(Landroid/widget/SeekBar;I)V

    .line 1878
    :cond_8
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1882
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1886
    return-void
.end method
