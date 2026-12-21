.class public Lswipe/SwipeSettingsUI$KeyConfigSaveClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "KeyConfigSaveClick"
.end annotation


# instance fields
.field private displayEditText:Landroid/widget/EditText;

.field private editText:Landroid/widget/EditText;

.field private keyCode:I

.field private labelTextView:Landroid/widget/TextView;

.field private offsetXEditText:Landroid/widget/EditText;

.field private offsetYEditText:Landroid/widget/EditText;

.field private spinner:Landroid/widget/Spinner;

.field private swipeSymbolEditText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(ILandroid/widget/Spinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 457
    iput p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    .line 458
    iput-object p2, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->spinner:Landroid/widget/Spinner;

    .line 459
    iput-object p3, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->editText:Landroid/widget/EditText;

    .line 460
    iput-object p4, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->swipeSymbolEditText:Landroid/widget/EditText;

    .line 461
    iput-object p5, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->labelTextView:Landroid/widget/TextView;

    .line 462
    iput-object p6, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->displayEditText:Landroid/widget/EditText;

    .line 463
    iput-object p7, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->offsetXEditText:Landroid/widget/EditText;

    .line 464
    iput-object p8, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->offsetYEditText:Landroid/widget/EditText;

    .line 465
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 468
    iget v0, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-static {v0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->pkgKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->currentPkg()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->currentMode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->currentActivity()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Lswipe/FunctionManager;->getActionByIndex(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    iget-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 471
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "label_"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 472
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "none"

    if-eqz v0, :cond_0

    .line 473
    move-object p1, v1

    .line 475
    :cond_0
    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    iget-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->swipeSymbolEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "swipe_symbol_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 478
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 479
    move-object p1, v1

    .line 481
    :cond_1
    invoke-static {v0, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    iget-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->displayEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "swipe_symbol_display_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 484
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 485
    move-object p1, v1

    .line 487
    :cond_2
    invoke-static {v0, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    iget-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->offsetXEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 489
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "swipe_symbol_offset_x_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 490
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 491
    move-object p1, v1

    .line 493
    :cond_3
    invoke-static {v0, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    iget-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->offsetYEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "swipe_symbol_offset_y_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 496
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 497
    move-object p1, v1

    .line 499
    :cond_4
    invoke-static {v0, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    sget-object p1, Lswipe/SwipeSettingsUI;->customCommandEditText:Landroid/widget/EditText;

    .line 501
    const-string v0, "swipe_custom_command_"

    if-eqz p1, :cond_6

    .line 502
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 503
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 504
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 505
    move-object p1, v1

    .line 507
    :cond_5
    invoke-static {v4, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :cond_6
    sget-object p1, Lswipe/SwipeSettingsUI;->symbolTextView:Landroid/widget/TextView;

    .line 510
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 511
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_8

    .line 512
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 513
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 514
    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 516
    :cond_7
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 517
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 519
    :goto_0
    goto :goto_1

    .line 520
    :cond_8
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 523
    :goto_1
    iget-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->labelTextView:Landroid/widget/TextView;

    .line 524
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 525
    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 526
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 527
    const-string p2, "\u6307\u4ee4"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 528
    return-void

    .line 530
    :cond_9
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    return-void

    .line 534
    :cond_a
    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 535
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 536
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    return-void

    .line 539
    :cond_b
    iget p2, p0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;->keyCode:I

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 540
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 541
    const-string p2, "\u65e0"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 543
    :cond_c
    invoke-static {p2}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 545
    :goto_2
    return-void
.end method
