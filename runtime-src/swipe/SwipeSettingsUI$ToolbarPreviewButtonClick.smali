.class public Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;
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
    name = "ToolbarPreviewButtonClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private idx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 1628
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1629
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;->ctx:Landroid/content/Context;

    .line 1630
    iput p2, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;->idx:I

    .line 1631
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1635
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;->ctx:Landroid/content/Context;

    iget v0, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonClick;->idx:I

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showToolbarButtonDialog(Landroid/content/Context;I)V

    .line 1636
    return-void
.end method
