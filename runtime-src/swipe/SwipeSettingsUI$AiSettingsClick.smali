.class public Lswipe/SwipeSettingsUI$AiSettingsClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AiSettingsClick"
.end annotation


# instance fields
.field private clipSw:Lcom/google/android/material/switchmaterial/SwitchMaterial;

.field private ctx:Landroid/content/Context;

.field private effortSp:Landroid/widget/Spinner;

.field private keyEt:Landroid/widget/EditText;

.field private modelEt:Landroid/widget/EditText;

.field private promptEt:Landroid/widget/EditText;

.field private reqEt:Landroid/widget/EditText;

.field private respEt:Landroid/widget/EditText;

.field private urlEt:Landroid/widget/EditText;

.field private voiceSw:Lcom/google/android/material/switchmaterial/SwitchMaterial;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 2171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2172
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->ctx:Landroid/content/Context;

    .line 2173
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 2177
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->urlEt:Landroid/widget/EditText;

    .line 2178
    if-eqz p1, :cond_0

    .line 2179
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ai_api_url"

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2181
    :cond_0
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->keyEt:Landroid/widget/EditText;

    .line 2182
    if-eqz p1, :cond_1

    .line 2183
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ai_api_key"

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2185
    :cond_1
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->modelEt:Landroid/widget/EditText;

    .line 2186
    if-eqz p1, :cond_6

    .line 2187
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ai_model"

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2188
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->voiceSw:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 2189
    const-string p2, "true"

    const-string v0, "none"

    if-eqz p1, :cond_3

    .line 2190
    invoke-virtual {p1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_2

    move-object p1, p2

    goto :goto_0

    :cond_2
    move-object p1, v0

    :goto_0
    const-string v1, "ai_voice_polish"

    invoke-static {v1, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2192
    :cond_3
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->promptEt:Landroid/widget/EditText;

    .line 2193
    if-eqz p1, :cond_6

    .line 2194
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ai_voice_prompt"

    invoke-static {v1, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2195
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->effortSp:Landroid/widget/Spinner;

    .line 2196
    if-eqz p1, :cond_4

    .line 2197
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-static {p1}, Lswipe/SwipeManager;->aiEffortSave(I)V

    .line 2199
    :cond_4
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->clipSw:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 2200
    if-eqz p1, :cond_6

    .line 2201
    invoke-virtual {p1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_1

    :cond_5
    move-object p2, v0

    :goto_1
    const-string p1, "ai_clip_backup"

    invoke-static {p1, p2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 2205
    :cond_6
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 16

    .line 2209
    move-object/from16 v0, p0

    iget-object v1, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->ctx:Landroid/content/Context;

    .line 2210
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2211
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2212
    const/16 v4, 0x18

    const/16 v5, 0x10

    invoke-virtual {v2, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2213
    const-string v4, "\u914d\u7f6e\u65b9\u6848"

    invoke-static {v2, v1, v4}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2214
    new-instance v4, Landroid/widget/Spinner;

    invoke-direct {v4, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 2215
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2216
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2217
    sput-object v4, Lswipe/SwipeSettingsUI;->aiProfileSpinner:Landroid/widget/Spinner;

    .line 2218
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2219
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2220
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    .line 2221
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2222
    const-string v9, "\uff0b \u6dfb\u52a0\u914d\u7f6e"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2223
    invoke-static {v8}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 2224
    new-instance v9, Lswipe/SwipeSettingsUI$AiProfileAddClick;

    invoke-direct {v9, v1}, Lswipe/SwipeSettingsUI$AiProfileAddClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2225
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2226
    const/high16 v11, 0x3f800000    # 1.0f

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 2227
    iput v7, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2228
    const/16 v12, 0x8

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2229
    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2230
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2231
    const-string v9, "\u7ba1\u7406\u914d\u7f6e"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2232
    invoke-static {v8}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 2233
    new-instance v9, Lswipe/SwipeSettingsUI$AiProfileManageClick;

    invoke-direct {v9, v1}, Lswipe/SwipeSettingsUI$AiProfileManageClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2234
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2235
    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 2236
    iput v7, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2237
    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2238
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2239
    const-string v4, "\u63a5\u53e3\u5730\u5740\uff08OpenAI \u517c\u5bb9\uff09"

    invoke-static {v2, v1, v4}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2240
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2241
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2242
    const/16 v7, 0x30

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setGravity(I)V

    .line 2243
    const/high16 v8, 0x41600000    # 14.0f

    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2244
    const-string v9, "ai_api_url"

    const-string v12, "https://index-translate.bilibili.com/v1"

    invoke-static {v9, v12}, Lswipe/SwipeManager;->getConfigValueOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2246
    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2247
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2248
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2249
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->urlEt:Landroid/widget/EditText;

    .line 2250
    const-string v4, "API Key"

    invoke-static {v2, v1, v4}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2251
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2252
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2253
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setGravity(I)V

    .line 2254
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2255
    const-string v9, "ai_api_key"

    invoke-static {v9}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2256
    const-string v12, "none"

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, ""

    if-eqz v13, :cond_0

    .line 2257
    move-object v9, v14

    .line 2259
    :cond_0
    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2260
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2261
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2262
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->keyEt:Landroid/widget/EditText;

    .line 2263
    const-string v4, "\u6a21\u578b\u540d"

    invoke-static {v2, v1, v4}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2264
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2265
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2266
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setGravity(I)V

    .line 2267
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2268
    const-string v9, "ai_model"

    const-string v13, "Index-Translate-35B-A3B"

    invoke-static {v9, v13}, Lswipe/SwipeManager;->getConfigValueOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2270
    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2271
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2272
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2273
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->modelEt:Landroid/widget/EditText;

    .line 2274
    const-string v4, "\u63a8\u7406\u5f3a\u5ea6"

    invoke-static {v2, v1, v4}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2275
    new-instance v4, Landroid/widget/Spinner;

    invoke-direct {v4, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 2276
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2277
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2278
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->effortSp:Landroid/widget/Spinner;

    .line 2279
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 2280
    const-string v13, "\u9ed8\u8ba4"

    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2281
    invoke-static {}, Lswipe/SwipeManager;->aiEffortValues()[Ljava/lang/String;

    move-result-object v13

    .line 2282
    move v15, v3

    :goto_0
    array-length v7, v13

    if-ge v15, v7, :cond_1

    .line 2283
    aget-object v7, v13, v15

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2282
    add-int/lit8 v15, v15, 0x1

    const/16 v7, 0x30

    goto :goto_0

    .line 2285
    :cond_1
    new-instance v7, Landroid/widget/ArrayAdapter;

    const v15, 0x1090008

    invoke-direct {v7, v1, v15, v9}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 2286
    const v9, 0x1090009

    invoke-virtual {v7, v9}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 2287
    invoke-virtual {v4, v7}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 2288
    nop

    .line 2289
    invoke-static {}, Lswipe/SwipeManager;->aiEffortValue()Ljava/lang/String;

    move-result-object v7

    .line 2290
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    .line 2291
    move v9, v3

    .line 2293
    :goto_1
    array-length v15, v13

    if-lt v9, v15, :cond_2

    .line 2294
    nop

    .line 2295
    move v9, v6

    goto :goto_2

    .line 2296
    :cond_2
    aget-object v15, v13, v9

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    .line 2297
    goto :goto_2

    .line 2299
    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 2290
    :cond_4
    move v9, v6

    .line 2303
    :goto_2
    invoke-virtual {v4, v9, v6}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 2304
    const-string v4, "\u6d4b\u8bd5\u8bf7\u6c42"

    invoke-static {v2, v1, v4}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2305
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2306
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2307
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2308
    const/4 v9, 0x3

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setMinLines(I)V

    .line 2309
    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setVerticalScrollBarEnabled(Z)V

    .line 2310
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2311
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2312
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->reqEt:Landroid/widget/EditText;

    .line 2313
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2314
    const-string v13, "\u6d4b\u8bd5"

    invoke-virtual {v4, v13}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2315
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 2316
    new-instance v13, Lswipe/SwipeSettingsUI$AiTestClick;

    invoke-direct {v13, v0}, Lswipe/SwipeSettingsUI$AiTestClick;-><init>(Lswipe/SwipeSettingsUI$AiSettingsClick;)V

    invoke-virtual {v4, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2317
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2318
    const-string v4, "\u54cd\u5e94"

    invoke-static {v2, v1, v4}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2319
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2320
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2321
    const/4 v13, 0x0

    invoke-virtual {v4, v13}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 2322
    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 2323
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2324
    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setMinLines(I)V

    .line 2325
    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setVerticalScrollBarEnabled(Z)V

    .line 2326
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2327
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2328
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->respEt:Landroid/widget/EditText;

    .line 2329
    invoke-virtual {v0}, Lswipe/SwipeSettingsUI$AiSettingsClick;->refreshTestBody()Ljava/lang/String;

    .line 2330
    iget-object v3, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->effortSp:Landroid/widget/Spinner;

    .line 2331
    if-eqz v3, :cond_5

    .line 2332
    new-instance v4, Lswipe/SwipeSettingsUI$AiEffortListener;

    invoke-direct {v4, v0}, Lswipe/SwipeSettingsUI$AiEffortListener;-><init>(Lswipe/SwipeSettingsUI$AiSettingsClick;)V

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 2334
    :cond_5
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiRefreshSpinner()V

    .line 2335
    sget-object v3, Lswipe/SwipeSettingsUI;->aiProfileSpinner:Landroid/widget/Spinner;

    new-instance v4, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;

    iget-object v7, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->urlEt:Landroid/widget/EditText;

    iget-object v9, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->keyEt:Landroid/widget/EditText;

    iget-object v15, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->modelEt:Landroid/widget/EditText;

    invoke-direct {v4, v7, v9, v15, v0}, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lswipe/SwipeSettingsUI$AiSettingsClick;)V

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 2336
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2337
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2338
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2339
    invoke-static {v3}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2340
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2341
    const-string v7, "\u8bed\u97f3\u81ea\u52a8\u6da6\u8272"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2342
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2343
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2344
    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 2345
    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2346
    new-instance v4, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    invoke-direct {v4, v1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;-><init>(Landroid/content/Context;)V

    .line 2347
    const-string v7, "ai_voice_polish"

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "true"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v4, v7}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 2348
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2349
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2350
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->voiceSw:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 2351
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2352
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2353
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2354
    invoke-static {v3}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2355
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2356
    const-string v7, "\u5907\u4efd\u539f\u6587\u5230\u526a\u8d34\u677f"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2357
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2358
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2359
    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 2360
    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2361
    new-instance v4, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    invoke-direct {v4, v1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;-><init>(Landroid/content/Context;)V

    .line 2362
    const-string v7, "ai_clip_backup"

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v4, v7}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 2363
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2364
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2365
    iput-object v4, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->clipSw:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 2366
    const-string v3, "\u6da6\u8272\u98ce\u683c\uff08\u63d0\u793a\u8bcd\uff0c\u7559\u7a7a\u5219\u4e0d\u6da6\u8272\uff09"

    invoke-static {v2, v1, v3}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 2367
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2368
    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2369
    const/16 v4, 0x30

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setGravity(I)V

    .line 2370
    invoke-virtual {v3, v8}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2371
    const-string v4, "ai_voice_prompt"

    invoke-static {v4}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2372
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 2373
    goto :goto_3

    .line 2372
    :cond_6
    move-object v14, v4

    .line 2375
    :goto_3
    invoke-virtual {v3, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2376
    invoke-static {v3}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 2377
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2378
    iput-object v3, v0, Lswipe/SwipeSettingsUI$AiSettingsClick;->promptEt:Landroid/widget/EditText;

    .line 2379
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2380
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2381
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2382
    const-string v1, "AI \u8bbe\u7f6e"

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2383
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 2384
    const-string v1, "\u786e\u5b9a"

    invoke-virtual {v2, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2385
    move-object v1, v13

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {v2, v1, v13}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2386
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 2387
    return-void
.end method

.method public refreshTestBody()Ljava/lang/String;
    .locals 5

    .line 2391
    iget-object v0, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->modelEt:Landroid/widget/EditText;

    .line 2392
    const-string v1, ""

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 2393
    :goto_0
    nop

    .line 2394
    iget-object v2, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->effortSp:Landroid/widget/Spinner;

    .line 2395
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    if-eqz v2, :cond_1

    .line 2396
    invoke-static {}, Lswipe/SwipeManager;->aiEffortValues()[Ljava/lang/String;

    move-result-object v3

    .line 2397
    array-length v4, v3

    if-ge v2, v4, :cond_1

    .line 2398
    aget-object v1, v3, v2

    .line 2401
    :cond_1
    invoke-static {v0, v1}, Lswipe/AITestTask;->buildBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2402
    iget-object v1, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->reqEt:Landroid/widget/EditText;

    .line 2403
    if-eqz v1, :cond_2

    .line 2404
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2406
    :cond_2
    return-object v0
.end method

.method public startAiTest()V
    .locals 6

    .line 2410
    iget-object v0, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->reqEt:Landroid/widget/EditText;

    .line 2411
    const-string v1, ""

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 2412
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2413
    invoke-virtual {p0}, Lswipe/SwipeSettingsUI$AiSettingsClick;->refreshTestBody()Ljava/lang/String;

    move-result-object v0

    .line 2415
    :cond_1
    iget-object v2, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->urlEt:Landroid/widget/EditText;

    .line 2416
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    move-object v2, v1

    .line 2417
    :goto_1
    iget-object v3, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->keyEt:Landroid/widget/EditText;

    .line 2418
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 2419
    :cond_3
    iget-object v3, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->respEt:Landroid/widget/EditText;

    .line 2420
    if-eqz v3, :cond_4

    .line 2421
    const-string v4, "\u8bf7\u6c42\u4e2d\u2026"

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2423
    :cond_4
    new-instance v4, Lswipe/AITestTask;

    invoke-direct {v4}, Lswipe/AITestTask;-><init>()V

    .line 2424
    iget-object v5, p0, Lswipe/SwipeSettingsUI$AiSettingsClick;->ctx:Landroid/content/Context;

    iput-object v5, v4, Lswipe/AITestTask;->ctx:Landroid/content/Context;

    .line 2425
    iput-object v2, v4, Lswipe/AITestTask;->apiUrl:Ljava/lang/String;

    .line 2426
    iput-object v1, v4, Lswipe/AITestTask;->apiKey:Ljava/lang/String;

    .line 2427
    iput-object v0, v4, Lswipe/AITestTask;->body:Ljava/lang/String;

    .line 2428
    iput-object v3, v4, Lswipe/AITestTask;->respEt:Landroid/widget/EditText;

    .line 2429
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2430
    return-void
.end method
