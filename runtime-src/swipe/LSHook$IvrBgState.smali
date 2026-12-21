.class final Lswipe/LSHook$IvrBgState;
.super Ljava/lang/Object;
.source "LSHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/LSHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IvrBgState"
.end annotation


# instance fields
.field fieldNulled:Z

.field mode:I

.field videoPath:Ljava/lang/String;

.field view:Landroid/widget/ImageView;

.field wallpaper:Landroid/graphics/drawable/Drawable;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 6918
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6919
    const/4 v0, 0x0

    iput v0, p0, Lswipe/LSHook$IvrBgState;->mode:I

    return-void
.end method

.method synthetic constructor <init>(Lswipe/LSHook$1;)V
    .locals 0

    .line 6918
    invoke-direct {p0}, Lswipe/LSHook$IvrBgState;-><init>()V

    return-void
.end method
