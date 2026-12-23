.class public Lswipe/FunctionManager;
.super Ljava/lang/Object;
.source "FunctionManager.java"


# static fields
.field public static final ACTION_COUNT:I = 0x16

.field public static final ACTION_MAP:[Ljava/lang/String;

.field public static final DISPLAY_NAMES:[Ljava/lang/String;

.field public static sIsWeChatPaste:Z

.field public static sPasteLength:I

.field public static sPasteStart:I


# direct methods
.method static constructor <clinit>()V
    .locals 23

    .line 37
    const-string v20, "togglebar"

    const-string v21, "openswipe"

    const-string v22, "openapp"

    const-string v1, "none"

    const-string v2, "copy"

    const-string v3, "copyall"

    const-string v4, "cut"

    const-string v5, "cutall"

    const-string v6, "paste"

    const-string v7, "pasteall"

    const-string v8, "movecursor"

    const-string v9, "moveselect"

    const-string v10, "selectbefore"

    const-string v11, "selectafter"

    const-string v12, "selectall"

    const-string v13, "parastart"

    const-string v14, "paraend"

    const-string v15, "undo"

    const-string v16, "redo"

    const-string v17, "clipboard"

    const-string v18, "commonphrase"

    const-string v19, "imepicker"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lswipe/FunctionManager;->ACTION_MAP:[Ljava/lang/String;

    .line 41
    const-string v20, "\u4fa7\u680f"

    const-string v21, "\u8bbe\u7f6e"

    const-string v22, "\u6253\u5f00\u5e94\u7528"

    const-string v1, "\u65e0"

    const-string v2, "\u590d\u5236"

    const-string v3, "\u5168\u590d\u5236"

    const-string v4, "\u526a\u5207"

    const-string v5, "\u5168\u526a\u5207"

    const-string v6, "\u7c98\u8d34"

    const-string v7, "\u5168\u7c98\u8d34"

    const-string v8, "\u6ed1\u79fb"

    const-string v9, "\u6ed1\u9009"

    const-string v10, "\u9009\u524d"

    const-string v11, "\u9009\u540e"

    const-string v12, "\u5168\u9009"

    const-string v13, "\u6bb5\u524d"

    const-string v14, "\u6bb5\u540e"

    const-string v15, "\u64a4\u9500"

    const-string v16, "\u91cd\u505a"

    const-string v17, "\u526a\u8d34\u677f"

    const-string v18, "\u5e38\u7528\u8bed"

    const-string v19, "\u8f93\u5165\u6cd5"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lswipe/FunctionManager;->DISPLAY_NAMES:[Ljava/lang/String;

    .line 45
    const/4 v0, 0x0

    sput-boolean v0, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    .line 46
    sput v0, Lswipe/FunctionManager;->sPasteLength:I

    .line 47
    sput v0, Lswipe/FunctionManager;->sPasteStart:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Clipboard()V
    .locals 4

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lswipe/FunctionManager$1;

    invoke-direct {v1}, Lswipe/FunctionManager$1;-><init>()V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 56
    return-void
.end method

.method public static CommonPhrase()V
    .locals 4

    .line 59
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lswipe/FunctionManager$2;

    invoke-direct {v1}, Lswipe/FunctionManager$2;-><init>()V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 65
    return-void
.end method

.method public static Copy()V
    .locals 8

    .line 68
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 69
    if-nez v0, :cond_0

    .line 70
    return-void

    .line 72
    :cond_0
    invoke-static {}, Lswipe/FunctionManager;->isTranslateBoxVisible()Z

    move-result v1

    const-string v2, "translate"

    const-string v3, "clipboard"

    if-nez v1, :cond_4

    .line 73
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getUntranslatedText()Ljava/lang/String;

    move-result-object v1

    .line 74
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 77
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 78
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 79
    if-nez v0, :cond_2

    .line 80
    return-void

    .line 82
    :cond_2
    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 83
    return-void

    .line 75
    :cond_3
    :goto_0
    return-void

    .line 85
    :cond_4
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 86
    if-nez v1, :cond_5

    .line 87
    return-void

    .line 89
    :cond_5
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 90
    new-instance v4, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v4}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v5, 0x0

    invoke-interface {v1, v4, v5}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v4

    .line 91
    nop

    .line 92
    nop

    .line 93
    nop

    .line 94
    if-eqz v4, :cond_6

    iget-object v6, v4, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-eqz v6, :cond_6

    .line 95
    iget v6, v4, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 96
    iget-object v6, v4, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    iget v7, v4, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 97
    if-le v6, v5, :cond_6

    .line 98
    iget-object v4, v4, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v4, v5, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 101
    :cond_6
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_7

    .line 102
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 103
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 104
    if-eqz v0, :cond_7

    .line 105
    invoke-static {v2, v4}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 108
    :cond_7
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 109
    return-void
.end method

.method public static CopyAll()V
    .locals 5

    .line 112
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 113
    if-nez v0, :cond_0

    .line 114
    return-void

    .line 116
    :cond_0
    invoke-static {}, Lswipe/FunctionManager;->isTranslateBoxVisible()Z

    move-result v1

    if-nez v1, :cond_4

    .line 117
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getUntranslatedText()Ljava/lang/String;

    move-result-object v1

    .line 118
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 121
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 122
    const-string v2, "clipboard"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 123
    if-nez v0, :cond_2

    .line 124
    return-void

    .line 126
    :cond_2
    const-string v2, "translate"

    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 127
    return-void

    .line 119
    :cond_3
    :goto_0
    return-void

    .line 129
    :cond_4
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 130
    if-nez v1, :cond_5

    .line 131
    return-void

    .line 133
    :cond_5
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 134
    invoke-static {v0}, Lswipe/FunctionManager;->preferAppClipboard(Lcom/bytedance/android/doubaoime/ImeService;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 137
    new-instance v0, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v0}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    .line 138
    const/4 v3, -0x1

    if-nez v0, :cond_6

    move v4, v3

    goto :goto_1

    :cond_6
    iget v4, v0, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 139
    :goto_1
    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    iget v3, v0, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 140
    :goto_2
    const v0, 0x102001f

    invoke-interface {v1, v0}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 141
    const v0, 0x1020021

    invoke-interface {v1, v0}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 142
    if-ltz v4, :cond_8

    if-ltz v3, :cond_8

    .line 143
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->setAssociationEnabled(Z)V

    .line 144
    invoke-interface {v1, v4, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 145
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/bytedance/android/doubaoime/KeyboardJni;->setAssociationEnabled(Z)V

    .line 147
    :cond_8
    goto :goto_3

    .line 148
    :cond_9
    invoke-static {v0, v1}, Lswipe/FunctionManager;->copyAllViaRead(Lcom/bytedance/android/doubaoime/ImeService;Landroid/view/inputmethod/InputConnection;)V

    .line 150
    :goto_3
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 151
    return-void
.end method

.method public static Cut()V
    .locals 10

    .line 154
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 155
    if-nez v0, :cond_0

    .line 156
    return-void

    .line 158
    :cond_0
    invoke-static {}, Lswipe/FunctionManager;->isTranslateBoxVisible()Z

    move-result v1

    const-string v2, "translate"

    const-string v3, "clipboard"

    const-string v4, ""

    if-nez v1, :cond_2

    .line 159
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getUntranslatedText()Ljava/lang/String;

    move-result-object v1

    .line 160
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    .line 161
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 162
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 163
    if-eqz v0, :cond_1

    .line 164
    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 167
    :cond_1
    invoke-static {v4, v4}, Lswipe/FunctionManager;->nativeSetTranslateBoxCursorSurroundText(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    return-void

    .line 170
    :cond_2
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 171
    if-nez v1, :cond_3

    .line 172
    return-void

    .line 174
    :cond_3
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 175
    new-instance v5, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v5}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v6, 0x0

    invoke-interface {v1, v5, v6}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v5

    .line 176
    nop

    .line 177
    nop

    .line 178
    nop

    .line 179
    const/4 v7, 0x0

    if-eqz v5, :cond_4

    iget-object v8, v5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-eqz v8, :cond_4

    .line 180
    iget v8, v5, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 181
    iget-object v8, v5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    iget v9, v5, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 182
    if-le v8, v6, :cond_5

    .line 183
    iget-object v5, v5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v5, v6, v8}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    .line 186
    :cond_4
    const/4 v6, -0x1

    move v8, v6

    :cond_5
    :goto_0
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_7

    .line 187
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 188
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 189
    if-eqz v0, :cond_6

    .line 190
    invoke-static {v2, v7}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 192
    :cond_6
    invoke-interface {v1, v6, v8}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 193
    const/4 v0, 0x1

    invoke-interface {v1, v4, v0}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 195
    :cond_7
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 196
    return-void
.end method

.method public static CutAll()V
    .locals 10

    .line 199
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 200
    if-nez v0, :cond_0

    .line 201
    return-void

    .line 203
    :cond_0
    invoke-static {}, Lswipe/FunctionManager;->isTranslateBoxVisible()Z

    move-result v1

    const-string v2, "translate"

    const-string v3, "clipboard"

    const-string v4, ""

    if-nez v1, :cond_2

    .line 204
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getUntranslatedText()Ljava/lang/String;

    move-result-object v1

    .line 205
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    .line 206
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 207
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 208
    if-eqz v0, :cond_1

    .line 209
    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 212
    :cond_1
    invoke-static {v4, v4}, Lswipe/FunctionManager;->nativeSetTranslateBoxCursorSurroundText(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    return-void

    .line 215
    :cond_2
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 216
    if-nez v1, :cond_3

    .line 217
    return-void

    .line 219
    :cond_3
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 220
    invoke-static {v0}, Lswipe/FunctionManager;->preferAppClipboard(Lcom/bytedance/android/doubaoime/ImeService;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 224
    const v5, 0x102001f

    invoke-interface {v1, v5}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 225
    new-instance v5, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v5}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v6, 0x0

    invoke-interface {v1, v5, v6}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v5

    .line 226
    nop

    .line 227
    nop

    .line 228
    nop

    .line 229
    const/4 v7, 0x0

    if-eqz v5, :cond_4

    iget-object v8, v5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-eqz v8, :cond_4

    .line 230
    iget v8, v5, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 231
    iget-object v8, v5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    iget v9, v5, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 232
    if-le v8, v6, :cond_5

    .line 233
    iget-object v5, v5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v5, v6, v8}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    .line 236
    :cond_4
    const/4 v6, -0x1

    move v8, v6

    :cond_5
    :goto_0
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_7

    .line 237
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 238
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 239
    if-eqz v0, :cond_6

    .line 240
    invoke-static {v2, v7}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 242
    :cond_6
    invoke-interface {v1, v6, v8}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 243
    const/4 v0, 0x1

    invoke-interface {v1, v4, v0}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 245
    :cond_7
    goto :goto_1

    .line 246
    :cond_8
    invoke-static {v0, v1}, Lswipe/FunctionManager;->cutAllViaRead(Lcom/bytedance/android/doubaoime/ImeService;Landroid/view/inputmethod/InputConnection;)V

    .line 248
    :goto_1
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 249
    return-void
.end method

.method public static IMEPicker()V
    .locals 2

    .line 252
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 253
    if-nez v0, :cond_0

    .line 254
    return-void

    .line 256
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 257
    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V

    .line 258
    return-void
.end method

.method public static MoveCursor()V
    .locals 5

    .line 261
    sget-object v0, Lcom/bytedance/android/doubaoime/ImeService;->P:Lcom/bytedance/android/input/keyboard/InputView;

    .line 262
    if-eqz v0, :cond_0

    .line 263
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/InputView;->getHeight()I

    move-result v1

    .line 264
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/InputView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 265
    if-eqz v2, :cond_0

    .line 266
    check-cast v2, Landroid/view/ViewGroup;

    new-instance v3, Lswipe/MoveSelectOverlay;

    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/InputView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v3, v0}, Lswipe/MoveSelectOverlay;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    :cond_0
    return-void
.end method

.method public static isCopyAction(Ljava/lang/String;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-static {p0}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v0, 0x1

    if-eq v1, v0, :cond_1

    const/4 v0, 0x2

    if-ne v1, v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static MoveSelect()V
    .locals 5

    .line 273
    sget-object v0, Lcom/bytedance/android/doubaoime/ImeService;->P:Lcom/bytedance/android/input/keyboard/InputView;

    .line 274
    if-eqz v0, :cond_0

    .line 275
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/InputView;->getHeight()I

    move-result v1

    .line 276
    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/InputView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 277
    if-eqz v2, :cond_0

    .line 278
    new-instance v3, Lswipe/MoveSelectOverlay;

    invoke-virtual {v0}, Lcom/bytedance/android/input/keyboard/InputView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v3, v0}, Lswipe/MoveSelectOverlay;-><init>(Landroid/content/Context;)V

    .line 279
    const/4 v0, 0x1

    iput-boolean v0, v3, Lswipe/MoveSelectOverlay;->selectMode:Z

    .line 280
    check-cast v2, Landroid/view/ViewGroup;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    :cond_0
    return-void
.end method

.method public static OpenSwipeSettings()V
    .locals 3

    .line 286
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 287
    if-nez v0, :cond_0

    .line 288
    return-void

    .line 290
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 291
    if-nez v0, :cond_1

    .line 292
    return-void

    .line 294
    :cond_1
    invoke-static {}, Lswipe/FunctionManager;->swipeSettingsActivityClass()Ljava/lang/Class;

    move-result-object v1

    .line 295
    if-nez v1, :cond_2

    .line 296
    return-void

    .line 298
    :cond_2
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 299
    const/high16 v1, 0x10000000

    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 300
    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 301
    return-void
.end method

.method public static ParaEnd()V
    .locals 3

    .line 304
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 305
    if-nez v0, :cond_0

    .line 306
    return-void

    .line 308
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 309
    if-nez v0, :cond_1

    .line 310
    return-void

    .line 312
    :cond_1
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 313
    const v1, 0x102001f

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 314
    new-instance v1, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v1

    .line 315
    if-eqz v1, :cond_2

    .line 316
    iget v1, v1, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 317
    invoke-interface {v0, v1, v1}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 319
    :cond_2
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 320
    return-void
.end method

.method public static ParaStart()V
    .locals 2

    .line 323
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 324
    if-nez v0, :cond_0

    .line 325
    return-void

    .line 327
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 328
    if-nez v0, :cond_1

    .line 329
    return-void

    .line 331
    :cond_1
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 332
    const/4 v1, 0x0

    invoke-interface {v0, v1, v1}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 333
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 334
    return-void
.end method

.method public static Paste()V
    .locals 7

    .line 337
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 338
    if-nez v0, :cond_0

    .line 339
    return-void

    .line 341
    :cond_0
    invoke-static {}, Lswipe/FunctionManager;->isTranslateBoxVisible()Z

    move-result v1

    const-string v2, "clipboard"

    const/4 v3, 0x0

    if-nez v1, :cond_a

    .line 342
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 343
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 344
    if-nez v1, :cond_1

    .line 345
    return-void

    .line 347
    :cond_1
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    .line 348
    if-eqz v1, :cond_9

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 351
    :cond_2
    invoke-virtual {v1, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    .line 352
    if-nez v1, :cond_3

    .line 353
    return-void

    .line 355
    :cond_3
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 356
    if-nez v0, :cond_4

    .line 357
    return-void

    .line 359
    :cond_4
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 360
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    .line 361
    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getTextBeforeCursorNative()Ljava/lang/String;

    move-result-object v2

    .line 362
    const-string v3, ""

    if-nez v2, :cond_5

    .line 363
    move-object v2, v3

    .line 365
    :cond_5
    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getUntranslatedText()Ljava/lang/String;

    move-result-object v1

    .line 366
    if-nez v1, :cond_6

    .line 367
    move-object v1, v3

    .line 370
    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-gt v4, v5, :cond_7

    .line 371
    goto :goto_0

    .line 373
    :cond_7
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 374
    if-nez v1, :cond_8

    .line 375
    goto :goto_0

    .line 374
    :cond_8
    move-object v3, v1

    .line 378
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lswipe/FunctionManager;->nativeSetTranslateBoxCursorSurroundText(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    return-void

    .line 349
    :cond_9
    :goto_1
    return-void

    .line 381
    :cond_a
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 382
    if-nez v1, :cond_b

    .line 383
    return-void

    .line 385
    :cond_b
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 386
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v4

    .line 387
    if-eqz v4, :cond_13

    iget-object v5, v4, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    if-eqz v5, :cond_13

    iget-object v4, v4, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    .line 388
    const-string v5, "com.tencent.mm"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    goto :goto_5

    .line 391
    :cond_c
    new-instance v4, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v4}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v1, v4, v3}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v4

    .line 392
    if-nez v4, :cond_d

    .line 393
    sput-boolean v3, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    goto :goto_6

    .line 395
    :cond_d
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 396
    invoke-virtual {v5, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 397
    nop

    .line 398
    const/4 v5, 0x0

    if-eqz v2, :cond_e

    .line 399
    invoke-virtual {v2}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    goto :goto_2

    .line 398
    :cond_e
    move-object v2, v5

    .line 401
    :goto_2
    if-eqz v2, :cond_12

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v6

    if-nez v6, :cond_f

    goto :goto_4

    .line 404
    :cond_f
    invoke-virtual {v2, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    .line 405
    if-eqz v2, :cond_10

    .line 406
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v5

    goto :goto_3

    :cond_10
    nop

    .line 407
    :goto_3
    if-nez v5, :cond_11

    .line 408
    sput-boolean v3, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    goto :goto_6

    .line 410
    :cond_11
    iget v0, v4, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    sput v0, Lswipe/FunctionManager;->sPasteStart:I

    .line 411
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sput v0, Lswipe/FunctionManager;->sPasteLength:I

    .line 412
    const/4 v0, 0x1

    sput-boolean v0, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    goto :goto_6

    .line 402
    :cond_12
    :goto_4
    sput-boolean v3, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    goto :goto_6

    .line 389
    :cond_13
    :goto_5
    sput-boolean v3, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    .line 417
    :goto_6
    const v0, 0x1020022

    invoke-interface {v1, v0}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 418
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 419
    return-void
.end method

.method public static PasteAll()V
    .locals 3

    .line 422
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 423
    if-nez v0, :cond_0

    .line 424
    return-void

    .line 426
    :cond_0
    invoke-static {}, Lswipe/FunctionManager;->isTranslateBoxVisible()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 427
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 428
    if-nez v0, :cond_1

    .line 429
    return-void

    .line 431
    :cond_1
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 432
    const v1, 0x102001f

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 433
    const v1, 0x1020022

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 434
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 435
    return-void

    .line 437
    :cond_2
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 438
    const-string v2, "clipboard"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 439
    if-nez v1, :cond_3

    .line 440
    return-void

    .line 442
    :cond_3
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    .line 443
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-nez v2, :cond_4

    goto :goto_0

    .line 446
    :cond_4
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    .line 447
    if-nez v1, :cond_5

    .line 448
    return-void

    .line 450
    :cond_5
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 451
    if-nez v0, :cond_6

    .line 452
    return-void

    .line 454
    :cond_6
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1}, Lswipe/FunctionManager;->nativeSetTranslateBoxCursorSurroundText(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    return-void

    .line 444
    :cond_7
    :goto_0
    return-void
.end method

.method public static Redo()V
    .locals 11

    .line 458
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 459
    if-nez v0, :cond_0

    .line 460
    return-void

    .line 462
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 463
    if-nez v1, :cond_1

    .line 464
    return-void

    .line 466
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    .line 467
    if-eqz v0, :cond_3

    iget-object v2, v0, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v0, v0, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    .line 468
    const-string v2, "org.mozilla.firefox"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 473
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 474
    new-instance v2, Landroid/view/KeyEvent;

    const/4 v9, 0x0

    const/16 v10, 0x1000

    const/4 v7, 0x0

    const/16 v8, 0x35

    move-wide v5, v3

    invoke-direct/range {v2 .. v10}, Landroid/view/KeyEvent;-><init>(JJIIII)V

    invoke-interface {v1, v2}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 475
    new-instance v2, Landroid/view/KeyEvent;

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v10}, Landroid/view/KeyEvent;-><init>(JJIIII)V

    invoke-interface {v1, v2}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    goto :goto_1

    .line 469
    :cond_3
    :goto_0
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 470
    const v0, 0x1020033

    invoke-interface {v1, v0}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 471
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 477
    :goto_1
    return-void
.end method

.method public static SelectAfter()V
    .locals 3

    .line 480
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 481
    if-nez v0, :cond_0

    .line 482
    return-void

    .line 484
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 485
    if-nez v0, :cond_1

    .line 486
    return-void

    .line 488
    :cond_1
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 489
    new-instance v1, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v1

    .line 490
    if-eqz v1, :cond_2

    iget-object v2, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-eqz v2, :cond_2

    .line 491
    iget-object v2, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 492
    iget v1, v1, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 493
    if-le v2, v1, :cond_2

    .line 494
    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 497
    :cond_2
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 498
    return-void
.end method

.method public static SelectAll()V
    .locals 3

    .line 501
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 502
    if-nez v0, :cond_0

    .line 503
    return-void

    .line 505
    :cond_0
    invoke-static {}, Lswipe/FunctionManager;->isTranslateBoxVisible()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 506
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 507
    if-eqz v0, :cond_1

    .line 508
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 509
    const v1, 0x102001f

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    .line 510
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 512
    :cond_1
    return-void

    .line 514
    :cond_2
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getKeyboardJni()Lcom/bytedance/android/doubaoime/KeyboardJni;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getUntranslatedText()Ljava/lang/String;

    move-result-object v1

    .line 515
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 518
    :cond_3
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 519
    const-string v2, "clipboard"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 520
    if-nez v0, :cond_4

    .line 521
    return-void

    .line 523
    :cond_4
    const-string v2, "translate"

    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 524
    return-void

    .line 516
    :cond_5
    :goto_0
    return-void
.end method

.method public static SelectBefore()V
    .locals 4

    .line 527
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 528
    if-nez v0, :cond_0

    .line 529
    return-void

    .line 531
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 532
    if-nez v0, :cond_1

    .line 533
    return-void

    .line 535
    :cond_1
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 536
    new-instance v1, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v1

    .line 537
    if-eqz v1, :cond_2

    iget v3, v1, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    if-lez v3, :cond_2

    .line 538
    iget v1, v1, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    invoke-interface {v0, v2, v1}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 540
    :cond_2
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 541
    return-void
.end method

.method public static ToggleSidebar()V
    .locals 3

    .line 544
    nop

    .line 545
    const-string v0, "toolbar_enabled"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v2, "none"

    .line 544
    :cond_0
    invoke-static {v0, v2}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    invoke-static {}, Lswipe/FunctionManager;->customToolbarInst()Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    move-result-object v0

    .line 547
    if-eqz v0, :cond_1

    .line 548
    invoke-static {v0}, Lswipe/FunctionManager;->customToolbarRebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 550
    :cond_1
    return-void
.end method

.method public static Undo()V
    .locals 12

    .line 553
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 554
    if-nez v0, :cond_0

    .line 555
    return-void

    .line 557
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 558
    if-nez v0, :cond_1

    .line 559
    return-void

    .line 561
    :cond_1
    sget-boolean v1, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 562
    new-instance v1, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v1

    .line 563
    if-eqz v1, :cond_2

    .line 564
    iget v1, v1, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 565
    sget v3, Lswipe/FunctionManager;->sPasteStart:I

    sget v4, Lswipe/FunctionManager;->sPasteLength:I

    add-int/2addr v3, v4

    .line 566
    if-ne v1, v3, :cond_2

    .line 567
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 568
    invoke-interface {v0, v3, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 569
    sget v1, Lswipe/FunctionManager;->sPasteLength:I

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    .line 570
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 571
    sput-boolean v2, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    .line 572
    return-void

    .line 576
    :cond_2
    sput-boolean v2, Lswipe/FunctionManager;->sIsWeChatPaste:Z

    .line 577
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 578
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v10, 0x0

    const/16 v11, 0x1000

    const/4 v8, 0x0

    const/16 v9, 0x36

    move-wide v6, v4

    invoke-direct/range {v3 .. v11}, Landroid/view/KeyEvent;-><init>(JJIIII)V

    invoke-interface {v0, v3}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 579
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v11}, Landroid/view/KeyEvent;-><init>(JJIIII)V

    invoke-interface {v0, v3}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 580
    return-void
.end method

.method private static copyAllViaRead(Lcom/bytedance/android/doubaoime/ImeService;Landroid/view/inputmethod/InputConnection;)V
    .locals 1

    .line 960
    invoke-static {p1}, Lswipe/FunctionManager;->readAllText(Landroid/view/inputmethod/InputConnection;)Ljava/lang/String;

    move-result-object p1

    .line 961
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 962
    invoke-virtual {p0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 963
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ClipboardManager;

    .line 964
    if-eqz p0, :cond_0

    .line 965
    const-string v0, "translate"

    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 968
    :cond_0
    return-void
.end method

.method private static customToolbarInst()Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;
    .locals 3

    .line 1009
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "swipe.CustomToolbar"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "inst"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 1010
    :catchall_0
    move-exception v1

    .line 1011
    return-object v0
.end method

.method private static customToolbarRebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V
    .locals 5

    .line 1017
    :try_start_0
    const-string v0, "swipe.CustomToolbar"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "rebuild"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1018
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1020
    goto :goto_0

    .line 1019
    :catchall_0
    move-exception p0

    .line 1021
    :goto_0
    return-void
.end method

.method private static cutAllViaRead(Lcom/bytedance/android/doubaoime/ImeService;Landroid/view/inputmethod/InputConnection;)V
    .locals 2

    .line 972
    invoke-static {p1}, Lswipe/FunctionManager;->readAllText(Landroid/view/inputmethod/InputConnection;)Ljava/lang/String;

    move-result-object v0

    .line 973
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 976
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 977
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ClipboardManager;

    .line 978
    if-eqz p0, :cond_1

    .line 979
    const-string v1, "translate"

    invoke-static {v1, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 981
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    .line 982
    const/4 v0, 0x0

    invoke-interface {p1, v0, p0}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 983
    const-string p0, ""

    const/4 v1, 0x1

    invoke-interface {p1, p0, v1}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 984
    invoke-static {p1}, Lswipe/FunctionManager;->readAllText(Landroid/view/inputmethod/InputConnection;)Ljava/lang/String;

    move-result-object p0

    .line 985
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_2

    .line 986
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    .line 987
    invoke-interface {p1, v0, v0}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 988
    invoke-interface {p1, v0, p0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    .line 990
    :cond_2
    return-void

    .line 974
    :cond_3
    :goto_0
    return-void
.end method

.method private static executeAction(I)V
    .locals 0

    .line 583
    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 642
    :pswitch_0
    invoke-static {}, Lswipe/FunctionManager;->OpenSwipeSettings()V

    .line 643
    goto :goto_0

    .line 639
    :pswitch_1
    invoke-static {}, Lswipe/FunctionManager;->ToggleSidebar()V

    .line 640
    goto :goto_0

    .line 636
    :pswitch_2
    invoke-static {}, Lswipe/FunctionManager;->IMEPicker()V

    .line 637
    goto :goto_0

    .line 633
    :pswitch_3
    invoke-static {}, Lswipe/FunctionManager;->CommonPhrase()V

    .line 634
    goto :goto_0

    .line 630
    :pswitch_4
    invoke-static {}, Lswipe/FunctionManager;->Clipboard()V

    .line 631
    goto :goto_0

    .line 627
    :pswitch_5
    invoke-static {}, Lswipe/FunctionManager;->Redo()V

    .line 628
    goto :goto_0

    .line 624
    :pswitch_6
    invoke-static {}, Lswipe/FunctionManager;->Undo()V

    .line 625
    goto :goto_0

    .line 621
    :pswitch_7
    invoke-static {}, Lswipe/FunctionManager;->ParaEnd()V

    .line 622
    goto :goto_0

    .line 618
    :pswitch_8
    invoke-static {}, Lswipe/FunctionManager;->ParaStart()V

    .line 619
    goto :goto_0

    .line 615
    :pswitch_9
    invoke-static {}, Lswipe/FunctionManager;->SelectAll()V

    .line 616
    goto :goto_0

    .line 612
    :pswitch_a
    invoke-static {}, Lswipe/FunctionManager;->SelectAfter()V

    .line 613
    goto :goto_0

    .line 609
    :pswitch_b
    invoke-static {}, Lswipe/FunctionManager;->SelectBefore()V

    .line 610
    goto :goto_0

    .line 606
    :pswitch_c
    invoke-static {}, Lswipe/FunctionManager;->MoveSelect()V

    .line 607
    goto :goto_0

    .line 603
    :pswitch_d
    invoke-static {}, Lswipe/FunctionManager;->MoveCursor()V

    .line 604
    goto :goto_0

    .line 600
    :pswitch_e
    invoke-static {}, Lswipe/FunctionManager;->PasteAll()V

    .line 601
    goto :goto_0

    .line 597
    :pswitch_f
    invoke-static {}, Lswipe/FunctionManager;->Paste()V

    .line 598
    goto :goto_0

    .line 594
    :pswitch_10
    invoke-static {}, Lswipe/FunctionManager;->CutAll()V

    .line 595
    goto :goto_0

    .line 591
    :pswitch_11
    invoke-static {}, Lswipe/FunctionManager;->Cut()V

    .line 592
    goto :goto_0

    .line 588
    :pswitch_12
    invoke-static {}, Lswipe/FunctionManager;->CopyAll()V

    .line 589
    goto :goto_0

    .line 585
    :pswitch_13
    invoke-static {}, Lswipe/FunctionManager;->Copy()V

    .line 586
    nop

    .line 647
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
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

.method public static executeCustomCommand(Ljava/lang/String;)V
    .locals 1

    const/4 v0, -1

    invoke-static {p0, v0}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;I)V

    return-void
.end method

.method public static executeCustomCommand(Ljava/lang/String;I)V
    .locals 4

    .line 656
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 659
    :cond_0
    const-string v0, ";;"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 660
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 661
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 662
    invoke-static {v2, p1}, Lswipe/FunctionManager;->executeSingleCustomCommand(Ljava/lang/String;I)V

    .line 659
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 665
    :cond_2
    return-void

    .line 657
    :cond_3
    :goto_1
    return-void
.end method

.method private static executeSingleCustomCommand(Ljava/lang/String;I)V
    .locals 11

    .line 669
    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_15

    .line 672
    :cond_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    .line 673
    if-nez v0, :cond_1

    .line 674
    return-void

    .line 676
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 677
    if-nez v1, :cond_2

    .line 678
    return-void

    .line 680
    :cond_2
    nop

    .line 681
    const-string v2, "%s"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "sh:"

    const-string v5, "ai:"

    const-string v6, "text:"

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v3, :cond_9

    .line 682
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v3

    .line 683
    if-nez v3, :cond_3

    .line 684
    return-void

    .line 686
    :cond_3
    nop

    .line 687
    invoke-interface {v3, v8}, Landroid/view/inputmethod/InputConnection;->getSelectedText(I)Ljava/lang/CharSequence;

    move-result-object v9

    .line 688
    if-eqz v9, :cond_4

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_4

    .line 689
    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 691
    :cond_4
    new-instance v9, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v9}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v3, v9, v8}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v3

    .line 692
    if-eqz v3, :cond_5

    iget-object v9, v3, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-eqz v9, :cond_5

    iget-object v9, v3, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_5

    .line 693
    iget-object v3, v3, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 696
    :cond_5
    move-object v3, v7

    :goto_0
    if-nez v3, :cond_6

    .line 697
    return-void

    .line 699
    :cond_6
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 701
    :try_start_0
    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 704
    goto :goto_1

    .line 702
    :catchall_0
    move-exception p0

    .line 703
    return-void

    .line 706
    :cond_7
    :goto_1
    if-nez v3, :cond_8

    .line 707
    return-void

    .line 709
    :cond_8
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 711
    :cond_9
    const-string v2, "app:"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/high16 v3, 0x10000000

    const/4 v9, 0x4

    if-eqz v2, :cond_c

    .line 712
    invoke-virtual {p0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 713
    if-nez p0, :cond_a

    .line 714
    return-void

    .line 716
    :cond_a
    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, p0, v2, v3}, Lwork/doubao/gesture/runtime/AppLauncher;->launch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 727
    :cond_c
    const-string v2, "key:"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v10, 0x1

    if-eqz v2, :cond_17

    .line 728
    invoke-virtual {p0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 729
    if-nez p0, :cond_d

    .line 730
    return-void

    .line 733
    :cond_d
    :try_start_2
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 734
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 735
    if-nez v0, :cond_e

    .line 736
    return-void

    .line 738
    :cond_e
    const/16 v1, 0x13

    if-eq p0, v1, :cond_14

    const/16 v1, 0x15

    if-ne p0, v1, :cond_f

    goto :goto_4

    .line 743
    :cond_f
    const/16 v1, 0x14

    if-eq p0, v1, :cond_11

    const/16 v1, 0x16

    if-ne p0, v1, :cond_10

    goto :goto_3

    :cond_10
    goto :goto_5

    .line 744
    :cond_11
    :goto_3
    new-instance v1, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v0, v1, v8}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v1

    .line 745
    if-nez v1, :cond_12

    .line 746
    return-void

    .line 748
    :cond_12
    iget v2, v1, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 749
    iget-object v1, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 750
    if-eqz v1, :cond_13

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lt v2, v1, :cond_15

    .line 751
    :cond_13
    return-void

    .line 739
    :cond_14
    :goto_4
    new-instance v1, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v0, v1, v8}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v1

    .line 740
    if-eqz v1, :cond_16

    iget v1, v1, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    if-gtz v1, :cond_10

    goto :goto_6

    .line 754
    :cond_15
    :goto_5
    new-instance v1, Landroid/view/KeyEvent;

    invoke-direct {v1, v8, p0}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 755
    new-instance v1, Landroid/view/KeyEvent;

    invoke-direct {v1, v10, p0}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 757
    goto :goto_7

    .line 741
    :cond_16
    :goto_6
    return-void

    .line 756
    :catchall_2
    move-exception p0

    .line 758
    :goto_7
    return-void

    .line 760
    :cond_17
    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 762
    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 763
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_18

    .line 764
    return-void

    .line 766
    :cond_18
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 767
    if-nez v0, :cond_19

    .line 768
    return-void

    .line 771
    :cond_19
    :try_start_3
    invoke-interface {v0, p0, v10}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 773
    goto :goto_8

    .line 772
    :catchall_3
    move-exception p0

    .line 774
    :goto_8
    return-void

    .line 776
    :cond_1a
    const-string v2, "hide"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e

    const-string v2, "hide:"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    goto/16 :goto_13

    .line 787
    :cond_1b
    const-string v2, "sh:su:"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 788
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 789
    move v8, v10

    goto :goto_9

    .line 790
    :cond_1c
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x3

    if-eqz v2, :cond_20

    .line 791
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 792
    nop

    .line 855
    :goto_9
    if-eqz p0, :cond_1f

    .line 856
    const-string v0, "sh"

    if-eqz v8, :cond_1d

    const-string v1, "su"

    goto :goto_a

    :cond_1d
    move-object v1, v0

    :goto_a
    const-string v2, "-c"

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object v1

    .line 858
    :try_start_4
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 869
    goto :goto_c

    .line 859
    :catchall_4
    move-exception v1

    .line 860
    if-eqz v8, :cond_1e

    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I

    move-result v1

    if-nez v1, :cond_1e

    .line 862
    :try_start_5
    invoke-static {}, Lrikka/shizuku/Shizuku;->getBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lmoe/shizuku/server/IShizukuService$Stub;->asInterface(Landroid/os/IBinder;)Lmoe/shizuku/server/IShizukuService;

    move-result-object v1

    filled-new-array {v0, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 863
    invoke-interface {v1, p0, v7, v7}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_b

    .line 864
    :catchall_5
    move-exception p0

    .line 865
    :goto_b
    goto :goto_c

    .line 866
    :cond_1e
    if-eqz v8, :cond_1f

    .line 867
    const/16 p0, 0x2711

    invoke-static {p0}, Lrikka/shizuku/Shizuku;->requestPermission(I)V

    .line 871
    :cond_1f
    :goto_c
    return-void

    .line 794
    :cond_20
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 795
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 796
    if-nez p0, :cond_21

    .line 797
    return-void

    .line 799
    :cond_21
    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 800
    if-nez v0, :cond_22

    .line 801
    return-void

    .line 803
    :cond_22
    new-instance v2, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v2}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v0, v2, v8}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v2

    .line 804
    if-nez v2, :cond_23

    .line 805
    return-void

    .line 807
    :cond_23
    new-instance v3, Lswipe/AITask;

    invoke-direct {v3}, Lswipe/AITask;-><init>()V

    .line 808
    iput-object p0, v3, Lswipe/AITask;->prompt:Ljava/lang/String;

    .line 809
    invoke-interface {v0, v8}, Landroid/view/inputmethod/InputConnection;->getSelectedText(I)Ljava/lang/CharSequence;

    move-result-object p0

    .line 810
    if-eqz p0, :cond_25

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_24

    goto :goto_d

    .line 818
    :cond_24
    iput-boolean v10, v3, Lswipe/AITask;->hadSel:Z

    .line 819
    iget v0, v2, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    iput v0, v3, Lswipe/AITask;->selStart:I

    .line 820
    iget v0, v2, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    iput v0, v3, Lswipe/AITask;->selEnd:I

    .line 821
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lswipe/AITask;->text:Ljava/lang/String;

    goto :goto_e

    .line 811
    :cond_25
    :goto_d
    iput-boolean v8, v3, Lswipe/AITask;->hadSel:Z

    .line 812
    iget-object p0, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 813
    if-nez p0, :cond_26

    .line 814
    return-void

    .line 816
    :cond_26
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lswipe/AITask;->text:Ljava/lang/String;

    .line 817
    nop

    .line 823
    :goto_e
    iget-object p0, v3, Lswipe/AITask;->text:Ljava/lang/String;

    .line 824
    if-eqz p0, :cond_2b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_27

    goto/16 :goto_11

    .line 827
    :cond_27
    const-string v0, "ai_clip_backup"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "true"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 828
    const-string v0, "clipboard"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 829
    const-string v2, "text"

    invoke-static {v2, p0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 831
    :cond_28
    const-string p0, "ai_api_url"

    const-string v0, "https://index-translate.bilibili.com/v1"

    invoke-static {p0, v0}, Lswipe/SwipeManager;->getConfigValueOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lswipe/AITask;->apiUrl:Ljava/lang/String;

    .line 832
    const-string p0, "ai_api_key"

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lswipe/AITask;->apiKey:Ljava/lang/String;

    .line 833
    const-string p0, "ai_model"

    const-string v0, "Index-Translate-35B-A3B"

    invoke-static {p0, v0}, Lswipe/SwipeManager;->getConfigValueOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lswipe/AITask;->model:Ljava/lang/String;

    .line 834
    iget-object p0, v3, Lswipe/AITask;->apiUrl:Ljava/lang/String;

    .line 835
    iget-object v0, v3, Lswipe/AITask;->model:Ljava/lang/String;

    .line 836
    if-eqz p0, :cond_2a

    const-string v2, "none"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2a

    if-eqz v0, :cond_2a

    .line 837
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_f

    .line 840
    :cond_29
    invoke-static {v1}, Lswipe/AiBusy;->show(Landroid/content/Context;)V

    .line 841
    new-instance p0, Ljava/lang/Thread;

    invoke-direct {p0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    goto :goto_10

    .line 838
    :cond_2a
    :goto_f
    const-string p0, "\u8bf7\u5148\u5728\u8bbe\u7f6e\u4e2d\u914d\u7f6e AI \u63a5\u53e3\u5730\u5740\u548c\u6a21\u578b"

    invoke-static {v1, p0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 843
    :goto_10
    return-void

    .line 825
    :cond_2b
    :goto_11
    return-void

    .line 846
    :cond_2c
    invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p0, v2}, Lwork/doubao/gesture/runtime/AppLauncher;->launchUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 780
    :cond_2e
    :goto_13
    :try_start_7
    invoke-virtual {v0, v8}, Lcom/bytedance/android/doubaoime/ImeService;->requestHideSelf(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 782
    goto :goto_14

    .line 781
    :catchall_7
    move-exception p0

    .line 783
    :goto_14
    return-void

    .line 670
    :cond_2f
    :goto_15
    return-void
.end method

.method public static getActionByIndex(I)Ljava/lang/String;
    .locals 2

    .line 874
    sget-object v0, Lswipe/FunctionManager;->ACTION_MAP:[Ljava/lang/String;

    .line 875
    if-ltz p0, :cond_0

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const-string p0, "none"

    :goto_0
    return-object p0
.end method

.method public static getActionIndex(Ljava/lang/String;)I
    .locals 4

    .line 879
    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    const-string v0, "\u65e0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 882
    :cond_0
    sget-object v0, Lswipe/FunctionManager;->DISPLAY_NAMES:[Ljava/lang/String;

    .line 883
    move v2, v1

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    .line 884
    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 885
    return v2

    .line 883
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 888
    :cond_2
    sget-object v0, Lswipe/FunctionManager;->ACTION_MAP:[Ljava/lang/String;

    .line 889
    move v2, v1

    :goto_1
    array-length v3, v0

    if-ge v2, v3, :cond_4

    .line 890
    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 891
    return v2

    .line 889
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 894
    :cond_4
    return v1

    .line 880
    :cond_5
    :goto_2
    return v1
.end method

.method public static getDisplayName(I)Ljava/lang/String;
    .locals 2

    .line 898
    sget-object v0, Lswipe/FunctionManager;->DISPLAY_NAMES:[Ljava/lang/String;

    .line 899
    array-length v1, v0

    if-lt p0, v1, :cond_0

    const-string p0, "\u65e0"

    goto :goto_0

    :cond_0
    aget-object p0, v0, p0

    :goto_0
    return-object p0
.end method

.method public static handleAction(Ljava/lang/String;)V
    .locals 1

    .line 903
    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 904
    invoke-static {p0}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result p0

    .line 905
    if-ltz p0, :cond_0

    .line 906
    invoke-static {p0}, Lswipe/FunctionManager;->executeAction(I)V

    .line 909
    :cond_0
    return-void
.end method

.method public static isTranslateBoxVisible()Z
    .locals 2

    .line 993
    sget-object v0, Lcom/bytedance/android/doubaoime/ImeService;->P:Lcom/bytedance/android/input/keyboard/InputView;

    .line 994
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 995
    return v1

    .line 997
    :cond_0
    iget-object v0, v0, Lcom/bytedance/android/input/keyboard/InputView;->d:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 998
    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->s:Z

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static nativeSetTranslateBoxCursorSurroundText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1004
    invoke-static {p0, p1}, Lswipe/NativeManager;->setTranslateBoxCursorSurroundText(Ljava/lang/String;Ljava/lang/String;)V

    .line 1005
    return-void
.end method

.method private static pkgName(Lcom/bytedance/android/doubaoime/ImeService;)Ljava/lang/String;
    .locals 2

    .line 942
    const-string v0, "?"

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object p0

    .line 943
    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v0

    .line 944
    :catchall_0
    move-exception p0

    .line 945
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static preferAppClipboard(Lcom/bytedance/android/doubaoime/ImeService;)Z
    .locals 1

    .line 955
    const-string v0, "com.tencent.mm"

    invoke-static {p0}, Lswipe/FunctionManager;->pkgName(Lcom/bytedance/android/doubaoime/ImeService;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static readAllText(Landroid/view/inputmethod/InputConnection;)Ljava/lang/String;
    .locals 3

    .line 916
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {p0, v1, v0}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v1

    .line 917
    if-eqz v1, :cond_0

    iget-object v2, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 918
    iget-object v1, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 921
    :cond_0
    goto :goto_0

    .line 920
    :catchall_0
    move-exception v1

    .line 923
    :goto_0
    const v1, 0x7fffffff

    :try_start_1
    invoke-interface {p0, v1, v0}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v2

    .line 924
    invoke-interface {p0, v1, v0}, Landroid/view/inputmethod/InputConnection;->getTextAfterCursor(II)Ljava/lang/CharSequence;

    move-result-object p0

    .line 925
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 926
    if-eqz v2, :cond_1

    .line 927
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 929
    :cond_1
    if-eqz p0, :cond_2

    .line 930
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 932
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-eqz p0, :cond_3

    .line 933
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 936
    :cond_3
    goto :goto_1

    .line 935
    :catchall_1
    move-exception p0

    .line 937
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static swipeSettingsActivityClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 1025
    :try_start_0
    const-string v0, "swipe.SwipeSettingsActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1026
    :catchall_0
    move-exception v0

    .line 1027
    const/4 v0, 0x0

    return-object v0
.end method

.method public static OpenApp(I)V
    .locals 4

    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->pkgKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "none"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {p0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v3, v2}, Lwork/doubao/gesture/runtime/AppLauncher;->launch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
