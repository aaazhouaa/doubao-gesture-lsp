.class public Lswipe/WallpaperVideoView;
.super Landroid/view/TextureView;
.source "WallpaperVideoView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# static fields
.field private static final LAST_POS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private path:Ljava/lang/String;

.field private player:Landroid/media/MediaPlayer;

.field private posKey:Ljava/lang/String;

.field private prepared:Z

.field private surface:Landroid/view/Surface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lswipe/WallpaperVideoView;->LAST_POS:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-virtual {p0, p0}, Lswipe/WallpaperVideoView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 41
    return-void
.end method

.method private applyCenterCrop()V
    .locals 6

    .line 124
    iget-object v0, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 125
    if-nez v0, :cond_0

    .line 126
    return-void

    .line 128
    :cond_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    .line 129
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    .line 130
    invoke-virtual {p0}, Lswipe/WallpaperVideoView;->getWidth()I

    move-result v2

    .line 131
    invoke-virtual {p0}, Lswipe/WallpaperVideoView;->getHeight()I

    move-result v3

    .line 132
    if-lez v1, :cond_2

    if-lez v0, :cond_2

    if-lez v2, :cond_2

    if-gtz v3, :cond_1

    goto :goto_0

    .line 135
    :cond_1
    int-to-float v2, v2

    int-to-float v1, v1

    div-float v1, v2, v1

    .line 136
    int-to-float v3, v3

    int-to-float v0, v0

    div-float v0, v3, v0

    .line 137
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 138
    div-float v1, v4, v1

    .line 139
    div-float/2addr v4, v0

    .line 140
    mul-float v0, v2, v1

    sub-float/2addr v2, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v2, v0

    .line 141
    mul-float v5, v3, v4

    sub-float/2addr v3, v5

    mul-float/2addr v3, v0

    .line 142
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 143
    invoke-virtual {v0, v1, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 144
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 145
    invoke-virtual {p0, v0}, Lswipe/WallpaperVideoView;->setTransform(Landroid/graphics/Matrix;)V

    .line 146
    return-void

    .line 133
    :cond_2
    :goto_0
    return-void
.end method

.method private static computePosKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 70
    const-string v0, ":"

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 72
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 75
    :cond_0
    goto :goto_0

    .line 74
    :catchall_0
    move-exception v0

    .line 76
    :goto_0
    return-object p0
.end method

.method private pause()V
    .locals 2

    .line 227
    iget-object v0, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 228
    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lswipe/WallpaperVideoView;->prepared:Z

    if-nez v1, :cond_0

    goto :goto_1

    .line 232
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 233
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 236
    :cond_1
    goto :goto_0

    .line 235
    :catchall_0
    move-exception v0

    .line 237
    :goto_0
    return-void

    .line 229
    :cond_2
    :goto_1
    return-void
.end method

.method private resume()V
    .locals 2

    .line 214
    iget-object v0, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 215
    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lswipe/WallpaperVideoView;->prepared:Z

    if-nez v1, :cond_0

    goto :goto_1

    .line 219
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_1

    .line 220
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 223
    :cond_1
    goto :goto_0

    .line 222
    :catchall_0
    move-exception v0

    .line 224
    :goto_0
    return-void

    .line 216
    :cond_2
    :goto_1
    return-void
.end method

.method private start(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    .line 242
    iget-object v0, p0, Lswipe/WallpaperVideoView;->path:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 243
    return-void

    .line 245
    :cond_0
    invoke-virtual {p0}, Lswipe/WallpaperVideoView;->release()V

    .line 247
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 248
    iget-object v1, p0, Lswipe/WallpaperVideoView;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 249
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 250
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 251
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 252
    const/4 p1, 0x0

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 253
    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 254
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 255
    iput-object v0, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 256
    iput-object v1, p0, Lswipe/WallpaperVideoView;->surface:Landroid/view/Surface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 259
    goto :goto_0

    .line 257
    :catchall_0
    move-exception p1

    .line 258
    invoke-virtual {p0}, Lswipe/WallpaperVideoView;->release()V

    .line 260
    :goto_0
    return-void
.end method


# virtual methods
.method public ensurePlaying()V
    .locals 2

    .line 101
    iget-object v0, p0, Lswipe/WallpaperVideoView;->path:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 102
    return-void

    .line 104
    :cond_0
    invoke-virtual {p0}, Lswipe/WallpaperVideoView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 105
    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lswipe/WallpaperVideoView;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 108
    :cond_1
    iget-object v1, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 109
    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lswipe/WallpaperVideoView;->prepared:Z

    if-nez v1, :cond_2

    goto :goto_0

    .line 113
    :cond_2
    invoke-direct {p0}, Lswipe/WallpaperVideoView;->resume()V

    .line 114
    return-void

    .line 110
    :cond_3
    :goto_0
    invoke-direct {p0, v0}, Lswipe/WallpaperVideoView;->start(Landroid/graphics/SurfaceTexture;)V

    .line 111
    return-void

    .line 106
    :cond_4
    :goto_1
    return-void
.end method

.method public getVideoPath()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lswipe/WallpaperVideoView;->path:Ljava/lang/String;

    return-object v0
.end method

.method public isPlayingNow()Z
    .locals 3

    .line 81
    iget-object v0, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 82
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lswipe/WallpaperVideoView;->prepared:Z

    if-nez v2, :cond_0

    goto :goto_0

    .line 86
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 87
    :catchall_0
    move-exception v0

    .line 88
    return v1

    .line 83
    :cond_1
    :goto_0
    return v1
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 2

    .line 182
    iget-object v0, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    if-eq p1, v0, :cond_0

    .line 183
    return-void

    .line 185
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lswipe/WallpaperVideoView;->prepared:Z

    .line 186
    invoke-direct {p0}, Lswipe/WallpaperVideoView;->applyCenterCrop()V

    .line 189
    :try_start_0
    iget-object v0, p0, Lswipe/WallpaperVideoView;->posKey:Ljava/lang/String;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    sget-object v0, Lswipe/WallpaperVideoView;->LAST_POS:Ljava/util/HashMap;

    iget-object v1, p0, Lswipe/WallpaperVideoView;->posKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 190
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_2

    .line 191
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    :cond_2
    goto :goto_1

    .line 193
    :catchall_0
    move-exception v0

    .line 196
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 198
    goto :goto_2

    .line 197
    :catchall_1
    move-exception p1

    .line 199
    :goto_2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 152
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/TextureView;->onSizeChanged(IIII)V

    .line 153
    invoke-direct {p0}, Lswipe/WallpaperVideoView;->applyCenterCrop()V

    .line 154
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 160
    invoke-direct {p0, p1}, Lswipe/WallpaperVideoView;->start(Landroid/graphics/SurfaceTexture;)V

    .line 161
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 170
    invoke-virtual {p0}, Lswipe/WallpaperVideoView;->release()V

    .line 171
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 165
    invoke-direct {p0}, Lswipe/WallpaperVideoView;->applyCenterCrop()V

    .line 166
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 176
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 205
    invoke-super {p0, p1}, Landroid/view/TextureView;->onWindowVisibilityChanged(I)V

    .line 206
    if-nez p1, :cond_0

    .line 207
    invoke-direct {p0}, Lswipe/WallpaperVideoView;->resume()V

    goto :goto_0

    .line 209
    :cond_0
    invoke-direct {p0}, Lswipe/WallpaperVideoView;->pause()V

    .line 211
    :goto_0
    return-void
.end method

.method public release()V
    .locals 4

    .line 264
    iget-object v0, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 266
    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lswipe/WallpaperVideoView;->prepared:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lswipe/WallpaperVideoView;->posKey:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 268
    :try_start_0
    sget-object v1, Lswipe/WallpaperVideoView;->LAST_POS:Ljava/util/HashMap;

    iget-object v2, p0, Lswipe/WallpaperVideoView;->posKey:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    goto :goto_0

    .line 269
    :catchall_0
    move-exception v1

    .line 272
    :cond_0
    :goto_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lswipe/WallpaperVideoView;->prepared:Z

    .line 273
    const/4 v1, 0x0

    iput-object v1, p0, Lswipe/WallpaperVideoView;->player:Landroid/media/MediaPlayer;

    .line 274
    if-eqz v0, :cond_1

    .line 276
    :try_start_1
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 278
    goto :goto_1

    .line 277
    :catchall_1
    move-exception v2

    .line 280
    :goto_1
    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 282
    goto :goto_2

    .line 281
    :catchall_2
    move-exception v2

    .line 284
    :goto_2
    :try_start_3
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 286
    goto :goto_3

    .line 285
    :catchall_3
    move-exception v2

    .line 288
    :goto_3
    :try_start_4
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 290
    goto :goto_4

    .line 289
    :catchall_4
    move-exception v0

    .line 292
    :cond_1
    :goto_4
    iget-object v0, p0, Lswipe/WallpaperVideoView;->surface:Landroid/view/Surface;

    .line 293
    iput-object v1, p0, Lswipe/WallpaperVideoView;->surface:Landroid/view/Surface;

    .line 294
    if-eqz v0, :cond_2

    .line 296
    :try_start_5
    invoke-virtual {v0}, Landroid/view/Surface;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 298
    goto :goto_5

    .line 297
    :catchall_5
    move-exception v0

    .line 300
    :cond_2
    :goto_5
    return-void
.end method

.method public sameSource(Ljava/lang/String;)Z
    .locals 1

    .line 61
    if-eqz p1, :cond_1

    iget-object v0, p0, Lswipe/WallpaperVideoView;->path:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lswipe/WallpaperVideoView;->path:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    invoke-static {p1}, Lswipe/WallpaperVideoView;->computePosKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lswipe/WallpaperVideoView;->posKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 62
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public setVideoPath(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lswipe/WallpaperVideoView;->path:Ljava/lang/String;

    .line 50
    invoke-static {p1}, Lswipe/WallpaperVideoView;->computePosKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lswipe/WallpaperVideoView;->posKey:Ljava/lang/String;

    .line 51
    return-void
.end method
