package swipe;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import java.util.ArrayList;

/* Decompiled from the original swipe.dex. */
public class KeyEffectContainerDrawable extends Drawable {
    private final ArrayList<KeyEffectDrawable> effects = new ArrayList<>();
    private final Drawable originalBackground;
    private final View view;

    public KeyEffectContainerDrawable(Drawable drawable, View view) {
        this.originalBackground = drawable;
        this.view = view;
    }

    public void addEffect(KeyEffectDrawable keyEffectDrawable) {
        this.effects.add(keyEffectDrawable);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (this.originalBackground != null) {
            this.originalBackground.draw(canvas);
        }
        int size = this.effects.size();
        for (int i = 0; i < size; i++) {
            this.effects.get(i).draw(canvas);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        if (this.originalBackground != null) {
            this.originalBackground.setBounds(rect);
        }
    }

    public void removeEffect(KeyEffectDrawable keyEffectDrawable) {
        this.effects.remove(keyEffectDrawable);
        if (this.effects.isEmpty()) {
            this.view.setBackground(this.originalBackground);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }
}
