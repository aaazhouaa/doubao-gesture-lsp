package swipe;

import android.content.Context;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.view.Surface;
import android.view.TextureView;
import java.io.File;
import java.util.HashMap;

/* Decompiled from the original swipe.dex. */
public class WallpaperVideoView extends TextureView implements TextureView.SurfaceTextureListener, MediaPlayer.OnPreparedListener {
    private static final HashMap<String, Integer> LAST_POS = new HashMap<>();
    private String path;
    private MediaPlayer player;
    private String posKey;
    private boolean prepared;
    private Surface surface;

    public WallpaperVideoView(Context context) {
        super(context);
        setSurfaceTextureListener(this);
    }

    private void applyCenterCrop() {
        MediaPlayer mediaPlayer = this.player;
        if (mediaPlayer == null) {
            return;
        }
        int videoWidth = mediaPlayer.getVideoWidth();
        int videoHeight = mediaPlayer.getVideoHeight();
        int width = getWidth();
        int height = getHeight();
        if (videoWidth <= 0 || videoHeight <= 0 || width <= 0 || height <= 0) {
            return;
        }
        float f = width;
        float f2 = f / videoWidth;
        float f3 = height;
        float f4 = f3 / videoHeight;
        float fMax = Math.max(f2, f4);
        float f5 = fMax / f2;
        float f6 = fMax / f4;
        Matrix matrix = new Matrix();
        matrix.setScale(f5, f6);
        matrix.postTranslate((f - (f * f5)) * 0.5f, (f3 - (f3 * f6)) * 0.5f);
        setTransform(matrix);
    }

    private static String computePosKey(String str) {
        try {
            File file = new File(str);
            if (file.exists()) {
                return str + ":" + file.length() + ":" + file.lastModified();
            }
        } catch (Throwable th) {
        }
        return str;
    }

    private void pause() {
        MediaPlayer mediaPlayer = this.player;
        if (mediaPlayer == null || !this.prepared) {
            return;
        }
        try {
            if (mediaPlayer.isPlaying()) {
                mediaPlayer.pause();
            }
        } catch (Throwable th) {
        }
    }

    private void resume() {
        MediaPlayer mediaPlayer = this.player;
        if (mediaPlayer == null || !this.prepared) {
            return;
        }
        try {
            if (mediaPlayer.isPlaying()) {
                return;
            }
            mediaPlayer.start();
        } catch (Throwable th) {
        }
    }

    private void start(SurfaceTexture surfaceTexture) {
        if (this.path == null) {
            return;
        }
        release();
        try {
            MediaPlayer mediaPlayer = new MediaPlayer();
            mediaPlayer.setDataSource(this.path);
            Surface surface = new Surface(surfaceTexture);
            mediaPlayer.setSurface(surface);
            mediaPlayer.setLooping(true);
            mediaPlayer.setVolume(0.0f, 0.0f);
            mediaPlayer.setOnPreparedListener(this);
            mediaPlayer.prepareAsync();
            this.player = mediaPlayer;
            this.surface = surface;
        } catch (Throwable th) {
            release();
        }
    }

    public void ensurePlaying() {
        SurfaceTexture surfaceTexture;
        if (this.path == null || (surfaceTexture = getSurfaceTexture()) == null || !isAvailable()) {
            return;
        }
        if (this.player == null || !this.prepared) {
            start(surfaceTexture);
        } else {
            resume();
        }
    }

    public String getVideoPath() {
        return this.path;
    }

    public boolean isPlayingNow() {
        MediaPlayer mediaPlayer = this.player;
        if (mediaPlayer == null || !this.prepared) {
            return false;
        }
        try {
            return mediaPlayer.isPlaying();
        } catch (Throwable th) {
            return false;
        }
    }

    @Override // android.media.MediaPlayer.OnPreparedListener
    public void onPrepared(MediaPlayer mediaPlayer) {
        if (mediaPlayer != this.player) {
            return;
        }
        this.prepared = true;
        applyCenterCrop();
        try {
            Integer num = this.posKey == null ? null : LAST_POS.get(this.posKey);
            if (num != null && num.intValue() > 0) {
                mediaPlayer.seekTo(num.intValue());
            }
        } catch (Throwable th) {
        }
        try {
            mediaPlayer.start();
        } catch (Throwable th2) {
        }
    }

    @Override // android.view.TextureView, android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        applyCenterCrop();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
        start(surfaceTexture);
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        release();
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
        applyCenterCrop();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        if (i == 0) {
            resume();
        } else {
            pause();
        }
    }

    public void release() {
        MediaPlayer mediaPlayer = this.player;
        if (mediaPlayer != null && this.prepared && this.posKey != null) {
            try {
                LAST_POS.put(this.posKey, Integer.valueOf(mediaPlayer.getCurrentPosition()));
            } catch (Throwable th) {
            }
        }
        this.prepared = false;
        this.player = null;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.setOnPreparedListener(null);
            } catch (Throwable th2) {
            }
            try {
                mediaPlayer.stop();
            } catch (Throwable th3) {
            }
            try {
                mediaPlayer.reset();
            } catch (Throwable th4) {
            }
            try {
                mediaPlayer.release();
            } catch (Throwable th5) {
            }
        }
        Surface surface = this.surface;
        this.surface = null;
        if (surface != null) {
            try {
                surface.release();
            } catch (Throwable th6) {
            }
        }
    }

    public boolean sameSource(String str) {
        if (str == null || this.path == null || !str.equals(this.path)) {
            return false;
        }
        return computePosKey(str).equals(this.posKey);
    }

    public void setVideoPath(String str) {
        this.path = str;
        this.posKey = computePosKey(str);
    }
}
