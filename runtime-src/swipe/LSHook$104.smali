.class public final synthetic Lswipe/LSHook$104;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lswipe/LSHook$PreDrawTick;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lswipe/LSHook;"
    method = "lambda$watchSearchVisibility$0"
    proto = "(Landroid/widget/RelativeLayout;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/widget/RelativeLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/RelativeLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lswipe/LSHook$104;->f$0:Landroid/widget/RelativeLayout;

    return-void
.end method


# virtual methods
.method public final onTick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lswipe/LSHook$104;->f$0:Landroid/widget/RelativeLayout;

    invoke-static {v0, p1}, Lswipe/LSHook;->lambda$watchSearchVisibility$0(Landroid/widget/RelativeLayout;Landroid/view/View;)V

    return-void
.end method
