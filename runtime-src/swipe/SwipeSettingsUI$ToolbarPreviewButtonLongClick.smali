.class public Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ToolbarPreviewButtonLongClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private idx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 1172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1173
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;->ctx:Landroid/content/Context;

    .line 1174
    iput p2, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;->idx:I

    .line 1175
    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 1179
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;->ctx:Landroid/content/Context;

    iget v0, p0, Lswipe/SwipeSettingsUI$ToolbarPreviewButtonLongClick;->idx:I

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showToolbarSortMenu(Landroid/content/Context;I)V

    .line 1180
    const/4 p1, 0x1

    return p1
.end method
