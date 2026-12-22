package work.doubao.gesture.runtime;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public class UpdateCheckerTest {
    @Test
    public void newerVersionComparesGreater() {
        assertTrue(UpdateChecker.compareVersions("2.1.20", "2.1.19") > 0);
        assertTrue(UpdateChecker.compareVersions("2.2.0", "2.1.99") > 0);
        assertTrue(UpdateChecker.compareVersions("3.0.0", "2.9.9") > 0);
    }

    @Test
    public void olderVersionComparesLess() {
        assertTrue(UpdateChecker.compareVersions("2.1.19", "2.1.20") < 0);
        assertTrue(UpdateChecker.compareVersions("2.0.30", "2.1.0") < 0);
    }

    @Test
    public void vPrefixAndMissingSegmentsAreTolerated() {
        assertEquals(0, UpdateChecker.compareVersions("v2.1.20", "2.1.20"));
        assertEquals(0, UpdateChecker.compareVersions("2.1", "2.1.0"));
        assertTrue(UpdateChecker.compareVersions("v2.1.20", "2.1.19") > 0);
    }

    @Test
    public void releaseTagSuffixIgnoredAfterDigits() {
        assertEquals(0, UpdateChecker.compareVersions("2.1.20-beta", "2.1.20"));
        assertTrue(UpdateChecker.compareVersions("2.1.21-beta", "2.1.20") > 0);
    }
}
