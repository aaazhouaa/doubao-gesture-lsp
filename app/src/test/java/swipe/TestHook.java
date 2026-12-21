package swipe;

/** Mirrors the public fields of the donor's swipe.LSHook used by Bridge. */
public final class TestHook {
    public String tag;
    public Object before;
    public Object after;
    public int expectedArity;

    public TestHook(String tag, int expectedArity, Object before, Object after) {
        this.tag = tag;
        this.expectedArity = expectedArity;
        this.before = before;
        this.after = after;
    }
}
