.class public Lswipe/SwipeSettingsUI$AiProfileAddClick;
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
    name = "AiProfileAddClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 2475
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2476
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileAddClick;->ctx:Landroid/content/Context;

    .line 2477
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2481
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileAddClick;->ctx:Landroid/content/Context;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showAiProfileEditor(Landroid/content/Context;I)V

    .line 2482
    return-void
.end method
