.class public Lswipe/SwipeSettingsUI$LogoResetClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LogoResetClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 411
    iput-object p1, p0, Lswipe/SwipeSettingsUI$LogoResetClick;->context:Landroid/content/Context;

    .line 412
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 416
    invoke-static {}, Lswipe/SwipeManager;->deleteLogoFile()V

    .line 417
    iget-object p1, p0, Lswipe/SwipeSettingsUI$LogoResetClick;->context:Landroid/content/Context;

    const-string p2, "\u5df2\u6062\u590d\u9ed8\u8ba4\uff0c\u91cd\u542f\u8f93\u5165\u6cd5\u751f\u6548"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 418
    return-void
.end method
