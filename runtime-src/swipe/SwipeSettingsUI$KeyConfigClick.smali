.class public Lswipe/SwipeSettingsUI$KeyConfigClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "KeyConfigClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private keyCode:I

.field private labelTextView:Landroid/widget/TextView;

.field private symbolTextView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;ILandroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 429
    iput-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->context:Landroid/content/Context;

    .line 430
    iput p2, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->keyCode:I

    .line 431
    iput-object p3, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->labelTextView:Landroid/widget/TextView;

    .line 432
    iput-object p4, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->symbolTextView:Landroid/widget/TextView;

    .line 433
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 437
    iget-object p1, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->context:Landroid/content/Context;

    .line 438
    iget v0, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->keyCode:I

    .line 439
    iget-object v1, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->labelTextView:Landroid/widget/TextView;

    .line 440
    iget-object v2, p0, Lswipe/SwipeSettingsUI$KeyConfigClick;->symbolTextView:Landroid/widget/TextView;

    sput-object v2, Lswipe/SwipeSettingsUI;->symbolTextView:Landroid/widget/TextView;

    .line 441
    invoke-static {p1, v0, v1}, Lswipe/SwipeSettingsUI;->showKeyConfigDialog(Landroid/content/Context;ILandroid/widget/TextView;)V

    .line 442
    return-void
.end method
