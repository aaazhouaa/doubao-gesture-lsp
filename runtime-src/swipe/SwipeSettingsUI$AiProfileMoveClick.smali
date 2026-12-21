.class public Lswipe/SwipeSettingsUI$AiProfileMoveClick;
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
    name = "AiProfileMoveClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private index:I

.field private isEdit:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 0

    .line 2540
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2541
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->ctx:Landroid/content/Context;

    .line 2542
    iput p2, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->index:I

    .line 2543
    iput-boolean p3, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->isEdit:Z

    .line 2544
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 2548
    iget-boolean p1, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->isEdit:Z

    if-eqz p1, :cond_1

    .line 2549
    sget-object p1, Lswipe/SwipeSettingsUI;->aiManagerDialog:Landroid/app/AlertDialog;

    .line 2550
    if-eqz p1, :cond_0

    .line 2551
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 2553
    :cond_0
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->ctx:Landroid/content/Context;

    iget v0, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->index:I

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showAiProfileEditor(Landroid/content/Context;I)V

    .line 2554
    return-void

    .line 2556
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2557
    const-string v0, "\u5220\u9664\u914d\u7f6e"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2558
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiProfilesGet()[Ljava/lang/String;

    move-result-object v0

    .line 2559
    iget v1, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->index:I

    .line 2560
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u786e\u5b9a\u5220\u9664\u914d\u7f6e\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, v0

    if-ge v1, v3, :cond_2

    aget-object v0, v0, v1

    invoke-static {v0}, Lswipe/SwipeSettingsUI;->aiProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, ""

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u300d\uff1f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2561
    new-instance v0, Lswipe/SwipeSettingsUI$AiProfileDeleteClick;

    iget-object v1, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->ctx:Landroid/content/Context;

    iget v2, p0, Lswipe/SwipeSettingsUI$AiProfileMoveClick;->index:I

    invoke-direct {v0, v1, v2}, Lswipe/SwipeSettingsUI$AiProfileDeleteClick;-><init>(Landroid/content/Context;I)V

    const-string v1, "\u5220\u9664"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2562
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2563
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2564
    return-void
.end method
