package swipe;

/** Mirrors swipe.LSHook.Decision. */
public final class TestDecision {
    public boolean handled;
    public Object value;

    public void set(Object value) {
        handled = true;
        this.value = value;
    }
}
