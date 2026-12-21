.class public final Lswipe/ClipboardSearch;
.super Ljava/lang/Object;
.source "ClipboardSearch.java"


# static fields
.field public static a1:Landroid/widget/LinearLayout;

.field public static b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

.field public static c1:Landroid/widget/ListView;

.field public static d1:Landroid/widget/TextView;

.field public static inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyTheme()V
    .locals 5

    .line 26
    invoke-static {}, Lswipe/SwipeManager;->isBlurEnabled()Z

    move-result v0

    const v1, -0xddddde

    if-eqz v0, :cond_0

    .line 27
    const/4 v0, 0x0

    goto :goto_0

    .line 28
    :cond_0
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    if-nez v0, :cond_1

    const v0, -0x1f1d1a

    goto :goto_0

    :cond_1
    move v0, v1

    .line 29
    :goto_0
    sget-object v2, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 30
    if-nez v2, :cond_2

    .line 31
    return-void

    .line 33
    :cond_2
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 34
    sget-object v2, Lswipe/ClipboardSearch;->c1:Landroid/widget/ListView;

    .line 35
    if-nez v2, :cond_3

    .line 36
    return-void

    .line 38
    :cond_3
    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 39
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    const v1, -0x1f1f20

    .line 40
    :goto_1
    if-eqz v2, :cond_5

    .line 41
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v3, 0xffffff

    and-int/2addr v3, v1

    const/high16 v4, 0x4d000000    # 1.3421773E8f

    or-int/2addr v3, v4

    invoke-direct {v0, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 42
    nop

    .line 43
    invoke-virtual {v2}, Landroid/widget/ListView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    .line 42
    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 45
    :cond_5
    sget-object v0, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 46
    if-eqz v0, :cond_6

    .line 47
    invoke-virtual {v0, v1}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setTextColor(I)V

    .line 48
    sget-object v0, Lswipe/ClipboardSearch;->d1:Landroid/widget/TextView;

    .line 49
    if-eqz v0, :cond_6

    .line 50
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    :cond_6
    return-void
.end method

.method public static close()V
    .locals 2

    .line 56
    sget-object v0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 57
    if-eqz v0, :cond_0

    .line 58
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 60
    :cond_0
    return-void
.end method

.method private static createSearchView(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V
    .locals 11

    .line 63
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 64
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 65
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    sput-object v1, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 67
    const v3, 0x7f0a04b9

    invoke-virtual {p0, v3}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 68
    const/4 v7, 0x0

    invoke-virtual {v3, v1, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance v3, Landroid/widget/ListView;

    invoke-direct {v3, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 70
    sput-object v3, Lswipe/ClipboardSearch;->c1:Landroid/widget/ListView;

    .line 71
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 75
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v1, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    invoke-direct {v1, v0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;-><init>(Landroid/content/Context;)V

    .line 77
    const v8, -0x777778

    invoke-virtual {v1, v8}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setHintTextColor(I)V

    .line 78
    invoke-virtual {v1, v2}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setFocusable(Z)V

    .line 79
    invoke-virtual {v1, v2}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setFocusableInTouchMode(Z)V

    .line 80
    sput-object v1, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 81
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 82
    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v2

    float-to-int v8, v8

    .line 83
    const/high16 v9, 0x41400000    # 12.0f

    mul-float v10, v2, v9

    float-to-int v10, v10

    invoke-virtual {v1, v10, v8, v7, v8}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setPadding(IIII)V

    .line 84
    invoke-virtual {v1, v4}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setGravity(I)V

    .line 85
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42300000    # 44.0f

    mul-float/2addr v2, v8

    float-to-int v2, v2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 87
    const-string v2, "\u2715"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    sput-object v1, Lswipe/ClipboardSearch;->d1:Landroid/widget/TextView;

    .line 89
    const/16 v2, 0x1c

    invoke-virtual {v1, v2, v7, v2, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 90
    new-instance v2, Lswipe/ClipboardSearchClose;

    invoke-direct {v2, p0}, Lswipe/ClipboardSearchClose;-><init>(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 92
    nop

    .line 93
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v4, v9

    float-to-int v4, v4

    .line 92
    invoke-virtual {v2, v7, v7, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 94
    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    sget-object v1, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    new-instance v2, Lswipe/ClipboardSearchWatcher;

    sget-object v3, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    sget-object v4, Lswipe/ClipboardSearch;->c1:Landroid/widget/ListView;

    invoke-direct {v2, v3, v4, v0, p0}, Lswipe/ClipboardSearchWatcher;-><init>(Landroid/widget/EditText;Landroid/widget/ListView;Landroid/content/Context;Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 96
    return-void
.end method

.method public static handleSearchKey(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 99
    sget-object v0, Lswipe/ClipboardSearch;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 100
    return v1

    .line 102
    :cond_0
    sget-object v0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 103
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 106
    :cond_1
    const/4 v0, 0x4

    const/4 v2, 0x1

    if-ne p0, v0, :cond_2

    .line 107
    invoke-static {}, Lswipe/ClipboardSearch;->close()V

    .line 108
    return v2

    .line 110
    :cond_2
    sget-object v0, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 111
    if-nez v0, :cond_3

    .line 112
    return v1

    .line 114
    :cond_3
    invoke-virtual {v0, p0, p1}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 115
    return v2

    .line 104
    :cond_4
    :goto_0
    return v1
.end method

.method public static open(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V
    .locals 3

    .line 119
    sput-object p0, Lswipe/ClipboardSearch;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 120
    sget-object v0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 121
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const v2, 0x7f0a04b9

    invoke-virtual {p0, v2}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eq v0, v2, :cond_0

    .line 122
    const/4 v0, 0x0

    sput-object v0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 123
    sput-object v0, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 124
    sput-object v0, Lswipe/ClipboardSearch;->c1:Landroid/widget/ListView;

    .line 125
    sput-object v0, Lswipe/ClipboardSearch;->d1:Landroid/widget/TextView;

    .line 126
    sput v1, Lswipe/ClipboardSearchWatcher;->sLlmH:I

    .line 128
    :cond_0
    sget-object v0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    .line 129
    invoke-static {p0}, Lswipe/ClipboardSearch;->createSearchView(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 133
    :cond_1
    invoke-static {}, Lswipe/NativeManager;->invalidateClipSearchSnapshot()V

    .line 134
    invoke-static {}, Lswipe/ClipboardSearch;->updateHint()V

    .line 135
    invoke-static {}, Lswipe/ClipboardSearch;->applyTheme()V

    .line 136
    sget-object p0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 137
    if-eqz p0, :cond_2

    .line 138
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 139
    sget-object p0, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 140
    if-eqz p0, :cond_2

    .line 141
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setText(Ljava/lang/CharSequence;)V

    .line 142
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->requestFocus()Z

    .line 145
    :cond_2
    return-void
.end method

.method public static searchDelete()Z
    .locals 3

    .line 148
    sget-object v0, Lswipe/ClipboardSearch;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 149
    return v1

    .line 151
    :cond_0
    sget-object v0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 152
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 155
    :cond_1
    sget-object v0, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 156
    if-nez v0, :cond_2

    .line 157
    return v1

    .line 159
    :cond_2
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->getSelectionStart()I

    move-result v2

    .line 160
    if-gtz v2, :cond_3

    .line 161
    return v1

    .line 163
    :cond_3
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    add-int/lit8 v1, v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 164
    const/4 v0, 0x1

    return v0

    .line 153
    :cond_4
    :goto_0
    return v1
.end method

.method public static searchInput(Ljava/lang/CharSequence;)Z
    .locals 2

    .line 168
    sget-object v0, Lswipe/ClipboardSearch;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 169
    return v1

    .line 171
    :cond_0
    sget-object v0, Lswipe/ClipboardSearch;->a1:Landroid/widget/LinearLayout;

    .line 172
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 175
    :cond_1
    sget-object v0, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 176
    if-nez v0, :cond_2

    .line 177
    return v1

    .line 179
    :cond_2
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->getSelectionStart()I

    move-result v1

    .line 180
    if-ltz v1, :cond_3

    .line 181
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    .line 183
    :cond_3
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0, v1, p0}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 184
    const/4 p0, 0x1

    return p0

    .line 173
    :cond_4
    :goto_0
    return v1
.end method

.method public static updateHint()V
    .locals 3

    .line 188
    sget-object v0, Lswipe/ClipboardSearch;->b1:Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;

    .line 189
    if-eqz v0, :cond_0

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u641c\u7d22\u526a\u8d34\u677f\uff08\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 191
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getClipboardHistoryCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6761\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 190
    invoke-virtual {v0, v1}, Lcom/bytedance/android/input/keyboard/commonphrase/CustomEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 193
    :cond_0
    return-void
.end method
