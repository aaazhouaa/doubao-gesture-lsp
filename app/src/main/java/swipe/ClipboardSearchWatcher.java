package swipe;

import android.R;
import android.content.Context;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.ListAdapter;
import android.widget.ListView;
import com.bytedance.android.doubaoime.KeyboardJni;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;
import java.util.ArrayList;
import java.util.List;

/* Decompiled from the original swipe.dex. */
public final class ClipboardSearchWatcher implements TextWatcher {
    public static int sLlmH;
    private final EditText a;
    private final ListView b;
    private final Context c;
    private final InputViewRoot d;
    private List<String> e = new ArrayList();

    public ClipboardSearchWatcher(EditText editText, ListView listView, Context context, InputViewRoot inputViewRoot) {
        this.a = editText;
        this.b = listView;
        this.c = context;
        this.d = inputViewRoot;
    }

    private static void clearList(ListView listView) {
        if (listView != null) {
            listView.setAdapter((ListAdapter) null);
            listView.setVisibility(8);
        }
    }

    @Override // android.text.TextWatcher
    public void afterTextChanged(Editable editable) throws NumberFormatException {
        int count;
        View viewFindViewById;
        int height;
        int iIndexOf;
        try {
            if (editable.toString().length() == 0) {
                clearList(this.b);
                return;
            }
            String string = editable.toString();
            String lowerCase = string.toLowerCase();
            String strSearchClipboardHistory = NativeManager.searchClipboardHistory(string, 50);
            if (TextUtils.isEmpty(strSearchClipboardHistory)) {
                clearList(this.b);
                return;
            }
            String[] strArrSplit = strSearchClipboardHistory.split("\u0001");
            if (strArrSplit.length <= 1) {
                clearList(this.b);
                return;
            }
            int i = Integer.parseInt(strArrSplit[0]);
            this.e = new ArrayList();
            ArrayList arrayList = new ArrayList();
            for (int i2 = 1; i2 < i + 1 && i2 < strArrSplit.length; i2++) {
                String str = strArrSplit[i2];
                if (str.length() > 0 && (iIndexOf = str.toLowerCase().indexOf(lowerCase)) >= 0) {
                    this.e.add(str);
                    int length = str.length();
                    int length2 = lowerCase.length();
                    int i3 = iIndexOf - 50;
                    if (i3 < 0) {
                        i3 = 0;
                    }
                    int i4 = iIndexOf + length2 + 50;
                    if (i4 <= length) {
                        length = i4;
                    }
                    if (i3 > length) {
                        i3 = length;
                    }
                    arrayList.add(str.substring(i3, length));
                }
            }
            int colorByConfig = ThemeManager.getColorByConfig("swipe_clipboard_search_text", -14540254, -2039584);
            ClipboardSearchAdapter.keyword = lowerCase;
            this.b.setAdapter((ListAdapter) new ClipboardSearchAdapter(this.c, R.layout.simple_list_item_1, arrayList, colorByConfig));
            this.b.setVisibility(0);
            if (sLlmH == 0 && (viewFindViewById = this.d.findViewById(Resolved.RES_KEYBOARD_WHOLE)) != null && (height = viewFindViewById.getHeight()) > 0) {
                sLlmH = height;
            }
            ListAdapter adapter = this.b.getAdapter();
            if (adapter != null && (count = adapter.getCount()) > 0) {
                int systemWindowInsetBottom = this.d.getContext().getResources().getDisplayMetrics().heightPixels;
                WindowInsets rootWindowInsets = this.d.getRootWindowInsets();
                if (rootWindowInsets != null) {
                    systemWindowInsetBottom -= rootWindowInsets.getSystemWindowInsetBottom();
                }
                int height2 = sLlmH;
                if (height2 > 0) {
                    height2 = (systemWindowInsetBottom - height2) - ((int) (this.d.getContext().getResources().getDisplayMetrics().density * 44.0f));
                }
                if (height2 <= 0) {
                    height2 = sLlmH;
                }
                if (height2 <= 0) {
                    height2 = (this.d.getHeight() * 50) / 100;
                }
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.d.getWidth(), 1073741824);
                int measuredHeight = 0;
                for (int i5 = 0; i5 < count && measuredHeight < height2; i5++) {
                    View view = adapter.getView(i5, null, this.b);
                    view.measure(iMakeMeasureSpec, 0);
                    measuredHeight += view.getMeasuredHeight();
                }
                int iMin = Math.min(measuredHeight, height2);
                ViewGroup.LayoutParams layoutParams = this.b.getLayoutParams();
                layoutParams.height = iMin;
                this.b.setLayoutParams(layoutParams);
            }
            this.b.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: swipe.ClipboardSearchWatcher.1
                @Override // android.widget.AdapterView.OnItemClickListener
                public void onItemClick(AdapterView adapterView, View view2, int i6, long j) {
                    ClipboardSearchWatcher.this.onSearchItemClick(i6);
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // android.text.TextWatcher
    public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    public final void onSearchItemClick(int i) {
        String str;
        if (i >= 0) {
            try {
                if (i < this.e.size() && (str = this.e.get(i)) != null && !str.isEmpty()) {
                    LSHook.callAppInstanceR(this.d, "showClipboardSearch", Boolean.FALSE);
                    KeyboardJni.DoCommit(str, 0, "clipboard_search");
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // android.text.TextWatcher
    public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }
}
