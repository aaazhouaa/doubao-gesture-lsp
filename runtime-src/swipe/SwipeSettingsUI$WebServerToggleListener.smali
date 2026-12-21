.class public Lswipe/SwipeSettingsUI$WebServerToggleListener;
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
    name = "WebServerToggleListener"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final status:Landroid/widget/EditText;

.field private final sw:Lcom/google/android/material/switchmaterial/SwitchMaterial;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/google/android/material/switchmaterial/SwitchMaterial;Landroid/widget/EditText;)V
    .locals 0

    .line 3336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3337
    iput-object p1, p0, Lswipe/SwipeSettingsUI$WebServerToggleListener;->context:Landroid/content/Context;

    .line 3338
    iput-object p2, p0, Lswipe/SwipeSettingsUI$WebServerToggleListener;->sw:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 3339
    iput-object p3, p0, Lswipe/SwipeSettingsUI$WebServerToggleListener;->status:Landroid/widget/EditText;

    .line 3340
    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 3344
    if-eqz p2, :cond_1

    .line 3345
    iget-object p2, p0, Lswipe/SwipeSettingsUI$WebServerToggleListener;->context:Landroid/content/Context;

    invoke-static {p2}, Lswipe/WebServer;->start(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 3346
    if-nez p2, :cond_0

    .line 3347
    iget-object p2, p0, Lswipe/SwipeSettingsUI$WebServerToggleListener;->context:Landroid/content/Context;

    const-string v0, "\u542f\u52a8\u5931\u8d25\uff1a\u6ca1\u6709\u53ef\u7528\u7aef\u53e3"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 3349
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3350
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 3351
    invoke-virtual {p1, p0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3352
    iget-object p1, p0, Lswipe/SwipeSettingsUI$WebServerToggleListener;->status:Landroid/widget/EditText;

    invoke-static {}, Lswipe/SwipeSettingsUI;->access$100()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3353
    return-void

    .line 3355
    :cond_0
    goto :goto_0

    .line 3356
    :cond_1
    invoke-static {}, Lswipe/WebServer;->stop()V

    .line 3358
    :goto_0
    iget-object p1, p0, Lswipe/SwipeSettingsUI$WebServerToggleListener;->status:Landroid/widget/EditText;

    invoke-static {}, Lswipe/SwipeSettingsUI;->access$100()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3359
    return-void
.end method
