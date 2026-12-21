.class public Lswipe/SwipeSettingsUI$AiEffortListener;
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
    name = "AiEffortListener"
.end annotation


# instance fields
.field private ui:Lswipe/SwipeSettingsUI$AiSettingsClick;


# direct methods
.method public constructor <init>(Lswipe/SwipeSettingsUI$AiSettingsClick;)V
    .locals 0

    .line 2813
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2814
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiEffortListener;->ui:Lswipe/SwipeSettingsUI$AiSettingsClick;

    .line 2815
    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 2819
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiEffortListener;->ui:Lswipe/SwipeSettingsUI$AiSettingsClick;

    .line 2820
    if-eqz p1, :cond_0

    .line 2821
    invoke-virtual {p1}, Lswipe/SwipeSettingsUI$AiSettingsClick;->refreshTestBody()Ljava/lang/String;

    .line 2823
    :cond_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0

    .line 2827
    return-void
.end method
