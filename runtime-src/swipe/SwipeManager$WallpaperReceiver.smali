.class public Lswipe/SwipeManager$WallpaperReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SwipeManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WallpaperReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 56
    invoke-static {}, Lswipe/SwipeManager;->applySkinColorOverrides()V

    .line 57
    return-void
.end method
