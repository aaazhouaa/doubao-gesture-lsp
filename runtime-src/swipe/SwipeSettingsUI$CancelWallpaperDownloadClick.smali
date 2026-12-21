.class public Lswipe/SwipeSettingsUI$CancelWallpaperDownloadClick;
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
    name = "CancelWallpaperDownloadClick"
.end annotation


# instance fields
.field private dialog:Landroid/app/ProgressDialog;

.field private task:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 730
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 731
    iput-object p1, p0, Lswipe/SwipeSettingsUI$CancelWallpaperDownloadClick;->task:Ljava/lang/Runnable;

    .line 732
    iput-object p2, p0, Lswipe/SwipeSettingsUI$CancelWallpaperDownloadClick;->dialog:Landroid/app/ProgressDialog;

    .line 733
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 737
    iget-object p1, p0, Lswipe/SwipeSettingsUI$CancelWallpaperDownloadClick;->task:Ljava/lang/Runnable;

    check-cast p1, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lswipe/SwipeSettingsUI$DownloadWallpaperTask;->cancelled:Z

    .line 738
    iget-object p1, p0, Lswipe/SwipeSettingsUI$CancelWallpaperDownloadClick;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 739
    return-void
.end method
