.class Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;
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
    name = "ColorPickerConfirmClick"
.end annotation


# instance fields
.field private final defaultColor:Ljava/lang/String;

.field private final editText:Landroid/widget/EditText;

.field private final key:Ljava/lang/String;

.field private final rowPreview:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/view/View;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0

    .line 2506
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2507
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->key:Ljava/lang/String;

    .line 2508
    iput-object p2, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->rowPreview:Landroid/view/View;

    .line 2509
    iput-object p3, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->editText:Landroid/widget/EditText;

    .line 2510
    iput-object p4, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->defaultColor:Ljava/lang/String;

    .line 2511
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2515
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->editText:Landroid/widget/EditText;

    .line 2516
    if-eqz p1, :cond_1

    .line 2517
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2518
    iget-object p2, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->key:Ljava/lang/String;

    .line 2520
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2521
    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2522
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->rowPreview:Landroid/view/View;

    iget-object p2, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->defaultColor:Ljava/lang/String;

    invoke-static {p2}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    goto :goto_0

    .line 2524
    :cond_0
    invoke-static {p1}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    .line 2525
    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2526
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;->rowPreview:Landroid/view/View;

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2529
    :goto_0
    goto :goto_1

    .line 2528
    :catch_0
    move-exception p1

    .line 2531
    :cond_1
    :goto_1
    return-void
.end method
