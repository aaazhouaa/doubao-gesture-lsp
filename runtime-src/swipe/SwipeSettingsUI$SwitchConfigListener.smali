.class Lswipe/SwipeSettingsUI$SwitchConfigListener;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SwitchConfigListener"
.end annotation


# instance fields
.field private configKey:Ljava/lang/String;

.field private onEnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 372
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SwitchConfigListener;->configKey:Ljava/lang/String;

    .line 373
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 376
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SwitchConfigListener;->configKey:Ljava/lang/String;

    .line 377
    iput-object p2, p0, Lswipe/SwipeSettingsUI$SwitchConfigListener;->onEnable:Ljava/lang/Runnable;

    .line 378
    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 382
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SwitchConfigListener;->configKey:Ljava/lang/String;

    if-eqz p2, :cond_0

    const-string v0, "true"

    goto :goto_0

    :cond_0
    const-string v0, "none"

    :goto_0
    invoke-static {p1, v0}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    if-eqz p2, :cond_1

    iget-object p1, p0, Lswipe/SwipeSettingsUI$SwitchConfigListener;->onEnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 384
    iget-object p1, p0, Lswipe/SwipeSettingsUI$SwitchConfigListener;->onEnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 386
    :cond_1
    return-void
.end method
