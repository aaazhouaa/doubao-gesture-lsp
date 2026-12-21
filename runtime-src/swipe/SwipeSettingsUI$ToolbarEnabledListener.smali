.class public Lswipe/SwipeSettingsUI$ToolbarEnabledListener;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ToolbarEnabledListener"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1612
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1615
    if-eqz p2, :cond_0

    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "none"

    :goto_0
    const-string p2, "toolbar_enabled"

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 1616
    sget-object p1, Lswipe/CustomToolbar;->inst:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 1617
    if-eqz p1, :cond_1

    .line 1618
    invoke-static {p1}, Lswipe/CustomToolbar;->rebuild(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V

    .line 1620
    :cond_1
    return-void
.end method
