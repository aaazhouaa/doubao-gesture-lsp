.class public final Lswipe/LSHook;
.super Ljava/lang/Object;
.source "LSHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lswipe/LSHook$Before;,
        Lswipe/LSHook$Decision;,
        Lswipe/LSHook$Action;,
        Lswipe/LSHook$PreDrawAttachment;,
        Lswipe/LSHook$PreDrawTick;,
        Lswipe/LSHook$PanelManager;,
        Lswipe/LSHook$IvrBgState;
    }
.end annotation


# static fields
.field private static final BASEKEY_3D_APPLIED:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final CAND_BAR_PREDRAW:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final CFG_CUSTOM_KEYBOARD_BG:Ljava/lang/String; = "custom_keyboard_bg"

.field private static final CFG_HANDWRITE_HEIGHT_EQUAL:Ljava/lang/String; = "handwrite_height_equal"

.field private static final CONFIG_LOGGED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ENDING_CLICK_VIEW:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final FIELD_CACHE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final IME_SERVICE:Ljava/lang/String; = "com.bytedance.android.doubaoime.ImeService"

.field private static final INPUT_VIEW_ROOT:Ljava/lang/String; = "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot"

.field private static final IN_SO_VOICE_ENTRY:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final IVRBG_CLEAR:I = 0x1

.field private static final IVRBG_ORIGINAL:I = 0x0

.field private static final IVRBG_STATES:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lswipe/LSHook$IvrBgState;",
            ">;"
        }
    .end annotation
.end field

.field private static final IVRBG_VIDEO:I = 0x3

.field private static final IVRBG_WALLPAPER:I = 0x2

.field private static final JELLY_MAX_DEPTH:I = 0x20

.field private static final JELLY_SAVES:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEYBOARD_JNI:Ljava/lang/String; = "com.bytedance.android.doubaoime.KeyboardJni"

.field private static KEY_BG_ACTIVE:Z = false

.field private static KEY_BG_CALLS:I = 0x0

.field private static final KEY_BG_IDS:[I

.field private static final KV:Ljava/lang/String; = "com.bytedance.android.input.keyboard.KeyboardView"

.field private static final MAX_WALLPAPER_PX:J = 0x3d0900L

.field private static final METHOD_CACHE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static M_DRAW_SWIPE_LABEL:Ljava/lang/reflect/Method; = null

.field private static M_GET_CONFIG_VALUE:Ljava/lang/reflect/Method; = null

.field private static M_JELLY_ON_DRAW_END:Ljava/lang/reflect/Method; = null

.field private static M_JELLY_ON_DRAW_START:Ljava/lang/reflect/Method; = null

.field private static M_JELLY_ON_DRAW_START_RECT:Ljava/lang/reflect/Method; = null

.field private static M_JELLY_SHOULD_SKIP_CLIP:Ljava/lang/reflect/Method; = null

.field private static M_PREPARE_SWIPE_SYMBOL:Ljava/lang/reflect/Method; = null

.field private static final SEARCH_HIDE_WATCH:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEGMENTED_BAR:Ljava/lang/String; = "com.bytedance.android.input.keyboard.component.SegmentedBar"

.field private static final SELECT_HIDE_WATCH:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static SKIP:Ljava/util/Set; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static SKIP_ALL:Z = false

.field private static SKIP_PREFIX:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SWIPE_MANAGER:Ljava/lang/String; = "swipe.SwipeManager"

.field private static final SYLLABLE_HOLDER:Ljava/lang/String; = "com.bytedance.common_biz.more_candidate.MoreCandidateSyllableAdapter$SyllableHolder"

.field private static final TAG:Ljava/lang/String; = "LSHook"

.field private static final TARGET_OVERRIDES:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TB_HIDE_HW_ONLY:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TB_KEEP_MENU_FLAG:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final THEME:Ljava/lang/String; = "swipe.ThemeManager"

.field private static final TOOLBAR_CLIPBOARD:Ljava/lang/String; = "com.bytedance.android.input.keyboard.toolbar.clipboard.ToolbarClipboardLayoutImpl"

.field private static final TOOLBAR_TYPE:Ljava/lang/String; = "com.bytedance.android.input.keyboard.toolbar.entity.ToolbarType"

.field private static final TOOLBOX_BINDING:Ljava/lang/String; = "com.bytedance.android.input.common_biz.tool_box.databinding.LayoutToolboxKeyboardBinding"

.field private static VERBOSE:Z = false

.field private static WALLPAPER_CACHE:Landroid/graphics/drawable/Drawable; = null

.field private static WALLPAPER_CACHE_KEY:Ljava/lang/String; = null

.field private static final WALLPAPER_VIDEO_LISTENERS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/view/View;",
            "Landroid/view/View$OnLayoutChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final WALLPAPER_VIDEO_TAG:Ljava/lang/String; = "swipe_wallpaper_video"

.field private static final W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static callCount:I

.field private static failedCount:I

.field private static installedCount:I

.field private static jellyLogQuota:I

.field private static jellyPopCount:I

.field private static jellyPushCount:I

.field private static sLastViewX:I

.field private static sLastViewY:I

.field private static skipFromProp:Ljava/lang/String;

.field private static skippedCount:I


# instance fields
.field public after:Lswipe/LSHook$Action;

.field public backup:Ljava/lang/reflect/Method;

.field public before:Lswipe/LSHook$Before;

.field public declaringClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public expectedArity:I

.field public returnType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public tag:Ljava/lang/String;

.field public targetStatic:Z


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 48
    const/4 v0, 0x0

    sput v0, Lswipe/LSHook;->callCount:I

    .line 284
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    .line 448
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    .line 1028
    const/4 v1, 0x0

    sput-object v1, Lswipe/LSHook;->SKIP:Ljava/util/Set;

    .line 1031
    sput-object v1, Lswipe/LSHook;->SKIP_PREFIX:Ljava/util/List;

    .line 1034
    sput-boolean v0, Lswipe/LSHook;->SKIP_ALL:Z

    .line 1037
    const-string v1, ""

    sput-object v1, Lswipe/LSHook;->skipFromProp:Ljava/lang/String;

    .line 1053
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lswipe/LSHook;->TARGET_OVERRIDES:Ljava/util/HashMap;

    .line 1102
    sput v0, Lswipe/LSHook;->installedCount:I

    .line 1103
    sput v0, Lswipe/LSHook;->skippedCount:I

    .line 1104
    sput v0, Lswipe/LSHook;->failedCount:I

    .line 1113
    sput-boolean v0, Lswipe/LSHook;->VERBOSE:Z

    .line 1298
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v1, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    .line 1302
    sput v0, Lswipe/LSHook;->jellyPushCount:I

    .line 1303
    sput v0, Lswipe/LSHook;->jellyPopCount:I

    .line 1313
    const/4 v1, 0x3

    sput v1, Lswipe/LSHook;->jellyLogQuota:I

    .line 1601
    const/high16 v1, -0x80000000

    sput v1, Lswipe/LSHook;->sLastViewX:I

    .line 1602
    sput v1, Lswipe/LSHook;->sLastViewY:I

    .line 2688
    new-instance v1, Ljava/lang/ThreadLocal;

    invoke-direct {v1}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v1, Lswipe/LSHook;->ENDING_CLICK_VIEW:Ljava/lang/ThreadLocal;

    .line 2922
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 2923
    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lswipe/LSHook;->CONFIG_LOGGED:Ljava/util/Set;

    .line 3542
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v1, Lswipe/LSHook;->CAND_BAR_PREDRAW:Ljava/util/WeakHashMap;

    .line 4509
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v1, Lswipe/LSHook;->SELECT_HIDE_WATCH:Ljava/util/WeakHashMap;

    .line 4634
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v1, Lswipe/LSHook;->SEARCH_HIDE_WATCH:Ljava/util/WeakHashMap;

    .line 5845
    new-instance v1, Ljava/util/HashSet;

    const-string v18, "MORE_SETTINGS"

    const-string v19, "FEEDBACK"

    const-string v2, "EMOJI"

    const-string v3, "KEYBOARD_SELECT"

    const-string v4, "KEYBOARD_TYPE_PY9"

    const-string v5, "KEYBOARD_TYPE_PY26"

    const-string v6, "KEYBOARD_TYPE_HANDWRITING"

    const-string v7, "KEYBOARD_TYPE_STROKE"

    const-string v8, "KEYBOARD_TYPE_DOUBLE_SPELL"

    const-string v9, "KEYBOARD_TYPE_WUBI"

    const-string v10, "COMMON_PHRASE"

    const-string v11, "CLIPBOARD"

    const-string v12, "KEYBOARD_ADJUST"

    const-string v13, "VOICE_INPUT"

    const-string v14, "TEXT_ORGANIZE"

    const-string v15, "TRANSLATE"

    const-string v16, "HANT"

    const-string v17, "ONE_HAND"

    filled-new-array/range {v2 .. v19}, [Ljava/lang/String;

    move-result-object v2

    .line 5846
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v1, Lswipe/LSHook;->TB_KEEP_MENU_FLAG:Ljava/util/Set;

    .line 5870
    new-instance v1, Ljava/util/HashSet;

    const-string v2, "COMMON_PHRASE"

    const-string v3, "CLIPBOARD"

    const-string v4, "EMOJI"

    const-string v5, "KEYBOARD_TYPE_DOUBLE_SPELL"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 5871
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v1, Lswipe/LSHook;->TB_HIDE_HW_ONLY:Ljava/util/Set;

    .line 6415
    sput-boolean v0, Lswipe/LSHook;->KEY_BG_ACTIVE:Z

    .line 6416
    sput v0, Lswipe/LSHook;->KEY_BG_CALLS:I

    .line 6417
    const/4 v0, 0x2

    new-array v0, v0, [I

    sput-object v0, Lswipe/LSHook;->KEY_BG_IDS:[I

    .line 6540
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lswipe/LSHook;->BASEKEY_3D_APPLIED:Ljava/util/WeakHashMap;

    .line 6910
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lswipe/LSHook;->WALLPAPER_VIDEO_LISTENERS:Ljava/util/HashMap;

    .line 6929
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lswipe/LSHook;->IVRBG_STATES:Ljava/util/ArrayDeque;

    .line 7381
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    .line 7442
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lswipe/LSHook;->IN_SO_VOICE_ENTRY:Ljava/util/ArrayDeque;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    .line 79
    return-void
.end method

.method static synthetic access$900(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lswipe/LSHook;->syncVideoBounds(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method private static applyCcpcButtonTint(Landroid/view/View;)V
    .locals 6

    .line 4643
    const-string v0, "swipe.ThemeManager"

    const-string v1, "getToolbarIconBgColor"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 4644
    instance-of v1, v0, Ljava/lang/Number;

    if-nez v1, :cond_0

    .line 4645
    return-void

    .line 4647
    :cond_0
    check-cast v0, Ljava/lang/Number;

    .line 4648
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 4649
    const/16 v1, 0x8

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    .line 4659
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget v4, v2, v3

    .line 4660
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "findViewById"

    invoke-static {p0, v5, v4}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 4661
    instance-of v5, v4, Landroid/view/View;

    if-nez v5, :cond_1

    .line 4662
    goto :goto_1

    .line 4664
    :cond_1
    check-cast v4, Landroid/view/View;

    .line 4665
    const v5, 0x7f080180

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    .line 4666
    invoke-virtual {v4, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 4659
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 4668
    :cond_2
    return-void

    nop

    :array_0
    .array-data 4
        0x7f0a018f
        0x7f0a0173
        0x7f0a01a9
        0x7f0a01aa
        0x7f0a0246
        0x7f0a024b
        0x7f0a0616
        0x7f0a061c
    .end array-data
.end method

.method private static applyKey3DCircle(Ljava/lang/Object;I)V
    .locals 2

    .line 3046
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    .line 3047
    return-void

    .line 3049
    :cond_0
    check-cast p0, Landroid/view/View;

    .line 3050
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 3051
    instance-of v1, v0, Landroid/graphics/drawable/GradientDrawable;

    if-nez v1, :cond_1

    instance-of v1, v0, Lswipe/Key3DCircleDrawable;

    if-nez v1, :cond_1

    .line 3053
    return-void

    .line 3055
    :cond_1
    instance-of v1, v0, Lswipe/Key3DCircleDrawable;

    if-eqz v1, :cond_2

    check-cast v0, Lswipe/Key3DCircleDrawable;

    invoke-virtual {v0}, Lswipe/Key3DCircleDrawable;->getBaseColor()I

    move-result v0

    if-ne v0, p1, :cond_2

    .line 3056
    return-void

    .line 3058
    :cond_2
    new-instance v0, Lswipe/Key3DCircleDrawable;

    invoke-direct {v0, p0, p1}, Lswipe/Key3DCircleDrawable;-><init>(Landroid/view/View;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3059
    return-void
.end method

.method private static applyKey3DToBaseKey(Landroid/view/View;)V
    .locals 9

    .line 6549
    if-nez p0, :cond_0

    .line 6550
    return-void

    .line 6552
    :cond_0
    invoke-static {}, Lswipe/Key3DEffect;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 6553
    return-void

    .line 6555
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 6556
    instance-of v1, v0, Landroid/graphics/drawable/LayerDrawable;

    if-nez v1, :cond_2

    .line 6557
    return-void

    .line 6559
    :cond_2
    move-object v1, v0

    check-cast v1, Landroid/graphics/drawable/LayerDrawable;

    .line 6563
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lswipe/LSHook;->gradientColorOf(Landroid/graphics/drawable/LayerDrawable;I)I

    move-result v5

    .line 6564
    if-nez v5, :cond_3

    .line 6565
    return-void

    .line 6568
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 6569
    invoke-static {}, Lswipe/LSHook;->cornerRadius()F

    move-result v4

    .line 6571
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_4

    const/4 v6, 0x0

    cmpl-float v6, v4, v6

    if-ltz v6, :cond_4

    .line 6572
    mul-float/2addr v4, v3

    move v6, v4

    goto :goto_0

    .line 6574
    :cond_4
    invoke-static {v1, v2}, Lswipe/LSHook;->gradientRadiusOf(Landroid/graphics/drawable/LayerDrawable;I)F

    move-result v4

    move v6, v4

    .line 6578
    :goto_0
    instance-of v1, v0, Lswipe/Key3DCircleDrawable;

    if-eqz v1, :cond_5

    check-cast v0, Lswipe/Key3DCircleDrawable;

    .line 6579
    invoke-virtual {v0}, Lswipe/Key3DCircleDrawable;->getBaseColor()I

    move-result v0

    if-ne v0, v5, :cond_5

    .line 6580
    return-void

    .line 6583
    :cond_5
    new-instance v3, Lswipe/Key3DCircleDrawable;

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lswipe/Key3DCircleDrawable;-><init>(Landroid/view/View;IFFF)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6586
    invoke-static {v4}, Lswipe/LSHook;->relaxParentClip(Landroid/view/View;)V

    .line 6588
    sget-object p0, Lswipe/LSHook;->BASEKEY_3D_APPLIED:Ljava/util/WeakHashMap;

    monitor-enter p0

    .line 6589
    :try_start_0
    sget-object v0, Lswipe/LSHook;->BASEKEY_3D_APPLIED:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v4}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 6590
    sget-object v0, Lswipe/LSHook;->BASEKEY_3D_APPLIED:Ljava/util/WeakHashMap;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v4, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6591
    const-string v0, "LSHook"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[basekey.3d] \u624b\u5199\u952e\u76d8\u6309\u94ae\u5df2\u8d34\u7acb\u4f53 color=0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 6592
    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " radiusPx="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    float-to-int v2, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6591
    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6594
    :cond_6
    monitor-exit p0

    .line 6595
    return-void

    .line 6594
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static applyKey3DToIdleToolbar(Ljava/lang/Object;)V
    .locals 3

    .line 2955
    if-nez p0, :cond_0

    .line 2956
    return-void

    .line 2958
    :cond_0
    invoke-static {}, Lswipe/Key3DEffect;->isToolbarEnabled()Z

    move-result v0

    .line 2960
    invoke-static {p0, v0}, Lswipe/LSHook;->relaxIdleToolbarClip(Ljava/lang/Object;Z)V

    .line 2961
    if-nez v0, :cond_1

    .line 2962
    return-void

    .line 2966
    :cond_1
    invoke-static {}, Lswipe/LSHook;->toolbarIconBgColor()I

    move-result v0

    .line 2967
    const-string v1, "b"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0}, Lswipe/LSHook;->applyKey3DCircle(Ljava/lang/Object;I)V

    .line 2968
    const-string v1, "f"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0}, Lswipe/LSHook;->applyKey3DCircle(Ljava/lang/Object;I)V

    .line 2970
    invoke-static {}, Lswipe/LSHook;->hasCustomLogo()Z

    move-result v1

    if-nez v1, :cond_2

    .line 2971
    const-string v1, "d"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0}, Lswipe/LSHook;->applyKey3DCircle(Ljava/lang/Object;I)V

    .line 2974
    :cond_2
    const-string v1, "i"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2975
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 2976
    check-cast p0, Landroid/view/ViewGroup;

    .line 2977
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 2978
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v0}, Lswipe/LSHook;->applyKey3DCircle(Ljava/lang/Object;I)V

    .line 2977
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2981
    :cond_3
    return-void
.end method

.method private static applyWallpaperVideo(Landroid/view/View;Ljava/lang/String;)V
    .locals 5

    .line 7159
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 7160
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    .line 7161
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "[wallpaper.video] anchor \u7684 parent \u4e0d\u662f ViewGroup: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 7162
    if-nez v0, :cond_0

    const-string p1, "null"

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 7161
    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 7163
    return-void

    .line 7165
    :cond_1
    check-cast v0, Landroid/view/ViewGroup;

    .line 7173
    nop

    .line 7174
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    :goto_1
    if-ltz v1, :cond_4

    .line 7175
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 7176
    instance-of v4, v3, Lswipe/WallpaperVideoView;

    if-eqz v4, :cond_3

    .line 7177
    check-cast v3, Lswipe/WallpaperVideoView;

    .line 7178
    if-nez v2, :cond_2

    invoke-virtual {v3, p1}, Lswipe/WallpaperVideoView;->sameSource(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 7179
    move-object v2, v3

    goto :goto_2

    .line 7181
    :cond_2
    invoke-virtual {v3}, Lswipe/WallpaperVideoView;->release()V

    .line 7182
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 7174
    :cond_3
    :goto_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 7187
    :cond_4
    if-nez p1, :cond_5

    .line 7188
    invoke-static {p0}, Lswipe/LSHook;->detachVideoSync(Landroid/view/View;)V

    .line 7189
    return-void

    .line 7191
    :cond_5
    invoke-static {v0, p0}, Lswipe/LSHook;->isConstrainedOverlay(Landroid/view/ViewGroup;Landroid/view/View;)Z

    move-result v1

    .line 7193
    if-eqz v2, :cond_6

    .line 7195
    goto :goto_3

    .line 7197
    :cond_6
    new-instance v2, Lswipe/WallpaperVideoView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lswipe/WallpaperVideoView;-><init>(Landroid/content/Context;)V

    .line 7198
    const-string v3, "swipe_wallpaper_video"

    invoke-virtual {v2, v3}, Lswipe/WallpaperVideoView;->setTag(Ljava/lang/Object;)V

    .line 7199
    invoke-static {v0, p0}, Lswipe/LSHook;->buildVideoLayoutParams(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 7200
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 7201
    if-ltz v4, :cond_7

    .line 7202
    invoke-virtual {v0, v2, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 7204
    :cond_7
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7207
    :goto_3
    invoke-virtual {v2, p1}, Lswipe/WallpaperVideoView;->setVideoPath(Ljava/lang/String;)V

    .line 7209
    invoke-virtual {v2}, Lswipe/WallpaperVideoView;->ensurePlaying()V

    .line 7210
    if-eqz v1, :cond_8

    .line 7211
    invoke-static {p0}, Lswipe/LSHook;->detachVideoSync(Landroid/view/View;)V

    goto :goto_4

    .line 7213
    :cond_8
    invoke-static {v2, p0}, Lswipe/LSHook;->syncVideoBounds(Landroid/view/View;Landroid/view/View;)V

    .line 7214
    invoke-static {p0, v2}, Lswipe/LSHook;->attachVideoSync(Landroid/view/View;Landroid/view/View;)V

    .line 7216
    :goto_4
    return-void
.end method

.method private static argFloat([Ljava/lang/Object;I)F
    .locals 0

    .line 1515
    aget-object p0, p0, p1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method private argsShapeOk([Ljava/lang/Object;)Z
    .locals 4

    .line 189
    const/4 v0, 0x0

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    array-length v1, p1

    .line 190
    :goto_0
    iget v2, p0, Lswipe/LSHook;->expectedArity:I

    if-eq v1, v2, :cond_1

    .line 191
    return v0

    .line 193
    :cond_1
    iget-boolean v2, p0, Lswipe/LSHook;->targetStatic:Z

    const/4 v3, 0x1

    if-nez v2, :cond_4

    if-nez v1, :cond_2

    goto :goto_1

    .line 196
    :cond_2
    iget-object v1, p0, Lswipe/LSHook;->declaringClass:Ljava/lang/Class;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lswipe/LSHook;->declaringClass:Ljava/lang/Class;

    aget-object p1, p1, v0

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    move v0, v3

    :cond_3
    return v0

    .line 194
    :cond_4
    :goto_1
    return v3
.end method

.method private static asFrameLayout(Ljava/lang/Object;Ljava/lang/String;)Landroid/widget/FrameLayout;
    .locals 2

    .line 782
    if-eqz p0, :cond_1

    instance-of v0, p0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 785
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8bbf\u95ee\u5668\u7c7b\u578b\u4e0d\u7b26: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u671f\u671b FrameLayout\uff0c\u5b9e\u9645 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 786
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 785
    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    const/4 p0, 0x0

    return-object p0

    .line 783
    :cond_1
    :goto_0
    check-cast p0, Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private static attachVideoSync(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 7265
    invoke-static {p0}, Lswipe/LSHook;->detachVideoSync(Landroid/view/View;)V

    .line 7266
    new-instance v0, Lswipe/LSHook$3;

    invoke-direct {v0, p1, p0}, Lswipe/LSHook$3;-><init>(Landroid/view/View;Landroid/view/View;)V

    .line 7275
    sget-object p1, Lswipe/LSHook;->WALLPAPER_VIDEO_LISTENERS:Ljava/util/HashMap;

    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7276
    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 7277
    return-void
.end method

.method private static bindPreDraw(Landroid/view/View;Lswipe/LSHook$PreDrawTick;)V
    .locals 1

    .line 3477
    new-instance v0, Lswipe/LSHook$PreDrawAttachment;

    invoke-direct {v0, p0, p1}, Lswipe/LSHook$PreDrawAttachment;-><init>(Landroid/view/View;Lswipe/LSHook$PreDrawTick;)V

    .line 3478
    invoke-virtual {p0, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 3479
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 3480
    invoke-virtual {v0}, Lswipe/LSHook$PreDrawAttachment;->attach()V

    .line 3482
    :cond_0
    return-void
.end method

.method private static box(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 363
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_0

    const-class p0, Ljava/lang/Integer;

    return-object p0

    .line 364
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_1

    const-class p0, Ljava/lang/Boolean;

    return-object p0

    .line 365
    :cond_1
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_2

    const-class p0, Ljava/lang/Long;

    return-object p0

    .line 366
    :cond_2
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_3

    const-class p0, Ljava/lang/Float;

    return-object p0

    .line 367
    :cond_3
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_4

    const-class p0, Ljava/lang/Double;

    return-object p0

    .line 368
    :cond_4
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_5

    const-class p0, Ljava/lang/Short;

    return-object p0

    .line 369
    :cond_5
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_6

    const-class p0, Ljava/lang/Byte;

    return-object p0

    .line 370
    :cond_6
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_7

    const-class p0, Ljava/lang/Character;

    return-object p0

    .line 371
    :cond_7
    return-object p0
.end method

.method private static buildVideoLayoutParams(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 7231
    invoke-static {p0, p1}, Lswipe/LSHook;->isConstrainedOverlay(Landroid/view/ViewGroup;Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 7232
    new-instance p0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    .line 7234
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 7235
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    .line 7236
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    .line 7237
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->startToStart:I

    .line 7238
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    .line 7239
    return-object p0

    .line 7241
    :cond_0
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    .line 7242
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, v0, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 7241
    return-object p0
.end method

.method private static calibrateWordSegFlags(Ljava/lang/String;)V
    .locals 6

    .line 5090
    invoke-static {}, Lswipe/LSHook;->wordSegPanelShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5091
    return-void

    .line 5093
    :cond_0
    const-string v0, "swipe.ThemeManager"

    const-string v1, "wordSegToolbar"

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 5094
    :goto_0
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "wordSegActive"

    invoke-static {v0, v4}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 5095
    if-nez v2, :cond_2

    if-nez v3, :cond_2

    .line 5096
    return-void

    .line 5098
    :cond_2
    const/4 v5, 0x0

    invoke-static {v0, v1, v5}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 5099
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v4, v1}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 5105
    invoke-static {}, Lswipe/LSHook;->detachWordSegPanel()V

    .line 5112
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "setKeyboardVisible"

    invoke-static {v0, v4, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[wordseg.calibrate] \u9762\u677f\u5df2\u4e0d\u5728 \u2192 \u6e05\u6b8b\u7559\u4ee3\u7406 + \u6062\u590d\u952e\u76d8\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " wsToolbar="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " wsActive="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5115
    return-void
.end method

.method public static varargs callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 477
    const-string v0, "LSHook"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 478
    return-object v1

    .line 480
    :cond_0
    if-nez p2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    array-length v2, p2

    .line 481
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 483
    :try_start_0
    sget-object v3, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    .line 484
    if-nez v3, :cond_3

    .line 485
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3, p1, p2}, Lswipe/LSHook;->findInstance(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 486
    if-nez v3, :cond_2

    .line 487
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u627e\u4e0d\u5230\u5b9e\u4f8b\u65b9\u6cd5 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lswipe/LSHook;->describeArgs([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    return-object v1

    .line 490
    :cond_2
    const/4 p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 491
    sget-object p1, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 493
    :cond_3
    invoke-virtual {v3, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 494
    :catchall_0
    move-exception p0

    .line 495
    sget-object p1, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 496
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u8c03\u7528 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 497
    return-object v1
.end method

.method public static varargs callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 643
    if-eqz p0, :cond_1

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 647
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, p2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 644
    :cond_1
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u9776\u70b9\u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    const/4 p0, 0x0

    return-object p0
.end method

.method public static callAppStatic(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 294
    invoke-static {p0, p1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 295
    return-void
.end method

.method public static callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 299
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static varargs callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 304
    const-string v0, "LSHook"

    if-nez p2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    array-length v1, p2

    .line 305
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 307
    const/4 v2, 0x0

    :try_start_0
    sget-object v3, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    .line 308
    if-nez v3, :cond_2

    .line 309
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lswipe/LSHook;->findStatic(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 310
    if-nez v3, :cond_1

    .line 313
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u627e\u4e0d\u5230\u65b9\u6cd5 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lswipe/LSHook;->describeArgs([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    return-object v2

    .line 316
    :cond_1
    const/4 p0, 0x1

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 317
    sget-object p0, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    :cond_2
    invoke-virtual {v3, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 320
    :catchall_0
    move-exception p0

    .line 321
    sget-object p1, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u8c03\u7528 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 323
    return-object v2
.end method

.method public static varargs callAppStaticResolved(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 657
    if-nez p0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 658
    :goto_0
    if-gtz v0, :cond_1

    .line 659
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u9776\u70b9\u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    const/4 p0, 0x0

    return-object p0

    .line 662
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static varargs callAppStaticT(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 432
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/T"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 434
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Method;

    .line 435
    if-nez v2, :cond_0

    .line 436
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 437
    const/4 p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 438
    sget-object p0, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p0, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    :cond_0
    invoke-virtual {v2, v1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 441
    :catchall_0
    move-exception p0

    .line 442
    sget-object p1, Lswipe/LSHook;->METHOD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 443
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u8c03\u7528 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "LSHook"

    invoke-static {p2, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 444
    return-object v1
.end method

.method private static candidateCornerRadius()F
    .locals 4

    .line 1497
    sget-object v0, Lswipe/LSHook;->M_GET_CONFIG_VALUE:Ljava/lang/reflect/Method;

    const-string v1, "candidate_corner_radius"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "swipe.SwipeManager"

    const-string v3, "getConfigValue"

    invoke-static {v0, v2, v3, v1}, Lswipe/LSHook;->invokeStatic(Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1499
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 1501
    :try_start_0
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 1502
    :catch_0
    move-exception v0

    .line 1506
    :cond_0
    const/high16 v0, 0x40c00000    # 6.0f

    return v0
.end method

.method private checkedReturn(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 235
    iget-object v0, p0, Lswipe/LSHook;->returnType:Ljava/lang/Class;

    .line 236
    if-eqz v0, :cond_4

    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_0

    goto/16 :goto_1

    .line 239
    :cond_0
    const-string v1, "["

    const-string v2, "LSHook"

    if-nez p1, :cond_1

    .line 240
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "] before \u60f3\u8fd4\u56de null\uff0c\u4f46\u76ee\u6807\u8fd4\u56de\u7c7b\u578b\u662f "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    invoke-direct {p0}, Lswipe/LSHook;->defaultValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 243
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 244
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Lswipe/LSHook;->unbox(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    goto :goto_0

    .line 245
    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    .line 246
    :goto_0
    if-nez v3, :cond_3

    .line 247
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "] before \u8fd4\u56de\u503c\u7c7b\u578b\u4e0d\u5bf9\uff1a\u671f\u671b "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u5b9e\u9645 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 248
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 247
    invoke-static {v2, p1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    invoke-direct {p0}, Lswipe/LSHook;->defaultValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 251
    :cond_3
    return-object p1

    .line 237
    :cond_4
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private static classNameOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 6164
    if-eqz p0, :cond_1

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 6167
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 6165
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static clearBackgroundsDeep(Landroid/view/View;)I
    .locals 6

    .line 6980
    nop

    .line 6981
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 6982
    invoke-virtual {v0, p0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 6983
    const/4 p0, 0x0

    move v1, p0

    move v2, v1

    .line 6984
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    add-int/lit8 v3, v1, 0x1

    const/16 v4, 0x200

    if-ge v1, v4, :cond_3

    .line 6985
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 6986
    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 6987
    invoke-virtual {v1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 6988
    add-int/lit8 v2, v2, 0x1

    .line 6990
    :cond_0
    instance-of v4, v1, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    .line 6991
    check-cast v1, Landroid/view/ViewGroup;

    .line 6992
    move v4, p0

    :goto_1
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 6993
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 6994
    if-eqz v5, :cond_1

    .line 6995
    invoke-virtual {v0, v5}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 6992
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 6999
    :cond_2
    move v1, v3

    goto :goto_0

    .line 7000
    :cond_3
    return v2
.end method

.method private static clearCandidateBarBg(Ljava/lang/Object;)V
    .locals 3

    .line 4755
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4756
    return-void

    .line 4758
    :cond_0
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_1

    .line 4759
    return-void

    .line 4761
    :cond_1
    check-cast p0, Landroid/view/View;

    .line 4762
    const v0, 0x7f0a058c

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 4763
    if-eqz p0, :cond_2

    .line 4764
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 4766
    :cond_2
    return-void
.end method

.method private static clearHandwritingLookupBg(Ljava/lang/Object;)V
    .locals 5

    .line 4723
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_1

    .line 4727
    :cond_0
    check-cast p0, Landroid/view/View;

    .line 4728
    const v0, 0x7f0a050c

    const v1, 0x7f0a0517

    const v2, 0x7f0a0516

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    .line 4733
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x3

    if-ge v1, v3, :cond_2

    aget v3, v0, v1

    .line 4734
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "findViewById"

    invoke-static {p0, v4, v3}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 4735
    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_1

    .line 4736
    check-cast v3, Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4733
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4739
    :cond_2
    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4740
    const-string p0, "LSHook"

    const-string v0, "[handwriting_lookup] blur \u5f00\uff1a\u5df2\u6e05\u6389\u5019\u9009\u680f/\u6309\u952e\u680f/\u5206\u5272\u7ebf/\u6839\u80cc\u666f"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4741
    return-void

    .line 4725
    :cond_3
    :goto_1
    return-void
.end method

.method private static clearToolbarClipboardBg([Ljava/lang/Object;)V
    .locals 4

    .line 4356
    const-string v0, "a"

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "swipe.SwipeManager"

    const-string v3, "isBlurEnabled"

    invoke-static {v2, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4357
    return-void

    .line 4361
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    aget-object p0, p0, v1

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 4362
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 4363
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4367
    :cond_1
    goto :goto_0

    .line 4365
    :catchall_0
    move-exception p0

    .line 4366
    const-string v0, "LSHook"

    const-string v1, "[toolbar.clipboard.blur] \u6e05\u80cc\u666f\u5931\u8d25"

    invoke-static {v0, v1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4368
    :goto_0
    return-void
.end method

.method private static clipDataText(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 4343
    instance-of v0, p0, Landroid/content/ClipData;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 4344
    return-object v1

    .line 4346
    :cond_0
    check-cast p0, Landroid/content/ClipData;

    .line 4347
    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-gtz v0, :cond_1

    .line 4348
    return-object v1

    .line 4350
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    .line 4351
    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private static closeLookupIfOverlappingKeyboard()V
    .locals 3

    .line 5986
    const-string v0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {v0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 5987
    if-nez v0, :cond_0

    .line 5988
    return-void

    .line 5990
    :cond_0
    const-string v1, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v1, v0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 5991
    if-nez v0, :cond_1

    .line 5992
    return-void

    .line 5994
    :cond_1
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#V0"

    invoke-static {v1, v0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 5995
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_5

    check-cast v1, Landroid/view/View;

    .line 5996
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 5999
    :cond_2
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    invoke-static {v1, v0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 6000
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_4

    check-cast v1, Landroid/view/View;

    .line 6001
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 6004
    :cond_3
    const-string v1, "LSHook"

    const-string v2, "[lookup_overlap_fix] \u627e\u5b57\u677f\u8fd8\u5728\u663e\u793a\u4f46\u4e3b\u952e\u76d8\u5df2\u53ef\u89c1 \u2192 \u5173\u627e\u5b57\u677f"

    invoke-static {v1, v2}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6005
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K"

    invoke-static {v2, v0, v1}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6006
    return-void

    .line 6002
    :cond_4
    :goto_0
    return-void

    .line 5997
    :cond_5
    :goto_1
    return-void
.end method

.method public static cls(Ljava/lang/String;)Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 277
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 278
    :catchall_0
    move-exception v0

    .line 279
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cls \u89e3\u6790\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "LSHook"

    invoke-static {v1, p0, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 280
    const/4 p0, 0x0

    return-object p0
.end method

.method private static cornerRadius()F
    .locals 4

    .line 1471
    sget-object v0, Lswipe/LSHook;->M_GET_CONFIG_VALUE:Ljava/lang/reflect/Method;

    const-string v1, "key_corner_radius"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "swipe.SwipeManager"

    const-string v3, "getConfigValue"

    invoke-static {v0, v2, v3, v1}, Lswipe/LSHook;->invokeStatic(Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1473
    instance-of v1, v0, Ljava/lang/String;

    const/high16 v2, 0x7fc00000    # Float.NaN

    if-eqz v1, :cond_2

    const-string v1, "none"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1477
    :cond_0
    :try_start_0
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1478
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_1

    move v2, v0

    :cond_1
    return v2

    .line 1479
    :catch_0
    move-exception v0

    .line 1480
    return v2

    .line 1474
    :cond_2
    :goto_0
    return v2
.end method

.method private static cornerRadius2([Ljava/lang/Object;)V
    .locals 2

    .line 1537
    invoke-static {}, Lswipe/LSHook;->cornerRadius()F

    move-result v0

    .line 1538
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1539
    return-void

    .line 1541
    :cond_0
    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lswipe/LSHook;->setFloat([Ljava/lang/Object;IF)V

    .line 1542
    const/4 v1, 0x2

    invoke-static {p0, v1, v0}, Lswipe/LSHook;->setFloat([Ljava/lang/Object;IF)V

    .line 1543
    return-void
.end method

.method private static cornerRadius4([Ljava/lang/Object;I)V
    .locals 3

    .line 1520
    invoke-static {}, Lswipe/LSHook;->cornerRadius()F

    move-result v0

    .line 1521
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1522
    return-void

    .line 1524
    :cond_0
    move v1, p1

    :goto_0
    add-int/lit8 v2, p1, 0x4

    if-ge v1, v2, :cond_1

    .line 1525
    invoke-static {p0, v1, v0}, Lswipe/LSHook;->setFloat([Ljava/lang/Object;IF)V

    .line 1524
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1527
    :cond_1
    return-void
.end method

.method private static cornerRadiusFill1([Ljava/lang/Object;)V
    .locals 5

    .line 1580
    invoke-static {}, Lswipe/LSHook;->cornerRadius()F

    move-result v0

    .line 1581
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1582
    return-void

    .line 1584
    :cond_0
    const/4 v1, 0x6

    invoke-static {p0, v1}, Lswipe/LSHook;->argFloat([Ljava/lang/Object;I)F

    move-result v2

    .line 1585
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x7

    aget-object v4, p0, v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1586
    invoke-static {p0, v1, v0}, Lswipe/LSHook;->setFloat([Ljava/lang/Object;IF)V

    .line 1587
    return-void

    .line 1590
    :cond_1
    cmpl-float v3, v2, v0

    if-gez v3, :cond_2

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1591
    :cond_2
    invoke-static {p0, v1, v0}, Lswipe/LSHook;->setFloat([Ljava/lang/Object;IF)V

    .line 1593
    :cond_3
    return-void
.end method

.method private static cornerRadiusFill4([Ljava/lang/Object;)V
    .locals 4

    .line 1550
    invoke-static {}, Lswipe/LSHook;->cornerRadius()F

    move-result v0

    .line 1551
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1552
    return-void

    .line 1554
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v2, 0xa

    aget-object v2, p0, v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1555
    const/4 v2, 0x6

    :goto_0
    const/16 v3, 0x9

    if-gt v2, v3, :cond_2

    .line 1557
    if-eqz v1, :cond_1

    invoke-static {p0, v2}, Lswipe/LSHook;->argFloat([Ljava/lang/Object;I)F

    move-result v3

    cmpg-float v3, v3, v0

    if-gez v3, :cond_1

    .line 1558
    goto :goto_1

    .line 1560
    :cond_1
    invoke-static {p0, v2, v0}, Lswipe/LSHook;->setFloat([Ljava/lang/Object;IF)V

    .line 1555
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1562
    :cond_2
    return-void
.end method

.method private defaultValue()Ljava/lang/Object;
    .locals 4

    .line 220
    iget-object v0, p0, Lswipe/LSHook;->returnType:Ljava/lang/Class;

    .line 221
    const/4 v1, 0x0

    if-eqz v0, :cond_9

    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_1

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0

    .line 223
    :cond_1
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 224
    :cond_2
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_3

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 225
    :cond_3
    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_4

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    .line 226
    :cond_4
    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_5

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    .line 227
    :cond_5
    sget-object v2, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_6

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    return-object v0

    .line 228
    :cond_6
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_7

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 229
    :cond_7
    sget-object v2, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_8

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    return-object v0

    .line 230
    :cond_8
    return-object v1

    .line 221
    :cond_9
    :goto_0
    return-object v1
.end method

.method private static describeArgs([Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    .line 201
    if-nez p0, :cond_0

    .line 202
    const-string p0, ""

    return-object p0

    .line 204
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 205
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_3

    .line 206
    if-lez v1, :cond_1

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 208
    aget-object v2, p0, v1

    if-nez v2, :cond_2

    const-string v2, "null"

    goto :goto_1

    :cond_2
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 210
    :cond_3
    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static detachVideoSync(Landroid/view/View;)V
    .locals 1

    .line 7281
    sget-object v0, Lswipe/LSHook;->WALLPAPER_VIDEO_LISTENERS:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View$OnLayoutChangeListener;

    .line 7282
    if-eqz v0, :cond_0

    .line 7283
    invoke-virtual {p0, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 7285
    :cond_0
    return-void
.end method

.method private static detachWordSegPanel()V
    .locals 3

    .line 5060
    const-string v0, "w8.l#b"

    invoke-static {v0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 5061
    instance-of v1, v0, Landroid/view/View;

    if-nez v1, :cond_0

    .line 5062
    return-void

    .line 5064
    :cond_0
    check-cast v0, Landroid/view/View;

    .line 5065
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 5066
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_1

    .line 5067
    return-void

    .line 5070
    :cond_1
    :try_start_0
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5073
    goto :goto_0

    .line 5071
    :catchall_0
    move-exception v0

    .line 5072
    const-string v1, "LSHook"

    const-string v2, "[word_seg.close] removeView \u5931\u8d25"

    invoke-static {v1, v2, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5074
    :goto_0
    return-void
.end method

.method private static doCandidateEndingClose(Ljava/lang/Object;)V
    .locals 5

    .line 2763
    const-string v0, "LSHook"

    :try_start_0
    const-string v1, "com.bytedance.common_biz.tool_bar.view.views.CandidateListView#a"

    .line 2764
    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getAdapter"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    .line 2763
    invoke-static {v1, v2, v4}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2765
    if-eqz v1, :cond_0

    .line 2766
    const-string v2, "com.bytedance.common_biz.tool_bar.view.views.CandidateListView$f#a"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2776
    :cond_0
    const-string v1, "H"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lswipe/LSHook;->setAppField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2778
    const-string v1, "com.bytedance.common_biz.tool_bar.view.views.CandidateListView#h"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2779
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 2780
    check-cast p0, Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2782
    :cond_1
    const-string p0, "[ending_close] \u6e05\u6389\u5f53\u524d\u5019\u9009\u5feb\u7167 + \u9690\u85cf\u7ed3\u675f\u7bad\u5934"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2785
    goto :goto_0

    .line 2783
    :catchall_0
    move-exception p0

    .line 2784
    const-string v1, "[ending_close] \u5931\u8d25"

    invoke-static {v0, v1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2786
    :goto_0
    return-void
.end method

.method private static doHook(Ljava/lang/Object;Lswipe/LSHook;Ljava/lang/reflect/Method;)Ljava/lang/Object;
    .locals 2
    check-cast p0, Ljava/lang/reflect/Member;
    invoke-static {p0, p1}, Lwork/doubao/gesture/runtime/Bridge;->install(Ljava/lang/reflect/Member;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method private static doIsHooked(Ljava/lang/reflect/Method;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method

.method private static doUnhook(Ljava/lang/reflect/Method;)Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method

.method private static drawSwipeLabel(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1417
    sget-object v0, Lswipe/LSHook;->M_DRAW_SWIPE_LABEL:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 1419
    :try_start_0
    sget-object v0, Lswipe/LSHook;->M_DRAW_SWIPE_LABEL:Ljava/lang/reflect/Method;

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1422
    goto :goto_0

    .line 1420
    :catchall_0
    move-exception p0

    .line 1421
    const-string p1, "LSHook"

    const-string p2, "drawSwipeLabel \u5931\u8d25"

    invoke-static {p1, p2, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1423
    :goto_0
    return-void

    .line 1425
    :cond_0
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Class;

    .line 1426
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-class v2, Landroid/graphics/Rect;

    aput-object v2, v0, v1

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 1425
    const-string p1, "swipe.ThemeManager"

    const-string p2, "drawSwipeLabel"

    invoke-static {p1, p2, v0, p0}, Lswipe/LSHook;->callAppStaticT(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1427
    return-void
.end method

.method private static findAssignable(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;Z)Ljava/lang/reflect/Method;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            "Z)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 390
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    array-length v3, v1

    .line 391
    :goto_0
    move-object/from16 v4, p0

    :goto_1
    const/4 v5, 0x0

    if-eqz v4, :cond_d

    .line 392
    nop

    .line 393
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v6

    array-length v7, v6

    move v8, v2

    move-object v9, v5

    :goto_2
    if-ge v8, v7, :cond_9

    aget-object v10, v6, v8

    .line 394
    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    goto/16 :goto_5

    .line 395
    :cond_1
    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v11

    .line 396
    array-length v12, v11

    if-eq v12, v3, :cond_2

    goto/16 :goto_5

    .line 397
    :cond_2
    nop

    .line 398
    const/4 v12, 0x1

    move v13, v2

    move v14, v12

    :goto_3
    if-ge v13, v3, :cond_6

    if-eqz v14, :cond_6

    .line 399
    aget-object v14, v1, v13

    .line 400
    if-nez v14, :cond_3

    .line 401
    aget-object v14, v11, v13

    invoke-virtual {v14}, Ljava/lang/Class;->isPrimitive()Z

    move-result v14

    xor-int/2addr v14, v12

    goto :goto_4

    .line 402
    :cond_3
    aget-object v15, v11, v13

    invoke-virtual {v15}, Ljava/lang/Class;->isPrimitive()Z

    move-result v15

    if-eqz v15, :cond_5

    .line 403
    aget-object v15, v11, v13

    invoke-static {v15}, Lswipe/LSHook;->box(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    if-ne v15, v14, :cond_4

    move v14, v12

    goto :goto_4

    :cond_4
    move v14, v2

    goto :goto_4

    .line 405
    :cond_5
    aget-object v15, v11, v13

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v15, v14}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v14

    .line 398
    :goto_4
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 408
    :cond_6
    if-nez v14, :cond_7

    goto :goto_5

    .line 409
    :cond_7
    if-eqz v9, :cond_8

    .line 410
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65b9\u6cd5 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u6709\u591a\u4e2a\u91cd\u8f7d\u90fd\u80fd\u63a5\u4f4f\u5b9e\u53c2\uff0c\u4e0d\u731c\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 411
    invoke-static {v1}, Lswipe/LSHook;->describeArgs([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 410
    const-string v1, "LSHook"

    invoke-static {v1, v0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    return-object v5

    .line 414
    :cond_8
    move-object v9, v10

    .line 393
    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_2

    .line 416
    :cond_9
    if-nez v9, :cond_c

    if-nez p3, :cond_a

    goto :goto_6

    .line 391
    :cond_a
    if-eqz p3, :cond_b

    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto/16 :goto_1

    :cond_b
    move-object v4, v5

    goto/16 :goto_1

    .line 416
    :cond_c
    :goto_6
    return-object v9

    .line 418
    :cond_d
    return-object v5
.end method

.method private static findInstance(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 503
    const/4 v0, 0x0

    if-nez p2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    array-length v1, p2

    .line 504
    :goto_0
    new-array v2, v1, [Ljava/lang/Class;

    .line 505
    new-array v3, v1, [Ljava/lang/Class;

    .line 506
    nop

    :goto_1
    if-ge v0, v1, :cond_2

    .line 507
    aget-object v4, p2, v0

    if-nez v4, :cond_1

    const-class v4, Ljava/lang/Object;

    goto :goto_2

    :cond_1
    aget-object v4, p2, v0

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 508
    :goto_2
    aput-object v4, v2, v0

    .line 509
    invoke-static {v4}, Lswipe/LSHook;->unbox(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v3, v0

    .line 506
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 511
    :cond_2
    move-object v0, p0

    :goto_3
    if-eqz v0, :cond_5

    .line 512
    invoke-static {v0, p1, v2}, Lswipe/LSHook;->tryDeclared(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 513
    if-nez v1, :cond_3

    invoke-static {v0, p1, v3}, Lswipe/LSHook;->tryDeclared(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 514
    :cond_3
    if-eqz v1, :cond_4

    return-object v1

    .line 511
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_3

    .line 516
    :cond_5
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lswipe/LSHook;->findAssignable(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;Z)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method private static findStatic(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 328
    const/4 v0, 0x0

    if-nez p2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    array-length v1, p2

    .line 329
    :goto_0
    new-array v2, v1, [Ljava/lang/Class;

    .line 330
    new-array v3, v1, [Ljava/lang/Class;

    .line 331
    move v4, v0

    :goto_1
    if-ge v4, v1, :cond_2

    .line 332
    aget-object v5, p2, v4

    if-nez v5, :cond_1

    const-class v5, Ljava/lang/Object;

    goto :goto_2

    :cond_1
    aget-object v5, p2, v4

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 333
    :goto_2
    aput-object v5, v2, v4

    .line 334
    invoke-static {v5}, Lswipe/LSHook;->unbox(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v3, v4

    .line 331
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 336
    :cond_2
    invoke-static {p0, p1, v2}, Lswipe/LSHook;->tryDeclared(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 337
    if-nez v1, :cond_3

    invoke-static {p0, p1, v3}, Lswipe/LSHook;->tryDeclared(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 338
    :cond_3
    if-nez v1, :cond_4

    invoke-static {p0, p1, p2, v0}, Lswipe/LSHook;->findAssignable(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;Z)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 339
    :cond_4
    return-object v1
.end method

.method private static firstTimeFor(Ljava/lang/String;)Z
    .locals 1

    .line 2927
    sget-object v0, Lswipe/LSHook;->CONFIG_LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static firstViewFieldOf(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 6497
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 6498
    return-object v0

    .line 6500
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 6501
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 6502
    goto :goto_1

    .line 6505
    :cond_1
    const/4 v5, 0x1

    :try_start_0
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 6506
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 6507
    instance-of v5, v4, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_2

    .line 6508
    return-object v4

    .line 6512
    :cond_2
    goto :goto_1

    .line 6510
    :catchall_0
    move-exception v4

    .line 6500
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6514
    :cond_3
    return-object v0
.end method

.method public static getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 6

    .line 524
    const-string v0, "LSHook"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 525
    return-object v1

    .line 527
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 529
    :try_start_0
    sget-object v3, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    .line 530
    if-nez v3, :cond_3

    .line 531
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    if-eqz v4, :cond_1

    .line 533
    :try_start_1
    invoke-virtual {v4, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 534
    goto :goto_1

    .line 535
    :catch_0
    move-exception v5

    .line 531
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto :goto_0

    .line 539
    :cond_1
    :goto_1
    if-nez v3, :cond_2

    .line 540
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u627e\u4e0d\u5230\u5b57\u6bb5 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    return-object v1

    .line 543
    :cond_2
    const/4 p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 544
    sget-object p1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 546
    :cond_3
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p0

    .line 547
    :catchall_0
    move-exception p0

    .line 548
    sget-object p1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bfb\u5b57\u6bb5 "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " \u5931\u8d25"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 550
    return-object v1
.end method

.method public static getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 667
    invoke-static {p0}, Lswipe/LSHook;->memberName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 668
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1, p0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(static)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 456
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    .line 457
    if-nez v2, :cond_0

    .line 458
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 459
    const/4 p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 460
    sget-object p0, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p0, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    :cond_0
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 463
    :catchall_0
    move-exception p0

    .line 464
    sget-object p1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u9759\u6001\u5b57\u6bb5 "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u5931\u8d25"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LSHook"

    invoke-static {v0, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 466
    return-object v1
.end method

.method public static getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 629
    if-eqz p0, :cond_1

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 633
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 634
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 630
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5b57\u6bb5\u9776\u70b9\u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    const/4 p0, 0x0

    return-object p0
.end method

.method private static gradientColorOf(Landroid/graphics/drawable/LayerDrawable;I)I
    .locals 0

    .line 6600
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 6601
    instance-of p1, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p1, :cond_0

    .line 6602
    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 6603
    invoke-virtual {p0}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object p0

    .line 6604
    if-eqz p0, :cond_0

    .line 6605
    invoke-virtual {p0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 6609
    :cond_0
    goto :goto_0

    .line 6608
    :catchall_0
    move-exception p0

    .line 6610
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static gradientRadiusOf(Landroid/graphics/drawable/LayerDrawable;I)F
    .locals 3

    .line 6616
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 6617
    instance-of p1, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p1, :cond_1

    .line 6618
    move-object p1, p0

    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    .line 6619
    invoke-virtual {p1}, Landroid/graphics/drawable/GradientDrawable;->getCornerRadii()[F

    move-result-object p1

    .line 6620
    if-eqz p1, :cond_0

    array-length v1, p1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget v2, p1, v1

    cmpl-float v2, v2, v0

    if-lez v2, :cond_0

    .line 6621
    aget p0, p1, v1

    return p0

    .line 6623
    :cond_0
    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/GradientDrawable;->getCornerRadius()F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6624
    cmpl-float p1, p0, v0

    if-lez p1, :cond_1

    .line 6625
    return p0

    .line 6629
    :cond_1
    goto :goto_0

    .line 6628
    :catchall_0
    move-exception p0

    .line 6630
    :goto_0
    return v0
.end method

.method private static handwriteHeightEqual()Z
    .locals 3

    .line 7385
    const-string v0, "handwrite_height_equal"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "swipe.SwipeManager"

    const-string v2, "getConfigValue"

    invoke-static {v1, v2, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static hasCustomLogo()Z
    .locals 3

    .line 3032
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lswipe/SwipeManager;->getLogoFilePath()Ljava/lang/String;

    move-result-object v1

    .line 3033
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 3034
    :catchall_0
    move-exception v1

    .line 3035
    return v0
.end method

.method private static hideIdleViewForLookup(Ljava/lang/Object;)V
    .locals 2

    .line 2653
    if-nez p0, :cond_0

    .line 2654
    return-void

    .line 2656
    :cond_0
    const-string v0, "b9.i#j"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2657
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_4

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 2660
    :cond_1
    const-string v0, "b9.i#i"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2661
    instance-of v0, p0, Landroid/util/SparseArray;

    if-nez v0, :cond_2

    .line 2662
    return-void

    .line 2664
    :cond_2
    check-cast p0, Landroid/util/SparseArray;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    .line 2665
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_3

    .line 2666
    check-cast p0, Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2668
    :cond_3
    return-void

    .line 2658
    :cond_4
    :goto_0
    return-void
.end method

.method private static hideSelectButtons(Landroid/view/View;)V
    .locals 1

    .line 4521
    const v0, 0x7f0a01a9

    invoke-static {p0, v0}, Lswipe/LSHook;->pressSelectHidden(Landroid/view/View;I)V

    .line 4522
    return-void
.end method

.method private static hideView(Ljava/lang/Object;)V
    .locals 1

    .line 5021
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 5022
    check-cast p0, Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 5024
    :cond_0
    return-void
.end method

.method private static initHotReflection()V
    .locals 8

    .line 1372
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "swipe.JellyHelper"

    const-string v7, "onDrawStart"

    invoke-static {v2, v7, v1}, Lswipe/LSHook;->resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lswipe/LSHook;->M_JELLY_ON_DRAW_START:Ljava/lang/reflect/Method;

    .line 1374
    new-array v1, v4, [Ljava/lang/Class;

    const-class v7, Landroid/graphics/Rect;

    aput-object v7, v1, v3

    const-string v7, "onDrawStartRect"

    invoke-static {v2, v7, v1}, Lswipe/LSHook;->resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lswipe/LSHook;->M_JELLY_ON_DRAW_START_RECT:Ljava/lang/reflect/Method;

    .line 1376
    new-array v1, v4, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v1, v3

    const-string v7, "onDrawEnd"

    invoke-static {v2, v7, v1}, Lswipe/LSHook;->resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lswipe/LSHook;->M_JELLY_ON_DRAW_END:Ljava/lang/reflect/Method;

    .line 1377
    new-array v1, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v1, v3

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v1, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v1, v5

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v1, v6

    const-string v7, "shouldSkipClip"

    invoke-static {v2, v7, v1}, Lswipe/LSHook;->resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lswipe/LSHook;->M_JELLY_SHOULD_SKIP_CLIP:Ljava/lang/reflect/Method;

    .line 1379
    new-array v1, v4, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v1, v3

    const-string v2, "swipe.SwipeManager"

    const-string v7, "getConfigValue"

    invoke-static {v2, v7, v1}, Lswipe/LSHook;->resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lswipe/LSHook;->M_GET_CONFIG_VALUE:Ljava/lang/reflect/Method;

    .line 1386
    :try_start_0
    const-string v1, "com.bytedance.android.input.keyboard.KeyboardView"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1390
    nop

    .line 1391
    new-array v0, v0, [Ljava/lang/Class;

    aput-object v1, v0, v3

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v4

    const-class v2, Landroid/graphics/Rect;

    aput-object v2, v0, v5

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v6

    const-string v2, "swipe.ThemeManager"

    const-string v7, "prepareSwipeSymbol"

    invoke-static {v2, v7, v0}, Lswipe/LSHook;->resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lswipe/LSHook;->M_PREPARE_SWIPE_SYMBOL:Ljava/lang/reflect/Method;

    .line 1393
    new-array v0, v6, [Ljava/lang/Class;

    aput-object v1, v0, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v4

    const-class v1, Landroid/graphics/Rect;

    aput-object v1, v0, v5

    const-string v1, "drawSwipeLabel"

    invoke-static {v2, v1, v0}, Lswipe/LSHook;->resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lswipe/LSHook;->M_DRAW_SWIPE_LABEL:Ljava/lang/reflect/Method;

    .line 1395
    return-void

    .line 1387
    :catchall_0
    move-exception v0

    .line 1388
    const-string v1, "LSHook"

    const-string v2, "\u627e\u4e0d\u5230 KeyboardView \u7c7b com.bytedance.android.input.keyboard.KeyboardView"

    invoke-static {v1, v2, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1389
    return-void
.end method

.method public static install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;)Lswipe/LSHook;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Lswipe/LSHook;"
        }
    .end annotation

    .line 794
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object p0

    return-object p0
.end method

.method public static install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Action;)Lswipe/LSHook;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Lswipe/LSHook$Action;",
            ")",
            "Lswipe/LSHook;"
        }
    .end annotation

    .line 799
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object p0

    return-object p0
.end method

.method public static install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Lswipe/LSHook$Before;",
            "Lswipe/LSHook$Action;",
            ")",
            "Lswipe/LSHook;"
        }
    .end annotation

    .line 812
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    const-string v5, "."

    invoke-static {v0}, Lswipe/LSHook;->skipListContains(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x0

    const-string v8, "LSHook"

    const/4 v9, 0x1

    if-eqz v6, :cond_0

    .line 813
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6309\u8df3\u8fc7\u6e05\u5355\u8df3\u8fc7: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 814
    sget v0, Lswipe/LSHook;->skippedCount:I

    add-int/2addr v0, v9

    sput v0, Lswipe/LSHook;->skippedCount:I

    .line 815
    return-object v7

    .line 818
    :cond_0
    :try_start_0
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 819
    const/4 v10, 0x0

    if-nez p2, :cond_1

    new-array v11, v10, [Ljava/lang/Class;

    goto :goto_0

    :cond_1
    move-object/from16 v11, p2

    .line 824
    :goto_0
    const-string v12, "<init>"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 826
    if-eqz v12, :cond_2

    .line 827
    invoke-virtual {v6, v11}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v13

    goto :goto_1

    .line 828
    :cond_2
    array-length v13, v11

    if-nez v13, :cond_3

    .line 829
    new-array v13, v10, [Ljava/lang/Class;

    invoke-virtual {v6, v2, v13}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    goto :goto_1

    .line 831
    :cond_3
    invoke-virtual {v6, v2, v11}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    .line 833
    :goto_1
    const-class v14, Lswipe/LSHook;

    const-string v15, "onCall"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v7

    :try_start_1
    new-array v7, v9, [Ljava/lang/Class;

    const-class v17, [Ljava/lang/Object;

    aput-object v17, v7, v10

    invoke-virtual {v14, v15, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 834
    new-instance v14, Lswipe/LSHook;

    invoke-direct {v14, v0}, Lswipe/LSHook;-><init>(Ljava/lang/String;)V

    .line 835
    iput-object v3, v14, Lswipe/LSHook;->before:Lswipe/LSHook$Before;

    .line 836
    iput-object v4, v14, Lswipe/LSHook;->after:Lswipe/LSHook$Action;

    .line 838
    invoke-interface {v13}, Ljava/lang/reflect/Member;->getModifiers()I

    move-result v15

    invoke-static {v15}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v15

    iput-boolean v15, v14, Lswipe/LSHook;->targetStatic:Z

    .line 840
    if-eqz v12, :cond_4

    sget-object v15, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    goto :goto_2

    :cond_4
    move-object v15, v13

    check-cast v15, Ljava/lang/reflect/Method;

    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v15

    :goto_2
    iput-object v15, v14, Lswipe/LSHook;->returnType:Ljava/lang/Class;

    .line 841
    invoke-interface {v13}, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v15

    iput-object v15, v14, Lswipe/LSHook;->declaringClass:Ljava/lang/Class;

    .line 842
    array-length v11, v11

    iget-boolean v15, v14, Lswipe/LSHook;->targetStatic:Z

    if-eqz v15, :cond_5

    move v15, v10

    goto :goto_3

    :cond_5
    move v15, v9

    :goto_3
    add-int/2addr v11, v15

    iput v11, v14, Lswipe/LSHook;->expectedArity:I

    .line 843
    invoke-static {v13, v14, v7}, Lswipe/LSHook;->doHook(Ljava/lang/Object;Lswipe/LSHook;Ljava/lang/reflect/Method;)Ljava/lang/Object;

    move-result-object v7

    .line 844
    if-nez v7, :cond_6

    .line 845
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doHook \u8fd4\u56de null\uff08hook \u672a\u88c5\u4e0a\uff09: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    sget v0, Lswipe/LSHook;->failedCount:I

    add-int/2addr v0, v9

    sput v0, Lswipe/LSHook;->failedCount:I

    .line 847
    return-object v16

    .line 849
    :cond_6
    check-cast v7, Ljava/lang/reflect/Method;

    iput-object v7, v14, Lswipe/LSHook;->backup:Ljava/lang/reflect/Method;

    .line 850
    sget v7, Lswipe/LSHook;->installedCount:I

    add-int/2addr v7, v9

    sput v7, Lswipe/LSHook;->installedCount:I

    .line 853
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u5df2 hook["

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget v11, Lswipe/LSHook;->installedCount:I

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "]: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " -> "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 854
    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 855
    if-eqz v12, :cond_7

    const-string v6, "(\u6784\u9020\u51fd\u6570)"

    goto :goto_4

    :cond_7
    const-string v6, ""

    :goto_4
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "  before="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v3, :cond_8

    move v3, v9

    goto :goto_5

    :cond_8
    move v3, v10

    :goto_5
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " after="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v4, :cond_9

    move v10, v9

    :cond_9
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 853
    invoke-static {v8, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 857
    sget-boolean v0, Lswipe/LSHook;->VERBOSE:Z

    if-eqz v0, :cond_a

    .line 858
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    targetStatic="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, v14, Lswipe/LSHook;->targetStatic:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " arity="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v14, Lswipe/LSHook;->expectedArity:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " backup="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v14, Lswipe/LSHook;->backup:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 862
    :cond_a
    return-object v14

    .line 863
    :catchall_0
    move-exception v0

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object/from16 v16, v7

    .line 864
    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "install \u5f02\u5e38: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 865
    sget v0, Lswipe/LSHook;->failedCount:I

    add-int/2addr v0, v9

    sput v0, Lswipe/LSHook;->failedCount:I

    .line 866
    return-object v16
.end method

.method private static installAboutFragmentSwipeEntryHook()V
    .locals 7

    .line 3720
    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/view/LayoutInflater;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-class v1, Landroid/view/ViewGroup;

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-class v1, Landroid/os/Bundle;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$64;

    invoke-direct {v6}, Lswipe/LSHook$64;-><init>()V

    const-string v1, "com.bytedance.android.input.fragment.settings.AboutFragment"

    const-string v2, "onCreateView"

    const-string v4, "about_fragment.swipe_entry"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3752
    return-void
.end method

.method public static installAiVoicePolishHook()Lswipe/LSHook;
    .locals 5

    .line 989
    sget-object v0, Lswipe/Resolved;->AI_VOICE_POLISH_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$115;

    invoke-direct {v1}, Lswipe/LSHook$115;-><init>()V

    const/4 v2, 0x0

    const-string v3, "settings.ai_voice_polish"

    const-string v4, "d5.r#i"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object v0

    return-object v0
.end method

.method public static installAll(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1184
    invoke-static {}, Lswipe/LSHook;->initHotReflection()V

    .line 1185
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    sput-object p0, Lswipe/LSHook;->skipFromProp:Ljava/lang/String;

    .line 1188
    const/4 p0, 0x0

    sput-object p0, Lswipe/LSHook;->SKIP:Ljava/util/Set;

    .line 1189
    invoke-static {p1}, Lswipe/LSHook;->parseTargetOverrides(Ljava/lang/String;)V

    .line 1191
    invoke-static {}, Lswipe/LSHook;->installBlurHook()Lswipe/LSHook;

    .line 1192
    invoke-static {}, Lswipe/LSHook;->installBackspaceHook()Lswipe/LSHook;

    .line 1193
    invoke-static {}, Lswipe/LSHook;->installDeleteSurroundingHook()Lswipe/LSHook;

    .line 1194
    invoke-static {}, Lswipe/LSHook;->installAiVoicePolishHook()Lswipe/LSHook;

    .line 1196
    invoke-static {}, Lswipe/LSHook;->installKeyboardViewHooks()V

    .line 1198
    invoke-static {}, Lswipe/LSHook;->installMiscHooks()V

    .line 1200
    invoke-static {}, Lswipe/LSHook;->installRemainingHooks()V

    .line 1202
    invoke-static {}, Lswipe/LSHook;->installCandidateEndingClickHooks()V

    .line 1203
    invoke-static {}, Lswipe/LSHook;->installCandidateIdleSwitchWindowHook()V

    .line 1204
    invoke-static {}, Lswipe/LSHook;->installCandidateIdleMainMenuHook()V

    .line 1206
    invoke-static {}, Lswipe/LSHook;->installCandidateItemBackgroundHooks()V

    .line 1207
    invoke-static {}, Lswipe/LSHook;->installCandidateItemTextColorHook()V

    .line 1209
    invoke-static {}, Lswipe/LSHook;->installMoreCandidateClearBgHook()V

    .line 1210
    invoke-static {}, Lswipe/LSHook;->installMoreCandidateTabSelectedHook()V

    .line 1211
    invoke-static {}, Lswipe/LSHook;->installPinyin9SplitClearBgHook()V

    .line 1212
    invoke-static {}, Lswipe/LSHook;->installPopupCustomToolbarBlurHook()V

    .line 1213
    invoke-static {}, Lswipe/LSHook;->installWordSegmentationBlurHook()V

    .line 1215
    invoke-static {}, Lswipe/LSHook;->installImeOnKeyDownHook()V

    .line 1216
    invoke-static {}, Lswipe/LSHook;->installInputViewHideTopBorderHook()V

    .line 1223
    invoke-static {}, Lswipe/LSHook;->installInputViewRootAttachBgHook()V

    .line 1224
    invoke-static {}, Lswipe/LSHook;->installEmojiLayoutRefreshBgHook()V

    .line 1225
    invoke-static {}, Lswipe/LSHook;->installWordSegTruncateHook()V

    .line 1227
    invoke-static {}, Lswipe/LSHook;->installCreateTypeFaceHook()V

    .line 1228
    invoke-static {}, Lswipe/LSHook;->installHandwriteTextKeyFontHook()V

    .line 1229
    invoke-static {}, Lswipe/LSHook;->installEmojiToolbarIconsHook()V

    .line 1230
    invoke-static {}, Lswipe/LSHook;->installEmojiSendButtonHook()V

    .line 1231
    invoke-static {}, Lswipe/LSHook;->installCommonPhraseItemClickHook()V

    .line 1232
    invoke-static {}, Lswipe/LSHook;->installClipboardItemTruncateHook()V

    .line 1233
    invoke-static {}, Lswipe/LSHook;->installClipboardLongTextFixHook()V

    .line 1234
    invoke-static {}, Lswipe/LSHook;->installRemoteClipboardToHistoryHook()V

    .line 1235
    invoke-static {}, Lswipe/LSHook;->installCcpcToolbarInitHook()V

    .line 1237
    invoke-static {}, Lswipe/LSHook;->installHandwritingLookupClearBgHook()V

    .line 1238
    invoke-static {}, Lswipe/LSHook;->installToolboxBackClickHook()V

    .line 1240
    invoke-static {}, Lswipe/LSHook;->installImeNavBarTransparencyHook()V

    .line 1241
    invoke-static {}, Lswipe/LSHook;->installImeOnConfigurationChangedHook()V

    .line 1242
    invoke-static {}, Lswipe/LSHook;->installImeOnStartInputViewTailHook()V

    .line 1243
    invoke-static {}, Lswipe/LSHook;->installIvrToolboxItemHook()V

    .line 1245
    invoke-static {}, Lswipe/LSHook;->installIvrRefreshImageBgHook()V

    .line 1246
    invoke-static {}, Lswipe/LSHook;->installIvrToolboxShowHideHook()V

    .line 1247
    invoke-static {}, Lswipe/LSHook;->installImeOnViewClickedFixStaleHook()V

    .line 1249
    invoke-static {}, Lswipe/LSHook;->installImeOnConfigureWindowHook()V

    .line 1251
    invoke-static {}, Lswipe/LSHook;->installWordSegEnterHook()V

    .line 1252
    invoke-static {}, Lswipe/LSHook;->installWordSegCloseHook()V

    .line 1254
    invoke-static {}, Lswipe/LSHook;->installIvrAsrLongPressHook()V

    .line 1256
    invoke-static {}, Lswipe/LSHook;->installTcbWordSegClickHook()V

    .line 1258
    invoke-static {}, Lswipe/LSHook;->installIvrEmojiShowHook()V

    .line 1260
    invoke-static {}, Lswipe/LSHook;->installSegmentedBarSelectedBgHook()V

    .line 1262
    invoke-static {}, Lswipe/LSHook;->installIvrSetImageBgHook()V

    .line 1264
    invoke-static {}, Lswipe/LSHook;->installSuperAssociationBlurHook()V

    .line 1266
    invoke-static {}, Lswipe/LSHook;->installWHeightHooks()V

    .line 1268
    invoke-static {}, Lswipe/LSHook;->installSmartOrganizeVoiceHooks()V

    .line 1276
    invoke-static {}, Lswipe/LSHook;->installBaseKeyComponentColorHooks()V

    .line 1277
    invoke-static {}, Lswipe/LSHook;->installBaseKey3DHook()V

    .line 1278
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "==== \u5b89\u88c5\u6c47\u603b\uff1a\u6210\u529f "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lswipe/LSHook;->installedCount:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " / \u6309\u6e05\u5355\u8df3\u8fc7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lswipe/LSHook;->skippedCount:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " / \u5931\u8d25 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lswipe/LSHook;->failedCount:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ===="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1280
    return-void
.end method

.method public static installBackspaceHook()Lswipe/LSHook;
    .locals 6

    .line 938
    new-instance v4, Lswipe/LSHook$99;

    invoke-direct {v4}, Lswipe/LSHook$99;-><init>()V

    const/4 v5, 0x0

    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v1, "backspaceClickEvent"

    const/4 v2, 0x0

    const-string v3, "KeyboardJni.backspaceClickEvent"

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object v0

    return-object v0
.end method

.method private static installBaseKey3DHook()V
    .locals 5

    .line 6518
    sget-object v0, Lswipe/Resolved;->BASEKEY_APPLY_BG_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$13;

    invoke-direct {v1}, Lswipe/LSHook$13;-><init>()V

    const-string v2, "basekey.apply_bg"

    const-string v3, "com.bytedance.android.input.keyboard.ClipboardHistory.j#run"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6536
    return-void
.end method

.method private static installBaseKeyComponentColorHooks()V
    .locals 5

    .line 6446
    sget-object v0, Lswipe/Resolved;->BASEKEY_KEY_BG_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$14;

    invoke-direct {v1}, Lswipe/LSHook$14;-><init>()V

    new-instance v2, Lswipe/LSHook$15;

    invoke-direct {v2}, Lswipe/LSHook$15;-><init>()V

    const-string v3, "basekey.key_bg"

    const-string v4, "com.bytedance.android.input.keyboard.component.base.BaseKeyComponent#a"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6472
    return-void
.end method

.method public static installBlurHook()Lswipe/LSHook;
    .locals 7

    .line 917
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/view/inputmethod/EditorInfo;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$38;

    invoke-direct {v6}, Lswipe/LSHook$38;-><init>()V

    const-string v1, "android.inputmethodservice.InputMethodService"

    const-string v2, "onStartInputView"

    const-string v4, "IMS.onStartInputView"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object v0

    return-object v0
.end method

.method public static installByArity(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;
    .locals 10

    .line 3904
    const-string v1, "."

    const-string v2, "LSHook"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 3905
    nop

    .line 3906
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v4, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v5, 0x0

    move-object v6, v3

    :goto_0
    const-string v7, "/"

    if-ge v5, v4, :cond_3

    :try_start_1
    aget-object v8, v0, v5

    .line 3907
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    array-length v9, v9

    if-eq v9, p2, :cond_0

    .line 3908
    goto :goto_1

    .line 3910
    :cond_0
    if-eqz v6, :cond_1

    .line 3911
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "installByArity: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u4e0d\u552f\u4e00\uff0c\u8df3\u8fc7"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3913
    sget p2, Lswipe/LSHook;->failedCount:I

    add-int/lit8 p2, p2, 0x1

    sput p2, Lswipe/LSHook;->failedCount:I

    .line 3914
    return-object v3

    .line 3916
    :cond_1
    move-object v6, v8

    .line 3906
    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 3924
    :catchall_0
    move-exception v0

    move-object p2, v0

    move-object v4, p0

    move-object v5, p1

    goto :goto_3

    .line 3918
    :cond_3
    if-nez v6, :cond_4

    .line 3919
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "installByArity: \u627e\u4e0d\u5230 "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3920
    sget p2, Lswipe/LSHook;->failedCount:I

    add-int/lit8 p2, p2, 0x1

    sput p2, Lswipe/LSHook;->failedCount:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3921
    return-object v3

    .line 3923
    :cond_4
    :try_start_2
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v4, p0

    move-object v5, p1

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    :try_start_3
    invoke-static/range {v4 .. v9}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-object p0

    .line 3924
    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v4, p0

    move-object v5, p1

    :goto_2
    move-object p2, v0

    .line 3925
    :goto_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "installByArity \u5f02\u5e38: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, p2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3926
    sget p0, Lswipe/LSHook;->failedCount:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lswipe/LSHook;->failedCount:I

    .line 3927
    return-object v3
.end method

.method private static installCandBarPreDrawClear(Landroid/view/View;)V
    .locals 3

    .line 3552
    const v0, 0x7f0a058c

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 3553
    if-nez p0, :cond_0

    .line 3554
    return-void

    .line 3556
    :cond_0
    sget-object v0, Lswipe/LSHook;->CAND_BAR_PREDRAW:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 3557
    :try_start_0
    sget-object v1, Lswipe/LSHook;->CAND_BAR_PREDRAW:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3558
    monitor-exit v0

    return-void

    .line 3560
    :cond_1
    sget-object v1, Lswipe/LSHook;->CAND_BAR_PREDRAW:Ljava/util/WeakHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3561
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3563
    new-instance v0, Lswipe/LSHook$20;

    invoke-direct {v0}, Lswipe/LSHook$20;-><init>()V

    invoke-static {p0, v0}, Lswipe/LSHook;->bindPreDraw(Landroid/view/View;Lswipe/LSHook$PreDrawTick;)V

    .line 3573
    return-void

    .line 3561
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static installCandidateEndingClickHooks()V
    .locals 7

    .line 2728
    const-string v0, "nu0.l"

    invoke-static {v0}, Lswipe/LSHook;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2729
    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2730
    const-string v0, "LSHook"

    const-string v2, "[ending_close] \u627e\u4e0d\u5230 ii0.l\uff0c\u8df3\u8fc7"

    invoke-static {v0, v2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2731
    sget v0, Lswipe/LSHook;->failedCount:I

    add-int/2addr v0, v1

    sput v0, Lswipe/LSHook;->failedCount:I

    .line 2732
    return-void

    .line 2734
    :cond_0
    new-array v3, v1, [Ljava/lang/Class;

    const/4 v1, 0x0

    aput-object v0, v3, v1

    new-instance v5, Lswipe/LSHook$17;

    invoke-direct {v5, v0}, Lswipe/LSHook$17;-><init>(Ljava/lang/Class;)V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.common_biz.tool_bar.view.views.CandidateListView"

    const-string v2, "setOnCloseClickListener"

    const-string v4, "candidate_list.ending_close"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2756
    return-void
.end method

.method private static installCandidateIdleMainMenuHook()V
    .locals 5

    .line 2875
    sget-object v0, Lswipe/Resolved;->CAND_IDLE_MAIN_MENU_OPEN_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$111;

    invoke-direct {v1}, Lswipe/LSHook$111;-><init>()V

    const/4 v2, 0x0

    const-string v3, "candidate_idle.main_menu_open"

    const-string v4, "com.bytedance.common_biz.tool_bar.view.views.CandidateIdleView#S"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2914
    return-void
.end method

.method private static installCandidateIdleSwitchWindowHook()V
    .locals 5

    .line 2817
    sget-object v0, Lswipe/Resolved;->CAND_IDLE_SWITCH_WINDOW_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$117;

    invoke-direct {v1}, Lswipe/LSHook$117;-><init>()V

    const-string v2, "candidate_idle.switch_window"

    const-string v3, "q7.a#d"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2848
    return-void
.end method

.method private static installCandidateItemBackgroundHooks()V
    .locals 7

    .line 3108
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/content/Context;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v5, Lswipe/LSHook$12;

    invoke-direct {v5}, Lswipe/LSHook$12;-><init>()V

    const/4 v6, 0x0

    const-string v1, "androidx.core.content.ContextCompat"

    const-string v2, "getDrawable"

    const-string v4, "candidate_item.bg_overrides"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3201
    return-void
.end method

.method private static installCandidateItemTextColorHook()V
    .locals 5

    .line 3220
    sget-object v0, Lswipe/Resolved;->CAND_ITEM_O_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$6;

    invoke-direct {v1}, Lswipe/LSHook$6;-><init>()V

    const-string v2, "candidate_item.text_colors"

    const-string v3, "com.bytedance.common_biz.tool_bar.view.widgets.CandidateItemView#b"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3246
    return-void
.end method

.method private static installCcpcToolbarInitHook()V
    .locals 5

    .line 4419
    sget-object v0, Lswipe/Resolved;->CCPC_TOOLBAR_INIT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$19;

    invoke-direct {v1}, Lswipe/LSHook$19;-><init>()V

    const-string v2, "ccpc.toolbar_init"

    const-string v3, "com.bytedance.android.input.keyboard.clipboardcommonphrase.ClipboardCommonPhraseContainer#e"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4487
    return-void
.end method

.method private static installClipboardItemTruncateHook()V
    .locals 5

    .line 4385
    new-instance v0, Lswipe/LSHook$39;

    invoke-direct {v0}, Lswipe/LSHook$39;-><init>()V

    const-string v1, "clipboard_item.set_data"

    const-string v2, "com.bytedance.android.input.keyboard.ClipboardHistory.ClipboardHistoryItemAdapter$ItemHolder#i"

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v0}, Lswipe/LSHook;->installResolvedByArity(Ljava/lang/String;Ljava/lang/String;ILswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4400
    return-void
.end method

.method private static installClipboardLongTextFixHook()V
    .locals 5

    .line 4235
    new-instance v0, Lswipe/LSHook$118;

    invoke-direct {v0}, Lswipe/LSHook$118;-><init>()V

    const/4 v1, 0x0

    const-string v2, "clip_fix.skip_url_regex"

    const-string v3, "r5.e#h"

    const/4 v4, 0x2

    invoke-static {v2, v3, v4, v0, v1}, Lswipe/LSHook;->installResolvedByArity(Ljava/lang/String;Ljava/lang/String;ILswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4247
    return-void
.end method

.method private static installCommonPhraseItemClickHook()V
    .locals 5

    .line 4194
    sget-object v0, Lswipe/Resolved;->CP_ITEM_CLICK_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$41;

    invoke-direct {v1}, Lswipe/LSHook$41;-><init>()V

    const-string v2, "common_phrase.item_click"

    const-string v3, "com.bytedance.android.input.keyboard.commonphrase.g0#onClick"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4219
    return-void
.end method

.method private static installCreateTypeFaceHook()V
    .locals 7

    .line 3958
    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Ljava/lang/String;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    const/4 v0, 0x2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v5, Lswipe/LSHook$16;

    invoke-direct {v5}, Lswipe/LSHook$16;-><init>()V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v2, "createTypeFace"

    const-string v4, "keyboard_view.system_font"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3985
    return-void
.end method

.method public static installDeleteSurroundingHook()Lswipe/LSHook;
    .locals 5

    .line 964
    sget-object v0, Lswipe/Resolved;->EDITOR_DELETE_SURROUNDING_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$119;

    invoke-direct {v1}, Lswipe/LSHook$119;-><init>()V

    const/4 v2, 0x0

    const-string v3, "editor.deleteSurroundingText"

    const-string v4, "com.bytedance.android.input.editor.InputConnectionWrapper#deleteSurroundingText"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object v0

    return-object v0
.end method

.method private static installEmojiLayoutRefreshBgHook()V
    .locals 5

    .line 3823
    sget-object v0, Lswipe/Resolved;->EMOJI_REFRESH_BG_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$30;

    invoke-direct {v1}, Lswipe/LSHook$30;-><init>()V

    const/4 v2, 0x0

    const-string v3, "emoji.refresh_bg"

    const-string v4, "com.bytedance.android.input.keyboard.emoji.EmojiLayout#l"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3843
    return-void
.end method

.method private static installEmojiSendButtonHook()V
    .locals 5

    .line 4157
    sget-object v0, Lswipe/Resolved;->EMOJI_SEND_ENABLED_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$37;

    invoke-direct {v1}, Lswipe/LSHook$37;-><init>()V

    const-string v2, "emoji.send_enabled"

    const-string v3, "com.bytedance.android.input.keyboard.emoji.EmojiLayout#m"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4171
    return-void
.end method

.method private static installEmojiToolbarIconsHook()V
    .locals 5

    .line 4035
    sget-object v0, Lswipe/Resolved;->EMOJI_TOOLBAR_ICONS_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$114;

    invoke-direct {v1}, Lswipe/LSHook$114;-><init>()V

    const-string v2, "emoji.toolbar_icons"

    const-string v3, "com.bytedance.android.input.keyboard.emoji.EmojiLayout#e"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4061
    return-void
.end method

.method private static installHandwriteTextKeyFontHook()V
    .locals 7

    .line 3997
    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/content/Context;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-class v1, Landroid/util/AttributeSet;

    aput-object v1, v3, v0

    const/4 v0, 0x2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$113;

    invoke-direct {v6}, Lswipe/LSHook$113;-><init>()V

    const-string v1, "com.bytedance.android.input.keyboard.component.base.BaseTextKeyComponent"

    const-string v2, "<init>"

    const-string v4, "handwrite_textkey.font"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4018
    return-void
.end method

.method private static installHandwritingLookupClearBgHook()V
    .locals 7

    .line 4695
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/content/Context;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-class v1, Landroid/util/AttributeSet;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$4;

    invoke-direct {v6}, Lswipe/LSHook$4;-><init>()V

    const-string v1, "com.bytedance.android.input.keyboard.handwriting.HandWritingLookupBoardView"

    const-string v2, "<init>"

    const-string v4, "handwriting_lookup.clear_bg"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4709
    sget-object v0, Lswipe/Resolved;->HW_LOOKUP_CAND_STATE_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$5;

    invoke-direct {v1}, Lswipe/LSHook$5;-><init>()V

    const-string v2, "handwriting_lookup.candidate_state"

    const-string v3, "com.bytedance.android.input.keyboard.handwriting.HandWritingLookupBoardView#k"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4713
    return-void
.end method

.method private static installImeNavBarTransparencyHook()V
    .locals 5

    .line 4861
    sget-object v0, Lswipe/Resolved;->IME_NAV_BAR_COLOR_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$60;

    invoke-direct {v1}, Lswipe/LSHook$60;-><init>()V

    const-string v2, "ime_service.nav_bar_color"

    const-string v3, "com.bytedance.android.doubaoime.ImeService#h"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4870
    return-void
.end method

.method private static installImeOnConfigurationChangedHook()V
    .locals 7

    .line 4885
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/content/res/Configuration;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$108;

    invoke-direct {v6}, Lswipe/LSHook$108;-><init>()V

    const-string v1, "com.bytedance.android.doubaoime.ImeService"

    const-string v2, "onConfigurationChanged"

    const-string v4, "ime.on_config_changed"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4909
    return-void
.end method

.method private static installImeOnConfigureWindowHook()V
    .locals 7

    .line 6696
    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/view/Window;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    const/4 v0, 0x2

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v5, Lswipe/LSHook$36;

    invoke-direct {v5}, Lswipe/LSHook$36;-><init>()V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.android.doubaoime.ImeService"

    const-string v2, "onConfigureWindow"

    const-string v4, "ime.on_configure_window"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6733
    return-void
.end method

.method private static installImeOnKeyDownHook()V
    .locals 7

    .line 3610
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-class v1, Landroid/view/KeyEvent;

    aput-object v1, v3, v0

    new-instance v5, Lswipe/LSHook$105;

    invoke-direct {v5}, Lswipe/LSHook$105;-><init>()V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.android.doubaoime.ImeService"

    const-string v2, "onKeyDown"

    const-string v4, "ime.on_key_down"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3623
    return-void
.end method

.method private static installImeOnStartInputViewTailHook()V
    .locals 7

    .line 4935
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/view/inputmethod/EditorInfo;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$21;

    invoke-direct {v6}, Lswipe/LSHook$21;-><init>()V

    const-string v1, "com.bytedance.android.doubaoime.ImeService"

    const-string v2, "onStartInputView"

    const-string v4, "ime.on_start_input_view_tail"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 5017
    return-void
.end method

.method private static installImeOnViewClickedFixStaleHook()V
    .locals 7

    .line 6317
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v5, Lswipe/LSHook$102;

    invoke-direct {v5}, Lswipe/LSHook$102;-><init>()V

    new-instance v6, Lswipe/LSHook$103;

    invoke-direct {v6}, Lswipe/LSHook$103;-><init>()V

    const-string v1, "com.bytedance.android.doubaoime.ImeService"

    const-string v2, "onViewClicked"

    const-string v4, "ime.on_view_clicked_fix_stale"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6392
    return-void
.end method

.method public static installImeServiceHook()Lswipe/LSHook;
    .locals 4

    .line 1006
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Landroid/view/inputmethod/EditorInfo;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-string v1, "ImeService.onStartInputView"

    const-string v2, "com.bytedance.android.doubaoime.ImeService"

    const-string v3, "onStartInputView"

    invoke-static {v2, v3, v0, v1}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;)Lswipe/LSHook;

    move-result-object v0

    return-object v0
.end method

.method private static installInputViewHideTopBorderHook()V
    .locals 7

    .line 3649
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v5, Lswipe/LSHook$116;

    invoke-direct {v5}, Lswipe/LSHook$116;-><init>()V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.android.input.keyboard.InputView"

    const-string v2, "setTopBorderVisible"

    const-string v4, "input_view.hide_top_border"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3673
    return-void
.end method

.method private static installInputViewRootAttachBgHook()V
    .locals 7

    .line 3786
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$33;

    invoke-direct {v6}, Lswipe/LSHook$33;-><init>()V

    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot"

    const-string v2, "setFloatingInputMode"

    const-string v4, "input_view_root.attach_bg"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3804
    return-void
.end method

.method private static installIvrAsrLongPressHook()V
    .locals 5

    .line 6133
    sget-object v0, Lswipe/Resolved;->IVR_ASR_LONG_PRESS_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$123;

    invoke-direct {v1}, Lswipe/LSHook$123;-><init>()V

    const/4 v2, 0x0

    const-string v3, "ivr.asr_long_press"

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#t0"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6158
    return-void
.end method

.method private static installIvrEmojiShowHook()V
    .locals 5

    .line 6816
    sget-object v0, Lswipe/Resolved;->IVR_EMOJI_SHOW_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$31;

    invoke-direct {v1}, Lswipe/LSHook$31;-><init>()V

    const/4 v2, 0x0

    const-string v3, "ivr.emoji_show"

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#A0"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6844
    return-void
.end method

.method private static installIvrRefreshImageBgHook()V
    .locals 5

    .line 6192
    sget-object v0, Lswipe/Resolved;->IVR_REFRESH_IMAGE_BG_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$0;

    invoke-direct {v1}, Lswipe/LSHook$0;-><init>()V

    const-string v2, "ivr.refresh_image_bg"

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#f"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6219
    return-void
.end method

.method private static installIvrSetImageBgHook()V
    .locals 7

    .line 7042
    const/4 v0, 0x0

    new-array v3, v0, [Ljava/lang/Class;

    new-instance v5, Lswipe/LSHook$94;

    invoke-direct {v5}, Lswipe/LSHook$94;-><init>()V

    new-instance v6, Lswipe/LSHook$95;

    invoke-direct {v6}, Lswipe/LSHook$95;-><init>()V

    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot"

    const-string v2, "setInputViewImageBg"

    const-string v4, "ivr.set_image_bg"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7133
    return-void
.end method

.method private static installIvrToolboxItemHook()V
    .locals 5

    .line 5880
    sget-object v0, Lswipe/Resolved;->IVR_TOOLBOX_ITEM_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$106;

    invoke-direct {v1}, Lswipe/LSHook$106;-><init>()V

    new-instance v2, Lswipe/LSHook$107;

    invoke-direct {v2}, Lswipe/LSHook$107;-><init>()V

    const-string v3, "input_view_root.toolbox_item"

    const-string v4, "com.bytedance.common_biz.tool_box.ToolboxKeyboardView#d"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 5949
    return-void
.end method

.method private static installIvrToolboxShowHideHook()V
    .locals 5

    .line 6233
    sget-object v0, Lswipe/Resolved;->IVR_TOOLBOX_SHOW_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$121;

    invoke-direct {v1}, Lswipe/LSHook$121;-><init>()V

    const-string v2, "ivr.toolbox_show"

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K0"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6293
    return-void
.end method

.method private static installKeyboardViewBubbleCornerHooks()V
    .locals 24

    .line 1755
    const/16 v0, 0xb

    new-array v3, v0, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v1, v3, v7

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v1, v3, v8

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v1, v3, v9

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x3

    aput-object v1, v3, v10

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x4

    aput-object v1, v3, v11

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v12, 0x5

    aput-object v1, v3, v12

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v13, 0x6

    aput-object v1, v3, v13

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v14, 0x7

    aput-object v1, v3, v14

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/16 v15, 0x8

    aput-object v1, v3, v15

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x9

    aput-object v1, v3, v16

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v17, 0xa

    aput-object v1, v3, v17

    new-instance v5, Lswipe/LSHook$34;

    invoke-direct {v5}, Lswipe/LSHook$34;-><init>()V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v2, "drawTouchTipBubble"

    const-string v4, "KV.drawTouchTipBubble"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1764
    const/16 v1, 0xc

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v7

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v8

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v9

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v10

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v11

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v12

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v13

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v14

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v15

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v16

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v17

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    new-instance v22, Lswipe/LSHook$35;

    invoke-direct/range {v22 .. v22}, Lswipe/LSHook$35;-><init>()V

    const/16 v23, 0x0

    const-string v18, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v19, "drawTouchTipBubbleShadow"

    const-string v21, "KV.drawTouchTipBubbleShadow"

    move-object/from16 v20, v1

    invoke-static/range {v18 .. v23}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1771
    return-void
.end method

.method private static installKeyboardViewClipHooks()V
    .locals 27

    .line 1778
    new-instance v4, Lswipe/LSHook$125;

    invoke-direct {v4}, Lswipe/LSHook$125;-><init>()V

    .line 1790
    const/4 v6, 0x4

    new-array v2, v6, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v0, v2, v7

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v0, v2, v8

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v0, v2, v9

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x3

    aput-object v0, v2, v10

    const-string v3, "KV.generateClip/IIII"

    const/4 v5, 0x0

    const-string v0, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v1, "generateClip"

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1794
    const/16 v11, 0x8

    new-array v2, v11, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v2, v7

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v2, v8

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v2, v9

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v2, v10

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v0, v2, v6

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v12, 0x5

    aput-object v0, v2, v12

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v13, 0x6

    aput-object v0, v2, v13

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v14, 0x7

    aput-object v0, v2, v14

    const-string v3, "KV.generateClip/IIIIFFFF"

    const-string v0, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v1, "generateClip"

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1801
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v7

    const-class v1, Landroid/graphics/Typeface;

    aput-object v1, v0, v8

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v10

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v6

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v12

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v13

    const-class v1, Landroid/graphics/Rect;

    aput-object v1, v0, v14

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v11

    new-instance v19, Lswipe/LSHook$126;

    invoke-direct/range {v19 .. v19}, Lswipe/LSHook$126;-><init>()V

    const/16 v20, 0x0

    const-string v15, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v16, "drawText"

    const-string v18, "KV.drawText.private"

    move-object/from16 v17, v0

    invoke-static/range {v15 .. v20}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1822
    new-array v0, v6, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v7

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v8

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v10

    new-instance v25, Lswipe/LSHook$127;

    invoke-direct/range {v25 .. v25}, Lswipe/LSHook$127;-><init>()V

    const/16 v26, 0x0

    const-string v21, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v22, "onSizeChanged"

    const-string v24, "KV.onSizeChanged"

    move-object/from16 v23, v0

    invoke-static/range {v21 .. v26}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1839
    new-array v3, v8, [Ljava/lang/Class;

    const-class v0, Landroid/view/MotionEvent;

    aput-object v0, v3, v7

    new-instance v5, Lswipe/LSHook$128;

    invoke-direct {v5}, Lswipe/LSHook$128;-><init>()V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v2, "onTouchEvent"

    const-string v4, "KV.onTouchEvent.window_move"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1860
    return-void
.end method

.method private static installKeyboardViewDrawHooks()V
    .locals 31

    .line 1632
    const/4 v0, 0x4

    new-array v3, v0, [Ljava/lang/Class;

    const-class v1, Landroid/graphics/Bitmap;

    const/4 v7, 0x0

    aput-object v1, v3, v7

    const-class v1, Landroid/graphics/Rect;

    const/4 v8, 0x1

    aput-object v1, v3, v8

    const-class v1, Landroid/graphics/Rect;

    const/4 v9, 0x2

    aput-object v1, v3, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x3

    aput-object v1, v3, v10

    new-instance v5, Lswipe/LSHook$42;

    invoke-direct {v5}, Lswipe/LSHook$42;-><init>()V

    new-instance v6, Lswipe/LSHook$51;

    invoke-direct {v6}, Lswipe/LSHook$51;-><init>()V

    const-string v1, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v2, "drawImage"

    const-string v4, "KV.drawImage"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1641
    const/16 v1, 0xc

    new-array v13, v1, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v13, v7

    const-class v1, Landroid/graphics/Typeface;

    aput-object v1, v13, v8

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v13, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v13, v10

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v13, v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x5

    aput-object v1, v13, v2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x6

    aput-object v1, v13, v3

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x7

    aput-object v1, v13, v4

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/16 v5, 0x8

    aput-object v1, v13, v5

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/16 v6, 0x9

    aput-object v1, v13, v6

    const-class v1, Landroid/graphics/Rect;

    const/16 v11, 0xa

    aput-object v1, v13, v11

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v12, 0xb

    aput-object v1, v13, v12

    new-instance v15, Lswipe/LSHook$52;

    invoke-direct {v15}, Lswipe/LSHook$52;-><init>()V

    new-instance v16, Lswipe/LSHook$53;

    invoke-direct/range {v16 .. v16}, Lswipe/LSHook$53;-><init>()V

    move v1, v11

    const-string v11, "com.bytedance.android.input.keyboard.KeyboardView"

    move v14, v12

    const-string v12, "drawLinerGradientText"

    move/from16 v17, v14

    const-string v14, "KV.drawLinerGradientText"

    move/from16 v30, v17

    move/from16 v17, v0

    move/from16 v0, v30

    invoke-static/range {v11 .. v16}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1650
    new-array v11, v4, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v9

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v10

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v17

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v2

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v3

    new-instance v22, Lswipe/LSHook$54;

    invoke-direct/range {v22 .. v22}, Lswipe/LSHook$54;-><init>()V

    new-instance v23, Lswipe/LSHook$55;

    invoke-direct/range {v23 .. v23}, Lswipe/LSHook$55;-><init>()V

    const-string v18, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v19, "drawRect"

    const-string v21, "KV.drawRect"

    move-object/from16 v20, v11

    invoke-static/range {v18 .. v23}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1674
    new-array v11, v1, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v9

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v10

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v17

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v2

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v3

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v4

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v5

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v6

    new-instance v28, Lswipe/LSHook$56;

    invoke-direct/range {v28 .. v28}, Lswipe/LSHook$56;-><init>()V

    new-instance v29, Lswipe/LSHook$57;

    invoke-direct/range {v29 .. v29}, Lswipe/LSHook$57;-><init>()V

    const-string v24, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v25, "drawShadow"

    const-string v27, "KV.drawShadow"

    move-object/from16 v26, v11

    invoke-static/range {v24 .. v29}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1685
    new-array v11, v1, [Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, v7

    const-class v12, Landroid/graphics/Typeface;

    aput-object v12, v11, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v9

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v10

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v17

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v2

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v3

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v4

    const-class v12, Landroid/graphics/Rect;

    aput-object v12, v11, v5

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v6

    new-instance v22, Lswipe/LSHook$58;

    invoke-direct/range {v22 .. v22}, Lswipe/LSHook$58;-><init>()V

    new-instance v23, Lswipe/LSHook$59;

    invoke-direct/range {v23 .. v23}, Lswipe/LSHook$59;-><init>()V

    const-string v18, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v19, "drawText"

    const-string v21, "KV.drawText"

    move-object/from16 v20, v11

    invoke-static/range {v18 .. v23}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1696
    new-array v11, v0, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v9

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v10

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v17

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v2

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v3

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v4

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v5

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v6

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v1

    new-instance v28, Lswipe/LSHook$43;

    invoke-direct/range {v28 .. v28}, Lswipe/LSHook$43;-><init>()V

    new-instance v29, Lswipe/LSHook$44;

    invoke-direct/range {v29 .. v29}, Lswipe/LSHook$44;-><init>()V

    const-string v24, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v25, "drawXYAxisShadow"

    const-string v27, "KV.drawXYAxisShadow"

    move-object/from16 v26, v11

    invoke-static/range {v24 .. v29}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1719
    new-array v11, v1, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v9

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v10

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v17

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v2

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v3

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v4

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v5

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v6

    new-instance v22, Lswipe/LSHook$45;

    invoke-direct/range {v22 .. v22}, Lswipe/LSHook$45;-><init>()V

    new-instance v23, Lswipe/LSHook$46;

    invoke-direct/range {v23 .. v23}, Lswipe/LSHook$46;-><init>()V

    const-string v18, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v19, "fillRect"

    const-string v21, "KV.fillRect/IIIIIFFFFZ"

    move-object/from16 v20, v11

    invoke-static/range {v18 .. v23}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1730
    new-array v11, v4, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v9

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v10

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v17

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v2

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v3

    new-instance v28, Lswipe/LSHook$47;

    invoke-direct/range {v28 .. v28}, Lswipe/LSHook$47;-><init>()V

    new-instance v29, Lswipe/LSHook$48;

    invoke-direct/range {v29 .. v29}, Lswipe/LSHook$48;-><init>()V

    const-string v24, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v25, "fillRect"

    const-string v27, "KV.fillRect/IIIIIFZ"

    move-object/from16 v26, v11

    invoke-static/range {v24 .. v29}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1741
    new-array v0, v0, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v0, v7

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v0, v8

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v0, v9

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v0, v10

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v0, v17

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v0, v2

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v4

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v5

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v6

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    new-instance v22, Lswipe/LSHook$49;

    invoke-direct/range {v22 .. v22}, Lswipe/LSHook$49;-><init>()V

    new-instance v23, Lswipe/LSHook$50;

    invoke-direct/range {v23 .. v23}, Lswipe/LSHook$50;-><init>()V

    const-string v18, "com.bytedance.android.input.keyboard.KeyboardView"

    const-string v19, "fillRect"

    const-string v21, "KV.fillRect/IIIIIIZFFFF"

    move-object/from16 v20, v0

    invoke-static/range {v18 .. v23}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1747
    return-void
.end method

.method public static installKeyboardViewHooks()V
    .locals 0

    .line 1619
    invoke-static {}, Lswipe/LSHook;->installKeyboardViewDrawHooks()V

    .line 1620
    invoke-static {}, Lswipe/LSHook;->installKeyboardViewBubbleCornerHooks()V

    .line 1621
    invoke-static {}, Lswipe/LSHook;->installKeyboardViewClipHooks()V

    .line 1622
    return-void
.end method

.method private static installMiscHooks()V
    .locals 16

    .line 1880
    const/4 v0, 0x6

    new-array v3, v0, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v0, v3, v7

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v0, v3, v8

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v0, v3, v9

    const/4 v0, 0x3

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    const/4 v0, 0x4

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    const/4 v0, 0x5

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$22;

    invoke-direct {v6}, Lswipe/LSHook$22;-><init>()V

    const-string v1, "com.bytedance.android.doubaoime.ImeService"

    const-string v2, "onUpdateSelection"

    const-string v4, "ImeService.onUpdateSelection"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1924
    new-instance v15, Lswipe/LSHook$23;

    invoke-direct {v15}, Lswipe/LSHook$23;-><init>()V

    const-string v10, "com.bytedance.android.doubaoime.ImeService"

    const-string v11, "onWindowShown"

    const/4 v12, 0x0

    const-string v13, "ImeService.onWindowShown"

    const/4 v14, 0x0

    invoke-static/range {v10 .. v15}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1935
    new-instance v5, Lswipe/LSHook$24;

    invoke-direct {v5}, Lswipe/LSHook$24;-><init>()V

    const-string v0, "com.bytedance.android.input.keyboard.toolbar.clipboard.ToolbarClipboardLayoutImpl"

    const-string v1, "dismiss"

    const/4 v2, 0x0

    const-string v3, "ToolbarClipboardLayoutImpl.dismiss"

    const/4 v4, 0x0

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 1944
    new-array v12, v9, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v12, v7

    const-class v0, Ljava/lang/String;

    aput-object v0, v12, v8

    new-instance v14, Lswipe/LSHook$25;

    invoke-direct {v14}, Lswipe/LSHook$25;-><init>()V

    new-instance v15, Lswipe/LSHook$26;

    invoke-direct {v15}, Lswipe/LSHook$26;-><init>()V

    const-string v10, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot"

    const-string v11, "setNativeCandidateBarVisible"

    const-string v13, "InputViewRoot.setNativeCandidateBarVisible"

    invoke-static/range {v10 .. v15}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2023
    new-array v2, v8, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v2, v7

    new-instance v4, Lswipe/LSHook$27;

    invoke-direct {v4}, Lswipe/LSHook$27;-><init>()V

    const/4 v5, 0x0

    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot"

    const-string v1, "showClipboardSearch"

    const-string v3, "ivr.showClipboardSearch.search_mode"

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2033
    new-instance v15, Lswipe/LSHook$28;

    invoke-direct {v15}, Lswipe/LSHook$28;-><init>()V

    const-string v10, "swipe.ClipboardSearch"

    const-string v11, "close"

    const/4 v12, 0x0

    const-string v13, "clipboard.search.close"

    const/4 v14, 0x0

    invoke-static/range {v10 .. v15}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2047
    new-array v2, v9, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v2, v7

    const-class v0, [Ljava/lang/String;

    aput-object v0, v2, v8

    new-instance v4, Lswipe/LSHook$29;

    invoke-direct {v4}, Lswipe/LSHook$29;-><init>()V

    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot"

    const-string v1, "setCommonPhraseEditViewEnabled"

    const-string v3, "ivr.phrase_edit.mode"

    invoke-static/range {v0 .. v5}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2054
    return-void
.end method

.method private static installMoreCandidateClearBgHook()V
    .locals 5

    .line 3310
    sget-object v0, Lswipe/Resolved;->MORE_CANDIDATE_VIEW_INIT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$93;

    invoke-direct {v1}, Lswipe/LSHook$93;-><init>()V

    const-string v2, "more_candidate.clear_root_bg"

    const-string v3, "com.bytedance.common_biz.more_candidate.MoreCandidateView#<init>"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3345
    return-void
.end method

.method private static installMoreCandidateTabSelectedHook()V
    .locals 5

    .line 3355
    sget-object v0, Lswipe/Resolved;->MORE_CANDIDATE_TAB_SELECT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$110;

    invoke-direct {v1}, Lswipe/LSHook$110;-><init>()V

    const-string v2, "more_candidate.tab_selected"

    const-string v3, "com.bytedance.common_biz.more_candidate.MoreCandidateView#k"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3363
    return-void
.end method

.method private static installPinyin9SplitClearBgHook()V
    .locals 5

    .line 3381
    sget-object v0, Lswipe/Resolved;->PINYIN9_SPLIT_VIEW_INIT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$61;

    invoke-direct {v1}, Lswipe/LSHook$61;-><init>()V

    const-string v2, "pinyin9_split.clear_root_bg"

    const-string v3, "com.bytedance.common_biz.more_candidate.Pinyin9SplitCandidateView#<init>"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3394
    return-void
.end method

.method private static installPopupCustomToolbarBlurHook()V
    .locals 5

    .line 3262
    sget-object v0, Lswipe/Resolved;->POPUP_CUSTOM_TOOLBAR_INIT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$11;

    invoke-direct {v1}, Lswipe/LSHook$11;-><init>()V

    const-string v2, "popup.custom_toolbar_blur"

    const-string v3, "com.bytedance.android.input.popup.f#<init>"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3286
    return-void
.end method

.method private static installRemainingHooks()V
    .locals 14

    .line 2089
    sget-object v0, Lswipe/Resolved;->IME_NO_AUTO_UPGRADE_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$65;

    invoke-direct {v1}, Lswipe/LSHook$65;-><init>()V

    const-string v2, "ime.no_auto_upgrade"

    const-string v3, "com.bytedance.android.doubaoime.ImeService#i"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2097
    sget-object v0, Lswipe/Resolved;->EDITOR_COMMIT_TEXT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$76;

    invoke-direct {v1}, Lswipe/LSHook$76;-><init>()V

    const-string v2, "editor.commitText"

    const-string v3, "com.bytedance.android.input.editor.InputConnectionWrapper#commitText"

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2110
    sget-object v0, Lswipe/Resolved;->IVR_SHOW_CLIPBOARD_PHRASE_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$78;

    invoke-direct {v1}, Lswipe/LSHook$78;-><init>()V

    const-string v2, "inputviewroot.showClipboardCommonPhrase"

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#w0"

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2118
    sget-object v0, Lswipe/Resolved;->CCPC_BLUR_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$79;

    invoke-direct {v1}, Lswipe/LSHook$79;-><init>()V

    const-string v2, "clipboard.common_phrase.blur"

    const-string v3, "com.bytedance.android.input.keyboard.clipboardcommonphrase.ClipboardCommonPhraseContainer#b"

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2146
    sget-object v0, Lswipe/Resolved;->TOOLBAR_ATTACH_GUARD_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$80;

    invoke-direct {v1}, Lswipe/LSHook$80;-><init>()V

    const-string v2, "toolbar.attach.guard"

    const-string v3, "com.bytedance.android.input.keyboard.InputView#I"

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2179
    sget-object v0, Lswipe/Resolved;->CUSTOM_TOOLBAR_ENTER_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$81;

    invoke-direct {v1}, Lswipe/LSHook$81;-><init>()V

    const-string v2, "customtoolbar.enter"

    const-string v3, "q7.k#run"

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2195
    sget-object v0, Lswipe/Resolved;->CUSTOM_TOOLBAR_FINISH_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$82;

    invoke-direct {v1}, Lswipe/LSHook$82;-><init>()V

    const-string v2, "customtoolbar.finish"

    const-string v3, "q7.r#b"

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2227
    new-instance v0, Lswipe/LSHook$83;

    invoke-direct {v0}, Lswipe/LSHook$83;-><init>()V

    new-instance v1, Lswipe/LSHook$84;

    invoke-direct {v1}, Lswipe/LSHook$84;-><init>()V

    const-string v2, "toolbar.clipboard.blur_show"

    const-string v3, "com.bytedance.android.input.keyboard.toolbar.clipboard.ToolbarClipboardLayoutImpl#b"

    const/4 v5, 0x1

    invoke-static {v2, v3, v5, v0, v1}, Lswipe/LSHook;->installResolvedByArity(Ljava/lang/String;Ljava/lang/String;ILswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2245
    sget-object v0, Lswipe/Resolved;->CANDIDATE_IDLE_ICON_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$85;

    invoke-direct {v1}, Lswipe/LSHook$85;-><init>()V

    const-string v2, "candidate.idle.icon"

    const-string v3, "com.bytedance.common_biz.tool_bar.view.views.CandidateIdleView#s"

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2283
    sget-object v0, Lswipe/Resolved;->CAND_IDLE_POPULATE_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$66;

    invoke-direct {v1}, Lswipe/LSHook$66;-><init>()V

    const-string v2, "candidate_idle.populate"

    const-string v3, "com.bytedance.common_biz.tool_bar.view.views.CandidateIdleView#l0"

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2296
    sget-object v0, Lswipe/Resolved;->CANDIDATE_LIST_TYPEFACE_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$67;

    invoke-direct {v1}, Lswipe/LSHook$67;-><init>()V

    const-string v2, "candidate.list.typeface"

    const-string v3, "com.bytedance.common_biz.tool_bar.view.views.CandidateListView#getPinyinTypeface"

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2318
    sget-object v0, Lswipe/Resolved;->IVR_ATTACH_TOOLBAR_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$68;

    invoke-direct {v1}, Lswipe/LSHook$68;-><init>()V

    const-string v2, "inputviewroot.attach_toolbar"

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#<init>"

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2330
    sget-object v0, Lswipe/Resolved;->IVR_ADD_KEYBOARD_VIEW_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$69;

    invoke-direct {v1}, Lswipe/LSHook$69;-><init>()V

    const-string v2, "input_view_root.add_keyboard_view"

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#d"

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2345
    const/4 v0, 0x2

    new-array v8, v0, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v8, v2

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v5

    new-instance v11, Lswipe/LSHook$70;

    invoke-direct {v11}, Lswipe/LSHook$70;-><init>()V

    const-string v6, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v7, "showHandwritingLookup"

    const-string v9, "KeyboardJni.showHandwritingLookup"

    const/4 v10, 0x0

    invoke-static/range {v6 .. v11}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2375
    sget-object v1, Lswipe/Resolved;->ACCOUNT_LOGIN_AUTH_FLAG_PARAMS:[Ljava/lang/Class;

    new-instance v3, Lswipe/LSHook$71;

    invoke-direct {v3}, Lswipe/LSHook$71;-><init>()V

    const-string v6, "account.login_entry.auth_flag"

    const-string v7, "di0.f#a"

    invoke-static {v6, v7, v1, v3, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2408
    new-array v10, v5, [Ljava/lang/Class;

    const-class v1, Landroid/widget/TextView;

    aput-object v1, v10, v2

    new-instance v13, Lswipe/LSHook$72;

    invoke-direct {v13}, Lswipe/LSHook$72;-><init>()V

    const-string v8, "com.bytedance.common_biz.more_candidate.MoreCandidateSyllableAdapter$SyllableHolder"

    const-string v9, "<init>"

    const-string v11, "more_candidate.syllable_typeface"

    const/4 v12, 0x0

    invoke-static/range {v8 .. v13}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2444
    sget-object v1, Lswipe/Resolved;->CAND_VIEW_LOOKUP_GUARD_PARAMS:[Ljava/lang/Class;

    new-instance v3, Lswipe/LSHook$73;

    invoke-direct {v3}, Lswipe/LSHook$73;-><init>()V

    const-string v6, "candidate_view.lookup_idle_guard"

    const-string v7, "b9.i#j0"

    invoke-static {v6, v7, v1, v4, v3}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2479
    const/16 v1, 0x8

    new-array v8, v1, [Ljava/lang/Class;

    const-class v1, Landroid/widget/RelativeLayout;

    aput-object v1, v8, v2

    const-class v1, Landroid/widget/ImageView;

    aput-object v1, v8, v5

    const-class v1, Landroid/widget/ImageView;

    aput-object v1, v8, v0

    const/4 v1, 0x3

    const-class v3, Landroid/widget/FrameLayout;

    aput-object v3, v8, v1

    const/4 v1, 0x4

    const-class v3, Landroid/widget/FrameLayout;

    aput-object v3, v8, v1

    const/4 v1, 0x5

    const-class v3, Landroid/widget/LinearLayout;

    aput-object v3, v8, v1

    .line 2485
    const-string v1, "com.bytedance.common_biz.ui.widget.ImeAnimatedStatusView"

    invoke-static {v1}, Lswipe/LSHook;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v3, 0x6

    aput-object v1, v8, v3

    .line 2486
    const-string v1, "androidx.viewpager2.widget.ViewPager2"

    invoke-static {v1}, Lswipe/LSHook;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v3, 0x7

    aput-object v1, v8, v3

    new-instance v11, Lswipe/LSHook$74;

    invoke-direct {v11}, Lswipe/LSHook$74;-><init>()V

    .line 2479
    const-string v6, "com.bytedance.android.input.common_biz.tool_box.databinding.LayoutToolboxKeyboardBinding"

    const-string v7, "<init>"

    const-string v9, "toolbox.binding_init"

    const/4 v10, 0x0

    invoke-static/range {v6 .. v11}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2517
    new-instance v1, Lswipe/LSHook$75;

    invoke-direct {v1}, Lswipe/LSHook$75;-><init>()V

    const-string v3, "candidate_list.first_item_offset"

    const-string v6, "com.bytedance.common_biz.tool_bar.view.views.CandidateListView#w"

    invoke-static {v3, v6, v5, v1, v4}, Lswipe/LSHook;->installResolvedByArity(Ljava/lang/String;Ljava/lang/String;ILswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2560
    new-array v9, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v9, v2

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v9, v5

    new-instance v11, Lswipe/LSHook$77;

    invoke-direct {v11}, Lswipe/LSHook$77;-><init>()V

    const-string v7, "androidx.core.content.ContextCompat"

    const-string v8, "getColor"

    const-string v10, "theme.toolbar_icon_bg_color"

    invoke-static/range {v7 .. v12}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 2606
    invoke-static {}, Lswipe/LSHook;->startClipboardImport()V

    .line 2607
    return-void
.end method

.method private static installRemoteClipboardToHistoryHook()V
    .locals 5

    .line 4268
    new-instance v0, Lswipe/LSHook$122;

    invoke-direct {v0}, Lswipe/LSHook$122;-><init>()V

    const/4 v1, 0x0

    const-string v2, "remote_clipboard.to_history"

    const-string v3, "com.bytedance.android.input.clipboard.target_device.impl.ImeClipboardTargetReceiveHandleImpl#d"

    const/4 v4, 0x3

    invoke-static {v2, v3, v4, v0, v1}, Lswipe/LSHook;->installResolvedByArity(Ljava/lang/String;Ljava/lang/String;ILswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4339
    return-void
.end method

.method public static installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Lswipe/LSHook$Before;",
            "Lswipe/LSHook$Action;",
            ")",
            "Lswipe/LSHook;"
        }
    .end annotation

    .line 1083
    sget-object v0, Lswipe/LSHook;->TARGET_OVERRIDES:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1084
    if-eqz v0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object v1, p1

    .line 1085
    :goto_0
    const-string v2, "\u9776\u70b9 "

    const-string v3, "LSHook"

    if-eqz v1, :cond_3

    const/16 v4, 0x23

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_1

    move-object v8, p0

    goto :goto_1

    .line 1090
    :cond_1
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 1091
    const/4 v4, 0x0

    invoke-virtual {v1, v4, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 1092
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 1095
    if-eqz v0, :cond_2

    .line 1096
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u7528\u8fd0\u884c\u65f6\u8986\u76d6 -> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1098
    :cond_2
    move-object v8, p0

    move-object v7, p2

    move-object v9, p3

    move-object v10, p4

    invoke-static/range {v5 .. v10}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object p0

    return-object p0

    .line 1085
    :cond_3
    move-object v8, p0

    .line 1086
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " \u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c (resolved="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", override="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")\uff0c\u8df3\u8fc7"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1088
    const/4 p0, 0x0

    return-object p0
.end method

.method public static installResolvedByArity(Ljava/lang/String;Ljava/lang/String;ILswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;
    .locals 8

    .line 3934
    sget-object v0, Lswipe/LSHook;->TARGET_OVERRIDES:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 3935
    if-eqz v0, :cond_0

    move-object p1, v0

    .line 3936
    :cond_0
    if-eqz p1, :cond_2

    const/16 v0, 0x23

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_1

    move-object v5, p0

    goto :goto_0

    .line 3940
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 3941
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    move-object v5, p0

    move v4, p2

    move-object v6, p3

    move-object v7, p4

    invoke-static/range {v2 .. v7}, Lswipe/LSHook;->installByArity(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    move-result-object p0

    return-object p0

    .line 3936
    :cond_2
    move-object v5, p0

    .line 3937
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u9776\u70b9 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c\uff0c\u8df3\u8fc7"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3938
    const/4 p0, 0x0

    return-object p0
.end method

.method private static installSegmentedBarSelectedBgHook()V
    .locals 7

    .line 6873
    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/content/Context;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-class v1, Landroid/util/AttributeSet;

    aput-object v1, v3, v0

    const/4 v0, 0x2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v3, v0

    new-instance v6, Lswipe/LSHook$32;

    invoke-direct {v6}, Lswipe/LSHook$32;-><init>()V

    const-string v1, "com.bytedance.android.input.keyboard.component.SegmentedBar"

    const-string v2, "<init>"

    const-string v4, "segbar.selected_bg"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6893
    return-void
.end method

.method private static installSmartOrganizeVoiceHooks()V
    .locals 7

    .line 7476
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Ljava/lang/Object;

    aput-object v1, v3, v0

    new-instance v5, Lswipe/LSHook$7;

    invoke-direct {v5}, Lswipe/LSHook$7;-><init>()V

    new-instance v6, Lswipe/LSHook$8;

    invoke-direct {v6}, Lswipe/LSHook$8;-><init>()V

    const-string v1, "com.bytedance.android.input.speech.d0$a"

    const-string v2, "invokeSuspend"

    const-string v4, "smart_organize.voice_entry"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7487
    sget-object v0, Lswipe/Resolved;->SO_ENABLED_SWITCH_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$9;

    invoke-direct {v1}, Lswipe/LSHook$9;-><init>()V

    const-string v2, "smart_organize.enabled_switch"

    const-string v3, "com.bytedance.android.input.smart_organize.z0#d"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7499
    sget-object v0, Lswipe/Resolved;->SO_WORKER_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$10;

    invoke-direct {v1}, Lswipe/LSHook$10;-><init>()V

    const-string v2, "smart_organize.worker"

    const-string v3, "com.bytedance.android.input.smart_organize.i3#f"

    invoke-static {v2, v3, v0, v1, v4}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7532
    return-void
.end method

.method private static installSuperAssociationBlurHook()V
    .locals 5

    .line 6954
    sget-object v0, Lswipe/Resolved;->IVR_SUPER_ASSOCIATION_SHOW_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$120;

    invoke-direct {v1}, Lswipe/LSHook$120;-><init>()V

    const-string v2, "ivr.super_association_show"

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#J0"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6971
    return-void
.end method

.method private static installTcbWordSegClickHook()V
    .locals 5

    .line 6762
    sget-object v0, Lswipe/Resolved;->TCB_ITEM_CLICK_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$100;

    invoke-direct {v1}, Lswipe/LSHook$100;-><init>()V

    const/4 v2, 0x0

    const-string v3, "tcb.item_click"

    const-string v4, "com.bytedance.android.input.keyboard.toolbar.clipboard.ToolbarClipboardLayoutImpl#d"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6797
    return-void
.end method

.method private static installToolboxBackClickHook()V
    .locals 7

    .line 4798
    const-string v0, "nu0.a"

    invoke-static {v0}, Lswipe/LSHook;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 4799
    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 4800
    const-string v0, "LSHook"

    const-string v2, "[toolbox_back] \u627e\u4e0d\u5230 kotlin.u.b.a\uff0c\u8df3\u8fc7"

    invoke-static {v0, v2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 4801
    sget v0, Lswipe/LSHook;->failedCount:I

    add-int/2addr v0, v1

    sput v0, Lswipe/LSHook;->failedCount:I

    .line 4802
    return-void

    .line 4804
    :cond_0
    new-array v3, v1, [Ljava/lang/Class;

    const/4 v1, 0x0

    aput-object v0, v3, v1

    new-instance v5, Lswipe/LSHook$124;

    invoke-direct {v5, v0}, Lswipe/LSHook$124;-><init>(Ljava/lang/Class;)V

    const/4 v6, 0x0

    const-string v1, "com.bytedance.common_biz.tool_box.ToolboxKeyboardView"

    const-string v2, "setOnBackClick"

    const-string v4, "ivr.toolbox_back_restore"

    invoke-static/range {v1 .. v6}, Lswipe/LSHook;->install(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/String;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 4826
    return-void
.end method

.method private static installWHeightHooks()V
    .locals 5

    .line 7392
    sget-object v0, Lswipe/Resolved;->W_KEYBOARD_WHOLE_HEIGHT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$86;

    invoke-direct {v1}, Lswipe/LSHook$86;-><init>()V

    new-instance v2, Lswipe/LSHook$87;

    invoke-direct {v2}, Lswipe/LSHook$87;-><init>()V

    const-string v3, "areacontrol.w.keyboard_whole_height"

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewModel#p"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7400
    sget-object v0, Lswipe/Resolved;->W_KEYBOARD_AREA_HEIGHT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$88;

    invoke-direct {v1}, Lswipe/LSHook$88;-><init>()V

    new-instance v2, Lswipe/LSHook$89;

    invoke-direct {v2}, Lswipe/LSHook$89;-><init>()V

    const-string v3, "areacontrol.w.keyboard_area_height"

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewModel#i"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7409
    sget-object v0, Lswipe/Resolved;->W_KEYBOARD_KEY_HEIGHT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$90;

    invoke-direct {v1}, Lswipe/LSHook$90;-><init>()V

    new-instance v2, Lswipe/LSHook$91;

    invoke-direct {v2}, Lswipe/LSHook$91;-><init>()V

    const-string v3, "areacontrol.w.keyboard_key_height"

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewModel#q"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7419
    sget-object v0, Lswipe/Resolved;->W_HANDWRITE_MODE_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$92;

    invoke-direct {v1}, Lswipe/LSHook$92;-><init>()V

    const/4 v2, 0x0

    const-string v3, "areacontrol.w.handwrite_mode"

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewModel#y"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 7428
    return-void
.end method

.method private static installWordSegCloseHook()V
    .locals 5

    .line 6097
    sget-object v0, Lswipe/Resolved;->WS_CLOSE_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$97;

    invoke-direct {v1}, Lswipe/LSHook$97;-><init>()V

    new-instance v2, Lswipe/LSHook$98;

    invoke-direct {v2}, Lswipe/LSHook$98;-><init>()V

    const-string v3, "word_seg.close"

    const-string v4, "w8.l#a"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6110
    return-void
.end method

.method private static installWordSegEnterHook()V
    .locals 5

    .line 6057
    sget-object v0, Lswipe/Resolved;->WORD_SEG_ENTER_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$62;

    invoke-direct {v1}, Lswipe/LSHook$62;-><init>()V

    new-instance v2, Lswipe/LSHook$63;

    invoke-direct {v2}, Lswipe/LSHook$63;-><init>()V

    const-string v3, "word_seg.enter"

    const-string v4, "w8.l#d"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 6078
    return-void
.end method

.method private static installWordSegTruncateHook()V
    .locals 5

    .line 3865
    sget-object v0, Lswipe/Resolved;->WORD_SEG_DATA_SUBMIT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$18;

    invoke-direct {v1}, Lswipe/LSHook$18;-><init>()V

    const/4 v2, 0x0

    const-string v3, "word_seg.data_submit"

    const-string v4, "x8.b#b"

    invoke-static {v3, v4, v0, v1, v2}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3889
    return-void
.end method

.method private static installWordSegmentationBlurHook()V
    .locals 5

    .line 3417
    sget-object v0, Lswipe/Resolved;->WORD_SEG_TITLE_BAR_INIT_PARAMS:[Ljava/lang/Class;

    new-instance v1, Lswipe/LSHook$109;

    invoke-direct {v1}, Lswipe/LSHook$109;-><init>()V

    const-string v2, "word_seg.blur_clear_bg"

    const-string v3, "com.bytedance.android.input.keyboard.word_segmentation.WordSegmentationLayoutNew#<init>"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lswipe/LSHook;->installResolved(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Lswipe/LSHook$Before;Lswipe/LSHook$Action;)Lswipe/LSHook;

    .line 3442
    return-void
.end method

.method private static varargs invokeStatic(Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1431
    if-nez p0, :cond_0

    .line 1432
    invoke-static {p1, p2, p3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1435
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1436
    :catchall_0
    move-exception p0

    .line 1437
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8c03\u7528 "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "#"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "LSHook"

    invoke-static {p2, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1438
    return-object v0
.end method

.method private static isConstrainedOverlay(Landroid/view/ViewGroup;Landroid/view/View;)Z
    .locals 0

    .line 7224
    instance-of p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz p0, :cond_0

    .line 7225
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 7224
    :goto_0
    return p0
.end method

.method public static ivrAsrLongPressVisible(Ljava/lang/Object;)Z
    .locals 1

    .line 761
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#O0"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 762
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/View;

    .line 763
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 762
    :goto_0
    return p0
.end method

.method public static ivrClipboardPhrase(Ljava/lang/Object;)Landroid/widget/FrameLayout;
    .locals 1

    .line 715
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#X0"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lswipe/LSHook;->asFrameLayout(Ljava/lang/Object;Ljava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public static ivrEmojiLayout(Ljava/lang/Object;)Landroid/widget/FrameLayout;
    .locals 1

    .line 709
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#B"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lswipe/LSHook;->asFrameLayout(Ljava/lang/Object;Ljava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public static ivrHandwritingBoard(Ljava/lang/Object;)Landroid/widget/FrameLayout;
    .locals 1

    .line 738
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S0"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lswipe/LSHook;->asFrameLayout(Ljava/lang/Object;Ljava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public static ivrKeyboardView(Ljava/lang/Object;)Landroid/widget/RelativeLayout;
    .locals 2

    .line 727
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 728
    if-eqz p0, :cond_1

    instance-of v0, p0, Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 731
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8bbf\u95ee\u5668\u7c7b\u578b\u4e0d\u7b26: com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o \u671f\u671b RelativeLayout\uff0c\u5b9e\u9645 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 732
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 731
    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 733
    const/4 p0, 0x0

    return-object p0

    .line 729
    :cond_1
    :goto_0
    check-cast p0, Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method public static ivrLookupBoard(Ljava/lang/Object;)Landroid/widget/FrameLayout;
    .locals 1

    .line 721
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#V0"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lswipe/LSHook;->asFrameLayout(Ljava/lang/Object;Ljava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public static ivrShowClipboardHistory(Ljava/lang/Object;Z)V
    .locals 1

    .line 750
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#x0"

    invoke-static {v0, p0, p1}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 751
    return-void
.end method

.method public static ivrShowClipboardPhrase(Ljava/lang/Object;ZIZ)V
    .locals 0

    .line 777
    nop

    .line 778
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    filled-new-array {p2, p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    .line 777
    const-string p2, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#w0"

    invoke-static {p2, p0, p1}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 779
    return-void
.end method

.method private static ivrState(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 5957
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "kv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5958
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S0"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " y0="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5959
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#Y0"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " emoji="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5960
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#B"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " clip="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5961
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#X0"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " lookup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5962
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#V0"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " p="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5963
    const-string v1, "p"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " o1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5964
    const-string v1, "o1"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " n="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5965
    const-string v1, "n"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lswipe/LSHook;->vis(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " menu="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 5966
    const-string v0, "swipe.ThemeManager"

    const-string v1, "isMainMenuOpen"

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " hwMenu="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 5967
    const-string v1, "isHandwriteBeforeMenu"

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 5957
    return-object p0
.end method

.method private static jellyEnd()V
    .locals 4

    .line 1456
    sget-object v0, Lswipe/LSHook;->M_JELLY_ON_DRAW_END:Ljava/lang/reflect/Method;

    .line 1457
    invoke-static {}, Lswipe/LSHook;->jellyPop()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 1456
    const-string v2, "swipe.JellyHelper"

    const-string v3, "onDrawEnd"

    invoke-static {v0, v2, v3, v1}, Lswipe/LSHook;->invokeStatic(Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1458
    return-void
.end method

.method private static jellyPop()Z
    .locals 4

    .line 1331
    sget-object v0, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    monitor-enter v0

    .line 1332
    :try_start_0
    sget v1, Lswipe/LSHook;->jellyPopCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lswipe/LSHook;->jellyPopCount:I

    .line 1333
    sget-object v1, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1336
    sget v1, Lswipe/LSHook;->jellyLogQuota:I

    add-int/lit8 v2, v1, -0x1

    sput v2, Lswipe/LSHook;->jellyLogQuota:I

    if-lez v1, :cond_0

    .line 1337
    const-string v1, "LSHook"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[jelly] \u6808\u4e0b\u6ea2\uff1aonDrawEnd \u6ca1\u6709\u914d\u5bf9\u7684 onDrawStart\uff08push "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lswipe/LSHook;->jellyPushCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / pop "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lswipe/LSHook;->jellyPopCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1340
    :cond_0
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 1342
    :cond_1
    sget-object v1, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 1343
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static jellyPush(Z)V
    .locals 4

    .line 1316
    sget-object v0, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    monitor-enter v0

    .line 1317
    :try_start_0
    sget v1, Lswipe/LSHook;->jellyPushCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lswipe/LSHook;->jellyPushCount:I

    .line 1318
    sget-object v1, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    const/16 v2, 0x20

    if-le v1, v2, :cond_0

    .line 1319
    sget-object v1, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 1320
    sget v1, Lswipe/LSHook;->jellyLogQuota:I

    add-int/lit8 v2, v1, -0x1

    sput v2, Lswipe/LSHook;->jellyLogQuota:I

    if-lez v1, :cond_0

    .line 1321
    const-string v1, "LSHook"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[jelly] save/restore \u6808\u6df1\u5ea6\u5f02\u5e38\uff0c\u6574\u4f53\u6e05\u7a7a\u81ea\u6108\uff08push "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lswipe/LSHook;->jellyPushCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / pop "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lswipe/LSHook;->jellyPopCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1325
    :cond_0
    sget-object v1, Lswipe/LSHook;->JELLY_SAVES:Ljava/util/ArrayDeque;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 1327
    monitor-exit v0

    .line 1328
    return-void

    .line 1327
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static jellyStart([Ljava/lang/Object;IIII)V
    .locals 2

    .line 1444
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lswipe/LSHook;->M_JELLY_ON_DRAW_START:Ljava/lang/reflect/Method;

    aget-object p1, p0, p1

    aget-object p2, p0, p2

    aget-object p3, p0, p3

    aget-object p0, p0, p4

    filled-new-array {p1, p2, p3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "swipe.JellyHelper"

    const-string p2, "onDrawStart"

    invoke-static {v1, p1, p2, p0}, Lswipe/LSHook;->invokeStatic(Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Lswipe/LSHook;->jellyPush(Z)V

    .line 1446
    return-void
.end method

.method private static jellyStartRect(Ljava/lang/Object;)V
    .locals 4

    .line 1450
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lswipe/LSHook;->M_JELLY_ON_DRAW_START_RECT:Ljava/lang/reflect/Method;

    const-string v2, "onDrawStartRect"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v3, "swipe.JellyHelper"

    invoke-static {v1, v3, v2, p0}, Lswipe/LSHook;->invokeStatic(Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Lswipe/LSHook;->jellyPush(Z)V

    .line 1452
    return-void
.end method

.method static synthetic lambda$installAboutFragmentSwipeEntryHook$0([Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3727
    const/4 v0, 0x0

    aget-object v1, p0, v0

    const-string v2, "com.bytedance.android.input.fragment.settings.AboutFragment#h"

    invoke-static {v2, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 3729
    instance-of v2, v1, Landroid/view/View;

    const-string v3, "LSHook"

    if-nez v2, :cond_0

    .line 3731
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[about_fragment] \u6839 View \u8bfb\u4e0d\u5230\uff08\u5b57\u6bb5 com.bytedance.android.input.fragment.settings.AboutFragment#h = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09\uff0c\u8df3\u8fc7"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3733
    return-void

    .line 3735
    :cond_0
    check-cast v1, Landroid/view/View;

    .line 3736
    const v2, 0x7f0a5000

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 3737
    if-nez v1, :cond_1

    .line 3738
    const-string p0, "[about_fragment] \u627e\u4e0d\u5230 id/swipe_settings \u90a3\u4e00\u9879\uff0c\u8df3\u8fc7"

    invoke-static {v3, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3739
    return-void

    .line 3743
    :cond_1
    :try_start_0
    const-string v2, "swipe.SwipeClickListener"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 3744
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    aget-object v5, p0, v0

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    aget-object p0, p0, v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 3745
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3746
    check-cast p0, Landroid/view/View$OnClickListener;

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3747
    const-string p0, "[about_fragment] \u5df2\u7ed9\u300cSwipe \u8bbe\u7f6e\u300d\u5165\u53e3\u88c5\u4e0a\u70b9\u51fb\u76d1\u542c"

    invoke-static {v3, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3750
    goto :goto_0

    .line 3748
    :catchall_0
    move-exception p0

    .line 3749
    const-string v0, "[about_fragment] \u88c5\u70b9\u51fb\u76d1\u542c\u5931\u8d25"

    invoke-static {v3, v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3751
    :goto_0
    return-void
.end method

.method static synthetic lambda$installAiVoicePolishHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 992
    const-string p0, "ai_voice_polish"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "swipe.SwipeManager"

    const-string v1, "getConfigValue"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 994
    const-string p0, "LSHook"

    const-string v0, "[ai_voice_polish] \u5f3a\u5236\u6253\u5f00\uff0c\u8df3\u8fc7\u539f\u65b9\u6cd5"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 995
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 997
    :cond_0
    return-void
.end method

.method static synthetic lambda$installBackspaceHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 943
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 944
    const-string v0, "swipe.ClipboardSearch"

    const-string v1, "searchDelete"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 943
    invoke-virtual {p0, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 945
    const-string p0, "LSHook"

    const-string v0, "[backspace] \u641c\u7d22\u6a21\u5f0f\uff1a\u5403\u6389\u8fd9\u6b21\u9000\u683c\uff0c\u8df3\u8fc7\u539f\u65b9\u6cd5"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 946
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 948
    :cond_0
    return-void
.end method

.method static synthetic lambda$installBaseKey3DHook$0([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6528
    const/4 v0, 0x0

    :try_start_0
    aget-object p0, p0, v0

    invoke-static {p0}, Lswipe/LSHook;->firstViewFieldOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 6529
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 6530
    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lswipe/LSHook;->applyKey3DToBaseKey(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6534
    :cond_0
    goto :goto_0

    .line 6532
    :catchall_0
    move-exception p0

    .line 6533
    const-string v0, "LSHook"

    const-string v1, "[basekey.3d] \u53d6\u6309\u94ae\u5931\u8d25"

    invoke-static {v0, v1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6535
    :goto_0
    return-void
.end method

.method static synthetic lambda$installBaseKeyComponentColorHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6450
    invoke-static {}, Lswipe/LSHook;->cornerRadius()F

    move-result p1

    .line 6451
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    .line 6452
    const/4 v0, 0x2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, p0, v0

    .line 6455
    :cond_0
    sget-object p1, Lswipe/LSHook;->KEY_BG_IDS:[I

    const/4 v0, 0x3

    aget-object v1, p0, v0

    instance-of v1, v1, Ljava/lang/Number;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 6456
    aget-object v0, p0, v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    aput v0, p1, v2

    .line 6457
    sget-object p1, Lswipe/LSHook;->KEY_BG_IDS:[I

    const/4 v0, 0x4

    aget-object v1, p0, v0

    instance-of v1, v1, Ljava/lang/Number;

    if-eqz v1, :cond_2

    .line 6458
    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_1

    :cond_2
    move p0, v2

    :goto_1
    const/4 v0, 0x1

    aput p0, p1, v0

    .line 6459
    sput v2, Lswipe/LSHook;->KEY_BG_CALLS:I

    .line 6460
    sput-boolean v0, Lswipe/LSHook;->KEY_BG_ACTIVE:Z

    .line 6461
    return-void
.end method

.method static synthetic lambda$installBaseKeyComponentColorHooks$1([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6463
    const/4 p0, 0x0

    sput-boolean p0, Lswipe/LSHook;->KEY_BG_ACTIVE:Z

    .line 6464
    sput p0, Lswipe/LSHook;->KEY_BG_CALLS:I

    .line 6465
    return-void
.end method

.method static synthetic lambda$installBlurHook$0([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 923
    const-string p0, "LSHook"

    const-string v0, "[blur] hook \u89e6\u53d1\uff0c\u66ff\u4ee3 ImeService.smali \u7684 applyBlurEffect \u63d2\u6869"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 924
    const-string p0, "swipe.BlurEffectManager"

    const-string v0, "applyBlurEffect"

    invoke-static {p0, v0}, Lswipe/LSHook;->callAppStatic(Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    return-void
.end method

.method static synthetic lambda$installCandBarPreDrawClear$0(Landroid/view/View;)V
    .locals 3

    .line 3565
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3566
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3568
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3569
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3572
    :cond_0
    return-void
.end method

.method static synthetic lambda$installCandidateEndingClickHooks$0(Ljava/lang/Class;[Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2739
    const/4 p2, 0x1

    aget-object v0, p1, p2

    .line 2740
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2743
    :cond_0
    const/4 v1, 0x0

    aget-object v2, p1, v1

    .line 2744
    nop

    .line 2745
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    new-array v4, p2, [Ljava/lang/Class;

    aput-object p0, v4, v1

    new-instance p0, Lswipe/LSHook$40;

    invoke-direct {p0, v0, v2}, Lswipe/LSHook$40;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2744
    invoke-static {v3, v4, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    aput-object p0, p1, p2

    .line 2754
    return-void

    .line 2741
    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$installCandidateEndingClickHooks$1(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2748
    invoke-virtual {p3, p0, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2749
    const-string p2, "invoke"

    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2750
    invoke-static {p1}, Lswipe/LSHook;->doCandidateEndingClose(Ljava/lang/Object;)V

    .line 2752
    :cond_0
    return-object p0
.end method

.method static synthetic lambda$installCandidateIdleMainMenuHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2879
    const/4 p1, 0x1

    aget-object v0, p0, p1

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    aget-object p0, p0, p1

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 2880
    :goto_0
    const-string v0, "btn_logo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 2885
    return-void

    .line 2888
    :cond_1
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v1, "showToolbar"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2890
    const-string p0, "isMainMenuOpen"

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "swipe.ThemeManager"

    invoke-static {v1, p0, v0}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2896
    nop

    .line 2897
    const-string p0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {p0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2896
    const-string v0, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2898
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S0"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2900
    nop

    .line 2901
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_4

    .line 2902
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 2903
    :goto_1
    nop

    .line 2904
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    .line 2903
    const-string v0, "isHandwriteBeforeMenu"

    invoke-static {v1, v0, p0}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2905
    if-eqz p1, :cond_3

    const-string p0, "\u539f\u53ef\u89c1\u2192\u5df2\u9690\u85cf"

    goto :goto_2

    :cond_3
    const-string p0, "\u539f\u4e0d\u53ef\u89c1"

    goto :goto_2

    .line 2901
    :cond_4
    const-string p0, "\u672a\u627e\u5230"

    .line 2911
    :goto_2
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$000()Lswipe/LSHook$PanelManager$Slot;

    move-result-object p1

    const-string v0, "main_menu_open"

    invoke-static {p1, v0}, Lswipe/LSHook$PanelManager;->only(Lswipe/LSHook$PanelManager$Slot;Ljava/lang/String;)V

    .line 2912
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[main_menu_open] \u9690\u85cf\u952e\u76d8/\u5de5\u5177\u680f\uff1b\u624b\u5199\u952e\u76d8 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2913
    return-void
.end method

.method static synthetic lambda$installCandidateIdleSwitchWindowHook$0([Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2823
    const-string p0, "getService"

    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    invoke-static {v0, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2824
    if-nez p0, :cond_0

    .line 2825
    return-void

    .line 2830
    :cond_0
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 2831
    const-string v3, "getWindow"

    invoke-static {p0, v3, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-array v1, v1, [Ljava/lang/Object;

    .line 2830
    invoke-static {p0, v3, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2832
    if-nez p0, :cond_1

    .line 2833
    return-void

    .line 2838
    :cond_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2839
    const-string v2, "isFloatingMode"

    invoke-static {v0, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2838
    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 2840
    nop

    .line 2841
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, -0x2

    if-eqz v0, :cond_2

    move v4, v1

    goto :goto_0

    :cond_2
    move v4, v3

    :goto_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 2840
    const-string v4, "setLayout"

    invoke-static {p0, v4, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2843
    const-string p0, "swipe.BlurEffectManager"

    const-string v2, "applyBlurEffect"

    invoke-static {p0, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 2845
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[switch_window] \u540c\u6b65\u7a97\u53e3\u5e03\u5c40 floating="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\uff08setLayout "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 2846
    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " + applyBlurEffect\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2845
    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2847
    return-void
.end method

.method static synthetic lambda$installCandidateItemBackgroundHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3112
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/content/Context;

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    aget-object v2, p0, v1

    instance-of v2, v2, Ljava/lang/Number;

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 3116
    :cond_0
    aget-object v2, p0, v0

    check-cast v2, Landroid/content/Context;

    .line 3117
    aget-object p0, p0, v1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 3122
    const-string v3, "isBlurEnabled"

    const-string v4, "swipe.SwipeManager"

    const v5, 0x7f0602d7

    const-string v6, "LSHook"

    if-eq p0, v5, :cond_d

    const v7, 0x7f080144

    if-ne p0, v7, :cond_1

    goto/16 :goto_2

    .line 3145
    :cond_1
    const v5, 0x7f080139

    if-ne p0, v5, :cond_4

    .line 3146
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3147
    invoke-static {v4, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3146
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3148
    invoke-virtual {v2, p0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 3149
    if-eqz p0, :cond_2

    .line 3150
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 3151
    invoke-static {}, Lswipe/LSHook;->toolbarIconBgColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 3152
    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 3154
    :cond_2
    const-string p0, "more_candidate.seg_selected"

    invoke-static {p0}, Lswipe/LSHook;->firstTimeFor(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 3155
    const-string p0, "[pinyin9_split] blur \u5f00\uff1atab \u9009\u4e2d\u80f6\u56ca\u5df2 tint \u6210 toolbar_icon_bg \u8272\uff08\u5206\u79bb\u9762\u677f\uff09"

    invoke-static {v6, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3159
    :cond_3
    return-void

    .line 3164
    :cond_4
    const v3, 0x7f0800ea

    if-ne p0, v3, :cond_5

    .line 3165
    nop

    .line 3166
    nop

    .line 3167
    const-string v3, "bg_candidate_item_pressed"

    const v4, 0x33ffffff

    goto :goto_0

    .line 3168
    :cond_5
    const v3, 0x7f0800e8

    if-ne p0, v3, :cond_c

    .line 3169
    nop

    .line 3170
    nop

    .line 3171
    const-string v3, "bg_candidate_item_highlighted"

    const v4, -0x33b07b01    # -5.4399996E7f

    .line 3175
    :goto_0
    invoke-virtual {v2, p0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 3176
    instance-of v5, p0, Landroid/graphics/drawable/GradientDrawable;

    if-nez v5, :cond_6

    .line 3178
    return-void

    .line 3180
    :cond_6
    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 3182
    nop

    .line 3183
    const/4 v5, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v3, v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    .line 3182
    const-string v8, "swipe.ThemeManager"

    const-string v9, "getColorByConfig"

    invoke-static {v8, v9, v7}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 3184
    instance-of v8, v7, Ljava/lang/Number;

    if-eqz v8, :cond_7

    .line 3185
    move-object v9, v7

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-virtual {p0, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 3188
    :cond_7
    invoke-static {}, Lswipe/LSHook;->candidateCornerRadius()F

    move-result v9

    .line 3189
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v10, v10, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v10, v9

    invoke-virtual {p0, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 3190
    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 3192
    if-eqz v8, :cond_8

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_1

    :cond_8
    move p0, v5

    .line 3193
    :goto_1
    if-eq p0, v5, :cond_9

    if-eq p0, v4, :cond_9

    move v0, v1

    .line 3194
    :cond_9
    if-nez v0, :cond_a

    const/high16 p1, 0x40c00000    # 6.0f

    cmpl-float p1, v9, p1

    if-eqz p1, :cond_b

    :cond_a
    invoke-static {v3}, Lswipe/LSHook;->firstTimeFor(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 3195
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[candidate_item.bg] "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u8272 0x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 3196
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u5706\u89d2 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "dp\uff08\u00d7density="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 3197
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v9, p1

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3195
    invoke-static {v6, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3200
    :cond_b
    return-void

    .line 3173
    :cond_c
    return-void

    .line 3124
    :cond_d
    :goto_2
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3125
    invoke-static {v4, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 3124
    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 3129
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 3131
    if-ne p0, v5, :cond_e

    .line 3132
    const-string p1, "pinyin9_split.syllable_bg.rv"

    goto :goto_3

    .line 3133
    :cond_e
    const-string p1, "pinyin9_split.syllable_bg.item"

    .line 3134
    :goto_3
    invoke-static {p1}, Lswipe/LSHook;->firstTimeFor(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 3135
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[pinyin9_split] blur \u5f00\uff1a\u97f3\u8282\u5217\u80cc\u666f\u5df2\u6e05\u6210\u900f\u660e id=0x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 3136
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3135
    invoke-static {v6, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3139
    :cond_f
    return-void

    .line 3114
    :cond_10
    :goto_4
    return-void
.end method

.method static synthetic lambda$installCandidateItemTextColorHook$0([Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3224
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    aget-object v2, p0, v1

    instance-of v2, v2, Ljava/lang/Number;

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 3228
    :cond_0
    aget-object v2, p0, v0

    check-cast v2, Landroid/widget/TextView;

    .line 3229
    aget-object p0, p0, v1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ne p0, v1, :cond_1

    move v0, v1

    .line 3230
    :cond_1
    if-eqz v0, :cond_2

    .line 3231
    const-string p0, "candidate_item_text_highlighted"

    goto :goto_0

    .line 3232
    :cond_2
    const-string p0, "candidate_item_text_normal"

    .line 3233
    :goto_0
    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 3234
    nop

    .line 3235
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p0, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 3234
    const-string v3, "swipe.ThemeManager"

    const-string v4, "getColorByConfig"

    invoke-static {v3, v4, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 3236
    instance-of v3, v1, Ljava/lang/Number;

    if-eqz v3, :cond_3

    .line 3237
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 3238
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3239
    if-eq v1, v0, :cond_3

    invoke-static {p0}, Lswipe/LSHook;->firstTimeFor(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 3240
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[candidate_item.text] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " \u8986\u76d6\u4e3a 0x"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 3241
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\uff08\u539f 0x"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 3242
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3240
    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3245
    :cond_3
    return-void

    .line 3226
    :cond_4
    :goto_1
    return-void
.end method

.method static synthetic lambda$installCcpcToolbarInitHook$0([Ljava/lang/Object;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4423
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/view/View;

    if-nez v1, :cond_0

    .line 4424
    return-void

    .line 4426
    :cond_0
    aget-object v1, p0, v0

    check-cast v1, Landroid/view/View;

    .line 4428
    nop

    .line 4429
    const v2, 0x7f0a0187

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 4428
    const-string v3, "findViewById"

    invoke-static {v1, v3, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4430
    instance-of v4, v2, Landroid/widget/ImageView;

    if-eqz v4, :cond_1

    .line 4431
    const-string v4, "applyLogo"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "swipe.ThemeManager"

    invoke-static {v5, v4, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4434
    :cond_1
    nop

    .line 4435
    const v2, 0x7f0a0225

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 4434
    invoke-static {v1, v3, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4436
    instance-of v3, v2, Landroid/widget/RelativeLayout;

    const-string v4, "LSHook"

    if-eqz v3, :cond_2

    .line 4437
    check-cast v2, Landroid/widget/RelativeLayout;

    .line 4439
    new-instance v3, Landroid/widget/TextView;

    .line 4440
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4441
    const-string v5, "\ud83d\udd0d"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4444
    :try_start_0
    const-string v5, "swipe.ClipboardSearchButton"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 4445
    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    aget-object v8, p0, v6

    .line 4446
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    aput-object v8, v7, v0

    invoke-virtual {v5, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    aget-object p0, p0, v6

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 4447
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View$OnClickListener;

    .line 4445
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4451
    nop

    .line 4452
    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {p0, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 4454
    const/16 v5, 0xb

    invoke-virtual {p0, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 4455
    const/16 v5, 0xf

    invoke-virtual {p0, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 4456
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    .line 4460
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 4461
    invoke-virtual {v2, v3, p0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4467
    invoke-static {v2, v3}, Lswipe/LSHook;->watchSearchVisibility(Landroid/widget/RelativeLayout;Landroid/view/View;)V

    goto :goto_0

    .line 4448
    :catchall_0
    move-exception p0

    .line 4449
    const-string v0, "[ccpc] \u5efa\u641c\u7d22\u6309\u94ae\u5931\u8d25\uff08\u8df3\u8fc7\uff09"

    invoke-static {v4, v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4450
    return-void

    .line 4475
    :cond_2
    :goto_0
    invoke-static {v1}, Lswipe/LSHook;->applyCcpcButtonTint(Landroid/view/View;)V

    .line 4484
    invoke-static {v1}, Lswipe/LSHook;->hideSelectButtons(Landroid/view/View;)V

    .line 4485
    const-string p0, "[ccpc] LOGO / \u641c\u7d22\u6309\u94ae / \u5de5\u5177\u680f\u80cc\u666f\u5df2\u5904\u7406"

    invoke-static {v4, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4486
    return-void
.end method

.method static synthetic lambda$installClipboardItemTruncateHook$0([Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4389
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v1, "com.bytedance.android.input.keyboard.ClipboardHistory.ClipboardHistoryItemAdapter$ItemHolder#a"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 4390
    instance-of v1, p0, Landroid/widget/TextView;

    if-nez v1, :cond_0

    .line 4391
    return-void

    .line 4393
    :cond_0
    check-cast p0, Landroid/widget/TextView;

    .line 4394
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 4395
    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/16 v3, 0x1f4

    if-le v2, v3, :cond_1

    .line 4396
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1, v0, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "..."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4397
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[clip_item] \u663e\u793a\u622a\u65ad\u5230 500 \u5b57\uff08\u539f "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4399
    :cond_1
    return-void
.end method

.method static synthetic lambda$installClipboardLongTextFixHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4238
    const/4 v0, 0x1

    aget-object v1, p0, v0

    instance-of v1, v1, Ljava/lang/String;

    if-nez v1, :cond_0

    .line 4239
    return-void

    .line 4241
    :cond_0
    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/String;

    .line 4242
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x7d0

    if-le v0, v1, :cond_1

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    .line 4243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[clip_fix] \u8df3\u8fc7 p() \u7684 URL \u6b63\u5219\uff08\u957f\u4e14\u65e0\u70b9\u53f7\uff09\uff0clen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4244
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 4246
    :cond_1
    return-void
.end method

.method static synthetic lambda$installCommonPhraseItemClickHook$0([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4199
    const/4 v0, 0x0

    aget-object v1, p0, v0

    const-string v2, "com.bytedance.android.input.keyboard.commonphrase.g0#b"

    invoke-static {v2, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 4201
    const-string v2, "com.bytedance.android.input.keyboard.commonphrase.g0#a"

    aget-object p0, p0, v0

    invoke-static {v2, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 4203
    if-eqz v1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 4209
    :cond_0
    nop

    .line 4210
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.bytedance.android.input.keyboard.commonphrase.CommonPhraseItemAdapter$ItemHolder"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 4211
    return-void

    .line 4214
    :cond_1
    const-string v0, "moveCommonPhraseToTop"

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "swipe.ThemeManager"

    invoke-static {v2, v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4216
    const-string v0, "closeCommonPhrasePanel"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, v0, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4217
    const-string p0, "LSHook"

    const-string v0, "[common_phrase.item_click] \u7f6e\u9876 + \u5173\u9762\u677f"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4218
    return-void

    .line 4204
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$installCreateTypeFaceHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3965
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Ljava/lang/String;

    if-nez v1, :cond_0

    .line 3966
    return-void

    .line 3968
    :cond_0
    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/String;

    .line 3972
    const-string v1, ".ttf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "oimeui2023"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 3973
    const-string v1, "oimeui2025"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 3976
    :cond_1
    const-string v1, "use_system_font"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "swipe.SwipeManager"

    const-string v3, "getConfigValue"

    invoke-static {v2, v3, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 3978
    return-void

    .line 3981
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[system_font] \u8d70\u7cfb\u7edf\u5b57\u4f53: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LSHook"

    invoke-static {v2, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3982
    invoke-static {p0, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 3983
    return-void

    .line 3974
    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic lambda$installDeleteSurroundingHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 967
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 968
    const-string v0, "swipe.ClipboardSearch"

    const-string v1, "searchDelete"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 967
    invoke-virtual {p0, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 969
    const-string p0, "LSHook"

    const-string v0, "[deleteSurrounding] \u641c\u7d22\u6a21\u5f0f\uff1a\u5403\u6389\u8fd9\u6b21\u5220\u9664\uff0c\u8df3\u8fc7\u539f\u65b9\u6cd5"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 970
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 972
    :cond_0
    return-void
.end method

.method static synthetic lambda$installEmojiLayoutRefreshBgHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3826
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3827
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3826
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3828
    return-void

    .line 3830
    :cond_0
    const-string v0, "com.bytedance.android.input.keyboard.emoji.EmojiLayout#e"

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3832
    if-nez p0, :cond_1

    .line 3833
    return-void

    .line 3835
    :cond_1
    const-string v0, "getRoot"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3836
    instance-of v0, p0, Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 3837
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3838
    const-string p0, "LSHook"

    const-string v0, "[emoji] blur \u5f00\uff1a\u5df2\u6e05\u6389\u8868\u60c5\u9762\u677f\u80cc\u666f"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3840
    :cond_2
    invoke-virtual {p1, v1}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 3841
    return-void
.end method

.method static synthetic lambda$installEmojiSendButtonHook$0([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4161
    const/4 v0, 0x0

    aget-object p0, p0, v0

    .line 4162
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    .line 4163
    return-void

    .line 4165
    :cond_0
    nop

    .line 4166
    const v0, 0x7f0a01ab

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 4165
    const-string v1, "findViewById"

    invoke-static {p0, v1, v0}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 4167
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 4168
    check-cast p0, Landroid/widget/TextView;

    invoke-static {}, Lswipe/ThemeManager;->getEmojiSendTextColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4170
    :cond_1
    return-void
.end method

.method static synthetic lambda$installEmojiToolbarIconsHook$0([Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4039
    const-string v0, "swipe.ThemeManager"

    const-string v1, "getToolbarIconBgColor"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 4040
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    aget-object v2, p0, v1

    instance-of v2, v2, Landroid/view/View;

    if-nez v2, :cond_0

    goto :goto_0

    .line 4043
    :cond_0
    aget-object p0, p0, v1

    check-cast p0, Landroid/view/View;

    .line 4044
    check-cast v0, Ljava/lang/Number;

    .line 4045
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 4046
    nop

    .line 4047
    const v1, 0x7f0a0183

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 4046
    const-string v2, "findViewById"

    invoke-static {p0, v2, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 4048
    if-eqz v1, :cond_1

    .line 4049
    const v3, 0x7f0801e5

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 4050
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 4052
    :cond_1
    nop

    .line 4053
    const v1, 0x7f0a017f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 4052
    invoke-static {p0, v2, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 4054
    if-eqz v1, :cond_2

    .line 4055
    const v2, 0x7f0801e4

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 4056
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 4058
    :cond_2
    invoke-static {p0}, Lswipe/LSHook;->tintEmojiBottomRow(Landroid/view/View;)V

    .line 4059
    const-string p0, "LSHook"

    const-string v0, "[emoji.toolbar_icons] \u5173\u95ed/\u9000\u683c\u952e\u80cc\u666f\u5df2\u8d34 toolbar_icon_bg \u8272"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4060
    return-void

    .line 4041
    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic lambda$installHandwriteTextKeyFontHook$0([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4005
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/view/View;

    if-nez v1, :cond_0

    .line 4006
    return-void

    .line 4008
    :cond_0
    const-string v1, "swipe.SwipeManager"

    const-string v2, "getPinyinTypeface"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 4009
    instance-of v2, v1, Landroid/graphics/Typeface;

    if-nez v2, :cond_1

    .line 4010
    return-void

    .line 4012
    :cond_1
    aget-object p0, p0, v0

    check-cast p0, Landroid/view/View;

    .line 4013
    const v0, 0x7f0a04b4

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 4014
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 4015
    check-cast p0, Landroid/widget/TextView;

    check-cast v1, Landroid/graphics/Typeface;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 4017
    :cond_2
    return-void
.end method

.method static synthetic lambda$installHandwritingLookupClearBgHook$0([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4700
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-static {p0}, Lswipe/LSHook;->clearHandwritingLookupBg(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installHandwritingLookupClearBgHook$1([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4712
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-static {p0}, Lswipe/LSHook;->clearHandwritingLookupBg(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installImeNavBarTransparencyHook$0([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4865
    const-string p0, "swipe.BlurEffectManager"

    const-string v0, "applyNavigationBarTransparency"

    invoke-static {p0, v0}, Lswipe/LSHook;->callAppStatic(Ljava/lang/String;Ljava/lang/String;)V

    .line 4866
    const-string p0, "nav_bar"

    invoke-static {p0}, Lswipe/LSHook;->firstTimeFor(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 4867
    const-string p0, "LSHook"

    const-string v0, "[nav_bar] \u8bbe\u5b8c\u5bfc\u822a\u680f\u989c\u8272\u540e\u91cd\u65b0\u8d34\u900f\u660e"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4869
    :cond_0
    return-void
.end method

.method static synthetic lambda$installImeOnConfigurationChangedHook$0([Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4891
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/content/Context;

    if-nez v1, :cond_0

    .line 4892
    return-void

    .line 4894
    :cond_0
    aget-object v1, p0, v0

    check-cast v1, Landroid/content/Context;

    .line 4895
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v0

    .line 4897
    :goto_0
    aget-object p0, p0, v0

    new-array v2, v0, [Ljava/lang/Object;

    .line 4898
    const-string v3, "getWindow"

    invoke-static {p0, v3, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-array v0, v0, [Ljava/lang/Object;

    .line 4897
    invoke-static {p0, v3, v0}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 4899
    if-nez p0, :cond_2

    .line 4900
    return-void

    .line 4902
    :cond_2
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 4903
    const-string v2, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v3, "isFloatingMode"

    invoke-static {v2, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 4902
    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 4904
    const/4 v2, -0x1

    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    move v3, v2

    goto :goto_1

    :cond_3
    const/4 v3, -0x2

    .line 4905
    :goto_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "setLayout"

    invoke-static {p0, v4, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4906
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[on_config_changed] "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz v1, :cond_4

    const-string v1, "landscape"

    goto :goto_2

    :cond_4
    const-string v1, "portrait"

    :goto_2
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " floating="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u2192 setLayout(-1,"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4908
    return-void
.end method

.method static synthetic lambda$installImeOnConfigureWindowHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6702
    const/4 v0, 0x0

    aget-object v1, p0, v0

    new-array v2, v0, [Ljava/lang/Object;

    .line 6703
    const-string v3, "getWindow"

    invoke-static {v1, v3, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    .line 6702
    invoke-static {v1, v3, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 6704
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 6705
    invoke-virtual {p1, v2}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 6706
    return-void

    .line 6709
    :cond_0
    const-string v3, "getDecorView"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v1, v3, v4}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "getParent"

    new-array v5, v0, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 6711
    invoke-virtual {p1, v2}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 6712
    return-void

    .line 6715
    :cond_1
    const-string v3, "getAttributes"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v1, v3, v4}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 6716
    instance-of v4, v3, Landroid/view/WindowManager$LayoutParams;

    const/4 v5, 0x1

    const/4 v6, -0x1

    if-eqz v4, :cond_2

    check-cast v3, Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ne v3, v6, :cond_2

    move v3, v5

    goto :goto_0

    :cond_2
    move v3, v0

    .line 6719
    :goto_0
    if-nez v3, :cond_6

    .line 6720
    aget-object p0, p0, v0

    check-cast p0, Landroid/content/Context;

    .line 6721
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne p0, v3, :cond_3

    move v0, v5

    .line 6722
    :cond_3
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6723
    const-string v3, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v4, "isFloatingMode"

    invoke-static {v3, v4}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 6722
    invoke-virtual {p0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 6724
    if-eqz v0, :cond_4

    if-eqz p0, :cond_4

    move v3, v6

    goto :goto_1

    :cond_4
    const/4 v3, -0x2

    .line 6725
    :goto_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "setLayout"

    invoke-static {v1, v5, v4}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6726
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[on_configure_window] "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_5

    const-string v0, "landscape"

    goto :goto_2

    :cond_5
    const-string v0, "portrait"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " floating="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u2192 setLayout(-1,"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6730
    :cond_6
    invoke-virtual {p1, v2}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 6731
    return-void
.end method

.method static synthetic lambda$installImeOnKeyDownHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3616
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x1

    aget-object v2, p0, v1

    const/4 v3, 0x2

    aget-object v3, p0, v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "swipe.ClipboardSearch"

    const-string v4, "handleSearchKey"

    invoke-static {v3, v4, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3618
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[on_key_down] \u526a\u8d34\u677f\u641c\u7d22\u6a21\u5f0f\uff1a\u5403\u6389\u6309\u952e keyCode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object p0, p0, v1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3619
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 3621
    :cond_0
    return-void
.end method

.method static synthetic lambda$installImeOnStartInputViewTailHook$0([Ljava/lang/Object;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4942
    const-string p0, "osiv_tail"

    invoke-static {p0}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 4944
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/LSHook$PanelManager;->searchMode:Z

    .line 4946
    sput-boolean v0, Lswipe/LSHook$PanelManager;->phraseEditMode:Z

    .line 4958
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "applySkinColorOverridesIfNeeded"

    const-string v3, "swipe.SwipeManager"

    invoke-static {v3, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "getKeyboardJni"

    const-string v4, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v5, "LSHook"

    if-eqz v1, :cond_0

    .line 4960
    const-string v1, "com.bytedance.android.input.basic.IAppGlobals#a"

    invoke-static {v1}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 4962
    invoke-static {v4, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 4963
    if-eqz v1, :cond_0

    if-eqz v6, :cond_0

    .line 4965
    new-array v7, v0, [Ljava/lang/Object;

    const-string v8, "com.bytedance.android.input.basic.AppGlobalsImpl#B"

    invoke-static {v8, v1, v7}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 4967
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v9

    .line 4968
    const-string v10, "monetRestyleToggle"

    invoke-static {v3, v10, v9}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 4967
    const-string v9, "updateColorSchemeConf"

    invoke-static {v6, v9, v3}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4969
    new-array v3, v0, [Ljava/lang/Object;

    .line 4970
    invoke-static {v8, v1, v3}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 4969
    invoke-static {v6, v9, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4971
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[on_start_input_view.restyle] \u76ae\u80a4\u8272\u6709\u53d8\u5316 \u2192 \u91cd\u63a8 + \u6765\u56de\u5207\u65b9\u6848 conf="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4975
    :cond_0
    nop

    .line 4976
    const-string v1, "swipe.ThemeManager"

    const-string v3, "hasClipboardCandidate"

    invoke-static {v1, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 4975
    const-string v6, "setClipboardCandidateVisible"

    invoke-static {v1, v6, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4978
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v6, "isMainMenuOpen"

    invoke-static {v1, v6}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 4979
    const-string v3, "[on_start_input_view_tail] \u2192 menu=true\uff1a\u6e05\u6807\u5fd7 + \u6062\u590d\u952e\u76d8"

    invoke-static {v5, v3}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4980
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v6, v3}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 4982
    invoke-static {p0}, Lswipe/LSHook;->restoreUiState(Ljava/lang/String;)V

    .line 5001
    :cond_1
    invoke-static {v4, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 5002
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-array v0, v0, [Ljava/lang/Object;

    .line 5003
    const-string v2, "isHandwritingLookupActive"

    invoke-static {p0, v2, v0}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 5002
    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 5004
    return-void

    .line 5007
    :cond_2
    const-string p0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {p0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 5008
    const-string v0, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 5009
    if-eqz p0, :cond_3

    .line 5012
    const-string v0, "[on_start_input_view_tail] \u624b\u5199\u627e\u5b57\u6fc0\u6d3b \u2192 \u5173\u9762\u677f\u56de\u4e3b\u952e\u76d8"

    invoke-static {v5, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5013
    invoke-static {p0}, Lswipe/LSHook;->logVisibleChildren(Ljava/lang/Object;)V

    .line 5014
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K"

    invoke-static {v1, p0, v0}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5016
    :cond_3
    return-void
.end method

.method static synthetic lambda$installImeOnViewClickedFixStaleHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6324
    const-string p0, "wordSegToolbar"

    const-string p1, "swipe.ThemeManager"

    invoke-static {p1, p0}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 6325
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6326
    const-string v1, "wordSegActive"

    invoke-static {p1, v1}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 6325
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 6332
    if-nez p0, :cond_0

    if-nez v0, :cond_0

    .line 6333
    return-void

    .line 6336
    :cond_0
    const-string v0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {v0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 6337
    if-eqz v0, :cond_1

    .line 6338
    const-string v1, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v1, v0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 6340
    if-eqz v0, :cond_1

    .line 6341
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#V0"

    invoke-static {v1, v0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 6343
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/View;

    .line 6344
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 6345
    return-void

    .line 6349
    :cond_1
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_2

    .line 6350
    check-cast p0, Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 6352
    :cond_2
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "hasClipboardCandidate"

    invoke-static {p1, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 6353
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v0, "showToolbar"

    invoke-static {p1, v0, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6362
    :cond_3
    const-string p0, "ovc_fix_stale"

    invoke-static {p0}, Lswipe/LSHook;->restoreUiState(Ljava/lang/String;)V

    .line 6363
    const-string p0, "LSHook"

    const-string p1, "[on_view_clicked] \u4fee\u6389 wordSegToolbar \u6b8b\u7559\uff08\u9762\u677f\u5df2\u4e0d\u5728\uff09"

    invoke-static {p0, p1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6364
    return-void
.end method

.method static synthetic lambda$installImeOnViewClickedFixStaleHook$1([Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6371
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x1

    aget-object v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6372
    return-void

    .line 6374
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    aget-object p0, p0, v1

    const-string v2, "isInputViewShown"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 6375
    return-void

    .line 6378
    :cond_1
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "swipe.ThemeManager"

    const-string v2, "isMainMenuOpen"

    invoke-static {v0, v2}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 6379
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v2, p0}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 6381
    const-string p0, "ovc_restore"

    invoke-static {p0}, Lswipe/LSHook;->restoreUiState(Ljava/lang/String;)V

    .line 6384
    :cond_2
    nop

    .line 6385
    const-string p0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {p0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 6384
    const-string v0, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 6386
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#V0"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 6387
    if-eqz p0, :cond_3

    .line 6388
    const-string v0, "com.bytedance.android.input.keyboard.handwriting.HandWritingLookupBoardView#w"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "invoke"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6391
    :cond_3
    return-void
.end method

.method static synthetic lambda$installInputViewHideTopBorderHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3654
    const-string v0, "hide_top_border"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "swipe.SwipeManager"

    const-string v2, "getConfigValue"

    invoke-static {v1, v2, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3656
    return-void

    .line 3658
    :cond_0
    const-string v0, "com.bytedance.android.input.keyboard.InputView#f"

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3660
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_1

    .line 3661
    return-void

    .line 3663
    :cond_1
    check-cast p0, Landroid/view/View;

    .line 3664
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 3665
    if-eqz v0, :cond_2

    .line 3666
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 3667
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3669
    :cond_2
    const-string p0, "LSHook"

    const-string v0, "[hide_top_border] \u9876\u680f\u9ad8\u5ea6\u7f6e 0\uff08\u8df3\u8fc7\u539f setVisibility\uff09"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3670
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 3671
    return-void
.end method

.method static synthetic lambda$installInputViewRootAttachBgHook$0([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3791
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x1

    aget-object v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3792
    return-void

    .line 3794
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3795
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3794
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3796
    return-void

    .line 3798
    :cond_1
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v1, "E"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 3799
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    .line 3800
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3801
    const-string p0, "LSHook"

    const-string v0, "[attach_bg] blur \u5f00 \u2192 \u6e05\u6389 InputViewRoot.E \u80cc\u666f\u8272"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3803
    :cond_2
    return-void
.end method

.method static synthetic lambda$installIvrAsrLongPressHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6137
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v0, 0x1

    aget-object v0, p0, v0

    invoke-virtual {p1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 6138
    return-void

    .line 6141
    :cond_0
    const-string p1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#W0"

    const/4 v0, 0x0

    aget-object v1, p0, v0

    invoke-static {p1, v1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 6143
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 6144
    if-nez v1, :cond_1

    .line 6146
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6147
    const-string v2, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v3, "getKeyboardJni"

    invoke-static {v2, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    .line 6146
    const-string v4, "isHandwritingLookupActive"

    invoke-static {v2, v4, v3}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 6150
    :cond_1
    if-eqz v1, :cond_2

    .line 6152
    aget-object p0, p0, v0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K"

    invoke-static {v1, p0, v0}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6154
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[asr_long_press] \u624b\u5199\u627e\u5b57\u9762\u677f\u5728\u663e\u793a \u2192 \u5148\u5173\u6389\uff08W0="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6156
    :cond_2
    return-void
.end method

.method static synthetic lambda$installIvrEmojiShowHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6821
    const-string p1, "emoji.a2"

    invoke-static {p1}, Lswipe/LSHook;->calibrateWordSegFlags(Ljava/lang/String;)V

    .line 6823
    invoke-static {p1}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 6826
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v0, 0x1

    aget-object v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    aget-object p1, p0, v1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_0

    .line 6827
    aget-object p1, p0, v1

    check-cast p1, Landroid/view/View;

    new-instance v2, Lswipe/LSHook$129;

    invoke-direct {v2}, Lswipe/LSHook$129;-><init>()V

    invoke-virtual {p1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 6831
    :cond_0
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object v0, p0, v0

    invoke-virtual {p1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    aget-object p1, p0, v1

    instance-of p1, p1, Landroid/view/View;

    if-nez p1, :cond_1

    goto :goto_1

    .line 6836
    :cond_1
    :try_start_0
    const-string p1, "swipe.DelayedHideToolbar"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 6837
    aget-object p0, p0, v1

    check-cast p0, Landroid/view/View;

    new-array v0, v1, [Ljava/lang/Class;

    .line 6838
    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    .line 6837
    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6841
    goto :goto_0

    .line 6839
    :catchall_0
    move-exception p0

    .line 6840
    const-string p1, "LSHook"

    const-string v0, "[emoji_show] post DelayedHideToolbar \u5931\u8d25"

    invoke-static {p1, v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6842
    :goto_0
    return-void

    .line 6832
    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic lambda$installIvrEmojiShowHook$1()V
    .locals 0

    .line 6828
    invoke-static {}, Lswipe/LSHook;->closeLookupIfOverlappingKeyboard()V

    return-void
.end method

.method static synthetic lambda$installIvrRefreshImageBgHook$0([Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6197
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    aget-object v2, p0, v1

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#Y"

    invoke-static {v4, v2, v3}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6199
    return-void

    .line 6201
    :cond_0
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#a"

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 6203
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_1

    .line 6204
    return-void

    .line 6206
    :cond_1
    check-cast p0, Landroid/widget/ImageView;

    .line 6207
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6208
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 6207
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6210
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 6215
    :cond_2
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 6216
    const v1, 0x7f080509

    invoke-virtual {v0, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 6215
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6218
    :goto_0
    return-void
.end method

.method static synthetic lambda$installIvrSetImageBgHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7046
    new-instance p1, Lswipe/LSHook$IvrBgState;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lswipe/LSHook$IvrBgState;-><init>(Lswipe/LSHook$1;)V

    .line 7047
    sget-object v1, Lswipe/LSHook;->IVRBG_STATES:Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 7048
    const/4 v1, 0x0

    aget-object v2, p0, v1

    instance-of v2, v2, Landroid/view/View;

    if-nez v2, :cond_0

    .line 7049
    return-void

    .line 7051
    :cond_0
    aget-object p0, p0, v1

    .line 7052
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#a"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 7053
    instance-of v3, v2, Landroid/widget/ImageView;

    if-nez v3, :cond_1

    .line 7054
    return-void

    .line 7057
    :cond_1
    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#O0"

    invoke-static {v3, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 7059
    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_2

    check-cast v3, Landroid/view/View;

    .line 7060
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2

    .line 7061
    return-void

    .line 7064
    :cond_2
    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p1, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    .line 7066
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 7067
    const-string v3, "swipe.SwipeManager"

    const-string v4, "isBlurEnabled"

    invoke-static {v3, v4}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 7066
    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 7068
    const-string v4, "custom_keyboard_bg"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 7069
    const-string v5, "getConfigValue"

    invoke-static {v3, v5, v4}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 7068
    const-string v5, "true"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 7071
    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-nez v4, :cond_3

    .line 7072
    iput v5, p1, Lswipe/LSHook$IvrBgState;->mode:I

    .line 7073
    invoke-static {v1, p0, v0}, Lswipe/LSHook;->setAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 7074
    iput-boolean v5, p1, Lswipe/LSHook$IvrBgState;->fieldNulled:Z

    .line 7075
    return-void

    .line 7077
    :cond_3
    if-nez v4, :cond_4

    .line 7078
    return-void

    .line 7081
    :cond_4
    const-string v2, "getWallpaperVideoPath"

    invoke-static {v3, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 7082
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_5

    .line 7083
    const/4 v3, 0x3

    iput v3, p1, Lswipe/LSHook$IvrBgState;->mode:I

    .line 7084
    check-cast v2, Ljava/lang/String;

    iput-object v2, p1, Lswipe/LSHook$IvrBgState;->videoPath:Ljava/lang/String;

    .line 7085
    invoke-static {v1, p0, v0}, Lswipe/LSHook;->setAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 7086
    iput-boolean v5, p1, Lswipe/LSHook$IvrBgState;->fieldNulled:Z

    .line 7087
    return-void

    .line 7089
    :cond_5
    invoke-static {}, Lswipe/LSHook;->loadWallpaperOrNull()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 7090
    if-nez v2, :cond_6

    .line 7091
    return-void

    .line 7093
    :cond_6
    const/4 v3, 0x2

    iput v3, p1, Lswipe/LSHook$IvrBgState;->mode:I

    .line 7094
    iput-object v2, p1, Lswipe/LSHook$IvrBgState;->wallpaper:Landroid/graphics/drawable/Drawable;

    .line 7095
    invoke-static {v1, p0, v0}, Lswipe/LSHook;->setAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 7096
    iput-boolean v5, p1, Lswipe/LSHook$IvrBgState;->fieldNulled:Z

    .line 7097
    return-void
.end method

.method static synthetic lambda$installIvrSetImageBgHook$1([Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7099
    sget-object v0, Lswipe/LSHook;->IVRBG_STATES:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    sget-object v0, Lswipe/LSHook;->IVRBG_STATES:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lswipe/LSHook$IvrBgState;

    .line 7100
    :goto_0
    if-eqz v0, :cond_8

    iget-object v2, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    if-nez v2, :cond_1

    goto/16 :goto_2

    .line 7104
    :cond_1
    iget-boolean v2, v0, Lswipe/LSHook$IvrBgState;->fieldNulled:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    aget-object v2, p0, v3

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_2

    .line 7105
    aget-object p0, p0, v3

    iget-object v2, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    const-string v4, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#a"

    invoke-static {v4, p0, v2}, Lswipe/LSHook;->setAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 7107
    :cond_2
    iget p0, v0, Lswipe/LSHook$IvrBgState;->mode:I

    if-nez p0, :cond_3

    .line 7108
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    invoke-static {p0, v1}, Lswipe/LSHook;->applyWallpaperVideo(Landroid/view/View;Ljava/lang/String;)V

    .line 7109
    return-void

    .line 7111
    :cond_3
    iget p0, v0, Lswipe/LSHook$IvrBgState;->mode:I

    const/4 v2, 0x1

    const-string v4, "LSHook"

    if-ne p0, v2, :cond_4

    .line 7112
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    invoke-static {p0, v1}, Lswipe/LSHook;->applyWallpaperVideo(Landroid/view/View;Ljava/lang/String;)V

    .line 7113
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 7114
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7115
    const-string p0, "[ivr.set_image_bg] blur \u5f00 + \u9759\u6001\u5173\uff1a\u56fe\u7247\u80cc\u666f\u5df2\u6e05\u6389"

    invoke-static {v4, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 7116
    :cond_4
    iget p0, v0, Lswipe/LSHook$IvrBgState;->mode:I

    const/4 v2, 0x2

    if-ne p0, v2, :cond_6

    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->wallpaper:Landroid/graphics/drawable/Drawable;

    if-eqz p0, :cond_6

    .line 7117
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    invoke-static {p0, v1}, Lswipe/LSHook;->applyWallpaperVideo(Landroid/view/View;Ljava/lang/String;)V

    .line 7118
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    iget-object v1, v0, Lswipe/LSHook$IvrBgState;->wallpaper:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7119
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->wallpaper:Landroid/graphics/drawable/Drawable;

    instance-of p0, p0, Landroid/graphics/drawable/AnimatedImageDrawable;

    if-eqz p0, :cond_5

    .line 7120
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->wallpaper:Landroid/graphics/drawable/Drawable;

    check-cast p0, Landroid/graphics/drawable/AnimatedImageDrawable;

    .line 7122
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/graphics/drawable/AnimatedImageDrawable;->setRepeatCount(I)V

    .line 7123
    invoke-virtual {p0}, Landroid/graphics/drawable/AnimatedImageDrawable;->start()V

    .line 7125
    :cond_5
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7126
    const-string p0, "[ivr.set_image_bg] \u9759\u6001\u58c1\u7eb8\u5df2\u8d34\u4e0a\uff08centerCrop\uff09"

    invoke-static {v4, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 7127
    :cond_6
    iget p0, v0, Lswipe/LSHook$IvrBgState;->mode:I

    const/4 v2, 0x3

    if-ne p0, v2, :cond_7

    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->videoPath:Ljava/lang/String;

    if-eqz p0, :cond_7

    .line 7128
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 7129
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7130
    iget-object p0, v0, Lswipe/LSHook$IvrBgState;->view:Landroid/widget/ImageView;

    iget-object v0, v0, Lswipe/LSHook$IvrBgState;->videoPath:Ljava/lang/String;

    invoke-static {p0, v0}, Lswipe/LSHook;->applyWallpaperVideo(Landroid/view/View;Ljava/lang/String;)V

    .line 7132
    :cond_7
    :goto_1
    return-void

    .line 7101
    :cond_8
    :goto_2
    return-void
.end method

.method static synthetic lambda$installIvrToolboxItemHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 5883
    const/4 p1, 0x1

    aget-object v0, p0, p1

    instance-of v0, v0, Ljava/lang/Enum;

    if-nez v0, :cond_0

    .line 5884
    return-void

    .line 5886
    :cond_0
    aget-object v0, p0, p1

    check-cast v0, Ljava/lang/Enum;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    .line 5887
    aget-object p0, p0, p1

    invoke-static {p0}, Lswipe/LSHook;->tbActionName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 5888
    if-nez p0, :cond_1

    .line 5889
    return-void

    .line 5902
    :cond_1
    sget-object p1, Lswipe/LSHook;->TB_KEEP_MENU_FLAG:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 5903
    const-string p1, "isMainMenuOpen"

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v2, "swipe.ThemeManager"

    invoke-static {v2, p1, v1}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 5904
    const-string p1, "CUSTOMIZE_TOOLBAR"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 5905
    const-string p1, "isHandwriteBeforeMenu"

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, p1, v1}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 5908
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[toolbox_item] before "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "(ord="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5909
    return-void
.end method

.method static synthetic lambda$installIvrToolboxItemHook$1([Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 5911
    const/4 v0, 0x1

    aget-object v1, p0, v0

    instance-of v1, v1, Ljava/lang/Enum;

    if-nez v1, :cond_0

    .line 5912
    return-void

    .line 5914
    :cond_0
    aget-object v1, p0, v0

    check-cast v1, Ljava/lang/Enum;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    .line 5915
    aget-object v0, p0, v0

    invoke-static {v0}, Lswipe/LSHook;->tbActionName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 5916
    if-nez v0, :cond_1

    .line 5917
    return-void

    .line 5920
    :cond_1
    const-string v2, "HANDWRITING_LOOKUP"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 5921
    aget-object v2, p0, v4

    invoke-static {v3, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lswipe/LSHook;->hideView(Ljava/lang/Object;)V

    .line 5924
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v6, "showToolbar"

    invoke-static {v5, v6, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5940
    :cond_2
    const-string v2, "CUSTOMIZE_TOOLBAR"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S0"

    if-eqz v2, :cond_3

    .line 5941
    aget-object v2, p0, v4

    invoke-static {v3, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lswipe/LSHook;->hideView(Ljava/lang/Object;)V

    .line 5942
    aget-object v2, p0, v4

    invoke-static {v5, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lswipe/LSHook;->hideView(Ljava/lang/Object;)V

    goto :goto_0

    .line 5943
    :cond_3
    sget-object v2, Lswipe/LSHook;->TB_HIDE_HW_ONLY:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 5944
    aget-object v2, p0, v4

    invoke-static {v5, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lswipe/LSHook;->hideView(Ljava/lang/Object;)V

    .line 5946
    :cond_4
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[toolbox_item] after "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "(ord="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LSHook"

    invoke-static {v1, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5947
    aget-object p0, p0, v4

    invoke-static {p0}, Lswipe/LSHook;->logVisibleChildren(Ljava/lang/Object;)V

    .line 5948
    return-void
.end method

.method static synthetic lambda$installIvrToolboxShowHideHook$0([Ljava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6238
    const-string v0, "toolbox_show"

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 6240
    const/4 v1, 0x0

    aget-object v2, p0, v1

    const-string v3, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#Y0"

    invoke-static {v3, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 6241
    return-void

    .line 6244
    :cond_0
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x2

    aget-object v4, p0, v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "isMainMenuOpen"

    const-string v5, "swipe.ThemeManager"

    if-eqz v2, :cond_4

    .line 6250
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6251
    const-string v6, "swipe.SwipeManager"

    const-string v7, "isBlurEnabled"

    invoke-static {v6, v7}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 6250
    invoke-virtual {v2, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 6252
    aget-object v2, p0, v1

    invoke-static {v3, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 6254
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 6255
    check-cast v2, Landroid/view/ViewGroup;

    .line 6256
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_1

    .line 6257
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lswipe/LSHook;->setBackgroundNull(Ljava/lang/Object;)V

    .line 6259
    :cond_1
    const v3, 0x7f0a0807

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lswipe/LSHook;->setBackgroundNull(Ljava/lang/Object;)V

    .line 6261
    const v3, 0x7f0a0803

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lswipe/LSHook;->setBackgroundNull(Ljava/lang/Object;)V

    .line 6270
    :cond_2
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v4, v2}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 6271
    const-string v2, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    aget-object p0, p0, v1

    invoke-static {v2, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 6273
    instance-of p0, p0, Landroid/view/View;

    if-eqz p0, :cond_3

    .line 6274
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v2, "showToolbar"

    invoke-static {v1, v2, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6279
    :cond_3
    invoke-static {}, Lswipe/LSHook$PanelManager;->access$000()Lswipe/LSHook$PanelManager$Slot;

    move-result-object p0

    invoke-static {p0, v0}, Lswipe/LSHook$PanelManager;->only(Lswipe/LSHook$PanelManager$Slot;Ljava/lang/String;)V

    .line 6280
    goto :goto_0

    .line 6285
    :cond_4
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v4}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 6286
    const-string v0, "toolbox_hide"

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Lswipe/LSHook;->restoreToolboxUi(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 6288
    :cond_5
    const-string v0, "LSHook"

    const-string v2, "[toolbox_show] \u2192 menu=false\uff1a\u8df3\u8fc7\u6062\u590d\u952e\u76d8"

    invoke-static {v0, v2}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6289
    aget-object p0, p0, v1

    invoke-static {p0}, Lswipe/LSHook;->restoreHandwriteBeforeMenu(Ljava/lang/Object;)V

    .line 6292
    :goto_0
    return-void
.end method

.method static synthetic lambda$installKeyboardViewBubbleCornerHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1760
    invoke-static {p0}, Lswipe/LSHook;->cornerRadius2([Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewBubbleCornerHooks$1([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1769
    invoke-static {p0}, Lswipe/LSHook;->cornerRadius2([Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewClipHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1779
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lswipe/LSHook;->M_JELLY_SHOULD_SKIP_CLIP:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    aget-object v2, p0, v2

    const/4 v3, 0x2

    aget-object v3, p0, v3

    const/4 v4, 0x3

    aget-object v4, p0, v4

    const/4 v5, 0x4

    aget-object v5, p0, v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "swipe.JellyHelper"

    const-string v4, "shouldSkipClip"

    invoke-static {v1, v3, v4, v2}, Lswipe/LSHook;->invokeStatic(Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1781
    return-void

    .line 1784
    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v0, "mCurrentCanvas"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1785
    instance-of v0, p0, Landroid/graphics/Canvas;

    if-eqz v0, :cond_1

    .line 1786
    check-cast p0, Landroid/graphics/Canvas;

    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 1788
    :cond_1
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 1789
    return-void
.end method

.method static synthetic lambda$installKeyboardViewClipHooks$1([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1806
    const/4 p1, 0x1

    aget-object v0, p0, p1

    if-eqz v0, :cond_3

    const/16 v0, 0x8

    aget-object v1, p0, v0

    if-nez v1, :cond_0

    goto :goto_1

    .line 1809
    :cond_0
    const/4 v1, 0x0

    aget-object v2, p0, v1

    aget-object v3, p0, p1

    aget-object v0, p0, v0

    const/4 v4, 0x3

    aget-object v5, p0, v4

    invoke-static {v2, v3, v0, v5}, Lswipe/LSHook;->prepareSwipeSymbol(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 1810
    if-eqz v0, :cond_2

    array-length v2, v0

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    goto :goto_0

    .line 1813
    :cond_1
    aget-object v1, v0, v1

    aput-object v1, p0, p1

    .line 1814
    aget-object p1, v0, p1

    aput-object p1, p0, v4

    .line 1815
    return-void

    .line 1811
    :cond_2
    :goto_0
    return-void

    .line 1807
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$installKeyboardViewClipHooks$2([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1826
    const-string p0, "swipe.ThemeManager"

    const-string p1, "resetKeyRects"

    invoke-static {p0, p1}, Lswipe/LSHook;->callAppStatic(Ljava/lang/String;Ljava/lang/String;)V

    .line 1829
    const-string p0, "swipe.NativeManager"

    const-string p1, "notifyKeyboardRebuilt"

    invoke-static {p0, p1}, Lswipe/LSHook;->callAppStatic(Ljava/lang/String;Ljava/lang/String;)V

    .line 1830
    return-void
.end method

.method static synthetic lambda$installKeyboardViewClipHooks$3([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1844
    const/4 p1, 0x0

    :try_start_0
    aget-object v0, p0, p1

    instance-of v0, v0, Landroid/view/View;

    if-nez v0, :cond_0

    .line 1845
    return-void

    .line 1847
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1848
    aget-object p0, p0, p1

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1849
    aget p0, v0, p1

    sget v1, Lswipe/LSHook;->sLastViewX:I

    const/4 v2, 0x1

    if-ne p0, v1, :cond_1

    aget p0, v0, v2

    sget v1, Lswipe/LSHook;->sLastViewY:I

    if-eq p0, v1, :cond_2

    .line 1850
    :cond_1
    const-string p0, "LSHook"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[space_longpress] \u60ac\u6d6e\u7a97\u4f4d\u79fb viewLoc=("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, v0, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ") \u2192 notifyKeyboardRebuilt"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1852
    const-string p0, "swipe.NativeManager"

    const-string v1, "notifyKeyboardRebuilt"

    invoke-static {p0, v1}, Lswipe/LSHook;->callAppStatic(Ljava/lang/String;Ljava/lang/String;)V

    .line 1853
    aget p0, v0, p1

    sput p0, Lswipe/LSHook;->sLastViewX:I

    .line 1854
    aget p0, v0, v2

    sput p0, Lswipe/LSHook;->sLastViewY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1857
    :cond_2
    goto :goto_0

    .line 1856
    :catchall_0
    move-exception p0

    .line 1858
    :goto_0
    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1635
    const/4 p1, 0x3

    aget-object p0, p0, p1

    invoke-static {p0}, Lswipe/LSHook;->jellyStartRect(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$1([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1636
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$10([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1702
    const/4 p1, 0x1

    const/4 v0, 0x2

    const/4 v1, 0x3

    const/4 v2, 0x4

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/LSHook;->jellyStart([Ljava/lang/Object;IIII)V

    .line 1703
    const/4 v3, 0x5

    invoke-static {p0, v3}, Lswipe/LSHook;->cornerRadius4([Ljava/lang/Object;I)V

    .line 1704
    aget-object v4, p0, p1

    aget-object v5, p0, v0

    aget-object v6, p0, v1

    aget-object v7, p0, v2

    invoke-static {v4, v5, v6, v7}, Lswipe/ThemeManager;->recordDrawRect(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1709
    const/4 v4, 0x0

    aget-object v5, p0, v4

    aget-object v6, p0, p1

    aget-object v7, p0, v0

    aget-object v8, p0, v1

    aget-object v9, p0, v2

    aget-object p0, p0, v3

    check-cast p0, Ljava/lang/Number;

    .line 1710
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v10

    .line 1709
    invoke-static/range {v5 .. v10}, Lswipe/Key3DEffect;->drawKeyBackdrop(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;F)V

    .line 1711
    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$11([Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1713
    const/4 v0, 0x0

    aget-object v1, p0, v0

    const/4 v0, 0x1

    aget-object v2, p0, v0

    const/4 v0, 0x2

    aget-object v3, p0, v0

    const/4 v0, 0x3

    aget-object v4, p0, v0

    const/4 v0, 0x4

    aget-object v5, p0, v0

    const/4 v0, 0x5

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/Number;

    .line 1714
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v6

    .line 1713
    invoke-static/range {v1 .. v6}, Lswipe/Key3DEffect;->drawKeyStroke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;F)V

    .line 1715
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    .line 1716
    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$12([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1724
    const/4 p1, 0x3

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {p0, v1, v2, p1, v0}, Lswipe/LSHook;->jellyStart([Ljava/lang/Object;IIII)V

    .line 1725
    invoke-static {p0}, Lswipe/LSHook;->cornerRadiusFill4([Ljava/lang/Object;)V

    .line 1726
    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$13([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1727
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$14([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1735
    const/4 p1, 0x3

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {p0, v1, v2, p1, v0}, Lswipe/LSHook;->jellyStart([Ljava/lang/Object;IIII)V

    .line 1736
    invoke-static {p0}, Lswipe/LSHook;->cornerRadiusFill1([Ljava/lang/Object;)V

    .line 1737
    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$15([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1738
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$16([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1745
    const/4 p1, 0x3

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {p0, v1, v2, p1, v0}, Lswipe/LSHook;->jellyStart([Ljava/lang/Object;IIII)V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$17([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1746
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$2([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1646
    const/16 p1, 0xb

    aget-object p0, p0, p1

    invoke-static {p0}, Lswipe/LSHook;->jellyStartRect(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$3([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1647
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$4([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1655
    const/4 v0, 0x1

    aget-object v1, p0, v0

    const/4 v2, 0x2

    aget-object v3, p0, v2

    const/4 v4, 0x3

    aget-object v5, p0, v4

    const/4 v6, 0x4

    aget-object v7, p0, v6

    invoke-static {v1, v3, v5, v7}, Lswipe/ThemeManager;->recordBorderRect(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1666
    invoke-static {}, Lswipe/Key3DEffect;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1667
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 1669
    :cond_0
    invoke-static {p0, v0, v2, v4, v6}, Lswipe/LSHook;->jellyStart([Ljava/lang/Object;IIII)V

    .line 1670
    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$5([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1671
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$6([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1679
    const/4 p1, 0x3

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {p0, v1, v2, p1, v0}, Lswipe/LSHook;->jellyStart([Ljava/lang/Object;IIII)V

    .line 1680
    const/4 p1, 0x5

    invoke-static {p0, p1}, Lswipe/LSHook;->cornerRadius4([Ljava/lang/Object;I)V

    .line 1681
    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$7([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1682
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$8([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1689
    const/16 p1, 0x9

    aget-object p0, p0, p1

    invoke-static {p0}, Lswipe/LSHook;->jellyStartRect(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installKeyboardViewDrawHooks$9([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1691
    const/4 v0, 0x0

    aget-object v0, p0, v0

    const/4 v1, 0x1

    aget-object v1, p0, v1

    const/16 v2, 0x9

    aget-object p0, p0, v2

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->drawSwipeLabel(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1692
    invoke-static {}, Lswipe/LSHook;->jellyEnd()V

    .line 1693
    return-void
.end method

.method static synthetic lambda$installMiscHooks$0([Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1888
    invoke-static {}, Lswipe/LSHook$PanelManager;->interesting()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1889
    const-string p0, "ovc_sel"

    invoke-static {p0}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 1892
    :cond_0
    const-string p0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v0, "getKeyboardJni"

    invoke-static {p0, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1894
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 1895
    const-string v3, "isHandwritingLookupActive"

    invoke-static {p0, v3, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1894
    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 1896
    return-void

    .line 1905
    :cond_1
    const-string p0, "com.bytedance.android.input.common.f#f"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lswipe/LSHook;->callAppStaticResolved(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1906
    instance-of v0, p0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_4

    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-lez p0, :cond_2

    goto :goto_0

    .line 1912
    :cond_2
    const-string p0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {p0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1913
    const-string v0, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1914
    if-nez p0, :cond_3

    .line 1915
    return-void

    .line 1920
    :cond_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#K"

    invoke-static {v1, p0, v0}, Lswipe/LSHook;->callAppInstanceResolved(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1921
    return-void

    .line 1907
    :cond_4
    :goto_0
    return-void
.end method

.method static synthetic lambda$installMiscHooks$1([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1929
    nop

    .line 1930
    const-string p0, "swipe.ThemeManager"

    const-string v0, "hasClipboardCandidate"

    invoke-static {p0, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1929
    const-string v1, "setClipboardCandidateVisible"

    invoke-static {p0, v1, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1931
    const-string p0, "window_shown"

    invoke-static {p0}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 1932
    return-void
.end method

.method static synthetic lambda$installMiscHooks$2([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1939
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "swipe.ThemeManager"

    const-string v1, "setClipboardCandidateVisible"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$installMiscHooks$3([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1948
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v0, 0x1

    aget-object v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1949
    return-void

    .line 1955
    :cond_0
    const/4 p1, 0x0

    aget-object v1, p0, p1

    invoke-static {v1}, Lswipe/LSHook;->clearCandidateBarBg(Ljava/lang/Object;)V

    .line 1958
    const-string v1, "cb.guard"

    invoke-static {v1}, Lswipe/LSHook;->calibrateWordSegFlags(Ljava/lang/String;)V

    .line 1960
    invoke-static {v1}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 1966
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1967
    const-string v2, "swipe.ThemeManager"

    const-string v3, "hasClipboardCandidate"

    invoke-static {v2, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1966
    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1968
    if-nez v1, :cond_2

    .line 1970
    const-string v1, "wordSegToolbar"

    invoke-static {v2, v1}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, p1

    .line 1972
    :cond_2
    :goto_0
    if-nez v1, :cond_4

    .line 1983
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#X0"

    aget-object v2, p0, p1

    invoke-static {v1, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1985
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_3

    check-cast v1, Landroid/view/View;

    .line 1986
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3

    .line 1987
    invoke-static {}, Lswipe/LSHook$PanelManager;->candidateBarNeeded()Z

    move-result v1

    if-nez v1, :cond_3

    move v1, v0

    goto :goto_1

    :cond_3
    move v1, p1

    .line 1989
    :cond_4
    :goto_1
    if-nez v1, :cond_7

    .line 1995
    const-string v1, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#B"

    aget-object p1, p0, p1

    invoke-static {v1, p1}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1997
    instance-of v1, p1, Landroid/view/View;

    if-nez v1, :cond_5

    .line 1998
    return-void

    .line 2000
    :cond_5
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_6

    .line 2001
    return-void

    .line 2003
    :cond_6
    move v1, v0

    .line 2005
    :cond_7
    if-eqz v1, :cond_8

    .line 2006
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object p1, p0, v0

    .line 2008
    :cond_8
    return-void
.end method

.method static synthetic lambda$installMiscHooks$4([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2010
    const/4 v0, 0x0

    aget-object v1, p0, v0

    invoke-static {v1}, Lswipe/LSHook;->clearCandidateBarBg(Ljava/lang/Object;)V

    .line 2014
    aget-object p0, p0, v0

    .line 2015
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 2016
    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lswipe/LSHook;->installCandBarPreDrawClear(Landroid/view/View;)V

    .line 2018
    :cond_0
    return-void
.end method

.method static synthetic lambda$installMiscHooks$5([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2027
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v0, 0x1

    aget-object p0, p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, Lswipe/LSHook$PanelManager;->searchMode:Z

    .line 2028
    return-void
.end method

.method static synthetic lambda$installMiscHooks$6([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2038
    const/4 p0, 0x0

    sput-boolean p0, Lswipe/LSHook$PanelManager;->searchMode:Z

    .line 2039
    return-void
.end method

.method static synthetic lambda$installMiscHooks$7([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2051
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v0, 0x1

    aget-object p0, p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, Lswipe/LSHook$PanelManager;->phraseEditMode:Z

    .line 2052
    return-void
.end method

.method static synthetic lambda$installMoreCandidateClearBgHook$0([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3314
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3315
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3314
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3316
    return-void

    .line 3318
    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    .line 3319
    const-string v1, "com.bytedance.common_biz.more_candidate.MoreCandidateView#a"

    invoke-static {v1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-array v0, v0, [Ljava/lang/Object;

    .line 3318
    const-string v1, "getRoot"

    invoke-static {p0, v1, v0}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3321
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_3

    .line 3322
    check-cast p0, Landroid/view/View;

    .line 3323
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3330
    nop

    .line 3331
    const v0, 0x7f0a0568

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3332
    if-eqz v0, :cond_1

    .line 3334
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    .line 3335
    invoke-static {}, Lswipe/LSHook;->toolbarIconBgColor()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 3334
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3339
    :cond_1
    invoke-static {p0}, Lswipe/LSHook;->tintMoreCandidateSelectedTab(Landroid/view/View;)V

    .line 3340
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[more_candidate] blur \u5f00\uff1a\u5df2\u6e05\u6389\u9762\u677f root \u80cc\u666f"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 3341
    if-eqz v0, :cond_2

    const-string v0, " + \u5220\u9664\u952e/tab \u80f6\u56ca\u6539 toolbar_icon_bg \u8272"

    goto :goto_0

    .line 3342
    :cond_2
    const-string v0, "\uff08\u672a\u627e\u5230\u5220\u9664\u952e\uff09"

    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3340
    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3344
    :cond_3
    return-void
.end method

.method static synthetic lambda$installMoreCandidateTabSelectedHook$0([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3359
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 3360
    aget-object p0, p0, v0

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lswipe/LSHook;->tintMoreCandidateSelectedTab(Landroid/view/View;)V

    .line 3362
    :cond_0
    return-void
.end method

.method static synthetic lambda$installPinyin9SplitClearBgHook$0([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3385
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3386
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3385
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3387
    return-void

    .line 3389
    :cond_0
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 3390
    aget-object p0, p0, v0

    check-cast p0, Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3391
    const-string p0, "LSHook"

    const-string v0, "[pinyin9_split] blur \u5f00\uff1a\u5df2\u6e05\u6389\u5206\u79bb\u952e\u76d8\u5019\u9009\u9762\u677f\u80cc\u666f"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3393
    :cond_1
    return-void
.end method

.method static synthetic lambda$installPopupCustomToolbarBlurHook$0([Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3266
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/widget/PopupWindow;

    if-nez v1, :cond_0

    .line 3267
    return-void

    .line 3269
    :cond_0
    aget-object p0, p0, v0

    check-cast p0, Landroid/widget/PopupWindow;

    .line 3270
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p0

    .line 3271
    if-nez p0, :cond_1

    .line 3272
    return-void

    .line 3278
    :cond_1
    sput-object p0, Lswipe/LSHook$PanelManager;->CUSTOM_TOOLBAR_CONTENT:Landroid/view/View;

    .line 3279
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3280
    const-string v2, "swipe.SwipeManager"

    const-string v3, "isBlurEnabled"

    invoke-static {v2, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 3279
    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 3281
    return-void

    .line 3283
    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3284
    const-string p0, "LSHook"

    const-string v0, "[popup] blur \u5f00\uff1a\u5df2\u6e05\u6389\u81ea\u5b9a\u4e49\u5de5\u5177\u680f\u5f39\u7a97\u7684\u5185\u5bb9\u80cc\u666f"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3285
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2091
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installRemainingHooks$1([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2101
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x1

    aget-object p0, p0, v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "swipe.ClipboardSearch"

    const-string v2, "searchInput"

    invoke-static {v1, v2, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 2103
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 2105
    :cond_0
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$10([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2286
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v0, "a"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lswipe/LSHook;->applyKey3DToIdleToolbar(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installRemainingHooks$11([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2299
    const-string p0, "swipe.SwipeManager"

    const-string v0, "getPinyinTypeface"

    invoke-static {p0, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2300
    if-eqz p0, :cond_0

    .line 2301
    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 2303
    :cond_0
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$12([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2321
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    aget-object v2, p0, v1

    .line 2322
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v0, v1

    aget-object p0, p0, v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 2321
    const-string v1, "swipe.CustomToolbar"

    const-string v2, "attach"

    invoke-static {v1, v2, v0, p0}, Lswipe/LSHook;->callAppStaticT(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$installRemainingHooks$13([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2333
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    aget-object v2, p0, v1

    .line 2334
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v0, v1

    aget-object p0, p0, v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 2333
    const-string v1, "swipe.CustomToolbar"

    const-string v2, "rebuild"

    invoke-static {v1, v2, v0, p0}, Lswipe/LSHook;->callAppStaticT(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$installRemainingHooks$14([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2353
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "swipe.ThemeManager"

    const-string v1, "setKeyboardVisible"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2354
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v1, "showToolbar"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2355
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$15([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2380
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v0, 0x2

    aget-object v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2381
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object p1, p0, v0

    .line 2383
    :cond_0
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$16([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2414
    const/4 v0, 0x1

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/widget/TextView;

    if-nez v1, :cond_0

    .line 2415
    return-void

    .line 2417
    :cond_0
    const-string v1, "swipe.SwipeManager"

    const-string v2, "getPinyinTypeface"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2418
    instance-of v2, v1, Landroid/graphics/Typeface;

    if-eqz v2, :cond_1

    .line 2419
    aget-object p0, p0, v0

    check-cast p0, Landroid/widget/TextView;

    check-cast v1, Landroid/graphics/Typeface;

    .line 2420
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2422
    :cond_1
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$17([Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2448
    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v1, "getKeyboardJni"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2449
    if-nez v0, :cond_0

    .line 2450
    return-void

    .line 2452
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    .line 2453
    const-string v4, "isHandwritingLookupActive"

    invoke-static {v0, v4, v3}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2452
    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2454
    return-void

    .line 2456
    :cond_1
    aget-object p0, p0, v2

    invoke-static {p0}, Lswipe/LSHook;->hideIdleViewForLookup(Ljava/lang/Object;)V

    .line 2457
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$18([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2491
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2492
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2491
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2493
    const/4 v0, 0x1

    aget-object v0, p0, v0

    invoke-static {v0}, Lswipe/LSHook;->setBackgroundNull(Ljava/lang/Object;)V

    .line 2494
    const/4 v0, 0x4

    aget-object v0, p0, v0

    invoke-static {v0}, Lswipe/LSHook;->setBackgroundNull(Ljava/lang/Object;)V

    .line 2495
    const/4 v0, 0x5

    aget-object v0, p0, v0

    invoke-static {v0}, Lswipe/LSHook;->setBackgroundNull(Ljava/lang/Object;)V

    .line 2498
    :cond_0
    const/4 v0, 0x3

    aget-object v1, p0, v0

    instance-of v1, v1, Landroid/widget/ImageView;

    if-eqz v1, :cond_1

    .line 2499
    aget-object p0, p0, v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "swipe.ThemeManager"

    const-string v1, "applyLogo"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2501
    :cond_1
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$19([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2521
    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, Ljava/lang/Enum;

    if-nez v1, :cond_0

    .line 2522
    return-void

    .line 2526
    :cond_0
    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/Enum;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    .line 2527
    const-string v0, "PORTRAIT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "candidate_offset_portrait"

    goto :goto_0

    .line 2528
    :cond_1
    const-string v0, "LANDSCAPE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "candidate_offset_landscape"

    goto :goto_0

    .line 2529
    :cond_2
    const-string v0, "FLOATING"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "candidate_offset_floating"

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    .line 2530
    :goto_0
    if-nez p0, :cond_4

    .line 2531
    return-void

    .line 2533
    :cond_4
    const-string v0, "getConfigValue"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "swipe.SwipeManager"

    invoke-static {v1, v0, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2534
    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_5

    .line 2535
    return-void

    .line 2539
    :cond_5
    :try_start_0
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2542
    goto :goto_1

    .line 2540
    :catch_0
    move-exception p0

    .line 2543
    :goto_1
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$2([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2113
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v0, 0x2

    aget-object p0, p0, v0

    .line 2114
    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 2113
    const-string p1, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v0, "showToolbar"

    invoke-static {p1, v0, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$installRemainingHooks$20([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2567
    sget-boolean v0, Lswipe/LSHook;->KEY_BG_ACTIVE:Z

    const-string v1, "swipe.ThemeManager"

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 2569
    sget v0, Lswipe/LSHook;->KEY_BG_CALLS:I

    add-int/lit8 v3, v0, 0x1

    sput v3, Lswipe/LSHook;->KEY_BG_CALLS:I

    .line 2570
    if-gt v0, v2, :cond_1

    .line 2571
    nop

    .line 2572
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "isDarkMode"

    invoke-static {v1, v4}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2573
    const-string v3, "handwritingColorCacheDark"

    goto :goto_0

    :cond_0
    const-string v3, "handwritingColorCacheLight"

    .line 2571
    :goto_0
    const-string v4, "swipe.SwipeManager"

    invoke-static {v4, v3}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 2574
    instance-of v4, v3, Ljava/util/Map;

    if-eqz v4, :cond_1

    .line 2575
    check-cast v3, Ljava/util/Map;

    sget-object v4, Lswipe/LSHook;->KEY_BG_IDS:[I

    aget v4, v4, v0

    .line 2576
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 2575
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 2577
    instance-of v4, v3, Ljava/lang/Number;

    if-eqz v4, :cond_1

    .line 2578
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 2579
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 2580
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[basekey.key_bg_color] \u624b\u5199\u952e\u76d8\u989c\u8272\u8986\u76d6 layer="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " id=0x"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v1, Lswipe/LSHook;->KEY_BG_IDS:[I

    aget v0, v1, v0

    .line 2581
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u2192 0x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2582
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2580
    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2583
    return-void

    .line 2592
    :cond_1
    aget-object v0, p0, v2

    instance-of v0, v0, Ljava/lang/Number;

    if-nez v0, :cond_2

    .line 2593
    return-void

    .line 2595
    :cond_2
    aget-object p0, p0, v2

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const v0, 0x7f0602ff

    if-eq p0, v0, :cond_3

    .line 2596
    return-void

    .line 2598
    :cond_3
    const-string p0, "getToolbarIconBgColor"

    invoke-static {v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2599
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_4

    .line 2600
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 2602
    :cond_4
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$3([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2121
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2122
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2121
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2123
    return-void

    .line 2125
    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v1, "b"

    invoke-static {p0, v1}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2126
    instance-of v1, p0, Landroid/view/View;

    if-nez v1, :cond_1

    .line 2127
    return-void

    .line 2129
    :cond_1
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2130
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 2131
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$4([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2151
    invoke-static {}, Lswipe/LSHook;->closeLookupIfOverlappingKeyboard()V

    .line 2153
    const/4 v0, 0x1

    aget-object p0, p0, v0

    const-string v0, "com.bytedance.android.input.keyboard.toolbar.entity.ToolbarType"

    const-string v1, "CLIPBOARD"

    invoke-static {v0, v1}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eq p0, v0, :cond_0

    .line 2154
    return-void

    .line 2158
    :cond_0
    nop

    .line 2160
    const-string p0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {p0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2159
    const-string v0, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2158
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2161
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_1

    .line 2162
    return-void

    .line 2167
    :cond_1
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_2

    .line 2168
    return-void

    .line 2170
    :cond_2
    const-string p0, "LSHook"

    const-string v0, "[toolbar.attach.guard] \u4e3b\u952e\u76d8\u4e0d\u53ef\u89c1\uff0c\u62e6\u4e0b\u526a\u8d34\u677f\u5019\u9009\u6761 attach"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2171
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lswipe/LSHook$Decision;->set(Ljava/lang/Object;)V

    .line 2172
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$5([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2182
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v1, "showToolbar"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$installRemainingHooks$6([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2201
    invoke-static {}, Lswipe/LSHook$PanelManager;->onCustomToolbarExited()V

    .line 2203
    nop

    .line 2204
    const-string p0, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {p0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2203
    const-string v0, "com.bytedance.android.input.keyboard.InputView#c"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2205
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#o"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2206
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 2207
    check-cast p0, Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2208
    const-string p0, "LSHook"

    const-string v0, "[customtoolbar.finish] \u9000\u51fa\u5b9a\u5236\u5de5\u5177\u680f \u2192 \u4e3b\u952e\u76d8 VISIBLE"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2210
    :cond_0
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$7([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2228
    invoke-static {p0}, Lswipe/LSHook;->clearToolbarClipboardBg([Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installRemainingHooks$8([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2230
    invoke-static {p0}, Lswipe/LSHook;->clearToolbarClipboardBg([Ljava/lang/Object;)V

    .line 2231
    invoke-static {}, Lswipe/LSHook$PanelManager;->anyBarOccupyingVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2232
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-static {p0}, Lswipe/LSHook;->hideView(Ljava/lang/Object;)V

    .line 2234
    const-string p0, "tcb.strip"

    invoke-static {p0}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 2235
    const-string p0, "LSHook"

    const-string v0, "[toolbar.clipboard.blur_show] \u5360\u680f\u9762\u677f\u5728\u663e\u793a \u2192 \u4e0d\u663e\u793a\u5185\u5bb9\u6761"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2236
    return-void

    .line 2238
    :cond_0
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "swipe.ThemeManager"

    const-string v1, "setClipboardCandidateVisible"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2239
    return-void
.end method

.method static synthetic lambda$installRemainingHooks$9([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2249
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v0, "a"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2250
    if-nez p0, :cond_0

    .line 2251
    return-void

    .line 2253
    :cond_0
    const-string v0, "d"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2254
    instance-of v1, v0, Landroid/widget/ImageView;

    const-string v2, "swipe.ThemeManager"

    if-eqz v1, :cond_1

    .line 2255
    const-string v1, "applyLogo"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v1, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2259
    :cond_1
    invoke-static {}, Lswipe/Key3DEffect;->isToolbarEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2260
    invoke-static {p0}, Lswipe/LSHook;->applyKey3DToIdleToolbar(Ljava/lang/Object;)V

    .line 2261
    return-void

    .line 2263
    :cond_2
    const-string v0, "getToolbarIconBgColor"

    invoke-static {v2, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2264
    instance-of v1, v0, Ljava/lang/Number;

    if-nez v1, :cond_3

    .line 2265
    return-void

    .line 2267
    :cond_3
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2269
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2270
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2271
    const-string v0, "b"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2272
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_4

    .line 2273
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2275
    :cond_4
    const-string v0, "f"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 2276
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_5

    .line 2277
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2279
    :cond_5
    return-void
.end method

.method static synthetic lambda$installRemoteClipboardToHistoryHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4271
    const-string p1, "LSHook"

    const-string v0, "remote_clipboard_to_history"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "swipe.SwipeManager"

    const-string v2, "getConfigValue"

    invoke-static {v1, v2, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4273
    return-void

    .line 4275
    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-static {p0}, Lswipe/LSHook;->clipDataText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 4276
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_4

    .line 4284
    :cond_1
    nop

    .line 4286
    const/4 v1, 0x1

    :try_start_0
    const-string v2, "com.bytedance.android.input.basic.IAppGlobals#a"

    invoke-static {v2}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 4288
    const-string v3, "getContext"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 4295
    nop

    .line 4297
    :try_start_1
    move-object v3, v2

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "enable_clipboard_history"

    const-string v5, "string"

    const-string v6, "com.bytedance.android.doubaoime"

    .line 4298
    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 4301
    goto :goto_0

    .line 4300
    :catchall_0
    move-exception v3

    move v3, v0

    .line 4302
    :goto_0
    if-nez v3, :cond_2

    .line 4303
    const v3, 0x7f1101c8

    .line 4305
    :cond_2
    :try_start_2
    const-string v4, "getString"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v4, v3}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4306
    const-string v3, "com.bytedance.android.input.common.SettingsConfigNext"

    const-string v4, "d"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v4, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4308
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_3

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_3

    move v0, v1

    .line 4311
    :cond_3
    move v1, v0

    goto :goto_1

    .line 4309
    :catchall_1
    move-exception v0

    .line 4310
    const-string v2, "[remote_clip] \u8bfb\u526a\u8d34\u677f\u5386\u53f2\u5f00\u5173\u5931\u8d25\uff0c\u9ed8\u8ba4 true"

    invoke-static {p1, v2, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4319
    :goto_1
    if-nez v1, :cond_4

    .line 4320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[remote_clip] \u526a\u8d34\u677f\u5386\u53f2\u5f00\u5173\u5173\u7740\uff0c\u4e0d\u5199\u5165 len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4321
    return-void

    .line 4324
    :cond_4
    :try_start_3
    invoke-static {p0}, Lswipe/NativeManager;->clipEngineInsert(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4325
    if-nez v0, :cond_5

    .line 4328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[remote_clip] \u5199\u5165\u526a\u8d34\u677f\u5386\u53f2\u8fd4\u56de null\uff08\u5f15\u64ce\u672a\u52a0\u8f7d/\u8d85\u9650\uff09len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4329
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 4328
    invoke-static {p1, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 4331
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[remote_clip] \u5df2\u5199\u5165\u672c\u673a\u526a\u8d34\u677f\u5386\u53f2 id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4332
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 4331
    invoke-static {p1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 4336
    :goto_2
    goto :goto_3

    .line 4334
    :catchall_2
    move-exception p0

    .line 4335
    const-string v0, "[remote_clip] \u5199\u5165\u526a\u8d34\u677f\u5386\u53f2\u5931\u8d25"

    invoke-static {p1, v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4337
    :goto_3
    return-void

    .line 4277
    :cond_6
    :goto_4
    return-void
.end method

.method static synthetic lambda$installSegmentedBarSelectedBgHook$0([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6879
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v0, "com.bytedance.android.input.keyboard.component.SegmentedBar#e"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 6880
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    .line 6881
    return-void

    .line 6883
    :cond_0
    const-string v0, "swipe.ThemeManager"

    const-string v1, "getToolbarIconBgColor"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 6884
    instance-of v1, v0, Ljava/lang/Number;

    if-nez v1, :cond_1

    .line 6885
    return-void

    .line 6887
    :cond_1
    check-cast p0, Landroid/view/View;

    .line 6888
    const v1, 0x7f080153

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 6889
    check-cast v0, Ljava/lang/Number;

    .line 6890
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 6889
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 6891
    const-string p0, "LSHook"

    const-string v0, "[segbar.selected_bg] \u9009\u4e2d\u5757\u80cc\u666f\u5df2\u8d34 + tint \u6210 toolbar_icon_bg \u8272"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6892
    return-void
.end method

.method static synthetic lambda$installSmartOrganizeVoiceHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7480
    sget-object p0, Lswipe/LSHook;->IN_SO_VOICE_ENTRY:Ljava/util/ArrayDeque;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installSmartOrganizeVoiceHooks$1([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7482
    sget-object p0, Lswipe/LSHook;->IN_SO_VOICE_ENTRY:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 7483
    sget-object p0, Lswipe/LSHook;->IN_SO_VOICE_ENTRY:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 7485
    :cond_0
    return-void
.end method

.method static synthetic lambda$installSmartOrganizeVoiceHooks$2([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7490
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v0, Lswipe/LSHook;->IN_SO_VOICE_ENTRY:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 7491
    const-string v0, "swipe.SwipeManager"

    const-string v1, "isVoicePolishActive"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 7493
    const/4 p0, 0x1

    iput-boolean p0, p1, Lswipe/LSHook$Decision;->handled:Z

    .line 7494
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p0, p1, Lswipe/LSHook$Decision;->value:Ljava/lang/Object;

    .line 7496
    :cond_0
    return-void
.end method

.method static synthetic lambda$installSmartOrganizeVoiceHooks$3([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7502
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lswipe/LSHook;->IN_SO_VOICE_ENTRY:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 7503
    return-void

    .line 7510
    :cond_0
    nop

    .line 7511
    const/4 v0, 0x1

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 7512
    aget-object v2, p0, v1

    instance-of v2, v2, Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 7513
    aget-object p0, p0, v1

    check-cast p0, Ljava/lang/String;

    .line 7514
    goto :goto_1

    .line 7511
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 7517
    :goto_1
    if-nez p0, :cond_3

    .line 7518
    return-void

    .line 7520
    :cond_3
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "launchVoicePolish"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v3, "swipe.AITask"

    invoke-static {v3, v2, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 7522
    return-void

    .line 7524
    :cond_4
    invoke-static {}, Lswipe/LSHook;->makeDisabledFallback()Ljava/lang/Object;

    move-result-object p0

    .line 7525
    if-eqz p0, :cond_5

    .line 7526
    iput-boolean v0, p1, Lswipe/LSHook$Decision;->handled:Z

    .line 7527
    iput-object p0, p1, Lswipe/LSHook$Decision;->value:Ljava/lang/Object;

    .line 7528
    const-string p0, "LSHook"

    const-string p1, "[smart_organize.voice_bypass] \u6da6\u8272\u5df2\u63a5\u7ba1\uff0c\u6291\u5236\u539f\u751f\u6574\u7406"

    invoke-static {p0, p1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 7530
    :cond_5
    return-void
.end method

.method static synthetic lambda$installSuperAssociationBlurHook$0([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6958
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6959
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 6958
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 6960
    return-void

    .line 6962
    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 6964
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_1

    .line 6966
    return-void

    .line 6968
    :cond_1
    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lswipe/LSHook;->clearBackgroundsDeep(Landroid/view/View;)I

    move-result p0

    .line 6969
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[super_assoc] blur \u5f00 \u2192 \u5df2\u6e05 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u5904\u80cc\u666f\uff08\u542b\u9762\u677f\u672c\u4f53\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6970
    return-void
.end method

.method static synthetic lambda$installTcbWordSegClickHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6765
    const/4 p1, 0x0

    aget-object p0, p0, p1

    .line 6769
    const-string p1, "com.bytedance.android.input.keyboard.toolbar.clipboard.ToolbarClipboardLayoutImpl#e"

    invoke-static {p1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 6771
    instance-of v0, p1, Ljava/lang/Enum;

    if-eqz v0, :cond_4

    check-cast p1, Ljava/lang/Enum;

    .line 6772
    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SEGMENTATION_WORD_ACTION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 6776
    :cond_0
    const-string p1, "com.bytedance.android.input.keyboard.toolbar.clipboard.ToolbarClipboardLayoutImpl#c"

    invoke-static {p1, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    .line 6777
    return-void

    .line 6780
    :cond_1
    const-string p1, "com.bytedance.android.doubaoime.ImeService#F"

    invoke-static {p1}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_2

    .line 6781
    return-void

    .line 6787
    :cond_2
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "swipe.ThemeManager"

    const-string v1, "setKeyboardVisible"

    invoke-static {v0, v1, p1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6788
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_3

    .line 6789
    move-object p1, p0

    check-cast p1, Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 6791
    :cond_3
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v2, "showToolbar"

    invoke-static {v1, v2, p1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6793
    const-string p1, "wordSegToolbar"

    invoke-static {v0, p1, p0}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 6794
    const-string p0, "LSHook"

    const-string p1, "[tcb.item_click] \u8fdb\u62c6\u8bcd\uff1a\u9690\u85cf\u952e\u76d8/\u5185\u5bb9\u6761/\u5de5\u5177\u680f + \u7f6e wordSegToolbar"

    invoke-static {p0, p1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6795
    return-void

    .line 6773
    :cond_4
    :goto_0
    return-void
.end method

.method static synthetic lambda$installToolboxBackClickHook$0(Ljava/lang/Class;[Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4809
    const/4 p2, 0x1

    aget-object v0, p1, p2

    .line 4810
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 4814
    :cond_0
    nop

    .line 4815
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    new-array v2, p2, [Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    new-instance p0, Lswipe/LSHook$96;

    invoke-direct {p0, v0}, Lswipe/LSHook$96;-><init>(Ljava/lang/Object;)V

    .line 4814
    invoke-static {v1, v2, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    aput-object p0, p1, p2

    .line 4824
    return-void

    .line 4811
    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$installToolboxBackClickHook$1(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 4818
    invoke-virtual {p2, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 4819
    const-string p1, "invoke"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4820
    invoke-static {}, Lswipe/LSHook;->restoreAfterToolboxBack()V

    .line 4822
    :cond_0
    return-object p0
.end method

.method static synthetic lambda$installWHeightHooks$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7394
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-static {}, Lswipe/LSHook;->handwriteHeightEqual()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installWHeightHooks$1([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7396
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 7397
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 7399
    :cond_0
    return-void
.end method

.method static synthetic lambda$installWHeightHooks$2([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7402
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-static {}, Lswipe/LSHook;->handwriteHeightEqual()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installWHeightHooks$3([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7404
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 7405
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 7407
    :cond_0
    return-void
.end method

.method static synthetic lambda$installWHeightHooks$4([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7411
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-static {}, Lswipe/LSHook;->handwriteHeightEqual()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installWHeightHooks$5([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7413
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 7414
    sget-object p0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 7416
    :cond_0
    return-void
.end method

.method static synthetic lambda$installWHeightHooks$6([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 7422
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v0, Lswipe/LSHook;->W_HEIGHT_EQUAL:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lswipe/LSHook;->handwriteHeightEqual()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 7423
    const/4 p0, 0x1

    iput-boolean p0, p1, Lswipe/LSHook$Decision;->handled:Z

    .line 7424
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p0, p1, Lswipe/LSHook$Decision;->value:Ljava/lang/Object;

    .line 7426
    :cond_0
    return-void
.end method

.method static synthetic lambda$installWordSegCloseHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6100
    invoke-static {}, Lswipe/LSHook;->wordSegPanelShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 6101
    return-void

    .line 6103
    :cond_0
    const-string p0, "w8.l#d"

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lswipe/LSHook;->setAppStaticFieldResolved(Ljava/lang/String;Ljava/lang/Object;)V

    .line 6104
    const-string p0, "LSHook"

    const-string p1, "[word_seg.close] \u9762\u677f\u5df2\u4e0d\u5728 \u2192 \u4e22\u5f03\u6b8b\u7559\u56de\u8c03\uff08\u907f\u514d\u8bef\u8df3\u6765\u6e90\u9762\u677f\uff09"

    invoke-static {p0, p1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6105
    return-void
.end method

.method static synthetic lambda$installWordSegCloseHook$1([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6109
    invoke-static {}, Lswipe/LSHook;->detachWordSegPanel()V

    return-void
.end method

.method static synthetic lambda$installWordSegEnterHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6061
    const-string p0, "word_seg.enter"

    invoke-static {p0}, Lswipe/LSHook$PanelManager;->unblankClipIfStale(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$installWordSegEnterHook$1([Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 6064
    const-string v0, "word_seg.enter"

    invoke-static {v0}, Lswipe/LSHook$PanelManager;->reconcilePosted(Ljava/lang/String;)V

    .line 6066
    const/4 v0, 0x2

    aget-object v1, p0, v0

    const-string v2, "candidate_bar"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6067
    return-void

    .line 6071
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "swipe.ThemeManager"

    const-string v3, "setKeyboardVisible"

    invoke-static {v2, v3, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6073
    const-string v1, "wordSegActive"

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v1, v3}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 6074
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v3, "showToolbar"

    invoke-static {v2, v3, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 6075
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[word_seg.enter] \u975e\u5019\u9009\u680f\u5165\u53e3\uff08showFrom="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object p0, p0, v0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09\uff1a\u9690\u85cf\u952e\u76d8/\u5de5\u5177\u680f + \u7f6e wordSegActive"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6077
    return-void
.end method

.method static synthetic lambda$installWordSegTruncateHook$0([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3868
    const/4 p1, 0x1

    aget-object v0, p0, p1

    instance-of v0, v0, Ljava/lang/String;

    if-nez v0, :cond_0

    .line 3869
    return-void

    .line 3872
    :cond_0
    nop

    .line 3873
    const-string v0, "word_seg_limit"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "swipe.SwipeManager"

    const-string v2, "getConfigValue"

    invoke-static {v1, v2, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 3875
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 3877
    :try_start_0
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3880
    goto :goto_0

    .line 3878
    :catch_0
    move-exception v0

    .line 3882
    :cond_1
    const/16 v0, 0x1388

    :goto_0
    aget-object v1, p0, p1

    check-cast v1, Ljava/lang/String;

    .line 3884
    if-lez v0, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v0, :cond_2

    .line 3885
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, p1

    .line 3887
    :cond_2
    return-void
.end method

.method static synthetic lambda$installWordSegmentationBlurHook$0([Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3421
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 3422
    const-string v1, "swipe.SwipeManager"

    const-string v2, "isBlurEnabled"

    invoke-static {v1, v2}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3421
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3423
    return-void

    .line 3425
    :cond_0
    const-string v0, "com.bytedance.android.input.keyboard.word_segmentation.WordSegmentationLayoutNew#a"

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3427
    if-nez p0, :cond_1

    .line 3428
    return-void

    .line 3430
    :cond_1
    const-string v0, "getRoot"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 3431
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_2

    .line 3432
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3434
    :cond_2
    const-string v0, "com.bytedance.android.doubaoime.databinding.LayoutWordSegmentationBinding#e"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3436
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getChildAt"

    invoke-static {p0, v2, v0}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 3437
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_3

    .line 3438
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3440
    :cond_3
    const-string p0, "LSHook"

    const-string v0, "[word_seg] blur \u5f00\uff1a\u5df2\u6e05\u6389\u9762\u677f\u6839\u5e03\u5c40 + \u6807\u9898\u680f\u5185\u90e8\u80cc\u666f"

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3441
    return-void
.end method

.method static synthetic lambda$loadWallpaperOrNull$0(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 5

    .line 7338
    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p1

    .line 7339
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p2

    int-to-long v2, p2

    mul-long/2addr v0, v2

    .line 7340
    const-wide/32 v2, 0x3d0900

    cmp-long p2, v0, v2

    if-lez p2, :cond_0

    .line 7341
    const-wide v2, 0x414e848000000000L    # 4000000.0

    long-to-double v0, v0

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 7343
    nop

    .line 7344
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

    .line 7345
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-double v3, p1

    mul-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 7343
    invoke-virtual {p0, p2, p1}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    .line 7347
    :cond_0
    return-void
.end method

.method static synthetic lambda$pressSelectHidden$0(Landroid/view/View;)V
    .locals 2

    .line 4552
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 4553
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 4555
    :cond_0
    return-void
.end method

.method static synthetic lambda$watchSearchVisibility$0(Landroid/widget/RelativeLayout;Landroid/view/View;)V
    .locals 6

    .line 4597
    nop

    .line 4598
    const v0, 0x7f0a0173

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 4597
    const-string v1, "findViewById"

    invoke-static {p0, v1, v0}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 4599
    instance-of v2, v0, Landroid/view/View;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    check-cast v0, Landroid/view/View;

    .line 4600
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    .line 4605
    :goto_0
    nop

    .line 4606
    const v2, 0x7f0a024e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 4605
    invoke-static {p0, v1, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4607
    instance-of v5, v2, Landroid/view/View;

    if-eqz v5, :cond_1

    check-cast v2, Landroid/view/View;

    .line 4608
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    .line 4610
    :goto_1
    nop

    .line 4611
    const v5, 0x7f0a0620

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 4610
    invoke-static {p0, v1, v5}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 4612
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    check-cast p0, Landroid/view/View;

    .line 4613
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_2

    move p0, v3

    goto :goto_2

    :cond_2
    move p0, v4

    .line 4615
    :goto_2
    if-nez v2, :cond_4

    if-eqz p0, :cond_3

    goto :goto_3

    :cond_3
    move v3, v4

    .line 4616
    :cond_4
    :goto_3
    if-nez v0, :cond_6

    if-eqz v3, :cond_5

    goto :goto_4

    .line 4617
    :cond_5
    goto :goto_5

    :cond_6
    :goto_4
    const/16 v4, 0x8

    .line 4618
    :goto_5
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eq p0, v4, :cond_7

    .line 4619
    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 4621
    :cond_7
    return-void
.end method

.method private static loadWallpaperOrNull()Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 7319
    const-string v0, ":"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "swipe.SwipeManager"

    const-string v3, "getWallpaperFilePath"

    invoke-static {v2, v3}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 7320
    instance-of v3, v2, Ljava/lang/String;

    if-nez v3, :cond_0

    .line 7321
    return-object v1

    .line 7323
    :cond_0
    new-instance v3, Ljava/io/File;

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7324
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    .line 7325
    return-object v1

    .line 7328
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7329
    sget-object v2, Lswipe/LSHook;->WALLPAPER_CACHE_KEY:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lswipe/LSHook;->WALLPAPER_CACHE:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_2

    .line 7330
    sget-object v0, Lswipe/LSHook;->WALLPAPER_CACHE:Landroid/graphics/drawable/Drawable;

    return-object v0

    .line 7332
    :cond_2
    nop

    .line 7333
    invoke-static {v3}, Landroid/graphics/ImageDecoder;->createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;

    move-result-object v2

    .line 7334
    new-instance v3, Lswipe/LSHook$101;

    invoke-direct {v3}, Lswipe/LSHook$101;-><init>()V

    .line 7335
    invoke-static {v2, v3}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 7348
    if-eqz v2, :cond_3

    .line 7349
    sput-object v0, Lswipe/LSHook;->WALLPAPER_CACHE_KEY:Ljava/lang/String;

    .line 7350
    sput-object v2, Lswipe/LSHook;->WALLPAPER_CACHE:Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7352
    :cond_3
    return-object v2

    .line 7353
    :catchall_0
    move-exception v0

    .line 7354
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[ivr.set_image_bg] \u58c1\u7eb8\u52a0\u8f7d\u5931\u8d25\uff0c\u56de\u843d\u539f\u903b\u8f91: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "LSHook"

    invoke-static {v2, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 7355
    return-object v1
.end method

.method private static logVisibleChildren(Ljava/lang/Object;)V
    .locals 5

    .line 6014
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 6015
    return-void

    .line 6017
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 6018
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 6019
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    const/16 v2, 0x28

    if-ge v1, v2, :cond_3

    .line 6020
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 6021
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_1

    .line 6022
    goto :goto_1

    .line 6024
    :cond_1
    const-string v3, " | "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 6025
    const-string v4, " id=0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 6026
    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x78

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 6019
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 6028
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_4

    .line 6029
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ivr.children]"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6031
    :cond_4
    return-void
.end method

.method private static makeDisabledFallback()Ljava/lang/Object;
    .locals 16

    .line 7555
    const/16 v0, 0x23

    const-string v1, "com.bytedance.android.input.smart_organize.j3$a#<init>"

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 7556
    const-string v2, "LSHook"

    const/4 v3, 0x0

    if-gtz v0, :cond_0

    .line 7557
    const-string v0, "[smart_organize.voice_bypass] \u9776\u70b9\u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c: com.bytedance.android.input.smart_organize.j3$a#<init>"

    invoke-static {v2, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 7558
    return-object v3

    .line 7561
    :cond_0
    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 7562
    nop

    .line 7563
    nop

    .line 7564
    nop

    .line 7566
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    array-length v5, v1

    const/4 v6, -0x1

    move-object v8, v3

    move-object v9, v8

    move v7, v4

    :goto_0
    const/4 v10, 0x1

    if-ge v7, v5, :cond_5

    aget-object v11, v1, v7

    .line 7567
    invoke-virtual {v11}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    .line 7568
    array-length v13, v12

    if-lt v13, v10, :cond_4

    aget-object v13, v12, v4

    invoke-virtual {v13}, Ljava/lang/Class;->isEnum()Z

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v13, :cond_1

    .line 7569
    goto :goto_2

    .line 7573
    :cond_1
    :try_start_1
    aget-object v13, v12, v4

    const-string v14, "DISABLED"

    invoke-static {v13, v14}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 7576
    nop

    .line 7579
    nop

    .line 7580
    :try_start_2
    array-length v14, v12

    sub-int/2addr v14, v10

    aget-object v14, v12, v14

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v14, v15, :cond_2

    .line 7581
    const/4 v10, 0x2

    goto :goto_1

    .line 7582
    :cond_2
    array-length v12, v12

    const/4 v14, 0x4

    if-lt v12, v14, :cond_3

    .line 7583
    goto :goto_1

    .line 7582
    :cond_3
    move v10, v4

    .line 7585
    :goto_1
    if-le v10, v6, :cond_4

    .line 7586
    nop

    .line 7587
    nop

    .line 7588
    move v6, v10

    move-object v8, v11

    move-object v9, v13

    goto :goto_2

    .line 7574
    :catchall_0
    move-exception v10

    .line 7575
    nop

    .line 7566
    :cond_4
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 7592
    :cond_5
    if-nez v8, :cond_6

    .line 7593
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[smart_organize.voice_bypass] \u627e\u4e0d\u5230\u300c\u9996\u53c2\u4e3a\u679a\u4e3e\u300d\u7684\u6784\u9020\u5668: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 7594
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7593
    invoke-static {v2, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 7595
    return-object v3

    .line 7598
    :cond_6
    invoke-virtual {v8}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    .line 7599
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/Object;

    .line 7600
    aput-object v9, v1, v4

    .line 7601
    move v5, v10

    :goto_3
    array-length v6, v0

    if-ge v5, v6, :cond_11

    .line 7602
    aget-object v6, v0, v5

    .line 7603
    invoke-virtual {v6}, Ljava/lang/Class;->isPrimitive()Z

    move-result v7

    if-nez v7, :cond_7

    .line 7604
    aput-object v3, v1, v5

    goto/16 :goto_5

    .line 7605
    :cond_7
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_9

    .line 7608
    array-length v6, v0

    sub-int/2addr v6, v10

    if-ne v5, v6, :cond_8

    const/16 v6, 0xe

    goto :goto_4

    :cond_8
    const/4 v6, 0x6

    :goto_4
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v5

    goto :goto_5

    .line 7609
    :cond_9
    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_a

    .line 7610
    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v1, v5

    goto :goto_5

    .line 7611
    :cond_a
    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_b

    .line 7612
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v6, v1, v5

    goto :goto_5

    .line 7613
    :cond_b
    sget-object v7, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_c

    .line 7614
    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    aput-object v6, v1, v5

    goto :goto_5

    .line 7615
    :cond_c
    sget-object v7, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_d

    .line 7616
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    aput-object v6, v1, v5

    goto :goto_5

    .line 7617
    :cond_d
    sget-object v7, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_e

    .line 7618
    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    aput-object v6, v1, v5

    goto :goto_5

    .line 7619
    :cond_e
    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_f

    .line 7620
    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v1, v5

    goto :goto_5

    .line 7621
    :cond_f
    sget-object v7, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_10

    .line 7622
    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v1, v5

    goto :goto_5

    .line 7624
    :cond_10
    aput-object v3, v1, v5

    .line 7601
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 7628
    :cond_11
    invoke-virtual {v8, v10}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 7629
    invoke-virtual {v8, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 7630
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[smart_organize.voice_bypass] DISABLED fallback \u5df2\u6784\u9020\uff08"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    array-length v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u53c2, \u63a9\u7801="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    array-length v0, v0

    sub-int/2addr v0, v10

    aget-object v0, v1, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 7632
    return-object v4

    .line 7633
    :catchall_1
    move-exception v0

    .line 7634
    const-string v1, "[smart_organize.voice_bypass] \u6784\u9020 DISABLED fallback \u5931\u8d25"

    invoke-static {v2, v1, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 7636
    return-object v3
.end method

.method private static memberName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 685
    if-eqz p0, :cond_1

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 689
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 686
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9776\u70b9\u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseTargetOverrides(Ljava/lang/String;)V
    .locals 6

    .line 1057
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1060
    :cond_0
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 1061
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 1062
    if-gtz v4, :cond_1

    .line 1063
    goto :goto_1

    .line 1065
    :cond_1
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1066
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1067
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const/16 v4, 0x23

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_2

    .line 1068
    sget-object v4, Lswipe/LSHook;->TARGET_OVERRIDES:Ljava/util/HashMap;

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1060
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1071
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u9776\u70b9\u8986\u76d6: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lswipe/LSHook;->TARGET_OVERRIDES:Ljava/util/HashMap;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1072
    return-void

    .line 1058
    :cond_4
    :goto_2
    return-void
.end method

.method private static prepareSwipeSymbol(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 4

    .line 1400
    sget-object v0, Lswipe/LSHook;->M_PREPARE_SWIPE_SYMBOL:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1402
    :try_start_0
    sget-object v0, Lswipe/LSHook;->M_PREPARE_SWIPE_SYMBOL:Ljava/lang/reflect/Method;

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1406
    goto :goto_0

    .line 1403
    :catchall_0
    move-exception p0

    .line 1404
    const-string p1, "LSHook"

    const-string p2, "prepareSwipeSymbol \u5931\u8d25"

    invoke-static {p1, p2, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1405
    return-object v1

    .line 1408
    :cond_0
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Class;

    .line 1409
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const/4 v2, 0x1

    const-class v3, Ljava/lang/String;

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-class v3, Landroid/graphics/Rect;

    aput-object v3, v0, v2

    const/4 v2, 0x3

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v0, v2

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 1408
    const-string p1, "swipe.ThemeManager"

    const-string p2, "prepareSwipeSymbol"

    invoke-static {p1, p2, v0, p0}, Lswipe/LSHook;->callAppStaticT(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1412
    :goto_0
    instance-of p1, p0, [Ljava/lang/Object;

    if-eqz p1, :cond_1

    move-object v1, p0

    check-cast v1, [Ljava/lang/Object;

    :cond_1
    return-object v1
.end method

.method private static pressSelectHidden(Landroid/view/View;I)V
    .locals 4

    .line 4526
    if-nez p1, :cond_0

    .line 4527
    const-string p0, "LSHook"

    const-string p1, "[ccpc] \u538b\u5236\u591a\u9009\u6309\u94ae\u8df3\u8fc7\uff1aresId=0"

    invoke-static {p0, p1}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 4528
    return-void

    .line 4531
    :cond_0
    :try_start_0
    const-string v0, "findViewById"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 4532
    const-string v1, "LSHook"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[ccpc] \u538b\u5236 id=0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " root="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 4533
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " found="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 4535
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_2

    .line 4536
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " vis="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    const-string v2, ""

    :goto_1
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 4532
    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4537
    instance-of p0, v0, Landroid/view/View;

    if-nez p0, :cond_3

    .line 4538
    const-string p0, "LSHook"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ccpc] \u538b\u5236\u5931\u8d25\uff1afindViewById \u6ca1\u62ff\u5230 View\uff08id=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4539
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4538
    invoke-static {p0, v0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 4540
    return-void

    .line 4542
    :cond_3
    check-cast v0, Landroid/view/View;

    .line 4543
    sget-object p0, Lswipe/LSHook;->SELECT_HIDE_WATCH:Ljava/util/WeakHashMap;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 4544
    :try_start_1
    sget-object v1, Lswipe/LSHook;->SELECT_HIDE_WATCH:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 4545
    const-string v0, "LSHook"

    const-string v1, "[ccpc] \u538b\u5236\uff1a\u8be5 View \u5df2\u6302\u8fc7\u76d1\u542c\uff0c\u8df3\u8fc7"

    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4546
    monitor-exit p0

    return-void

    .line 4548
    :cond_4
    sget-object v1, Lswipe/LSHook;->SELECT_HIDE_WATCH:Ljava/util/WeakHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4549
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 4551
    :try_start_2
    new-instance p0, Lswipe/LSHook$112;

    invoke-direct {p0}, Lswipe/LSHook$112;-><init>()V

    invoke-static {v0, p0}, Lswipe/LSHook;->bindPreDraw(Landroid/view/View;Lswipe/LSHook$PreDrawTick;)V

    .line 4557
    const/16 p0, 0x8

    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    .line 4558
    const-string p0, "LSHook"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ccpc] \u5df2\u538b\u5236\u591a\u9009\u6309\u94ae id=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08\u542b pre-draw \u6bcf\u5e27\u4fdd\u6301 GONE\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 4562
    goto :goto_2

    .line 4549
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 4560
    :catchall_1
    move-exception p0

    .line 4561
    const-string v0, "LSHook"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ccpc] \u538b\u5236\u591a\u9009\u6309\u94ae\u5f02\u5e38 id=0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 4563
    :goto_2
    return-void
.end method

.method private static relaxIdleToolbarClip(Ljava/lang/Object;Z)V
    .locals 5

    .line 3009
    :try_start_0
    const-string v0, "a"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3010
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 3011
    check-cast v0, Landroid/view/ViewGroup;

    .line 3012
    if-nez p1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 3013
    if-nez p1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 3015
    :cond_2
    const-string v0, "i"

    invoke-static {p0, v0}, Lswipe/LSHook;->getAppField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 3016
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    .line 3017
    check-cast p0, Landroid/view/ViewGroup;

    .line 3018
    if-eqz p1, :cond_3

    .line 3019
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_2

    .line 3020
    :cond_3
    move v0, v3

    .line 3021
    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v4

    invoke-virtual {p0, v0, v1, v0, v4}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 3022
    if-nez p1, :cond_4

    move v0, v2

    goto :goto_3

    :cond_4
    move v0, v3

    :goto_3
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 3023
    if-nez p1, :cond_5

    goto :goto_4

    :cond_5
    move v2, v3

    :goto_4
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3026
    :cond_6
    goto :goto_5

    .line 3025
    :catchall_0
    move-exception p0

    .line 3027
    :goto_5
    return-void
.end method

.method private static relaxParentClip(Landroid/view/View;)V
    .locals 2

    .line 6636
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 6637
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 6638
    check-cast p0, Landroid/view/ViewGroup;

    .line 6639
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 6640
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 6642
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6643
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6647
    :cond_1
    goto :goto_0

    .line 6646
    :catchall_0
    move-exception p0

    .line 6648
    :goto_0
    return-void
.end method

.method private static varargs resolveStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 1362
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 1363
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1364
    return-object p2

    .line 1365
    :catchall_0
    move-exception p2

    .line 1366
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u70ed\u8def\u5f84\u53cd\u5c04\u89e3\u6790\u5931\u8d25 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0, p2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1367
    const/4 p0, 0x0

    return-object p0
.end method

.method private static restoreAfterToolboxBack()V
    .locals 3

    .line 4832
    const-string v0, "LSHook"

    :try_start_0
    const-string v1, "com.bytedance.android.input.keyboard.InputView#c"

    const-string v2, "com.bytedance.android.doubaoime.ImeService#F"

    .line 4833
    invoke-static {v2}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 4832
    invoke-static {v1, v2}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 4834
    if-nez v1, :cond_0

    .line 4835
    return-void

    .line 4840
    :cond_0
    const-string v2, "toolbox_back"

    invoke-static {v2, v1}, Lswipe/LSHook;->restoreToolboxUi(Ljava/lang/String;Ljava/lang/Object;)V

    .line 4841
    const-string v1, "[toolbox_back] \u5df2\u6062\u590d\u952e\u76d8/\u5de5\u5177\u680f\uff08+\u624b\u5199\u677f\uff09"

    invoke-static {v0, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4844
    goto :goto_0

    .line 4842
    :catchall_0
    move-exception v1

    .line 4843
    const-string v2, "[toolbox_back] \u6062\u590d\u5931\u8d25"

    invoke-static {v0, v2, v1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4845
    :goto_0
    return-void
.end method

.method static restoreHandwriteBeforeMenu(Ljava/lang/Object;)V
    .locals 4

    .line 5164
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "swipe.ThemeManager"

    const-string v2, "isHandwriteBeforeMenu"

    invoke-static {v1, v2}, Lswipe/LSHook;->getAppStaticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 5165
    return-void

    .line 5167
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2, v0}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 5168
    const-string v0, "com.bytedance.android.input.keyboard.areacontrol.InputViewRoot#S0"

    invoke-static {v0, p0}, Lswipe/LSHook;->getAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 5169
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 5170
    check-cast p0, Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 5172
    :cond_1
    return-void
.end method

.method static restoreToolboxUi(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 5154
    invoke-static {p0}, Lswipe/LSHook;->restoreUiState(Ljava/lang/String;)V

    .line 5155
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "com.bytedance.android.doubaoime.KeyboardJni"

    const-string v1, "showToolbar"

    invoke-static {v0, v1, p0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5156
    invoke-static {p1}, Lswipe/LSHook;->restoreHandwriteBeforeMenu(Ljava/lang/Object;)V

    .line 5157
    return-void
.end method

.method static restoreUiState(Ljava/lang/String;)V
    .locals 3

    .line 5138
    invoke-static {p0}, Lswipe/LSHook;->calibrateWordSegFlags(Ljava/lang/String;)V

    .line 5139
    invoke-static {}, Lswipe/LSHook$PanelManager;->onCustomToolbarExited()V

    .line 5140
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "swipe.ThemeManager"

    const-string v2, "setKeyboardVisible"

    invoke-static {v1, v2, v0}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[restore] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LSHook"

    invoke-static {v0, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 5142
    return-void
.end method

.method public static runSelfTest()Z
    .locals 9

    .line 885
    const-string v0, "selfTest"

    const-string v1, "LSHook"

    const-class v2, Lswipe/LSHook;

    const/4 v3, 0x0

    :try_start_0
    sput v3, Lswipe/LSHook;->callCount:I

    .line 886
    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 887
    const-string v5, "onCall"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, [Ljava/lang/Object;

    aput-object v8, v7, v3

    invoke-virtual {v2, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 888
    new-instance v7, Lswipe/LSHook;

    invoke-direct {v7, v0}, Lswipe/LSHook;-><init>(Ljava/lang/String;)V

    .line 889
    iput-boolean v6, v7, Lswipe/LSHook;->targetStatic:Z

    .line 890
    const-class v0, Ljava/lang/String;

    iput-object v0, v7, Lswipe/LSHook;->returnType:Ljava/lang/Class;

    .line 891
    iput-object v2, v7, Lswipe/LSHook;->declaringClass:Ljava/lang/Class;

    .line 892
    iput v3, v7, Lswipe/LSHook;->expectedArity:I

    .line 893
    invoke-static {v4, v7, v5}, Lswipe/LSHook;->doHook(Ljava/lang/Object;Lswipe/LSHook;Ljava/lang/reflect/Method;)Ljava/lang/Object;

    move-result-object v0

    .line 894
    if-nez v0, :cond_0

    .line 895
    const-string v0, "selfTest: doHook \u8fd4\u56de null\uff0cLSPlant \u6ca1\u88c5\u4e0a hook"

    invoke-static {v1, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 896
    return v3

    .line 898
    :cond_0
    check-cast v0, Ljava/lang/reflect/Method;

    iput-object v0, v7, Lswipe/LSHook;->backup:Ljava/lang/reflect/Method;

    .line 899
    invoke-static {}, Lswipe/LSHook;->selfTest()Ljava/lang/String;

    move-result-object v0

    .line 900
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "selfTest: callCount="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v4, Lswipe/LSHook;->callCount:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", \u8fd4\u56de\u503c="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 901
    sget v0, Lswipe/LSHook;->callCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v0, :cond_1

    move v3, v6

    :cond_1
    return v3

    .line 902
    :catchall_0
    move-exception v0

    .line 903
    const-string v2, "selfTest \u5f02\u5e38"

    invoke-static {v1, v2, v0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 904
    return v3
.end method

.method public static selfTest()Ljava/lang/String;
    .locals 1

    .line 874
    const-string v0, "ORIGINAL"

    return-object v0
.end method

.method public static setAppField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 5

    .line 564
    const-string v0, "LSHook"

    if-nez p0, :cond_0

    .line 565
    return-void

    .line 567
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "(iput)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 569
    :try_start_0
    sget-object v2, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    .line 570
    if-nez v2, :cond_3

    .line 571
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    if-eqz v3, :cond_1

    .line 573
    :try_start_1
    invoke-virtual {v3, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 574
    goto :goto_1

    .line 575
    :catch_0
    move-exception v4

    .line 571
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3

    goto :goto_0

    .line 579
    :cond_1
    :goto_1
    if-nez v2, :cond_2

    .line 580
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u627e\u4e0d\u5230\u5b57\u6bb5 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 581
    return-void

    .line 583
    :cond_2
    const/4 p1, 0x1

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 584
    sget-object p1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 586
    :cond_3
    invoke-virtual {v2, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 590
    goto :goto_2

    .line 587
    :catchall_0
    move-exception p0

    .line 588
    sget-object p1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 589
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u5199\u5b57\u6bb5 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 591
    :goto_2
    return-void
.end method

.method public static setAppFieldResolved(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 673
    invoke-static {p0}, Lswipe/LSHook;->memberName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 674
    if-eqz p0, :cond_0

    .line 675
    invoke-static {p1, p0, p2}, Lswipe/LSHook;->setAppField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 677
    :cond_0
    return-void
.end method

.method public static setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 598
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(sput)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 600
    :try_start_0
    sget-object v1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    .line 601
    if-nez v1, :cond_0

    .line 602
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 603
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 604
    sget-object p0, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    :cond_0
    const/4 p0, 0x0

    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 610
    goto :goto_0

    .line 607
    :catchall_0
    move-exception p0

    .line 608
    sget-object p1, Lswipe/LSHook;->FIELD_CACHE:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u5199\u9759\u6001\u5b57\u6bb5 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "LSHook"

    invoke-static {p2, p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 611
    :goto_0
    return-void
.end method

.method public static setAppStaticFieldResolved(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 615
    if-eqz p0, :cond_1

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 619
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 620
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p1}, Lswipe/LSHook;->setAppStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 621
    return-void

    .line 616
    :cond_1
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5b57\u6bb5\u9776\u70b9\u65e0\u53ef\u7528\u89e3\u6790\u7ed3\u679c: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LSHook"

    invoke-static {p1, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    return-void
.end method

.method private static setBackgroundNull(Ljava/lang/Object;)V
    .locals 1

    .line 3579
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 3580
    check-cast p0, Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3582
    :cond_0
    return-void
.end method

.method private static setFloat([Ljava/lang/Object;IF)V
    .locals 0

    .line 1511
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    aput-object p2, p0, p1

    .line 1512
    return-void
.end method

.method public static setVerbose(Z)V
    .locals 0

    .line 1116
    sput-boolean p0, Lswipe/LSHook;->VERBOSE:Z

    .line 1117
    return-void
.end method

.method private static skipListContains(Ljava/lang/String;)Z
    .locals 11

    .line 1133
    sget-object v0, Lswipe/LSHook;->SKIP:Ljava/util/Set;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_7

    .line 1134
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1135
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1136
    nop

    .line 1137
    sget-object v4, Lswipe/LSHook;->skipFromProp:Ljava/lang/String;

    if-eqz v4, :cond_3

    .line 1138
    sget-object v4, Lswipe/LSHook;->skipFromProp:Ljava/lang/String;

    const-string v5, "[,\\s]+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    move v7, v6

    :goto_0
    if-ge v6, v5, :cond_4

    aget-object v8, v4, v6

    .line 1139
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 1140
    goto :goto_1

    .line 1142
    :cond_0
    const-string v9, "*"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 1143
    move v7, v2

    goto :goto_1

    .line 1144
    :cond_1
    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 1145
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v2

    invoke-virtual {v8, v1, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1147
    :cond_2
    invoke-virtual {v0, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1138
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1137
    :cond_3
    move v7, v1

    .line 1151
    :cond_4
    sput-object v0, Lswipe/LSHook;->SKIP:Ljava/util/Set;

    .line 1152
    sput-object v3, Lswipe/LSHook;->SKIP_PREFIX:Ljava/util/List;

    .line 1153
    sput-boolean v7, Lswipe/LSHook;->SKIP_ALL:Z

    .line 1154
    if-nez v7, :cond_5

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1155
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8df3\u8fc7\u6e05\u5355\uff08debug.dbi.skip\uff09= "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lswipe/LSHook;->skipFromProp:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1156
    if-eqz v7, :cond_6

    const-string v3, "  \u2192 \u5168\u8df3\uff08\u4e00\u4e2a Java hook \u90fd\u4e0d\u88c5\uff09"

    goto :goto_2

    :cond_6
    const-string v3, ""

    :goto_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1155
    const-string v3, "LSHook"

    invoke-static {v3, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1159
    :cond_7
    sget-boolean v0, Lswipe/LSHook;->SKIP_ALL:Z

    if-eqz v0, :cond_8

    .line 1160
    return v2

    .line 1162
    :cond_8
    sget-object v0, Lswipe/LSHook;->SKIP:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1163
    return v2

    .line 1165
    :cond_9
    move v0, v1

    :goto_3
    sget-object v3, Lswipe/LSHook;->SKIP_PREFIX:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_b

    .line 1166
    sget-object v3, Lswipe/LSHook;->SKIP_PREFIX:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1167
    return v2

    .line 1165
    :cond_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 1170
    :cond_b
    return v1
.end method

.method private static startClipboardImport()V
    .locals 4

    .line 2617
    const-string v0, "LSHook"

    :try_start_0
    invoke-static {}, Lswipe/ProcUtil;->isMainProcess()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2618
    return-void

    .line 2620
    :cond_0
    const-string v1, "com.bytedance.android.input.basic.IAppGlobals#a"

    invoke-static {v1}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2622
    const-string v2, "getContext"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2623
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 2624
    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Lswipe/ClipboardImporter;->start(Landroid/content/Context;)V

    goto :goto_0

    .line 2626
    :cond_1
    const-string v1, "[clip_import] \u62ff\u4e0d\u5230 Context\uff0c\u8df3\u8fc7"

    invoke-static {v0, v1}, Lswipe/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2630
    :goto_0
    goto :goto_1

    .line 2628
    :catchall_0
    move-exception v1

    .line 2629
    const-string v2, "[clip_import] \u542f\u52a8\u5931\u8d25"

    invoke-static {v0, v2, v1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2631
    :goto_1
    return-void
.end method

.method private static syncVideoBounds(Landroid/view/View;Landroid/view/View;)V
    .locals 3

    .line 7247
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    .line 7248
    return-void

    .line 7250
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setX(F)V

    .line 7251
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setY(F)V

    .line 7252
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 7253
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 7254
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 7255
    if-eqz v1, :cond_2

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v2, v0, :cond_1

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, p1, :cond_2

    .line 7256
    :cond_1
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 7257
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 7258
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 7260
    :cond_2
    return-void
.end method

.method private static tbActionName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 5876
    instance-of v0, p0, Ljava/lang/Enum;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Enum;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static tintEmojiBottomRow(Landroid/view/View;)V
    .locals 9

    .line 4069
    const-string v0, "findViewById"

    const-string v1, "LSHook"

    :try_start_0
    invoke-static {}, Lswipe/ThemeManager;->getEmojiTabBgColor()I

    move-result v2

    .line 4070
    invoke-static {}, Lswipe/ThemeManager;->getEmojiTabSelectBgColor()I

    move-result v3

    .line 4071
    invoke-static {}, Lswipe/ThemeManager;->getEmojiTabTextColor()I

    move-result v4

    .line 4072
    invoke-static {}, Lswipe/ThemeManager;->getEmojiSendBgColor()I

    move-result v5

    .line 4073
    invoke-static {}, Lswipe/ThemeManager;->getEmojiSendTextColor()I

    move-result v6

    .line 4075
    nop

    .line 4076
    const v7, 0x7f0a0197

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 4075
    invoke-static {p0, v0, v7}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 4077
    if-eqz v7, :cond_0

    .line 4078
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 4079
    instance-of v8, v7, Landroid/widget/ImageView;

    if-eqz v8, :cond_0

    .line 4080
    check-cast v7, Landroid/widget/ImageView;

    .line 4081
    invoke-static {}, Lswipe/ThemeManager;->getEmojiHistoryIconColor()I

    move-result v8

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    .line 4080
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 4085
    :cond_0
    const v7, 0x7f0a032c

    invoke-static {p0, v7, v2, v3, v4}, Lswipe/LSHook;->tintEmojiTab(Landroid/view/View;IIII)V

    .line 4086
    const v7, 0x7f0a0485

    invoke-static {p0, v7, v2, v3, v4}, Lswipe/LSHook;->tintEmojiTab(Landroid/view/View;IIII)V

    .line 4088
    nop

    .line 4089
    const v2, 0x7f0a01ab

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 4088
    invoke-static {p0, v0, v2}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 4090
    if-eqz p0, :cond_1

    .line 4091
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 4092
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 4093
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4096
    :cond_1
    const-string p0, "[emoji.bottom_row] \u5386\u53f2/\u5206\u7c7b/\u53d1\u9001 \u5df2\u8d34\u81ea\u5b9a\u4e49\u8272"

    invoke-static {v1, p0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4099
    goto :goto_0

    .line 4097
    :catchall_0
    move-exception p0

    .line 4098
    const-string v0, "[emoji.bottom_row] failed"

    invoke-static {v1, v0, p0}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4100
    :goto_0
    return-void
.end method

.method private static tintEmojiTab(Landroid/view/View;IIII)V
    .locals 3

    .line 4108
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "findViewById"

    invoke-static {p0, v0, p1}, Lswipe/LSHook;->callAppInstanceR(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 4109
    instance-of p1, p0, Lcom/google/android/material/tabs/TabLayout;

    if-nez p1, :cond_0

    .line 4110
    return-void

    .line 4112
    :cond_0
    check-cast p0, Lcom/google/android/material/tabs/TabLayout;

    .line 4114
    new-instance p1, Landroid/content/res/ColorStateList;

    const v0, 0x10100a1

    filled-new-array {v0}, [I

    move-result-object v0

    const v1, 0x10100a7

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [I

    filled-new-array {v0, v1, v2}, [[I

    move-result-object v0

    filled-new-array {p3, p3, p2}, [I

    move-result-object p2

    invoke-direct {p1, v0, p2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 4121
    new-instance p2, Lswipe/LSHook$1;

    invoke-direct {p2, p0, p1, p4}, Lswipe/LSHook$1;-><init>(Lcom/google/android/material/tabs/TabLayout;Landroid/content/res/ColorStateList;I)V

    .line 4141
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 4142
    invoke-virtual {p0}, Lcom/google/android/material/tabs/TabLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    new-instance p1, Lswipe/LSHook$2;

    invoke-direct {p1, p2}, Lswipe/LSHook$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 4149
    return-void
.end method

.method private static tintMoreCandidateSelectedTab(Landroid/view/View;)V
    .locals 4

    .line 3069
    nop

    .line 3070
    const v0, 0x7f0a056d

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 3071
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 3072
    return-void

    .line 3075
    :cond_0
    invoke-static {}, Lswipe/LSHook;->toolbarIconBgColor()I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 3076
    check-cast p0, Landroid/view/ViewGroup;

    .line 3077
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 3078
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 3079
    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 3080
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 3077
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3083
    :cond_2
    return-void
.end method

.method private static toolbarIconBgColor()I
    .locals 4

    .line 2938
    const-string v0, "swipe.ThemeManager"

    const-string v1, "getToolbarIconBgColor"

    invoke-static {v0, v1}, Lswipe/LSHook;->callAppStaticR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2939
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2940
    :goto_0
    const-string v2, "toolbar_icon_bg.value"

    invoke-static {v2}, Lswipe/LSHook;->firstTimeFor(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2941
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[cfg] toolbar_icon_bg = 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2942
    if-eqz v1, :cond_1

    const-string v1, ""

    goto :goto_1

    :cond_1
    const-string v1, "\uff08\u53d6\u4e0d\u5230 \u2192 \u56de\u9000\u900f\u660e\uff09"

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2941
    const-string v2, "LSHook"

    invoke-static {v2, v1}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2944
    :cond_2
    return v0
.end method

.method private static tryDeclared(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 344
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 345
    :catch_0
    move-exception p0

    .line 346
    const/4 p0, 0x0

    return-object p0
.end method

.method private static unbox(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 351
    const-class v0, Ljava/lang/Integer;

    if-ne p0, v0, :cond_0

    sget-object p0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 352
    :cond_0
    const-class v0, Ljava/lang/Boolean;

    if-ne p0, v0, :cond_1

    sget-object p0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 353
    :cond_1
    const-class v0, Ljava/lang/Long;

    if-ne p0, v0, :cond_2

    sget-object p0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 354
    :cond_2
    const-class v0, Ljava/lang/Float;

    if-ne p0, v0, :cond_3

    sget-object p0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 355
    :cond_3
    const-class v0, Ljava/lang/Double;

    if-ne p0, v0, :cond_4

    sget-object p0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 356
    :cond_4
    const-class v0, Ljava/lang/Short;

    if-ne p0, v0, :cond_5

    sget-object p0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 357
    :cond_5
    const-class v0, Ljava/lang/Byte;

    if-ne p0, v0, :cond_6

    sget-object p0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 358
    :cond_6
    const-class v0, Ljava/lang/Character;

    if-ne p0, v0, :cond_7

    sget-object p0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 359
    :cond_7
    return-object p0
.end method

.method private static vis(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 5028
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 5029
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5031
    :cond_0
    if-nez p0, :cond_1

    const-string p0, "null"

    goto :goto_0

    :cond_1
    const-string p0, "\u975eView"

    :goto_0
    return-object p0
.end method

.method private static watchSearchVisibility(Landroid/widget/RelativeLayout;Landroid/view/View;)V
    .locals 3

    .line 4588
    sget-object v0, Lswipe/LSHook;->SEARCH_HIDE_WATCH:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 4589
    :try_start_0
    sget-object v1, Lswipe/LSHook;->SEARCH_HIDE_WATCH:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4590
    monitor-exit v0

    return-void

    .line 4592
    :cond_0
    sget-object v1, Lswipe/LSHook;->SEARCH_HIDE_WATCH:Ljava/util/WeakHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4593
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4595
    new-instance v0, Lswipe/LSHook$104;

    invoke-direct {v0, p0}, Lswipe/LSHook$104;-><init>(Landroid/widget/RelativeLayout;)V

    invoke-static {p1, v0}, Lswipe/LSHook;->bindPreDraw(Landroid/view/View;Lswipe/LSHook$PreDrawTick;)V

    .line 4623
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 4624
    return-void

    .line 4593
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static wordSegPanelShowing()Z
    .locals 3

    .line 5040
    const-string v0, "w8.l#b"

    invoke-static {v0}, Lswipe/LSHook;->getAppStaticFieldResolved(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 5041
    instance-of v1, v0, Landroid/view/View;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 5042
    return v2

    .line 5044
    :cond_0
    check-cast v0, Landroid/view/View;

    .line 5049
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method


# virtual methods
.method public onCall([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 111
    sget v0, Lswipe/LSHook;->callCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lswipe/LSHook;->callCount:I

    .line 114
    iget-object v0, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-static {v0}, Lswipe/LSHook;->skipListContains(Ljava/lang/String;)Z

    move-result v0

    .line 116
    iget-object v2, p0, Lswipe/LSHook;->backup:Ljava/lang/reflect/Method;

    .line 117
    const-string v3, "["

    const-string v4, "LSHook"

    if-nez v2, :cond_0

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "] backup \u4e3a\u7a7a\uff0c\u65e0\u6cd5\u8c03\u56de\u539f\u65b9\u6cd5"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-direct {p0}, Lswipe/LSHook;->defaultValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 128
    :cond_0
    invoke-direct {p0, p1}, Lswipe/LSHook;->argsShapeOk([Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] \u56de\u8c03\u53c2\u6570\u5f62\u72b6\u4e0d\u5bf9\uff0c\u8df3\u8fc7\u672c\u6b21\u8c03\u7528\uff1a\u671f\u671b "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lswipe/LSHook;->expectedArity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 130
    iget-boolean v1, p0, Lswipe/LSHook;->targetStatic:Z

    if-eqz v1, :cond_1

    const-string v1, "\u9759\u6001"

    goto :goto_0

    :cond_1
    const-string v1, "\u5b9e\u4f8b\uff0cargs[0] \u5e94\u4e3a this"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u5b9e\u9645 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 131
    if-nez p1, :cond_2

    const-string v1, "null"

    goto :goto_1

    :cond_2
    array-length v1, p1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 132
    invoke-static {p1}, Lswipe/LSHook;->describeArgs([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 129
    invoke-static {v4, p1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    invoke-direct {p0}, Lswipe/LSHook;->defaultValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 137
    :cond_3
    const/4 v5, 0x0

    if-eqz v0, :cond_4

    move-object v6, v5

    goto :goto_2

    :cond_4
    iget-object v6, p0, Lswipe/LSHook;->before:Lswipe/LSHook$Before;

    .line 138
    :goto_2
    if-eqz v6, :cond_6

    .line 139
    new-instance v7, Lswipe/LSHook$Decision;

    invoke-direct {v7}, Lswipe/LSHook$Decision;-><init>()V

    .line 141
    :try_start_0
    invoke-interface {v6, p1, v7}, Lswipe/LSHook$Before;->before([Ljava/lang/Object;Lswipe/LSHook$Decision;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    goto :goto_3

    .line 142
    :catchall_0
    move-exception v6

    .line 143
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "] before \u52a8\u4f5c\u5f02\u5e38"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8, v6}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 145
    :goto_3
    iget-boolean v6, v7, Lswipe/LSHook$Decision;->handled:Z

    if-eqz v6, :cond_6

    .line 146
    iget-object p1, v7, Lswipe/LSHook$Decision;->value:Ljava/lang/Object;

    invoke-direct {p0, p1}, Lswipe/LSHook;->checkedReturn(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 149
    sget-boolean v0, Lswipe/LSHook;->VERBOSE:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] before \u62e6\u622a\uff0c\u8df3\u8fc7\u539f\u65b9\u6cd5\uff0c\u8fd4\u56de "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lswipe/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    :cond_5
    return-object p1

    .line 158
    :cond_6
    nop

    .line 159
    nop

    .line 161
    :try_start_1
    iget-boolean v6, p0, Lswipe/LSHook;->targetStatic:Z

    if-eqz v6, :cond_7

    .line 162
    invoke-virtual {v2, v5, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_4

    .line 164
    :cond_7
    const/4 v6, 0x0

    aget-object v6, p1, v6

    array-length v7, p1

    invoke-static {p1, v1, v7}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 168
    :goto_4
    move-object v2, v5

    goto :goto_5

    .line 166
    :catchall_1
    move-exception v1

    .line 167
    move-object v2, v1

    move-object v1, v5

    .line 171
    :goto_5
    if-eqz v0, :cond_8

    goto :goto_6

    :cond_8
    iget-object v5, p0, Lswipe/LSHook;->after:Lswipe/LSHook$Action;

    .line 172
    :goto_6
    if-eqz v5, :cond_9

    .line 174
    :try_start_2
    invoke-interface {v5, p1}, Lswipe/LSHook$Action;->after([Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 177
    goto :goto_7

    .line 175
    :catchall_2
    move-exception p1

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "] after \u52a8\u4f5c\u5f02\u5e38"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, p1}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 180
    :cond_9
    :goto_7
    if-nez v2, :cond_a

    .line 184
    return-object v1

    .line 181
    :cond_a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lswipe/LSHook;->tag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "] \u8c03\u7528\u539f\u65b9\u6cd5\u629b\u51fa\u5f02\u5e38\uff0c\u539f\u6837\u5f80\u5916\u4f20"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1, v2}, Lswipe/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 182
    throw v2
.end method
