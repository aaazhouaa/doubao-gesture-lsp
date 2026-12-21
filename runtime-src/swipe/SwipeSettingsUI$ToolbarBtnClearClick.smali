.class public Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;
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
    name = "ToolbarBtnClearClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private idx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 1761
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1762
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;->ctx:Landroid/content/Context;

    .line 1763
    iput p2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;->idx:I

    .line 1764
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 11

    .line 1768
    iget p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;->idx:I

    const-string p2, "_icon"

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1769
    const-string v9, "_bgcolor_dark"

    const-string v10, "_radius"

    const-string v0, "_func"

    const-string v1, "_text"

    const-string v2, "_icon"

    const-string v3, "_ox"

    const-string v4, "_oy"

    const-string v5, "_tsize"

    const-string v6, "_tcolor"

    const-string v7, "_tcolor_dark"

    const-string v8, "_bgcolor"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object p2

    .line 1770
    const/4 v1, 0x0

    move v0, v1

    :goto_0
    const/16 v2, 0xb

    const-string v3, "none"

    if-ge v0, v2, :cond_0

    .line 1771
    iget v2, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;->idx:I

    aget-object v4, p2, v0

    invoke-static {v2, v4}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1770
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1773
    :cond_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3

    .line 1774
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v0, 0x2f

    if-eq p2, v0, :cond_1

    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1776
    :goto_1
    :try_start_0
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1777
    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1780
    :cond_2
    goto :goto_2

    .line 1779
    :catchall_0
    move-exception v0

    .line 1782
    :cond_3
    :goto_2
    invoke-static {}, Lswipe/SwipeSettingsUI;->refreshToolbarPreview()V

    .line 1783
    sget-object p1, Lswipe/CustomToolbar;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 1784
    if-eqz p1, :cond_4

    .line 1785
    invoke-static {p1}, Lswipe/CustomToolbar;->rebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 1787
    :cond_4
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;->ctx:Landroid/content/Context;

    const-string p2, "\u5df2\u6e05\u9664\u8be5\u6309\u94ae"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1788
    return-void
.end method
