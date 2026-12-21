.class public Lswipe/SwipeSettingsUI$ToolbarPositionPickClick;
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
    name = "ToolbarPositionPickClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private valueTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0

    .line 1915
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1916
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPositionPickClick;->ctx:Landroid/content/Context;

    .line 1917
    iput-object p2, p0, Lswipe/SwipeSettingsUI$ToolbarPositionPickClick;->valueTv:Landroid/widget/TextView;

    .line 1918
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1924
    packed-switch p2, :pswitch_data_0

    .line 1942
    return-void

    .line 1938
    :pswitch_0
    nop

    .line 1939
    nop

    .line 1940
    const-string p1, "right"

    const-string p2, "\u53f3\u4fa7"

    goto :goto_0

    .line 1934
    :pswitch_1
    nop

    .line 1935
    nop

    .line 1936
    const-string p1, "left"

    const-string p2, "\u5de6\u4fa7"

    goto :goto_0

    .line 1930
    :pswitch_2
    nop

    .line 1931
    nop

    .line 1932
    const-string p1, "bottom"

    const-string p2, "\u5e95\u90e8"

    goto :goto_0

    .line 1926
    :pswitch_3
    nop

    .line 1927
    nop

    .line 1928
    const-string p1, "top"

    const-string p2, "\u9876\u90e8"

    .line 1944
    :goto_0
    const-string v0, "toolbar_position"

    invoke-static {v0, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1945
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPositionPickClick;->valueTv:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u25b6"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1946
    sget-object p1, Lswipe/CustomToolbar;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 1947
    if-eqz p1, :cond_0

    .line 1948
    invoke-static {p1}, Lswipe/CustomToolbar;->rebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 1950
    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
