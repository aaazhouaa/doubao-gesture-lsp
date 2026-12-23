package swipe;

import android.view.View;
import com.bytedance.android.doubaoime.KeyboardJni;

/* Decompiled from the original swipe.dex. */
public class CustomToolbarBtn implements View.OnClickListener {
    private final String action;

    public CustomToolbarBtn(String str) {
        this.action = str;
    }

    private static int enumOrdinal(String str, String str2) {
        Object[] enumConstants = null;
        try {
            enumConstants = Class.forName(str).getEnumConstants();
        } catch (Throwable th) {
        }
        if (enumConstants == null) {
            return -1;
        }
        for (int i = 0; i < enumConstants.length; i++) {
            if (str2.equals(String.valueOf(enumConstants[i]))) {
                return i;
            }
        }
        return -1;
    }

    private static void vibrateKey() {
        try {
            int iEnumOrdinal = enumOrdinal("com.bytedance.android.input.keyboard.UserInteractiveManagerNext$KeySound", "NONE");
            int iEnumOrdinal2 = enumOrdinal("com.bytedance.android.input.keyboard.UserInteractiveManagerNext$KeyVibrate", "FUNCTION");
            if (iEnumOrdinal >= 0 && iEnumOrdinal2 >= 0) {
                KeyboardJni.PlayKeyClick(iEnumOrdinal, iEnumOrdinal2);
            }
        } catch (Throwable th) {
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        vibrateKey();
        CustomToolbar.handleButton(this.action);
    }
}
