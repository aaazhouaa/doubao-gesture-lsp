.class public Lswipe/SwipeSettingsUI$SettingSpinnerListener;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SettingSpinnerListener"
.end annotation


# instance fields
.field private configKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    iput-object p1, p0, Lswipe/SwipeSettingsUI$SettingSpinnerListener;->configKey:Ljava/lang/String;

    .line 139
    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 143
    check-cast p1, Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 144
    const-string p2, "\u65e0"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 145
    const-string p1, "none"

    goto :goto_0

    .line 147
    :cond_0
    invoke-static {p1}, Lswipe/FunctionManager;->getActionIndex(Ljava/lang/String;)I

    move-result p2

    .line 148
    if-ltz p2, :cond_1

    .line 149
    invoke-static {p2}, Lswipe/FunctionManager;->getActionByIndex(I)Ljava/lang/String;

    move-result-object p1

    .line 152
    :cond_1
    :goto_0
    iget-object p2, p0, Lswipe/SwipeSettingsUI$SettingSpinnerListener;->configKey:Ljava/lang/String;

    invoke-static {p2, p1}, Lswipe/SwipeManager;->saveSwipeConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0

    .line 157
    return-void
.end method
