.class Lswipe/SwipeSettingsUI$ColorTextWatcher;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ColorTextWatcher"
.end annotation


# instance fields
.field private final defaultColor:Ljava/lang/String;

.field private final preview:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 2729
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2730
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ColorTextWatcher;->preview:Landroid/view/View;

    .line 2731
    iput-object p2, p0, Lswipe/SwipeSettingsUI$ColorTextWatcher;->defaultColor:Ljava/lang/String;

    .line 2732
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 2737
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2738
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2739
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorTextWatcher;->defaultColor:Ljava/lang/String;

    .line 2742
    :cond_0
    :try_start_0
    invoke-static {p1}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2745
    goto :goto_0

    .line 2743
    :catch_0
    move-exception p1

    .line 2744
    const/high16 p1, -0x1000000

    .line 2746
    :goto_0
    iget-object v0, p0, Lswipe/SwipeSettingsUI$ColorTextWatcher;->preview:Landroid/view/View;

    invoke-static {v0, p1}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 2747
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2751
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2755
    return-void
.end method
