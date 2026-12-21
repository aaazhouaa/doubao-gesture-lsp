.class public final Lswipe/ClipboardSearchAdapter;
.super Landroid/widget/ArrayAdapter;
.source "ClipboardSearchAdapter.java"


# static fields
.field public static keyword:Ljava/lang/String;


# instance fields
.field private final a:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 23
    iput p4, p0, Lswipe/ClipboardSearchAdapter;->a:I

    .line 24
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    .line 28
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 29
    instance-of p2, p1, Landroid/widget/TextView;

    if-nez p2, :cond_0

    .line 30
    return-object p1

    .line 32
    :cond_0
    move-object p2, p1

    check-cast p2, Landroid/widget/TextView;

    .line 33
    iget p3, p0, Lswipe/ClipboardSearchAdapter;->a:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 34
    sget-object p3, Lswipe/ClipboardSearchAdapter;->keyword:Ljava/lang/String;

    .line 35
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 36
    return-object p1

    .line 38
    :cond_1
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 39
    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 40
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 41
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    .line 42
    const-string v3, "swipe_clipboard_search_highlight"

    const v4, -0xb07b01

    invoke-static {v3, v4, v4}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result v3

    .line 44
    const/4 v4, 0x0

    .line 46
    :goto_0
    invoke-virtual {v0, p3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 47
    if-gez v4, :cond_2

    .line 48
    nop

    .line 54
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    return-object p1

    .line 50
    :cond_2
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v5, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int v6, v4, v2

    const/16 v7, 0x21

    invoke-virtual {v1, v5, v4, v6, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 51
    new-instance v5, Landroid/text/style/StyleSpan;

    const/4 v8, 0x1

    invoke-direct {v5, v8}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v1, v5, v4, v6, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 52
    add-int/lit8 v4, v4, 0x1

    .line 53
    goto :goto_0
.end method
