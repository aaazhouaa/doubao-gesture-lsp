.class public Lswipe/SwipeSettingsUI$WallpaperEditRowClick;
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
    name = "WallpaperEditRowClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 595
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 596
    iput-object p1, p0, Lswipe/SwipeSettingsUI$WallpaperEditRowClick;->context:Landroid/content/Context;

    .line 597
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 601
    iget-object p1, p0, Lswipe/SwipeSettingsUI$WallpaperEditRowClick;->context:Landroid/content/Context;

    invoke-static {p1}, Lswipe/SwipeSettingsUI;->showWallpaperEditorDialog(Landroid/content/Context;)V

    .line 602
    return-void
.end method
