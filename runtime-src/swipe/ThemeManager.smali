.class public Lswipe/ThemeManager;
.super Ljava/lang/Object;
.source "ThemeManager.java"


# static fields
.field private static LOGO_CACHE:Landroid/graphics/drawable/Drawable; = null

.field private static LOGO_CACHE_KEY:Ljava/lang/String; = null

.field private static final MAX_LOGO_DIM:I = 0x100

.field private static instance:Lswipe/ThemeManager;

.field public static isHandwriteBeforeMenu:Z

.field public static isHandwriteHiddenByMoreCand:Z

.field public static isMainMenuOpen:Z

.field public static mClipboardCandidateVisible:Z

.field public static sActiveGlowCount:I

.field public static sActiveGlowRects:Ljava/util/HashSet;

.field public static final sBorderRects:Ljava/util/HashMap;

.field public static final sDrawRects:Ljava/util/HashMap;

.field public static sFiconRects:Ljava/util/HashMap;

.field public static sKeyRects:Ljava/util/HashMap;

.field private static soundMap:Ljava/util/concurrent/ConcurrentHashMap;

.field private static soundPool:Landroid/media/SoundPool;

.field public static wordSegActive:Z

.field public static wordSegToolbar:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lswipe/ThemeManager;->sKeyRects:Ljava/util/HashMap;

    .line 75
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lswipe/ThemeManager;->sActiveGlowRects:Ljava/util/HashSet;

    .line 76
    const/4 v0, 0x0

    sput v0, Lswipe/ThemeManager;->sActiveGlowCount:I

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lswipe/ThemeManager;->sFiconRects:Ljava/util/HashMap;

    .line 88
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lswipe/ThemeManager;->sDrawRects:Ljava/util/HashMap;

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lswipe/ThemeManager;->sBorderRects:Ljava/util/HashMap;

    .line 97
    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    .line 98
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v0

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 99
    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    sput-object v0, Lswipe/ThemeManager;->soundPool:Landroid/media/SoundPool;

    .line 101
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lswipe/ThemeManager;->soundMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 104
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lswipe/ThemeManager;->loadCustomSounds(Landroid/content/Context;)V

    .line 105
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyLogo(Landroid/widget/ImageView;)V
    .locals 5

    .line 116
    const-string v0, ":"

    :try_start_0
    invoke-static {}, Lswipe/SwipeManager;->getLogoFilePath()Ljava/lang/String;

    move-result-object v1

    .line 117
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 119
    return-void

    .line 121
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    sget-object v1, Lswipe/ThemeManager;->LOGO_CACHE_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lswipe/ThemeManager;->LOGO_CACHE:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 124
    sget-object v0, Lswipe/ThemeManager;->LOGO_CACHE:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 126
    :cond_1
    invoke-static {v2}, Landroid/graphics/ImageDecoder;->createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;

    move-result-object v1

    new-instance v2, Lswipe/ThemeManager$0;

    invoke-direct {v2}, Lswipe/ThemeManager$0;-><init>()V

    invoke-static {v1, v2}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 138
    if-nez v1, :cond_2

    .line 139
    return-void

    .line 141
    :cond_2
    sput-object v0, Lswipe/ThemeManager;->LOGO_CACHE_KEY:Ljava/lang/String;

    .line 142
    sput-object v1, Lswipe/ThemeManager;->LOGO_CACHE:Landroid/graphics/drawable/Drawable;

    move-object v0, v1

    .line 144
    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 145
    instance-of v1, v0, Landroid/graphics/drawable/AnimatedImageDrawable;

    if-eqz v1, :cond_3

    .line 146
    check-cast v0, Landroid/graphics/drawable/AnimatedImageDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimatedImageDrawable;->start()V

    .line 148
    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 149
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    goto :goto_1

    .line 150
    :catchall_0
    move-exception p0

    .line 152
    :goto_1
    return-void
.end method

.method private static bucket(Ljava/util/HashMap;)Ljava/util/ArrayList;
    .locals 2

    .line 382
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 383
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 384
    if-nez v1, :cond_0

    .line 385
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 386
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    :cond_0
    return-object v1
.end method

.method public static buildFusiyinBubbleBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 155
    invoke-static {}, Lswipe/ThemeManager;->getFusiyinBubbleBgColor()I

    move-result v0

    .line 156
    nop

    .line 157
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 156
    const/4 v1, 0x1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    .line 158
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 159
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 160
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 161
    invoke-virtual {v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 162
    return-object v1
.end method

.method public static closeClipboardPanel(Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter;)V
    .locals 2

    .line 166
    const-string v0, "clipboard_auto_close"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 167
    return-void

    .line 169
    :cond_0
    iget-object p0, p0, Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter;->b:Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryView;

    .line 170
    if-nez p0, :cond_1

    .line 171
    return-void

    .line 173
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 174
    instance-of v0, p0, Lcom/bytedance/android/input/keyboard/clipboardcommonphrase/ClipboardCommonPhraseContainer;

    if-nez v0, :cond_2

    .line 175
    return-void

    .line 177
    :cond_2
    check-cast p0, Lcom/bytedance/android/input/keyboard/clipboardcommonphrase/ClipboardCommonPhraseContainer;

    .line 179
    iget-object p0, p0, Lcom/bytedance/android/input/keyboard/clipboardcommonphrase/ClipboardCommonPhraseContainer;->a:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 180
    if-nez p0, :cond_3

    .line 181
    return-void

    .line 183
    :cond_3
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lswipe/LSHook;->ivrShowClipboardHistory(Ljava/lang/Object;Z)V

    .line 184
    return-void
.end method

.method public static closeCommonPhrasePanel(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;)V
    .locals 2

    .line 187
    const-string v0, "common_phrase_auto_close"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 188
    return-void

    .line 190
    :cond_0
    iget-object p0, p0, Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;->b:Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseView;

    .line 191
    if-nez p0, :cond_1

    .line 192
    return-void

    .line 194
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 195
    instance-of v0, p0, Lcom/bytedance/android/input/keyboard/clipboardcommonphrase/ClipboardCommonPhraseContainer;

    if-nez v0, :cond_2

    .line 196
    return-void

    .line 198
    :cond_2
    check-cast p0, Lcom/bytedance/android/input/keyboard/clipboardcommonphrase/ClipboardCommonPhraseContainer;

    .line 200
    iget-object p0, p0, Lcom/bytedance/android/input/keyboard/clipboardcommonphrase/ClipboardCommonPhraseContainer;->a:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 201
    if-nez p0, :cond_3

    .line 202
    return-void

    .line 204
    :cond_3
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lswipe/LSHook;->ivrShowClipboardHistory(Ljava/lang/Object;Z)V

    .line 205
    return-void
.end method

.method private static currentOwner(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;)Ljava/lang/String;
    .locals 8

    .line 1084
    const-string p0, "a"

    const-string v0, "ThemeManager"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "com.bytedance.android.input.keyboard.commonphrase.f$b"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 1086
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, p0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1087
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1088
    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1089
    if-nez v2, :cond_0

    .line 1090
    const-string p0, "[cp.top] f$b.a() \u8fd4\u56de null"

    invoke-static {v0, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1091
    return-object v1

    .line 1094
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "r"

    new-array v7, v3, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 1095
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1096
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1097
    if-nez v2, :cond_1

    .line 1098
    const-string p0, "[cp.top] f.r() \u8fd4\u56de null"

    invoke-static {v0, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1099
    return-object v1

    .line 1102
    :cond_1
    invoke-static {v2, p0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1103
    instance-of v2, p0, Ljava/lang/String;

    if-eqz v2, :cond_2

    move-object v2, p0

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1104
    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 1106
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[cp.top] l1$a.a \u4e0d\u662f\u975e\u7a7a String: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1109
    goto :goto_0

    .line 1107
    :catchall_0
    move-exception p0

    .line 1108
    const-string v2, "[cp.top] \u53d6 owner \u5931\u8d25"

    invoke-static {v0, v2, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1110
    :goto_0
    return-object v1
.end method

.method public static drawSwipeLabel(Lcom/bytedance/android/input/keyboard/KeyboardView;Ljava/lang/String;Landroid/graphics/Rect;)V
    .locals 12

    .line 208
    invoke-static {p1, p2}, Lswipe/ThemeManager;->getSwipeLabelForKeyText(Ljava/lang/String;Landroid/graphics/Rect;)Ljava/lang/String;

    move-result-object v2

    .line 209
    if-eqz v2, :cond_12

    if-nez p1, :cond_0

    goto/16 :goto_a

    .line 212
    :cond_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    .line 213
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    invoke-static {v0, v1}, Lswipe/ThemeManager;->findKeyRect(II)Landroid/graphics/Rect;

    move-result-object v0

    .line 214
    if-nez v0, :cond_1

    .line 215
    return-void

    .line 217
    :cond_1
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v3, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v3

    .line 218
    if-gez v1, :cond_2

    .line 219
    neg-int v1, v1

    .line 221
    :cond_2
    const/4 v3, 0x2

    if-le v1, v3, :cond_3

    .line 222
    return-void

    .line 224
    :cond_3
    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget v4, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v4

    .line 225
    if-gez v1, :cond_4

    .line 226
    neg-int v1, v1

    .line 228
    :cond_4
    if-le v1, v3, :cond_5

    .line 229
    return-void

    .line 235
    :cond_5
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v4

    .line 236
    iget v4, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v0

    .line 237
    iget v0, p2, Landroid/graphics/Rect;->bottom:I

    iget v5, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v5

    .line 238
    iget v5, p2, Landroid/graphics/Rect;->right:I

    iget v6, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v5, v6

    .line 239
    if-lez v1, :cond_7

    mul-int/lit8 v1, v1, 0x6

    div-int/lit8 v1, v1, 0xa

    if-lt v0, v1, :cond_6

    mul-int/lit8 v4, v4, 0x6

    div-int/lit8 v4, v4, 0xa

    if-ge v5, v4, :cond_7

    .line 240
    :cond_6
    return-void

    .line 242
    :cond_7
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10, p2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 243
    iget v0, p2, Landroid/graphics/Rect;->top:I

    iget v1, p2, Landroid/graphics/Rect;->bottom:I

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p2

    div-int/lit8 v1, v1, 0x3

    mul-int/2addr v1, v3

    add-int/2addr v0, v1

    iput v0, v10, Landroid/graphics/Rect;->top:I

    .line 244
    nop

    .line 245
    const-string p2, "swipe_label_offset_x"

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 246
    const/4 v1, 0x0

    const-string v3, "none"

    if-eqz p2, :cond_8

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 248
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 250
    goto :goto_0

    .line 249
    :catch_0
    move-exception v0

    .line 252
    :cond_8
    move p2, v1

    :goto_0
    iget v0, v10, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, p2

    iput v0, v10, Landroid/graphics/Rect;->left:I

    .line 253
    iget v0, v10, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, p2

    iput v0, v10, Landroid/graphics/Rect;->right:I

    .line 254
    invoke-static {p1}, Lswipe/ThemeManager;->getKeycodeForKeyText(Ljava/lang/String;)I

    move-result p2

    .line 255
    if-eqz p2, :cond_9

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "swipe_label_offset_x_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 257
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 259
    :try_start_1
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 260
    iget v0, v10, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, p2

    iput v0, v10, Landroid/graphics/Rect;->left:I

    .line 261
    iget v0, v10, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, p2

    iput v0, v10, Landroid/graphics/Rect;->right:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 263
    goto :goto_1

    .line 262
    :catch_1
    move-exception v0

    .line 266
    :cond_9
    :goto_1
    nop

    .line 267
    const-string p2, "swipe_label_offset_y"

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 268
    if-eqz p2, :cond_a

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 270
    :try_start_2
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 272
    goto :goto_2

    .line 271
    :catch_2
    move-exception v0

    .line 274
    :cond_a
    :goto_2
    iget p2, v10, Landroid/graphics/Rect;->top:I

    add-int/2addr p2, v1

    iput p2, v10, Landroid/graphics/Rect;->top:I

    .line 275
    iget p2, v10, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p2, v1

    iput p2, v10, Landroid/graphics/Rect;->bottom:I

    .line 276
    invoke-static {p1}, Lswipe/ThemeManager;->getKeycodeForKeyText(Ljava/lang/String;)I

    move-result p2

    .line 277
    if-eqz p2, :cond_b

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "swipe_label_offset_y_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 279
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 281
    :try_start_3
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 282
    iget v0, v10, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, p2

    iput v0, v10, Landroid/graphics/Rect;->top:I

    .line 283
    iget v0, v10, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, p2

    iput v0, v10, Landroid/graphics/Rect;->bottom:I
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_3

    .line 285
    goto :goto_3

    .line 284
    :catch_3
    move-exception v0

    .line 288
    :cond_b
    :goto_3
    nop

    .line 290
    :try_start_4
    const-string p2, "swipe_label_size"

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 292
    goto :goto_4

    .line 291
    :catch_4
    move-exception v0

    const/16 p2, 0x14

    .line 293
    :goto_4
    invoke-static {p1}, Lswipe/ThemeManager;->getKeycodeForKeyText(Ljava/lang/String;)I

    move-result v0

    .line 294
    if-eqz v0, :cond_d

    .line 295
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "swipe_label_size_"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 296
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    .line 298
    :try_start_5
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_5

    .line 299
    if-lez v0, :cond_c

    .line 300
    move p2, v0

    .line 303
    :cond_c
    move v4, p2

    goto :goto_5

    .line 302
    :catch_5
    move-exception v0

    .line 306
    :cond_d
    move v4, p2

    :goto_5
    nop

    .line 308
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result p2

    if-eqz p2, :cond_e

    .line 309
    nop

    .line 310
    const p2, -0xd000001

    const-string v0, "swipe_label_color_dark"

    goto :goto_6

    .line 312
    :cond_e
    const/high16 p2, -0x1000000

    const-string v0, "swipe_label_color_light"

    .line 314
    :goto_6
    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 315
    if-eqz v0, :cond_f

    .line 317
    :try_start_6
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_6

    .line 319
    goto :goto_7

    .line 318
    :catch_6
    move-exception v0

    .line 321
    :cond_f
    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 322
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "swipe_label_color_light_"

    goto :goto_8

    :cond_10
    const-string v1, "swipe_label_color_dark_"

    :goto_8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 323
    invoke-static {p1}, Lswipe/ThemeManager;->getKeycodeForKeyText(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 321
    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 324
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 326
    :try_start_7
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_7

    .line 328
    move v6, p2

    goto :goto_9

    .line 327
    :catch_7
    move-exception v0

    .line 330
    :cond_11
    move v6, p2

    :goto_9
    const/4 v9, 0x0

    const/4 v11, 0x1

    const/4 v3, 0x0

    const/16 v5, 0x25

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v11}, Lcom/bytedance/android/input/keyboard/KeyboardView;->drawText(Ljava/lang/String;Landroid/graphics/Typeface;IIIZFFLandroid/graphics/Rect;Z)V

    .line 331
    return-void

    .line 210
    :cond_12
    :goto_a
    return-void
.end method

.method public static findKeyRect(II)Landroid/graphics/Rect;
    .locals 5

    .line 345
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v0

    .line 346
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 347
    sget-object v2, Lswipe/ThemeManager;->sKeyRects:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 348
    check-cast v3, Ljava/util/Map$Entry;

    .line 349
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 350
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    .line 351
    invoke-virtual {v3, p0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 352
    return-object v3

    .line 355
    :cond_0
    goto :goto_0

    .line 357
    :cond_1
    sget-object v1, Lswipe/ThemeManager;->sDrawRects:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 358
    if-eqz v0, :cond_3

    .line 359
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 360
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_3

    .line 361
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    .line 362
    invoke-virtual {v3, p0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 363
    return-object v3

    .line 360
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 367
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static findNeighborRects(Landroid/graphics/Rect;Ljava/lang/String;)Ljava/util/List;
    .locals 10

    .line 446
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 447
    iget v1, p0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 448
    iget v2, p0, Landroid/graphics/Rect;->top:I

    iget v3, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    .line 449
    iget v3, p0, Landroid/graphics/Rect;->right:I

    iget v4, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    .line 450
    iget v4, p0, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v5

    .line 451
    if-gt v3, v4, :cond_0

    move v3, v4

    :cond_0
    const/4 v4, 0x3

    mul-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    .line 452
    sget-object v5, Lswipe/ThemeManager;->sKeyRects:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 453
    check-cast v6, Ljava/util/Map$Entry;

    .line 454
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 455
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    .line 456
    invoke-virtual {v6, p0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 457
    goto :goto_0

    .line 459
    :cond_1
    iget v7, v6, Landroid/graphics/Rect;->left:I

    iget v8, v6, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v7, v1

    .line 460
    if-gez v7, :cond_2

    .line 461
    neg-int v7, v7

    .line 463
    :cond_2
    iget v8, v6, Landroid/graphics/Rect;->top:I

    iget v9, v6, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v8, v9

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v8, v2

    .line 464
    if-gez v8, :cond_3

    .line 465
    neg-int v8, v8

    .line 467
    :cond_3
    add-int/2addr v7, v8

    if-lt v7, v3, :cond_4

    .line 468
    goto :goto_0

    .line 470
    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lt v7, v4, :cond_5

    .line 471
    goto :goto_1

    .line 473
    :cond_5
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 475
    :cond_6
    goto :goto_0

    .line 476
    :cond_7
    :goto_1
    return-object v0
.end method

.method private static firstIdInGroup(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 4

    .line 1145
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "a"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1146
    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_0

    .line 1147
    return-object v0

    .line 1149
    :cond_0
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1150
    if-nez v1, :cond_2

    .line 1151
    goto :goto_0

    .line 1153
    :cond_2
    const-string v2, "c"

    invoke-static {v1, v2}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1154
    const-string v3, "d"

    invoke-static {v1, v3}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1155
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_1

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1156
    goto :goto_0

    .line 1158
    :cond_3
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eq v1, p2, :cond_4

    .line 1159
    goto :goto_0

    .line 1161
    :cond_4
    check-cast v2, Ljava/lang/String;

    .line 1162
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    move-object v0, v2

    :goto_1
    return-object v0

    .line 1166
    :cond_6
    goto :goto_2

    .line 1164
    :catchall_0
    move-exception p0

    .line 1165
    const-string p1, "ThemeManager"

    const-string p2, "[cp.top] firstIdInGroup \u5931\u8d25"

    invoke-static {p1, p2, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1167
    :goto_2
    return-object v0
.end method

.method public static forceToolbarIconBgAlpha50()V
    .locals 7

    .line 682
    const-string v0, "toolbar_icon_bg_light"

    const-string v1, "toolbar_icon_bg_dark"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 683
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_3

    .line 684
    aget-object v2, v0, v1

    .line 686
    :try_start_0
    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 688
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "none"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 691
    :cond_0
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const v5, 0xffffff

    and-int/2addr v4, v5

    const/high16 v5, -0x80000000

    or-int/2addr v4, v5

    goto :goto_2

    .line 689
    :cond_1
    :goto_1
    const v4, -0x7f000001

    .line 693
    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "#"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "%08X"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v6, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 694
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 695
    invoke-static {v2, v4}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 698
    :cond_2
    goto :goto_3

    .line 697
    :catchall_0
    move-exception v2

    .line 683
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 700
    :cond_3
    return-void
.end method

.method public static getColorByConfig(Ljava/lang/String;II)I
    .locals 1

    .line 480
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 482
    :try_start_0
    const-string p1, "_dark"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 483
    :catch_0
    move-exception p0

    .line 484
    return p2

    .line 488
    :cond_0
    :try_start_1
    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    return p0

    .line 489
    :catch_1
    move-exception p0

    .line 490
    return p1
.end method

.method public static getEmojiHistoryIconColor()I
    .locals 3

    .line 721
    const/high16 v0, -0x1000000

    const/4 v1, -0x1

    const-string v2, "emoji_history_icon"

    invoke-static {v2, v0, v1}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static getEmojiSendBgColor()I
    .locals 2

    .line 726
    const-string v0, "emoji_send_bg"

    const v1, -0xb07c01

    invoke-static {v0, v1, v1}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static getEmojiSendTextColor()I
    .locals 2

    .line 731
    const-string v0, "emoji_send_text"

    const/4 v1, -0x1

    invoke-static {v0, v1, v1}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static getEmojiTabBgColor()I
    .locals 3

    .line 706
    const v0, -0x2c3528

    const v1, -0xcfcfd0

    const-string v2, "emoji_tab_bg"

    invoke-static {v2, v0, v1}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static getEmojiTabSelectBgColor()I
    .locals 3

    .line 711
    const v0, -0x60606

    const v1, -0xbcbcbd

    const-string v2, "emoji_tab_select_bg"

    invoke-static {v2, v0, v1}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static getEmojiTabTextColor()I
    .locals 3

    .line 716
    const/high16 v0, -0x1000000

    const/4 v1, -0x1

    const-string v2, "emoji_tab_text"

    invoke-static {v2, v0, v1}, Lswipe/ThemeManager;->getColorByConfig(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static getFusiyinBubbleBgColor()I
    .locals 1

    .line 495
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 497
    :try_start_0
    const-string v0, "fusiyin_bubble_bg_dark"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 498
    :catch_0
    move-exception v0

    .line 499
    const v0, -0xa1a1a2

    return v0

    .line 503
    :cond_0
    :try_start_1
    const-string v0, "fusiyin_bubble_bg_light"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    return v0

    .line 504
    :catch_1
    move-exception v0

    .line 505
    const/4 v0, -0x1

    return v0
.end method

.method public static getInstance()Lswipe/ThemeManager;
    .locals 1

    .line 108
    sget-object v0, Lswipe/ThemeManager;->instance:Lswipe/ThemeManager;

    if-nez v0, :cond_0

    .line 109
    new-instance v0, Lswipe/ThemeManager;

    invoke-direct {v0}, Lswipe/ThemeManager;-><init>()V

    sput-object v0, Lswipe/ThemeManager;->instance:Lswipe/ThemeManager;

    .line 111
    :cond_0
    sget-object v0, Lswipe/ThemeManager;->instance:Lswipe/ThemeManager;

    return-object v0
.end method

.method public static getKeycodeByFiconRect(Landroid/graphics/Rect;)I
    .locals 3

    .line 510
    sget-object v0, Lswipe/ThemeManager;->sFiconRects:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 511
    check-cast v1, Ljava/util/Map$Entry;

    .line 512
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 513
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 515
    :cond_0
    goto :goto_0

    .line 516
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static getKeycodeByPoint(II)I
    .locals 7

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 521
    sget-object v2, Lswipe/ThemeManager;->sKeyRects:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 522
    check-cast v3, Ljava/util/Map$Entry;

    .line 523
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 524
    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    invoke-virtual {v3, p0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 525
    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    .line 526
    if-ltz p0, :cond_0

    .line 527
    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v5, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lswipe/ThemeManager;->getKeycodeForKeyText(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 529
    :cond_0
    return v4

    .line 531
    :cond_1
    goto :goto_0

    .line 532
    :cond_2
    return v4
.end method

.method public static getKeycodeByText(Ljava/lang/String;Landroid/graphics/Rect;)I
    .locals 6

    .line 536
    sget-object v0, Lswipe/ThemeManager;->sKeyRects:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 537
    check-cast v1, Ljava/util/Map$Entry;

    .line 538
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    .line 539
    if-eqz v2, :cond_0

    invoke-static {v2, p1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 540
    goto :goto_0

    .line 542
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 543
    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 544
    if-gez v2, :cond_2

    .line 545
    goto :goto_0

    .line 547
    :cond_2
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 548
    invoke-static {v1}, Lswipe/ThemeManager;->getKeycodeForKeyText(Ljava/lang/String;)I

    move-result v2

    .line 549
    if-nez v2, :cond_3

    .line 550
    goto :goto_0

    .line 552
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "swipe_symbol_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 553
    const-string v4, "none"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 554
    return v2

    .line 556
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "swipe_symbol_display_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 557
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    :cond_5
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 558
    :cond_6
    return v2

    .line 560
    :cond_7
    goto/16 :goto_0

    .line 561
    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private static getKeycodeForKeyText(Ljava/lang/String;)I
    .locals 4

    .line 565
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 566
    return v0

    .line 568
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 569
    if-nez v1, :cond_1

    .line 570
    return v0

    .line 572
    :cond_1
    const/4 v2, 0x1

    const/16 v3, 0x39

    if-ne v1, v2, :cond_6

    .line 573
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 574
    const/16 v1, 0x30

    if-lt p0, v1, :cond_2

    if-gt p0, v3, :cond_2

    .line 575
    return p0

    .line 577
    :cond_2
    const/16 v1, 0x41

    if-lt p0, v1, :cond_3

    const/16 v1, 0x5a

    if-gt p0, v1, :cond_3

    .line 578
    return p0

    .line 580
    :cond_3
    const/16 v1, 0x61

    if-lt p0, v1, :cond_5

    const/16 v1, 0x7a

    if-le p0, v1, :cond_4

    goto :goto_0

    .line 583
    :cond_4
    add-int/lit8 p0, p0, -0x20

    return p0

    .line 581
    :cond_5
    :goto_0
    return v0

    .line 585
    :cond_6
    const-string v1, "@#"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 586
    const/16 p0, 0x31

    return p0

    .line 588
    :cond_7
    const-string v1, "ABC"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 589
    const/16 p0, 0x32

    return p0

    .line 591
    :cond_8
    const-string v1, "DEF"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 592
    const/16 p0, 0x33

    return p0

    .line 594
    :cond_9
    const-string v1, "GHI"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 595
    const/16 p0, 0x34

    return p0

    .line 597
    :cond_a
    const-string v1, "JKL"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 598
    const/16 p0, 0x35

    return p0

    .line 600
    :cond_b
    const-string v1, "MNO"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 601
    const/16 p0, 0x36

    return p0

    .line 603
    :cond_c
    const-string v1, "PQRS"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 604
    const/16 p0, 0x37

    return p0

    .line 606
    :cond_d
    const-string v1, "TUV"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 607
    const/16 p0, 0x38

    return p0

    .line 609
    :cond_e
    const-string v1, "WXYZ"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    move v0, v3

    :cond_f
    return v0
.end method

.method public static getSwipeLabelForKeyText(Ljava/lang/String;Landroid/graphics/Rect;)Ljava/lang/String;
    .locals 5

    .line 613
    const-string v0, "show_swipe_label"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 614
    return-object v1

    .line 616
    :cond_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v0

    .line 617
    invoke-static {v0}, Lswipe/ThemeManager;->isNumberBoardKbd(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 618
    return-object v1

    .line 620
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 621
    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    .line 622
    if-nez v2, :cond_3

    if-gt v2, v3, :cond_3

    .line 623
    return-object v1

    .line 625
    :cond_2
    const/16 v4, 0xb

    if-eq v0, v4, :cond_3

    if-eq v2, v3, :cond_3

    .line 626
    return-object v1

    .line 628
    :cond_3
    invoke-static {p0}, Lswipe/ThemeManager;->getKeycodeForKeyText(Ljava/lang/String;)I

    move-result p0

    .line 629
    if-nez p0, :cond_5

    .line 630
    if-nez p1, :cond_4

    .line 631
    return-object v1

    .line 633
    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    invoke-static {p0, p1}, Lswipe/ThemeManager;->getKeycodeByPoint(II)I

    move-result p0

    .line 634
    if-nez p0, :cond_5

    .line 635
    return-object v1

    .line 638
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "swipe_custom_command_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "none"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v2, "label_"

    if-nez p1, :cond_7

    .line 639
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 640
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const-string p0, "\u6307\u4ee4"

    :goto_0
    return-object p0

    .line 642
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 643
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 644
    return-object p1

    .line 646
    :cond_8
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 647
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 648
    return-object v1

    .line 650
    :cond_9
    invoke-static {p0}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result p0

    .line 651
    if-nez p0, :cond_a

    .line 652
    return-object v1

    .line 654
    :cond_a
    invoke-static {p0}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getToolbarIconBgColor()I
    .locals 1

    .line 659
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 661
    :try_start_0
    const-string v0, "toolbar_icon_bg_dark"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 662
    :catch_0
    move-exception v0

    .line 663
    const v0, 0x1fffffff

    return v0

    .line 667
    :cond_0
    :try_start_1
    const-string v0, "toolbar_icon_bg_light"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    return v0

    .line 668
    :catch_1
    move-exception v0

    .line 669
    const v0, -0x33000001    # -1.3421772E8f

    return v0
.end method

.method public static hasClipboardCandidate()Z
    .locals 1

    .line 735
    sget-boolean v0, Lswipe/ThemeManager;->mClipboardCandidateVisible:Z

    return v0
.end method

.method private static varargs invokeInstance(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 947
    const-string v0, "ThemeManager"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 949
    return-object v1

    .line 955
    :cond_0
    :try_start_0
    array-length v2, p2

    new-array v2, v2, [Ljava/lang/Class;

    .line 957
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    array-length v5, p2

    if-ge v4, v5, :cond_2

    .line 959
    aget-object v5, p2, v4

    if-nez v5, :cond_1

    const-class v5, Ljava/lang/Object;

    goto :goto_1

    :cond_1
    aget-object v5, p2, v4

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    :goto_1
    aput-object v5, v2, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 957
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 965
    :cond_2
    nop

    .line 969
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 987
    goto :goto_3

    .line 971
    :catch_0
    move-exception v2

    .line 975
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v4, v2

    :goto_2
    if-ge v3, v4, :cond_4

    aget-object v5, v2, v3

    .line 977
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    array-length v7, p2

    if-ne v6, v7, :cond_3

    .line 979
    nop

    .line 981
    move-object v2, v5

    goto :goto_3

    .line 975
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    move-object v2, v1

    .line 989
    :goto_3
    if-nez v2, :cond_5

    .line 991
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[invoke] \u627e\u4e0d\u5230 "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    array-length p2, p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 993
    return-object v1

    .line 997
    :cond_5
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 999
    invoke-virtual {v2, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p0

    .line 1001
    :catchall_0
    move-exception p0

    .line 1003
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[invoke] "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1005
    return-object v1
.end method

.method public static isContainerRect(Landroid/graphics/Rect;)Z
    .locals 8

    .line 419
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 420
    return v0

    .line 422
    :cond_0
    sget-object v1, Lswipe/ThemeManager;->sBorderRects:Ljava/util/HashMap;

    .line 423
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 422
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 424
    if-nez v1, :cond_1

    .line 425
    return v0

    .line 427
    :cond_1
    nop

    .line 428
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 429
    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_4

    .line 430
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Rect;

    .line 431
    iget v6, v5, Landroid/graphics/Rect;->left:I

    iget v7, p0, Landroid/graphics/Rect;->left:I

    if-ne v6, v7, :cond_2

    iget v6, v5, Landroid/graphics/Rect;->top:I

    iget v7, p0, Landroid/graphics/Rect;->top:I

    if-ne v6, v7, :cond_2

    iget v6, v5, Landroid/graphics/Rect;->right:I

    iget v7, p0, Landroid/graphics/Rect;->right:I

    if-ne v6, v7, :cond_2

    iget v6, v5, Landroid/graphics/Rect;->bottom:I

    iget v7, p0, Landroid/graphics/Rect;->bottom:I

    if-ne v6, v7, :cond_2

    .line 433
    goto :goto_1

    .line 435
    :cond_2
    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    invoke-virtual {p0, v6, v5}, Landroid/graphics/Rect;->contains(II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 436
    add-int/lit8 v4, v4, 0x1

    .line 437
    const/4 v5, 0x2

    if-lt v4, v5, :cond_3

    .line 438
    const/4 p0, 0x1

    return p0

    .line 429
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 442
    :cond_4
    return v0
.end method

.method public static isDarkMode()Z
    .locals 1

    .line 739
    sget-object v0, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v0}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->y()Z

    move-result v0

    return v0
.end method

.method public static isNumberBoard()Z
    .locals 1

    .line 341
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v0

    invoke-static {v0}, Lswipe/ThemeManager;->isNumberBoardKbd(I)Z

    move-result v0

    return v0
.end method

.method public static isNumberBoardKbd(I)Z
    .locals 1

    .line 337
    const/4 v0, 0x5

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_1

    const/16 v0, 0xa

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static isPinned(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;)Z
    .locals 3

    .line 1118
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "a"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1119
    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_0

    .line 1120
    return v0

    .line 1122
    :cond_0
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1123
    if-nez v1, :cond_1

    .line 1124
    goto :goto_0

    .line 1126
    :cond_1
    const-string v2, "c"

    invoke-static {v1, v2}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1127
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1128
    const-string p0, "d"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1129
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1131
    :cond_2
    goto :goto_0

    .line 1134
    :cond_3
    goto :goto_1

    .line 1132
    :catchall_0
    move-exception p0

    .line 1133
    const-string p1, "ThemeManager"

    const-string v1, "[cp.top] isPinned \u5931\u8d25"

    invoke-static {p1, v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1135
    :goto_1
    return v0
.end method

.method static synthetic lambda$applyLogo$0(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 5

    .line 129
    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p1

    .line 130
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 131
    const/16 v0, 0x100

    if-le p2, v0, :cond_0

    .line 132
    const-wide/high16 v0, 0x4070000000000000L    # 256.0

    int-to-double v2, p2

    div-double/2addr v0, v2

    .line 133
    nop

    .line 134
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p2

    int-to-double v2, p2

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p2, v2

    const/4 v2, 0x1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 135
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-double v3, p1

    mul-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 133
    invoke-virtual {p0, p2, p1}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    .line 137
    :cond_0
    return-void
.end method

.method public static loadCustomSounds(Landroid/content/Context;)V
    .locals 4

    .line 743
    sget-object p0, Lswipe/ThemeManager;->soundMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 744
    const/4 p0, 0x1

    move v0, p0

    :goto_0
    const/4 v1, 0x4

    if-gt v0, v1, :cond_2

    .line 745
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Lswipe/SwipeManager;->getSoundFilePath(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 746
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 747
    goto :goto_1

    .line 749
    :cond_0
    sget-object v2, Lswipe/ThemeManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, p0}, Landroid/media/SoundPool;->load(Ljava/lang/String;I)I

    move-result v1

    .line 750
    if-lez v1, :cond_1

    .line 751
    sget-object v2, Lswipe/ThemeManager;->soundMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 744
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 754
    :cond_2
    return-void
.end method

.method public static moveClipboardToTop(Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter$ItemHolder;Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter;)V
    .locals 4

    .line 774
    const-string v0, "ThemeManager"

    const-string v1, "clipboard_move_to_top"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 775
    return-void

    .line 780
    :cond_0
    :try_start_0
    const-string v1, "u"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 781
    if-nez p0, :cond_1

    .line 782
    return-void

    .line 784
    :cond_1
    const-string v1, "a"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 785
    const-string v2, "b"

    invoke-static {p0, v2}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 786
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_7

    instance-of v2, p0, Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_1

    .line 789
    :cond_2
    check-cast v1, Ljava/lang/String;

    .line 790
    check-cast p0, Ljava/lang/String;

    .line 791
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 794
    :cond_3
    invoke-static {v1}, Lswipe/NativeManager;->clipEngineDelete(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 795
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "[clip.top] \u5220\u9664\u5931\u8d25 id="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    return-void

    .line 798
    :cond_4
    invoke-static {p0}, Lswipe/NativeManager;->clipEngineInsert(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 799
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[clip.top] \u5df2\u7f6e\u9876\uff08\u5220\u9664+\u91cd\u63d2\uff09len="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 804
    :cond_5
    invoke-static {p1, v1}, Lswipe/ThemeManager;->refreshClipboardList(Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 807
    goto :goto_2

    .line 792
    :cond_6
    :goto_0
    return-void

    .line 787
    :cond_7
    :goto_1
    return-void

    .line 805
    :catchall_0
    move-exception p0

    .line 806
    const-string p1, "[clip.top] \u7f6e\u9876\u5931\u8d25"

    invoke-static {v0, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 808
    :goto_2
    return-void
.end method

.method public static moveCommonPhraseToTop(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter$ItemHolder;Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;)V
    .locals 10

    .line 1172
    const-string v0, "a"

    const-string v1, "ThemeManager"

    const-string v2, "common_phrase_move_to_top"

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "true"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1173
    return-void

    .line 1182
    :cond_0
    nop

    .line 1183
    nop

    .line 1184
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter$ItemHolder;->getAdapterPosition()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1185
    const-string v3, "b"

    if-ltz v2, :cond_1

    .line 1186
    :try_start_1
    invoke-static {p1, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1187
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_1

    .line 1188
    check-cast v4, Ljava/util/List;

    .line 1189
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_1

    .line 1190
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 1191
    if-eqz v2, :cond_1

    .line 1203
    invoke-static {v2, v3}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1204
    invoke-static {v2, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1205
    instance-of v2, v4, Ljava/lang/String;

    if-eqz v2, :cond_1

    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 1206
    check-cast v4, Ljava/lang/String;

    .line 1207
    check-cast v0, Ljava/lang/String;

    goto :goto_0

    .line 1213
    :cond_1
    const/4 v4, 0x0

    move-object v0, v4

    :goto_0
    if-eqz v4, :cond_2

    if-nez v0, :cond_5

    .line 1216
    :cond_2
    const-string v0, "i"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1217
    if-nez p0, :cond_3

    .line 1218
    return-void

    .line 1220
    :cond_3
    invoke-static {p0, v3}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1221
    const-string v2, "c"

    invoke-static {p0, v2}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1222
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_c

    instance-of v2, p0, Ljava/lang/String;

    if-nez v2, :cond_4

    goto/16 :goto_2

    .line 1225
    :cond_4
    check-cast v0, Ljava/lang/String;

    .line 1226
    move-object v4, p0

    check-cast v4, Ljava/lang/String;

    .line 1227
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_b

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    goto/16 :goto_1

    .line 1234
    :cond_5
    const-string p0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v2, "getKeyboardJni"

    invoke-static {p0, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1236
    if-nez p0, :cond_6

    .line 1237
    return-void

    .line 1257
    :cond_6
    invoke-static {p1, v4, v0}, Lswipe/ThemeManager;->recordIdOf(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1258
    if-nez v2, :cond_7

    .line 1259
    const-string p0, "[cp.top] \u627e\u4e0d\u5230\u8be5\u6761\u7684 recordId\uff0c\u653e\u5f03"

    invoke-static {v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1260
    return-void

    .line 1279
    :cond_7
    invoke-static {p1, v2}, Lswipe/ThemeManager;->isPinned(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;)Z

    move-result v3

    .line 1280
    invoke-static {p1, v2, v3}, Lswipe/ThemeManager;->firstIdInGroup(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    .line 1281
    if-nez v5, :cond_8

    .line 1282
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "[cp.top] \u540c\u7ec4\u5185\u6ca1\u6709\u5176\u5b83\u6761\u76ee\uff0c\u8df3\u8fc7\uff08pinned="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1284
    return-void

    .line 1292
    :cond_8
    invoke-static {p1}, Lswipe/ThemeManager;->currentOwner(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;)Ljava/lang/String;

    move-result-object v6

    .line 1293
    if-nez v6, :cond_9

    .line 1294
    const-string p0, "[cp.top] \u62ff\u4e0d\u5230 owner\uff08adapter.b.a / \u53cd\u5c04\u90fd\u5931\u8d25\uff09\uff0c\u653e\u5f03"

    invoke-static {v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1295
    return-void

    .line 1297
    :cond_9
    const-string v7, "moveCommonPhraseRecord"

    .line 1298
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    const-string v9, ""

    filled-new-array {v6, v2, v8, v9, v5}, [Ljava/lang/Object;

    move-result-object v8

    .line 1297
    invoke-static {p0, v7, v8}, Lswipe/ThemeManager;->invokeInstance(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 1299
    instance-of v8, v7, Ljava/lang/Integer;

    if-eqz v8, :cond_a

    .line 1300
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[cp.top] moveCommonPhraseRecord -> "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " (owner="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " moved="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " next="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " pinned="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " input="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " phrase="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1306
    :cond_a
    const-string v2, "saveCommonPhraseToDict"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lswipe/ThemeManager;->invokeInstance(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1308
    invoke-static {p1, v4, v0}, Lswipe/ThemeManager;->refreshCommonPhraseList(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;Ljava/lang/String;)V

    .line 1311
    goto :goto_3

    .line 1229
    :cond_b
    :goto_1
    const-string p0, "[cp.top] \u8be5\u6761\u53ea\u6709 recordId\uff0c\u65e0\u6cd5\u6309\u8bcd\u6761\u7f6e\u9876"

    invoke-static {v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1230
    return-void

    .line 1223
    :cond_c
    :goto_2
    return-void

    .line 1309
    :catchall_0
    move-exception p0

    .line 1310
    const-string p1, "[cp.top] \u7f6e\u9876\u5931\u8d25"

    invoke-static {v1, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1312
    :goto_3
    return-void
.end method

.method public static playTouchEffect(Landroid/view/View;II)V
    .locals 9

    .line 1315
    const-string v0, "key_effect_glow"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1316
    const-string v2, "touch_effect_enabled"

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1317
    if-nez v0, :cond_0

    if-nez v2, :cond_0

    .line 1318
    return-void

    .line 1322
    :cond_0
    :try_start_0
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v3

    const-string v4, "key_effect_color"

    invoke-static {v3, v4}, Lswipe/SwipeManager;->getColorConfig(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1325
    goto :goto_0

    .line 1323
    :catch_0
    move-exception v3

    .line 1324
    const v3, -0xffff01

    .line 1326
    :goto_0
    const-string v4, "key_effect_random_color"

    invoke-static {v4}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    .line 1327
    new-instance v3, Ljava/util/Random;

    .line 1328
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    invoke-direct {v3, v7, v8}, Ljava/util/Random;-><init>(J)V

    const/16 v4, 0x168

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x3

    new-array v4, v4, [F

    aput v3, v4, v6

    const/4 v3, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    aput v7, v4, v3

    aput v7, v4, v5

    .line 1327
    invoke-static {v4}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v3

    .line 1332
    :cond_1
    :try_start_1
    const-string v4, "touch_effect_radius"

    invoke-static {v4}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1335
    goto :goto_1

    .line 1333
    :catch_1
    move-exception v4

    .line 1334
    const/high16 v4, 0x42c80000    # 100.0f

    .line 1336
    :goto_1
    if-eqz v0, :cond_3

    .line 1337
    invoke-static {p1, p2}, Lswipe/ThemeManager;->findKeyRect(II)Landroid/graphics/Rect;

    move-result-object v0

    .line 1338
    if-eqz v0, :cond_2

    .line 1339
    invoke-static {p0, v0, v6, v3}, Lswipe/ThemeManager;->startGlowChain(Landroid/view/View;Landroid/graphics/Rect;II)V

    .line 1340
    return-void

    .line 1342
    :cond_2
    if-nez v2, :cond_3

    .line 1343
    return-void

    .line 1346
    :cond_3
    new-instance v0, Lswipe/KeyEffectDrawable;

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-direct {v0, p1, p2, v4, v3}, Lswipe/KeyEffectDrawable;-><init>(FFFI)V

    .line 1347
    nop

    .line 1348
    const-string p1, "touch_effect_underlayer"

    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 1349
    if-eqz p1, :cond_6

    .line 1350
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 1351
    instance-of v1, p2, Lswipe/KeyEffectContainerDrawable;

    if-eqz v1, :cond_4

    .line 1352
    check-cast p2, Lswipe/KeyEffectContainerDrawable;

    invoke-virtual {p2, v0}, Lswipe/KeyEffectContainerDrawable;->addEffect(Lswipe/KeyEffectDrawable;)V

    goto :goto_2

    .line 1354
    :cond_4
    if-nez p2, :cond_5

    .line 1355
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 1357
    :cond_5
    new-instance v1, Lswipe/KeyEffectContainerDrawable;

    invoke-direct {v1, p2, p0}, Lswipe/KeyEffectContainerDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    .line 1359
    invoke-virtual {v1, v0}, Lswipe/KeyEffectContainerDrawable;->addEffect(Lswipe/KeyEffectDrawable;)V

    .line 1360
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1362
    :goto_2
    goto :goto_3

    .line 1363
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 1365
    :goto_3
    new-instance p2, Lswipe/KeyEffectAnimListener;

    invoke-direct {p2, v0, p0, p1}, Lswipe/KeyEffectAnimListener;-><init>(Lswipe/KeyEffectDrawable;Landroid/view/View;Z)V

    .line 1367
    new-array p0, v5, [F

    fill-array-data p0, :array_0

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 1370
    :try_start_2
    const-string p1, "touch_effect_duration"

    invoke-static {p1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1373
    goto :goto_4

    .line 1371
    :catch_2
    move-exception p1

    .line 1372
    const-wide/16 v0, 0x3e8

    .line 1374
    :goto_4
    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1375
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1376
    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1377
    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1378
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    .line 1379
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static prepareSwipeSymbol(Lcom/bytedance/android/input/keyboard/KeyboardView;Ljava/lang/String;Landroid/graphics/Rect;I)[Ljava/lang/Object;
    .locals 8

    .line 1383
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    invoke-static {v0, v1}, Lswipe/ThemeManager;->getKeycodeByPoint(II)I

    move-result v0

    .line 1384
    if-nez v0, :cond_0

    .line 1385
    invoke-static {p2}, Lswipe/ThemeManager;->getKeycodeByFiconRect(Landroid/graphics/Rect;)I

    move-result v0

    .line 1387
    :cond_0
    if-nez v0, :cond_1

    .line 1388
    invoke-static {p1, p2}, Lswipe/ThemeManager;->getKeycodeByText(Ljava/lang/String;Landroid/graphics/Rect;)I

    move-result v0

    .line 1390
    :cond_1
    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 1391
    return-object v1

    .line 1393
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "swipe_symbol_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1394
    const-string v4, "none"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "swipe_symbol_display_"

    if-nez v5, :cond_5

    .line 1395
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1396
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    :cond_3
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1397
    return-object v1

    .line 1399
    :cond_4
    goto :goto_1

    .line 1400
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_6

    .line 1401
    return-object v1

    .line 1403
    :cond_6
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v2

    .line 1404
    const/4 v7, 0x0

    if-eq v2, v5, :cond_9

    const/16 v5, 0xb

    if-ne v2, v5, :cond_7

    goto :goto_0

    .line 1410
    :cond_7
    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1411
    const/16 v5, 0x41

    if-lt v2, v5, :cond_8

    const/16 v5, 0x5a

    if-gt v2, v5, :cond_8

    .line 1412
    return-object v1

    .line 1414
    :cond_8
    const/16 v5, 0x61

    if-lt v2, v5, :cond_b

    const/16 v5, 0x7a

    if-gt v2, v5, :cond_b

    .line 1415
    return-object v1

    .line 1405
    :cond_9
    :goto_0
    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1406
    const/16 v5, 0x30

    if-lt v2, v5, :cond_1a

    const/16 v5, 0x39

    if-le v2, v5, :cond_a

    goto/16 :goto_d

    .line 1409
    :cond_a
    nop

    .line 1419
    :cond_b
    :goto_1
    sget-object v2, Lswipe/ThemeManager;->sFiconRects:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1420
    if-nez v2, :cond_c

    .line 1421
    sget-object v1, Lswipe/ThemeManager;->sFiconRects:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, p2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v1, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 1422
    :cond_c
    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v2, p2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 1423
    return-object v1

    .line 1425
    :cond_d
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "swipe_symbol_offset_x_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1426
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    .line 1428
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1429
    iget v2, p2, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v1

    iput v2, p2, Landroid/graphics/Rect;->left:I

    .line 1430
    iget v2, p2, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v1

    iput v2, p2, Landroid/graphics/Rect;->right:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1432
    goto :goto_3

    .line 1431
    :catch_0
    move-exception v1

    .line 1434
    :cond_e
    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "swipe_symbol_offset_y_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1435
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    .line 1437
    :try_start_1
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1438
    iget v2, p2, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v1

    iput v2, p2, Landroid/graphics/Rect;->top:I

    .line 1439
    iget v2, p2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, v1

    iput v2, p2, Landroid/graphics/Rect;->bottom:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1441
    goto :goto_4

    .line 1440
    :catch_1
    move-exception p2

    .line 1444
    :cond_f
    :goto_4
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result p2

    if-nez p2, :cond_10

    const-string p2, "swipe_symbol_color_light"

    goto :goto_5

    :cond_10
    const-string p2, "swipe_symbol_color_dark"

    .line 1443
    :goto_5
    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1445
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 1447
    :try_start_2
    iget-object v1, p0, Lcom/bytedance/android/input/keyboard/KeyboardView;->mPaint:Landroid/graphics/Paint;

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1449
    goto :goto_6

    .line 1448
    :catch_2
    move-exception p2

    .line 1451
    :cond_11
    :goto_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1452
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "swipe_symbol_color_light_"

    goto :goto_7

    :cond_12
    const-string v1, "swipe_symbol_color_dark_"

    :goto_7
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1451
    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1453
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    .line 1455
    :try_start_3
    iget-object p0, p0, Lcom/bytedance/android/input/keyboard/KeyboardView;->mPaint:Landroid/graphics/Paint;

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setColor(I)V
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_3

    .line 1457
    goto :goto_8

    .line 1456
    :catch_3
    move-exception p0

    .line 1459
    :cond_13
    :goto_8
    nop

    .line 1460
    const-string p0, "swipe_symbol_size"

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1461
    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_15

    .line 1463
    :try_start_4
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_4

    .line 1464
    if-gtz p0, :cond_14

    .line 1465
    move p0, p3

    .line 1468
    :cond_14
    goto :goto_9

    .line 1467
    :catch_4
    move-exception p0

    .line 1470
    :cond_15
    move p0, p3

    :goto_9
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "swipe_symbol_size_"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1471
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17

    .line 1473
    :try_start_5
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_5

    .line 1474
    if-gtz p0, :cond_16

    .line 1475
    goto :goto_a

    .line 1474
    :cond_16
    move p3, p0

    .line 1478
    :goto_a
    move p0, p3

    goto :goto_b

    .line 1477
    :catch_5
    move-exception p2

    .line 1480
    :cond_17
    :goto_b
    nop

    .line 1481
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1482
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_18

    .line 1483
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1484
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_19

    .line 1485
    move-object p1, p2

    goto :goto_c

    .line 1488
    :cond_18
    move-object p1, p2

    .line 1490
    :cond_19
    :goto_c
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1407
    :cond_1a
    :goto_d
    return-object v1
.end method

.method public static recordBorderRect(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 377
    sget-object v0, Lswipe/ThemeManager;->sBorderRects:Ljava/util/HashMap;

    invoke-static {v0, p0, p1, p2, p3}, Lswipe/ThemeManager;->recordRect(Ljava/util/HashMap;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 378
    return-void
.end method

.method public static recordDrawRect(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 372
    sget-object v0, Lswipe/ThemeManager;->sDrawRects:Ljava/util/HashMap;

    invoke-static {v0, p0, p1, p2, p3}, Lswipe/ThemeManager;->recordRect(Ljava/util/HashMap;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 373
    return-void
.end method

.method private static recordIdOf(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1037
    const-string v0, "a"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1038
    instance-of v2, p0, Ljava/util/List;

    if-nez v2, :cond_0

    .line 1039
    return-object v1

    .line 1041
    :cond_0
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1042
    if-nez v2, :cond_1

    .line 1043
    goto :goto_0

    .line 1045
    :cond_1
    const-string v3, "b"

    invoke-static {v2, v3}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1046
    invoke-static {v2, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1047
    const-string v5, "c"

    invoke-static {v2, v5}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1048
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 1049
    check-cast v2, Ljava/lang/String;

    .line 1050
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_2

    .line 1051
    return-object v2

    .line 1054
    :cond_2
    goto :goto_0

    .line 1057
    :cond_3
    goto :goto_1

    .line 1055
    :catchall_0
    move-exception p0

    .line 1056
    const-string p1, "ThemeManager"

    const-string p2, "[cp.top] recordIdOf \u5931\u8d25"

    invoke-static {p1, p2, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1058
    :goto_1
    return-object v1
.end method

.method private static recordRect(Ljava/util/HashMap;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    .line 394
    :try_start_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 395
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    .line 396
    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    .line 397
    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    .line 398
    sub-int v0, p3, p1

    const/16 v1, 0x10

    if-lt v0, v1, :cond_3

    sub-int v0, p4, p2

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 401
    :cond_0
    invoke-static {p0}, Lswipe/ThemeManager;->bucket(Ljava/util/HashMap;)Ljava/util/ArrayList;

    move-result-object p0

    .line 402
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 403
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 404
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    .line 405
    iget v3, v2, Landroid/graphics/Rect;->left:I

    if-ne v3, p1, :cond_1

    iget v3, v2, Landroid/graphics/Rect;->top:I

    if-ne v3, p2, :cond_1

    iget v3, v2, Landroid/graphics/Rect;->right:I

    if-ne v3, p3, :cond_1

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    if-ne v2, p4, :cond_1

    .line 406
    return-void

    .line 403
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 409
    :cond_2
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 411
    goto :goto_2

    .line 399
    :cond_3
    :goto_1
    return-void

    .line 410
    :catchall_0
    move-exception p0

    .line 412
    :goto_2
    return-void
.end method

.method private static refreshClipboardList(Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter;Ljava/lang/String;)V
    .locals 6

    .line 833
    const-string v0, "a"

    const-string v1, "ThemeManager"

    if-nez p0, :cond_0

    .line 834
    return-void

    .line 837
    :cond_0
    :try_start_0
    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 838
    instance-of v3, v2, Ljava/util/List;

    if-nez v3, :cond_1

    .line 839
    const-string p0, "[clip.top] \u62ff\u4e0d\u5230 adapter.a\uff0c\u8df3\u8fc7\u754c\u9762\u5237\u65b0"

    invoke-static {v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 840
    return-void

    .line 842
    :cond_1
    check-cast v2, Ljava/util/List;

    .line 843
    nop

    .line 844
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 845
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 846
    if-nez v5, :cond_2

    .line 847
    goto :goto_1

    .line 849
    :cond_2
    invoke-static {v5, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 850
    nop

    .line 851
    goto :goto_2

    .line 844
    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    const/4 v4, -0x1

    .line 854
    :goto_2
    if-gez v4, :cond_5

    .line 856
    const-string p0, "[clip.top] \u5f53\u524d\u9875\u627e\u4e0d\u5230\u8be5\u6761\uff0c\u4e0d\u5237\u65b0\u754c\u9762"

    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 857
    return-void

    .line 859
    :cond_5
    if-nez v4, :cond_6

    .line 860
    return-void

    .line 862
    :cond_6
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 863
    invoke-interface {v2, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 864
    invoke-interface {v2, v3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 865
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/ClipboardHistory/ClipboardHistoryItemAdapter;->notifyDataSetChanged()V

    .line 866
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "[clip.top] \u5df2\u5237\u65b0\u5217\u8868\uff08\u754c\u9762\u5b9e\u65f6\u7f6e\u9876\uff09from="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 869
    goto :goto_3

    .line 867
    :catchall_0
    move-exception p0

    .line 868
    const-string p1, "[clip.top] \u5237\u65b0\u754c\u9762\u5931\u8d25"

    invoke-static {v1, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 870
    :goto_3
    return-void
.end method

.method private static refreshCommonPhraseList(Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 890
    const-string v0, "a"

    const-string v1, "ThemeManager"

    if-nez p0, :cond_0

    .line 891
    return-void

    .line 894
    :cond_0
    :try_start_0
    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 895
    instance-of v3, v2, Ljava/util/List;

    if-nez v3, :cond_1

    .line 896
    const-string p0, "[cp.top] \u62ff\u4e0d\u5230 adapter.a\uff0c\u8df3\u8fc7\u754c\u9762\u5237\u65b0"

    invoke-static {v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    return-void

    .line 899
    :cond_1
    check-cast v2, Ljava/util/List;

    .line 902
    nop

    .line 903
    nop

    .line 904
    const/4 v3, 0x0

    const/4 v4, -0x1

    move v5, v3

    move v6, v5

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_4

    .line 905
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 906
    if-nez v7, :cond_2

    .line 907
    goto :goto_1

    .line 909
    :cond_2
    const-string v8, "b"

    invoke-static {v7, v8}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 910
    invoke-static {v7, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 911
    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {p2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 912
    add-int/lit8 v6, v6, 0x1

    .line 913
    if-gez v4, :cond_3

    .line 914
    move v4, v5

    .line 904
    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 918
    :cond_4
    const/4 v0, 0x1

    if-le v6, v0, :cond_5

    .line 920
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[cp.top] \u5217\u8868\u91cc\u6709 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u6761\u76f8\u540c\u8bcd\u6761\uff08input="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " phrase="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09\uff0c\u8bf4\u660e delete \u672a\u751f\u6548"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 924
    :cond_5
    if-lez v4, :cond_6

    .line 925
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 926
    invoke-interface {v2, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 927
    invoke-interface {v2, v3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 928
    invoke-virtual {p0}, Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;->notifyDataSetChanged()V

    .line 929
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "[cp.top] \u5df2\u5237\u65b0\u5217\u8868\uff08\u754c\u9762\u5b9e\u65f6\u7f6e\u9876\uff09from="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 930
    return-void

    .line 932
    :cond_6
    if-gez v4, :cond_7

    .line 937
    const-string p1, "[cp.top] \u8be5\u6761\u4e0d\u5728\u5f53\u524d\u9875\uff0c\u91cd\u5efa\u5217\u8868\uff08\u4ece\u5f15\u64ce\u91cd\u8bfb\uff09"

    invoke-static {v1, p1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 938
    iget-object p0, p0, Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseItemAdapter;->b:Lcom/bytedance/android/input/keyboard/commonphrase/CommonPhraseView;

    const-string p1, "d"

    new-array p2, v3, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lswipe/ThemeManager;->invokeInstance(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 942
    :cond_7
    goto :goto_2

    .line 940
    :catchall_0
    move-exception p0

    .line 941
    const-string p1, "[cp.top] \u5237\u65b0\u754c\u9762\u5931\u8d25"

    invoke-static {v1, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 943
    :goto_2
    return-void
.end method

.method public static resetKeyRects()V
    .locals 1

    .line 1494
    sget-object v0, Lswipe/ThemeManager;->sKeyRects:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1495
    sget-object v0, Lswipe/ThemeManager;->sActiveGlowRects:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1496
    const/4 v0, 0x0

    sput v0, Lswipe/ThemeManager;->sActiveGlowCount:I

    .line 1497
    sget-object v0, Lswipe/ThemeManager;->sFiconRects:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1498
    sget-object v0, Lswipe/ThemeManager;->sDrawRects:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1499
    sget-object v0, Lswipe/ThemeManager;->sBorderRects:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1500
    invoke-static {}, Lswipe/JellyHelper;->clearSlots()V

    .line 1501
    return-void
.end method

.method public static setClipboardCandidateVisible(Z)V
    .locals 1

    .line 1504
    sput-boolean p0, Lswipe/ThemeManager;->mClipboardCandidateVisible:Z

    .line 1505
    nop

    .line 1506
    xor-int/lit8 p0, p0, 0x1

    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->setAssociationEnabled(Z)V

    .line 1507
    invoke-static {p0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->showToolbar(Z)V

    .line 1508
    return-void
.end method

.method public static setKeyboardVisible(Z)V
    .locals 2

    .line 1511
    sget-object v0, Lcom/bytedance/android/doubaoime/ImeService;->P:Lcom/bytedance/android/input/keyboard/InputView;

    .line 1512
    if-nez v0, :cond_0

    .line 1513
    return-void

    .line 1515
    :cond_0
    iget-object v0, v0, Lcom/bytedance/android/input/keyboard/InputView;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 1516
    if-nez v0, :cond_1

    .line 1517
    return-void

    .line 1519
    :cond_1
    invoke-static {v0}, Lswipe/LSHook;->ivrKeyboardView(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v1

    .line 1520
    if-nez v1, :cond_2

    .line 1521
    return-void

    .line 1523
    :cond_2
    if-nez p0, :cond_3

    .line 1524
    const/16 p0, 0x8

    invoke-virtual {v1, p0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1525
    return-void

    .line 1527
    :cond_3
    invoke-static {v0}, Lswipe/LSHook;->ivrAsrLongPressVisible(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    sget-object p0, Lswipe/ThemeManager;->wordSegToolbar:Landroid/widget/FrameLayout;

    if-eqz p0, :cond_4

    goto :goto_0

    .line 1530
    :cond_4
    invoke-static {v0}, Lswipe/LSHook;->ivrClipboardPhrase(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object p0

    .line 1531
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_5

    .line 1532
    return-void

    .line 1534
    :cond_5
    invoke-static {v0}, Lswipe/LSHook;->ivrEmojiLayout(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object p0

    .line 1535
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_6

    .line 1536
    return-void

    .line 1538
    :cond_6
    invoke-static {v0}, Lswipe/LSHook;->ivrLookupBoard(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object p0

    .line 1539
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_7

    .line 1540
    return-void

    .line 1542
    :cond_7
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1543
    return-void

    .line 1528
    :cond_8
    :goto_0
    return-void
.end method

.method public static startGlowChain(Landroid/view/View;Landroid/graphics/Rect;II)V
    .locals 8

    .line 1546
    sget-object v0, Lswipe/ThemeManager;->sActiveGlowRects:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1547
    return-void

    .line 1549
    :cond_0
    sget-object v0, Lswipe/ThemeManager;->sActiveGlowRects:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1550
    sget v0, Lswipe/ThemeManager;->sActiveGlowCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lswipe/ThemeManager;->sActiveGlowCount:I

    .line 1553
    nop

    .line 1554
    const-string v0, "touch_effect_underlayer"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "true"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1555
    new-instance v3, Lswipe/GlowEffectDrawable;

    invoke-direct {v3, p1, p3}, Lswipe/GlowEffectDrawable;-><init>(Landroid/graphics/Rect;I)V

    .line 1556
    const/4 v4, 0x0

    if-eqz v0, :cond_1

    .line 1557
    invoke-virtual {p0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1559
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 1560
    instance-of v6, v5, Lswipe/KeyEffectContainerDrawable;

    if-nez v6, :cond_3

    .line 1561
    if-nez v5, :cond_2

    .line 1562
    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 1564
    :cond_2
    new-instance v6, Lswipe/KeyEffectContainerDrawable;

    invoke-direct {v6, v5, p0}, Lswipe/KeyEffectContainerDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    .line 1566
    invoke-virtual {p0, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1567
    move-object v5, v6

    .line 1569
    :cond_3
    check-cast v5, Lswipe/KeyEffectContainerDrawable;

    invoke-virtual {v5, v3}, Lswipe/KeyEffectContainerDrawable;->addEffect(Lswipe/KeyEffectDrawable;)V

    .line 1571
    :goto_0
    new-instance v5, Lswipe/KeyEffectAnimListener;

    invoke-direct {v5, v3, p0, v0, p1}, Lswipe/KeyEffectAnimListener;-><init>(Lswipe/KeyEffectDrawable;Landroid/view/View;ZLandroid/graphics/Rect;)V

    .line 1573
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1576
    :try_start_0
    const-string v3, "key_effect_duration"

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1579
    goto :goto_1

    .line 1577
    :catch_0
    move-exception v3

    .line 1578
    const-wide/16 v6, 0x1f4

    .line 1580
    :goto_1
    invoke-virtual {v0, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1581
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1582
    invoke-virtual {v0, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1583
    invoke-virtual {v0, v5}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1584
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1585
    const-string v0, "key_effect_chain"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1586
    return-void

    .line 1590
    :cond_4
    :try_start_1
    const-string v0, "key_effect_chain_max"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1593
    goto :goto_2

    .line 1591
    :catch_1
    move-exception v0

    .line 1592
    move v0, v1

    .line 1594
    :goto_2
    if-lt p2, v0, :cond_5

    .line 1595
    return-void

    .line 1597
    :cond_5
    add-int/2addr p2, v1

    .line 1598
    nop

    .line 1599
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getCurrentKbdType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1598
    invoke-static {p1, v0}, Lswipe/ThemeManager;->findNeighborRects(Landroid/graphics/Rect;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 1600
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 1601
    if-nez v0, :cond_6

    .line 1602
    return-void

    .line 1606
    :cond_6
    :try_start_2
    const-string v1, "key_effect_chain_delay"

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1609
    goto :goto_3

    .line 1607
    :catch_2
    move-exception v1

    .line 1608
    const-wide/16 v1, 0x64

    .line 1610
    :goto_3
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1611
    nop

    :goto_4
    if-ge v4, v0, :cond_7

    .line 1612
    new-instance v5, Lswipe/GlowChainRunnable;

    .line 1613
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    invoke-direct {v5, p0, v6, p2, p3}, Lswipe/GlowChainRunnable;-><init>(Landroid/view/View;Landroid/graphics/Rect;II)V

    .line 1612
    invoke-virtual {v3, v5, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1611
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 1615
    :cond_7
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public playCustomKeySound(Lcom/bytedance/android/input/keyboard/UserInteractiveManagerNext$KeySound;F)Z
    .locals 9

    .line 1618
    const-string v0, "custom_sound_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/bytedance/android/input/keyboard/UserInteractiveManagerNext$KeySound;->NONE:Lcom/bytedance/android/input/keyboard/UserInteractiveManagerNext$KeySound;

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 1622
    :cond_0
    sget-object v0, Lswipe/ThemeManager;->soundMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/bytedance/android/input/keyboard/UserInteractiveManagerNext$KeySound;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 1623
    if-nez p1, :cond_1

    .line 1624
    return v1

    .line 1626
    :cond_1
    sget-object v2, Lswipe/ThemeManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    move v5, p2

    move v4, p2

    invoke-virtual/range {v2 .. v8}, Landroid/media/SoundPool;->play(IFFIIF)I

    .line 1627
    const/4 p1, 0x1

    return p1

    .line 1620
    :cond_2
    :goto_0
    return v1
.end method
