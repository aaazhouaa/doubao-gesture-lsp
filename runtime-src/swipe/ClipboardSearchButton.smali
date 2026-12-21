.class public final Lswipe/ClipboardSearchButton;
.super Ljava/lang/Object;
.source "ClipboardSearchButton.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final a:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;


# direct methods
.method public constructor <init>(Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lswipe/ClipboardSearchButton;->a:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 13
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 17
    iget-object p1, p0, Lswipe/ClipboardSearchButton;->a:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;->showClipboardSearch(Z)V

    .line 18
    return-void
.end method
