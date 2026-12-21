.class public Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;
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
    name = "ToolbarBtnSaveClick"
.end annotation


# instance fields
.field private cmdEt:Landroid/widget/EditText;

.field private ctx:Landroid/content/Context;

.field private iconEt:Landroid/widget/EditText;

.field private idx:I

.field private oxEt:Landroid/widget/EditText;

.field private oyEt:Landroid/widget/EditText;

.field private spinner:Landroid/widget/Spinner;

.field private textEt:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/widget/Spinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 1650
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1651
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->ctx:Landroid/content/Context;

    .line 1652
    iput p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    .line 1653
    iput-object p3, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->spinner:Landroid/widget/Spinner;

    .line 1654
    iput-object p4, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->cmdEt:Landroid/widget/EditText;

    .line 1655
    iput-object p5, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->textEt:Landroid/widget/EditText;

    .line 1656
    iput-object p6, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->iconEt:Landroid/widget/EditText;

    .line 1657
    iput-object p7, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->oxEt:Landroid/widget/EditText;

    .line 1658
    iput-object p8, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->oyEt:Landroid/widget/EditText;

    .line 1659
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 1664
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->cmdEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1665
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1666
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lswipe/FunctionManager;->getActionByIndex(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1668
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cmd:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1670
    :goto_0
    iget p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string v0, "_func"

    invoke-static {p2, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1671
    iget p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string p2, "_text"

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1672
    iget-object p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->textEt:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1673
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "none"

    if-eqz v0, :cond_1

    .line 1674
    move-object p2, v1

    .line 1676
    :cond_1
    invoke-static {p1, p2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1677
    iget p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string p2, "_icon"

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1678
    iget-object p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->iconEt:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1679
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1680
    move-object p2, v1

    .line 1682
    :cond_2
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 1683
    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1684
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 1685
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2f

    if-eq v3, v4, :cond_3

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1687
    :goto_1
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1688
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1691
    :cond_4
    goto :goto_2

    .line 1690
    :catchall_0
    move-exception v0

    .line 1694
    :cond_5
    :goto_2
    invoke-static {p1, p2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1695
    iget p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string p2, "_ox"

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1696
    iget-object p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->oxEt:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1697
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1698
    move-object p2, v1

    .line 1700
    :cond_6
    invoke-static {p1, p2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1701
    iget p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string p2, "_oy"

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1702
    iget-object p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->oyEt:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1703
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1704
    move-object p2, v1

    .line 1706
    :cond_7
    invoke-static {p1, p2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1707
    sget-object p1, Lswipe/SwipeSettingsUI;->toolbarSizeEditText:Landroid/widget/EditText;

    .line 1708
    if-eqz p1, :cond_9

    .line 1709
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1710
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 1711
    move-object p1, v1

    .line 1713
    :cond_8
    iget p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string v0, "_tsize"

    invoke-static {p2, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1715
    :cond_9
    sget-object p1, Lswipe/SwipeSettingsUI;->toolbarIconSizeEditText:Landroid/widget/EditText;

    .line 1716
    if-eqz p1, :cond_b

    .line 1717
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1718
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_a

    .line 1719
    move-object p1, v1

    .line 1721
    :cond_a
    iget p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string v0, "_isize"

    invoke-static {p2, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1723
    :cond_b
    sget-object p1, Lswipe/SwipeSettingsUI;->toolbarColorLightEditText:Landroid/widget/EditText;

    .line 1724
    if-eqz p1, :cond_d

    .line 1725
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1726
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_c

    .line 1727
    move-object p1, v1

    .line 1729
    :cond_c
    iget p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string v0, "_tcolor"

    invoke-static {p2, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1731
    :cond_d
    sget-object p1, Lswipe/SwipeSettingsUI;->toolbarColorDarkEditText:Landroid/widget/EditText;

    .line 1732
    if-eqz p1, :cond_f

    .line 1733
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1734
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_e

    .line 1735
    move-object p1, v1

    .line 1737
    :cond_e
    iget p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string v0, "_tcolor_dark"

    invoke-static {p2, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1739
    :cond_f
    sget-object p1, Lswipe/SwipeSettingsUI;->toolbarRadiusEditText:Landroid/widget/EditText;

    .line 1740
    if-eqz p1, :cond_11

    .line 1741
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1742
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_10

    .line 1743
    goto :goto_3

    .line 1742
    :cond_10
    move-object v1, p1

    .line 1745
    :goto_3
    iget p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->idx:I

    const-string p2, "_radius"

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1747
    :cond_11
    invoke-static {}, Lswipe/SwipeSettingsUI;->refreshToolbarPreview()V

    .line 1748
    sget-object p1, Lswipe/CustomToolbar;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 1749
    if-eqz p1, :cond_12

    .line 1750
    invoke-static {p1}, Lswipe/CustomToolbar;->rebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 1752
    :cond_12
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;->ctx:Landroid/content/Context;

    const-string p2, "\u5df2\u4fdd\u5b58\uff0c\u5de5\u5177\u6761\u5df2\u5373\u65f6\u66f4\u65b0"

    invoke-static {p1, p2, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1753
    return-void
.end method
