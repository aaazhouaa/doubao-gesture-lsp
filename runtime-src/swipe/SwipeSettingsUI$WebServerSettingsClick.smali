.class public Lswipe/SwipeSettingsUI$WebServerSettingsClick;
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
    name = "WebServerSettingsClick"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 3320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3321
    iput-object p1, p0, Lswipe/SwipeSettingsUI$WebServerSettingsClick;->context:Landroid/content/Context;

    .line 3322
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 3326
    iget-object p1, p0, Lswipe/SwipeSettingsUI$WebServerSettingsClick;->context:Landroid/content/Context;

    invoke-static {p1}, Lswipe/SwipeSettingsUI;->showWebServerDialog(Landroid/content/Context;)V

    .line 3327
    return-void
.end method
