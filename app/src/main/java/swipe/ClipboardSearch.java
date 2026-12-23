package swipe;

import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.KeyEvent;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import com.bytedance.android.doubaoime.KeyboardJni;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;
import com.bytedance.android.input.keyboard.commonphrase.CustomEditText;

/* Decompiled from the original swipe.dex. */
public final class ClipboardSearch {
    public static LinearLayout a1;
    public static CustomEditText b1;
    public static ListView c1;
    public static TextView d1;
    public static InputViewRoot inst;

    public static void applyTheme() {
        int i = SwipeManager.isBlurEnabled() ? 0 : !ThemeManager.isDarkMode() ? -2039066 : -14540254;
        LinearLayout linearLayout = a1;
        if (linearLayout == null) {
            return;
        }
        linearLayout.setBackgroundColor(i);
        ListView listView = c1;
        if (listView == null) {
            return;
        }
        listView.setBackgroundColor(i);
        int i2 = ThemeManager.isDarkMode() ? -2039584 : -14540254;
        if (listView != null) {
            listView.setDivider(new ColorDrawable((16777215 & i2) | 1291845632));
            listView.setDividerHeight((int) (listView.getContext().getResources().getDisplayMetrics().density * 1.0f));
        }
        CustomEditText customEditText = b1;
        if (customEditText != null) {
            customEditText.setTextColor(i2);
            TextView textView = d1;
            if (textView != null) {
                textView.setTextColor(i2);
            }
        }
    }

    public static void close() {
        LinearLayout linearLayout = a1;
        if (linearLayout != null) {
            linearLayout.setVisibility(8);
        }
    }

    private static void createSearchView(InputViewRoot inputViewRoot) {
        Context context = inputViewRoot.getContext();
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        a1 = linearLayout;
        ((LinearLayout) inputViewRoot.findViewById(Resolved.RES_KEYBOARD_WHOLE)).addView(linearLayout, 0, new LinearLayout.LayoutParams(-1, -2));
        ListView listView = new ListView(context);
        c1 = listView;
        linearLayout.addView(listView, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        CustomEditText customEditText = new CustomEditText(context);
        customEditText.setHintTextColor(-7829368);
        customEditText.setFocusable(true);
        customEditText.setFocusableInTouchMode(true);
        b1 = customEditText;
        float f = context.getResources().getDisplayMetrics().density;
        int i = (int) (10.0f * f);
        customEditText.setPadding((int) (f * 12.0f), i, 0, i);
        customEditText.setGravity(16);
        linearLayout2.addView(customEditText, new LinearLayout.LayoutParams(-1, (int) (f * 44.0f), 1.0f));
        TextView textView = new TextView(context);
        textView.setText("✕");
        d1 = textView;
        textView.setPadding(28, 0, 28, 0);
        textView.setOnClickListener(new ClipboardSearchClose(inputViewRoot));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMargins(0, 0, (int) (context.getResources().getDisplayMetrics().density * 12.0f), 0);
        linearLayout2.addView(textView, layoutParams);
        b1.addTextChangedListener(new ClipboardSearchWatcher(b1, c1, context, inputViewRoot));
    }

    public static boolean handleSearchKey(int i, KeyEvent keyEvent) {
        LinearLayout linearLayout;
        if (inst == null || (linearLayout = a1) == null || linearLayout.getVisibility() != 0) {
            return false;
        }
        if (i == 4) {
            close();
            return true;
        }
        CustomEditText customEditText = b1;
        if (customEditText == null) {
            return false;
        }
        customEditText.onKeyDown(i, keyEvent);
        return true;
    }

    public static void open(InputViewRoot inputViewRoot) {
        inst = inputViewRoot;
        LinearLayout linearLayout = a1;
        if (linearLayout != null && linearLayout.getParent() != inputViewRoot.findViewById(Resolved.RES_KEYBOARD_WHOLE)) {
            a1 = null;
            b1 = null;
            c1 = null;
            d1 = null;
            ClipboardSearchWatcher.sLlmH = 0;
        }
        if (a1 == null) {
            createSearchView(inputViewRoot);
        }
        NativeManager.invalidateClipSearchSnapshot();
        updateHint();
        applyTheme();
        LinearLayout linearLayout2 = a1;
        if (linearLayout2 != null) {
            linearLayout2.setVisibility(0);
            CustomEditText customEditText = b1;
            if (customEditText != null) {
                customEditText.setText("");
                customEditText.requestFocus();
            }
        }
    }

    public static boolean searchDelete() {
        LinearLayout linearLayout;
        CustomEditText customEditText;
        int selectionStart;
        if (inst == null || (linearLayout = a1) == null || linearLayout.getVisibility() != 0 || (customEditText = b1) == null || (selectionStart = customEditText.getSelectionStart()) <= 0) {
            return false;
        }
        customEditText.getText().delete(selectionStart - 1, selectionStart);
        return true;
    }

    public static boolean searchInput(CharSequence charSequence) {
        LinearLayout linearLayout;
        CustomEditText customEditText;
        if (inst == null || (linearLayout = a1) == null || linearLayout.getVisibility() != 0 || (customEditText = b1) == null) {
            return false;
        }
        int selectionStart = customEditText.getSelectionStart();
        if (selectionStart >= 0) {
            selectionStart = customEditText.getText().length();
        }
        customEditText.getText().insert(selectionStart, charSequence);
        return true;
    }

    public static void updateHint() {
        CustomEditText customEditText = b1;
        if (customEditText != null) {
            customEditText.setHint("搜索剪贴板（共 " + KeyboardJni.getKeyboardJni().getClipboardHistoryCount() + " 条）");
        }
    }
}
