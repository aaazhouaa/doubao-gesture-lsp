.class public Lswipe/SwipeSettingsUI$SoundEditRowClick;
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
    name = "SoundEditRowClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private ordinal:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 872
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 873
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SoundEditRowClick;->context:Landroid/content/Context;

    .line 874
    iput p2, p0, Lswipe/SwipeSettingsUI$SoundEditRowClick;->ordinal:I

    .line 875
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 879
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SoundEditRowClick;->context:Landroid/content/Context;

    iget v0, p0, Lswipe/SwipeSettingsUI$SoundEditRowClick;->ordinal:I

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showSoundEditorDialog(Landroid/content/Context;I)V

    .line 880
    return-void
.end method
