.class Lswipe/SwipeSettingsUI$TextEditorRowClick;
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
    name = "TextEditorRowClick"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private key:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 2928
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2929
    iput-object p1, p0, Lswipe/SwipeSettingsUI$TextEditorRowClick;->context:Landroid/content/Context;

    .line 2930
    iput-object p2, p0, Lswipe/SwipeSettingsUI$TextEditorRowClick;->key:Ljava/lang/String;

    .line 2931
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2935
    iget-object p1, p0, Lswipe/SwipeSettingsUI$TextEditorRowClick;->context:Landroid/content/Context;

    iget-object v0, p0, Lswipe/SwipeSettingsUI$TextEditorRowClick;->key:Ljava/lang/String;

    invoke-static {p1, v0}, Lswipe/SwipeSettingsUI;->showTextEditorDialog(Landroid/content/Context;Ljava/lang/String;)V

    .line 2936
    return-void
.end method
