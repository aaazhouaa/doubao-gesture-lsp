.class public Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;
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
    name = "ToolbarSortMenuClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private idx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;->ctx:Landroid/content/Context;

    .line 182
    iput p2, p0, Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;->idx:I

    .line 183
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 188
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;->ctx:Landroid/content/Context;

    .line 189
    iget v0, p0, Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;->idx:I

    .line 190
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p2, v2, :cond_1

    .line 191
    const/4 p2, -0x1

    invoke-static {v0, p2}, Lswipe/SwipeSettingsUI;->toolbarNeighborSlot(II)I

    move-result p2

    .line 192
    if-nez p2, :cond_0

    .line 193
    const-string p2, "\u5df2\u7ecf\u5728\u6700\u5de6\u8fb9"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 194
    return-void

    .line 196
    :cond_0
    invoke-static {v0, p2}, Lswipe/SwipeSettingsUI;->swapToolbarSlots(II)V

    .line 197
    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    if-ne p2, v3, :cond_4

    .line 198
    invoke-static {v0, v2}, Lswipe/SwipeSettingsUI;->toolbarNeighborSlot(II)I

    move-result p2

    .line 199
    if-nez p2, :cond_2

    .line 200
    const-string p2, "\u5df2\u7ecf\u5728\u6700\u53f3\u8fb9"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 201
    return-void

    .line 203
    :cond_2
    invoke-static {v0, p2}, Lswipe/SwipeSettingsUI;->swapToolbarSlots(II)V

    .line 204
    nop

    .line 208
    :goto_0
    invoke-static {}, Lswipe/SwipeSettingsUI;->refreshToolbarPreview()V

    .line 209
    sget-object p2, Lswipe/CustomToolbar;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 210
    if-eqz p2, :cond_3

    .line 211
    invoke-static {p2}, Lswipe/CustomToolbar;->rebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 213
    :cond_3
    const-string p2, "\u5df2\u79fb\u52a8\uff0c\u5de5\u5177\u6761\u5df2\u5373\u65f6\u66f4\u65b0"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 214
    return-void

    .line 205
    :cond_4
    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showToolbarButtonDialog(Landroid/content/Context;I)V

    .line 206
    return-void
.end method
