.class Lswipe/SwipeSettingsUI$ColorBlockClick;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ColorBlockClick"
.end annotation


# instance fields
.field private final defaultColor:Ljava/lang/String;

.field private final key:Ljava/lang/String;

.field private final preview:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 974
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 975
    iput-object p1, p0, Lswipe/SwipeSettingsUI$ColorBlockClick;->key:Ljava/lang/String;

    .line 976
    iput-object p2, p0, Lswipe/SwipeSettingsUI$ColorBlockClick;->preview:Landroid/view/View;

    .line 977
    iput-object p3, p0, Lswipe/SwipeSettingsUI$ColorBlockClick;->defaultColor:Ljava/lang/String;

    .line 978
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 982
    iget-object p1, p0, Lswipe/SwipeSettingsUI$ColorBlockClick;->preview:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lswipe/SwipeSettingsUI$ColorBlockClick;->key:Ljava/lang/String;

    iget-object v1, p0, Lswipe/SwipeSettingsUI$ColorBlockClick;->preview:Landroid/view/View;

    iget-object v2, p0, Lswipe/SwipeSettingsUI$ColorBlockClick;->defaultColor:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lswipe/SwipeSettingsUI;->showColorPickerDialog(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 983
    return-void
.end method
