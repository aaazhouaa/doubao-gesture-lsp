.class Lswipe/LSHook$1;
.super Ljava/lang/Object;
.source "LSHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/LSHook;->tintEmojiTab(Landroid/view/View;IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bgTint:Landroid/content/res/ColorStateList;

.field final synthetic val$tabLayout:Lcom/google/android/material/tabs/TabLayout;

.field final synthetic val$text:I


# direct methods
.method constructor <init>(Lcom/google/android/material/tabs/TabLayout;Landroid/content/res/ColorStateList;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4121
    iput-object p1, p0, Lswipe/LSHook$1;->val$tabLayout:Lcom/google/android/material/tabs/TabLayout;

    iput-object p2, p0, Lswipe/LSHook$1;->val$bgTint:Landroid/content/res/ColorStateList;

    iput p3, p0, Lswipe/LSHook$1;->val$text:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 4124
    iget-object v0, p0, Lswipe/LSHook$1;->val$tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I

    move-result v0

    .line 4125
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 4126
    iget-object v2, p0, Lswipe/LSHook$1;->val$tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v2, v1}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v2

    .line 4127
    if-nez v2, :cond_0

    .line 4128
    goto :goto_1

    .line 4130
    :cond_0
    invoke-virtual {v2}, Lcom/google/android/material/tabs/TabLayout$Tab;->getCustomView()Landroid/view/View;

    move-result-object v2

    .line 4131
    if-nez v2, :cond_1

    .line 4132
    goto :goto_1

    .line 4134
    :cond_1
    iget-object v3, p0, Lswipe/LSHook$1;->val$bgTint:Landroid/content/res/ColorStateList;

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 4135
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 4136
    check-cast v2, Landroid/widget/TextView;

    iget v3, p0, Lswipe/LSHook$1;->val$text:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4125
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4139
    :cond_3
    return-void
.end method
