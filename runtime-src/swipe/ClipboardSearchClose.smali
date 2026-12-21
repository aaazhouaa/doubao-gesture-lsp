.class public final Lswipe/ClipboardSearchClose;
.super Ljava/lang/Object;
.source "ClipboardSearchClose.java"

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
    iput-object p1, p0, Lswipe/ClipboardSearchClose;->a:Lcom/bytedance/android/input/keyboard/areacontrol/InputViewRoot;

    .line 13
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 17
    invoke-static {}, Lswipe/ClipboardSearch;->close()V

    .line 18
    return-void
.end method
