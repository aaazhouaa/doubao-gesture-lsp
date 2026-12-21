.class public Lswipe/SwipeSettingsUI$FontUrlDownloadClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FontUrlDownloadClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .locals 0

    .line 1131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1132
    iput-object p1, p0, Lswipe/SwipeSettingsUI$FontUrlDownloadClick;->context:Landroid/content/Context;

    .line 1133
    iput-object p2, p0, Lswipe/SwipeSettingsUI$FontUrlDownloadClick;->editText:Landroid/widget/EditText;

    .line 1134
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 1137
    iget-object p1, p0, Lswipe/SwipeSettingsUI$FontUrlDownloadClick;->editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1138
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    .line 1142
    iget-object v0, p0, Lswipe/SwipeSettingsUI$FontUrlDownloadClick;->context:Landroid/content/Context;

    .line 1138
    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 1139
    const-string p1, "\u8bf7\u8f93\u5165\u5b57\u4f53URL"

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1140
    return-void

    .line 1142
    :cond_0
    nop

    .line 1143
    new-instance p2, Landroid/app/ProgressDialog;

    invoke-direct {p2, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 1144
    const-string v2, "\u6b63\u5728\u4e0b\u8f7d\u5b57\u4f53..."

    invoke-virtual {p2, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1145
    invoke-virtual {p2, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1146
    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    const/4 v2, -0x2

    const-string v3, "\u53d6\u6d88"

    invoke-virtual {p2, v2, v3, v1}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 1147
    invoke-virtual {p2}, Landroid/app/ProgressDialog;->show()V

    .line 1148
    invoke-virtual {p2, v2}, Landroid/app/ProgressDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lswipe/SwipeSettingsUI$CancelFontDownloadClick;

    invoke-static {v0, p1, p2}, Lswipe/SwipeManager;->downloadAndSaveFont(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;)Ljava/lang/Runnable;

    move-result-object p1

    check-cast p1, Lswipe/SwipeSettingsUI$DownloadFontTask;

    invoke-direct {v2, p1, p2}, Lswipe/SwipeSettingsUI$CancelFontDownloadClick;-><init>(Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1149
    return-void
.end method
