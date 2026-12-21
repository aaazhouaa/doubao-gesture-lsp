.class public Lswipe/SwipeSettingsUI$AiProfileSaveClick;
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
    name = "AiProfileSaveClick"
.end annotation


# instance fields
.field private index:I

.field private keyEt:Landroid/widget/EditText;

.field private modelEt:Landroid/widget/EditText;

.field private nameEt:Landroid/widget/EditText;

.field private urlEt:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;I)V
    .locals 0

    .line 2611
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2612
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->nameEt:Landroid/widget/EditText;

    .line 2613
    iput-object p2, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->urlEt:Landroid/widget/EditText;

    .line 2614
    iput-object p3, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->keyEt:Landroid/widget/EditText;

    .line 2615
    iput-object p4, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->modelEt:Landroid/widget/EditText;

    .line 2616
    iput p5, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->index:I

    .line 2617
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 2621
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->nameEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2622
    iget-object p2, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->urlEt:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2623
    iget-object v0, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->keyEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2624
    iget-object v1, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->modelEt:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 2625
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2626
    nop

    .line 2627
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2628
    nop

    .line 2629
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2630
    const-string p1, "\u672a\u547d\u540d"

    goto :goto_0

    .line 2629
    :cond_0
    move-object p1, p2

    goto :goto_0

    .line 2627
    :cond_1
    move-object p1, v1

    .line 2634
    :cond_2
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u0001"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2635
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiProfilesGet()[Ljava/lang/String;

    move-result-object v0

    .line 2636
    iget v1, p0, Lswipe/SwipeSettingsUI$AiProfileSaveClick;->index:I

    .line 2637
    if-ltz v1, :cond_4

    array-length v2, v0

    if-lt v1, v2, :cond_3

    goto :goto_1

    .line 2646
    :cond_3
    aput-object p2, v0, v1

    goto :goto_3

    .line 2638
    :cond_4
    :goto_1
    const/4 v1, 0x0

    move v2, v1

    :goto_2
    array-length v3, v0

    if-ge v2, v3, :cond_6

    .line 2639
    aget-object v3, v0, v2

    invoke-static {v3, v1}, Lswipe/SwipeSettingsUI;->aiProfileField(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2640
    aput-object p2, v0, v2

    .line 2638
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2643
    :cond_6
    array-length p1, v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, [Ljava/lang/String;

    .line 2644
    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    aput-object p2, v0, p1

    .line 2648
    :goto_3
    invoke-static {v0}, Lswipe/SwipeSettingsUI;->aiProfilesSave([Ljava/lang/String;)V

    .line 2649
    invoke-static {}, Lswipe/SwipeSettingsUI;->aiRefreshSpinner()V

    .line 2650
    return-void
.end method
