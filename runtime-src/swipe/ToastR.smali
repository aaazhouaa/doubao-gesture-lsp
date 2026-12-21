.class public Lswipe/ToastR;
.super Ljava/lang/Object;
.source "ToastR.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public c:Landroid/content/Context;

.field public m:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 20
    iget-object v0, p0, Lswipe/ToastR;->c:Landroid/content/Context;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lswipe/ToastR;->m:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 23
    :cond_0
    iget-object v0, p0, Lswipe/ToastR;->c:Landroid/content/Context;

    iget-object v1, p0, Lswipe/ToastR;->m:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 24
    return-void

    .line 21
    :cond_1
    :goto_0
    return-void
.end method
