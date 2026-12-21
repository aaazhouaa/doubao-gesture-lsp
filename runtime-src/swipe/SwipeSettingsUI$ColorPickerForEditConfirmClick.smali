.class Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ColorPickerForEditConfirmClick"
.end annotation


# instance fields
.field private final boxEdit:Landroid/widget/EditText;

.field private final end:I

.field private final start:I

.field private final target:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;IILandroid/widget/EditText;)V
    .locals 0

    .line 2765
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2766
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->target:Landroid/widget/EditText;

    .line 2767
    iput p2, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->start:I

    .line 2768
    iput p3, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->end:I

    .line 2769
    iput-object p4, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->boxEdit:Landroid/widget/EditText;

    .line 2770
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 2774
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->boxEdit:Landroid/widget/EditText;

    .line 2775
    if-eqz p1, :cond_2

    .line 2776
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2777
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2778
    return-void

    .line 2781
    :cond_0
    :try_start_0
    invoke-static {p1}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 2782
    iget-object p2, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->target:Landroid/widget/EditText;

    .line 2783
    if-eqz p2, :cond_1

    .line 2784
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    iget v0, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->start:I

    iget v1, p0, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;->end:I

    invoke-interface {p2, v0, v1, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2787
    :cond_1
    goto :goto_0

    .line 2786
    :catch_0
    move-exception p1

    .line 2789
    :cond_2
    :goto_0
    return-void
.end method
