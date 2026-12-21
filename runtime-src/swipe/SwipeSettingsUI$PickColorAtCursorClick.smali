.class Lswipe/SwipeSettingsUI$PickColorAtCursorClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PickColorAtCursorClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .locals 0

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    iput-object p1, p0, Lswipe/SwipeSettingsUI$PickColorAtCursorClick;->context:Landroid/content/Context;

    .line 224
    iput-object p2, p0, Lswipe/SwipeSettingsUI$PickColorAtCursorClick;->editText:Landroid/widget/EditText;

    .line 225
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 229
    iget-object p1, p0, Lswipe/SwipeSettingsUI$PickColorAtCursorClick;->context:Landroid/content/Context;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$PickColorAtCursorClick;->editText:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->pickColorAtCursor(Landroid/content/Context;Landroid/widget/EditText;)V

    .line 230
    return-void
.end method
