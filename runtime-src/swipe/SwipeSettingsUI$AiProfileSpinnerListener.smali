.class public Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AiProfileSpinnerListener"
.end annotation


# instance fields
.field private keyEt:Landroid/widget/EditText;

.field private modelEt:Landroid/widget/EditText;

.field private ui:Lswipe/SwipeSettingsUI$AiSettingsClick;

.field private urlEt:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lswipe/SwipeSettingsUI$AiSettingsClick;)V
    .locals 0

    .line 2440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2441
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->urlEt:Landroid/widget/EditText;

    .line 2442
    iput-object p2, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->keyEt:Landroid/widget/EditText;

    .line 2443
    iput-object p3, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->modelEt:Landroid/widget/EditText;

    .line 2444
    iput-object p4, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->ui:Lswipe/SwipeSettingsUI$AiSettingsClick;

    .line 2445
    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 2449
    if-nez p3, :cond_0

    .line 2450
    return-void

    .line 2452
    :cond_0
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiProfilesGet()[Ljava/lang/String;

    move-result-object p1

    .line 2453
    const/4 p2, 0x1

    sub-int/2addr p3, p2

    .line 2454
    array-length p4, p1

    if-ge p3, p4, :cond_1

    .line 2455
    aget-object p1, p1, p3

    .line 2456
    iget-object p3, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->urlEt:Landroid/widget/EditText;

    invoke-static {p1, p2}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2457
    iget-object p2, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->keyEt:Landroid/widget/EditText;

    const/4 p3, 0x2

    invoke-static {p1, p3}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2458
    iget-object p2, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->modelEt:Landroid/widget/EditText;

    const/4 p3, 0x3

    invoke-static {p1, p3}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2459
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileSpinnerListener;->ui:Lswipe/SwipeSettingsUI$AiSettingsClick;

    .line 2460
    if-eqz p1, :cond_1

    .line 2461
    invoke-virtual {p1}, Lswipe/SwipeSettingsUI$AiSettingsClick;->refreshTestBody()Ljava/lang/String;

    .line 2464
    :cond_1
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0

    .line 2468
    return-void
.end method
