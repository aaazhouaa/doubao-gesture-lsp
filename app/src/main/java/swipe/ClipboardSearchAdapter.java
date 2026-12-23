package swipe;

import android.content.Context;
import android.text.SpannableString;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import java.util.List;

/* Decompiled from the original swipe.dex. */
public final class ClipboardSearchAdapter extends ArrayAdapter {
    public static String keyword;
    private final int a;

    public ClipboardSearchAdapter(Context context, int i, List list, int i2) {
        super(context, i, list);
        this.a = i2;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        View view2 = super.getView(i, view, viewGroup);
        if (!(view2 instanceof TextView)) {
            return view2;
        }
        TextView textView = (TextView) view2;
        textView.setTextColor(this.a);
        String str = keyword;
        if (TextUtils.isEmpty(str)) {
            return view2;
        }
        String string = textView.getText().toString();
        SpannableString spannableString = new SpannableString(string);
        String lowerCase = string.toLowerCase();
        int length = str.length();
        int colorByConfig = ThemeManager.getColorByConfig("swipe_clipboard_search_highlight", -11565825, -11565825);
        int i2 = 0;
        while (true) {
            int iIndexOf = lowerCase.indexOf(str, i2);
            if (iIndexOf < 0) {
                textView.setText(spannableString);
                return view2;
            }
            int i3 = iIndexOf + length;
            spannableString.setSpan(new ForegroundColorSpan(colorByConfig), iIndexOf, i3, 33);
            spannableString.setSpan(new StyleSpan(1), iIndexOf, i3, 33);
            i2 = iIndexOf + 1;
        }
    }
}
