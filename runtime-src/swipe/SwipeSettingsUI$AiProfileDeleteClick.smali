.class public Lswipe/SwipeSettingsUI$AiProfileDeleteClick;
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
    name = "AiProfileDeleteClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private index:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 2572
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2573
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileDeleteClick;->ctx:Landroid/content/Context;

    .line 2574
    iput p2, p0, Lswipe/SwipeSettingsUI$AiProfileDeleteClick;->index:I

    .line 2575
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 2579
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiProfilesGet()[Ljava/lang/String;

    move-result-object p1

    .line 2580
    iget p2, p0, Lswipe/SwipeSettingsUI$AiProfileDeleteClick;->index:I

    .line 2581
    array-length v0, p1

    .line 2582
    if-lt p2, v0, :cond_0

    .line 2583
    return-void

    .line 2585
    :cond_0
    add-int/lit8 v0, v0, -0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 2586
    nop

    .line 2587
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p1

    if-ge v1, v3, :cond_2

    .line 2588
    if-eq v1, p2, :cond_1

    .line 2589
    aget-object v3, p1, v1

    aput-object v3, v0, v2

    .line 2590
    add-int/lit8 v2, v2, 0x1

    .line 2587
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2593
    :cond_2
    invoke-static {v0}, Lswipe/SwipeSettingsUI;->aiProfilesSave([Ljava/lang/String;)V

    .line 2594
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiRefreshSpinner()V

    .line 2595
    sget-object p1, Lswipe/SwipeSettingsUI;->aiManagerDialog:Landroid/app/AlertDialog;

    .line 2596
    if-eqz p1, :cond_3

    .line 2597
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 2599
    :cond_3
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileDeleteClick;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lswipe/SwipeSettingsUI;->showAiProfileManager(Landroid/content/Context;)V

    .line 2600
    return-void
.end method
