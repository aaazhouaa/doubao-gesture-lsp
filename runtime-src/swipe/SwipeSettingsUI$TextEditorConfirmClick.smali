.class Lswipe/SwipeSettingsUI$TextEditorConfirmClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TextEditorConfirmClick"
.end annotation


# instance fields
.field private editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    iput-object p1, p0, Lswipe/SwipeSettingsUI$TextEditorConfirmClick;->editText:Landroid/widget/EditText;

    .line 166
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 170
    iget-object p1, p0, Lswipe/SwipeSettingsUI$TextEditorConfirmClick;->editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lswipe/SwipeManager;->writeColorConf(Ljava/lang/String;)V

    .line 171
    invoke-static {}, Lswipe/SwipeManager;->applySkinColorOverrides()V

    .line 172
    return-void
.end method
