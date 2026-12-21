.class public Lswipe/SwipeSettingsUI$LogoEditClick;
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
    name = "LogoEditClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    iput-object p1, p0, Lswipe/SwipeSettingsUI$LogoEditClick;->context:Landroid/content/Context;

    .line 239
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 243
    iget-object p1, p0, Lswipe/SwipeSettingsUI$LogoEditClick;->context:Landroid/content/Context;

    invoke-static {p1}, Lswipe/SwipeSettingsUI;->showLogoEditorDialog(Landroid/content/Context;)V

    .line 244
    return-void
.end method
