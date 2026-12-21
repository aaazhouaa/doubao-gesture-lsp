.class public Lswipe/SwipeSettingsUI$SafLaunchClick;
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
    name = "SafLaunchClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private kind:Ljava/lang/String;

.field private statusView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 1599
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1600
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SafLaunchClick;->context:Landroid/content/Context;

    .line 1601
    iput-object p2, p0, Lswipe/SwipeSettingsUI$SafLaunchClick;->kind:Ljava/lang/String;

    .line 1602
    iput-object p3, p0, Lswipe/SwipeSettingsUI$SafLaunchClick;->statusView:Landroid/widget/TextView;

    .line 1603
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1607
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SafLaunchClick;->context:Landroid/content/Context;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$SafLaunchClick;->kind:Ljava/lang/String;

    iget-object v1, p0, Lswipe/SwipeSettingsUI$SafLaunchClick;->statusView:Landroid/widget/TextView;

    invoke-static {p1, v0, v1}, Lswipe/SwipeSettingsUI$SafHelper;->launch(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 1608
    return-void
.end method
