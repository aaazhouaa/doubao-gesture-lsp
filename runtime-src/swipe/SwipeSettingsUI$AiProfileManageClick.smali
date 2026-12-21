.class public Lswipe/SwipeSettingsUI$AiProfileManageClick;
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
    name = "AiProfileManageClick"
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 2489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2490
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileManageClick;->ctx:Landroid/content/Context;

    .line 2491
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2495
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AiProfileManageClick;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lswipe/SwipeSettingsUI;->showAiProfileManager(Landroid/content/Context;)V

    .line 2496
    return-void
.end method
