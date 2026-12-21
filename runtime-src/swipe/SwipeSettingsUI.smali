.class public Lswipe/SwipeSettingsUI;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lswipe/SwipeSettingsUI$SafHelper;,
        Lswipe/SwipeSettingsUI$ColorSeekBarListener;,
        Lswipe/SwipeSettingsUI$ColorBlockClick;,
        Lswipe/SwipeSettingsUI$SectionToggleClick;,
        Lswipe/SwipeSettingsUI$AiSettingsClick;,
        Lswipe/SwipeSettingsUI$RestartImeClick;,
        Lswipe/SwipeSettingsUI$WebServerSettingsClick;,
        Lswipe/SwipeSettingsUI$WebServerToggleListener;,
        Lswipe/SwipeSettingsUI$WebServerCopyClick;,
        Lswipe/SwipeSettingsUI$WebServerOpenClick;,
        Lswipe/SwipeSettingsUI$FontEditRowClick;,
        Lswipe/SwipeSettingsUI$ConfigTextWatcher;,
        Lswipe/SwipeSettingsUI$KeyConfigClick;,
        Lswipe/SwipeSettingsUI$LogoEditClick;,
        Lswipe/SwipeSettingsUI$SettingSpinnerListener;,
        Lswipe/SwipeSettingsUI$SoundEditRowClick;,
        Lswipe/SwipeSettingsUI$SwitchConfigListener;,
        Lswipe/SwipeSettingsUI$TextEditorRowClick;,
        Lswipe/SwipeSettingsUI$ToolbarEnabledListener;,
        Lswipe/SwipeSettingsUI$ToolbarPositionClick;,
        Lswipe/SwipeSettingsUI$ToolbarAddButtonClick;,
        Lswipe/SwipeSettingsUI$WallpaperEditRowClick;,
        Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;,
        Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;,
        Lswipe/SwipeSettingsUI$AiProfileSaveClick;,
        Lswipe/SwipeSettingsUI$AiProfileMoveClick;,
        Lswipe/SwipeSettingsUI$MonetToggleListener;,
        Lswipe/SwipeSettingsUI$MonetPickClick;,
        Lswipe/SwipeSettingsUI$ColorTextWatcher;,
        Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;,
        Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;,
        Lswipe/SwipeSettingsUI$SafLaunchClick;,
        Lswipe/SwipeSettingsUI$FontUrlDownloadClick;,
        Lswipe/SwipeSettingsUI$FontResetClick;,
        Lswipe/SwipeSettingsUI$AppPickerClick;,
        Lswipe/SwipeSettingsUI$KeyConfigSaveClick;,
        Lswipe/SwipeSettingsUI$KeyConfigClearClick;,
        Lswipe/SwipeSettingsUI$LogoUrlDownloadClick;,
        Lswipe/SwipeSettingsUI$LogoResetClick;,
        Lswipe/SwipeSettingsUI$SoundUrlDownloadClick;,
        Lswipe/SwipeSettingsUI$SoundResetClick;,
        Lswipe/SwipeSettingsUI$TextEditorConfirmClick;,
        Lswipe/SwipeSettingsUI$PickColorAtCursorClick;,
        Lswipe/SwipeSettingsUI$ToolbarIconClearClick;,
        Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;,
        Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;,
        Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;,
        Lswipe/SwipeSettingsUI$WallpaperUrlDownloadClick;,
        Lswipe/SwipeSettingsUI$WallpaperResetClick;,
        Lswipe/SwipeSettingsUI$DictJobUiTask;,
        Lswipe/SwipeSettingsUI$DictJobTask;,
        Lswipe/SwipeSettingsUI$AiEffortListener;,
        Lswipe/SwipeSettingsUI$AiTestClick;,
        Lswipe/SwipeSettingsUI$AiProfileDeleteClick;,
        Lswipe/SwipeSettingsUI$AiProfileManageClick;,
        Lswipe/SwipeSettingsUI$AiProfileAddClick;,
        Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;,
        Lswipe/SwipeSettingsUI$AppPickerHelper;,
        Lswipe/SwipeSettingsUI$ToolbarPositionPickClick;,
        Lswipe/SwipeSettingsUI$ToolbarBtnClearClick;,
        Lswipe/SwipeSettingsUI$CancelFontDownloadClick;,
        Lswipe/SwipeSettingsUI$FontDownloadResult;,
        Lswipe/SwipeSettingsUI$DownloadFontTask;,
        Lswipe/SwipeSettingsUI$KeySwipeConfigSaveClick;,
        Lswipe/SwipeSettingsUI$RestartImeConfirmClick;,
        Lswipe/SwipeSettingsUI$UnusedTextWatcher;,
        Lswipe/SwipeSettingsUI$CancelSoundDownloadClick;,
        Lswipe/SwipeSettingsUI$SoundDownloadSuccess;,
        Lswipe/SwipeSettingsUI$DownloadSoundTask;,
        Lswipe/SwipeSettingsUI$CancelWallpaperDownloadClick;,
        Lswipe/SwipeSettingsUI$WallpaperDownloadSuccess;,
        Lswipe/SwipeSettingsUI$DownloadWallpaperTask;,
        Lswipe/SwipeSettingsUI$InvalidImageToast;,
        Lswipe/SwipeSettingsUI$CancelDownloadClick;,
        Lswipe/SwipeSettingsUI$DownloadFailedToast;,
        Lswipe/SwipeSettingsUI$LogoDownloadSuccess;,
        Lswipe/SwipeSettingsUI$DownloadLogoTask;
    }
.end annotation


# static fields
.field public static aiManagerDialog:Landroid/app/AlertDialog;

.field public static aiProfileSpinner:Landroid/widget/Spinner;

.field public static appPickerLabelEt:Landroid/widget/EditText;

.field public static customCommandEditText:Landroid/widget/EditText;

.field public static symbolTextView:Landroid/widget/TextView;

.field public static toolbarColorDarkEditText:Landroid/widget/EditText;

.field public static toolbarColorLightEditText:Landroid/widget/EditText;

.field public static toolbarCtx:Landroid/content/Context;

.field public static toolbarIconEditText:Landroid/widget/EditText;

.field public static toolbarIconSizeEditText:Landroid/widget/EditText;

.field public static toolbarIconStateText:Landroid/widget/TextView;

.field public static toolbarPreview:Landroid/widget/LinearLayout;

.field public static toolbarRadiusEditText:Landroid/widget/EditText;

.field public static toolbarSizeEditText:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 78
    invoke-static {}, Lswipe/SwipeSettingsUI;->webServerStatusText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static addColorBlockCell(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 2941
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2942
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2943
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2944
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 2945
    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v1, v3, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    .line 2946
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v1, v4, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    float-to-int v2, v2

    .line 2947
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2948
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2949
    invoke-virtual {p1, v2, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2950
    invoke-virtual {v4, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2951
    invoke-virtual {v4, v1}, Landroid/view/View;->setClickable(Z)V

    .line 2952
    invoke-static {p2}, Lswipe/SwipeManager;->getSwipeConfigRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2953
    const-string v1, "none"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2954
    move-object p1, p3

    .line 2957
    :cond_0
    :try_start_0
    invoke-static {p1}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2960
    goto :goto_0

    .line 2958
    :catch_0
    move-exception p1

    .line 2959
    const/high16 p1, -0x1000000

    .line 2961
    :goto_0
    invoke-static {v4, p1}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 2962
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2963
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2964
    new-instance p0, Lswipe/SwipeSettingsUI$ColorBlockClick;

    invoke-direct {p0, p2, v4, p3}, Lswipe/SwipeSettingsUI$ColorBlockClick;-><init>(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2965
    return-void
.end method

.method private static addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V
    .locals 3

    .line 2968
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2969
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2970
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2971
    const/16 v1, 0x10

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2972
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2973
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 2974
    invoke-virtual {v0, p4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2975
    const-string p1, "\u8272\u76f8 (Hue)"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2976
    sget p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_0

    .line 2977
    :cond_0
    const-string p1, "\u9971\u548c\u5ea6 (Saturation)"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/high16 p4, 0x42c80000    # 100.0f

    if-eqz p1, :cond_1

    .line 2978
    sget p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentS:F

    mul-float/2addr p1, p4

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_0

    .line 2979
    :cond_1
    const-string p1, "\u4eae\u5ea6 (Value)"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2980
    sget p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentV:F

    mul-float/2addr p1, p4

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_0

    .line 2982
    :cond_2
    sget p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2984
    :goto_0
    new-instance p1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;

    invoke-direct {p1, v0, p3, p2}, Lswipe/SwipeSettingsUI$ColorSeekBarListener;-><init>(Landroid/widget/SeekBar;Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 2985
    invoke-static {v0, p2}, Lswipe/SwipeSettingsUI;->setupSeekBarBackground(Landroid/widget/SeekBar;Ljava/lang/String;)V

    .line 2986
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2987
    return-void
.end method

.method private static addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 2991
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    .line 2992
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2993
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2994
    div-int/lit8 v0, v0, 0x3

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2995
    invoke-virtual {v2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2996
    invoke-virtual {v2, v1}, Landroid/view/View;->setClickable(Z)V

    .line 2997
    invoke-static {p2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2998
    const-string v0, "none"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2999
    move-object p1, p3

    .line 3002
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3005
    goto :goto_0

    .line 3003
    :catch_0
    move-exception p1

    .line 3004
    const/high16 p1, -0x1000000

    .line 3006
    :goto_0
    invoke-static {v2, p1}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 3007
    new-instance p1, Lswipe/SwipeSettingsUI$ColorBlockClick;

    invoke-direct {p1, p2, v2, p3}, Lswipe/SwipeSettingsUI$ColorBlockClick;-><init>(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3008
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3009
    return-void
.end method

.method public static aiProfileField(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 3012
    const-string v0, "\u0001"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 3013
    if-ltz p1, :cond_1

    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    aget-object p0, p0, p1

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method public static aiProfileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 3017
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 3018
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3019
    return-object v0

    .line 3021
    :cond_0
    const/4 v0, 0x3

    invoke-static {p0, v0}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 3022
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\u914d\u7f6e"

    :cond_1
    return-object p0
.end method

.method public static aiProfilesGet()[Ljava/lang/String;
    .locals 3

    .line 3026
    const-string v0, "ai_profiles"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3027
    const-string v1, "none"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    :goto_1
    return-object v0
.end method

.method public static aiProfilesSave([Ljava/lang/String;)V
    .locals 3

    .line 3031
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3032
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 3033
    if-eqz v1, :cond_0

    .line 3034
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3036
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3032
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3038
    :cond_1
    const-string p0, "ai_profiles"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 3039
    return-void
.end method

.method public static aiRefreshSpinner()V
    .locals 6

    .line 3042
    sget-object v0, Lswipe/SwipeSettingsUI;->aiProfileSpinner:Landroid/widget/Spinner;

    .line 3043
    if-eqz v0, :cond_1

    .line 3044
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3045
    const-string v2, "\u9009\u62e9\u914d\u7f6e"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3046
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiProfilesGet()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 3047
    invoke-static {v5}, Lswipe/SwipeSettingsUI;->aiProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3046
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 3049
    :cond_0
    new-instance v2, Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x1090008

    invoke-direct {v2, v3, v4, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 3050
    const v1, 0x1090009

    invoke-virtual {v2, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 3051
    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 3053
    :cond_1
    return-void
.end method

.method public static buildMonetToken()Ljava/lang/String;
    .locals 3

    .line 3056
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "monet:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    sget v2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    invoke-static {v1, v2}, Lswipe/SwipeSettingsUI;->getMonetColorName(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%02X"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static clearStaticRefs()V
    .locals 2

    .line 103
    const/4 v0, 0x0

    sput-object v0, Lswipe/SwipeSettingsUI;->aiProfileSpinner:Landroid/widget/Spinner;

    .line 104
    sput-object v0, Lswipe/SwipeSettingsUI;->appPickerLabelEt:Landroid/widget/EditText;

    .line 105
    sput-object v0, Lswipe/SwipeSettingsUI;->customCommandEditText:Landroid/widget/EditText;

    .line 106
    sput-object v0, Lswipe/SwipeSettingsUI;->symbolTextView:Landroid/widget/TextView;

    .line 107
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarColorDarkEditText:Landroid/widget/EditText;

    .line 108
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarColorLightEditText:Landroid/widget/EditText;

    .line 109
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarCtx:Landroid/content/Context;

    .line 110
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarIconEditText:Landroid/widget/EditText;

    .line 111
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarIconSizeEditText:Landroid/widget/EditText;

    .line 112
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarIconStateText:Landroid/widget/TextView;

    .line 113
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarPreview:Landroid/widget/LinearLayout;

    .line 114
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarRadiusEditText:Landroid/widget/EditText;

    .line 115
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarSizeEditText:Landroid/widget/EditText;

    .line 116
    sget-object v1, Lswipe/SwipeSettingsUI;->aiManagerDialog:Landroid/app/AlertDialog;

    .line 117
    if-eqz v1, :cond_0

    .line 119
    :try_start_0
    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    goto :goto_0

    .line 120
    :catchall_0
    move-exception v1

    .line 123
    :cond_0
    :goto_0
    sput-object v0, Lswipe/SwipeSettingsUI;->aiManagerDialog:Landroid/app/AlertDialog;

    .line 124
    sput-object v0, Lswipe/SwipeSettingsUI$SafHelper;->pendingActivity:Landroid/app/Activity;

    .line 125
    invoke-static {v0}, Lswipe/SwipeSettingsUI$SafHelper;->access$002(Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 126
    sput-object v0, Lswipe/SwipeSettingsUI$SafHelper;->pendingProgress:Landroid/app/ProgressDialog;

    .line 127
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogCheck:Landroid/widget/CheckBox;

    .line 128
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 129
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->hueSeekBar:Landroid/widget/SeekBar;

    .line 130
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->saturationSeekBar:Landroid/widget/SeekBar;

    .line 131
    return-void
.end method

.method private static create26KeyRow(Landroid/widget/TableLayout;Landroid/content/Context;Ljava/lang/String;F)V
    .locals 7

    .line 3060
    new-instance v0, Landroid/widget/TableRow;

    invoke-direct {v0, p1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 3061
    const/4 v1, 0x0

    cmpl-float v1, p3, v1

    const/4 v2, -0x2

    const/4 v3, 0x0

    if-lez v1, :cond_0

    .line 3062
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3063
    new-instance v5, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v5, v3, v2}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    .line 3064
    iput p3, v5, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 3065
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3066
    invoke-virtual {v0, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 3068
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    .line 3069
    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_1

    .line 3070
    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {p1, v6}, Lswipe/SwipeSettingsUI;->createKeyButton(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 3069
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 3072
    :cond_1
    if-lez v1, :cond_2

    .line 3073
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3074
    new-instance p1, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {p1, v3, v2}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    .line 3075
    iput p3, p1, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 3076
    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3077
    invoke-virtual {v0, p2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 3079
    :cond_2
    invoke-virtual {p0, v0}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 3080
    return-void
.end method

.method private static create26KeySettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 4

    .line 3083
    const-string v0, "26\u952e\u4e0b\u6ed1"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 3084
    new-instance v0, Landroid/widget/TableLayout;

    invoke-direct {v0, p1}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 3085
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TableLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3086
    const-string v1, "QWERTYUIOP"

    const/4 v2, 0x0

    invoke-static {v0, p1, v1, v2}, Lswipe/SwipeSettingsUI;->create26KeyRow(Landroid/widget/TableLayout;Landroid/content/Context;Ljava/lang/String;F)V

    .line 3087
    const-string v1, "ASDFGHJKL"

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v0, p1, v1, v2}, Lswipe/SwipeSettingsUI;->create26KeyRow(Landroid/widget/TableLayout;Landroid/content/Context;Ljava/lang/String;F)V

    .line 3088
    const-string v1, "ZXCVBNM"

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v0, p1, v1, v2}, Lswipe/SwipeSettingsUI;->create26KeyRow(Landroid/widget/TableLayout;Landroid/content/Context;Ljava/lang/String;F)V

    .line 3089
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3090
    return-void
.end method

.method private static create9KeySettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 7

    .line 3093
    const-string v0, "9\u952e\u4e0b\u6ed1"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 3094
    const/4 v0, 0x3

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createKeyboardGrid(Landroid/widget/LinearLayout;Landroid/content/Context;I)V

    .line 3095
    new-instance v0, Landroid/widget/TableLayout;

    invoke-direct {v0, p1}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 3096
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TableLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3097
    new-instance v1, Landroid/widget/TableRow;

    invoke-direct {v1, p1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 3098
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3099
    new-instance v4, Landroid/widget/TableRow$LayoutParams;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v3}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    .line 3100
    const/high16 v6, 0x3f000000    # 0.5f

    iput v6, v4, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 3101
    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3102
    invoke-virtual {v1, v2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 3103
    const/16 v2, 0x30

    invoke-static {p1, v2}, Lswipe/SwipeSettingsUI;->createKeyButton(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v2

    .line 3104
    invoke-virtual {v1, v2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 3105
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/TableRow$LayoutParams;

    const/high16 v4, 0x40000000    # 2.0f

    iput v4, v2, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 3106
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3107
    new-instance p1, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {p1, v5, v3}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    .line 3108
    iput v6, p1, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 3109
    invoke-virtual {v2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3110
    invoke-virtual {v1, v2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 3111
    invoke-virtual {v0, v1}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 3112
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3113
    return-void
.end method

.method private static createBlurSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 4

    .line 3116
    const-string v0, "\u52a8\u6001\u6a21\u7cca"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 3117
    const-string v0, "\u6a21\u7cca\u5f00\u5173"

    const-string v1, "blur_enabled"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3118
    const-string v0, "\u5e95\u680f\u9002\u914d"

    const-string v1, "blur_layout_stable"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3119
    const-string v0, "\u6a21\u7cca\u534a\u5f84(\u7ad6\u5c4f)"

    const-string v1, "blur_portrait_radius"

    const-string v2, "20"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3120
    const-string v0, "\u6a21\u7cca\u534a\u5f84(\u6a2a\u5c4f)"

    const-string v1, "blur_landscape_radius"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3121
    const-string v0, "\u52a8\u6001\u78e8\u7802\u8d28\u611f"

    const-string v1, "blur_grain_enabled"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3122
    const-string v0, "\u78e8\u7802\u566a\u70b9\u6d53\u5ea6"

    const-string v1, "blur_grain_opacity"

    const-string v2, "0.05"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3123
    const-string v0, "blur_grain_interval"

    const-string v1, "1000"

    const-string v3, "\u78e8\u7802\u5237\u65b0\u95f4\u9694"

    invoke-static {p0, p1, v3, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3124
    const-string v0, "\u78e8\u7802\u5237\u65b0\u6bd4\u4f8b"

    const-string v1, "blur_grain_update_ratio"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3125
    const-string v0, "blur_gradient_start#10FF0000"

    const-string v1, "blur_gradient_start_dark#B3000000"

    const-string v2, "\u6e10\u53d8\u8d77\u59cb"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3126
    const-string v0, "blur_gradient_center#108AA3BB"

    const-string v1, "blur_gradient_center_dark#B3818391"

    const-string v2, "\u6e10\u53d8\u4e2d\u95f4"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3127
    const-string v0, "blur_gradient_end#104F84FF"

    const-string v1, "blur_gradient_end_dark#B300546A"

    const-string v2, "\u6e10\u53d8\u7ed3\u675f"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3128
    const-string v0, "blur_gradient_orient"

    const-string v1, "7"

    const-string v2, "\u6e10\u53d8\u65b9\u5411(0-9)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3129
    const-string v0, "blur_gradient_radius"

    const-string v1, "500"

    const-string v2, "\u5f84\u5411\u6e10\u53d8\u534a\u5f84(\u65b9\u54118)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3130
    const-string v0, "\u626b\u63cf\u6e10\u53d8X\u8f74(\u65b9\u54119)"

    const-string v1, "blur_gradient_center_x"

    const-string v2, "0.5"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3131
    const-string v0, "\u626b\u63cf\u6e10\u53d8Y\u8f74(\u65b9\u54119)"

    const-string v1, "blur_gradient_center_y"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3132
    const-string v0, "blur_stroke_color#80FFFFFF"

    const-string v1, "blur_stroke_color_dark#80FFFFFF"

    const-string v2, "\u63cf\u8fb9\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3133
    const-string v0, "blur_stroke_size"

    const-string v1, "3"

    const-string v2, "\u63cf\u8fb9\u7c97\u7ec6(px)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3134
    const-string v0, "\u63cf\u8fb9-\u9876\u90e8"

    const-string v1, "blur_stroke_top"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3135
    const-string v0, "\u63cf\u8fb9-\u5e95\u90e8"

    const-string v1, "blur_stroke_bottom"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3136
    const-string v0, "\u63cf\u8fb9-\u5de6\u4fa7"

    const-string v1, "blur_stroke_left"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3137
    const-string v0, "\u63cf\u8fb9-\u53f3\u4fa7"

    const-string v1, "blur_stroke_right"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3138
    return-void
.end method

.method private static createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 12

    .line 3141
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3142
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3143
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3144
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3145
    const/16 v4, 0x10

    const/16 v5, 0x8

    invoke-virtual {v1, v4, v5, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3146
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3147
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3148
    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3149
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3150
    const/16 v7, 0x18

    invoke-virtual {v1, v7, v4, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3151
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3152
    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3153
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3154
    const v8, -0xe58c18

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3155
    const/4 v9, 0x1

    invoke-static {v9}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3156
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3157
    const/high16 v11, 0x3f800000    # 1.0f

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3158
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3159
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3160
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3161
    const-string v10, "\u25bc"

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3162
    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3163
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3164
    const/16 p2, 0x11

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3165
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2c

    invoke-direct {p2, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3166
    const/high16 p2, 0x42b40000    # 90.0f

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setRotation(F)V

    .line 3167
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3168
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3169
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3170
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3171
    invoke-virtual {p2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3172
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3173
    invoke-virtual {p1, v4, v6, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3174
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3175
    invoke-virtual {p2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3176
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3177
    new-instance p0, Lswipe/SwipeSettingsUI$SectionToggleClick;

    invoke-direct {p0, p2, v7}, Lswipe/SwipeSettingsUI$SectionToggleClick;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3178
    return-object p2
.end method

.method private static createColorOverrideSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 3

    .line 3182
    const-string v0, "\u989c\u8272\u8986\u76d6"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 3183
    const-string v0, "assets/skin/default/values/colors.xml"

    const-string v1, "skin_color_overrides"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createTextEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3185
    const-string v0, "toolbar_icon_bg_light#CCFFFFFF"

    const-string v1, "toolbar_icon_bg_dark#1FFFFFFF"

    const-string v2, "\u5de5\u5177\u680f\u56fe\u6807\u80cc\u666f"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3186
    const-string v0, "candidate_item_text_highlighted#FF4F84FF"

    const-string v1, "candidate_item_text_highlighted_dark#FFFFFFFF"

    const-string v2, "\u5019\u9009\u5b57\u9009\u4e2d\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3187
    const-string v0, "candidate_item_text_normal#d9000000"

    const-string v1, "candidate_item_text_normal_dark#FFFFFFFF"

    const-string v2, "\u5019\u9009\u5b57\u5019\u9009\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3188
    const-string v0, "bg_candidate_item_highlighted#FFFFFFFF"

    const-string v1, "bg_candidate_item_highlighted_dark#CC4F84FF"

    const-string v2, "\u5019\u9009\u5b57\u80cc\u666f\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3189
    const-string v0, "bg_candidate_item_pressed#FFFFFFFF"

    const-string v1, "bg_candidate_item_pressed_dark#33FFFFFF"

    const-string v2, "\u5019\u9009\u5b57\u6309\u4e0b\u80cc\u666f\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3190
    const-string v0, "swipe_clipboard_search_highlight#FF4F84FF"

    const-string v1, "swipe_clipboard_search_highlight_dark#FF4F84FF"

    const-string v2, "\u641c\u7d22\u5173\u952e\u8bcd\u9ad8\u4eae\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3191
    const-string v0, "swipe_clipboard_search_text#FF222222"

    const-string v1, "swipe_clipboard_search_text_dark#FFE0E0E0"

    const-string v2, "\u641c\u7d22\u5217\u8868\u6587\u5b57\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3192
    const-string v0, "ime_key_blue_clickable_bg_color#FF4F84FF"

    const-string v1, "ime_key_blue_clickable_bg_color_dark#FF4F84FF"

    const-string v2, "\u624b\u5199\u8fd4\u56de"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3193
    const-string v0, "ime_key_blue_clickable_press_bg_color#FFFFFFFF"

    const-string v1, "ime_key_blue_clickable_press_bg_color_dark#47FFFFFF"

    const-string v2, "\u624b\u5199\u8fd4\u56de\uff08\u6309\u4e0b\uff09"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3194
    const-string v0, "ime_key_gray_clickable_bg_color#FFBDC2C8"

    const-string v1, "ime_key_gray_clickable_bg_color_dark#FF343434"

    const-string v2, "\u624b\u5199\u529f\u80fd\u952e"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3195
    const-string v0, "ime_key_gray_clickable_press_bg_color#FFFFFFFF"

    const-string v1, "ime_key_gray_clickable_press_bg_color_dark#47FFFFFF"

    const-string v2, "\u624b\u5199\u529f\u80fd\u952e\uff08\u6309\u4e0b\uff09"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3196
    const-string v0, "ime_key_normal_bg_color#FFFFFFFF"

    const-string v1, "ime_key_normal_bg_color_dark#47FFFFFF"

    const-string v2, "\u624b\u5199\u6309\u952e"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3197
    const-string v0, "ime_key_normal_press_bg_color#FFBDC2C8"

    const-string v1, "ime_key_normal_press_bg_color_dark#FF343434"

    const-string v2, "\u624b\u5199\u6309\u952e\uff08\u6309\u4e0b\uff09"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3198
    const-string v0, "ime_key_shadow_color#4D000000"

    const-string v1, "ime_key_shadow_color_dark#66000000"

    const-string v2, "\u624b\u5199\u9634\u5f71"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3199
    const-string v0, "fusiyin_bubble_bg_light#FFFFFFFF"

    const-string v1, "fusiyin_bubble_bg_dark#FF5E5E5E"

    const-string v2, "\u4e5d\u952e\u4e0a\u6ed1\u6c14\u6ce1\u80cc\u666f"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3200
    const-string v0, "emoji_tab_bg#FFD3D5D8"

    const-string v1, "emoji_tab_bg_dark#FF2F2F2F"

    const-string v2, "\u8868\u60c5\u5e95\u680f\u80cc\u666f"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3201
    const-string v0, "emoji_tab_select_bg#FFF9F9FA"

    const-string v1, "emoji_tab_select_bg_dark#FF434343"

    const-string v2, "\u8868\u60c5\u5e95\u680f\u9009\u4e2d\u80cc\u666f"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3202
    const-string v0, "emoji_tab_text#FF000000"

    const-string v1, "emoji_tab_text_dark#FFFFFFFF"

    const-string v2, "\u8868\u60c5\u5e95\u680f\u6587\u5b57"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3203
    const-string v0, "emoji_history_icon#FF000000"

    const-string v1, "emoji_history_icon_dark#FFFFFFFF"

    const-string v2, "\u5386\u53f2\u8868\u60c5\u56fe\u6807"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3204
    const-string v0, "emoji_send_bg#FF4F84FF"

    const-string v1, "emoji_send_bg_dark#FF4F84FF"

    const-string v2, "\u8868\u60c5\u53d1\u9001\u6309\u94ae\u80cc\u666f"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3205
    const-string v0, "emoji_send_text#FFFFFFFF"

    const-string v1, "emoji_send_text_dark#FFFFFFFF"

    const-string v2, "\u8868\u60c5\u53d1\u9001\u6309\u94ae\u6587\u5b57"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3206
    return-void
.end method

.method private static createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 3209
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3210
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3211
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3212
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3213
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3214
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3215
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3216
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3217
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3218
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3219
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3220
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3221
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3222
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3223
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3224
    const/16 p2, 0x13

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3225
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3226
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3227
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3228
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3229
    invoke-static {p3}, Lswipe/SwipeSettingsUI;->specKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3}, Lswipe/SwipeSettingsUI;->specDef(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p1, p2, p3}, Lswipe/SwipeSettingsUI;->addColorBlockCell(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3230
    invoke-static {p4}, Lswipe/SwipeSettingsUI;->specKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p4}, Lswipe/SwipeSettingsUI;->specDef(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p1, p2, p3}, Lswipe/SwipeSettingsUI;->addColorBlockCell(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3231
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3232
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3233
    return-void
.end method

.method private static createDebugSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 16

    .line 3236
    move-object/from16 v0, p1

    const-string v1, "\u8c03\u8bd5\u83dc\u5355"

    move-object/from16 v2, p0

    invoke-static {v2, v0, v1}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 3237
    new-instance v2, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v2, v0}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3238
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3239
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v4}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3240
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3241
    invoke-virtual {v2, v5}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3242
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3243
    const/16 v9, 0x10

    const/4 v10, 0x3

    invoke-virtual {v6, v9, v10, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3244
    invoke-virtual {v2, v6}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3245
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3246
    const/4 v11, 0x0

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3247
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3248
    const/16 v12, 0x18

    invoke-virtual {v6, v12, v9, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3249
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3250
    const-string v14, "AI \u8bbe\u7f6e"

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3251
    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3252
    const/16 v15, 0x13

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 3253
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3254
    const/high16 v14, 0x3f800000    # 1.0f

    iput v14, v15, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3255
    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3256
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3257
    invoke-virtual {v2, v6}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3258
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3259
    new-instance v6, Lswipe/SwipeSettingsUI$AiSettingsClick;

    invoke-direct {v6, v0}, Lswipe/SwipeSettingsUI$AiSettingsClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3260
    invoke-static {v1, v0}, Lswipe/SwipeSettingsUI;->createWebServerRow(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    .line 3262
    new-instance v2, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v2, v0}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3263
    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3264
    invoke-virtual {v2, v4}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3265
    invoke-virtual {v2, v5}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3266
    invoke-virtual {v2, v5}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3267
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3268
    invoke-virtual {v3, v9, v10, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3269
    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3270
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3271
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3272
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3273
    invoke-virtual {v3, v12, v9, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3274
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3275
    const-string v5, "\u91cd\u542f\u8f93\u5165\u6cd5"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3276
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3277
    const/16 v5, 0x13

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 3278
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3279
    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3280
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3281
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3282
    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3283
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3284
    new-instance v1, Lswipe/SwipeSettingsUI$RestartImeClick;

    invoke-direct {v1, v0}, Lswipe/SwipeSettingsUI$RestartImeClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3285
    return-void
.end method

.method private static createExtraSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 3

    .line 3486
    const-string v0, "\u9644\u52a0\u529f\u80fd"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 3487
    const-string v0, "swipe_down_threshold"

    const-string v1, "30"

    const-string v2, "\u4e0b\u6ed1\u624b\u52bf\u9608\u503c"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3488
    const-string v0, "move_threshold_ud"

    const-string v1, "25"

    const-string v2, "\u6ed1\u9009(\u79fb)\u9608\u503c(\u4e0a\u4e0b)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3489
    const-string v0, "move_threshold_lr"

    const-string v1, "15"

    const-string v2, "\u6ed1\u9009(\u79fb)\u9608\u503c(\u5de6\u53f3)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3490
    const-string v0, "\u82f1\u6587\u952e\u76d8\u5355\u5b57\u6bcd\u6a21\u5f0f"

    const-string v1, "english_single_char_mode"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3491
    const-string v0, "word_seg_limit"

    const-string v1, "5000"

    const-string v2, "\u81ea\u52a8\u62c6\u8bcd\u4e0a\u9650"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3493
    const-string v0, "clipboard_count_limit"

    const-string v1, "2000"

    const-string v2, "\u526a\u8d34\u677f\u6570\u91cf\u4e0a\u9650"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3494
    const-string v0, "\u526a\u8d34\u677f\u81ea\u52a8\u5173\u95ed"

    const-string v1, "clipboard_auto_close"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3495
    const-string v0, "\u526a\u8d34\u677f\u70b9\u51fb\u7f6e\u9876"

    const-string v1, "clipboard_move_to_top"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3496
    const-string v0, "\u8de8\u8bbe\u5907\u526a\u8d34\u677f\u5199\u5165\u5386\u53f2"

    const-string v1, "remote_clipboard_to_history"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3497
    const-string v0, "\u5e38\u7528\u8bed\u81ea\u52a8\u5173\u95ed"

    const-string v1, "common_phrase_auto_close"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3498
    const-string v0, "\u5e38\u7528\u8bed\u70b9\u51fb\u7f6e\u9876"

    const-string v1, "common_phrase_move_to_top"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3499
    const-string v0, "\u81ea\u5b9a\u4e49\u6309\u952e\u97f3\u6548"

    const-string v1, "custom_sound_enabled"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3500
    const-string v0, "\u6309\u952e\u97f31-\u529f\u80fd\u952e"

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

    .line 3501
    const-string v0, "\u6309\u952e\u97f32-\u666e\u901a\u952e"

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

    .line 3502
    const-string v0, "\u6309\u952e\u97f33-\u56de\u8f66/\u786e\u8ba4"

    const/4 v1, 0x3

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

    .line 3503
    const-string v0, "\u6309\u952e\u97f34-\u5220\u9664\u952e"

    const/4 v1, 0x4

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V

    .line 3504
    const-string v0, "landscape_numeric_fullwidth"

    const-string v2, "\u6a2a\u5c4f9\u952e\u6570\u5b57\u5168\u5bbd\uff08\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548\uff09"

    invoke-static {p0, p1, v2, v0}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static createFontEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 3507
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3508
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3509
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3510
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3511
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3512
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3513
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3514
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3515
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3516
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3517
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3518
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3519
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3520
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3521
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3522
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3523
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3524
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3525
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3526
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3527
    const-string v3, "\u7f16\u8f91 \u25b6"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3528
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3529
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3530
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3531
    new-instance p2, Lswipe/SwipeSettingsUI$FontEditRowClick;

    invoke-direct {p2, p1}, Lswipe/SwipeSettingsUI$FontEditRowClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3532
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3533
    return-void
.end method

.method private static createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 3536
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3537
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3538
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3539
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3540
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3541
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3542
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3543
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3544
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3545
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3546
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3547
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3548
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3549
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3550
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3551
    const/16 p2, 0x13

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3552
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3553
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3554
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3555
    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 3556
    const/16 p1, 0x3002

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 3557
    invoke-static {p3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3558
    const-string v2, "none"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3559
    const-string p1, ""

    .line 3561
    :cond_0
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3562
    invoke-virtual {p2, p4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 3563
    new-instance p1, Lswipe/SwipeSettingsUI$ConfigTextWatcher;

    invoke-direct {p1, p3}, Lswipe/SwipeSettingsUI$ConfigTextWatcher;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 3564
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3565
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3566
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3567
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3568
    return-void
.end method

.method private static createKey3DSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 4

    .line 4050
    const-string v0, "\u7acb\u4f53\u6548\u679c"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 4054
    new-instance v0, Lswipe/SwipeSettingsUI$1;

    invoke-direct {v0}, Lswipe/SwipeSettingsUI$1;-><init>()V

    const-string v1, "\u5de5\u5177\u680f\u6309\u94ae\u7acb\u4f53\u6548\u679c"

    const-string v2, "key_3d_toolbar_enabled"

    invoke-static {p0, p1, v1, v2, v0}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 4063
    const-string v0, "\u4fa7\u680f\u6309\u94ae\u7acb\u4f53\u6548\u679c"

    const-string v1, "key_3d_sidebar_enabled"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4064
    const-string v0, "key_3d_icon_pad"

    const-string v1, "5"

    const-string v2, "\u56fe\u6807\u952e\u5e3d\u5916\u6269(dp)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4065
    const-string v0, "key_3d_icon_strength"

    const-string v1, "1.6"

    const-string v2, "\u56fe\u6807\u7acb\u4f53\u5f3a\u5ea6(\u500d)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4069
    new-instance v0, Lswipe/SwipeSettingsUI$2;

    invoke-direct {v0}, Lswipe/SwipeSettingsUI$2;-><init>()V

    const-string v1, "\u952e\u76d8\u6309\u952e\u7acb\u4f53\u6548\u679c"

    const-string v2, "key_3d_enabled"

    invoke-static {p0, p1, v1, v2, v0}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 4076
    const-string v0, "\u5185\u63cf\u8fb9\u7c97\u7ec6(dp)"

    const-string v1, "key_3d_stroke_width"

    const-string v2, "1.5"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4077
    const-string v0, "key_3d_stroke_top#66FFFFFF"

    const-string v1, "key_3d_stroke_top_dark#4DFFFFFF"

    const-string v3, "\u5185\u63cf\u8fb9-\u4e0a(\u4eae)"

    invoke-static {p0, p1, v3, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4078
    const-string v0, "key_3d_stroke_bottom#40000000"

    const-string v1, "key_3d_stroke_bottom_dark#59000000"

    const-string v3, "\u5185\u63cf\u8fb9-\u4e0b(\u6697)"

    invoke-static {p0, p1, v3, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4079
    const-string v0, "key_3d_shadow_offset"

    const-string v1, "2"

    const-string v3, "\u4e0b\u6295\u5f71\u504f\u79fb(dp)"

    invoke-static {p0, p1, v3, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4080
    const-string v0, "key_3d_shadow_blur"

    const-string v1, "4"

    const-string v3, "\u4e0b\u6295\u5f71\u6a21\u7cca(dp)"

    invoke-static {p0, p1, v3, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4081
    const-string v0, "key_3d_shadow_color#4D000000"

    const-string v1, "key_3d_shadow_color_dark#80000000"

    const-string v3, "\u4e0b\u6295\u5f71\u989c\u8272"

    invoke-static {p0, p1, v3, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4082
    const-string v0, "\u4e0a\u9ad8\u5149\u504f\u79fb(dp)"

    const-string v1, "key_3d_highlight_offset"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4083
    const-string v0, "key_3d_highlight_blur"

    const-string v1, "3"

    const-string v2, "\u4e0a\u9ad8\u5149\u6a21\u7cca(dp)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4084
    const-string v0, "key_3d_highlight_color#59FFFFFF"

    const-string v1, "key_3d_highlight_color_dark#40FFFFFF"

    const-string v2, "\u4e0a\u9ad8\u5149\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4085
    return-void
.end method

.method private static createKeyButton(Landroid/content/Context;I)Landroid/view/View;
    .locals 10

    .line 3572
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p0}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3573
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3574
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3575
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3576
    invoke-virtual {v0, v2}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3577
    new-instance v3, Landroid/widget/TableRow$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    .line 3578
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, v3, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 3579
    const/4 v4, 0x3

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/TableRow$LayoutParams;->setMargins(IIII)V

    .line 3580
    invoke-virtual {v0, v3}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3581
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3582
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3583
    const/16 v2, 0x11

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3584
    const/16 v4, 0x10

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3585
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3586
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "swipe_symbol_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3587
    const-string v6, "none"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 3588
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "swipe_symbol_display_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3589
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 3590
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 3592
    :cond_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3594
    :goto_0
    goto :goto_1

    .line 3595
    :cond_1
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3597
    :goto_1
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3598
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3599
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3600
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3601
    const/16 v7, 0x31

    if-lt p1, v7, :cond_3

    const/16 v7, 0x39

    if-le p1, v7, :cond_2

    goto :goto_2

    .line 3604
    :cond_2
    invoke-static {p1}, Lswipe/SwipeSettingsUI;->get9KeyDisplayName(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    .line 3602
    :cond_3
    :goto_2
    const/16 v7, 0x30

    if-ne p1, v7, :cond_4

    const-string v7, "SPACE"

    goto :goto_3

    :cond_4
    int-to-char v7, p1

    invoke-static {v7}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v7

    .line 3606
    :goto_3
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3607
    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3608
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3609
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3610
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3611
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "swipe_custom_command_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "label_"

    if-eqz v7, :cond_7

    .line 3612
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3613
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 3614
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3615
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 3616
    const-string v6, "\u65e0"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 3618
    :cond_5
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3620
    :goto_4
    goto :goto_5

    .line 3621
    :cond_6
    invoke-static {v7}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3623
    :goto_5
    goto :goto_6

    .line 3624
    :cond_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3625
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 3626
    const-string v6, "\u6307\u4ee4"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 3628
    :cond_8
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3631
    :goto_6
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3632
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3633
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3634
    new-instance v1, Lswipe/SwipeSettingsUI$KeyConfigClick;

    invoke-direct {v1, p0, p1, v5, v4}, Lswipe/SwipeSettingsUI$KeyConfigClick;-><init>(Landroid/content/Context;ILandroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3635
    invoke-virtual {v0, v3}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3636
    return-object v0
.end method

.method private static createKeyboardGrid(Landroid/widget/LinearLayout;Landroid/content/Context;I)V
    .locals 8

    .line 3642
    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    .line 3643
    nop

    .line 3644
    const/16 v0, 0x31

    const/16 v1, 0x9

    goto :goto_0

    .line 3646
    :cond_0
    nop

    .line 3647
    const/16 v0, 0x41

    const/16 v1, 0x1a

    .line 3649
    :goto_0
    new-instance v2, Landroid/widget/TableLayout;

    invoke-direct {v2, p1}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 3650
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/TableLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3651
    nop

    .line 3652
    nop

    .line 3653
    new-instance v3, Landroid/widget/TableRow;

    invoke-direct {v3, p1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 3654
    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_1
    if-ge v5, v1, :cond_2

    .line 3655
    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->createKeyButton(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 3656
    add-int/lit8 v6, v6, 0x1

    .line 3657
    if-lt v6, p2, :cond_1

    .line 3658
    invoke-virtual {v2, v3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 3659
    nop

    .line 3660
    new-instance v3, Landroid/widget/TableRow;

    invoke-direct {v3, p1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    move v6, v4

    .line 3662
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 3654
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 3664
    :cond_2
    invoke-virtual {v3}, Landroid/widget/TableRow;->getChildCount()I

    move-result p1

    if-lez p1, :cond_3

    .line 3665
    invoke-virtual {v2, v3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 3667
    :cond_3
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3668
    return-void
.end method

.method private static createLogoEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 3671
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3672
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3673
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3674
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3675
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3676
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3677
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3678
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3679
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3680
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3681
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3682
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3683
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3684
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3685
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3686
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3687
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3688
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3689
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3690
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3691
    const-string v3, "\u7f16\u8f91 \u25b6"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3692
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3693
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3694
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3695
    new-instance p2, Lswipe/SwipeSettingsUI$LogoEditClick;

    invoke-direct {p2, p1}, Lswipe/SwipeSettingsUI$LogoEditClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3696
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3697
    return-void
.end method

.method private static createSettingRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 3700
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3701
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3702
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3703
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3704
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3705
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3706
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3707
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3708
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3709
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3710
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3711
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3712
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3713
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3714
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3715
    const/16 p2, 0x13

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3716
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3717
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3718
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3719
    new-instance p2, Landroid/widget/Spinner;

    invoke-direct {p2, p1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 3720
    const/16 v3, 0x15

    new-array v5, v3, [Ljava/lang/String;

    .line 3721
    move v6, v2

    :goto_0
    if-ge v6, v3, :cond_0

    .line 3722
    invoke-static {v6}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    .line 3721
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3724
    :cond_0
    new-instance v3, Landroid/widget/ArrayAdapter;

    const v6, 0x1090008

    invoke-direct {v3, p1, v6, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 3725
    const p1, 0x1090009

    invoke-virtual {v3, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 3726
    invoke-virtual {p2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 3727
    invoke-static {p3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1, v2}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 3728
    new-instance p1, Lswipe/SwipeSettingsUI$SettingSpinnerListener;

    invoke-direct {p1, p3}, Lswipe/SwipeSettingsUI$SettingSpinnerListener;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 3729
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3730
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3731
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3732
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3733
    return-void
.end method

.method public static createSettingsUI(Landroid/app/Activity;)V
    .locals 3

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->create26KeySettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->createSwipeLabelSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->createExtraSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {v1, p0}, Lwork/doubao/gesture/runtime/SettingsAugment;->addBackupSection(Landroid/widget/LinearLayout;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private static createSoundEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;I)V
    .locals 6

    .line 3777
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3778
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3779
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3780
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3781
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3782
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3783
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3784
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3785
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3786
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3787
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3788
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3789
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3790
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3791
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3792
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3793
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3794
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3795
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3796
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3797
    const-string v3, "\u7f16\u8f91 \u25b6"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3798
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3799
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3800
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3801
    new-instance p2, Lswipe/SwipeSettingsUI$SoundEditRowClick;

    invoke-direct {p2, p1, p3}, Lswipe/SwipeSettingsUI$SoundEditRowClick;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, p2}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3802
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3803
    return-void
.end method

.method private static createSwipeLabelSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 3

    .line 3806
    const-string v0, "\u4e0b\u6ed1\u6807\u7b7e"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 3807
    const-string v0, "\u663e\u793a\u4e0b\u6ed1\u529f\u80fd\u6807\u7b7e"

    const-string v1, "show_swipe_label"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3808
    const-string v0, "swipe_label_color_light#FF000000"

    const-string v1, "swipe_label_color_dark#F2FFFFFF"

    const-string v2, "\u6807\u7b7e\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3809
    const-string v0, "swipe_label_size"

    const-string v1, "20"

    const-string v2, "\u6807\u7b7e\u5b57\u53f7\u5927\u5c0f"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3810
    const-string v0, "swipe_symbol_color_light#FF000000"

    const-string v1, "swipe_symbol_color_dark#F2FFFFFF"

    const-string v2, "\u4e0a\u6ed1\u7b26\u53f7\u989c\u8272"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3811
    const-string v0, "swipe_symbol_size"

    const-string v1, "0"

    const-string v2, "\u4e0a\u6ed1\u7b26\u53f7\u5b57\u53f7"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3812
    return-void
.end method

.method private static createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 3815
    new-instance v0, Lswipe/SwipeSettingsUI$SwitchConfigListener;

    invoke-direct {v0, p3}, Lswipe/SwipeSettingsUI$SwitchConfigListener;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1, p2, p3, v0}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lswipe/SwipeSettingsUI$SwitchConfigListener;)V

    .line 3816
    return-void
.end method

.method private static createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 3821
    new-instance v0, Lswipe/SwipeSettingsUI$SwitchConfigListener;

    invoke-direct {v0, p3, p4}, Lswipe/SwipeSettingsUI$SwitchConfigListener;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-static {p0, p1, p2, p3, v0}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lswipe/SwipeSettingsUI$SwitchConfigListener;)V

    .line 3822
    return-void
.end method

.method private static createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lswipe/SwipeSettingsUI$SwitchConfigListener;)V
    .locals 6

    .line 3826
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3827
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3828
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3829
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3830
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3831
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3832
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3833
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3834
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3835
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3836
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3837
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3838
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3839
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3840
    const/16 p2, 0x13

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3841
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3842
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3843
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3844
    new-instance p2, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    invoke-direct {p2, p1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;-><init>(Landroid/content/Context;)V

    .line 3845
    invoke-static {p3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "true"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p2, p1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 3846
    invoke-virtual {p2, p4}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3847
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3848
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3849
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3850
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3851
    return-void
.end method

.method private static createTextEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 3854
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3855
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3856
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3857
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3858
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3859
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3860
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3861
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3862
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3863
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3864
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3865
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3866
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3867
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3868
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3869
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3870
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3871
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3872
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3873
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3874
    const-string v3, "\u7f16\u8f91 \u25b6"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3875
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3876
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3877
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3878
    new-instance p2, Lswipe/SwipeSettingsUI$TextEditorRowClick;

    invoke-direct {p2, p1, p3}, Lswipe/SwipeSettingsUI$TextEditorRowClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3879
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3880
    return-void
.end method

.method private static createTextInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 3883
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3884
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3885
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3886
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3887
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3888
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3889
    const/4 v3, 0x3

    const/16 v5, 0x10

    invoke-virtual {v2, v5, v3, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3890
    invoke-virtual {v0, v2}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3891
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3892
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3893
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3894
    const/16 v6, 0x18

    invoke-virtual {v2, v6, v5, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3895
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3896
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3897
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3898
    const/16 p2, 0x13

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3899
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3900
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3901
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3902
    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 3903
    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 3904
    invoke-static {p3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3905
    const-string v1, "none"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3906
    const-string p1, ""

    .line 3908
    :cond_0
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3909
    invoke-virtual {p2, p4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 3910
    new-instance p1, Lswipe/SwipeSettingsUI$ConfigTextWatcher;

    invoke-direct {p1, p3}, Lswipe/SwipeSettingsUI$ConfigTextWatcher;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 3911
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3912
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3913
    invoke-virtual {v0, v2}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3914
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3915
    return-void
.end method

.method private static createThemeSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 5

    .line 3918
    const-string v0, "\u754c\u9762\u5fae\u8c03"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 3919
    const-string v0, "\u952e\u76d8\u5706\u89d2-\u5de6\u4e0a"

    const-string v1, "blur_corner_radius_tl"

    const-string v2, "0"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3920
    const-string v0, "\u952e\u76d8\u5706\u89d2-\u53f3\u4e0a"

    const-string v1, "blur_corner_radius_tr"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3921
    const-string v0, "\u952e\u76d8\u5706\u89d2-\u53f3\u4e0b"

    const-string v1, "blur_corner_radius_br"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3922
    const-string v0, "\u952e\u76d8\u5706\u89d2-\u5de6\u4e0b"

    const-string v1, "blur_corner_radius_bl"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3923
    const-string v0, "\u8ddf\u968f\u7cfb\u7edf\u5b57\u4f53"

    const-string v1, "use_system_font"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3924
    const-string v0, "\u624b\u5199\u952e\u76d8\u7b49\u9ad8"

    const-string v1, "handwrite_height_equal"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3925
    const-string v0, "\u9690\u85cf\u9876\u90e8\u8fb9\u6846"

    const-string v1, "hide_top_border"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3926
    const-string v0, "\u81ea\u5b9a\u4e49\u5de5\u5177\u680fLOGO"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createLogoEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 3927
    const-string v0, "\u81ea\u5b9a\u4e49\u952e\u76d8\u58c1\u7eb8"

    const-string v1, "custom_keyboard_bg"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3928
    const-string v0, "\u58c1\u7eb8\u94fe\u63a5\uff08\u56fe\u7247/\u89c6\u9891\uff09"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createWallpaperEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 3929
    const-string v0, "\u6309\u952e\u5706\u89d2"

    const-string v1, "key_corner_radius"

    const-string v3, "6"

    invoke-static {p0, p1, v0, v1, v3}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3930
    const-string v0, "\u5019\u9009\u5b57\u80cc\u666f\u5706\u89d2"

    const-string v1, "candidate_corner_radius"

    invoke-static {p0, p1, v0, v1, v3}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3931
    const-string v0, "\u62fc\u97f3\u4e32\u5de6\u8fb9\u8ddd(\u7ad6\u5c4f)"

    const-string v1, "pinyin_margin_portrait"

    const-string v3, "5"

    invoke-static {p0, p1, v0, v1, v3}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3932
    const-string v0, "\u62fc\u97f3\u4e32\u5de6\u8fb9\u8ddd(\u6a2a\u5c4f)"

    const-string v1, "pinyin_margin_landscape"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3933
    const-string v0, "\u62fc\u97f3\u4e32\u5de6\u8fb9\u8ddd(\u60ac\u6d6e)"

    const-string v1, "pinyin_margin_floating"

    const-string v4, "8"

    invoke-static {p0, p1, v0, v1, v4}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3934
    const-string v0, "\u5019\u9009\u8bcd\u5de6\u8fb9\u8ddd(\u7ad6\u5c4f)"

    const-string v1, "candidate_offset_portrait"

    invoke-static {p0, p1, v0, v1, v3}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3935
    const-string v0, "\u5019\u9009\u8bcd\u5de6\u8fb9\u8ddd(\u6a2a\u5c4f)"

    const-string v1, "candidate_offset_landscape"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3936
    const-string v0, "\u5019\u9009\u8bcd\u5de6\u8fb9\u8ddd(\u60ac\u6d6e)"

    const-string v1, "candidate_offset_floating"

    invoke-static {p0, p1, v0, v1, v4}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3937
    return-void
.end method

.method private static createToolbarSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 17

    .line 3941
    move-object/from16 v0, p1

    const-string v1, "\u589e\u5f3a\u4fa7\u680f"

    move-object/from16 v2, p0

    invoke-static {v2, v0, v1}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 3942
    new-instance v2, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v2, v0}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3943
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3944
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v4}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3945
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3946
    const/16 v8, 0x10

    const/4 v9, 0x3

    invoke-virtual {v5, v8, v9, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3947
    invoke-virtual {v2, v5}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3948
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3949
    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3950
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3951
    const/16 v11, 0x18

    invoke-virtual {v5, v11, v8, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3952
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3953
    const-string v13, "\u542f\u7528\u589e\u5f3a\u4fa7\u680f"

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3954
    const/high16 v13, 0x41800000    # 16.0f

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3955
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3956
    const/high16 v15, 0x3f800000    # 1.0f

    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3957
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3958
    new-instance v14, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    invoke-direct {v14, v0}, Lcom/google/android/material/switchmaterial/SwitchMaterial;-><init>(Landroid/content/Context;)V

    .line 3959
    const-string v16, "toolbar_enabled"

    invoke-static/range {v16 .. v16}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v13, "true"

    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual {v14, v13}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 3960
    new-instance v13, Lswipe/SwipeSettingsUI$ToolbarEnabledListener;

    invoke-direct {v13}, Lswipe/SwipeSettingsUI$ToolbarEnabledListener;-><init>()V

    invoke-virtual {v14, v13}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3961
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3962
    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3963
    invoke-virtual {v2, v5}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3964
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3965
    new-instance v2, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v2, v0}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3966
    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3967
    invoke-virtual {v2, v4}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3968
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3969
    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3970
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3971
    invoke-virtual {v3, v8, v9, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3972
    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3973
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3974
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3975
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3976
    invoke-virtual {v3, v11, v8, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3977
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3978
    const-string v5, "\u4fa7\u680f\u4f4d\u7f6e"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3979
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3980
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3981
    const/high16 v9, 0x3f800000    # 1.0f

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3982
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3983
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3984
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3985
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3986
    const-string v5, "toolbar_position"

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3987
    const-string v9, "bottom"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 3988
    const-string v5, "\u5e95\u90e8 \u25b6"

    goto :goto_0

    .line 3989
    :cond_0
    const-string v9, "left"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 3990
    const-string v5, "\u5de6\u4fa7 \u25b6"

    goto :goto_0

    .line 3992
    :cond_1
    const-string v9, "right"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "\u53f3\u4fa7 \u25b6"

    goto :goto_0

    :cond_2
    const-string v5, "\u9876\u90e8 \u25b6"

    .line 3994
    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3995
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3996
    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3997
    new-instance v3, Lswipe/SwipeSettingsUI$ToolbarPositionClick;

    invoke-direct {v3, v0, v4}, Lswipe/SwipeSettingsUI$ToolbarPositionClick;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3998
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3999
    const-string v2, "\u5de6\u53f3\u4fa7\u680f\u5bbd\u5ea6"

    const-string v3, "toolbar_side_width"

    const-string v4, "38"

    invoke-static {v1, v0, v2, v3, v4}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4000
    const-string v2, "\u4e0a\u4e0b\u4fa7\u680f\u9ad8\u5ea6"

    const-string v3, "toolbar_hb_height"

    invoke-static {v1, v0, v2, v3, v4}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4001
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4002
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4003
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4004
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 4005
    const/high16 v4, 0x42100000    # 36.0f

    mul-float/2addr v4, v3

    float-to-int v4, v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 4006
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4007
    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v3, v5

    float-to-int v3, v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4008
    sput-object v2, Lswipe/SwipeSettingsUI;->toolbarPreview:Landroid/widget/LinearLayout;

    .line 4009
    sput-object v0, Lswipe/SwipeSettingsUI;->toolbarCtx:Landroid/content/Context;

    .line 4010
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4011
    invoke-static {}, Lswipe/SwipeSettingsUI;->refreshToolbarPreview()V

    .line 4012
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4013
    const-string v3, "\uff0b \u6dfb\u52a0\u6309\u94ae"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4014
    invoke-static {v2}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4015
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4016
    const/16 v4, 0x8

    invoke-virtual {v3, v8, v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 4017
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4018
    new-instance v3, Lswipe/SwipeSettingsUI$ToolbarAddButtonClick;

    invoke-direct {v3, v0}, Lswipe/SwipeSettingsUI$ToolbarAddButtonClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4019
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4020
    return-void
.end method

.method private static createTouchEffectSettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 5

    .line 4023
    const-string v0, "\u89e6\u6478\u7279\u6548"

    invoke-static {p0, p1, v0}, Lswipe/SwipeSettingsUI;->createCollapsibleSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 4024
    const-string v1, "touch_effect_enabled"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4025
    const-string v0, "\u7279\u6548\u7f6e\u5e95"

    const-string v1, "touch_effect_underlayer"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4026
    const-string v0, "\u6269\u6563\u8303\u56f4"

    const-string v1, "touch_effect_radius"

    const-string v2, "100"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4027
    const-string v0, "\u6301\u7eed\u65f6\u95f4"

    const-string v1, "touch_effect_duration"

    const-string v3, "1000"

    invoke-static {p0, p1, v0, v1, v3}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4028
    const-string v0, "touch_effect_color_center#992F00FF"

    const-string v1, "touch_effect_color_center_dark#992F00FF"

    const-string v4, "\u4e2d\u5fc3\u989c\u8272"

    invoke-static {p0, p1, v4, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4029
    const-string v0, "touch_effect_color_inner#992F00FF"

    const-string v1, "touch_effect_color_inner_dark#992F00FF"

    const-string v4, "\u5185\u5708\u989c\u8272"

    invoke-static {p0, p1, v4, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4030
    const-string v0, "touch_effect_color_outer#662F00FF"

    const-string v1, "touch_effect_color_outer_dark#662F00FF"

    const-string v4, "\u5916\u5708\u989c\u8272"

    invoke-static {p0, p1, v4, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4031
    const-string v0, "touch_effect_color_edge#002F00FF"

    const-string v1, "touch_effect_color_edge_dark#002F00FF"

    const-string v4, "\u8fb9\u7f18\u989c\u8272"

    invoke-static {p0, p1, v4, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4032
    const-string v0, "\u6309\u952e\u5149\u6548"

    const-string v1, "key_effect_glow"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4033
    const-string v0, "key_effect_color#FF0000FF"

    const-string v1, "key_effect_color_dark#FF0000FF"

    const-string v4, "\u5149\u6548\u989c\u8272"

    invoke-static {p0, p1, v4, v0, v1}, Lswipe/SwipeSettingsUI;->createColorPairRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4034
    const-string v0, "\u968f\u673a\u5149\u6548\u989c\u8272"

    const-string v1, "key_effect_random_color"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4035
    const-string v0, "key_effect_duration"

    const-string v1, "500"

    const-string v4, "\u5149\u6548\u6301\u7eed\u65f6\u95f4"

    invoke-static {p0, p1, v4, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4036
    const-string v0, "\u8fde\u9501\u4f20\u67d3"

    const-string v1, "key_effect_chain"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4037
    const-string v0, "\u4f20\u67d3\u5ef6\u8fdf"

    const-string v1, "key_effect_chain_delay"

    invoke-static {p0, p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4038
    const-string v0, "key_effect_chain_max"

    const-string v1, "1"

    const-string v2, "\u4f20\u67d3\u5c42\u6570"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4039
    const-string v0, "\u67d4\u6027\u53cd\u9988"

    const-string v1, "key_jelly_enabled"

    invoke-static {p0, p1, v0, v1}, Lswipe/SwipeSettingsUI;->createSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4040
    const-string v0, "key_jelly_scale"

    const-string v1, "0.5"

    const-string v2, "\u67d4\u6027\u5e45\u5ea6(0.1-0.8)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4041
    const-string v0, "\u67d4\u6027\u65f6\u957f(ms)"

    const-string v1, "key_jelly_duration"

    invoke-static {p0, p1, v0, v1, v3}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4042
    const-string v0, "key_jelly_tilt"

    const-string v1, "0"

    const-string v2, "\u67d4\u6027\u89d2\u5ea6(0-90)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4043
    const-string v0, "key_jelly_bgsquash"

    const-string v1, "0.75"

    const-string v2, "\u80cc\u666f\u8ddf\u968f(0-1)"

    invoke-static {p0, p1, v2, v0, v1}, Lswipe/SwipeSettingsUI;->createInputRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4044
    return-void
.end method

.method private static createWallpaperEditorRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 4088
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 4089
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 4090
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 4091
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 4092
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 4093
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4094
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 4095
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4096
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4097
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4098
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4099
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4100
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4101
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4102
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4103
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4104
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 4105
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4106
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4107
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4108
    const-string v3, "\u7f16\u8f91 \u25b6"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4109
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4110
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4111
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 4112
    new-instance p2, Lswipe/SwipeSettingsUI$WallpaperEditRowClick;

    invoke-direct {p2, p1}, Lswipe/SwipeSettingsUI$WallpaperEditRowClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4113
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4114
    return-void
.end method

.method private static createWebServerRow(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 6

    .line 3291
    new-instance v0, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 3292
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 3293
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 3294
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 3295
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 3296
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3297
    const/4 v2, 0x3

    const/16 v4, 0x10

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3298
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3299
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3300
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3301
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3302
    const/16 v5, 0x18

    invoke-virtual {v1, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3303
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3304
    const-string v5, "\u7ba1\u7406\u670d\u52a1\u5668"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3305
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3306
    const/16 v5, 0x13

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 3307
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3308
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3309
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3310
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3311
    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 3312
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3313
    new-instance p0, Lswipe/SwipeSettingsUI$WebServerSettingsClick;

    invoke-direct {p0, p1}, Lswipe/SwipeSettingsUI$WebServerSettingsClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3314
    return-void
.end method

.method public static formatColorHex(I)Ljava/lang/String;
    .locals 1

    .line 4117
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%08X"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static get9KeyDisplayName(I)Ljava/lang/String;
    .locals 0

    .line 4121
    packed-switch p0, :pswitch_data_0

    .line 4141
    const-string p0, "Unknown"

    return-object p0

    .line 4139
    :pswitch_0
    const-string p0, "WXYZ"

    return-object p0

    .line 4137
    :pswitch_1
    const-string p0, "TUV"

    return-object p0

    .line 4135
    :pswitch_2
    const-string p0, "PQRS"

    return-object p0

    .line 4133
    :pswitch_3
    const-string p0, "MNO"

    return-object p0

    .line 4131
    :pswitch_4
    const-string p0, "JKL"

    return-object p0

    .line 4129
    :pswitch_5
    const-string p0, "GHI"

    return-object p0

    .line 4127
    :pswitch_6
    const-string p0, "DEF"

    return-object p0

    .line 4125
    :pswitch_7
    const-string p0, "ABC"

    return-object p0

    .line 4123
    :pswitch_8
    const-string p0, "@#"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x31
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getMonetColorName(II)Ljava/lang/String;
    .locals 1

    .line 4146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lswipe/SwipeSettingsUI;->getMonetPrefixName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lswipe/SwipeSettingsUI;->getMonetToneName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMonetPrefixLabel(I)Ljava/lang/String;
    .locals 1

    .line 4150
    const-string v0, "\u5f3a\u8c03\u82721"

    packed-switch p0, :pswitch_data_0

    .line 4162
    return-object v0

    .line 4160
    :pswitch_0
    const-string p0, "\u4e2d\u6027\u82722"

    return-object p0

    .line 4158
    :pswitch_1
    const-string p0, "\u4e2d\u6027\u82721"

    return-object p0

    .line 4156
    :pswitch_2
    const-string p0, "\u5f3a\u8c03\u82723"

    return-object p0

    .line 4154
    :pswitch_3
    const-string p0, "\u5f3a\u8c03\u82722"

    return-object p0

    .line 4152
    :pswitch_4
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getMonetPrefixName(I)Ljava/lang/String;
    .locals 1

    .line 4167
    const-string v0, "system_accent1"

    packed-switch p0, :pswitch_data_0

    .line 4179
    return-object v0

    .line 4177
    :pswitch_0
    const-string p0, "system_neutral2"

    return-object p0

    .line 4175
    :pswitch_1
    const-string p0, "system_neutral1"

    return-object p0

    .line 4173
    :pswitch_2
    const-string p0, "system_accent3"

    return-object p0

    .line 4171
    :pswitch_3
    const-string p0, "system_accent2"

    return-object p0

    .line 4169
    :pswitch_4
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getMonetPreviewColor()I
    .locals 5

    .line 4184
    sget v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    sget v1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    invoke-static {v0, v1}, Lswipe/SwipeSettingsUI;->getMonetColorName(II)Ljava/lang/String;

    move-result-object v0

    .line 4186
    :try_start_0
    sget-object v1, Lcom/bytedance/android/input/basic/IAppGlobals;->a:Lcom/bytedance/android/input/basic/IAppGlobals$a;

    invoke-virtual {v1}, Lcom/bytedance/android/input/basic/IAppGlobals$a;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 4187
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "color"

    const-string v4, "android"

    invoke-virtual {v2, v0, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 4188
    if-eqz v0, :cond_0

    .line 4189
    invoke-virtual {v1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    sget v1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0

    .line 4192
    :cond_0
    goto :goto_0

    .line 4191
    :catch_0
    move-exception v0

    .line 4193
    :goto_0
    const/high16 v0, -0x1000000

    return v0
.end method

.method public static getMonetToneName(I)Ljava/lang/String;
    .locals 1

    .line 4197
    const-string v0, "100"

    packed-switch p0, :pswitch_data_0

    .line 4225
    return-object v0

    .line 4223
    :pswitch_0
    const-string p0, "1000"

    return-object p0

    .line 4221
    :pswitch_1
    const-string p0, "900"

    return-object p0

    .line 4219
    :pswitch_2
    const-string p0, "800"

    return-object p0

    .line 4217
    :pswitch_3
    const-string p0, "700"

    return-object p0

    .line 4215
    :pswitch_4
    const-string p0, "600"

    return-object p0

    .line 4213
    :pswitch_5
    const-string p0, "500"

    return-object p0

    .line 4211
    :pswitch_6
    const-string p0, "400"

    return-object p0

    .line 4209
    :pswitch_7
    const-string p0, "300"

    return-object p0

    .line 4207
    :pswitch_8
    const-string p0, "200"

    return-object p0

    .line 4205
    :pswitch_9
    return-object v0

    .line 4203
    :pswitch_a
    const-string p0, "50"

    return-object p0

    .line 4201
    :pswitch_b
    const-string p0, "10"

    return-object p0

    .line 4199
    :pswitch_c
    const-string p0, "0"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static initHSVValues()V
    .locals 2

    .line 4230
    sget v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 4231
    const/high16 v0, 0x43070000    # 135.0f

    sput v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    .line 4232
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentS:F

    .line 4233
    sput v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentV:F

    .line 4234
    const/16 v0, 0xff

    sput v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    .line 4236
    :cond_0
    return-void
.end method

.method public static pickColorAtCursor(Landroid/content/Context;Landroid/widget/EditText;)V
    .locals 10

    .line 4239
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4240
    nop

    .line 4241
    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    const/16 v2, 0x9

    const/16 v3, 0xd

    const/16 v4, 0xa

    const/16 v5, 0x20

    const/4 v6, 0x0

    if-ltz v1, :cond_2

    .line 4242
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 4243
    if-eq v7, v5, :cond_1

    if-eq v7, v4, :cond_1

    if-eq v7, v3, :cond_1

    if-ne v7, v2, :cond_0

    goto :goto_1

    .line 4241
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 4244
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 4245
    goto :goto_2

    .line 4241
    :cond_2
    move v1, v6

    .line 4248
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    .line 4249
    if-ge v1, v7, :cond_7

    .line 4250
    move v8, v1

    .line 4251
    :goto_3
    if-ge v8, v7, :cond_4

    .line 4252
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 4253
    if-eq v9, v5, :cond_4

    if-eq v9, v4, :cond_4

    if-eq v9, v3, :cond_4

    if-ne v9, v2, :cond_3

    .line 4254
    goto :goto_4

    .line 4256
    :cond_3
    add-int/lit8 v8, v8, 0x1

    .line 4258
    goto :goto_3

    .line 4259
    :cond_4
    :goto_4
    if-eq v1, v8, :cond_7

    .line 4260
    invoke-virtual {v0, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 4261
    const-string v2, "monet:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 4262
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x23

    if-eq v2, v3, :cond_5

    .line 4263
    return-void

    .line 4266
    :cond_5
    :try_start_0
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4269
    goto :goto_5

    .line 4267
    :catch_0
    move-exception p0

    .line 4268
    return-void

    .line 4271
    :cond_6
    :goto_5
    invoke-static {p0, v0, p1, v1, v8}, Lswipe/SwipeSettingsUI;->showColorPickerForEdit(Landroid/content/Context;Ljava/lang/String;Landroid/widget/EditText;II)V

    .line 4274
    :cond_7
    return-void
.end method

.method public static refreshToolbarPreview()V
    .locals 11

    .line 4279
    sget-object v0, Lswipe/SwipeSettingsUI;->toolbarPreview:Landroid/widget/LinearLayout;

    .line 4280
    if-eqz v0, :cond_7

    sget-object v1, Lswipe/SwipeSettingsUI;->toolbarCtx:Landroid/content/Context;

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 4283
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 4284
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 4285
    nop

    .line 4286
    const/4 v2, 0x0

    const/4 v3, 0x1

    move v5, v2

    move v4, v3

    :goto_0
    const/16 v6, 0xc

    if-gt v4, v6, :cond_6

    .line 4287
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->toolbarSlotEmpty(I)Z

    move-result v6

    if-nez v6, :cond_5

    .line 4288
    add-int/lit8 v5, v5, 0x1

    .line 4289
    const-string v6, "_text"

    invoke-static {v4, v6}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 4290
    const-string v7, "none"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 4291
    const-string v6, "_func"

    invoke-static {v4, v6}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 4292
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 4293
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 4294
    :cond_1
    const-string v7, "cmd:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 4295
    const-string v6, "\u6307\u4ee4"

    goto :goto_2

    .line 4296
    :cond_2
    const-string v7, "cmd:app:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 4297
    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 4299
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 4300
    invoke-virtual {v7, v6, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4303
    goto :goto_1

    .line 4301
    :catchall_0
    move-exception v6

    .line 4302
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 4304
    :goto_1
    goto :goto_2

    .line 4305
    :cond_3
    invoke-static {v6}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object v6

    .line 4307
    :goto_2
    goto :goto_3

    .line 4308
    :cond_4
    nop

    .line 4310
    :goto_3
    new-instance v7, Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v7, v1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 4311
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v7, v8}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 4312
    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {v7, v9}, Lcom/google/android/material/card/MaterialCardView;->setCardElevation(F)V

    .line 4313
    invoke-virtual {v7, v3}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 4314
    invoke-virtual {v7, v3}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    .line 4315
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4316
    const/high16 v10, 0x3f800000    # 1.0f

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 4317
    const/4 v10, 0x3

    invoke-virtual {v9, v10, v10, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 4318
    invoke-virtual {v7, v9}, Lcom/google/android/material/card/MaterialCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4319
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4320
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4321
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4322
    const/16 v6, 0x11

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 4323
    const/16 v6, 0x10

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 4324
    invoke-virtual {v7, v9}, Lcom/google/android/material/card/MaterialCardView;->addView(Landroid/view/View;)V

    .line 4325
    invoke-virtual {v7, v3}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 4326
    new-instance v6, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;

    invoke-direct {v6, v1, v4}, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v7, v6}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4327
    new-instance v6, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;

    invoke-direct {v6, v1, v4}, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v7, v6}, Lcom/google/android/material/card/MaterialCardView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 4328
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4286
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 4331
    :cond_6
    return-void

    .line 4281
    :cond_7
    :goto_4
    return-void
.end method

.method public static setSwatchBackground(Landroid/view/View;I)V
    .locals 4

    .line 4334
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 4335
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 4336
    const/high16 v2, 0x40800000    # 4.0f

    const/4 v3, 0x1

    invoke-static {v3, v2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 4337
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v3, v2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, 0x33ffffff

    goto :goto_0

    :cond_0
    const/high16 v2, 0x33000000

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 4338
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 4339
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4340
    return-void
.end method

.method private static setupSeekBarBackground(Landroid/widget/SeekBar;Ljava/lang/String;)V
    .locals 2

    .line 4343
    const-string v0, "\u8272\u76f8 (Hue)"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4344
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v1, 0x7

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    invoke-direct {p1, v0, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 4345
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 4346
    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 4347
    :cond_0
    const-string v0, "\u9971\u548c\u5ea6 (Saturation)"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 4348
    const/4 p1, 0x3

    new-array p1, p1, [F

    sget v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    const/4 v1, 0x0

    aput v0, p1, v1

    const/4 v0, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, p1, v0

    const/4 v0, 0x2

    aput v1, p1, v0

    const/16 v0, 0xff

    invoke-static {v0, p1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    invoke-static {p0, p1}, Lswipe/SwipeSettingsUI;->updateSaturationBackground(Landroid/widget/SeekBar;I)V

    goto :goto_1

    .line 4347
    :cond_1
    :goto_0
    nop

    .line 4350
    :goto_1
    return-void

    :array_0
    .array-data 4
        -0x10000
        -0x100
        -0xff0100
        -0xff0001
        -0xffff01
        -0xff01
        -0x10000
    .end array-data
.end method

.method public static showAiProfileEditor(Landroid/content/Context;I)V
    .locals 12

    .line 4353
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4354
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4355
    const/16 v2, 0x18

    const/16 v3, 0x10

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4356
    nop

    .line 4357
    const/4 v2, 0x0

    if-ltz p1, :cond_1

    .line 4358
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiProfilesGet()[Ljava/lang/String;

    move-result-object v4

    .line 4359
    array-length v5, v4

    if-ge p1, v5, :cond_0

    aget-object v4, v4, p1

    goto :goto_0

    :cond_0
    move-object v4, v2

    goto :goto_0

    .line 4357
    :cond_1
    move-object v4, v2

    .line 4361
    :goto_0
    const-string v5, "\u540d\u79f0"

    invoke-static {v0, p0, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4362
    if-eqz v4, :cond_2

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_2
    move-object v5, v2

    :goto_1
    invoke-static {p0, v5}, Lswipe/SwipeSettingsUI;->tbEdit(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v7

    .line 4363
    invoke-static {v7}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4364
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4365
    const-string v5, "\u63a5\u53e3\u5730\u5740"

    invoke-static {v0, p0, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4366
    if-eqz v4, :cond_3

    invoke-static {v4, v1}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v2

    :goto_2
    invoke-static {p0, v1}, Lswipe/SwipeSettingsUI;->tbEdit(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v8

    .line 4367
    invoke-static {v8}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4368
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4369
    const-string v1, "API Key"

    invoke-static {v0, p0, v1}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4370
    if-eqz v4, :cond_4

    const/4 v1, 0x2

    invoke-static {v4, v1}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_4
    move-object v1, v2

    :goto_3
    invoke-static {p0, v1}, Lswipe/SwipeSettingsUI;->tbEdit(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v9

    .line 4371
    invoke-static {v9}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4372
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4373
    const-string v1, "\u6a21\u578b\u540d"

    invoke-static {v0, p0, v1}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4374
    if-eqz v4, :cond_5

    const/4 v1, 0x3

    invoke-static {v4, v1}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_5
    move-object v1, v2

    :goto_4
    invoke-static {p0, v1}, Lswipe/SwipeSettingsUI;->tbEdit(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v10

    .line 4375
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4376
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4377
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 4378
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 4379
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4380
    if-ltz p1, :cond_6

    const-string p0, "\u7f16\u8f91\u914d\u7f6e"

    goto :goto_5

    :cond_6
    const-string p0, "\u6dfb\u52a0\u914d\u7f6e"

    :goto_5
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4381
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4382
    new-instance v6, Lswipe/SwipeSettingsUI$AiProfileSaveClick;

    move v11, p1

    invoke-direct/range {v6 .. v11}, Lswipe/SwipeSettingsUI$AiProfileSaveClick;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;I)V

    const-string p0, "\u786e\u5b9a"

    invoke-virtual {v0, p0, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4383
    move-object p0, v2

    check-cast p0, Landroid/content/DialogInterface$OnClickListener;

    const-string p0, "\u53d6\u6d88"

    invoke-virtual {v0, p0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4384
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 4385
    return-void
.end method

.method public static showAiProfileManager(Landroid/content/Context;)V
    .locals 17

    .line 4388
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4389
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4390
    const/16 v3, 0x18

    const/16 v4, 0x10

    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4391
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 4392
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiProfilesGet()[Ljava/lang/String;

    move-result-object v5

    .line 4393
    array-length v6, v5

    const/high16 v7, 0x41600000    # 14.0f

    if-lez v6, :cond_0

    .line 4394
    const/4 v6, 0x0

    move v8, v6

    :goto_0
    array-length v9, v5

    if-ge v8, v9, :cond_1

    .line 4395
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4396
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4397
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4398
    aget-object v10, v5, v8

    invoke-static {v10}, Lswipe/SwipeSettingsUI;->aiProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 4399
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4400
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4401
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4402
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4403
    const/high16 v13, 0x3f800000    # 1.0f

    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 4404
    invoke-virtual {v9, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4405
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4406
    const-string v11, "\u7f16\u8f91"

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4407
    new-instance v11, Lswipe/SwipeSettingsUI$AiProfileMoveClick;

    invoke-direct {v11, v0, v8, v2}, Lswipe/SwipeSettingsUI$AiProfileMoveClick;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4408
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4409
    const/high16 v11, 0x42080000    # 34.0f

    mul-float/2addr v11, v3

    float-to-int v11, v11

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 4410
    const/high16 v13, 0x41400000    # 12.0f

    mul-float/2addr v13, v3

    float-to-int v13, v13

    .line 4411
    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v14, v3

    float-to-int v14, v14

    .line 4412
    invoke-virtual {v10, v13, v14, v13, v14}, Landroid/widget/Button;->setPadding(IIII)V

    .line 4413
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4414
    const/16 v2, 0x8

    iput v2, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 4415
    const/high16 v16, 0x41200000    # 10.0f

    mul-float v4, v3, v16

    float-to-int v4, v4

    iput v4, v15, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 4416
    nop

    .line 4417
    iput v14, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4418
    iput v14, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 4419
    invoke-virtual {v9, v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4420
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4421
    const-string v15, "\u5220\u9664"

    invoke-virtual {v10, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4422
    new-instance v15, Lswipe/SwipeSettingsUI$AiProfileMoveClick;

    invoke-direct {v15, v0, v8, v6}, Lswipe/SwipeSettingsUI$AiProfileMoveClick;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v10, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4423
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4424
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 4425
    nop

    .line 4426
    nop

    .line 4427
    invoke-virtual {v10, v13, v14, v13, v14}, Landroid/widget/Button;->setPadding(IIII)V

    .line 4428
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4429
    iput v2, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 4430
    iput v4, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 4431
    nop

    .line 4432
    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4433
    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 4434
    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4435
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v4, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4436
    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 4437
    invoke-virtual {v1, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4394
    add-int/lit8 v8, v8, 0x1

    const/4 v2, 0x1

    const/16 v4, 0x10

    goto/16 :goto_0

    .line 4440
    :cond_0
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4441
    const-string v3, "\u6682\u65e0\u914d\u7f6e\uff0c\u70b9\u51fb\u300c\uff0b \u6dfb\u52a0\u914d\u7f6e\u300d\u65b0\u589e"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4442
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4443
    const v3, -0x777778

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4444
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4446
    :cond_1
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 4447
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 4448
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4449
    const-string v0, "\u7ba1\u7406\u914d\u7f6e"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4450
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4451
    const/4 v0, 0x0

    move-object v2, v0

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    const-string v2, "\u5173\u95ed"

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4452
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    sput-object v0, Lswipe/SwipeSettingsUI;->aiManagerDialog:Landroid/app/AlertDialog;

    .line 4453
    return-void
.end method

.method public static showColorPickerDialog(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V
    .locals 12

    .line 4457
    invoke-static {p1}, Lswipe/SwipeManager;->getSwipeConfigRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4458
    const-string v1, "none"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4459
    move-object v0, p3

    .line 4461
    :cond_0
    const/4 v2, 0x0

    sput-boolean v2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    .line 4462
    sput v2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    .line 4463
    const/4 v3, 0x3

    sput v3, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    .line 4464
    const-string v4, "monet:"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v4, :cond_5

    .line 4465
    sput-boolean v6, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    .line 4466
    const-string v4, ":"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 4467
    array-length v7, v4

    if-ge v7, v5, :cond_1

    .line 4468
    sput-boolean v2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    goto :goto_1

    .line 4470
    :cond_1
    aget-object v4, v4, v6

    .line 4471
    move v7, v2

    .line 4473
    :goto_0
    move v8, v2

    .line 4475
    :cond_2
    invoke-static {v7, v8}, Lswipe/SwipeSettingsUI;->getMonetColorName(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 4476
    sput v7, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    .line 4477
    sput v8, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    .line 4478
    goto :goto_1

    .line 4480
    :cond_3
    add-int/lit8 v8, v8, 0x1

    .line 4481
    const/16 v9, 0xd

    if-lt v8, v9, :cond_2

    .line 4482
    add-int/lit8 v7, v7, 0x1

    .line 4483
    const/4 v8, 0x5

    if-lt v7, v8, :cond_4

    .line 4484
    sput-boolean v2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    .line 4485
    nop

    .line 4489
    :goto_1
    invoke-static {v0}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 4487
    :cond_4
    goto :goto_0

    .line 4492
    :cond_5
    :goto_2
    :try_start_0
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4495
    goto :goto_3

    .line 4493
    :catch_0
    move-exception v0

    .line 4494
    const/high16 v0, -0x1000000

    .line 4496
    :goto_3
    new-array v3, v3, [F

    .line 4497
    invoke-static {v0, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 4498
    aget v4, v3, v2

    sput v4, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    .line 4499
    aget v4, v3, v6

    sput v4, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentS:F

    .line 4500
    aget v3, v3, v5

    sput v3, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentV:F

    .line 4501
    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    sput v3, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    .line 4502
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4503
    const-string v4, "\u989c\u8272\u7f16\u8f91"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4504
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4505
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4506
    const/16 v5, 0x20

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4507
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 4508
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x78

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4509
    const/16 v8, 0x10

    invoke-virtual {v7, v2, v8, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 4510
    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4511
    invoke-static {v5, v0}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 4512
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4513
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 4514
    const-string v7, "\u4f7f\u7528\u83ab\u5948\u53d6\u8272"

    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 4515
    sget-boolean v7, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4516
    new-instance v7, Lswipe/SwipeSettingsUI$MonetToggleListener;

    invoke-direct {v7, v5}, Lswipe/SwipeSettingsUI$MonetToggleListener;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4517
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4518
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogCheck:Landroid/widget/CheckBox;

    .line 4519
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4520
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4521
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4522
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u989c\u8272\u7ec4\uff1a"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget v11, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    invoke-static {v11}, Lswipe/SwipeSettingsUI;->getMonetPrefixLabel(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  >"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4523
    new-instance v10, Lswipe/SwipeSettingsUI$MonetPickClick;

    invoke-direct {v10, v2, v8, v5, v0}, Lswipe/SwipeSettingsUI$MonetPickClick;-><init>(ILandroid/widget/Button;Landroid/view/View;Landroid/widget/CheckBox;)V

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4524
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4525
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4526
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u4eae\u5ea6\uff1a"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget v10, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    invoke-static {v10}, Lswipe/SwipeSettingsUI;->getMonetToneName(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4527
    new-instance v8, Lswipe/SwipeSettingsUI$MonetPickClick;

    invoke-direct {v8, v6, v2, v5, v0}, Lswipe/SwipeSettingsUI$MonetPickClick;-><init>(ILandroid/widget/Button;Landroid/view/View;Landroid/widget/CheckBox;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4528
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4529
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4530
    const-string v0, "\u8272\u76f8 (Hue)"

    const/16 v2, 0x168

    invoke-static {v4, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4531
    const-string v0, "\u9971\u548c\u5ea6 (Saturation)"

    const/16 v2, 0x64

    invoke-static {v4, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4532
    const-string v0, "\u4eae\u5ea6 (Value)"

    invoke-static {v4, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4533
    const-string v0, "\u900f\u660e\u5ea6 (Alpha)"

    const/16 v2, 0xff

    invoke-static {v4, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4534
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4535
    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 4536
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4537
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 4538
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 4539
    invoke-static {p1}, Lswipe/SwipeManager;->getSwipeConfigRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 4540
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 4541
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4543
    :cond_6
    new-instance v1, Lswipe/SwipeSettingsUI$ColorTextWatcher;

    invoke-direct {v1, v5, p3}, Lswipe/SwipeSettingsUI$ColorTextWatcher;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4544
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 4545
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v6, v2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    .line 4546
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v2, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4547
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4548
    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4549
    new-instance v1, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;

    invoke-direct {v1, p1, p2, v0, p3}, Lswipe/SwipeSettingsUI$ColorPickerConfirmClick;-><init>(Ljava/lang/String;Landroid/view/View;Landroid/widget/EditText;Ljava/lang/String;)V

    const-string p1, "\u786e\u5b9a"

    invoke-virtual {v3, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4550
    const/4 p1, 0x0

    move-object p2, p1

    check-cast p2, Landroid/content/DialogInterface$OnClickListener;

    const-string p2, "\u53d6\u6d88"

    invoke-virtual {v3, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4551
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 4552
    invoke-virtual {p1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 4553
    invoke-virtual {v3, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4554
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 4555
    return-void
.end method

.method public static showColorPickerForEdit(Landroid/content/Context;Ljava/lang/String;Landroid/widget/EditText;II)V
    .locals 11

    .line 4559
    nop

    .line 4560
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    .line 4561
    sput v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    .line 4562
    const/4 v1, 0x3

    sput v1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    .line 4563
    const-string v2, "monet:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_4

    .line 4564
    sput-boolean v4, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    .line 4565
    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 4566
    array-length v5, v2

    if-ge v5, v3, :cond_0

    .line 4567
    sput-boolean v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    goto :goto_1

    .line 4569
    :cond_0
    aget-object v2, v2, v4

    .line 4570
    move v5, v0

    .line 4572
    :goto_0
    move v6, v0

    .line 4574
    :cond_1
    invoke-static {v5, v6}, Lswipe/SwipeSettingsUI;->getMonetColorName(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 4575
    sput v5, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    .line 4576
    sput v6, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    .line 4577
    goto :goto_1

    .line 4579
    :cond_2
    add-int/lit8 v6, v6, 0x1

    .line 4580
    const/16 v7, 0xd

    if-lt v6, v7, :cond_1

    .line 4581
    add-int/lit8 v5, v5, 0x1

    .line 4582
    const/4 v6, 0x5

    if-lt v5, v6, :cond_3

    .line 4583
    sput-boolean v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    .line 4584
    nop

    .line 4588
    :goto_1
    invoke-static {p1}, Lswipe/SwipeManager;->resolveMonetColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 4586
    :cond_3
    goto :goto_0

    .line 4563
    :cond_4
    move-object v2, p1

    .line 4591
    :goto_2
    :try_start_0
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4594
    goto :goto_3

    .line 4592
    :catch_0
    move-exception v2

    .line 4593
    const/high16 v2, -0x1000000

    .line 4595
    :goto_3
    new-array v1, v1, [F

    .line 4596
    invoke-static {v2, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 4597
    aget v5, v1, v0

    sput v5, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentH:F

    .line 4598
    aget v5, v1, v4

    sput v5, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentS:F

    .line 4599
    aget v1, v1, v3

    sput v1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentV:F

    .line 4600
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    sput v1, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->currentA:I

    .line 4601
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4602
    const-string v3, "\u989c\u8272\u7f16\u8f91"

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4603
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4604
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4605
    const/16 v5, 0x20

    invoke-virtual {v3, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4606
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 4607
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x78

    const/4 v8, -0x1

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4608
    const/16 v7, 0x10

    invoke-virtual {v6, v0, v7, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 4609
    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4610
    invoke-static {v5, v2}, Lswipe/SwipeSettingsUI;->setSwatchBackground(Landroid/view/View;I)V

    .line 4611
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4612
    new-instance v2, Landroid/widget/CheckBox;

    invoke-direct {v2, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 4613
    const-string v6, "\u4f7f\u7528\u83ab\u5948\u989c\u8272"

    invoke-virtual {v2, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 4614
    sget-boolean v6, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetMode:Z

    invoke-virtual {v2, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4615
    new-instance v6, Lswipe/SwipeSettingsUI$MonetToggleListener;

    invoke-direct {v6, v5}, Lswipe/SwipeSettingsUI$MonetToggleListener;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4616
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4617
    sput-object v2, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogCheck:Landroid/widget/CheckBox;

    .line 4618
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4619
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4620
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4621
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u989c\u8272\u7ec4\uff1a"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget v10, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetPrefix:I

    invoke-static {v10}, Lswipe/SwipeSettingsUI;->getMonetPrefixLabel(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "  >"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4622
    new-instance v9, Lswipe/SwipeSettingsUI$MonetPickClick;

    invoke-direct {v9, v0, v7, v5, v2}, Lswipe/SwipeSettingsUI$MonetPickClick;-><init>(ILandroid/widget/Button;Landroid/view/View;Landroid/widget/CheckBox;)V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4623
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4624
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4625
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u4eae\u5ea6\uff1a"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget v9, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->monetTone:I

    invoke-static {v9}, Lswipe/SwipeSettingsUI;->getMonetToneName(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4626
    new-instance v7, Lswipe/SwipeSettingsUI$MonetPickClick;

    invoke-direct {v7, v4, v0, v5, v2}, Lswipe/SwipeSettingsUI$MonetPickClick;-><init>(ILandroid/widget/Button;Landroid/view/View;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4627
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4628
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4629
    const-string v0, "\u8272\u76f8 (Hue)"

    const/16 v2, 0x168

    invoke-static {v3, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4630
    const-string v0, "\u9971\u548c\u5ea6 (Saturation)"

    const/16 v2, 0x64

    invoke-static {v3, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4631
    const-string v0, "\u4eae\u5ea6 (Value)"

    invoke-static {v3, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4632
    const-string v0, "\u900f\u660e\u5ea6 (Alpha)"

    const/16 v2, 0xff

    invoke-static {v3, p0, v0, v5, v2}, Lswipe/SwipeSettingsUI;->addColorSeekBar(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;I)V

    .line 4633
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4634
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 4635
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4636
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 4637
    const-string v2, "#FF000000"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 4638
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4639
    new-instance p1, Lswipe/SwipeSettingsUI$ColorTextWatcher;

    invoke-direct {p1, v5, v2}, Lswipe/SwipeSettingsUI$ColorTextWatcher;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4640
    sput-object v0, Lswipe/SwipeSettingsUI$ColorSeekBarListener;->dialogEdit:Landroid/widget/EditText;

    .line 4641
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v4, v2, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    .line 4642
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4643
    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4644
    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4645
    new-instance p1, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;

    invoke-direct {p1, p2, p3, p4, v0}, Lswipe/SwipeSettingsUI$ColorPickerForEditConfirmClick;-><init>(Landroid/widget/EditText;IILandroid/widget/EditText;)V

    const-string p2, "\u786e\u5b9a"

    invoke-virtual {v1, p2, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4646
    const/4 p1, 0x0

    move-object p2, p1

    check-cast p2, Landroid/content/DialogInterface$OnClickListener;

    const-string p2, "\u53d6\u6d88"

    invoke-virtual {v1, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4647
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 4648
    invoke-virtual {p1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 4649
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4650
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 4651
    return-void
.end method

.method public static showFontEditorDialog(Landroid/content/Context;)V
    .locals 7

    .line 4654
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4655
    const-string v1, "\u81ea\u5b9a\u4e49\u952e\u76d8\u5b57\u4f53"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4656
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4657
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 4658
    const-string v2, "\u5b57\u4f53\u94fe\u63a5\uff0c\u652f\u6301TTF/OTF\u683c\u5f0f"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 4659
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4660
    const/16 v2, 0x3c

    const/16 v3, 0x1e

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 4661
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4662
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getFontFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u5df2\u8bbe\u7f6e\uff08\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548\uff09"

    goto :goto_0

    :cond_0
    const-string v3, "\u672a\u8bbe\u7f6e"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4663
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4664
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4665
    const/16 v4, 0x30

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4666
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4667
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4668
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4669
    const-string v5, "\u4ece\u672c\u5730\u6587\u4ef6\u9009\u62e9\u2026"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4670
    new-instance v5, Lswipe/SwipeSettingsUI$SafLaunchClick;

    const-string v6, "custom_font"

    invoke-direct {v5, p0, v6, v2}, Lswipe/SwipeSettingsUI$SafLaunchClick;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4671
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4672
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4673
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4674
    new-instance v2, Lswipe/SwipeSettingsUI$FontUrlDownloadClick;

    invoke-direct {v2, p0, v1}, Lswipe/SwipeSettingsUI$FontUrlDownloadClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V

    const-string v1, "\u4e0b\u8f7d\u5e76\u5e94\u7528"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4675
    new-instance v1, Lswipe/SwipeSettingsUI$FontResetClick;

    invoke-direct {v1, p0}, Lswipe/SwipeSettingsUI$FontResetClick;-><init>(Landroid/content/Context;)V

    const-string p0, "\u6062\u590d\u9ed8\u8ba4"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4676
    const/4 p0, 0x0

    move-object v1, p0

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4677
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 4678
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 4679
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 4680
    return-void
.end method

.method public static showKeyConfigDialog(Landroid/content/Context;ILandroid/widget/TextView;)V
    .locals 19

    .line 4683
    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u952e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x31

    if-lt v1, v3, :cond_1

    const/16 v3, 0x39

    if-le v1, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lswipe/SwipeSettingsUI;->get9KeyDisplayName(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    :goto_0
    int-to-char v3, v1

    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u8bbe\u7f6e"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4684
    new-instance v9, Landroid/app/AlertDialog$Builder;

    invoke-direct {v9, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4685
    invoke-virtual {v9, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4686
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4687
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4688
    const/16 v4, 0x18

    const/16 v5, 0x10

    invoke-virtual {v2, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4689
    new-instance v4, Landroid/widget/Spinner;

    invoke-direct {v4, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 4690
    const/16 v6, 0x15

    new-array v7, v6, [Ljava/lang/String;

    .line 4691
    const/4 v8, 0x0

    move v10, v8

    :goto_2
    if-ge v10, v6, :cond_2

    .line 4692
    invoke-static {v10}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v7, v10

    .line 4691
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 4694
    :cond_2
    new-instance v6, Landroid/widget/ArrayAdapter;

    const v10, 0x1090008

    invoke-direct {v6, v0, v10, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 4695
    const v7, 0x1090009

    invoke-virtual {v6, v7}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 4696
    invoke-virtual {v4, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4697
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6, v8}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 4698
    const-string v6, "\u9009\u62e9\u4e0b\u6ed1\u529f\u80fd\uff08\u6307\u4ee4\u4f18\u5148\uff09"

    invoke-static {v2, v0, v6}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4699
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4700
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4701
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4702
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4703
    invoke-virtual {v6, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4704
    const/16 v10, 0x30

    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setGravity(I)V

    .line 4705
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "swipe_custom_command_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 4706
    const-string v11, "none"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    .line 4707
    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4709
    :cond_3
    sput-object v6, Lswipe/SwipeSettingsUI;->customCommandEditText:Landroid/widget/EditText;

    .line 4710
    const-string v10, "\u81ea\u5b9a\u4e49\u4e0b\u6ed1\u6307\u4ee4\uff08\u591a\u6761\u7528 ;; \u5206\u9694\uff09"

    invoke-static {v2, v0, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4711
    invoke-static {v6}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4712
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4713
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4714
    const-string v12, "\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4715
    new-instance v12, Lswipe/SwipeSettingsUI$AppPickerClick;

    const/4 v13, 0x0

    invoke-direct {v12, v0, v6, v13}, Lswipe/SwipeSettingsUI$AppPickerClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4716
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4717
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4718
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4719
    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4720
    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4721
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "label_"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 4722
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 4723
    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4725
    :cond_4
    sput-object v6, Lswipe/SwipeSettingsUI;->appPickerLabelEt:Landroid/widget/EditText;

    .line 4726
    const-string v10, "\u81ea\u5b9a\u4e49\u4e0b\u6ed1\u6807\u7b7e"

    invoke-static {v2, v0, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4727
    invoke-static {v6}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4728
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4729
    const-string v10, "\u4e0b\u6ed1\u6807\u7b7e\u5b57\u53f7"

    invoke-static {v2, v0, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4730
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4731
    invoke-virtual {v10, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4732
    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4733
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4734
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "swipe_label_size_"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 4735
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_5

    .line 4736
    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4738
    :cond_5
    new-instance v12, Lswipe/SwipeSettingsUI$ConfigTextWatcher;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v14}, Lswipe/SwipeSettingsUI$ConfigTextWatcher;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4739
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4740
    const-string v10, "\u4e0b\u6ed1\u6807\u7b7e\u6c34\u5e73\u504f\u79fb(\u6b63\u53f3\u8d1f\u5de6)"

    invoke-static {v2, v0, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4741
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4742
    invoke-virtual {v10, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4743
    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4744
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4745
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "swipe_label_offset_x_"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 4746
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_6

    .line 4747
    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4749
    :cond_6
    new-instance v12, Lswipe/SwipeSettingsUI$ConfigTextWatcher;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v14}, Lswipe/SwipeSettingsUI$ConfigTextWatcher;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4750
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4751
    const-string v10, "\u4e0b\u6ed1\u6807\u7b7e\u5782\u76f4\u504f\u79fb(\u6b63\u4e0b\u8d1f\u4e0a)"

    invoke-static {v2, v0, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4752
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4753
    invoke-virtual {v10, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4754
    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4755
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4756
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "swipe_label_offset_y_"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 4757
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_7

    .line 4758
    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4760
    :cond_7
    new-instance v12, Lswipe/SwipeSettingsUI$ConfigTextWatcher;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v14}, Lswipe/SwipeSettingsUI$ConfigTextWatcher;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4761
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4762
    const-string v10, "\u4e0b\u6ed1\u6807\u7b7e\u989c\u8272"

    invoke-static {v2, v0, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4763
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4764
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4765
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4766
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->density:F

    const/high16 v14, 0x41200000    # 10.0f

    mul-float/2addr v12, v14

    float-to-int v12, v12

    .line 4767
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v16, v14

    const/4 v14, -0x1

    move-object/from16 v17, v13

    const/4 v13, -0x2

    invoke-direct {v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4768
    iput v12, v15, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 4769
    invoke-virtual {v2, v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4770
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "swipe_label_color_light_"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v15, "#FF000000"

    invoke-static {v10, v0, v12, v15}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4771
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "swipe_label_color_dark_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "#F2FFFFFF"

    invoke-static {v10, v0, v12, v13}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4772
    move-object v10, v4

    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4773
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4774
    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4775
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "swipe_symbol_"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 4776
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_8

    .line 4777
    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4779
    :cond_8
    const-string v12, "\u81ea\u5b9a\u4e49\u4e0a\u6ed1\u7b26\u53f7"

    invoke-static {v2, v0, v12}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4780
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4781
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4782
    move-object v12, v6

    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4783
    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4784
    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4785
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "swipe_symbol_display_"

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 4786
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_9

    .line 4787
    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4789
    :cond_9
    const-string v5, "\u81ea\u5b9a\u4e49\u4e0a\u6ed1\u663e\u793a"

    invoke-static {v2, v0, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4790
    invoke-static {v6}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4791
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4792
    const-string v5, "\u4e0a\u6ed1\u7b26\u53f7\u5b57\u53f7"

    invoke-static {v2, v0, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4793
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4794
    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4795
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4796
    invoke-static {v5}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4797
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "swipe_symbol_size_"

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 4798
    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_a

    .line 4799
    invoke-virtual {v5, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4801
    :cond_a
    new-instance v14, Lswipe/SwipeSettingsUI$ConfigTextWatcher;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v14, v3}, Lswipe/SwipeSettingsUI$ConfigTextWatcher;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4802
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4803
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4804
    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4805
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4806
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "swipe_symbol_offset_x_"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 4807
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    .line 4808
    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4810
    :cond_b
    const-string v5, "\u4e0a\u6ed1\u7b26\u53f7\u6c34\u5e73\u504f\u79fb\uff08\u6b63\u53f3\u8d1f\u5de6\uff09"

    invoke-static {v2, v0, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4811
    invoke-static {v3}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4812
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4813
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4814
    invoke-virtual {v8, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4815
    const/4 v5, 0x1

    invoke-virtual {v8, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4816
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "swipe_symbol_offset_y_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 4817
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    .line 4818
    invoke-virtual {v8, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4820
    :cond_c
    const-string v5, "\u4e0a\u6ed1\u7b26\u53f7\u5782\u76f4\u504f\u79fb\uff08\u6b63\u4e0b\u8d1f\u4e0a\uff09"

    invoke-static {v2, v0, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4821
    invoke-static {v8}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4822
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4823
    const-string v5, "\u4e0a\u6ed1\u7b26\u53f7\u989c\u8272"

    invoke-static {v2, v0, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4824
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4825
    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4826
    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4827
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    mul-float v7, v7, v16

    float-to-int v7, v7

    .line 4828
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v16, v3

    const/4 v3, -0x2

    const/4 v14, -0x1

    invoke-direct {v11, v14, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4829
    iput v7, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 4830
    invoke-virtual {v2, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4831
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "swipe_symbol_color_light_"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v0, v3, v15}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4832
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "swipe_symbol_color_dark_"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v0, v3, v13}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 4833
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 4834
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v14, -0x1

    invoke-direct {v0, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4835
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 4836
    invoke-virtual {v9, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4837
    new-instance v0, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;

    move-object/from16 v5, p2

    move-object v2, v10

    move-object v3, v12

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v8}, Lswipe/SwipeSettingsUI$KeyConfigSaveClick;-><init>(ILandroid/widget/Spinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v2, "\u786e\u5b9a"

    invoke-virtual {v9, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4838
    move-object/from16 v13, v17

    check-cast v13, Landroid/content/DialogInterface$OnClickListener;

    const-string v0, "\u6e05\u9664"

    move-object/from16 v2, v17

    invoke-virtual {v9, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4839
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {v9, v0, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4840
    invoke-virtual {v9}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 4841
    const/4 v3, -0x2

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lswipe/SwipeSettingsUI$KeyConfigClearClick;

    invoke-direct {v3, v1, v5, v0}, Lswipe/SwipeSettingsUI$KeyConfigClearClick;-><init>(ILandroid/widget/TextView;Landroid/content/DialogInterface;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4842
    return-void
.end method

.method public static showLogoEditorDialog(Landroid/content/Context;)V
    .locals 7

    .line 4845
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4846
    const-string v1, "\u81ea\u5b9a\u4e49\u5de5\u5177\u680fLOGO"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4847
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4848
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 4849
    const-string v2, "\u56fe\u7247\u94fe\u63a5\uff0c\u652f\u6301PNG/GIF/JPG\u683c\u5f0f"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 4850
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4851
    const/16 v2, 0x3c

    const/16 v3, 0x1e

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 4852
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4853
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getLogoFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u5df2\u8bbe\u7f6e\uff08\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548\uff09"

    goto :goto_0

    :cond_0
    const-string v3, "\u672a\u8bbe\u7f6e\uff08\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548\uff09"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4854
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4855
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4856
    const/16 v4, 0x30

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4857
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4858
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4859
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4860
    const-string v5, "\u4ece\u672c\u5730\u6587\u4ef6\u9009\u62e9\u2026"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4861
    new-instance v5, Lswipe/SwipeSettingsUI$SafLaunchClick;

    const-string v6, "logo_normal"

    invoke-direct {v5, p0, v6, v2}, Lswipe/SwipeSettingsUI$SafLaunchClick;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4862
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4863
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4864
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4865
    new-instance v2, Lswipe/SwipeSettingsUI$LogoUrlDownloadClick;

    invoke-direct {v2, p0, v1}, Lswipe/SwipeSettingsUI$LogoUrlDownloadClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V

    const-string v1, "\u4e0b\u8f7d\u5e76\u5e94\u7528"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4866
    new-instance v1, Lswipe/SwipeSettingsUI$LogoResetClick;

    invoke-direct {v1, p0}, Lswipe/SwipeSettingsUI$LogoResetClick;-><init>(Landroid/content/Context;)V

    const-string p0, "\u6062\u590d\u9ed8\u8ba4"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4867
    const/4 p0, 0x0

    move-object v1, p0

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4868
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 4869
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 4870
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 4871
    return-void
.end method

.method public static showSoundEditorDialog(Landroid/content/Context;I)V
    .locals 8

    .line 4874
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4875
    const-string v1, "\u81ea\u5b9a\u4e49\u6309\u952e\u97f3\u6548\u94fe\u63a5"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4876
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4877
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 4878
    const-string v2, "\u97f3\u9891\u94fe\u63a5\uff0c\u652f\u6301MP3/OGG/WAV"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 4879
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4880
    const/16 v2, 0x3c

    const/16 v3, 0x1e

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 4881
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4882
    new-instance v3, Ljava/io/File;

    invoke-static {p1}, Lswipe/SwipeManager;->getSoundFilePath(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u5df2\u8bbe\u7f6e\uff08\u7acb\u5373\u751f\u6548\uff09"

    goto :goto_0

    :cond_0
    const-string v3, "\u672a\u8bbe\u7f6e\uff08\u4f7f\u7528\u9ed8\u8ba4\u97f3\u6548\uff09"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4883
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4884
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4885
    const/16 v4, 0x30

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4886
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4887
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4888
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4889
    const-string v5, "\u4ece\u672c\u5730\u6587\u4ef6\u9009\u62e9\u2026"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4890
    new-instance v5, Lswipe/SwipeSettingsUI$SafLaunchClick;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "sound_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p0, v6, v2}, Lswipe/SwipeSettingsUI$SafLaunchClick;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4891
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4892
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4893
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4894
    new-instance v2, Lswipe/SwipeSettingsUI$SoundUrlDownloadClick;

    invoke-direct {v2, p0, p1, v1}, Lswipe/SwipeSettingsUI$SoundUrlDownloadClick;-><init>(Landroid/content/Context;ILandroid/widget/EditText;)V

    const-string v1, "\u4e0b\u8f7d\u5e76\u5e94\u7528"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4895
    new-instance v1, Lswipe/SwipeSettingsUI$SoundResetClick;

    invoke-direct {v1, p0, p1}, Lswipe/SwipeSettingsUI$SoundResetClick;-><init>(Landroid/content/Context;I)V

    const-string p0, "\u6062\u590d\u9ed8\u8ba4"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4896
    const/4 p0, 0x0

    move-object p1, p0

    check-cast p1, Landroid/content/DialogInterface$OnClickListener;

    const-string p1, "\u5173\u95ed"

    invoke-virtual {v0, p1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4897
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 4898
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 4899
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 p1, 0x10

    invoke-virtual {p0, p1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 4900
    return-void
.end method

.method public static showTextEditorDialog(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 4903
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4904
    const-string v0, "\u989c\u8272\u8986\u76d6"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4905
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4906
    const v1, 0x20001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 4907
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMinLines(I)V

    .line 4908
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4909
    const/16 v1, 0x3c

    const/16 v2, 0x1e

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 4910
    invoke-static {}, Lswipe/SwipeManager;->readColorConf()Ljava/lang/String;

    move-result-object v1

    .line 4911
    const-string v2, "none"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 4912
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4914
    :cond_0
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4915
    new-instance v1, Lswipe/SwipeSettingsUI$TextEditorConfirmClick;

    invoke-direct {v1, v0}, Lswipe/SwipeSettingsUI$TextEditorConfirmClick;-><init>(Landroid/widget/EditText;)V

    const-string v2, "\u786e\u5b9a"

    invoke-virtual {p1, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4916
    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    const-string v2, "\u53d6\u6d88"

    invoke-virtual {p1, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4917
    const-string v2, "\u989c\u8272\u7f16\u8f91"

    invoke-virtual {p1, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4918
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    .line 4919
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 4920
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 4921
    const/4 v1, -0x3

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v1, Lswipe/SwipeSettingsUI$PickColorAtCursorClick;

    invoke-direct {v1, p0, v0}, Lswipe/SwipeSettingsUI$PickColorAtCursorClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4922
    return-void
.end method

.method public static showToolbarButtonDialog(Landroid/content/Context;I)V
    .locals 17

    .line 4925
    move-object/from16 v1, p0

    move/from16 v2, p1

    new-instance v9, Landroid/app/AlertDialog$Builder;

    invoke-direct {v9, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4926
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4fa7\u680f\u6309\u94ae "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u914d\u7f6e"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4927
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4928
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4929
    const/16 v4, 0x18

    const/16 v5, 0x10

    invoke-virtual {v0, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4930
    new-instance v4, Landroid/widget/Spinner;

    invoke-direct {v4, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 4931
    nop

    .line 4932
    const/16 v6, 0x15

    new-array v7, v6, [Ljava/lang/String;

    .line 4933
    const/4 v8, 0x0

    move v10, v8

    :goto_0
    if-ge v10, v6, :cond_0

    .line 4934
    invoke-static {v10}, Lswipe/FunctionManager;->getDisplayName(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v7, v10

    .line 4933
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 4936
    :cond_0
    new-instance v6, Landroid/widget/ArrayAdapter;

    const v10, 0x1090008

    invoke-direct {v6, v1, v10, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 4937
    const v7, 0x1090009

    invoke-virtual {v6, v7}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 4938
    invoke-virtual {v4, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4939
    const-string v6, "_func"

    invoke-static {v2, v6}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v7, v8}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 4940
    const-string v7, "\u529f\u80fd\u9009\u62e9\uff08\u6307\u4ee4\u4f18\u5148\uff09"

    invoke-static {v0, v1, v7}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4941
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4942
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4943
    move-object v7, v4

    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4944
    invoke-static {v2, v6}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 4945
    const-string v10, "cmd:"

    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 4946
    const/4 v10, 0x4

    invoke-virtual {v6, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4948
    :cond_1
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4949
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4950
    const/16 v10, 0x30

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setGravity(I)V

    .line 4951
    const-string v11, "\u81ea\u5b9a\u4e49\u6307\u4ee4\uff08\u591a\u6761\u7528 ;; \u5206\u9694\uff09"

    invoke-static {v0, v1, v11}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4952
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4953
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4954
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4955
    const-string v12, "_icon"

    invoke-static {v2, v12}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v11}, Lswipe/SwipeSettingsUI;->tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 4956
    const/16 v13, 0x8

    invoke-virtual {v11, v13}, Landroid/widget/EditText;->setVisibility(I)V

    .line 4957
    sput-object v11, Lswipe/SwipeSettingsUI;->toolbarIconEditText:Landroid/widget/EditText;

    .line 4958
    new-instance v14, Landroid/widget/Button;

    invoke-direct {v14, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4959
    const-string v15, "\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4960
    new-instance v15, Lswipe/SwipeSettingsUI$AppPickerClick;

    invoke-direct {v15, v1, v4, v11}, Lswipe/SwipeSettingsUI$AppPickerClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4961
    invoke-static {v14}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 4962
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4963
    new-instance v14, Landroid/widget/EditText;

    invoke-direct {v14, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4964
    const-string v15, "_text"

    invoke-static {v2, v15}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v14}, Lswipe/SwipeSettingsUI;->tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 4965
    sput-object v14, Lswipe/SwipeSettingsUI;->appPickerLabelEt:Landroid/widget/EditText;

    .line 4966
    invoke-virtual {v14, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 4967
    invoke-virtual {v14, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 4968
    invoke-virtual {v14, v10}, Landroid/widget/EditText;->setGravity(I)V

    .line 4969
    const-string v10, "\u663e\u793a\u6587\u672c"

    invoke-static {v0, v1, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 4970
    invoke-static {v14}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 4971
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4972
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4973
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 4974
    const-string v5, "\u6309\u94ae\u56fe\u6807\uff08"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4975
    invoke-static {v2, v12}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 4976
    const-string v12, "none"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    const-string v5, "\u5df2\u8bbe\u7f6e"

    goto :goto_2

    :cond_3
    :goto_1
    const-string v5, "\u672a\u8bbe\u7f6e"

    :goto_2
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4977
    const-string v5, "\uff09"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4978
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4979
    const v5, -0x777778

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4980
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4981
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4982
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v15

    iget v15, v15, Landroid/util/DisplayMetrics;->density:F

    const/high16 v16, 0x40c00000    # 6.0f

    mul-float v15, v15, v16

    float-to-int v15, v15

    .line 4983
    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4984
    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 4985
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4986
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4987
    sput-object v10, Lswipe/SwipeSettingsUI;->toolbarIconStateText:Landroid/widget/TextView;

    .line 4988
    new-instance v5, Lswipe/SwipeSettingsUI$SafLaunchClick;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "toolbar_icon_"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v5, v1, v13, v10}, Lswipe/SwipeSettingsUI$SafLaunchClick;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 4989
    new-instance v13, Landroid/widget/Button;

    invoke-direct {v13, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4990
    const-string v15, "\u9009\u62e9\u6587\u4ef6"

    invoke-virtual {v13, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4991
    invoke-virtual {v13, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4992
    invoke-static {v13}, Lswipe/SwipeSettingsUI;->styleHalfButton(Landroid/widget/Button;)V

    .line 4993
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4994
    const-string v15, "\u6e05\u9664\u56fe\u6807"

    invoke-virtual {v5, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4995
    new-instance v15, Lswipe/SwipeSettingsUI$ToolbarIconClearClick;

    invoke-direct {v15, v11, v10}, Lswipe/SwipeSettingsUI$ToolbarIconClearClick;-><init>(Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v5, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4996
    invoke-static {v5}, Lswipe/SwipeSettingsUI;->styleHalfButton(Landroid/widget/Button;)V

    .line 4997
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4998
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4999
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5000
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5001
    const-string v5, "\u56fe\u6807\u5927\u5c0f"

    invoke-static {v0, v1, v5}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 5002
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5003
    const-string v10, "_isize"

    invoke-static {v2, v10}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v5}, Lswipe/SwipeSettingsUI;->tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 5004
    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5005
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 5006
    sput-object v5, Lswipe/SwipeSettingsUI;->toolbarIconSizeEditText:Landroid/widget/EditText;

    .line 5007
    invoke-static {v5}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 5008
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5009
    move-object v5, v7

    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5010
    const-string v10, "_ox"

    invoke-static {v2, v10}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v7}, Lswipe/SwipeSettingsUI;->tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 5011
    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5012
    invoke-virtual {v7, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 5013
    const-string v10, "\u6c34\u5e73\u4f4d\u79fb\uff08\u6b63\u53f3\u8d1f\u5de6\uff09"

    invoke-static {v0, v1, v10}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 5014
    invoke-static {v7}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 5015
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5016
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5017
    const-string v13, "_oy"

    invoke-static {v2, v13}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v10}, Lswipe/SwipeSettingsUI;->tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 5018
    invoke-virtual {v10, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5019
    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 5020
    const-string v13, "\u5782\u76f4\u4f4d\u79fb\uff08\u6b63\u4e0b\u8d1f\u4e0a\uff09"

    invoke-static {v0, v1, v13}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 5021
    invoke-static {v10}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 5022
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5023
    const-string v13, "\u6587\u672c\u5b57\u53f7"

    invoke-static {v0, v1, v13}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 5024
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5025
    const-string v15, "_tsize"

    invoke-static {v2, v15}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v13}, Lswipe/SwipeSettingsUI;->tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 5026
    invoke-virtual {v13, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5027
    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 5028
    sput-object v13, Lswipe/SwipeSettingsUI;->toolbarSizeEditText:Landroid/widget/EditText;

    .line 5029
    invoke-static {v13}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 5030
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5031
    const-string v13, "\u6587\u672c\u989c\u8272"

    invoke-static {v0, v1, v13}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 5032
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5033
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5034
    const/16 v15, 0x10

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 5035
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5036
    const-string v15, "_tcolor"

    invoke-static {v2, v15}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v12, "#FF222222"

    invoke-static {v13, v1, v15, v12}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 5037
    const-string v12, "_tcolor_dark"

    invoke-static {v2, v12}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v15, "#FFE0E0E0"

    invoke-static {v13, v1, v12, v15}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 5038
    const-string v12, "\u6587\u672c\u6309\u94ae\u80cc\u666f"

    invoke-static {v0, v1, v12}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 5039
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5040
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5041
    const/16 v15, 0x10

    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 5042
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5043
    const-string v8, "_bgcolor"

    invoke-static {v2, v8}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v13, "#FFDADCE0"

    invoke-static {v12, v1, v8, v13}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 5044
    const-string v8, "_bgcolor_dark"

    invoke-static {v2, v8}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v13, "#FF3A3E45"

    invoke-static {v12, v1, v8, v13}, Lswipe/SwipeSettingsUI;->addDialogColorBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 5045
    const-string v8, "\u6587\u672c\u6309\u94ae\u80cc\u666f\u5706\u89d2"

    invoke-static {v0, v1, v8}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 5046
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5047
    const-string v12, "_radius"

    invoke-static {v2, v12}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v8}, Lswipe/SwipeSettingsUI;->tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 5048
    invoke-virtual {v8, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5049
    invoke-virtual {v8, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 5050
    sput-object v8, Lswipe/SwipeSettingsUI;->toolbarRadiusEditText:Landroid/widget/EditText;

    .line 5051
    invoke-static {v8}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 5052
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5053
    const/4 v12, 0x0

    sput-object v12, Lswipe/SwipeSettingsUI;->toolbarColorLightEditText:Landroid/widget/EditText;

    .line 5054
    sput-object v12, Lswipe/SwipeSettingsUI;->toolbarColorDarkEditText:Landroid/widget/EditText;

    .line 5055
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 5056
    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 5057
    invoke-virtual {v9, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 5058
    new-instance v0, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;

    move-object v3, v5

    move-object v8, v10

    move-object v6, v11

    move-object v5, v14

    invoke-direct/range {v0 .. v8}, Lswipe/SwipeSettingsUI$ToolbarBtnSaveClick;-><init>(Landroid/content/Context;ILandroid/widget/Spinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v3, "\u786e\u5b9a"

    invoke-virtual {v9, v3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5059
    move-object v0, v12

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    const-string v0, "\u6e05\u9664\u8be5\u6309\u94ae"

    invoke-virtual {v9, v0, v12}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5060
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {v9, v0, v12}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5061
    invoke-virtual {v9}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 5062
    const/4 v3, -0x2

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;

    invoke-direct {v4, v1, v2, v0}, Lswipe/SwipeSettingsUI$ToolbarBtnClearConfirmClick;-><init>(Landroid/content/Context;ILandroid/content/DialogInterface;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5063
    return-void
.end method

.method public static showToolbarSortMenu(Landroid/content/Context;I)V
    .locals 4

    .line 5066
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5067
    const-string v1, "\u5de5\u5177\u680f\u6309\u94ae"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5068
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const-string v3, "\u270e \u7f16\u8f91"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "\u25c0 \u5411\u5de6\u79fb\u52a8"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "\u25b6 \u5411\u53f3\u79fb\u52a8"

    aput-object v3, v1, v2

    new-instance v2, Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;

    invoke-direct {v2, p0, p1}, Lswipe/SwipeSettingsUI$ToolbarSortMenuClick;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5069
    const/4 p0, 0x0

    move-object p1, p0

    check-cast p1, Landroid/content/DialogInterface$OnClickListener;

    const-string p1, "\u53d6\u6d88"

    invoke-virtual {v0, p1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5070
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 5071
    return-void
.end method

.method public static showWallpaperEditorDialog(Landroid/content/Context;)V
    .locals 7

    .line 5074
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5075
    const-string v1, "\u81ea\u5b9a\u4e49\u952e\u76d8\u58c1\u7eb8"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5076
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5077
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 5078
    const-string v2, "\u56fe\u7247/\u89c6\u9891\u94fe\u63a5\uff0c\u652f\u6301 PNG/GIF/JPG/MP4"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 5079
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5080
    const/16 v2, 0x3c

    const/16 v3, 0x1e

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 5081
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5082
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lswipe/SwipeManager;->getWallpaperFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u5df2\u8bbe\u7f6e\uff08\u91cd\u65b0\u6253\u5f00\u952e\u76d8\u751f\u6548\uff09"

    goto :goto_0

    :cond_0
    const-string v3, "\u672a\u8bbe\u7f6e\uff08\u91cd\u65b0\u6253\u5f00\u952e\u76d8\u751f\u6548\uff09"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5083
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5084
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5085
    const/16 v4, 0x30

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 5086
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5087
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5088
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 5089
    const-string v5, "\u4ece\u672c\u5730\u6587\u4ef6\u9009\u62e9\u2026"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 5090
    new-instance v5, Lswipe/SwipeSettingsUI$SafLaunchClick;

    const-string v6, "wallpaper_bg"

    invoke-direct {v5, p0, v6, v2}, Lswipe/SwipeSettingsUI$SafLaunchClick;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5091
    invoke-static {v4}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 5092
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5093
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 5094
    new-instance v2, Lswipe/SwipeSettingsUI$WallpaperUrlDownloadClick;

    invoke-direct {v2, p0, v1}, Lswipe/SwipeSettingsUI$WallpaperUrlDownloadClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V

    const-string v1, "\u4e0b\u8f7d\u5e76\u5e94\u7528"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5095
    new-instance v1, Lswipe/SwipeSettingsUI$WallpaperResetClick;

    invoke-direct {v1, p0}, Lswipe/SwipeSettingsUI$WallpaperResetClick;-><init>(Landroid/content/Context;)V

    const-string p0, "\u6062\u590d\u9ed8\u8ba4"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5096
    const/4 p0, 0x0

    move-object v1, p0

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5097
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 5098
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 5099
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 5100
    return-void
.end method

.method static showWebServerDialog(Landroid/content/Context;)V
    .locals 7

    .line 3364
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3365
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3366
    const/16 v2, 0x18

    const/16 v3, 0x10

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3369
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3370
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3371
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3372
    invoke-static {v2}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 3373
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3374
    const-string v5, "\u542f\u52a8\u7ba1\u7406\u670d\u52a1\u5668"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3375
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3376
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3377
    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 3378
    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3379
    new-instance v3, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    invoke-direct {v3, p0}, Lcom/google/android/material/switchmaterial/SwitchMaterial;-><init>(Landroid/content/Context;)V

    .line 3381
    invoke-static {}, Lswipe/WebServer;->isRunning()Z

    move-result v5

    invoke-virtual {v3, v5}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 3382
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3383
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3386
    const-string v2, "\u72b6\u6001"

    invoke-static {v0, p0, v2}, Lswipe/SwipeSettingsUI;->tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V

    .line 3387
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 3388
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 3389
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 3390
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 3391
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 3392
    const/4 v5, 0x3

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setMinLines(I)V

    .line 3393
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setVerticalScrollBarEnabled(Z)V

    .line 3394
    invoke-static {v2}, Lswipe/SwipeSettingsUI;->styleField(Landroid/view/View;)V

    .line 3395
    invoke-static {}, Lswipe/SwipeSettingsUI;->webServerStatusText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3396
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3398
    new-instance v1, Lswipe/SwipeSettingsUI$WebServerToggleListener;

    invoke-direct {v1, p0, v3, v2}, Lswipe/SwipeSettingsUI$WebServerToggleListener;-><init>(Landroid/content/Context;Lcom/google/android/material/switchmaterial/SwitchMaterial;Landroid/widget/EditText;)V

    invoke-virtual {v3, v1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3400
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 3401
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 3402
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3403
    const-string v2, "\u7ba1\u7406\u670d\u52a1\u5668"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3404
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 3405
    new-instance v1, Lswipe/SwipeSettingsUI$WebServerCopyClick;

    invoke-direct {v1, p0}, Lswipe/SwipeSettingsUI$WebServerCopyClick;-><init>(Landroid/content/Context;)V

    const-string v2, "\u590d\u5236\u5730\u5740"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3406
    new-instance v1, Lswipe/SwipeSettingsUI$WebServerOpenClick;

    invoke-direct {v1, p0}, Lswipe/SwipeSettingsUI$WebServerOpenClick;-><init>(Landroid/content/Context;)V

    const-string p0, "\u6253\u5f00\u6d4f\u89c8\u5668"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3407
    move-object p0, v4

    check-cast p0, Landroid/content/DialogInterface$OnClickListener;

    const-string p0, "\u5173\u95ed"

    invoke-virtual {v0, p0, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3408
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 3409
    return-void
.end method

.method private static specDef(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 5103
    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 5104
    if-ltz v0, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "#FF000000"

    :goto_0
    return-object p0
.end method

.method private static specKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 5108
    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 5109
    if-ltz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static styleBg(Landroid/view/View;)V
    .locals 5

    .line 5113
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 5114
    nop

    .line 5115
    nop

    .line 5116
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5117
    nop

    .line 5118
    const v1, -0xd9d7d2

    const v2, -0xc5c1bb

    goto :goto_0

    .line 5116
    :cond_0
    const v1, -0xc0b0a

    const v2, -0x1b1815

    .line 5120
    :goto_0
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 5121
    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v4, v0

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 5122
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 5123
    const/4 v1, 0x1

    invoke-virtual {v3, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 5124
    invoke-virtual {p0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5125
    float-to-int v1, v4

    .line 5126
    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    .line 5127
    invoke-virtual {p0, v1, v0, v1, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 5128
    return-void
.end method

.method public static styleButton(Landroid/widget/Button;)V
    .locals 4

    .line 5131
    invoke-static {p0}, Lswipe/SwipeSettingsUI;->styleBg(Landroid/view/View;)V

    .line 5132
    invoke-static {}, Lswipe/ThemeManager;->isDarkMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x171718

    goto :goto_0

    :cond_0
    const v0, -0xe0e0e1

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 5133
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 5134
    invoke-virtual {p0}, Landroid/widget/Button;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setElevation(F)V

    .line 5135
    invoke-virtual {p0}, Landroid/widget/Button;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 5136
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5137
    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 5138
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5139
    return-void
.end method

.method public static styleField(Landroid/view/View;)V
    .locals 4

    .line 5142
    invoke-static {p0}, Lswipe/SwipeSettingsUI;->styleBg(Landroid/view/View;)V

    .line 5143
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 5144
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5145
    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 5146
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5147
    return-void
.end method

.method private static styleHalfButton(Landroid/widget/Button;)V
    .locals 1

    .line 5150
    invoke-static {p0}, Lswipe/SwipeSettingsUI;->styleButton(Landroid/widget/Button;)V

    .line 5151
    invoke-virtual {p0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout$LayoutParams;

    .line 5152
    const/4 v0, 0x0

    iput v0, p0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 5153
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 5154
    const/16 v0, 0x8

    iput v0, p0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 5155
    return-void
.end method

.method public static swapToolbarSlots(II)V
    .locals 12

    .line 5158
    const-string v10, "_bgcolor_dark"

    const-string v11, "_radius"

    const-string v0, "_func"

    const-string v1, "_text"

    const-string v2, "_icon"

    const-string v3, "_ox"

    const-string v4, "_oy"

    const-string v5, "_tsize"

    const-string v6, "_isize"

    const-string v7, "_tcolor"

    const-string v8, "_tcolor_dark"

    const-string v9, "_bgcolor"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    .line 5159
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xc

    if-ge v1, v2, :cond_0

    .line 5160
    aget-object v2, v0, v1

    .line 5161
    invoke-static {p0, v2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 5162
    invoke-static {p1, v2}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 5163
    invoke-static {v3}, Lswipe/SwipeManager;->getSwipeConfigRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 5164
    invoke-static {v2}, Lswipe/SwipeManager;->getSwipeConfigRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 5165
    invoke-static {v2, v4}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 5159
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5167
    :cond_0
    return-void
.end method

.method private static tbEdit(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 1

    .line 5170
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5171
    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5172
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 5173
    if-eqz p1, :cond_0

    .line 5174
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 5176
    :cond_0
    return-object v0
.end method

.method private static tbEditTextPrefill(Ljava/lang/String;Landroid/widget/EditText;)V
    .locals 1

    .line 5180
    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 5183
    :cond_0
    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 5184
    return-void

    .line 5181
    :cond_1
    :goto_0
    return-void
.end method

.method public static tbLabel(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 5187
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5188
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5189
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 5190
    const p2, -0x777778

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5191
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5192
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {p2, v1, v2, v1, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 5193
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5194
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5195
    return-void
.end method

.method public static toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 5198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toolbar_btn_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toolbarNeighborSlot(II)I
    .locals 1

    .line 5202
    add-int/2addr p0, p1

    .line 5203
    :goto_0
    const/4 v0, 0x1

    if-lt p0, v0, :cond_1

    const/16 v0, 0xc

    if-gt p0, v0, :cond_1

    .line 5204
    invoke-static {p0}, Lswipe/SwipeSettingsUI;->toolbarSlotEmpty(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 5205
    return p0

    .line 5207
    :cond_0
    add-int/2addr p0, p1

    goto :goto_0

    .line 5209
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static toolbarSlotEmpty(I)Z
    .locals 2

    .line 5213
    const-string v0, "_func"

    invoke-static {p0, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "none"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "_text"

    invoke-static {p0, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "_icon"

    invoke-static {p0, v0}, Lswipe/SwipeSettingsUI;->toolbarBtnKey(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static updateSaturationBackground(Landroid/widget/SeekBar;I)V
    .locals 3

    .line 5217
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, -0x1

    filled-new-array {v2, p1}, [I

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 5218
    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 5219
    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5220
    return-void
.end method

.method private static webServerStatusText()Ljava/lang/String;
    .locals 6

    .line 3413
    invoke-static {}, Lswipe/WebServer;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3414
    const-string v0, "\u672a\u542f\u52a8\u3002"

    return-object v0

    .line 3416
    :cond_0
    invoke-static {}, Lswipe/WebServer;->getLanUrl()Ljava/lang/String;

    move-result-object v0

    .line 3417
    invoke-static {}, Lswipe/WebServer;->getLoopbackUrl()Ljava/lang/String;

    move-result-object v1

    .line 3418
    invoke-static {}, Lswipe/WebServer;->getToken()Ljava/lang/String;

    move-result-object v2

    .line 3419
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 3420
    const-string v4, "\u670d\u52a1\u5668\u5df2\u542f\u52a8\u3002\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3421
    const-string v4, "\n\n"

    if-eqz v0, :cond_1

    .line 3422
    const-string v5, "\u7535\u8111\u6d4f\u89c8\u5668\uff08\u540c\u4e00\u5c40\u57df\u7f51\uff09\uff1a\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3424
    :cond_1
    if-eqz v1, :cond_2

    .line 3425
    const-string v0, "\u624b\u673a\u672c\u673a\u6d4f\u89c8\u5668\uff1a\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3427
    :cond_2
    const-string v0, "token\uff1a"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v2, :cond_3

    const-string v2, "\u2014"

    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3428
    const-string v0, "\u5173\u95ed\u6216\u91cd\u542f\u8f93\u5165\u6cd5\u540e\u670d\u52a1\u81ea\u52a8\u505c\u6b62\u3002"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3429
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
