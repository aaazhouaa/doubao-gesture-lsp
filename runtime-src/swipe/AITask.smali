.class public Lswipe/AITask;
.super Ljava/lang/Object;
.source "AITask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public apiKey:Ljava/lang/String;

.field public apiUrl:Ljava/lang/String;

.field public ctx:Landroid/content/Context;

.field public hadSel:Z

.field public ic:Landroid/view/inputmethod/InputConnection;

.field public mode:I

.field public model:Ljava/lang/String;

.field public prompt:Ljava/lang/String;

.field public result:Ljava/lang/String;

.field public selEnd:I

.field public selStart:I

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static escapeJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 38
    if-nez p0, :cond_0

    .line 39
    const-string p0, ""

    return-object p0

    .line 41
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 42
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 43
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_7

    .line 44
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 45
    const/16 v4, 0x22

    if-ne v3, v4, :cond_1

    .line 46
    const-string v3, "\\\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 47
    :cond_1
    const/16 v4, 0x5c

    if-ne v3, v4, :cond_2

    .line 48
    const-string v3, "\\\\"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 49
    :cond_2
    const/16 v4, 0xa

    if-ne v3, v4, :cond_3

    .line 50
    const-string v3, "\\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 51
    :cond_3
    const/16 v4, 0xd

    if-ne v3, v4, :cond_4

    .line 52
    const-string v3, "\\r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 53
    :cond_4
    const/16 v4, 0x9

    if-ne v3, v4, :cond_5

    .line 54
    const-string v3, "\\t"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 55
    :cond_5
    const/16 v4, 0x20

    if-lt v3, v4, :cond_6

    .line 56
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 43
    :cond_6
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 59
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static launchVoicePolish(Ljava/lang/String;)Z
    .locals 8

    .line 64
    const-string v0, "ai_voice_polish"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 65
    return v2

    .line 67
    :cond_0
    const-string v0, "ai_voice_prompt"

    invoke-static {v0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 68
    const-string v3, "none"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_3

    .line 71
    :cond_1
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v4

    .line 72
    if-nez v4, :cond_2

    .line 73
    return v2

    .line 75
    :cond_2
    invoke-virtual {v4}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v5

    .line 76
    if-nez v5, :cond_3

    .line 77
    return v2

    .line 79
    :cond_3
    invoke-virtual {v4}, Lcom/bytedance/android/doubaoime/ImeService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 80
    if-nez v4, :cond_4

    .line 81
    return v2

    .line 83
    :cond_4
    new-instance v6, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v6}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v5, v6, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v5

    .line 84
    if-nez v5, :cond_5

    .line 85
    return v2

    .line 87
    :cond_5
    new-instance v6, Lswipe/AITask;

    invoke-direct {v6}, Lswipe/AITask;-><init>()V

    .line 88
    iput-object v0, v6, Lswipe/AITask;->prompt:Ljava/lang/String;

    .line 89
    iput-object p0, v6, Lswipe/AITask;->text:Ljava/lang/String;

    .line 90
    iget-object v0, v5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 91
    const/4 v5, 0x1

    if-eqz v0, :cond_8

    .line 92
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 94
    iput-boolean v5, v6, Lswipe/AITask;->hadSel:Z

    .line 95
    iput v2, v6, Lswipe/AITask;->selStart:I

    .line 96
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    iput p0, v6, Lswipe/AITask;->selEnd:I

    goto :goto_0

    .line 98
    :cond_6
    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 99
    if-ltz v0, :cond_7

    .line 100
    iput-boolean v5, v6, Lswipe/AITask;->hadSel:Z

    .line 101
    iput v0, v6, Lswipe/AITask;->selStart:I

    .line 102
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr v0, p0

    iput v0, v6, Lswipe/AITask;->selEnd:I

    goto :goto_0

    .line 104
    :cond_7
    iput-boolean v2, v6, Lswipe/AITask;->hadSel:Z

    .line 107
    :goto_0
    goto :goto_1

    .line 108
    :cond_8
    iput-boolean v2, v6, Lswipe/AITask;->hadSel:Z

    .line 110
    :goto_1
    const-string p0, "ai_api_url"

    const-string v0, "https://index-translate.bilibili.com/v1"

    invoke-static {p0, v0}, Lswipe/SwipeManager;->getConfigValueOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v6, Lswipe/AITask;->apiUrl:Ljava/lang/String;

    .line 111
    const-string p0, "ai_api_key"

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v6, Lswipe/AITask;->apiKey:Ljava/lang/String;

    .line 112
    const-string p0, "ai_model"

    const-string v0, "Index-Translate-35B-A3B"

    invoke-static {p0, v0}, Lswipe/SwipeManager;->getConfigValueOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v6, Lswipe/AITask;->model:Ljava/lang/String;

    .line 113
    iget-object p0, v6, Lswipe/AITask;->apiUrl:Ljava/lang/String;

    .line 114
    iget-object v0, v6, Lswipe/AITask;->model:Ljava/lang/String;

    .line 115
    if-eqz p0, :cond_b

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_b

    if-eqz v0, :cond_b

    .line 116
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_2

    .line 123
    :cond_9
    const-string p0, "ai_clip_backup"

    invoke-static {p0}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 124
    const-string p0, "clipboard"

    invoke-virtual {v4, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ClipboardManager;

    iget-object v0, v6, Lswipe/AITask;->text:Ljava/lang/String;

    .line 125
    const-string v1, "text"

    invoke-static {v1, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 127
    :cond_a
    invoke-static {v4}, Lswipe/AiBusy;->show(Landroid/content/Context;)V

    .line 128
    new-instance p0, Ljava/lang/Thread;

    invoke-direct {p0, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 129
    return v5

    .line 117
    :cond_b
    :goto_2
    new-instance p0, Lswipe/ToastR;

    invoke-direct {p0}, Lswipe/ToastR;-><init>()V

    .line 118
    iput-object v4, p0, Lswipe/ToastR;->c:Landroid/content/Context;

    .line 119
    const-string v0, "\u8bf7\u5148\u5728\u8bbe\u7f6e\u4e2d\u914d\u7f6e AI \u63a5\u53e3\u5730\u5740\u548c\u6a21\u578b"

    iput-object v0, p0, Lswipe/ToastR;->m:Ljava/lang/String;

    .line 120
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 121
    return v2

    .line 69
    :cond_c
    :goto_3
    return v2
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 134
    const-string v0, "/chat/completions"

    iget v1, p0, Lswipe/AITask;->mode:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 135
    invoke-static {}, Lswipe/AiBusy;->hide()V

    .line 136
    iget-object v0, p0, Lswipe/AITask;->ctx:Landroid/content/Context;

    .line 137
    iget-object v1, p0, Lswipe/AITask;->result:Ljava/lang/String;

    .line 138
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 139
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 141
    :cond_0
    return-void

    .line 143
    :cond_1
    iget v1, p0, Lswipe/AITask;->mode:I

    const/4 v4, 0x0

    if-ne v1, v2, :cond_8

    .line 144
    invoke-static {}, Lswipe/AiBusy;->hide()V

    .line 146
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/android/doubaoime/KeyboardJni;->getService()Lcom/bytedance/android/doubaoime/ImeService;

    move-result-object v1

    .line 147
    if-nez v1, :cond_2

    .line 148
    return-void

    .line 150
    :cond_2
    invoke-virtual {v1}, Lcom/bytedance/android/doubaoime/ImeService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 151
    if-nez v1, :cond_3

    .line 152
    return-void

    .line 154
    :cond_3
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 155
    iput-object v1, p0, Lswipe/AITask;->ic:Landroid/view/inputmethod/InputConnection;

    .line 156
    iget-boolean v3, p0, Lswipe/AITask;->hadSel:Z

    if-eqz v3, :cond_4

    .line 157
    iget v3, p0, Lswipe/AITask;->selStart:I

    iget v4, p0, Lswipe/AITask;->selEnd:I

    invoke-interface {v1, v3, v4}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    goto :goto_0

    .line 159
    :cond_4
    new-instance v3, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v3}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v1, v3, v4}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v3

    .line 160
    if-eqz v3, :cond_6

    iget-object v5, v3, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-nez v5, :cond_5

    goto :goto_1

    .line 165
    :cond_5
    iget-object v3, v3, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-interface {v1, v4, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 167
    :goto_0
    iget-object v3, p0, Lswipe/AITask;->result:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 168
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 169
    iput-object v0, p0, Lswipe/AITask;->ic:Landroid/view/inputmethod/InputConnection;

    .line 176
    goto :goto_2

    .line 161
    :cond_6
    :goto_1
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 162
    iput-object v0, p0, Lswipe/AITask;->ic:Landroid/view/inputmethod/InputConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    return-void

    .line 170
    :catchall_0
    move-exception v1

    .line 171
    iget-object v1, p0, Lswipe/AITask;->ic:Landroid/view/inputmethod/InputConnection;

    .line 172
    if-eqz v1, :cond_7

    .line 173
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 174
    iput-object v0, p0, Lswipe/AITask;->ic:Landroid/view/inputmethod/InputConnection;

    .line 177
    :cond_7
    :goto_2
    return-void

    .line 181
    :cond_8
    :try_start_1
    iget-object v1, p0, Lswipe/AITask;->apiUrl:Ljava/lang/String;

    .line 183
    :goto_3
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    .line 184
    if-gtz v5, :cond_9

    .line 185
    goto :goto_4

    .line 187
    :cond_9
    add-int/lit8 v5, v5, -0x1

    .line 188
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x2f

    if-eq v6, v7, :cond_11

    .line 189
    nop

    .line 193
    :goto_4
    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a

    .line 194
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 196
    :cond_a
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 197
    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 198
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 199
    const-string v1, "POST"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 200
    const-string v1, "Content-Type"

    const-string v5, "application/json; charset=utf-8"

    invoke-virtual {v0, v1, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget-object v1, p0, Lswipe/AITask;->apiKey:Ljava/lang/String;

    .line 202
    if-eqz v1, :cond_b

    const-string v5, "none"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b

    .line 203
    const-string v5, "Authorization"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Bearer "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 206
    const-string v5, "{\"model\":\""

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lswipe/AITask;->model:Ljava/lang/String;

    invoke-static {v6}, Lswipe/AITask;->escapeJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    const-string v5, "\",\"messages\":[{\"role\":\"system\",\"content\":\""

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    iget-object v5, p0, Lswipe/AITask;->prompt:Ljava/lang/String;

    invoke-static {v5}, Lswipe/AITask;->escapeJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    const-string v5, "\"},{\"role\":\"user\",\"content\":\""

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    iget-object v5, p0, Lswipe/AITask;->text:Ljava/lang/String;

    invoke-static {v5}, Lswipe/AITask;->escapeJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    const-string v5, "\"}]"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    invoke-static {}, Lswipe/SwipeManager;->aiEffortValue()Ljava/lang/String;

    move-result-object v5

    .line 213
    if-eqz v5, :cond_c

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c

    .line 214
    const-string v6, ",\"reasoning_effort\":\""

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v5}, Lswipe/AITask;->escapeJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    :cond_c
    const-string v5, "}"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 218
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 219
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    .line 220
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/io/OutputStream;->write([B)V

    .line 221
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 222
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 223
    const/16 v5, 0xc8

    if-eq v1, v5, :cond_d

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AI \u8bf7\u6c42\u5931\u8d25: HTTP "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lswipe/AITask;->result:Ljava/lang/String;

    .line 225
    iput v3, p0, Lswipe/AITask;->mode:I

    goto :goto_7

    .line 227
    :cond_d
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 228
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 229
    const/16 v5, 0x2000

    new-array v5, v5, [B

    .line 231
    :goto_5
    invoke-virtual {v0, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .line 232
    if-gtz v6, :cond_10

    .line 233
    nop

    .line 237
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 238
    new-instance v0, Lorg/json/JSONObject;

    const-string v5, "UTF-8"

    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "choices"

    .line 239
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "message"

    .line 240
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "content"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 241
    const-string v1, "AI \u8fd4\u56de\u4e3a\u7a7a"

    if-eqz v0, :cond_f

    .line 242
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 243
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_e

    .line 244
    iput-object v0, p0, Lswipe/AITask;->result:Ljava/lang/String;

    .line 245
    iput v2, p0, Lswipe/AITask;->mode:I

    goto :goto_6

    .line 247
    :cond_e
    iput-object v1, p0, Lswipe/AITask;->result:Ljava/lang/String;

    .line 248
    iput v3, p0, Lswipe/AITask;->mode:I

    .line 250
    :goto_6
    goto :goto_7

    .line 251
    :cond_f
    iput-object v1, p0, Lswipe/AITask;->result:Ljava/lang/String;

    .line 252
    iput v3, p0, Lswipe/AITask;->mode:I

    .line 255
    :goto_7
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 264
    goto :goto_8

    .line 235
    :cond_10
    invoke-virtual {v1, v5, v4, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 236
    goto :goto_5

    .line 191
    :cond_11
    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 192
    goto/16 :goto_3

    .line 256
    :catchall_1
    move-exception v0

    .line 257
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 258
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 259
    :cond_12
    const-string v0, "\u7f51\u7edc\u8bf7\u6c42\u5f02\u5e38"

    .line 261
    :cond_13
    iput-object v0, p0, Lswipe/AITask;->result:Ljava/lang/String;

    .line 262
    iput v3, p0, Lswipe/AITask;->mode:I

    .line 263
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 265
    :goto_8
    return-void
.end method
