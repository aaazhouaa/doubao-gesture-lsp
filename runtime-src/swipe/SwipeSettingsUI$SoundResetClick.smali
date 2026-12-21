.class public Lswipe/SwipeSettingsUI$SoundResetClick;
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
    name = "SoundResetClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private ordinal:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 888
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 889
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SoundResetClick;->context:Landroid/content/Context;

    .line 890
    iput p2, p0, Lswipe/SwipeSettingsUI$SoundResetClick;->ordinal:I

    .line 891
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 895
    iget p1, p0, Lswipe/SwipeSettingsUI$SoundResetClick;->ordinal:I

    invoke-static {p1}, Lswipe/SwipeManager;->deleteSoundFile(I)V

    .line 896
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SoundResetClick;->context:Landroid/content/Context;

    invoke-static {p1}, Lswipe/ThemeManager;->loadCustomSounds(Landroid/content/Context;)V

    .line 897
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SoundResetClick;->context:Landroid/content/Context;

    const-string p2, "\u5df2\u6062\u590d\u9ed8\u8ba4\u97f3\u6548\uff0c\u7acb\u5373\u751f\u6548"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 898
    return-void
.end method
