.class Lswipe/LSHook$3;
.super Ljava/lang/Object;
.source "LSHook.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/LSHook;->attachVideoSync(Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/view/View;

.field final synthetic val$video:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 7267
    iput-object p1, p0, Lswipe/LSHook$3;->val$video:Landroid/view/View;

    iput-object p2, p0, Lswipe/LSHook$3;->val$anchor:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 7272
    iget-object p1, p0, Lswipe/LSHook$3;->val$video:Landroid/view/View;

    iget-object p2, p0, Lswipe/LSHook$3;->val$anchor:Landroid/view/View;

    invoke-static {p1, p2}, Lswipe/LSHook;->access$900(Landroid/view/View;Landroid/view/View;)V

    .line 7273
    return-void
.end method
