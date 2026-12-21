.class public Lswipe/SwipeSettingsUI$AiTestClick;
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
    name = "AiTestClick"
.end annotation


# instance fields
.field private ui:Lswipe/SwipeSettingsUI$AiSettingsClick;


# direct methods
.method public constructor <init>(Lswipe/SwipeSettingsUI$AiSettingsClick;)V
    .locals 0

    .line 2796
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2797
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiTestClick;->ui:Lswipe/SwipeSettingsUI$AiSettingsClick;

    .line 2798
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2802
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiTestClick;->ui:Lswipe/SwipeSettingsUI$AiSettingsClick;

    .line 2803
    if-eqz p1, :cond_0

    .line 2804
    invoke-virtual {p1}, Lswipe/SwipeSettingsUI$AiSettingsClick;->startAiTest()V

    .line 2806
    :cond_0
    return-void
.end method
