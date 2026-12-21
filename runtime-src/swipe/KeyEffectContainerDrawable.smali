.class public Lswipe/KeyEffectContainerDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "KeyEffectContainerDrawable.java"


# instance fields
.field private final effects:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lswipe/KeyEffectDrawable;",
            ">;"
        }
    .end annotation
.end field

.field private final originalBackground:Landroid/graphics/drawable/Drawable;

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Landroid/view/View;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lswipe/KeyEffectContainerDrawable;->effects:Ljava/util/ArrayList;

    .line 19
    iput-object p1, p0, Lswipe/KeyEffectContainerDrawable;->originalBackground:Landroid/graphics/drawable/Drawable;

    .line 20
    iput-object p2, p0, Lswipe/KeyEffectContainerDrawable;->view:Landroid/view/View;

    .line 21
    return-void
.end method


# virtual methods
.method public addEffect(Lswipe/KeyEffectDrawable;)V
    .locals 1

    .line 24
    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->effects:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 37
    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->originalBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 38
    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->originalBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 40
    :cond_0
    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->effects:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 41
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 42
    iget-object v2, p0, Lswipe/KeyEffectContainerDrawable;->effects:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lswipe/KeyEffectDrawable;

    invoke-virtual {v2, p1}, Lswipe/KeyEffectDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 41
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 44
    :cond_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 48
    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 1

    .line 53
    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->originalBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->originalBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 56
    :cond_0
    return-void
.end method

.method public removeEffect(Lswipe/KeyEffectDrawable;)V
    .locals 1

    .line 29
    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->effects:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 30
    iget-object p1, p0, Lswipe/KeyEffectContainerDrawable;->effects:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 31
    iget-object p1, p0, Lswipe/KeyEffectContainerDrawable;->view:Landroid/view/View;

    iget-object v0, p0, Lswipe/KeyEffectContainerDrawable;->originalBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 33
    :cond_0
    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 60
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 64
    return-void
.end method
