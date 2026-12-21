.class public final Lswipe/ClipboardSearchWatcher;
.super Ljava/lang/Object;
.source "ClipboardSearchWatcher.java"

# interfaces
.implements Landroid/text/TextWatcher;


# static fields
.field public static sLlmH:I


# instance fields
.field private final a:Landroid/widget/EditText;

.field private final b:Landroid/widget/ListView;

.field private final c:Landroid/content/Context;

.field private final d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/widget/EditText;Landroid/widget/ListView;Landroid/content/Context;Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lswipe/ClipboardSearchWatcher;->e:Ljava/util/List;

    .line 33
    iput-object p1, p0, Lswipe/ClipboardSearchWatcher;->a:Landroid/widget/EditText;

    .line 34
    iput-object p2, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    .line 35
    iput-object p3, p0, Lswipe/ClipboardSearchWatcher;->c:Landroid/content/Context;

    .line 36
    iput-object p4, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 37
    return-void
.end method

.method private static clearList(Landroid/widget/ListView;)V
    .locals 1

    .line 40
    if-eqz p0, :cond_0

    .line 41
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 42
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 44
    :cond_0
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 12

    .line 49
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 50
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    invoke-static {p1}, Lswipe/ClipboardSearchWatcher;->clearList(Landroid/widget/ListView;)V

    .line 51
    return-void

    .line 53
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 55
    const/16 v1, 0x32

    invoke-static {p1, v1}, Lswipe/NativeManager;->searchClipboardHistory(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 56
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 57
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    invoke-static {p1}, Lswipe/ClipboardSearchWatcher;->clearList(Landroid/widget/ListView;)V

    .line 58
    return-void

    .line 60
    :cond_1
    const-string v2, "\u0001"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 61
    array-length v2, p1

    const/4 v3, 0x1

    if-gt v2, v3, :cond_2

    .line 62
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    invoke-static {p1}, Lswipe/ClipboardSearchWatcher;->clearList(Landroid/widget/ListView;)V

    .line 63
    return-void

    .line 65
    :cond_2
    const/4 v2, 0x0

    aget-object v4, p1, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 66
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lswipe/ClipboardSearchWatcher;->e:Ljava/util/List;

    .line 67
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 68
    move v6, v3

    :goto_0
    add-int/lit8 v7, v4, 0x1

    if-ge v6, v7, :cond_8

    array-length v7, p1

    if-ge v6, v7, :cond_8

    .line 69
    aget-object v7, p1, v6

    .line 70
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-gtz v8, :cond_3

    .line 71
    goto :goto_2

    .line 73
    :cond_3
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    .line 74
    if-gez v8, :cond_4

    .line 75
    goto :goto_2

    .line 77
    :cond_4
    iget-object v9, p0, Lswipe/ClipboardSearchWatcher;->e:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    .line 82
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    .line 83
    add-int/lit8 v11, v8, -0x32

    .line 84
    if-gez v11, :cond_5

    .line 85
    move v11, v2

    .line 87
    :cond_5
    add-int/2addr v8, v10

    add-int/2addr v8, v1

    .line 88
    if-le v8, v9, :cond_6

    .line 89
    goto :goto_1

    .line 88
    :cond_6
    move v9, v8

    .line 91
    :goto_1
    if-le v11, v9, :cond_7

    .line 92
    move v11, v9

    .line 94
    :cond_7
    invoke-virtual {v7, v11, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 96
    :cond_8
    const-string p1, "swipe_clipboard_search_text"

    const v3, -0xddddde

    const v4, -0x1f1f20

    invoke-static {p1, v3, v4}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result p1

    .line 98
    sput-object v0, Lswipe/ClipboardSearchAdapter;->keyword:Ljava/lang/String;

    .line 99
    iget-object v0, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    new-instance v3, Lswipe/ClipboardSearchAdapter;

    iget-object v4, p0, Lswipe/ClipboardSearchWatcher;->c:Landroid/content/Context;

    const v6, 0x1090003

    invoke-direct {v3, v4, v6, v5, p1}, Lswipe/ClipboardSearchAdapter;-><init>(Landroid/content/Context;ILjava/util/List;I)V

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 101
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 102
    sget p1, Lswipe/ClipboardSearchWatcher;->sLlmH:I

    if-nez p1, :cond_9

    .line 103
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    const v0, 0x7f0a04b9

    invoke-virtual {p1, v0}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 104
    if-eqz p1, :cond_9

    .line 105
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 106
    if-lez p1, :cond_9

    .line 107
    sput p1, Lswipe/ClipboardSearchWatcher;->sLlmH:I

    .line 111
    :cond_9
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    .line 112
    if-eqz p1, :cond_f

    .line 113
    invoke-interface {p1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    .line 114
    if-lez v0, :cond_f

    .line 115
    iget-object v3, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    invoke-virtual {v3}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 116
    nop

    .line 117
    iget-object v4, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    invoke-virtual {v4}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v4

    .line 118
    if-eqz v4, :cond_a

    .line 119
    invoke-virtual {v4}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v4

    sub-int/2addr v3, v4

    .line 123
    :cond_a
    sget v4, Lswipe/ClipboardSearchWatcher;->sLlmH:I

    .line 124
    if-lez v4, :cond_b

    .line 125
    sub-int/2addr v3, v4

    iget-object v4, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 126
    invoke-virtual {v4}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42300000    # 44.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    sub-int v4, v3, v4

    goto :goto_3

    .line 129
    :cond_b
    nop

    .line 131
    :goto_3
    if-gtz v4, :cond_c

    .line 132
    sget v4, Lswipe/ClipboardSearchWatcher;->sLlmH:I

    .line 134
    :cond_c
    if-gtz v4, :cond_d

    .line 135
    iget-object v3, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    invoke-virtual {v3}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->getHeight()I

    move-result v3

    mul-int/2addr v3, v1

    div-int/lit8 v4, v3, 0x64

    .line 137
    :cond_d
    iget-object v1, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 138
    invoke-virtual {v1}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->getWidth()I

    move-result v1

    .line 137
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 139
    nop

    .line 140
    move v3, v2

    move v5, v3

    :goto_4
    if-ge v3, v0, :cond_e

    if-ge v5, v4, :cond_e

    .line 141
    iget-object v6, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    const/4 v7, 0x0

    invoke-interface {p1, v3, v7, v6}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 142
    invoke-virtual {v6, v1, v2}, Landroid/view/View;->measure(II)V

    .line 143
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    add-int/2addr v5, v6

    .line 140
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 145
    :cond_e
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 146
    iget-object v0, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 147
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 148
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    :cond_f
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher;->b:Landroid/widget/ListView;

    new-instance v0, Lswipe/ClipboardSearchWatcher$1;

    invoke-direct {v0, p0}, Lswipe/ClipboardSearchWatcher$1;-><init>(Lswipe/ClipboardSearchWatcher;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    goto :goto_5

    .line 157
    :catch_0
    move-exception p1

    .line 158
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 160
    :goto_5
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 164
    return-void
.end method

.method public final onSearchItemClick(I)V
    .locals 2

    .line 168
    if-ltz p1, :cond_3

    :try_start_0
    iget-object v0, p0, Lswipe/ClipboardSearchWatcher;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_2

    .line 171
    :cond_0
    iget-object v0, p0, Lswipe/ClipboardSearchWatcher;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 172
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 175
    :cond_1
    iget-object v0, p0, Lswipe/ClipboardSearchWatcher;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->showClipboardSearch(Z)V

    .line 176
    const-string v0, "clipboard_search"

    invoke-static {p1, v1, v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->DoCommit(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 179
    goto :goto_1

    .line 173
    :cond_2
    :goto_0
    return-void

    .line 177
    :catch_0
    move-exception p1

    .line 178
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 180
    :goto_1
    return-void

    .line 169
    :cond_3
    :goto_2
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 184
    return-void
.end method
