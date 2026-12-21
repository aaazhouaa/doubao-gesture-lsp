.class Lswipe/LSHook$PreDrawAttachment$1;
.super Ljava/lang/Object;
.source "LSHook.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/LSHook$PreDrawAttachment;->attach()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lswipe/LSHook$PreDrawAttachment;


# direct methods
.method constructor <init>(Lswipe/LSHook$PreDrawAttachment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3513
    iput-object p1, p0, Lswipe/LSHook$PreDrawAttachment$1;->this$0:Lswipe/LSHook$PreDrawAttachment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 2

    .line 3517
    :try_start_0
    iget-object v0, p0, Lswipe/LSHook$PreDrawAttachment$1;->this$0:Lswipe/LSHook$PreDrawAttachment;

    invoke-static {v0}, Lswipe/LSHook$PreDrawAttachment;->access$200(Lswipe/LSHook$PreDrawAttachment;)Lswipe/LSHook$PreDrawTick;

    move-result-object v0

    iget-object v1, p0, Lswipe/LSHook$PreDrawAttachment$1;->this$0:Lswipe/LSHook$PreDrawAttachment;

    invoke-static {v1}, Lswipe/LSHook$PreDrawAttachment;->access$100(Lswipe/LSHook$PreDrawAttachment;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Lswipe/LSHook$PreDrawTick;->onTick(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3520
    goto :goto_0

    .line 3518
    :catchall_0
    move-exception v0

    .line 3521
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
