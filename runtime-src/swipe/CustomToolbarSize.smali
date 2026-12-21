.class public Lswipe/CustomToolbarSize;
.super Ljava/lang/Object;
.source "CustomToolbarSize.java"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 12
    sget-object v0, Lswipe/CustomToolbar;->bar:Landroid/widget/LinearLayout;

    .line 13
    if-nez v0, :cond_0

    .line 14
    return-void

    .line 16
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 17
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-nez v2, :cond_1

    .line 18
    return-void

    .line 20
    :cond_1
    check-cast v1, Landroid/widget/LinearLayout;

    .line 21
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    .line 22
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    .line 23
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 24
    if-eq v4, v0, :cond_2

    .line 25
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 26
    if-lez v4, :cond_2

    .line 27
    sget-object v0, Lswipe/CustomToolbar;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 28
    sget-object v0, Lswipe/CustomToolbar;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 29
    return-void

    .line 22
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 33
    :cond_3
    return-void
.end method
