.class Lswipe/SwipeSettingsUI$SectionToggleClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SectionToggleClick"
.end annotation


# instance fields
.field final val$arrow:Landroid/widget/TextView;

.field final val$content:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 2835
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2836
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SectionToggleClick;->val$content:Landroid/widget/LinearLayout;

    .line 2837
    iput-object p2, p0, Lswipe/SwipeSettingsUI$SectionToggleClick;->val$arrow:Landroid/widget/TextView;

    .line 2838
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2842
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SectionToggleClick;->val$content:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    .line 2846
    iget-object v0, p0, Lswipe/SwipeSettingsUI$SectionToggleClick;->val$content:Landroid/widget/LinearLayout;

    .line 2842
    const/16 v1, 0x8

    if-ne p1, v1, :cond_0

    .line 2843
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2844
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SectionToggleClick;->val$arrow:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setRotation(F)V

    goto :goto_0

    .line 2846
    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2847
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SectionToggleClick;->val$arrow:Landroid/widget/TextView;

    const/high16 v0, 0x42b40000    # 90.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setRotation(F)V

    .line 2849
    :goto_0
    return-void
.end method
