.class Lswipe/ClipboardSearchWatcher$1;
.super Ljava/lang/Object;
.source "ClipboardSearchWatcher.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lswipe/ClipboardSearchWatcher;->afterTextChanged(Landroid/text/Editable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lswipe/ClipboardSearchWatcher;


# direct methods
.method constructor <init>(Lswipe/ClipboardSearchWatcher;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lswipe/ClipboardSearchWatcher$1;->this$0:Lswipe/ClipboardSearchWatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 154
    iget-object p1, p0, Lswipe/ClipboardSearchWatcher$1;->this$0:Lswipe/ClipboardSearchWatcher;

    invoke-virtual {p1, p3}, Lswipe/ClipboardSearchWatcher;->onSearchItemClick(I)V

    .line 155
    return-void
.end method
