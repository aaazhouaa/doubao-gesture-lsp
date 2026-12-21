.class public Lswipe/MoveSelectOverlay;
.super Landroid/view/View;
.source "MoveSelectOverlay.java"


# instance fields
.field private lastX:F

.field private lastY:F

.field public selectMode:Z

.field private thresholdLR:F

.field private thresholdUD:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 27
    return-void
.end method


# virtual methods
.method public MoveSelectStep(I)V
    .locals 23

    .line 30
    move/from16 v0, p1

    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v1

    .line 31
    if-nez v1, :cond_0

    .line 32
    return-void

    .line 34
    :cond_0
    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 35
    if-nez v1, :cond_1

    .line 36
    return-void

    .line 39
    :cond_1
    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 40
    const/16 v3, 0x13

    move v10, v3

    goto :goto_0

    .line 41
    :cond_2
    if-ne v0, v2, :cond_3

    .line 42
    const/16 v3, 0x14

    move v10, v3

    goto :goto_0

    .line 43
    :cond_3
    const/4 v3, 0x2

    if-ne v0, v3, :cond_4

    .line 44
    const/16 v3, 0x15

    move v10, v3

    goto :goto_0

    .line 46
    :cond_4
    const/16 v3, 0x16

    move v10, v3

    .line 48
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 49
    move-object/from16 v3, p0

    iget-boolean v4, v3, Lswipe/MoveSelectOverlay;->selectMode:Z

    if-eqz v4, :cond_5

    .line 50
    new-instance v11, Landroid/view/KeyEvent;

    const/16 v21, 0x3b

    const/16 v22, 0x6

    const/16 v16, 0x0

    const/16 v17, 0x3b

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, -0x1

    move-wide v14, v5

    move-wide v12, v5

    invoke-direct/range {v11 .. v22}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v11}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 51
    new-instance v4, Landroid/view/KeyEvent;

    const/4 v13, -0x1

    const/4 v15, 0x6

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x41

    move-wide v7, v5

    move v14, v10

    invoke-direct/range {v4 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 52
    new-instance v4, Landroid/view/KeyEvent;

    const/4 v9, 0x1

    invoke-direct/range {v4 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 53
    new-instance v11, Landroid/view/KeyEvent;

    const/16 v16, 0x1

    move-wide v14, v5

    move-wide v12, v5

    invoke-direct/range {v11 .. v22}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v11}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 54
    return-void

    .line 56
    :cond_5
    if-eq v0, v2, :cond_8

    const/4 v2, 0x3

    if-ne v0, v2, :cond_6

    goto :goto_1

    .line 61
    :cond_6
    new-instance v0, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v0}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    .line 62
    if-eqz v0, :cond_7

    iget v0, v0, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    if-lez v0, :cond_7

    .line 63
    new-instance v4, Landroid/view/KeyEvent;

    const/4 v13, -0x1

    const/4 v15, 0x6

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-wide v7, v5

    move v14, v10

    invoke-direct/range {v4 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 64
    new-instance v4, Landroid/view/KeyEvent;

    const/4 v9, 0x1

    invoke-direct/range {v4 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 66
    :cond_7
    return-void

    .line 57
    :cond_8
    :goto_1
    new-instance v4, Landroid/view/KeyEvent;

    const/4 v13, -0x1

    const/4 v15, 0x6

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-wide v7, v5

    move v14, v10

    invoke-direct/range {v4 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 58
    new-instance v4, Landroid/view/KeyEvent;

    const/4 v9, 0x1

    invoke-direct/range {v4 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v1, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 59
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 70
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 71
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 72
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 73
    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 74
    const-string v0, "move_threshold_ud"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 75
    const-string v3, "none"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/high16 v5, 0x41c80000    # 25.0f

    if-eqz v4, :cond_0

    .line 76
    iput v5, p0, Lswipe/MoveSelectOverlay;->thresholdUD:F

    goto :goto_0

    .line 79
    :cond_0
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lswipe/MoveSelectOverlay;->thresholdUD:F
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    goto :goto_0

    .line 80
    :catch_0
    move-exception v0

    .line 81
    iput v5, p0, Lswipe/MoveSelectOverlay;->thresholdUD:F

    .line 84
    :goto_0
    const-string v0, "move_threshold_lr"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v4, 0x41700000    # 15.0f

    if-eqz v3, :cond_1

    .line 86
    iput v4, p0, Lswipe/MoveSelectOverlay;->thresholdLR:F

    goto :goto_1

    .line 89
    :cond_1
    :try_start_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lswipe/MoveSelectOverlay;->thresholdLR:F
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 92
    goto :goto_1

    .line 90
    :catch_1
    move-exception v0

    .line 91
    iput v4, p0, Lswipe/MoveSelectOverlay;->thresholdLR:F

    .line 94
    :goto_1
    iput v1, p0, Lswipe/MoveSelectOverlay;->lastX:F

    .line 95
    iput p1, p0, Lswipe/MoveSelectOverlay;->lastY:F

    .line 96
    return v2

    .line 98
    :cond_2
    const/4 v3, 0x2

    if-eq v0, v3, :cond_4

    .line 99
    if-ne v0, v2, :cond_3

    .line 100
    invoke-virtual {p0}, Lswipe/MoveSelectOverlay;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 101
    if-eqz p1, :cond_3

    .line 102
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 105
    :cond_3
    return v2

    .line 107
    :cond_4
    iget v0, p0, Lswipe/MoveSelectOverlay;->lastX:F

    sub-float v0, v1, v0

    .line 108
    iget v4, p0, Lswipe/MoveSelectOverlay;->lastY:F

    sub-float v4, p1, v4

    .line 109
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 110
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v6

    .line 112
    cmpl-float v7, v5, v6

    const/4 v8, 0x0

    if-ltz v7, :cond_7

    .line 113
    iget v4, p0, Lswipe/MoveSelectOverlay;->thresholdLR:F

    cmpg-float v4, v5, v4

    if-gtz v4, :cond_5

    .line 114
    return v2

    .line 116
    :cond_5
    cmpg-float v0, v0, v8

    if-gtz v0, :cond_6

    goto :goto_2

    :cond_6
    const/4 v3, 0x3

    goto :goto_2

    .line 118
    :cond_7
    iget v0, p0, Lswipe/MoveSelectOverlay;->thresholdUD:F

    cmpg-float v0, v6, v0

    if-gtz v0, :cond_8

    .line 119
    return v2

    .line 121
    :cond_8
    cmpg-float v0, v4, v8

    if-gtz v0, :cond_9

    const/4 v0, 0x0

    move v3, v0

    goto :goto_2

    :cond_9
    move v3, v2

    .line 123
    :goto_2
    invoke-virtual {p0, v3}, Lswipe/MoveSelectOverlay;->MoveSelectStep(I)V

    .line 124
    iput v1, p0, Lswipe/MoveSelectOverlay;->lastX:F

    .line 125
    iput p1, p0, Lswipe/MoveSelectOverlay;->lastY:F

    .line 126
    return v2
.end method
