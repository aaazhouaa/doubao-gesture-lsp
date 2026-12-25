package swipe;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.ProgressDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentResolver;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.ParcelFileDescriptor;
import android.os.Process;
import android.provider.DocumentsContract;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import com.bytedance.android.input.basic.IAppGlobals;
import com.bytedance.android.input.keyboard.areacontrol.InputViewRoot;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.switchmaterial.SwitchMaterial;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import work.doubao.gesture.runtime.AppLaunchSettings;
import work.doubao.gesture.runtime.SettingsAugment;

/* Decompiled from the original swipe.dex. */
public class SwipeSettingsUI {
    public static AlertDialog aiManagerDialog;
    public static Spinner aiProfileSpinner;
    public static EditText appPickerLabelEt;
    public static EditText customCommandEditText;
    public static TextView symbolTextView;
    public static EditText toolbarColorDarkEditText;
    public static EditText toolbarColorLightEditText;
    public static Context toolbarCtx;
    public static EditText toolbarIconEditText;
    public static EditText toolbarIconSizeEditText;
    public static TextView toolbarIconStateText;
    public static LinearLayout toolbarPreview;
    public static EditText toolbarRadiusEditText;
    public static EditText toolbarSizeEditText;

    public static class AiEffortListener implements AdapterView.OnItemSelectedListener {
        private AiSettingsClick ui;

        public AiEffortListener(AiSettingsClick aiSettingsClick) {
            this.ui = aiSettingsClick;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView adapterView, View view, int i, long j) {
            AiSettingsClick aiSettingsClick = this.ui;
            if (aiSettingsClick != null) {
                aiSettingsClick.refreshTestBody();
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView adapterView) {
        }
    }

    public static class AiProfileAddClick implements View.OnClickListener {
        private Context ctx;

        public AiProfileAddClick(Context context) {
            this.ctx = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showAiProfileEditor(this.ctx, -1);
        }
    }

    public static class AiProfileDeleteClick implements DialogInterface.OnClickListener {
        private Context ctx;
        private int index;

        public AiProfileDeleteClick(Context context, int i) {
            this.ctx = context;
            this.index = i;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            String[] strArrAiProfilesGet = SwipeSettingsUI.aiProfilesGet();
            int i2 = this.index;
            int length = strArrAiProfilesGet.length;
            if (i2 >= length) {
                return;
            }
            String[] strArr = new String[length - 1];
            int i3 = 0;
            for (int i4 = 0; i4 < strArrAiProfilesGet.length; i4++) {
                if (i4 != i2) {
                    strArr[i3] = strArrAiProfilesGet[i4];
                    i3++;
                }
            }
            SwipeSettingsUI.aiProfilesSave(strArr);
            SwipeSettingsUI.aiRefreshSpinner();
            AlertDialog alertDialog = SwipeSettingsUI.aiManagerDialog;
            if (alertDialog != null) {
                alertDialog.dismiss();
            }
            SwipeSettingsUI.showAiProfileManager(this.ctx);
        }
    }

    public static class AiProfileManageClick implements View.OnClickListener {
        private Context ctx;

        public AiProfileManageClick(Context context) {
            this.ctx = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showAiProfileManager(this.ctx);
        }
    }

    public static class AiProfileMoveClick implements View.OnClickListener {
        private Context ctx;
        private int index;
        private boolean isEdit;

        public AiProfileMoveClick(Context context, int i, boolean z) {
            this.ctx = context;
            this.index = i;
            this.isEdit = z;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.isEdit) {
                AlertDialog alertDialog = SwipeSettingsUI.aiManagerDialog;
                if (alertDialog != null) {
                    alertDialog.dismiss();
                }
                SwipeSettingsUI.showAiProfileEditor(this.ctx, this.index);
                return;
            }
            AlertDialog.Builder builder = new AlertDialog.Builder(this.ctx);
            builder.setTitle("删除配置");
            String[] strArrAiProfilesGet = SwipeSettingsUI.aiProfilesGet();
            int i = this.index;
            builder.setMessage("确定删除配置「" + (i < strArrAiProfilesGet.length ? SwipeSettingsUI.aiProfileName(strArrAiProfilesGet[i]) : "") + "」？");
            builder.setPositiveButton("删除", new AiProfileDeleteClick(this.ctx, this.index));
            builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
            builder.show();
        }
    }

    public static class AiProfileSaveClick implements DialogInterface.OnClickListener {
        private int index;
        private EditText keyEt;
        private EditText modelEt;
        private EditText nameEt;
        private EditText urlEt;

        public AiProfileSaveClick(EditText editText, EditText editText2, EditText editText3, EditText editText4, int i) {
            this.nameEt = editText;
            this.urlEt = editText2;
            this.keyEt = editText3;
            this.modelEt = editText4;
            this.index = i;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            String strTrim = this.nameEt.getText().toString().trim();
            String strTrim2 = this.urlEt.getText().toString().trim();
            String strTrim3 = this.keyEt.getText().toString().trim();
            String strTrim4 = this.modelEt.getText().toString().trim();
            if (strTrim.isEmpty()) {
                strTrim = strTrim4.isEmpty() ? strTrim2.isEmpty() ? "未命名" : strTrim2 : strTrim4;
            }
            String str = strTrim + "\u0001" + strTrim2 + "\u0001" + strTrim3 + "\u0001" + strTrim4;
            String[] strArrAiProfilesGet = SwipeSettingsUI.aiProfilesGet();
            int i2 = this.index;
            if (i2 < 0 || i2 >= strArrAiProfilesGet.length) {
                for (int i3 = 0; i3 < strArrAiProfilesGet.length; i3++) {
                    if (SwipeSettingsUI.aiProfileField(strArrAiProfilesGet[i3], 0).equals(strTrim)) {
                        strArrAiProfilesGet[i3] = str;
                    }
                }
                strArrAiProfilesGet = (String[]) Arrays.copyOf(strArrAiProfilesGet, strArrAiProfilesGet.length + 1);
                strArrAiProfilesGet[strArrAiProfilesGet.length - 1] = str;
            } else {
                strArrAiProfilesGet[i2] = str;
            }
            SwipeSettingsUI.aiProfilesSave(strArrAiProfilesGet);
            SwipeSettingsUI.aiRefreshSpinner();
        }
    }

    public static class AiProfileSpinnerListener implements AdapterView.OnItemSelectedListener {
        private EditText keyEt;
        private EditText modelEt;
        private AiSettingsClick ui;
        private EditText urlEt;

        public AiProfileSpinnerListener(EditText editText, EditText editText2, EditText editText3, AiSettingsClick aiSettingsClick) {
            this.urlEt = editText;
            this.keyEt = editText2;
            this.modelEt = editText3;
            this.ui = aiSettingsClick;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView adapterView, View view, int i, long j) {
            if (i == 0) {
                return;
            }
            String[] strArrAiProfilesGet = SwipeSettingsUI.aiProfilesGet();
            int i2 = i - 1;
            if (i2 < strArrAiProfilesGet.length) {
                String str = strArrAiProfilesGet[i2];
                this.urlEt.setText(SwipeSettingsUI.aiProfileField(str, 1));
                this.keyEt.setText(SwipeSettingsUI.aiProfileField(str, 2));
                this.modelEt.setText(SwipeSettingsUI.aiProfileField(str, 3));
                AiSettingsClick aiSettingsClick = this.ui;
                if (aiSettingsClick != null) {
                    aiSettingsClick.refreshTestBody();
                }
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView adapterView) {
        }
    }

    public static class AiSettingsClick implements View.OnClickListener, DialogInterface.OnClickListener {
        private SwitchMaterial clipSw;
        private Context ctx;
        private Spinner effortSp;
        private EditText keyEt;
        private EditText modelEt;
        private EditText promptEt;
        private EditText reqEt;
        private EditText respEt;
        private EditText urlEt;
        private SwitchMaterial voiceSw;

        public AiSettingsClick(Context context) {
            this.ctx = context;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            EditText editText = this.urlEt;
            if (editText != null) {
                SwipeManager.saveSwipeConfig("ai_api_url", editText.getText().toString().trim());
            }
            EditText editText2 = this.keyEt;
            if (editText2 != null) {
                SwipeManager.saveSwipeConfig("ai_api_key", editText2.getText().toString().trim());
            }
            EditText editText3 = this.modelEt;
            if (editText3 != null) {
                SwipeManager.saveSwipeConfig("ai_model", editText3.getText().toString().trim());
                SwitchMaterial switchMaterial = this.voiceSw;
                if (switchMaterial != null) {
                    SwipeManager.saveSwipeConfig("ai_voice_polish", switchMaterial.isChecked() ? "true" : "none");
                }
                EditText editText4 = this.promptEt;
                if (editText4 != null) {
                    SwipeManager.saveSwipeConfig("ai_voice_prompt", editText4.getText().toString().trim());
                    Spinner spinner = this.effortSp;
                    if (spinner != null) {
                        SwipeManager.aiEffortSave(spinner.getSelectedItemPosition());
                    }
                    SwitchMaterial switchMaterial2 = this.clipSw;
                    if (switchMaterial2 != null) {
                        SwipeManager.saveSwipeConfig("ai_clip_backup", switchMaterial2.isChecked() ? "true" : "none");
                    }
                }
            }
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int i;
            Context context = this.ctx;
            LinearLayout linearLayout = new LinearLayout(context);
            linearLayout.setOrientation(1);
            linearLayout.setPadding(24, 16, 24, 16);
            SwipeSettingsUI.tbLabel(linearLayout, context, "配置方案");
            Spinner spinner = new Spinner(context);
            SwipeSettingsUI.styleField(spinner);
            linearLayout.addView(spinner);
            SwipeSettingsUI.aiProfileSpinner = spinner;
            LinearLayout linearLayout2 = new LinearLayout(context);
            linearLayout2.setOrientation(0);
            int i2 = (int) (context.getResources().getDisplayMetrics().density * 10.0f);
            Button button = new Button(context);
            button.setText("＋ 添加配置");
            SwipeSettingsUI.styleButton(button);
            button.setOnClickListener(new AiProfileAddClick(context));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2);
            layoutParams.weight = 1.0f;
            layoutParams.bottomMargin = i2;
            layoutParams.rightMargin = 8;
            linearLayout2.addView(button, layoutParams);
            Button button2 = new Button(context);
            button2.setText("管理配置");
            SwipeSettingsUI.styleButton(button2);
            button2.setOnClickListener(new AiProfileManageClick(context));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
            layoutParams2.weight = 1.0f;
            layoutParams2.bottomMargin = i2;
            linearLayout2.addView(button2, layoutParams2);
            linearLayout.addView(linearLayout2);
            SwipeSettingsUI.tbLabel(linearLayout, context, "接口地址（OpenAI 兼容）");
            EditText editText = new EditText(context);
            editText.setSingleLine(false);
            editText.setGravity(48);
            editText.setTextSize(14.0f);
            editText.setText(SwipeManager.getConfigValueOr("ai_api_url", SwipeManager.DEFAULT_AI_API_URL));
            SwipeSettingsUI.styleField(editText);
            linearLayout.addView(editText);
            this.urlEt = editText;
            SwipeSettingsUI.tbLabel(linearLayout, context, "API Key");
            EditText editText2 = new EditText(context);
            editText2.setSingleLine(false);
            editText2.setGravity(48);
            editText2.setTextSize(14.0f);
            String configValue = SwipeManager.getConfigValue("ai_api_key");
            if (configValue.equals("none")) {
                configValue = "";
            }
            editText2.setText(configValue);
            SwipeSettingsUI.styleField(editText2);
            linearLayout.addView(editText2);
            this.keyEt = editText2;
            SwipeSettingsUI.tbLabel(linearLayout, context, "模型名");
            EditText editText3 = new EditText(context);
            editText3.setSingleLine(false);
            editText3.setGravity(48);
            editText3.setTextSize(14.0f);
            editText3.setText(SwipeManager.getConfigValueOr("ai_model", SwipeManager.DEFAULT_AI_MODEL));
            SwipeSettingsUI.styleField(editText3);
            linearLayout.addView(editText3);
            this.modelEt = editText3;
            SwipeSettingsUI.tbLabel(linearLayout, context, "推理强度");
            Spinner spinner2 = new Spinner(context);
            SwipeSettingsUI.styleField(spinner2);
            linearLayout.addView(spinner2);
            this.effortSp = spinner2;
            ArrayList arrayList = new ArrayList();
            arrayList.add("默认");
            String[] strArrAiEffortValues = SwipeManager.aiEffortValues();
            for (int i3 = 1; i3 < strArrAiEffortValues.length; i3++) {
                arrayList.add(strArrAiEffortValues[i3]);
            }
            ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, arrayList);
            arrayAdapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);
            spinner2.setAdapter((SpinnerAdapter) arrayAdapter);
            String strAiEffortValue = SwipeManager.aiEffortValue();
            if (strAiEffortValue.isEmpty()) {
                i = 0;
            } else {
                i = 1;
                while (true) {
                    if (i >= strArrAiEffortValues.length) {
                        i = 0;
                        break;
                    } else if (strArrAiEffortValues[i].equals(strAiEffortValue)) {
                        break;
                    } else {
                        i++;
                    }
                }
            }
            spinner2.setSelection(i, false);
            SwipeSettingsUI.tbLabel(linearLayout, context, "测试请求");
            EditText editText4 = new EditText(context);
            editText4.setSingleLine(false);
            editText4.setTextSize(12.0f);
            editText4.setMinLines(3);
            editText4.setVerticalScrollBarEnabled(true);
            SwipeSettingsUI.styleField(editText4);
            linearLayout.addView(editText4);
            this.reqEt = editText4;
            Button button3 = new Button(context);
            button3.setText("测试");
            SwipeSettingsUI.styleButton(button3);
            button3.setOnClickListener(new AiTestClick(this));
            linearLayout.addView(button3);
            SwipeSettingsUI.tbLabel(linearLayout, context, "响应");
            EditText editText5 = new EditText(context);
            editText5.setSingleLine(false);
            editText5.setKeyListener(null);
            editText5.setTextIsSelectable(true);
            editText5.setTextSize(12.0f);
            editText5.setMinLines(3);
            editText5.setVerticalScrollBarEnabled(true);
            SwipeSettingsUI.styleField(editText5);
            linearLayout.addView(editText5);
            this.respEt = editText5;
            refreshTestBody();
            Spinner spinner3 = this.effortSp;
            if (spinner3 != null) {
                spinner3.setOnItemSelectedListener(new AiEffortListener(this));
            }
            SwipeSettingsUI.aiRefreshSpinner();
            SwipeSettingsUI.aiProfileSpinner.setOnItemSelectedListener(new AiProfileSpinnerListener(this.urlEt, this.keyEt, this.modelEt, this));
            LinearLayout linearLayout3 = new LinearLayout(context);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            SwipeSettingsUI.styleField(linearLayout3);
            TextView textView = new TextView(context);
            textView.setText("语音自动润色");
            textView.setTextSize(14.0f);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2);
            layoutParams3.weight = 1.0f;
            linearLayout3.addView(textView, layoutParams3);
            SwitchMaterial switchMaterial = new SwitchMaterial(context);
            switchMaterial.setChecked(SwipeManager.getConfigValue("ai_voice_polish").equals("true"));
            linearLayout3.addView(switchMaterial);
            linearLayout.addView(linearLayout3);
            this.voiceSw = switchMaterial;
            LinearLayout linearLayout4 = new LinearLayout(context);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(16);
            SwipeSettingsUI.styleField(linearLayout4);
            TextView textView2 = new TextView(context);
            textView2.setText("备份原文到剪贴板");
            textView2.setTextSize(14.0f);
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2);
            layoutParams4.weight = 1.0f;
            linearLayout4.addView(textView2, layoutParams4);
            SwitchMaterial switchMaterial2 = new SwitchMaterial(context);
            switchMaterial2.setChecked(SwipeManager.getConfigValue("ai_clip_backup").equals("true"));
            linearLayout4.addView(switchMaterial2);
            linearLayout.addView(linearLayout4);
            this.clipSw = switchMaterial2;
            SwipeSettingsUI.tbLabel(linearLayout, context, "润色风格（提示词，留空则不润色）");
            EditText editText6 = new EditText(context);
            editText6.setSingleLine(false);
            editText6.setGravity(48);
            editText6.setTextSize(14.0f);
            String configValue2 = SwipeManager.getConfigValue("ai_voice_prompt");
            editText6.setText(configValue2.equals("none") ? "" : configValue2);
            SwipeSettingsUI.styleField(editText6);
            linearLayout.addView(editText6);
            this.promptEt = editText6;
            ScrollView scrollView = new ScrollView(context);
            scrollView.addView(linearLayout);
            AlertDialog.Builder builder = new AlertDialog.Builder(context);
            builder.setTitle("AI 设置");
            builder.setView(scrollView);
            builder.setPositiveButton("确定", this);
            builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
            builder.show().getWindow().setSoftInputMode(16);
        }

        public String refreshTestBody() {
            int selectedItemPosition;
            EditText editText = this.modelEt;
            String str = "";
            String strTrim = editText != null ? editText.getText().toString().trim() : "";
            Spinner spinner = this.effortSp;
            if (spinner != null && (selectedItemPosition = spinner.getSelectedItemPosition()) != 0) {
                String[] strArrAiEffortValues = SwipeManager.aiEffortValues();
                if (selectedItemPosition < strArrAiEffortValues.length) {
                    str = strArrAiEffortValues[selectedItemPosition];
                }
            }
            String strBuildBody = AITestTask.buildBody(strTrim, str);
            EditText editText2 = this.reqEt;
            if (editText2 != null) {
                editText2.setText(strBuildBody);
            }
            return strBuildBody;
        }

        public void startAiTest() {
            EditText editText = this.reqEt;
            String strTrim = editText != null ? editText.getText().toString().trim() : "";
            if (strTrim.isEmpty()) {
                strTrim = refreshTestBody();
            }
            EditText editText2 = this.urlEt;
            String strTrim2 = editText2 != null ? editText2.getText().toString().trim() : "";
            EditText editText3 = this.keyEt;
            String strTrim3 = editText3 != null ? editText3.getText().toString().trim() : "";
            EditText editText4 = this.respEt;
            if (editText4 != null) {
                editText4.setText("请求中…");
            }
            AITestTask aITestTask = new AITestTask();
            aITestTask.ctx = this.ctx;
            aITestTask.apiUrl = strTrim2;
            aITestTask.apiKey = strTrim3;
            aITestTask.body = strTrim;
            aITestTask.respEt = editText4;
            new Thread(aITestTask).start();
        }
    }

    public static class AiTestClick implements View.OnClickListener {
        private AiSettingsClick ui;

        public AiTestClick(AiSettingsClick aiSettingsClick) {
            this.ui = aiSettingsClick;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AiSettingsClick aiSettingsClick = this.ui;
            if (aiSettingsClick != null) {
                aiSettingsClick.startAiTest();
            }
        }
    }

    public static class AppPickerClick implements View.OnClickListener {
        private final EditText cmdEt;
        private final Context ctx;
        private final EditText iconEt;

        public AppPickerClick(Context context, EditText editText, EditText editText2) {
            this.ctx = context;
            this.cmdEt = editText;
            this.iconEt = editText2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String str;
            Context context = this.ctx;
            PackageManager packageManager = context.getPackageManager();
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.LAUNCHER");
            List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(intent, 0);
            if (listQueryIntentActivities == null || listQueryIntentActivities.isEmpty()) {
                return;
            }
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            for (ResolveInfo resolveInfo : listQueryIntentActivities) {
                CharSequence charSequenceLoadLabel = resolveInfo.loadLabel(packageManager);
                if (charSequenceLoadLabel != null) {
                    arrayList.add(charSequenceLoadLabel.toString());
                    ActivityInfo activityInfo = resolveInfo.activityInfo;
                    if (activityInfo != null && (str = activityInfo.packageName) != null) {
                        arrayList2.add(str);
                    }
                }
            }
            if (arrayList.size() > 0) {
                ArrayList arrayList3 = new ArrayList(arrayList2);
                ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, new ArrayList(arrayList));
                EditText editText = this.cmdEt;
                EditText editText2 = this.iconEt;
                LinearLayout linearLayout = new LinearLayout(context);
                linearLayout.setOrientation(1);
                EditText editText3 = new EditText(context);
                editText3.setHint("搜索应用");
                editText3.setSingleLine(true);
                linearLayout.addView(editText3);
                ListView listView = new ListView(context);
                listView.setAdapter((ListAdapter) arrayAdapter);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0);
                layoutParams.weight = 1.0f;
                listView.setLayoutParams(layoutParams);
                linearLayout.addView(listView);
                AppPickerHelper appPickerHelper = new AppPickerHelper(arrayList, arrayList2, arrayAdapter, arrayList3, editText, editText2);
                editText3.addTextChangedListener(appPickerHelper);
                listView.setOnItemClickListener(appPickerHelper);
                AlertDialog.Builder builder = new AlertDialog.Builder(context);
                builder.setTitle("选择应用");
                builder.setView(linearLayout);
                appPickerHelper.dlg = builder.show();
            }
        }
    }

    public static class AppPickerHelper implements TextWatcher, AdapterView.OnItemClickListener {
        private final ArrayAdapter adapter;
        private final ArrayList allLabels;
        private final ArrayList allPkgs;
        private final EditText cmdEt;
        private final ArrayList curPkgs;
        public Dialog dlg;
        private final EditText iconEt;

        public AppPickerHelper(ArrayList arrayList, ArrayList arrayList2, ArrayAdapter arrayAdapter, ArrayList arrayList3, EditText editText, EditText editText2) {
            this.allLabels = arrayList;
            this.allPkgs = arrayList2;
            this.adapter = arrayAdapter;
            this.curPkgs = arrayList3;
            this.cmdEt = editText;
            this.iconEt = editText2;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            ArrayList arrayList;
            ArrayList arrayList2;
            ArrayList arrayList3;
            ArrayAdapter arrayAdapter = this.adapter;
            if (arrayAdapter == null || (arrayList = this.allLabels) == null || (arrayList2 = this.allPkgs) == null || (arrayList3 = this.curPkgs) == null) {
                return;
            }
            String lowerCase = editable != null ? editable.toString().trim().toLowerCase() : "";
            arrayAdapter.clear();
            arrayList3.clear();
            int size = arrayList.size();
            if (size <= 0) {
                return;
            }
            for (int i = 0; i < size; i++) {
                String str = (String) arrayList.get(i);
                String str2 = (String) arrayList2.get(i);
                if (str != null && str2 != null && (str.toLowerCase().contains(lowerCase) || str2.toLowerCase().contains(lowerCase))) {
                    arrayAdapter.add(str);
                    arrayList3.add(str2);
                }
            }
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView adapterView, View view, int i, long j) {
            String str;
            Dialog dialog = this.dlg;
            if (dialog != null) {
                dialog.dismiss();
            }
            ArrayList arrayList = this.curPkgs;
            if (arrayList == null || i < 0 || i >= arrayList.size() || (str = (String) arrayList.get(i)) == null) {
                return;
            }
            EditText editText = this.cmdEt;
            if (editText != null) {
                editText.setText("app:" + str);
                EditText editText2 = SwipeSettingsUI.appPickerLabelEt;
                if (editText2 != null) {
                    try {
                        PackageManager packageManager = editText2.getContext().getPackageManager();
                        editText2.setText(packageManager.getApplicationInfo(str, 0).loadLabel(packageManager));
                    } catch (Throwable th) {
                    }
                }
            }
            EditText editText3 = this.iconEt;
            if (editText3 != null) {
                editText3.setText("pkg:" + str);
                TextView textView = SwipeSettingsUI.toolbarIconStateText;
                if (textView != null) {
                    textView.setText("按钮图标（已设置）");
                }
            }
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }
    }

    public static class CancelDownloadClick implements View.OnClickListener {
        private ProgressDialog dialog;
        private Runnable task;

        CancelDownloadClick(Runnable runnable, ProgressDialog progressDialog) {
            this.task = runnable;
            this.dialog = progressDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ((DownloadLogoTask) this.task).cancelled = true;
            this.dialog.dismiss();
        }
    }

    public static class CancelFontDownloadClick implements View.OnClickListener {
        private ProgressDialog dialog;
        private Runnable task;

        CancelFontDownloadClick(Runnable runnable, ProgressDialog progressDialog) {
            this.task = runnable;
            this.dialog = progressDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ((DownloadFontTask) this.task).cancelled = true;
            this.dialog.dismiss();
        }
    }

    public static class CancelSoundDownloadClick implements View.OnClickListener {
        private ProgressDialog dialog;
        private Runnable task;

        CancelSoundDownloadClick(Runnable runnable, ProgressDialog progressDialog) {
            this.task = runnable;
            this.dialog = progressDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ((DownloadSoundTask) this.task).cancelled = true;
            this.dialog.dismiss();
        }
    }

    public static class CancelWallpaperDownloadClick implements View.OnClickListener {
        private ProgressDialog dialog;
        private Runnable task;

        CancelWallpaperDownloadClick(Runnable runnable, ProgressDialog progressDialog) {
            this.task = runnable;
            this.dialog = progressDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ((DownloadWallpaperTask) this.task).cancelled = true;
            this.dialog.dismiss();
        }
    }

    static class ColorBlockClick implements View.OnClickListener {
        private final String defaultColor;
        private final String key;
        private final View preview;

        ColorBlockClick(String str, View view, String str2) {
            this.key = str;
            this.preview = view;
            this.defaultColor = str2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showColorPickerDialog(this.preview.getContext(), this.key, this.preview, this.defaultColor);
        }
    }

    static class ColorPickerConfirmClick implements DialogInterface.OnClickListener {
        private final String defaultColor;
        private final EditText editText;
        private final String key;
        private final View rowPreview;

        ColorPickerConfirmClick(String str, View view, EditText editText, String str2) {
            this.key = str;
            this.rowPreview = view;
            this.editText = editText;
            this.defaultColor = str2;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            EditText editText = this.editText;
            if (editText != null) {
                String strTrim = editText.getText().toString().trim();
                String str = this.key;
                try {
                    if (strTrim.isEmpty()) {
                        SwipeManager.saveSwipeConfig(str, strTrim);
                        SwipeSettingsUI.setSwatchBackground(this.rowPreview, Color.parseColor(SwipeManager.resolveMonetColor(this.defaultColor)));
                    } else {
                        int color = Color.parseColor(SwipeManager.resolveMonetColor(strTrim));
                        SwipeManager.saveSwipeConfig(str, strTrim);
                        SwipeSettingsUI.setSwatchBackground(this.rowPreview, color);
                    }
                } catch (Exception e) {
                }
            }
        }
    }

    static class ColorPickerForEditConfirmClick implements DialogInterface.OnClickListener {
        private final EditText boxEdit;
        private final int end;
        private final int start;
        private final EditText target;

        ColorPickerForEditConfirmClick(EditText editText, int i, int i2, EditText editText2) {
            this.target = editText;
            this.start = i;
            this.end = i2;
            this.boxEdit = editText2;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            EditText editText = this.boxEdit;
            if (editText != null) {
                String strTrim = editText.getText().toString().trim();
                if (strTrim.isEmpty()) {
                    return;
                }
                try {
                    Color.parseColor(SwipeManager.resolveMonetColor(strTrim));
                    EditText editText2 = this.target;
                    if (editText2 != null) {
                        editText2.getText().replace(this.start, this.end, strTrim);
                    }
                } catch (Exception e) {
                }
            }
        }
    }

    static class ColorSeekBarListener implements SeekBar.OnSeekBarChangeListener {
        public static int currentA;
        public static float currentH;
        public static float currentS;
        public static float currentV;
        public static CheckBox dialogCheck;
        public static EditText dialogEdit;
        public static SeekBar hueSeekBar;
        public static boolean monetMode;
        public static int monetPrefix;
        public static int monetTone;
        public static SeekBar saturationSeekBar;
        private final View preview;
        private final String type;

        ColorSeekBarListener(SeekBar seekBar, View view, String str) {
            this.preview = view;
            this.type = str;
            if (str.equals("色相 (Hue)")) {
                hueSeekBar = seekBar;
            } else if (str.equals("饱和度 (Saturation)")) {
                saturationSeekBar = seekBar;
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            CheckBox checkBox;
            String str = this.type;
            if (!str.equals("透明度 (Alpha)") && (checkBox = dialogCheck) != null && checkBox.isChecked()) {
                checkBox.setChecked(false);
            }
            if (str.equals("色相 (Hue)")) {
                currentH = i;
            } else if (str.equals("饱和度 (Saturation)")) {
                currentS = i / 100.0f;
            } else if (str.equals("亮度 (Value)")) {
                currentV = i / 100.0f;
            } else if (str.equals("透明度 (Alpha)")) {
                currentA = i;
            }
            if (monetMode) {
                SwipeSettingsUI.setSwatchBackground(this.preview, SwipeSettingsUI.getMonetPreviewColor());
                EditText editText = dialogEdit;
                if (editText != null) {
                    editText.setText(SwipeSettingsUI.buildMonetToken());
                    return;
                }
                return;
            }
            int iHSVToColor = Color.HSVToColor(currentA, new float[]{currentH, currentS, currentV});
            SwipeSettingsUI.setSwatchBackground(this.preview, iHSVToColor);
            EditText editText2 = dialogEdit;
            if (editText2 != null) {
                editText2.setText(SwipeSettingsUI.formatColorHex(iHSVToColor));
            }
            if (str.equals("色相 (Hue)")) {
                int iHSVToColor2 = Color.HSVToColor(255, new float[]{currentH, 1.0f, 1.0f});
                SeekBar seekBar2 = saturationSeekBar;
                if (seekBar2 != null) {
                    SwipeSettingsUI.updateSaturationBackground(seekBar2, iHSVToColor2);
                }
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }
    }

    static class ColorTextWatcher implements TextWatcher {
        private final String defaultColor;
        private final View preview;

        ColorTextWatcher(View view, String str) {
            this.preview = view;
            this.defaultColor = str;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            int color;
            String string = editable.toString();
            if (string.isEmpty()) {
                string = this.defaultColor;
            }
            try {
                color = Color.parseColor(SwipeManager.resolveMonetColor(string));
            } catch (Exception e) {
                color = -16777216;
            }
            SwipeSettingsUI.setSwatchBackground(this.preview, color);
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }
    }

    static class ConfigTextWatcher implements TextWatcher {
        private String configKey;

        ConfigTextWatcher(String str) {
            this.configKey = str;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) throws NumberFormatException {
            SwipeManager.saveSwipeConfig(this.configKey, editable.toString());
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }
    }

    public static class DictJobTask implements Runnable {
        private final Activity activity;
        private final String kind;
        private final Uri uri;

        DictJobTask(Activity activity, Uri uri, String str) {
            this.activity = activity;
            this.uri = uri;
            this.kind = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            int iDoDictImport;
            try {
                boolean zEquals = "dict_import".equals(this.kind);
                Uri uri = this.uri;
                iDoDictImport = zEquals ? SafHelper.doDictImport(uri) : SafHelper.doDictExport(uri, this.kind);
            } catch (Throwable th) {
                iDoDictImport = -1;
            }
            Activity activity = this.activity;
            if (activity != null) {
                activity.runOnUiThread(new DictJobUiTask(this.kind, iDoDictImport));
            }
        }
    }

    public static class DictJobUiTask implements Runnable {
        private final String kind;
        private final int result;

        DictJobUiTask(String str, int i) {
            this.kind = str;
            this.result = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str;
            ProgressDialog progressDialog = SafHelper.pendingProgress;
            if (progressDialog != null) {
                progressDialog.dismiss();
                SafHelper.pendingProgress = null;
            }
            boolean zEquals = "dict_import".equals(this.kind);
            int i = this.result;
            if (zEquals) {
                if (i >= 0) {
                    SafHelper.showDictRestartDialog(i);
                    return;
                } else {
                    SafHelper.toast(IAppGlobals.a.getContext(), "导入失败：文件无法解析或没有可导入的词");
                    return;
                }
            }
            Context context = IAppGlobals.a.getContext();
            if (i < 0) {
                SafHelper.toast(context, i == -2 ? "找不到用户词库：先用输入法打几个字，生成词库后再导出" : "导出失败");
                return;
            }
            String str2 = "dict_export_full".equals(this.kind) ? "完整词库已导出（" : "纯词条已导出（";
            if ("dict_export_raw".equals(this.kind)) {
                str2 = "原始词库已导出（";
                str = " 字节）";
            } else {
                str = " 条）";
            }
            SafHelper.toast(context, str2 + i + str);
        }
    }

    public static class DownloadFailedToast implements Runnable {
        private Context context;
        private ProgressDialog dialog;

        DownloadFailedToast(Context context, ProgressDialog progressDialog) {
            this.context = context;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            ProgressDialog progressDialog = this.dialog;
            if (progressDialog.isShowing()) {
                progressDialog.dismiss();
            }
            Toast.makeText(this.context, "下载失败，请检查URL和网络是否正常", 0).show();
        }
    }

    public static class DownloadFontTask implements Runnable {
        public boolean cancelled;
        private Context context;
        private ProgressDialog dialog;
        private String url;

        DownloadFontTask(Context context, String str, ProgressDialog progressDialog) {
            this.context = context;
            this.url = str;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = this.url;
            Context context = this.context;
            try {
                InputStream inputStreamOpenStream = new URL(str).openStream();
                FileOutputStream fileOutputStream = new FileOutputStream(SwipeManager.getFontFilePath());
                byte[] bArr = new byte[8192];
                while (!this.cancelled) {
                    int i = inputStreamOpenStream.read(bArr);
                    if (i == -1) {
                        fileOutputStream.close();
                        inputStreamOpenStream.close();
                        byte[] bArr2 = new byte[4];
                        try {
                            FileInputStream fileInputStream = new FileInputStream(SwipeManager.getFontFilePath());
                            fileInputStream.read(bArr2);
                            fileInputStream.close();
                            if ((bArr2[0] == 0 && bArr2[1] == 1 && bArr2[2] == 0 && bArr2[3] == 0) || (bArr2[0] == 79 && bArr2[1] == 84 && bArr2[2] == 84 && bArr2[3] == 79)) {
                                new Handler(context.getMainLooper()).post(new FontDownloadResult(context, this.dialog, "字体已保存，重启输入法生效"));
                                return;
                            }
                        } catch (Exception e) {
                        }
                        SwipeManager.deleteFontFile();
                        new Handler(context.getMainLooper()).post(new FontDownloadResult(context, this.dialog, "字体格式不支持（仅支持TTF/OTF），请检查链接是否直接指向字体文件"));
                        return;
                    }
                    fileOutputStream.write(bArr, 0, i);
                }
                inputStreamOpenStream.close();
                fileOutputStream.close();
                SwipeManager.deleteFontFile();
            } catch (Exception e2) {
                new Handler(context.getMainLooper()).post(new DownloadFailedToast(context, this.dialog));
            }
        }
    }

    public static class DownloadLogoTask implements Runnable {
        public boolean cancelled;
        private Context context;
        private ProgressDialog dialog;
        private String url;

        DownloadLogoTask(Context context, String str, ProgressDialog progressDialog) {
            this.context = context;
            this.url = str;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = this.url;
            Context context = this.context;
            try {
                InputStream inputStreamOpenStream = new URL(str).openStream();
                FileOutputStream fileOutputStream = new FileOutputStream(SwipeManager.getLogoFilePath());
                byte[] bArr = new byte[8192];
                while (!this.cancelled) {
                    int i = inputStreamOpenStream.read(bArr);
                    if (i == -1) {
                        fileOutputStream.close();
                        inputStreamOpenStream.close();
                        byte[] bArr2 = new byte[4];
                        try {
                            FileInputStream fileInputStream = new FileInputStream(SwipeManager.getLogoFilePath());
                            fileInputStream.read(bArr2);
                            fileInputStream.close();
                            if ((bArr2[0] == -1 && bArr2[1] == -40 && bArr2[2] == -1) || ((bArr2[0] == 71 && bArr2[1] == 73 && bArr2[2] == 70) || (bArr2[0] == -119 && bArr2[1] == 80 && bArr2[2] == 78 && bArr2[3] == 71))) {
                                new Handler(context.getMainLooper()).post(new LogoDownloadSuccess(context, this.dialog));
                                return;
                            }
                        } catch (Exception e) {
                        }
                        SwipeManager.deleteLogoFile();
                        new Handler(context.getMainLooper()).post(new InvalidImageToast(context, this.dialog));
                        return;
                    }
                    fileOutputStream.write(bArr, 0, i);
                }
                inputStreamOpenStream.close();
                fileOutputStream.close();
                new File(SwipeManager.getLogoFilePath()).delete();
            } catch (Exception e2) {
                new Handler(context.getMainLooper()).post(new DownloadFailedToast(context, this.dialog));
            }
        }
    }

    public static class DownloadSoundTask implements Runnable {
        public boolean cancelled;
        private Context context;
        private ProgressDialog dialog;
        private int ordinal;
        private String url;

        DownloadSoundTask(Context context, String str, int i, ProgressDialog progressDialog) {
            this.context = context;
            this.url = str;
            this.ordinal = i;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = this.url;
            Context context = this.context;
            try {
                InputStream inputStreamOpenStream = new URL(str).openStream();
                FileOutputStream fileOutputStream = new FileOutputStream(SwipeManager.getSoundFilePath(this.ordinal));
                byte[] bArr = new byte[8192];
                while (!this.cancelled) {
                    int i = inputStreamOpenStream.read(bArr);
                    if (i == -1) {
                        fileOutputStream.close();
                        inputStreamOpenStream.close();
                        new Handler(context.getMainLooper()).post(new SoundDownloadSuccess(context, this.dialog, this.ordinal));
                        return;
                    }
                    fileOutputStream.write(bArr, 0, i);
                }
                inputStreamOpenStream.close();
                fileOutputStream.close();
                SwipeManager.deleteSoundFile(this.ordinal);
            } catch (Exception e) {
                new Handler(context.getMainLooper()).post(new DownloadFailedToast(context, this.dialog));
            }
        }
    }

    public static class DownloadWallpaperTask implements Runnable {
        public boolean cancelled;
        private Context context;
        private ProgressDialog dialog;
        private String url;

        DownloadWallpaperTask(Context context, String str, ProgressDialog progressDialog) {
            this.context = context;
            this.url = str;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = this.url;
            Context context = this.context;
            try {
                InputStream inputStreamOpenStream = new URL(str).openStream();
                FileOutputStream fileOutputStream = new FileOutputStream(SwipeManager.getWallpaperFilePath());
                byte[] bArr = new byte[8192];
                while (!this.cancelled) {
                    int i = inputStreamOpenStream.read(bArr);
                    if (i == -1) {
                        fileOutputStream.close();
                        inputStreamOpenStream.close();
                        byte[] bArr2 = new byte[8];
                        try {
                            FileInputStream fileInputStream = new FileInputStream(SwipeManager.getWallpaperFilePath());
                            fileInputStream.read(bArr2);
                            fileInputStream.close();
                            if ((bArr2[4] == 102 && bArr2[5] == 116 && bArr2[6] == 121 && bArr2[7] == 112) || ((bArr2[0] == -1 && bArr2[1] == -40 && bArr2[2] == -1) || ((bArr2[0] == 71 && bArr2[1] == 73 && bArr2[2] == 70) || (bArr2[0] == -119 && bArr2[1] == 80 && bArr2[2] == 78 && bArr2[3] == 71)))) {
                                new Handler(context.getMainLooper()).post(new WallpaperDownloadSuccess(context, this.dialog));
                                return;
                            }
                        } catch (Exception e) {
                        }
                        SwipeManager.deleteWallpaperFile();
                        new Handler(context.getMainLooper()).post(new InvalidImageToast(context, this.dialog));
                        return;
                    }
                    fileOutputStream.write(bArr, 0, i);
                }
                inputStreamOpenStream.close();
                fileOutputStream.close();
                SwipeManager.deleteWallpaperFile();
            } catch (Exception e2) {
                new Handler(context.getMainLooper()).post(new DownloadFailedToast(context, this.dialog));
            }
        }
    }

    public static class FontDownloadResult implements Runnable {
        private Context context;
        private ProgressDialog dialog;
        private String message;

        FontDownloadResult(Context context, ProgressDialog progressDialog, String str) {
            this.context = context;
            this.dialog = progressDialog;
            this.message = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            ProgressDialog progressDialog = this.dialog;
            if (progressDialog.isShowing()) {
                progressDialog.dismiss();
            }
            Toast.makeText(this.context, this.message, 0).show();
        }
    }

    public static class FontEditRowClick implements View.OnClickListener {
        private Context context;

        FontEditRowClick(Context context) {
            this.context = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showFontEditorDialog(this.context);
        }
    }

    public static class FontResetClick implements DialogInterface.OnClickListener {
        private Context context;

        FontResetClick(Context context) {
            this.context = context;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            SwipeManager.deleteFontFile();
            Toast.makeText(this.context, "已恢复默认，重启输入法生效", 0).show();
        }
    }

    public static class FontUrlDownloadClick implements DialogInterface.OnClickListener {
        private Context context;
        private EditText editText;

        FontUrlDownloadClick(Context context, EditText editText) {
            this.context = context;
            this.editText = editText;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            String strTrim = this.editText.getText().toString().trim();
            boolean zIsEmpty = strTrim.isEmpty();
            Context context = this.context;
            if (zIsEmpty) {
                Toast.makeText(context, "请输入字体URL", 0).show();
                return;
            }
            ProgressDialog progressDialog = new ProgressDialog(context);
            progressDialog.setMessage("正在下载字体...");
            progressDialog.setCancelable(false);
            progressDialog.setButton(-2, "取消", (DialogInterface.OnClickListener) null);
            progressDialog.show();
            progressDialog.getButton(-2).setOnClickListener(new CancelFontDownloadClick((DownloadFontTask) SwipeManager.downloadAndSaveFont(context, strTrim, progressDialog), progressDialog));
        }
    }

    public static class InvalidImageToast implements Runnable {
        private Context context;
        private ProgressDialog dialog;

        InvalidImageToast(Context context, ProgressDialog progressDialog) {
            this.context = context;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            ProgressDialog progressDialog = this.dialog;
            if (progressDialog.isShowing()) {
                progressDialog.dismiss();
            }
            Toast.makeText(this.context, "图片格式不支持（仅支持PNG/GIF/JPG），请检查链接是否直接指向图片", 0).show();
        }
    }

    public static class KeyConfigClearClick implements View.OnClickListener {
        private int keyCode;
        private DialogInterface keyDialog;
        private TextView labelTextView;

        KeyConfigClearClick(int i, TextView textView, DialogInterface dialogInterface) {
            this.keyCode = i;
            this.labelTextView = textView;
            this.keyDialog = dialogInterface;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this.labelTextView.getContext());
            builder.setTitle("清除确认");
            builder.setMessage("确定要清除该按键的全部配置吗？");
            builder.setPositiveButton("确定", new KeySwipeConfigSaveClick(this.keyCode, this.labelTextView, this.keyDialog));
            builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
            builder.show();
        }
    }

    public static class KeyConfigClick implements View.OnClickListener {
        private Context context;
        private int keyCode;
        private TextView labelTextView;
        private TextView symbolTextView;

        KeyConfigClick(Context context, int i, TextView textView, TextView textView2) {
            this.context = context;
            this.keyCode = i;
            this.labelTextView = textView;
            this.symbolTextView = textView2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Context context = this.context;
            int i = this.keyCode;
            TextView textView = this.labelTextView;
            SwipeSettingsUI.symbolTextView = this.symbolTextView;
            SwipeSettingsUI.showKeyConfigDialog(context, i, textView);
        }
    }

    public static class KeyConfigSaveClick implements DialogInterface.OnClickListener {
        private EditText displayEditText;
        private EditText editText;
        private int keyCode;
        private TextView labelTextView;
        private EditText offsetXEditText;
        private EditText offsetYEditText;
        private Spinner spinner;
        private EditText swipeSymbolEditText;

        KeyConfigSaveClick(int i, Spinner spinner, EditText editText, EditText editText2, TextView textView, EditText editText3, EditText editText4, EditText editText5) {
            this.keyCode = i;
            this.spinner = spinner;
            this.editText = editText;
            this.swipeSymbolEditText = editText2;
            this.labelTextView = textView;
            this.displayEditText = editText3;
            this.offsetXEditText = editText4;
            this.offsetYEditText = editText5;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            int i2 = this.keyCode;
            SwipeManager.saveSwipeConfig(AppLaunchSettings.pkgKey(i2), AppLaunchSettings.currentPkg());
            SwipeManager.saveSwipeConfig(AppLaunchSettings.modeKey(i2), AppLaunchSettings.currentMode());
            SwipeManager.saveSwipeConfig(AppLaunchSettings.actKey(i2), AppLaunchSettings.currentActivity());
            SwipeManager.saveSwipeConfig(Integer.toString(this.keyCode), FunctionManager.getActionByIndex(FunctionManager.getActionIndex((String) this.spinner.getSelectedItem())));
            String strTrim = this.editText.getText().toString().trim();
            String str = "label_" + this.keyCode;
            if (strTrim.isEmpty()) {
                strTrim = "none";
            }
            SwipeManager.saveSwipeConfig(str, strTrim);
            String strTrim2 = this.swipeSymbolEditText.getText().toString().trim();
            String str2 = "swipe_symbol_" + this.keyCode;
            if (strTrim2.isEmpty()) {
                strTrim2 = "none";
            }
            SwipeManager.saveSwipeConfig(str2, strTrim2);
            String strTrim3 = this.displayEditText.getText().toString().trim();
            String str3 = "swipe_symbol_display_" + this.keyCode;
            if (strTrim3.isEmpty()) {
                strTrim3 = "none";
            }
            SwipeManager.saveSwipeConfig(str3, strTrim3);
            String strTrim4 = this.offsetXEditText.getText().toString().trim();
            String str4 = "swipe_symbol_offset_x_" + this.keyCode;
            if (strTrim4.isEmpty()) {
                strTrim4 = "none";
            }
            SwipeManager.saveSwipeConfig(str4, strTrim4);
            String strTrim5 = this.offsetYEditText.getText().toString().trim();
            String str5 = "swipe_symbol_offset_y_" + this.keyCode;
            if (strTrim5.isEmpty()) {
                strTrim5 = "none";
            }
            SwipeManager.saveSwipeConfig(str5, strTrim5);
            EditText editText = SwipeSettingsUI.customCommandEditText;
            if (editText != null) {
                String strTrim6 = editText.getText().toString().trim();
                String str6 = "swipe_custom_command_" + this.keyCode;
                if (strTrim6.isEmpty()) {
                    strTrim6 = "none";
                }
                SwipeManager.saveSwipeConfig(str6, strTrim6);
            }
            TextView textView = SwipeSettingsUI.symbolTextView;
            String configValue = SwipeManager.getConfigValue("swipe_symbol_" + this.keyCode);
            if (configValue.equals("none")) {
                String configValue2 = SwipeManager.getConfigValue("swipe_symbol_display_" + this.keyCode);
                if (configValue2.equals("none")) {
                    textView.setVisibility(8);
                } else {
                    textView.setText(configValue2);
                    textView.setVisibility(0);
                }
            } else {
                textView.setText(configValue);
                textView.setVisibility(0);
            }
            TextView textView2 = this.labelTextView;
            if (!SwipeManager.getConfigValue("swipe_custom_command_" + this.keyCode).equals("none")) {
                String configValue3 = SwipeManager.getConfigValue(str);
                if (configValue3.equals("none")) {
                    textView2.setText("指令");
                    return;
                } else {
                    textView2.setText(configValue3);
                    return;
                }
            }
            String configValue4 = SwipeManager.getConfigValue(str);
            if (!configValue4.equals("none")) {
                textView2.setText(configValue4);
                return;
            }
            String configValue5 = SwipeManager.getConfigValue(Integer.toString(this.keyCode));
            if (configValue5.equals("none")) {
                textView2.setText("无");
            } else {
                textView2.setText(FunctionManager.getDisplayName(FunctionManager.getActionIndex(configValue5)));
            }
        }
    }

    public static class KeySwipeConfigSaveClick implements DialogInterface.OnClickListener {
        private int keyCode;
        private DialogInterface keyDialog;
        private TextView labelTextView;

        KeySwipeConfigSaveClick(int i, TextView textView, DialogInterface dialogInterface) {
            this.keyCode = i;
            this.labelTextView = textView;
            this.keyDialog = dialogInterface;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            int i2 = this.keyCode;
            SwipeManager.saveSwipeConfig(AppLaunchSettings.pkgKey(i2), "none");
            SwipeManager.saveSwipeConfig(AppLaunchSettings.modeKey(i2), "none");
            SwipeManager.saveSwipeConfig(AppLaunchSettings.actKey(i2), "none");
            SwipeManager.saveSwipeConfig(Integer.toString(this.keyCode), "none");
            SwipeManager.saveSwipeConfig("label_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_symbol_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_symbol_display_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_symbol_offset_x_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_symbol_offset_y_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_custom_command_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_label_color_light_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_label_color_dark_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_label_size_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_symbol_color_light_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_symbol_color_dark_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_symbol_size_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_label_offset_x_" + this.keyCode, "none");
            SwipeManager.saveSwipeConfig("swipe_label_offset_y_" + this.keyCode, "none");
            SwipeSettingsUI.symbolTextView.setVisibility(8);
            this.labelTextView.setText("无");
            this.keyDialog.dismiss();
        }
    }

    public static class LogoDownloadSuccess implements Runnable {
        private Context context;
        private ProgressDialog dialog;

        LogoDownloadSuccess(Context context, ProgressDialog progressDialog) {
            this.context = context;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            ProgressDialog progressDialog = this.dialog;
            if (progressDialog.isShowing()) {
                progressDialog.dismiss();
            }
            Toast.makeText(this.context, "Logo已保存，重启输入法生效", 0).show();
        }
    }

    public static class LogoEditClick implements View.OnClickListener {
        private Context context;

        LogoEditClick(Context context) {
            this.context = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showLogoEditorDialog(this.context);
        }
    }

    public static class LogoResetClick implements DialogInterface.OnClickListener {
        private Context context;

        LogoResetClick(Context context) {
            this.context = context;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            SwipeManager.deleteLogoFile();
            Toast.makeText(this.context, "已恢复默认，重启输入法生效", 0).show();
        }
    }

    public static class LogoUrlDownloadClick implements DialogInterface.OnClickListener {
        private Context context;
        private EditText editText;

        LogoUrlDownloadClick(Context context, EditText editText) {
            this.context = context;
            this.editText = editText;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            String strTrim = this.editText.getText().toString().trim();
            boolean zIsEmpty = strTrim.isEmpty();
            Context context = this.context;
            if (zIsEmpty) {
                Toast.makeText(context, "请输入图片URL", 0).show();
                return;
            }
            ProgressDialog progressDialog = new ProgressDialog(context);
            progressDialog.setMessage("正在下载...");
            progressDialog.setCancelable(false);
            progressDialog.setButton(-2, "取消", (DialogInterface.OnClickListener) null);
            progressDialog.show();
            progressDialog.getButton(-2).setOnClickListener(new CancelDownloadClick((DownloadLogoTask) SwipeManager.downloadAndSaveLogo(context, strTrim, progressDialog), progressDialog));
        }
    }

    static class MonetPickClick implements View.OnClickListener {
        private final CheckBox check;
        private final Button label;
        private final View preview;
        private final int type;

        MonetPickClick(int i, Button button, View view, CheckBox checkBox) {
            this.type = i;
            this.label = button;
            this.preview = view;
            this.check = checkBox;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String monetToneName;
            String str;
            CheckBox checkBox = this.check;
            if (checkBox != null && !checkBox.isChecked()) {
                checkBox.setChecked(true);
            }
            if (this.type == 0) {
                int i = (ColorSeekBarListener.monetPrefix + 1) % 5;
                ColorSeekBarListener.monetPrefix = i;
                monetToneName = SwipeSettingsUI.getMonetPrefixLabel(i);
                str = "颜色组：";
            } else {
                int i2 = (ColorSeekBarListener.monetTone + 1) % 13;
                ColorSeekBarListener.monetTone = i2;
                monetToneName = SwipeSettingsUI.getMonetToneName(i2);
                str = "亮度：";
            }
            this.label.setText(str + monetToneName + "  >");
            SwipeSettingsUI.setSwatchBackground(this.preview, SwipeSettingsUI.getMonetPreviewColor());
            EditText editText = ColorSeekBarListener.dialogEdit;
            if (editText != null) {
                editText.setText(SwipeSettingsUI.buildMonetToken());
            }
        }
    }

    static class MonetToggleListener implements CompoundButton.OnCheckedChangeListener {
        private final View preview;

        MonetToggleListener(View view) {
            this.preview = view;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            ColorSeekBarListener.monetMode = z;
            if (z) {
                SwipeSettingsUI.setSwatchBackground(this.preview, SwipeSettingsUI.getMonetPreviewColor());
                EditText editText = ColorSeekBarListener.dialogEdit;
                if (editText != null) {
                    editText.setText(SwipeSettingsUI.buildMonetToken());
                    return;
                }
                return;
            }
            int iHSVToColor = Color.HSVToColor(ColorSeekBarListener.currentA, new float[]{ColorSeekBarListener.currentH, ColorSeekBarListener.currentS, ColorSeekBarListener.currentV});
            SwipeSettingsUI.setSwatchBackground(this.preview, iHSVToColor);
            EditText editText2 = ColorSeekBarListener.dialogEdit;
            if (editText2 != null) {
                editText2.setText(SwipeSettingsUI.formatColorHex(iHSVToColor));
            }
        }
    }

    static class PickColorAtCursorClick implements View.OnClickListener {
        private Context context;
        private EditText editText;

        PickColorAtCursorClick(Context context, EditText editText) {
            this.context = context;
            this.editText = editText;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.pickColorAtCursor(this.context, this.editText);
        }
    }

    public static class RestartImeClick implements View.OnClickListener {
        final Context val$context;

        RestartImeClick(Context context) {
            this.val$context = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this.val$context);
            builder.setTitle("重启输入法");
            builder.setMessage("确定要重启输入法吗？");
            builder.setPositiveButton("确定", new RestartImeConfirmClick());
            builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
            builder.show();
        }
    }

    public static class RestartImeConfirmClick implements DialogInterface.OnClickListener {
        RestartImeConfirmClick() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            Process.killProcess(Process.myPid());
        }
    }

    public static class SafHelper {
        public static Activity pendingActivity;
        private static String pendingKind;
        public static ProgressDialog pendingProgress;
        private static TextView pendingStatus;

        public static int dictExportMode(String str) {
            if ("dict_export_full".equals(str)) {
                return 1;
            }
            return "dict_export_raw".equals(str) ? 2 : 0;
        }

        public static int doDictExport(Uri uri, String str) throws IOException {
            try {
                ContentResolver contentResolver = IAppGlobals.a.getContext().getContentResolver();
                ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = contentResolver.openFileDescriptor(uri, "w");
                if (parcelFileDescriptorOpenFileDescriptor == null) {
                    return -1;
                }
                int iExportUserDictToFd = NativeManager.exportUserDictToFd(parcelFileDescriptorOpenFileDescriptor.getFd(), dictExportMode(str));
                parcelFileDescriptorOpenFileDescriptor.close();
                if (iExportUserDictToFd < 0) {
                    DocumentsContract.deleteDocument(contentResolver, uri);
                }
                return iExportUserDictToFd;
            } catch (Exception e) {
                return -1;
            }
        }

        public static int doDictImport(Uri uri) throws IOException {
            try {
                ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = IAppGlobals.a.getContext().getContentResolver().openFileDescriptor(uri, "r");
                if (parcelFileDescriptorOpenFileDescriptor == null) {
                    return -1;
                }
                int iImportUserDictFromFd = NativeManager.importUserDictFromFd(parcelFileDescriptorOpenFileDescriptor.getFd(), false, 1);
                parcelFileDescriptorOpenFileDescriptor.close();
                return iImportUserDictFromFd;
            } catch (Exception e) {
                return -1;
            }
        }

        private static Activity getActivity(Context context) {
            while (context != null) {
                if (context instanceof Activity) {
                    return (Activity) context;
                }
                if (!(context instanceof ContextWrapper)) {
                    return null;
                }
                context = ((ContextWrapper) context).getBaseContext();
            }
            return null;
        }

        public static String getConfigFileContent() {
            try {
                return readStreamAsString(new FileInputStream(getConfigFilePath()));
            } catch (Exception e) {
                return "";
            }
        }

        private static String getConfigFilePath() {
            return new File(IAppGlobals.a.getContext().getFilesDir().getParentFile(), "shared_prefs/swipe_preferences.xml").getAbsolutePath();
        }

        public static String getConfigStatusText() {
            File file = new File(getConfigFilePath());
            return !file.exists() ? "配置文件不存在" : "配置文件大小：" + file.length() + " 字节";
        }

        public static String handleResult(Intent intent) {
            if (intent == null || intent.getData() == null) {
                return null;
            }
            Uri data = intent.getData();
            String kind = pendingKind;
            pendingKind = null;
            TextView statusView = pendingStatus;
            pendingStatus = null;
            if (kind == null) {
                return null;
            }
            if (kind.startsWith("dict_export")) {
                startDictJob(data, kind);
                return "正在导出词库…";
            }
            if (kind.equals("dict_import")) {
                startDictJob(data, kind);
                return "正在导入词库…";
            }
            String defaultStatus = "已设置（立即生效）";
            try {
                String targetPath;
                boolean exported = false;
                if (kind.equals("config_export")) {
                    targetPath = getConfigFilePath();
                    FileInputStream in = new FileInputStream(targetPath);
                    OutputStream out = IAppGlobals.a.getContext().getContentResolver().openOutputStream(data);
                    copyStream(in, out, 8192);
                    exported = true;
                } else if (kind.startsWith("file_export:")) {
                    targetPath = IAppGlobals.a.getContext().getFilesDir().getParentFile().getAbsolutePath()
                            + "/" + kind.substring(12);
                    FileInputStream in = new FileInputStream(targetPath);
                    OutputStream out = IAppGlobals.a.getContext().getContentResolver().openOutputStream(data);
                    copyStream(in, out, 8192);
                    exported = true;
                } else if (kind.startsWith("file_import:")) {
                    String subPath = kind.substring(12);
                    if (!subPath.endsWith("/")) {
                        return null;
                    }
                    String displayName = "import.bin";
                    android.database.Cursor cursor = IAppGlobals.a.getContext().getContentResolver()
                            .query(data, new String[]{"_display_name"}, null, null, null);
                    if (cursor != null) {
                        try {
                            if (cursor.moveToFirst()) {
                                displayName = cursor.getString(0);
                            }
                        } finally {
                            cursor.close();
                        }
                    }
                    String baseDir = IAppGlobals.a.getContext().getFilesDir().getParentFile().getAbsolutePath();
                    targetPath = baseDir + "/" + subPath.substring(0, subPath.length() - 1) + "/" + displayName;
                    InputStream in = IAppGlobals.a.getContext().getContentResolver().openInputStream(data);
                    FileOutputStream out = new FileOutputStream(targetPath);
                    copyStream(in, out, 4096);
                } else {
                    if (kind.startsWith("toolbar_icon_")) {
                        targetPath = targetPathFor(kind);
                        InputStream in = IAppGlobals.a.getContext().getContentResolver().openInputStream(data);
                        FileOutputStream out = new FileOutputStream(targetPath);
                        copyStream(in, out, 4096);
                        SwipeManager.saveSwipeConfig("toolbar_btn_" + kind.substring(13) + "_icon", targetPath);
                        if (toolbarIconEditText != null) {
                            toolbarIconEditText.setText(targetPath);
                        }
                        if (statusView != null) {
                            statusView.setText("已设置（立即生效）");
                        }
                        toast(IAppGlobals.a.getContext(), "已设置侧栏图标");
                        return targetPath;
                    }
                    if (kind.equals("config_import")) {
                        targetPath = targetPathFor(kind);
                        String content = readStreamAsString(IAppGlobals.a.getContext().getContentResolver().openInputStream(data));
                        if (!isValidConfigContent(content)) {
                            toast(IAppGlobals.a.getContext(), "不是有效的配置文件（缺少 initialized=true），已取消导入");
                            return null;
                        }
                        FileOutputStream out = new FileOutputStream(targetPath);
                        out.write(content.getBytes());
                        out.close();
                    } else {
                        targetPath = targetPathFor(kind);
                        InputStream in = IAppGlobals.a.getContext().getContentResolver().openInputStream(data);
                        FileOutputStream out = new FileOutputStream(targetPath);
                        copyStream(in, out, 4096);
                    }
                }
                if (kind.equals("custom_font")) {
                    boolean validFont;
                    try {
                        FileInputStream in = new FileInputStream(targetPath);
                        byte[] header = new byte[4];
                        in.read(header);
                        in.close();
                        validFont = (header[0] == 0 && header[1] == 1 && header[2] == 0 && header[3] == 0)
                                || (header[0] == 79 && header[1] == 84 && header[2] == 84 && header[3] == 79);
                    } catch (Exception e) {
                        validFont = false;
                    }
                    if (!validFont) {
                        SwipeManager.deleteFontFile();
                        if (statusView != null) {
                            statusView.setText("未设置");
                        }
                        toast(IAppGlobals.a.getContext(), "不是有效的字体文件");
                        return null;
                    }
                }
                if (!exported && kind.startsWith("sound")) {
                    ThemeManager.loadCustomSounds(IAppGlobals.a.getContext());
                }
                if (statusView != null) {
                    if (kind.startsWith("config")) {
                        defaultStatus = getConfigStatusText();
                    } else if (!kind.startsWith("sound")) {
                        defaultStatus = kind.equals("wallpaper_bg") ? "已设置（重新打开键盘生效）" : "已设置（重启输入法生效）";
                    }
                    statusView.setText(defaultStatus);
                }
                Context context = IAppGlobals.a.getContext();
                if (exported) {
                    if (kind.startsWith("file_export:")) {
                        toast(context, "文件已导出");
                    } else {
                        toast(context, "已导出配置文件");
                    }
                } else if (kind.equals("config_import")) {
                    toast(context, "已导入配置文件（重启输入法生效）");
                } else if (kind.startsWith("file_import:")) {
                    toast(context, "文件已导入私有目录");
                } else {
                    toast(context, "已导入本地文件：" + targetPath);
                }
                return targetPath;
            } catch (Exception e) {
                toast(IAppGlobals.a.getContext(), "操作失败，请重试");
                return null;
            }
        }

        private static void copyStream(InputStream in, OutputStream out, int bufferSize) throws IOException {
            try {
                byte[] buffer = new byte[bufferSize];
                int read;
                while ((read = in.read(buffer)) != -1) {
                    out.write(buffer, 0, read);
                }
            } finally {
                try {
                    out.close();
                } catch (Exception ignored) {
                }
                try {
                    in.close();
                } catch (Exception ignored) {
                }
            }
        }

        public static boolean isValidConfigContent(String str) {
            return str.contains("name=\"initialized\"") && str.contains(">true<");
        }

        public static void launch(Context context, String str, TextView textView) {
            pendingKind = str;
            pendingStatus = textView;
            Activity activity = getActivity(context);
            if (activity != null) {
                String str2 = "application/octet-stream";
                if (str.startsWith("file_export:")) {
                    Intent intent = new Intent("android.intent.action.CREATE_DOCUMENT");
                    intent.addCategory("android.intent.category.OPENABLE");
                    intent.setType("application/octet-stream");
                    int iLastIndexOf = str.lastIndexOf(47);
                    if (iLastIndexOf < 0) {
                        iLastIndexOf = 11;
                    }
                    intent.putExtra("android.intent.extra.TITLE", str.substring(iLastIndexOf + 1));
                    activity.startActivityForResult(intent, 5001);
                    return;
                }
                if (str.startsWith("file_import:")) {
                    Intent intent2 = new Intent("android.intent.action.OPEN_DOCUMENT");
                    intent2.addCategory("android.intent.category.OPENABLE");
                    intent2.setType("*/*");
                    activity.startActivityForResult(intent2, 5001);
                    return;
                }
                Intent intent3 = (str.equals("config_export") || str.startsWith("dict_export")) ? new Intent("android.intent.action.CREATE_DOCUMENT") : new Intent("android.intent.action.OPEN_DOCUMENT");
                intent3.addCategory("android.intent.category.OPENABLE");
                if (str.equals("config_export")) {
                    str2 = "text/xml";
                } else if (str.equals("config_import")) {
                    str2 = "*/*";
                } else if (!str.equals("dict_export_raw")) {
                    str2 = str.startsWith("dict_") ? "text/plain" : (str.equals("custom_font") || str.equals("wallpaper_bg")) ? "*/*" : str.startsWith("sound") ? "audio/*" : "image/*";
                }
                intent3.setType(str2);
                if (str.equals("config_export")) {
                    intent3.putExtra("android.intent.extra.TITLE", "swipe_preferences.xml");
                } else if (str.startsWith("dict_export")) {
                    intent3.putExtra("android.intent.extra.TITLE", str.equals("dict_export_full") ? "user_dict_full.txt" : str.equals("dict_export_raw") ? "usr.dat" : "user_dict.txt");
                }
                activity.startActivityForResult(intent3, 5001);
            }
        }

        public static String readStreamAsString(InputStream inputStream) throws IOException {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                while (true) {
                    int i = inputStream.read(bArr);
                    if (i == -1) {
                        inputStream.close();
                        return byteArrayOutputStream.toString();
                    }
                    byteArrayOutputStream.write(bArr, 0, i);
                }
            } catch (Exception e) {
                return "";
            }
        }

        public static boolean saveConfigFileContent(String str) throws IOException {
            if (!isValidConfigContent(str)) {
                return false;
            }
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(getConfigFilePath());
                fileOutputStream.write(str.getBytes());
                fileOutputStream.close();
                return true;
            } catch (Exception e) {
                return false;
            }
        }

        public static void showDictRestartDialog(int i) {
            Context context = pendingActivity;
            if (context == null) {
                context = IAppGlobals.a.getContext();
            }
            AlertDialog.Builder builder = new AlertDialog.Builder(context);
            builder.setTitle("词库导入完成");
            builder.setMessage("新增/更新 " + i + " 条。\n\n词库只在输入法启动时读取一次，必须重启才能生效。");
            builder.setCancelable(false);
            builder.setPositiveButton("立即重启", new RestartImeConfirmClick());
            builder.show();
        }

        public static void startDictJob(Uri uri, String str) {
            Activity activity = pendingActivity;
            if (activity == null) {
                activity = (Activity) IAppGlobals.a.getContext();
            }
            if (activity != null) {
                ProgressDialog progressDialog = new ProgressDialog(activity);
                progressDialog.setMessage("dict_import".equals(str) ? "正在导入用户词库…" : "正在导出用户词库…");
                progressDialog.setIndeterminate(true);
                progressDialog.setCancelable(false);
                progressDialog.show();
                pendingProgress = progressDialog;
            }
            new Thread(new DictJobTask(activity, uri, str)).start();
        }

        private static String targetPathFor(String str) {
            return str.equals("config_import") ? getConfigFilePath() : new File(IAppGlobals.a.getContext().getFilesDir(), str).getAbsolutePath();
        }

        public static void toast(Context context, String str) {
            Toast.makeText(context, str, 1).show();
        }
    }

    public static class SafLaunchClick implements View.OnClickListener {
        private Context context;
        private String kind;
        private TextView statusView;

        SafLaunchClick(Context context, String str, TextView textView) {
            this.context = context;
            this.kind = str;
            this.statusView = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SafHelper.launch(this.context, this.kind, this.statusView);
        }
    }

    static class SectionToggleClick implements View.OnClickListener {
        final TextView val$arrow;
        final LinearLayout val$content;

        SectionToggleClick(LinearLayout linearLayout, TextView textView) {
            this.val$content = linearLayout;
            this.val$arrow = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int visibility = this.val$content.getVisibility();
            LinearLayout linearLayout = this.val$content;
            if (visibility == 8) {
                linearLayout.setVisibility(0);
                this.val$arrow.setRotation(0.0f);
            } else {
                linearLayout.setVisibility(8);
                this.val$arrow.setRotation(90.0f);
            }
        }
    }

    public static class SettingSpinnerListener implements AdapterView.OnItemSelectedListener {
        private String configKey;

        SettingSpinnerListener(String str) {
            this.configKey = str;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView adapterView, View view, int i, long j) throws NumberFormatException {
            String actionByIndex = (String) ((Spinner) adapterView).getSelectedItem();
            if (actionByIndex.equals("无")) {
                actionByIndex = "none";
            } else {
                int actionIndex = FunctionManager.getActionIndex(actionByIndex);
                if (actionIndex >= 0) {
                    actionByIndex = FunctionManager.getActionByIndex(actionIndex);
                }
            }
            SwipeManager.saveSwipeConfig(this.configKey, actionByIndex);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView adapterView) {
        }
    }

    public static class SoundDownloadSuccess implements Runnable {
        private Context context;
        private ProgressDialog dialog;
        private int ordinal;

        SoundDownloadSuccess(Context context, ProgressDialog progressDialog, int i) {
            this.context = context;
            this.dialog = progressDialog;
            this.ordinal = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            ThemeManager.loadCustomSounds(this.context);
            ProgressDialog progressDialog = this.dialog;
            if (progressDialog.isShowing()) {
                progressDialog.dismiss();
            }
            Toast.makeText(this.context, "按键音" + this.ordinal + "已保存，立即生效", 0).show();
        }
    }

    public static class SoundEditRowClick implements View.OnClickListener {
        private Context context;
        private int ordinal;

        SoundEditRowClick(Context context, int i) {
            this.context = context;
            this.ordinal = i;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showSoundEditorDialog(this.context, this.ordinal);
        }
    }

    public static class SoundResetClick implements DialogInterface.OnClickListener {
        private Context context;
        private int ordinal;

        SoundResetClick(Context context, int i) {
            this.context = context;
            this.ordinal = i;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            SwipeManager.deleteSoundFile(this.ordinal);
            ThemeManager.loadCustomSounds(this.context);
            Toast.makeText(this.context, "已恢复默认音效，立即生效", 0).show();
        }
    }

    public static class SoundUrlDownloadClick implements DialogInterface.OnClickListener {
        private Context context;
        private EditText editText;
        private int ordinal;

        SoundUrlDownloadClick(Context context, int i, EditText editText) {
            this.context = context;
            this.ordinal = i;
            this.editText = editText;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            String strTrim = this.editText.getText().toString().trim();
            boolean zIsEmpty = strTrim.isEmpty();
            Context context = this.context;
            if (zIsEmpty) {
                Toast.makeText(context, "请输入音频URL", 0).show();
                return;
            }
            ProgressDialog progressDialog = new ProgressDialog(context);
            progressDialog.setMessage("正在下载...");
            progressDialog.setCancelable(false);
            progressDialog.setButton(-2, "取消", (DialogInterface.OnClickListener) null);
            progressDialog.show();
            progressDialog.getButton(-2).setOnClickListener(new CancelSoundDownloadClick((DownloadSoundTask) SwipeManager.downloadAndSaveSound(context, strTrim, this.ordinal, progressDialog), progressDialog));
        }
    }

    static class SwitchConfigListener implements CompoundButton.OnCheckedChangeListener {
        private String configKey;
        private Runnable onEnable;

        SwitchConfigListener(String str) {
            this.configKey = str;
        }

        SwitchConfigListener(String str, Runnable runnable) {
            this.configKey = str;
            this.onEnable = runnable;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) throws NumberFormatException {
            SwipeManager.saveSwipeConfig(this.configKey, z ? "true" : "none");
            if (!z || this.onEnable == null) {
                return;
            }
            this.onEnable.run();
        }
    }

    static class TextEditorConfirmClick implements DialogInterface.OnClickListener {
        private EditText editText;

        TextEditorConfirmClick(EditText editText) {
            this.editText = editText;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            SwipeManager.writeColorConf(this.editText.getText().toString());
            SwipeManager.applySkinColorOverrides();
        }
    }

    static class TextEditorRowClick implements View.OnClickListener {
        private Context context;
        private String key;

        TextEditorRowClick(Context context, String str) {
            this.context = context;
            this.key = str;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showTextEditorDialog(this.context, this.key);
        }
    }

    public static class ToolbarAddButtonClick implements View.OnClickListener {
        private Context ctx;

        public ToolbarAddButtonClick(Context context) {
            this.ctx = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            for (int i = 1; i <= 12; i++) {
                String configValue = SwipeManager.getConfigValue(SwipeSettingsUI.toolbarBtnKey(i, "_func"));
                String configValue2 = SwipeManager.getConfigValue(SwipeSettingsUI.toolbarBtnKey(i, "_text"));
                String configValue3 = SwipeManager.getConfigValue(SwipeSettingsUI.toolbarBtnKey(i, "_icon"));
                if (configValue.equals("none") && configValue2.equals("none") && configValue3.equals("none")) {
                    SwipeSettingsUI.showToolbarButtonDialog(this.ctx, i);
                    return;
                }
            }
            Toast.makeText(this.ctx, "工具条按钮已满（最多12个），请先清除不需要的按钮", 1).show();
        }
    }

    public static class ToolbarBtnClearClick implements DialogInterface.OnClickListener {
        private Context ctx;
        private int idx;

        public ToolbarBtnClearClick(Context context, int i) {
            this.ctx = context;
            this.idx = i;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            String configValue = SwipeManager.getConfigValue(SwipeSettingsUI.toolbarBtnKey(this.idx, "_icon"));
            String[] strArr = {"_func", "_text", "_icon", "_ox", "_oy", "_tsize", "_tcolor", "_tcolor_dark", "_bgcolor", "_bgcolor_dark", "_radius"};
            for (int i2 = 0; i2 < 11; i2++) {
                SwipeManager.saveSwipeConfig(SwipeSettingsUI.toolbarBtnKey(this.idx, strArr[i2]), "none");
            }
            if (!configValue.equals("none") && configValue.length() > 0) {
                File file = configValue.charAt(0) != '/' ? new File(this.ctx.getFilesDir(), configValue) : new File(configValue);
                try {
                    if (file.exists()) {
                        file.delete();
                    }
                } catch (Throwable th) {
                }
            }
            SwipeSettingsUI.refreshToolbarPreview();
            InputViewRoot inputViewRoot = CustomToolbar.inst;
            if (inputViewRoot != null) {
                CustomToolbar.rebuild(inputViewRoot);
            }
            Toast.makeText(this.ctx, "已清除该按钮", 0).show();
        }
    }

    public static class ToolbarBtnClearConfirmClick implements View.OnClickListener, DialogInterface.OnClickListener {
        private final DialogInterface configDialog;
        private final Context ctx;
        private final int idx;

        public ToolbarBtnClearConfirmClick(Context context, int i, DialogInterface dialogInterface) {
            this.ctx = context;
            this.idx = i;
            this.configDialog = dialogInterface;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            DialogInterface dialogInterface2 = this.configDialog;
            if (dialogInterface2 != null) {
                dialogInterface2.dismiss();
            }
            new ToolbarBtnClearClick(this.ctx, this.idx).onClick(dialogInterface, i);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this.ctx);
            builder.setTitle("清除确认");
            builder.setMessage("确定要清除该按钮的全部配置吗？");
            builder.setPositiveButton("确定", this);
            builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
            builder.show();
        }
    }

    public static class ToolbarBtnSaveClick implements DialogInterface.OnClickListener {
        private EditText cmdEt;
        private Context ctx;
        private EditText iconEt;
        private int idx;
        private EditText oxEt;
        private EditText oyEt;
        private Spinner spinner;
        private EditText textEt;

        public ToolbarBtnSaveClick(Context context, int i, Spinner spinner, EditText editText, EditText editText2, EditText editText3, EditText editText4, EditText editText5) {
            this.ctx = context;
            this.idx = i;
            this.spinner = spinner;
            this.cmdEt = editText;
            this.textEt = editText2;
            this.iconEt = editText3;
            this.oxEt = editText4;
            this.oyEt = editText5;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            String strTrim = this.cmdEt.getText().toString().trim();
            SwipeManager.saveSwipeConfig(SwipeSettingsUI.toolbarBtnKey(this.idx, "_func"), strTrim.isEmpty() ? FunctionManager.getActionByIndex(FunctionManager.getActionIndex((String) this.spinner.getSelectedItem())) : "cmd:" + strTrim);
            String str = SwipeSettingsUI.toolbarBtnKey(this.idx, "_text");
            String strTrim2 = this.textEt.getText().toString().trim();
            if (strTrim2.isEmpty()) {
                strTrim2 = "none";
            }
            SwipeManager.saveSwipeConfig(str, strTrim2);
            String str2 = SwipeSettingsUI.toolbarBtnKey(this.idx, "_icon");
            String strTrim3 = this.iconEt.getText().toString().trim();
            if (strTrim3.isEmpty()) {
                strTrim3 = "none";
            }
            if (strTrim3.equals("none")) {
                String configValue = SwipeManager.getConfigValue(str2);
                if (!configValue.equals("none") && configValue.length() > 0) {
                    File file = configValue.charAt(0) != '/' ? new File(this.ctx.getFilesDir(), configValue) : new File(configValue);
                    try {
                        if (file.exists()) {
                            file.delete();
                        }
                    } catch (Throwable th) {
                    }
                }
            }
            SwipeManager.saveSwipeConfig(str2, strTrim3);
            String str3 = SwipeSettingsUI.toolbarBtnKey(this.idx, "_ox");
            String strTrim4 = this.oxEt.getText().toString().trim();
            if (strTrim4.isEmpty()) {
                strTrim4 = "none";
            }
            SwipeManager.saveSwipeConfig(str3, strTrim4);
            String str4 = SwipeSettingsUI.toolbarBtnKey(this.idx, "_oy");
            String strTrim5 = this.oyEt.getText().toString().trim();
            if (strTrim5.isEmpty()) {
                strTrim5 = "none";
            }
            SwipeManager.saveSwipeConfig(str4, strTrim5);
            EditText editText = SwipeSettingsUI.toolbarSizeEditText;
            if (editText != null) {
                String strTrim6 = editText.getText().toString().trim();
                if (strTrim6.isEmpty()) {
                    strTrim6 = "none";
                }
                SwipeManager.saveSwipeConfig(SwipeSettingsUI.toolbarBtnKey(this.idx, "_tsize"), strTrim6);
            }
            EditText editText2 = SwipeSettingsUI.toolbarIconSizeEditText;
            if (editText2 != null) {
                String strTrim7 = editText2.getText().toString().trim();
                if (strTrim7.isEmpty()) {
                    strTrim7 = "none";
                }
                SwipeManager.saveSwipeConfig(SwipeSettingsUI.toolbarBtnKey(this.idx, "_isize"), strTrim7);
            }
            EditText editText3 = SwipeSettingsUI.toolbarColorLightEditText;
            if (editText3 != null) {
                String strTrim8 = editText3.getText().toString().trim();
                if (strTrim8.isEmpty()) {
                    strTrim8 = "none";
                }
                SwipeManager.saveSwipeConfig(SwipeSettingsUI.toolbarBtnKey(this.idx, "_tcolor"), strTrim8);
            }
            EditText editText4 = SwipeSettingsUI.toolbarColorDarkEditText;
            if (editText4 != null) {
                String strTrim9 = editText4.getText().toString().trim();
                if (strTrim9.isEmpty()) {
                    strTrim9 = "none";
                }
                SwipeManager.saveSwipeConfig(SwipeSettingsUI.toolbarBtnKey(this.idx, "_tcolor_dark"), strTrim9);
            }
            EditText editText5 = SwipeSettingsUI.toolbarRadiusEditText;
            if (editText5 != null) {
                String strTrim10 = editText5.getText().toString().trim();
                SwipeManager.saveSwipeConfig(SwipeSettingsUI.toolbarBtnKey(this.idx, "_radius"), strTrim10.isEmpty() ? "none" : strTrim10);
            }
            SwipeSettingsUI.refreshToolbarPreview();
            InputViewRoot inputViewRoot = CustomToolbar.inst;
            if (inputViewRoot != null) {
                CustomToolbar.rebuild(inputViewRoot);
            }
            Toast.makeText(this.ctx, "已保存，工具条已即时更新", 0).show();
        }
    }

    public static class ToolbarEnabledListener implements CompoundButton.OnCheckedChangeListener {
        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) throws NumberFormatException {
            SwipeManager.saveSwipeConfig("toolbar_enabled", z ? "true" : "none");
            InputViewRoot inputViewRoot = CustomToolbar.inst;
            if (inputViewRoot != null) {
                CustomToolbar.rebuild(inputViewRoot);
            }
        }
    }

    public static class ToolbarIconClearClick implements View.OnClickListener {
        private final EditText iconEt;
        private final TextView stateText;

        public ToolbarIconClearClick(EditText editText, TextView textView) {
            this.iconEt = editText;
            this.stateText = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            EditText editText = this.iconEt;
            if (editText != null) {
                editText.setText("");
            }
            TextView textView = this.stateText;
            if (textView != null) {
                textView.setText("按钮图标（未设置）");
            }
        }
    }

    public static class ToolbarPositionClick implements View.OnClickListener {
        private Context ctx;
        private TextView valueTv;

        public ToolbarPositionClick(Context context, TextView textView) {
            this.ctx = context;
            this.valueTv = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Context context = this.ctx;
            AlertDialog.Builder builder = new AlertDialog.Builder(context);
            builder.setTitle("选择侧栏位置");
            builder.setItems(new String[]{"顶部", "底部", "左侧", "右侧"}, new ToolbarPositionPickClick(context, this.valueTv));
            builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
            builder.show();
        }
    }

    public static class ToolbarPositionPickClick implements DialogInterface.OnClickListener {
        private Context ctx;
        private TextView valueTv;

        public ToolbarPositionPickClick(Context context, TextView textView) {
            this.ctx = context;
            this.valueTv = textView;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            String str;
            String str2;
            switch (i) {
                case 0:
                    str = "top";
                    str2 = "顶部";
                    break;
                case 1:
                    str = "bottom";
                    str2 = "底部";
                    break;
                case 2:
                    str = "left";
                    str2 = "左侧";
                    break;
                case 3:
                    str = "right";
                    str2 = "右侧";
                    break;
                default:
                    return;
            }
            SwipeManager.saveSwipeConfig("toolbar_position", str);
            this.valueTv.setText(str2 + " ▶");
            InputViewRoot inputViewRoot = CustomToolbar.inst;
            if (inputViewRoot != null) {
                CustomToolbar.rebuild(inputViewRoot);
            }
        }
    }

    public static class ToolbarPreviewButtonClick implements View.OnClickListener {
        private Context ctx;
        private int idx;

        public ToolbarPreviewButtonClick(Context context, int i) {
            this.ctx = context;
            this.idx = i;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showToolbarButtonDialog(this.ctx, this.idx);
        }
    }

    public static class ToolbarPreviewButtonLongClick implements View.OnLongClickListener {
        private Context ctx;
        private int idx;

        public ToolbarPreviewButtonLongClick(Context context, int i) {
            this.ctx = context;
            this.idx = i;
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            SwipeSettingsUI.showToolbarSortMenu(this.ctx, this.idx);
            return true;
        }
    }

    public static class ToolbarSortMenuClick implements DialogInterface.OnClickListener {
        private Context ctx;
        private int idx;

        public ToolbarSortMenuClick(Context context, int i) {
            this.ctx = context;
            this.idx = i;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) throws NumberFormatException {
            Context context = this.ctx;
            int i2 = this.idx;
            if (i == 1) {
                int i3 = SwipeSettingsUI.toolbarNeighborSlot(i2, -1);
                if (i3 == 0) {
                    Toast.makeText(context, "已经在最左边", 0).show();
                    return;
                }
                SwipeSettingsUI.swapToolbarSlots(i2, i3);
            } else {
                if (i != 2) {
                    SwipeSettingsUI.showToolbarButtonDialog(context, i2);
                    return;
                }
                int i4 = SwipeSettingsUI.toolbarNeighborSlot(i2, 1);
                if (i4 == 0) {
                    Toast.makeText(context, "已经在最右边", 0).show();
                    return;
                }
                SwipeSettingsUI.swapToolbarSlots(i2, i4);
            }
            SwipeSettingsUI.refreshToolbarPreview();
            InputViewRoot inputViewRoot = CustomToolbar.inst;
            if (inputViewRoot != null) {
                CustomToolbar.rebuild(inputViewRoot);
            }
            Toast.makeText(context, "已移动，工具条已即时更新", 0).show();
        }
    }

    static class UnusedTextWatcher implements TextWatcher {
        private final String defaultColor;
        private final String key;
        private final View preview;

        UnusedTextWatcher(String str, View view, String str2) {
            this.key = str;
            this.preview = view;
            this.defaultColor = str2;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) throws NumberFormatException {
            int color;
            String string = editable.toString();
            SwipeManager.saveSwipeConfig(this.key, string);
            if (string.isEmpty()) {
                string = this.defaultColor;
            }
            try {
                color = Color.parseColor(SwipeManager.resolveMonetColor(string));
            } catch (Exception e) {
                color = -16777216;
            }
            SwipeSettingsUI.setSwatchBackground(this.preview, color);
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }
    }

    public static class WallpaperDownloadSuccess implements Runnable {
        private Context context;
        private ProgressDialog dialog;

        WallpaperDownloadSuccess(Context context, ProgressDialog progressDialog) {
            this.context = context;
            this.dialog = progressDialog;
        }

        @Override // java.lang.Runnable
        public void run() {
            ProgressDialog progressDialog = this.dialog;
            if (progressDialog.isShowing()) {
                progressDialog.dismiss();
            }
            Toast.makeText(this.context, "壁纸已保存，重新打开键盘即可生效", 0).show();
        }
    }

    public static class WallpaperEditRowClick implements View.OnClickListener {
        private Context context;

        WallpaperEditRowClick(Context context) {
            this.context = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showWallpaperEditorDialog(this.context);
        }
    }

    public static class WallpaperResetClick implements DialogInterface.OnClickListener {
        private Context context;

        WallpaperResetClick(Context context) {
            this.context = context;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            SwipeManager.deleteWallpaperFile();
            Toast.makeText(this.context, "已恢复默认，重新打开键盘即可生效", 0).show();
        }
    }

    public static class WallpaperUrlDownloadClick implements DialogInterface.OnClickListener {
        private Context context;
        private EditText editText;

        WallpaperUrlDownloadClick(Context context, EditText editText) {
            this.context = context;
            this.editText = editText;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            String strTrim = this.editText.getText().toString().trim();
            boolean zIsEmpty = strTrim.isEmpty();
            Context context = this.context;
            if (zIsEmpty) {
                Toast.makeText(context, "请输入图片URL", 0).show();
                return;
            }
            ProgressDialog progressDialog = new ProgressDialog(context);
            progressDialog.setMessage("正在下载...");
            progressDialog.setCancelable(false);
            progressDialog.setButton(-2, "取消", (DialogInterface.OnClickListener) null);
            progressDialog.show();
            progressDialog.getButton(-2).setOnClickListener(new CancelWallpaperDownloadClick((DownloadWallpaperTask) SwipeManager.downloadAndSaveWallpaper(context, strTrim, progressDialog), progressDialog));
        }
    }

    static class WebServerCopyClick implements DialogInterface.OnClickListener {
        private final Context context;

        WebServerCopyClick(Context context) {
            this.context = context;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            String primaryUrl = WebServer.getPrimaryUrl();
            Context context = this.context;
            if (primaryUrl == null) {
                Toast.makeText(context, "服务器未启动", 0).show();
                return;
            }
            try {
                ((ClipboardManager) context.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("dbi-web", primaryUrl));
                Toast.makeText(this.context, "地址已复制", 0).show();
            } catch (Throwable th) {
                Toast.makeText(this.context, "复制失败：" + th, 1).show();
            }
        }
    }

    static class WebServerOpenClick implements DialogInterface.OnClickListener {
        private final Context context;

        WebServerOpenClick(Context context) {
            this.context = context;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            String loopbackUrl = WebServer.getLoopbackUrl();
            if (loopbackUrl == null) {
                loopbackUrl = WebServer.getPrimaryUrl();
            }
            if (loopbackUrl == null) {
                Toast.makeText(this.context, "服务器未启动", 0).show();
                return;
            }
            try {
                Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(loopbackUrl));
                intent.addFlags(268435456);
                this.context.startActivity(intent);
            } catch (Throwable th) {
                Toast.makeText(this.context, "打开失败：" + th, 1).show();
            }
        }
    }

    public static class WebServerSettingsClick implements View.OnClickListener {
        private final Context context;

        WebServerSettingsClick(Context context) {
            this.context = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SwipeSettingsUI.showWebServerDialog(this.context);
        }
    }

    public static class WebServerToggleListener implements CompoundButton.OnCheckedChangeListener {
        private final Context context;
        private final EditText status;
        private final SwitchMaterial sw;

        WebServerToggleListener(Context context, SwitchMaterial switchMaterial, EditText editText) {
            this.context = context;
            this.sw = switchMaterial;
            this.status = editText;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (!z) {
                WebServer.stop();
            } else if (WebServer.start(this.context) == null) {
                Toast.makeText(this.context, "启动失败：没有可用端口", 1).show();
                compoundButton.setOnCheckedChangeListener(null);
                compoundButton.setChecked(false);
                compoundButton.setOnCheckedChangeListener(this);
                this.status.setText(SwipeSettingsUI.webServerStatusText());
                return;
            }
            this.status.setText(SwipeSettingsUI.webServerStatusText());
        }
    }

    private static void addColorBlockCell(LinearLayout linearLayout, Context context, String str, String str2) {
        int color;
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(1);
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int iApplyDimension = (int) TypedValue.applyDimension(1, 30.0f, displayMetrics);
        int iApplyDimension2 = (int) TypedValue.applyDimension(1, 5.0f, displayMetrics);
        View view = new View(context);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iApplyDimension, iApplyDimension);
        layoutParams.setMargins(iApplyDimension2, iApplyDimension2, iApplyDimension2, iApplyDimension2);
        view.setLayoutParams(layoutParams);
        view.setClickable(true);
        String swipeConfigRaw = SwipeManager.getSwipeConfigRaw(str);
        if (swipeConfigRaw.equals("none")) {
            swipeConfigRaw = str2;
        }
        try {
            color = Color.parseColor(SwipeManager.resolveMonetColor(swipeConfigRaw));
        } catch (Exception e) {
            color = -16777216;
        }
        setSwatchBackground(view, color);
        linearLayout2.addView(view);
        linearLayout.addView(linearLayout2);
        view.setOnClickListener(new ColorBlockClick(str, view, str2));
    }

    private static void addColorSeekBar(LinearLayout linearLayout, Context context, String str, View view, int i) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(14.0f);
        textView.setPadding(16, 8, 16, 8);
        linearLayout.addView(textView);
        SeekBar seekBar = new SeekBar(context);
        seekBar.setMax(i);
        if (str.equals("色相 (Hue)")) {
            seekBar.setProgress((int) ColorSeekBarListener.currentH);
        } else if (str.equals("饱和度 (Saturation)")) {
            seekBar.setProgress((int) (ColorSeekBarListener.currentS * 100.0f));
        } else if (str.equals("亮度 (Value)")) {
            seekBar.setProgress((int) (ColorSeekBarListener.currentV * 100.0f));
        } else {
            seekBar.setProgress(ColorSeekBarListener.currentA);
        }
        seekBar.setOnSeekBarChangeListener(new ColorSeekBarListener(seekBar, view, str));
        setupSeekBarBackground(seekBar, str);
        linearLayout.addView(seekBar);
    }

    private static void addDialogColorBlock(LinearLayout linearLayout, Context context, String str, String str2) {
        int color;
        int iApplyDimension = (int) TypedValue.applyDimension(1, 24.0f, context.getResources().getDisplayMetrics());
        View view = new View(context);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iApplyDimension, iApplyDimension);
        layoutParams.rightMargin = iApplyDimension / 3;
        view.setLayoutParams(layoutParams);
        view.setClickable(true);
        String configValue = SwipeManager.getConfigValue(str);
        if (configValue.equals("none")) {
            configValue = str2;
        }
        try {
            color = Color.parseColor(configValue);
        } catch (Exception e) {
            color = -16777216;
        }
        setSwatchBackground(view, color);
        view.setOnClickListener(new ColorBlockClick(str, view, str2));
        linearLayout.addView(view);
    }

    public static String aiProfileField(String str, int i) {
        String[] strArrSplit = str.split("\u0001", -1);
        return (i < 0 || i >= strArrSplit.length) ? "" : strArrSplit[i];
    }

    public static String aiProfileName(String str) {
        String strAiProfileField = aiProfileField(str, 0);
        if (!strAiProfileField.isEmpty()) {
            return strAiProfileField;
        }
        String strAiProfileField2 = aiProfileField(str, 3);
        return strAiProfileField2.isEmpty() ? "配置" : strAiProfileField2;
    }

    public static String[] aiProfilesGet() {
        String configValue = SwipeManager.getConfigValue("ai_profiles");
        return (configValue.equals("none") || configValue.isEmpty()) ? new String[0] : configValue.split("\n", -1);
    }

    public static void aiProfilesSave(String[] strArr) throws NumberFormatException {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < strArr.length; i++) {
            if (i != 0) {
                sb.append("\n");
            }
            sb.append(strArr[i]);
        }
        SwipeManager.saveSwipeConfig("ai_profiles", sb.toString());
    }

    public static void aiRefreshSpinner() {
        Spinner spinner = aiProfileSpinner;
        if (spinner != null) {
            ArrayList arrayList = new ArrayList();
            arrayList.add("选择配置");
            for (String str : aiProfilesGet()) {
                arrayList.add(aiProfileName(str));
            }
            ArrayAdapter arrayAdapter = new ArrayAdapter(spinner.getContext(), R.layout.simple_spinner_item, arrayList);
            arrayAdapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);
            spinner.setAdapter((SpinnerAdapter) arrayAdapter);
        }
    }

    public static String buildMonetToken() {
        return "monet:" + getMonetColorName(ColorSeekBarListener.monetPrefix, ColorSeekBarListener.monetTone) + ":" + String.format("%02X", Integer.valueOf(ColorSeekBarListener.currentA));
    }

    public static void clearStaticRefs() {
        aiProfileSpinner = null;
        appPickerLabelEt = null;
        customCommandEditText = null;
        symbolTextView = null;
        toolbarColorDarkEditText = null;
        toolbarColorLightEditText = null;
        toolbarCtx = null;
        toolbarIconEditText = null;
        toolbarIconSizeEditText = null;
        toolbarIconStateText = null;
        toolbarPreview = null;
        toolbarRadiusEditText = null;
        toolbarSizeEditText = null;
        AlertDialog alertDialog = aiManagerDialog;
        if (alertDialog != null) {
            try {
                alertDialog.dismiss();
            } catch (Throwable th) {
            }
        }
        aiManagerDialog = null;
        SafHelper.pendingActivity = null;
        TextView unused = SafHelper.pendingStatus = null;
        SafHelper.pendingProgress = null;
        ColorSeekBarListener.dialogCheck = null;
        ColorSeekBarListener.dialogEdit = null;
        ColorSeekBarListener.hueSeekBar = null;
        ColorSeekBarListener.saturationSeekBar = null;
        AppLaunchSettings.release();
    }

    private static int dp(Context context, float value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    private static LinearLayout createKeyRow(Context context) {
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(16);
        row.setBaselineAligned(false);
        row.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        return row;
    }

    private static void addRowSpacer(LinearLayout row, Context context, float weight) {
        View spacer = new View(context);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, 1, weight);
        spacer.setLayoutParams(lp);
        row.addView(spacer);
    }

    private static void create26KeyRow(LinearLayout container, Context context, String str, float f) {
        LinearLayout row = createKeyRow(context);
        if (f > 0.0f) {
            addRowSpacer(row, context, f);
        }
        int length = str.length();
        for (int i = 0; i < length; i++) {
            row.addView(createKeyButton(context, str.charAt(i)));
        }
        if (f > 0.0f) {
            addRowSpacer(row, context, f);
        }
        container.addView(row);
    }

    private static void create26KeySettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "26键下滑");
        LinearLayout keyboardRows = new LinearLayout(context);
        keyboardRows.setOrientation(LinearLayout.VERTICAL);
        keyboardRows.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        create26KeyRow(keyboardRows, context, "QWERTYUIOP", 0.0f);
        create26KeyRow(keyboardRows, context, "ASDFGHJKL", 0.5f);
        create26KeyRow(keyboardRows, context, "ZXCVBNM", 1.5f);
        linearLayoutCreateCollapsibleSection.addView(keyboardRows);
    }

    private static void create9KeySettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "9键上滑/下滑");
        createKeyboardGrid(linearLayoutCreateCollapsibleSection, context, 3);
        LinearLayout spaceRow = createKeyRow(context);
        addRowSpacer(spaceRow, context, 0.5f);
        View viewCreateKeyButton = createKeyButton(context, 48);
        ((LinearLayout.LayoutParams) viewCreateKeyButton.getLayoutParams()).weight = 2.0f;
        spaceRow.addView(viewCreateKeyButton);
        addRowSpacer(spaceRow, context, 0.5f);
        linearLayoutCreateCollapsibleSection.addView(spaceRow);
    }

    private static void createBlurSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "动态模糊");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "模糊开关", "blur_enabled");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "底栏适配", "blur_layout_stable");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "模糊半径(竖屏)", "blur_portrait_radius", "20");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "模糊半径(横屏)", "blur_landscape_radius", "20");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "动态磨砂质感", "blur_grain_enabled");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "磨砂噪点浓度", "blur_grain_opacity", "0.05");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "磨砂刷新间隔", "blur_grain_interval", "1000");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "磨砂刷新比例", "blur_grain_update_ratio", "0.05");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "渐变起始", "blur_gradient_start#10FF0000", "blur_gradient_start_dark#B3000000");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "渐变中间", "blur_gradient_center#108AA3BB", "blur_gradient_center_dark#B3818391");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "渐变结束", "blur_gradient_end#104F84FF", "blur_gradient_end_dark#B300546A");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "渐变方向(0-9)", "blur_gradient_orient", "7");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "径向渐变半径(方向8)", "blur_gradient_radius", "500");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "扫描渐变X轴(方向9)", "blur_gradient_center_x", "0.5");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "扫描渐变Y轴(方向9)", "blur_gradient_center_y", "0.5");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "描边颜色", "blur_stroke_color#80FFFFFF", "blur_stroke_color_dark#80FFFFFF");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "描边粗细(px)", "blur_stroke_size", "3");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "描边-顶部", "blur_stroke_top");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "描边-底部", "blur_stroke_bottom");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "描边-左侧", "blur_stroke_left");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "描边-右侧", "blur_stroke_right");
    }

    private static LinearLayout createCollapsibleSection(LinearLayout linearLayout, Context context, String str) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 8, 16, 8);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        textView.setTextColor(-15043608);
        textView.setTypeface(Typeface.defaultFromStyle(1));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText("▼");
        textView2.setTextSize(16.0f);
        textView2.setTextColor(-15043608);
        textView2.setGravity(17);
        textView2.setLayoutParams(new LinearLayout.LayoutParams(44, 44));
        textView2.setRotation(90.0f);
        linearLayout2.addView(textView2);
        materialCardView.addView(linearLayout2);
        linearLayout.addView(materialCardView);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.setMargins(16, 0, 16, 0);
        linearLayout3.setLayoutParams(layoutParams3);
        linearLayout3.setVisibility(8);
        linearLayout.addView(linearLayout3);
        linearLayout2.setOnClickListener(new SectionToggleClick(linearLayout3, textView2));
        return linearLayout3;
    }

    private static void createColorOverrideSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "颜色覆盖");
        createTextEditorRow(linearLayoutCreateCollapsibleSection, context, "assets/skin/default/values/colors.xml", "skin_color_overrides");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "工具栏图标背景", "toolbar_icon_bg_light#CCFFFFFF", "toolbar_icon_bg_dark#1FFFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "候选字选中颜色", "candidate_item_text_highlighted#FF4F84FF", "candidate_item_text_highlighted_dark#FFFFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "候选字候选颜色", "candidate_item_text_normal#d9000000", "candidate_item_text_normal_dark#FFFFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "候选字背景颜色", "bg_candidate_item_highlighted#FFFFFFFF", "bg_candidate_item_highlighted_dark#CC4F84FF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "候选字按下背景颜色", "bg_candidate_item_pressed#FFFFFFFF", "bg_candidate_item_pressed_dark#33FFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "搜索关键词高亮颜色", "swipe_clipboard_search_highlight#FF4F84FF", "swipe_clipboard_search_highlight_dark#FF4F84FF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "搜索列表文字颜色", "swipe_clipboard_search_text#FF222222", "swipe_clipboard_search_text_dark#FFE0E0E0");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "手写返回", "ime_key_blue_clickable_bg_color#FF4F84FF", "ime_key_blue_clickable_bg_color_dark#FF4F84FF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "手写返回（按下）", "ime_key_blue_clickable_press_bg_color#FFFFFFFF", "ime_key_blue_clickable_press_bg_color_dark#47FFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "手写功能键", "ime_key_gray_clickable_bg_color#FFBDC2C8", "ime_key_gray_clickable_bg_color_dark#FF343434");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "手写功能键（按下）", "ime_key_gray_clickable_press_bg_color#FFFFFFFF", "ime_key_gray_clickable_press_bg_color_dark#47FFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "手写按键", "ime_key_normal_bg_color#FFFFFFFF", "ime_key_normal_bg_color_dark#47FFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "手写按键（按下）", "ime_key_normal_press_bg_color#FFBDC2C8", "ime_key_normal_press_bg_color_dark#FF343434");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "手写阴影", "ime_key_shadow_color#4D000000", "ime_key_shadow_color_dark#66000000");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "九键上滑气泡背景", "fusiyin_bubble_bg_light#FFFFFFFF", "fusiyin_bubble_bg_dark#FF5E5E5E");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "表情底栏背景", "emoji_tab_bg#FFD3D5D8", "emoji_tab_bg_dark#FF2F2F2F");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "表情底栏选中背景", "emoji_tab_select_bg#FFF9F9FA", "emoji_tab_select_bg_dark#FF434343");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "表情底栏文字", "emoji_tab_text#FF000000", "emoji_tab_text_dark#FFFFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "历史表情图标", "emoji_history_icon#FF000000", "emoji_history_icon_dark#FFFFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "表情发送按钮背景", "emoji_send_bg#FF4F84FF", "emoji_send_bg_dark#FF4F84FF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "表情发送按钮文字", "emoji_send_text#FFFFFFFF", "emoji_send_text_dark#FFFFFFFF");
    }

    private static void createColorPairRow(LinearLayout linearLayout, Context context, String str, String str2, String str3) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        textView.setGravity(19);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        addColorBlockCell(linearLayout2, context, specKey(str2), specDef(str2));
        addColorBlockCell(linearLayout2, context, specKey(str3), specDef(str3));
        materialCardView.addView(linearLayout2);
        linearLayout.addView(materialCardView);
    }

    private static void createDebugSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "调试菜单");
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText("AI 设置");
        textView.setTextSize(16.0f);
        textView.setGravity(19);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        materialCardView.addView(linearLayout2);
        linearLayoutCreateCollapsibleSection.addView(materialCardView);
        materialCardView.setOnClickListener(new AiSettingsClick(context));
        createWebServerRow(linearLayoutCreateCollapsibleSection, context);
        MaterialCardView materialCardView2 = new MaterialCardView(context);
        materialCardView2.setRadius(12.0f);
        materialCardView2.setCardElevation(2.0f);
        materialCardView2.setClickable(true);
        materialCardView2.setFocusable(true);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.setMargins(16, 3, 16, 3);
        materialCardView2.setLayoutParams(layoutParams3);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(24, 16, 24, 16);
        TextView textView2 = new TextView(context);
        textView2.setText("重启输入法");
        textView2.setTextSize(16.0f);
        textView2.setGravity(19);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2);
        layoutParams4.weight = 1.0f;
        textView2.setLayoutParams(layoutParams4);
        linearLayout3.addView(textView2);
        materialCardView2.addView(linearLayout3);
        linearLayoutCreateCollapsibleSection.addView(materialCardView2);
        materialCardView2.setOnClickListener(new RestartImeClick(context));
    }

    private static void createExtraSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "附加功能");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "下滑手势阈值", "swipe_down_threshold", "30");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "滑选(移)阈值(上下)", "move_threshold_ud", "25");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "滑选(移)阈值(左右)", "move_threshold_lr", "15");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "剪贴板自动关闭", "clipboard_auto_close");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "剪贴板点击置顶", "clipboard_move_to_top");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "常用语自动关闭", "common_phrase_auto_close");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "横屏9键数字全宽（重启输入法生效）", "landscape_numeric_fullwidth");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "数字键盘顶部符号栏（默认关闭）", "number_symbol_bar_enabled");
        MaterialCardView textEditCard = new MaterialCardView(context);
        textEditCard.setRadius(12.0f);
        textEditCard.setCardElevation(2.0f);
        textEditCard.setClickable(true);
        LinearLayout.LayoutParams textEditLp = new LinearLayout.LayoutParams(-1, -2);
        textEditLp.setMargins(16, 3, 16, 3);
        textEditCard.setLayoutParams(textEditLp);
        LinearLayout textEditRow = new LinearLayout(context);
        textEditRow.setOrientation(0);
        textEditRow.setGravity(16);
        textEditRow.setPadding(24, 16, 24, 16);
        TextView textEditLabel = new TextView(context);
        textEditLabel.setText("原生工具栏显示「文字编辑」图标");
        textEditLabel.setTextSize(16.0f);
        textEditLabel.setGravity(19);
        LinearLayout.LayoutParams labelLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        textEditLabel.setLayoutParams(labelLp);
        SwitchMaterial textEditSwitch = new SwitchMaterial(context);
        textEditSwitch.setChecked(TextEditPanel.isEnabled());
        textEditSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                SwipeManager.saveSwipeConfig(TextEditPanel.CFG_TOOLBAR_ICON, isChecked ? "true" : "false");
            }
        });
        textEditRow.addView(textEditLabel);
        textEditRow.addView(textEditSwitch);
        textEditCard.addView(textEditRow);
        linearLayoutCreateCollapsibleSection.addView(textEditCard);
    }

    private static void createFontEditorRow(LinearLayout linearLayout, Context context, String str) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText("编辑 ▶");
        textView2.setTextSize(16.0f);
        linearLayout2.addView(textView2);
        materialCardView.addView(linearLayout2);
        materialCardView.setOnClickListener(new FontEditRowClick(context));
        linearLayout.addView(materialCardView);
    }

    private static void createInputRow(LinearLayout linearLayout, Context context, String str, String str2, String str3) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        textView.setGravity(19);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        EditText editText = new EditText(context);
        editText.setInputType(12290);
        String configValue = SwipeManager.getConfigValue(str2);
        if (configValue.equals("none")) {
            configValue = "";
        }
        editText.setText(configValue);
        editText.setHint(str3);
        editText.addTextChangedListener(new ConfigTextWatcher(str2));
        linearLayout2.addView(textView);
        linearLayout2.addView(editText);
        materialCardView.addView(linearLayout2);
        linearLayout.addView(materialCardView);
    }

    private static void createKey3DSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "立体效果");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "工具栏按钮立体效果", "key_3d_toolbar_enabled", new Runnable() { // from class: swipe.SwipeSettingsUI.1
            @Override // java.lang.Runnable
            public void run() {
                ThemeManager.forceToolbarIconBgAlpha50();
            }
        });
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "侧栏按钮立体效果", "key_3d_sidebar_enabled");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "图标键帽外扩(dp)", "key_3d_icon_pad", "5");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "图标立体强度(倍)", "key_3d_icon_strength", "1.6");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "键盘按键立体效果", "key_3d_enabled", new Runnable() { // from class: swipe.SwipeSettingsUI.2
            @Override // java.lang.Runnable
            public void run() {
                SwipeManager.forceKeyButtonColorsAlpha();
            }
        });
        createInputRow(linearLayoutCreateCollapsibleSection, context, "内描边粗细(dp)", "key_3d_stroke_width", "1.5");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "内描边-上(亮)", "key_3d_stroke_top#66FFFFFF", "key_3d_stroke_top_dark#4DFFFFFF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "内描边-下(暗)", "key_3d_stroke_bottom#40000000", "key_3d_stroke_bottom_dark#59000000");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "下投影偏移(dp)", "key_3d_shadow_offset", "2");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "下投影模糊(dp)", "key_3d_shadow_blur", "4");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "下投影颜色", "key_3d_shadow_color#4D000000", "key_3d_shadow_color_dark#80000000");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "上高光偏移(dp)", "key_3d_highlight_offset", "1.5");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "上高光模糊(dp)", "key_3d_highlight_blur", "3");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "上高光颜色", "key_3d_highlight_color#59FFFFFF", "key_3d_highlight_color_dark#40FFFFFF");
    }

    private static View createKeyButton(Context context, int i) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2);
        layoutParams.weight = 1.0f;
        int margin = dp(context, 1.5f);
        layoutParams.setMargins(margin, dp(context, 2), margin, dp(context, 2));
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setPadding(dp(context, 2), dp(context, 8), dp(context, 2), dp(context, 8));
        TextView textView = new TextView(context);
        textView.setSingleLine(true);
        String configValue = SwipeManager.getConfigValue("swipe_symbol_" + i);
        if (configValue.equals("none")) {
            String configValue2 = SwipeManager.getConfigValue("swipe_symbol_display_" + i);
            if (configValue2.equals("none")) {
                textView.setVisibility(8);
            } else {
                textView.setText(configValue2);
            }
        } else {
            textView.setText(configValue);
        }
        textView.setTextSize(12.0f);
        textView.setGravity(17);
        LinearLayout.LayoutParams symbolLp = new LinearLayout.LayoutParams(-1, -2);
        symbolLp.setMargins(0, dp(context, 2), 0, 0);
        textView.setLayoutParams(symbolLp);
        linearLayout.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText((i < 49 || i > 57) ? i == 48 ? "SPACE" : Character.toString((char) i) : get9KeyDisplayName(i));
        textView2.setSingleLine(true);
        textView2.setTextSize(i == 48 ? 13.0f : 16.0f);
        textView2.setGravity(17);
        linearLayout.addView(textView2);
        TextView textView3 = new TextView(context);
        if (SwipeManager.getConfigValue("swipe_custom_command_" + i).equals("none")) {
            String configValue3 = SwipeManager.getConfigValue(Integer.toString(i));
            if (configValue3.equals("none")) {
                String configValue4 = SwipeManager.getConfigValue("label_" + i);
                if (configValue4.equals("none")) {
                    textView3.setText("无");
                } else {
                    textView3.setText(configValue4);
                }
            } else {
                textView3.setText(FunctionManager.getDisplayName(FunctionManager.getActionIndex(configValue3)));
            }
        } else {
            String configValue5 = SwipeManager.getConfigValue("label_" + i);
            if (configValue5.equals("none")) {
                textView3.setText("指令");
            } else {
                textView3.setText(configValue5);
            }
        }
        textView3.setMaxLines(2);
        textView3.setTextSize(11.0f);
        textView3.setGravity(17);
        textView3.setPadding(0, dp(context, 2), 0, 0);
        linearLayout.addView(textView3);
        materialCardView.setOnClickListener(new KeyConfigClick(context, i, textView3, textView));
        materialCardView.addView(linearLayout);
        return materialCardView;
    }

    private static void createKeyboardGrid(LinearLayout linearLayout, Context context, int i) {
        int i2;
        int i3;
        if (i == 3) {
            i2 = 49;
            i3 = 9;
        } else {
            i2 = 65;
            i3 = 26;
        }
        LinearLayout grid = new LinearLayout(context);
        grid.setOrientation(LinearLayout.VERTICAL);
        grid.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        LinearLayout row = createKeyRow(context);
        int i4 = 0;
        for (int i5 = 0; i5 < i3; i5++) {
            row.addView(createKeyButton(context, i2));
            i4++;
            if (i4 >= i) {
                grid.addView(row);
                row = createKeyRow(context);
                i4 = 0;
            }
            i2++;
        }
        if (row.getChildCount() > 0) {
            grid.addView(row);
        }
        linearLayout.addView(grid);
    }

    private static void createLogoEditorRow(LinearLayout linearLayout, Context context, String str) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText("编辑 ▶");
        textView2.setTextSize(16.0f);
        linearLayout2.addView(textView2);
        materialCardView.addView(linearLayout2);
        materialCardView.setOnClickListener(new LogoEditClick(context));
        linearLayout.addView(materialCardView);
    }

    private static void createSettingRow(LinearLayout linearLayout, Context context, String str, String str2) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        textView.setGravity(19);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        Spinner spinner = new Spinner(context);
        String[] strArr = new String[FunctionManager.ACTION_COUNT];
        for (int i = 0; i < FunctionManager.ACTION_COUNT; i++) {
            strArr[i] = FunctionManager.getDisplayName(i);
        }
        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, strArr);
        arrayAdapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);
        spinner.setAdapter((SpinnerAdapter) arrayAdapter);
        spinner.setSelection(FunctionManager.getActionIndex(SwipeManager.getConfigValue(str2)), false);
        spinner.setOnItemSelectedListener(new SettingSpinnerListener(str2));
        linearLayout2.addView(textView);
        linearLayout2.addView(spinner);
        materialCardView.addView(linearLayout2);
        linearLayout.addView(materialCardView);
    }

    public static void createSettingsUI(Activity activity) {
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(activity, 8), dp(activity, 8), dp(activity, 8), dp(activity, 8));
        create9KeySettings(linearLayout, activity);
        create26KeySettings(linearLayout, activity);
        createSwipeLabelSettings(linearLayout, activity);
        createExtraSettings(linearLayout, activity);
        SettingsAugment.addBackupSection(linearLayout, activity);
        scrollView.addView(linearLayout, new ScrollView.LayoutParams(-1, -2));
        activity.setContentView(scrollView);
    }

    private static void createSoundEditorRow(LinearLayout linearLayout, Context context, String str, int i) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText("编辑 ▶");
        textView2.setTextSize(16.0f);
        linearLayout2.addView(textView2);
        materialCardView.addView(linearLayout2);
        materialCardView.setOnClickListener(new SoundEditRowClick(context, i));
        linearLayout.addView(materialCardView);
    }

    private static void createSwipeLabelSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "下滑标签");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "显示下滑功能标签", "show_swipe_label");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "标签颜色", "swipe_label_color_light#FF000000", "swipe_label_color_dark#F2FFFFFF");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "标签字号大小", "swipe_label_size", "20");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "上滑符号颜色", "swipe_symbol_color_light#FF000000", "swipe_symbol_color_dark#F2FFFFFF");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "上滑符号字号", "swipe_symbol_size", "0");
    }

    private static void createSwitchRow(LinearLayout linearLayout, Context context, String str, String str2) {
        createSwitchRow(linearLayout, context, str, str2, new SwitchConfigListener(str2));
    }

    private static void createSwitchRow(LinearLayout linearLayout, Context context, String str, String str2, Runnable runnable) {
        createSwitchRow(linearLayout, context, str, str2, new SwitchConfigListener(str2, runnable));
    }

    private static void createSwitchRow(LinearLayout linearLayout, Context context, String str, String str2, SwitchConfigListener switchConfigListener) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        textView.setGravity(19);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        SwitchMaterial switchMaterial = new SwitchMaterial(context);
        switchMaterial.setChecked(SwipeManager.getConfigValue(str2).equals("true"));
        switchMaterial.setOnCheckedChangeListener(switchConfigListener);
        linearLayout2.addView(textView);
        linearLayout2.addView(switchMaterial);
        materialCardView.addView(linearLayout2);
        linearLayout.addView(materialCardView);
    }

    private static void createTextEditorRow(LinearLayout linearLayout, Context context, String str, String str2) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText("编辑 ▶");
        textView2.setTextSize(16.0f);
        linearLayout2.addView(textView2);
        materialCardView.addView(linearLayout2);
        materialCardView.setOnClickListener(new TextEditorRowClick(context, str2));
        linearLayout.addView(materialCardView);
    }

    private static void createTextInputRow(LinearLayout linearLayout, Context context, String str, String str2, String str3) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        textView.setGravity(19);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        EditText editText = new EditText(context);
        editText.setInputType(1);
        String configValue = SwipeManager.getConfigValue(str2);
        if (configValue.equals("none")) {
            configValue = "";
        }
        editText.setText(configValue);
        editText.setHint(str3);
        editText.addTextChangedListener(new ConfigTextWatcher(str2));
        linearLayout2.addView(textView);
        linearLayout2.addView(editText);
        materialCardView.addView(linearLayout2);
        linearLayout.addView(materialCardView);
    }

    private static void createThemeSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "界面微调");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "键盘圆角-左上", "blur_corner_radius_tl", "0");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "键盘圆角-右上", "blur_corner_radius_tr", "0");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "键盘圆角-右下", "blur_corner_radius_br", "0");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "键盘圆角-左下", "blur_corner_radius_bl", "0");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "跟随系统字体", "use_system_font");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "手写键盘等高", "handwrite_height_equal");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "隐藏顶部边框", "hide_top_border");
        createLogoEditorRow(linearLayoutCreateCollapsibleSection, context, "自定义工具栏LOGO");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "自定义键盘壁纸", "custom_keyboard_bg");
        createWallpaperEditorRow(linearLayoutCreateCollapsibleSection, context, "壁纸链接（图片/视频）");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "按键圆角", "key_corner_radius", "6");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "候选字背景圆角", "candidate_corner_radius", "6");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "拼音串左边距(竖屏)", "pinyin_margin_portrait", "5");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "拼音串左边距(横屏)", "pinyin_margin_landscape", "0");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "拼音串左边距(悬浮)", "pinyin_margin_floating", "8");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "候选词左边距(竖屏)", "candidate_offset_portrait", "5");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "候选词左边距(横屏)", "candidate_offset_landscape", "0");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "候选词左边距(悬浮)", "candidate_offset_floating", "8");
    }

    private static void createToolbarSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "增强侧栏");
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText("启用增强侧栏");
        textView.setTextSize(16.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        SwitchMaterial switchMaterial = new SwitchMaterial(context);
        switchMaterial.setChecked(SwipeManager.getConfigValue("toolbar_enabled").equals("true"));
        switchMaterial.setOnCheckedChangeListener(new ToolbarEnabledListener());
        linearLayout2.addView(textView);
        linearLayout2.addView(switchMaterial);
        materialCardView.addView(linearLayout2);
        linearLayoutCreateCollapsibleSection.addView(materialCardView);
        MaterialCardView materialCardView2 = new MaterialCardView(context);
        materialCardView2.setRadius(12.0f);
        materialCardView2.setCardElevation(2.0f);
        materialCardView2.setClickable(true);
        materialCardView2.setFocusable(true);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.setMargins(16, 3, 16, 3);
        materialCardView2.setLayoutParams(layoutParams3);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(24, 16, 24, 16);
        TextView textView2 = new TextView(context);
        textView2.setText("侧栏位置");
        textView2.setTextSize(16.0f);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2);
        layoutParams4.weight = 1.0f;
        textView2.setLayoutParams(layoutParams4);
        linearLayout3.addView(textView2);
        TextView textView3 = new TextView(context);
        textView3.setTextSize(16.0f);
        String configValue = SwipeManager.getConfigValue("toolbar_position");
        textView3.setText(configValue.equals("bottom") ? "底部 ▶" : configValue.equals("left") ? "左侧 ▶" : configValue.equals("right") ? "右侧 ▶" : "顶部 ▶");
        linearLayout3.addView(textView3);
        materialCardView2.addView(linearLayout3);
        materialCardView2.setOnClickListener(new ToolbarPositionClick(context, textView3));
        linearLayoutCreateCollapsibleSection.addView(materialCardView2);
        createInputRow(linearLayoutCreateCollapsibleSection, context, "左右侧栏宽度", "toolbar_side_width", "38");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "上下侧栏高度", "toolbar_hb_height", "38");
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        float f = context.getResources().getDisplayMetrics().density;
        linearLayout4.setMinimumHeight((int) (36.0f * f));
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = (int) (f * 8.0f);
        toolbarPreview = linearLayout4;
        toolbarCtx = context;
        linearLayoutCreateCollapsibleSection.addView(linearLayout4, layoutParams5);
        refreshToolbarPreview();
        Button button = new Button(context);
        button.setText("＋ 添加按钮");
        styleButton(button);
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.setMargins(16, 8, 16, 16);
        button.setLayoutParams(layoutParams6);
        button.setOnClickListener(new ToolbarAddButtonClick(context));
        linearLayoutCreateCollapsibleSection.addView(button);
    }

    private static void createTouchEffectSettings(LinearLayout linearLayout, Context context) {
        LinearLayout linearLayoutCreateCollapsibleSection = createCollapsibleSection(linearLayout, context, "触摸特效");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "触摸特效", "touch_effect_enabled");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "特效置底", "touch_effect_underlayer");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "扩散范围", "touch_effect_radius", "100");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "持续时间", "touch_effect_duration", "1000");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "中心颜色", "touch_effect_color_center#992F00FF", "touch_effect_color_center_dark#992F00FF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "内圈颜色", "touch_effect_color_inner#992F00FF", "touch_effect_color_inner_dark#992F00FF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "外圈颜色", "touch_effect_color_outer#662F00FF", "touch_effect_color_outer_dark#662F00FF");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "边缘颜色", "touch_effect_color_edge#002F00FF", "touch_effect_color_edge_dark#002F00FF");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "按键光效", "key_effect_glow");
        createColorPairRow(linearLayoutCreateCollapsibleSection, context, "光效颜色", "key_effect_color#FF0000FF", "key_effect_color_dark#FF0000FF");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "随机光效颜色", "key_effect_random_color");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "光效持续时间", "key_effect_duration", "500");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "连锁传染", "key_effect_chain");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "传染延迟", "key_effect_chain_delay", "100");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "传染层数", "key_effect_chain_max", "1");
        createSwitchRow(linearLayoutCreateCollapsibleSection, context, "柔性反馈", "key_jelly_enabled");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "柔性幅度(0.1-0.8)", "key_jelly_scale", "0.5");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "柔性时长(ms)", "key_jelly_duration", "1000");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "柔性角度(0-90)", "key_jelly_tilt", "0");
        createInputRow(linearLayoutCreateCollapsibleSection, context, "背景跟随(0-1)", "key_jelly_bgsquash", "0.75");
    }

    private static void createWallpaperEditorRow(LinearLayout linearLayout, Context context, String str) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(16.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText("编辑 ▶");
        textView2.setTextSize(16.0f);
        linearLayout2.addView(textView2);
        materialCardView.addView(linearLayout2);
        materialCardView.setOnClickListener(new WallpaperEditRowClick(context));
        linearLayout.addView(materialCardView);
    }

    private static void createWebServerRow(LinearLayout linearLayout, Context context) {
        MaterialCardView materialCardView = new MaterialCardView(context);
        materialCardView.setRadius(12.0f);
        materialCardView.setCardElevation(2.0f);
        materialCardView.setClickable(true);
        materialCardView.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(16, 3, 16, 3);
        materialCardView.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(24, 16, 24, 16);
        TextView textView = new TextView(context);
        textView.setText("管理服务器");
        textView.setTextSize(16.0f);
        textView.setGravity(19);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2);
        layoutParams2.weight = 1.0f;
        textView.setLayoutParams(layoutParams2);
        linearLayout2.addView(textView);
        materialCardView.addView(linearLayout2);
        linearLayout.addView(materialCardView);
        materialCardView.setOnClickListener(new WebServerSettingsClick(context));
    }

    public static String formatColorHex(int i) {
        return String.format("#%08X", Integer.valueOf(i));
    }

    private static String get9KeyDisplayName(int i) {
        switch (i) {
            case 49:
                return "@#";
            case 50:
                return "ABC";
            case 51:
                return "DEF";
            case 52:
                return "GHI";
            case 53:
                return "JKL";
            case 54:
                return "MNO";
            case 55:
                return "PQRS";
            case 56:
                return "TUV";
            case 57:
                return "WXYZ";
            default:
                return "Unknown";
        }
    }

    public static String getMonetColorName(int i, int i2) {
        return getMonetPrefixName(i) + "_" + getMonetToneName(i2);
    }

    public static String getMonetPrefixLabel(int i) {
        switch (i) {
        }
        return "强调色1";
    }

    public static String getMonetPrefixName(int i) {
        switch (i) {
        }
        return "system_accent1";
    }

    public static int getMonetPreviewColor() {
        String monetColorName = getMonetColorName(ColorSeekBarListener.monetPrefix, ColorSeekBarListener.monetTone);
        try {
            Context context = IAppGlobals.a.getContext();
            int identifier = context.getResources().getIdentifier(monetColorName, "color", "android");
            if (identifier == 0) {
                return -16777216;
            }
            return (context.getColor(identifier) & 16777215) | (ColorSeekBarListener.currentA << 24);
        } catch (Exception e) {
            return -16777216;
        }
    }

    public static String getMonetToneName(int i) {
        switch (i) {
        }
        return "100";
    }

    public static void initHSVValues() {
        if (ColorSeekBarListener.currentH == 0.0f) {
            ColorSeekBarListener.currentH = 135.0f;
            ColorSeekBarListener.currentS = 1.0f;
            ColorSeekBarListener.currentV = 1.0f;
            ColorSeekBarListener.currentA = 255;
        }
    }

    public static void pickColorAtCursor(Context context, EditText editText) {
        int i;
        char cCharAt;
        String string = editText.getText().toString();
        int selectionStart = editText.getSelectionStart();
        do {
            selectionStart--;
            if (selectionStart < 0) {
                i = 0;
                break;
            }
            cCharAt = string.charAt(selectionStart);
            if (cCharAt == ' ' || cCharAt == '\n' || cCharAt == '\r') {
                break;
            }
        } while (cCharAt != '\t');
        i = selectionStart + 1;
        int length = string.length();
        if (i < length) {
            int i2 = i;
            while (i2 < length) {
                char cCharAt2 = string.charAt(i2);
                if (cCharAt2 == ' ' || cCharAt2 == '\n' || cCharAt2 == '\r' || cCharAt2 == '\t') {
                    break;
                } else {
                    i2++;
                }
            }
            if (i != i2) {
                String strSubstring = string.substring(i, i2);
                if (!strSubstring.startsWith("monet:")) {
                    if (strSubstring.charAt(0) != '#') {
                        return;
                    }
                    try {
                        Color.parseColor(strSubstring);
                    } catch (Exception e) {
                        return;
                    }
                }
                showColorPickerForEdit(context, strSubstring, editText, i, i2);
            }
        }
    }

    public static void refreshToolbarPreview() {
        Context context;
        LinearLayout linearLayout = toolbarPreview;
        if (linearLayout == null || (context = toolbarCtx) == null) {
            return;
        }
        linearLayout.removeAllViews();
        float f = context.getResources().getDisplayMetrics().density;
        int i = 0;
        for (int i2 = 1; i2 <= 12; i2++) {
            if (!toolbarSlotEmpty(i2)) {
                i++;
                String configValue = SwipeManager.getConfigValue(toolbarBtnKey(i2, "_text"));
                if (configValue.equals("none")) {
                    String configValue2 = SwipeManager.getConfigValue(toolbarBtnKey(i2, "_func"));
                    if (configValue2.equals("none")) {
                        configValue = String.valueOf(i);
                    } else if (configValue2.startsWith("cmd:")) {
                        configValue = "指令";
                    } else if (configValue2.startsWith("cmd:app:")) {
                        String strSubstring = configValue2.substring(8);
                        try {
                            PackageManager packageManager = context.getPackageManager();
                            configValue = packageManager.getApplicationInfo(strSubstring, 0).loadLabel(packageManager).toString();
                        } catch (Throwable th) {
                            configValue = String.valueOf(i);
                        }
                    } else {
                        configValue = FunctionManager.getDisplayName(FunctionManager.getActionIndex(configValue2));
                    }
                }
                MaterialCardView materialCardView = new MaterialCardView(context);
                materialCardView.setRadius(12.0f);
                materialCardView.setCardElevation(2.0f);
                materialCardView.setClickable(true);
                materialCardView.setFocusable(true);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2);
                layoutParams.weight = 1.0f;
                layoutParams.setMargins(3, 3, 3, 3);
                materialCardView.setLayoutParams(layoutParams);
                TextView textView = new TextView(context);
                textView.setText(configValue);
                textView.setTextSize(12.0f);
                textView.setGravity(17);
                textView.setPadding(16, 16, 16, 16);
                materialCardView.addView(textView);
                materialCardView.setClickable(true);
                materialCardView.setOnClickListener(new ToolbarPreviewButtonClick(context, i2));
                materialCardView.setOnLongClickListener(new ToolbarPreviewButtonLongClick(context, i2));
                linearLayout.addView(materialCardView);
            }
        }
    }

    public static void setSwatchBackground(View view, int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        DisplayMetrics displayMetrics = view.getResources().getDisplayMetrics();
        gradientDrawable.setCornerRadius(TypedValue.applyDimension(1, 4.0f, displayMetrics));
        gradientDrawable.setStroke((int) TypedValue.applyDimension(1, 1.0f, displayMetrics), ThemeManager.isDarkMode() ? 872415231 : 855638016);
        gradientDrawable.setColor(i);
        view.setBackground(gradientDrawable);
    }

    private static void setupSeekBarBackground(SeekBar seekBar, String str) {
        if (str.equals("色相 (Hue)")) {
            GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-65536, -256, -16711936, -16711681, -16776961, -65281, -65536});
            gradientDrawable.setCornerRadius(10.0f);
            seekBar.setBackground(gradientDrawable);
        } else if (str.equals("饱和度 (Saturation)")) {
            updateSaturationBackground(seekBar, Color.HSVToColor(255, new float[]{ColorSeekBarListener.currentH, 1.0f, 1.0f}));
        }
    }

    public static void showAiProfileEditor(Context context, int i) {
        String str;
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(24, 16, 24, 16);
        if (i >= 0) {
            String[] strArrAiProfilesGet = aiProfilesGet();
            str = i < strArrAiProfilesGet.length ? strArrAiProfilesGet[i] : null;
        } else {
            str = null;
        }
        tbLabel(linearLayout, context, "名称");
        EditText editTextTbEdit = tbEdit(context, str != null ? aiProfileField(str, 0) : null);
        styleField(editTextTbEdit);
        linearLayout.addView(editTextTbEdit);
        tbLabel(linearLayout, context, "接口地址");
        EditText editTextTbEdit2 = tbEdit(context, str != null ? aiProfileField(str, 1) : null);
        styleField(editTextTbEdit2);
        linearLayout.addView(editTextTbEdit2);
        tbLabel(linearLayout, context, "API Key");
        EditText editTextTbEdit3 = tbEdit(context, str != null ? aiProfileField(str, 2) : null);
        styleField(editTextTbEdit3);
        linearLayout.addView(editTextTbEdit3);
        tbLabel(linearLayout, context, "模型名");
        EditText editTextTbEdit4 = tbEdit(context, str != null ? aiProfileField(str, 3) : null);
        styleField(editTextTbEdit4);
        linearLayout.addView(editTextTbEdit4);
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle(i >= 0 ? "编辑配置" : "添加配置");
        builder.setView(scrollView);
        builder.setPositiveButton("确定", new AiProfileSaveClick(editTextTbEdit, editTextTbEdit2, editTextTbEdit3, editTextTbEdit4, i));
        builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
        builder.show().getWindow().setSoftInputMode(16);
    }

    public static void showAiProfileManager(Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        boolean z = true;
        linearLayout.setOrientation(1);
        int i = 16;
        linearLayout.setPadding(24, 16, 24, 16);
        float f = context.getResources().getDisplayMetrics().density;
        String[] strArrAiProfilesGet = aiProfilesGet();
        if (strArrAiProfilesGet.length > 0) {
            int i2 = 0;
            while (i2 < strArrAiProfilesGet.length) {
                LinearLayout linearLayout2 = new LinearLayout(context);
                linearLayout2.setOrientation(0);
                linearLayout2.setGravity(i);
                String strAiProfileName = aiProfileName(strArrAiProfilesGet[i2]);
                TextView textView = new TextView(context);
                textView.setText(strAiProfileName);
                textView.setTextSize(14.0f);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2);
                layoutParams.weight = 1.0f;
                linearLayout2.addView(textView, layoutParams);
                Button button = new Button(context);
                button.setText("编辑");
                button.setOnClickListener(new AiProfileMoveClick(context, i2, z));
                styleButton(button);
                int i3 = (int) (34.0f * f);
                button.setMinimumHeight(i3);
                int i4 = (int) (12.0f * f);
                int i5 = (int) (6.0f * f);
                button.setPadding(i4, i5, i4, i5);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams2.leftMargin = 8;
                int i6 = (int) (f * 10.0f);
                layoutParams2.bottomMargin = i6;
                layoutParams2.topMargin = i5;
                layoutParams2.rightMargin = i5;
                linearLayout2.addView(button, layoutParams2);
                Button button2 = new Button(context);
                button2.setText("删除");
                button2.setOnClickListener(new AiProfileMoveClick(context, i2, false));
                styleButton(button2);
                button2.setMinimumHeight(i3);
                button2.setPadding(i4, i5, i4, i5);
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams3.leftMargin = 8;
                layoutParams3.bottomMargin = i6;
                layoutParams3.topMargin = i5;
                layoutParams3.rightMargin = i5;
                linearLayout2.addView(button2, layoutParams3);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.bottomMargin = 8;
                linearLayout.addView(linearLayout2, layoutParams4);
                i2++;
                z = true;
                i = 16;
            }
        } else {
            TextView textView2 = new TextView(context);
            textView2.setText("暂无配置，点击「＋ 添加配置」新增");
            textView2.setTextSize(14.0f);
            textView2.setTextColor(-7829368);
            linearLayout.addView(textView2);
        }
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("管理配置");
        builder.setView(scrollView);
        builder.setPositiveButton("关闭", (DialogInterface.OnClickListener) null);
        aiManagerDialog = builder.show();
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0046, code lost:
    
        r7 = r7 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0049, code lost:
    
        if (r7 < 5) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x004b, code lost:
    
        swipe.SwipeSettingsUI.ColorSeekBarListener.monetMode = false;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void showColorPickerDialog(Context context, String str, View view, String str2) {
        String rawValue = SwipeManager.getSwipeConfigRaw(str);
        if (rawValue.equals("none")) {
            rawValue = str2;
        }
        ColorSeekBarListener.monetMode = false;
        ColorSeekBarListener.monetPrefix = 0;
        ColorSeekBarListener.monetTone = 3;
        String resolvedColor = rawValue;
        if (rawValue.startsWith("monet:")) {
            ColorSeekBarListener.monetMode = true;
            String[] parts = rawValue.split(":");
            if (parts.length < 2) {
                ColorSeekBarListener.monetMode = false;
            } else {
                String colorName = parts[1];
                boolean found = false;
                for (int prefix = 0; prefix < 5 && !found; prefix++) {
                    for (int tone = 0; tone < 13; tone++) {
                        if (getMonetColorName(prefix, tone).equals(colorName)) {
                            ColorSeekBarListener.monetPrefix = prefix;
                            ColorSeekBarListener.monetTone = tone;
                            found = true;
                            break;
                        }
                    }
                }
                if (!found) {
                    ColorSeekBarListener.monetMode = false;
                }
            }
            resolvedColor = SwipeManager.resolveMonetColor(rawValue);
        }
        int color;
        try {
            color = Color.parseColor(resolvedColor);
        } catch (Exception e) {
            color = -16777216;
        }
        float[] hsv = new float[3];
        Color.colorToHSV(color, hsv);
        ColorSeekBarListener.currentH = hsv[0];
        ColorSeekBarListener.currentS = hsv[1];
        ColorSeekBarListener.currentV = hsv[2];
        ColorSeekBarListener.currentA = Color.alpha(color);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("颜色编辑");
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(32, 32, 32, 32);
        View swatch = new View(context);
        LinearLayout.LayoutParams swatchParams = new LinearLayout.LayoutParams(-1, 120);
        swatchParams.setMargins(0, 16, 0, 16);
        swatch.setLayoutParams(swatchParams);
        setSwatchBackground(swatch, color);
        linearLayout.addView(swatch);
        CheckBox checkBox = new CheckBox(context);
        checkBox.setText("使用莫奈取色");
        checkBox.setChecked(ColorSeekBarListener.monetMode);
        checkBox.setOnCheckedChangeListener(new MonetToggleListener(swatch));
        linearLayout.addView(checkBox);
        ColorSeekBarListener.dialogCheck = checkBox;
        LinearLayout monetRow = new LinearLayout(context);
        monetRow.setOrientation(0);
        Button prefixButton = new Button(context);
        prefixButton.setText("颜色组：" + getMonetPrefixLabel(ColorSeekBarListener.monetPrefix) + "  >");
        prefixButton.setOnClickListener(new MonetPickClick(0, prefixButton, swatch, checkBox));
        monetRow.addView(prefixButton);
        Button toneButton = new Button(context);
        toneButton.setText("亮度：" + getMonetToneName(ColorSeekBarListener.monetTone) + "  >");
        toneButton.setOnClickListener(new MonetPickClick(1, toneButton, swatch, checkBox));
        monetRow.addView(toneButton);
        linearLayout.addView(monetRow);
        addColorSeekBar(linearLayout, context, "色相 (Hue)", swatch, 360);
        addColorSeekBar(linearLayout, context, "饱和度 (Saturation)", swatch, 100);
        addColorSeekBar(linearLayout, context, "亮度 (Value)", swatch, 100);
        addColorSeekBar(linearLayout, context, "透明度 (Alpha)", swatch, 255);
        EditText editText = new EditText(context);
        editText.setInputType(1);
        editText.setTextSize(14.0f);
        editText.setGravity(17);
        editText.setHint(str2);
        String currentRaw = SwipeManager.getSwipeConfigRaw(str);
        if (!currentRaw.equals("none")) {
            editText.setText(currentRaw);
        }
        editText.addTextChangedListener(new ColorTextWatcher(swatch, str2));
        ColorSeekBarListener.dialogEdit = editText;
        int margin = (int) TypedValue.applyDimension(1, 16.0f, context.getResources().getDisplayMetrics());
        LinearLayout.LayoutParams editParams = new LinearLayout.LayoutParams(-1, -2);
        editParams.topMargin = margin;
        linearLayout.addView(editText, editParams);
        builder.setPositiveButton("确定", new ColorPickerConfirmClick(str, view, editText, str2));
        builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        builder.setView(scrollView);
        builder.show();
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x003a, code lost:
    
        r5 = r5 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x003d, code lost:
    
        if (r5 < 5) goto L30;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x003f, code lost:
    
        swipe.SwipeSettingsUI.ColorSeekBarListener.monetMode = false;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void showColorPickerForEdit(Context context, String str, EditText editText, int i, int i2) {
        ColorSeekBarListener.monetMode = false;
        ColorSeekBarListener.monetPrefix = 0;
        ColorSeekBarListener.monetTone = 3;
        String resolvedColor = str;
        if (str.startsWith("monet:")) {
            ColorSeekBarListener.monetMode = true;
            String[] parts = str.split(":");
            if (parts.length < 2) {
                ColorSeekBarListener.monetMode = false;
            } else {
                String colorName = parts[1];
                boolean found = false;
                for (int prefix = 0; prefix < 5 && !found; prefix++) {
                    for (int tone = 0; tone < 13; tone++) {
                        if (getMonetColorName(prefix, tone).equals(colorName)) {
                            ColorSeekBarListener.monetPrefix = prefix;
                            ColorSeekBarListener.monetTone = tone;
                            found = true;
                            break;
                        }
                    }
                }
                if (!found) {
                    ColorSeekBarListener.monetMode = false;
                }
            }
            resolvedColor = SwipeManager.resolveMonetColor(str);
        }
        int color;
        try {
            color = Color.parseColor(resolvedColor);
        } catch (Exception e) {
            color = -16777216;
        }
        float[] hsv = new float[3];
        Color.colorToHSV(color, hsv);
        ColorSeekBarListener.currentH = hsv[0];
        ColorSeekBarListener.currentS = hsv[1];
        ColorSeekBarListener.currentV = hsv[2];
        ColorSeekBarListener.currentA = Color.alpha(color);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("颜色编辑");
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(32, 32, 32, 32);
        View swatch = new View(context);
        LinearLayout.LayoutParams swatchParams = new LinearLayout.LayoutParams(-1, 120);
        swatchParams.setMargins(0, 16, 0, 16);
        swatch.setLayoutParams(swatchParams);
        setSwatchBackground(swatch, color);
        linearLayout.addView(swatch);
        CheckBox checkBox = new CheckBox(context);
        checkBox.setText("使用莫奈颜色");
        checkBox.setChecked(ColorSeekBarListener.monetMode);
        checkBox.setOnCheckedChangeListener(new MonetToggleListener(swatch));
        linearLayout.addView(checkBox);
        ColorSeekBarListener.dialogCheck = checkBox;
        LinearLayout monetRow = new LinearLayout(context);
        monetRow.setOrientation(0);
        Button prefixButton = new Button(context);
        prefixButton.setText("颜色组：" + getMonetPrefixLabel(ColorSeekBarListener.monetPrefix) + "  >");
        prefixButton.setOnClickListener(new MonetPickClick(0, prefixButton, swatch, checkBox));
        monetRow.addView(prefixButton);
        Button toneButton = new Button(context);
        toneButton.setText("亮度：" + getMonetToneName(ColorSeekBarListener.monetTone) + "  >");
        toneButton.setOnClickListener(new MonetPickClick(1, toneButton, swatch, checkBox));
        monetRow.addView(toneButton);
        linearLayout.addView(monetRow);
        addColorSeekBar(linearLayout, context, "色相 (Hue)", swatch, 360);
        addColorSeekBar(linearLayout, context, "饱和度 (Saturation)", swatch, 100);
        addColorSeekBar(linearLayout, context, "亮度 (Value)", swatch, 100);
        addColorSeekBar(linearLayout, context, "透明度 (Alpha)", swatch, 255);
        EditText valueEdit = new EditText(context);
        valueEdit.setInputType(1);
        valueEdit.setTextSize(14.0f);
        valueEdit.setGravity(17);
        valueEdit.setHint("#FF000000");
        valueEdit.setText(str);
        valueEdit.addTextChangedListener(new ColorTextWatcher(swatch, "#FF000000"));
        ColorSeekBarListener.dialogEdit = valueEdit;
        int margin = (int) TypedValue.applyDimension(1, 16.0f, context.getResources().getDisplayMetrics());
        LinearLayout.LayoutParams editParams = new LinearLayout.LayoutParams(-1, -2);
        editParams.topMargin = margin;
        linearLayout.addView(valueEdit, editParams);
        builder.setPositiveButton("确定", new ColorPickerForEditConfirmClick(editText, i, i2, valueEdit));
        builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        builder.setView(scrollView);
        builder.show();
    }

    public static void showFontEditorDialog(Context context) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("自定义键盘字体");
        EditText editText = new EditText(context);
        editText.setInputType(17);
        editText.setHint("字体链接，支持TTF/OTF格式");
        editText.setTextSize(12.0f);
        editText.setPadding(60, 30, 60, 30);
        TextView textView = new TextView(context);
        textView.setText(new File(SwipeManager.getFontFilePath()).exists() ? "已设置（重启输入法生效）" : "未设置");
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(48, 48, 48, 48);
        linearLayout.addView(textView);
        linearLayout.addView(editText);
        Button button = new Button(context);
        button.setText("从本地文件选择…");
        button.setOnClickListener(new SafLaunchClick(context, "custom_font", textView));
        styleButton(button);
        linearLayout.addView(button);
        builder.setView(linearLayout);
        builder.setPositiveButton("下载并应用", new FontUrlDownloadClick(context, editText));
        builder.setNeutralButton("恢复默认", new FontResetClick(context));
        builder.setNegativeButton("关闭", (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        alertDialogShow.setCanceledOnTouchOutside(false);
        alertDialogShow.getWindow().setSoftInputMode(16);
    }

    public static void showKeyConfigDialog(Context context, int i, TextView textView) {
        CharSequence charSequence = "键 " + ((i < 49 || i > 57) ? Character.toString((char) i) : get9KeyDisplayName(i)) + " 设置";
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle(charSequence);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(24, 16, 24, 16);
        Spinner spinner = new Spinner(context);
        String[] strArr = new String[FunctionManager.ACTION_COUNT];
        for (int i2 = 0; i2 < FunctionManager.ACTION_COUNT; i2++) {
            strArr[i2] = FunctionManager.getDisplayName(i2);
        }
        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, strArr);
        arrayAdapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);
        spinner.setAdapter((SpinnerAdapter) arrayAdapter);
        spinner.setSelection(FunctionManager.getActionIndex(SwipeManager.getConfigValue(Integer.toString(i))), false);
        tbLabel(linearLayout, context, "选择下滑功能（指令优先）");
        styleField(spinner);
        linearLayout.addView(spinner);
        EditText editText = new EditText(context);
        editText.setTextSize(12.0f);
        editText.setSingleLine(false);
        editText.setGravity(48);
        String configValue = SwipeManager.getConfigValue("swipe_custom_command_" + i);
        if (!configValue.equals("none")) {
            editText.setText(configValue);
        }
        customCommandEditText = editText;
        tbLabel(linearLayout, context, "自定义下滑指令（多条用 ;; 分隔）");
        styleField(editText);
        linearLayout.addView(editText);
        AppLaunchSettings.addSection(context, i, linearLayout, spinner);
        EditText editText2 = new EditText(context);
        editText2.setTextSize(12.0f);
        editText2.setSingleLine(true);
        String configValue2 = SwipeManager.getConfigValue("label_" + i);
        if (!configValue2.equals("none")) {
            editText2.setText(configValue2);
        }
        appPickerLabelEt = editText2;
        tbLabel(linearLayout, context, "自定义下滑标签");
        styleField(editText2);
        linearLayout.addView(editText2);
        tbLabel(linearLayout, context, "下滑标签字号");
        EditText editText3 = new EditText(context);
        editText3.setTextSize(12.0f);
        editText3.setSingleLine(true);
        styleField(editText3);
        String configValue3 = SwipeManager.getConfigValue("swipe_label_size_" + i);
        if (!configValue3.equals("none")) {
            editText3.setText(configValue3);
        }
        editText3.addTextChangedListener(new ConfigTextWatcher("swipe_label_size_" + i));
        linearLayout.addView(editText3);
        tbLabel(linearLayout, context, "下滑标签水平偏移(正右负左)");
        EditText editText4 = new EditText(context);
        editText4.setTextSize(12.0f);
        editText4.setSingleLine(true);
        styleField(editText4);
        String configValue4 = SwipeManager.getConfigValue("swipe_label_offset_x_" + i);
        if (!configValue4.equals("none")) {
            editText4.setText(configValue4);
        }
        editText4.addTextChangedListener(new ConfigTextWatcher("swipe_label_offset_x_" + i));
        linearLayout.addView(editText4);
        tbLabel(linearLayout, context, "下滑标签垂直偏移(正下负上)");
        EditText editText5 = new EditText(context);
        editText5.setTextSize(12.0f);
        editText5.setSingleLine(true);
        styleField(editText5);
        String configValue5 = SwipeManager.getConfigValue("swipe_label_offset_y_" + i);
        if (!configValue5.equals("none")) {
            editText5.setText(configValue5);
        }
        editText5.addTextChangedListener(new ConfigTextWatcher("swipe_label_offset_y_" + i));
        linearLayout.addView(editText5);
        tbLabel(linearLayout, context, "下滑标签颜色");
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        int i3 = (int) (context.getResources().getDisplayMetrics().density * 10.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = i3;
        linearLayout.addView(linearLayout2, layoutParams);
        addDialogColorBlock(linearLayout2, context, "swipe_label_color_light_" + i, "#FF000000");
        addDialogColorBlock(linearLayout2, context, "swipe_label_color_dark_" + i, "#F2FFFFFF");
        EditText editText6 = new EditText(context);
        editText6.setTextSize(12.0f);
        editText6.setSingleLine(true);
        String configValue6 = SwipeManager.getConfigValue("swipe_symbol_" + i);
        if (!configValue6.equals("none")) {
            editText6.setText(configValue6);
        }
        tbLabel(linearLayout, context, "自定义上滑符号");
        styleField(editText6);
        linearLayout.addView(editText6);
        EditText editText7 = new EditText(context);
        editText7.setTextSize(12.0f);
        editText7.setSingleLine(true);
        String configValue7 = SwipeManager.getConfigValue("swipe_symbol_display_" + i);
        if (!configValue7.equals("none")) {
            editText7.setText(configValue7);
        }
        tbLabel(linearLayout, context, "自定义上滑显示");
        styleField(editText7);
        linearLayout.addView(editText7);
        tbLabel(linearLayout, context, "上滑符号字号");
        EditText editText8 = new EditText(context);
        editText8.setTextSize(12.0f);
        editText8.setSingleLine(true);
        styleField(editText8);
        String configValue8 = SwipeManager.getConfigValue("swipe_symbol_size_" + i);
        if (!configValue8.equals("none")) {
            editText8.setText(configValue8);
        }
        editText8.addTextChangedListener(new ConfigTextWatcher("swipe_symbol_size_" + i));
        linearLayout.addView(editText8);
        EditText editText9 = new EditText(context);
        editText9.setTextSize(12.0f);
        editText9.setSingleLine(true);
        String configValue9 = SwipeManager.getConfigValue("swipe_symbol_offset_x_" + i);
        if (!configValue9.equals("none")) {
            editText9.setText(configValue9);
        }
        tbLabel(linearLayout, context, "上滑符号水平偏移（正右负左）");
        styleField(editText9);
        linearLayout.addView(editText9);
        EditText editText10 = new EditText(context);
        editText10.setTextSize(12.0f);
        editText10.setSingleLine(true);
        String configValue10 = SwipeManager.getConfigValue("swipe_symbol_offset_y_" + i);
        if (!configValue10.equals("none")) {
            editText10.setText(configValue10);
        }
        tbLabel(linearLayout, context, "上滑符号垂直偏移（正下负上）");
        styleField(editText10);
        linearLayout.addView(editText10);
        tbLabel(linearLayout, context, "上滑符号颜色");
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        int i4 = (int) (context.getResources().getDisplayMetrics().density * 10.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = i4;
        linearLayout.addView(linearLayout3, layoutParams2);
        addDialogColorBlock(linearLayout3, context, "swipe_symbol_color_light_" + i, "#FF000000");
        addDialogColorBlock(linearLayout3, context, "swipe_symbol_color_dark_" + i, "#F2FFFFFF");
        ScrollView scrollView = new ScrollView(context);
        scrollView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        scrollView.addView(linearLayout);
        builder.setView(scrollView);
        builder.setPositiveButton("确定", new KeyConfigSaveClick(i, spinner, editText2, editText6, textView, editText7, editText9, editText10));
        builder.setNegativeButton("清除", (DialogInterface.OnClickListener) null);
        builder.setNeutralButton("取消", (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        alertDialogShow.getButton(-2).setOnClickListener(new KeyConfigClearClick(i, textView, alertDialogShow));
    }

    public static void showLogoEditorDialog(Context context) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("自定义工具栏LOGO");
        EditText editText = new EditText(context);
        editText.setInputType(17);
        editText.setHint("图片链接，支持PNG/GIF/JPG格式");
        editText.setTextSize(12.0f);
        editText.setPadding(60, 30, 60, 30);
        TextView textView = new TextView(context);
        textView.setText(new File(SwipeManager.getLogoFilePath()).exists() ? "已设置（重启输入法生效）" : "未设置（重启输入法生效）");
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(48, 48, 48, 48);
        linearLayout.addView(textView);
        linearLayout.addView(editText);
        Button button = new Button(context);
        button.setText("从本地文件选择…");
        button.setOnClickListener(new SafLaunchClick(context, "logo_normal", textView));
        styleButton(button);
        linearLayout.addView(button);
        builder.setView(linearLayout);
        builder.setPositiveButton("下载并应用", new LogoUrlDownloadClick(context, editText));
        builder.setNeutralButton("恢复默认", new LogoResetClick(context));
        builder.setNegativeButton("关闭", (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        alertDialogShow.setCanceledOnTouchOutside(false);
        alertDialogShow.getWindow().setSoftInputMode(16);
    }

    public static void showSoundEditorDialog(Context context, int i) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("自定义按键音效链接");
        EditText editText = new EditText(context);
        editText.setInputType(17);
        editText.setHint("音频链接，支持MP3/OGG/WAV");
        editText.setTextSize(12.0f);
        editText.setPadding(60, 30, 60, 30);
        TextView textView = new TextView(context);
        textView.setText(new File(SwipeManager.getSoundFilePath(i)).exists() ? "已设置（立即生效）" : "未设置（使用默认音效）");
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(48, 48, 48, 48);
        linearLayout.addView(textView);
        linearLayout.addView(editText);
        Button button = new Button(context);
        button.setText("从本地文件选择…");
        button.setOnClickListener(new SafLaunchClick(context, "sound_" + i, textView));
        styleButton(button);
        linearLayout.addView(button);
        builder.setView(linearLayout);
        builder.setPositiveButton("下载并应用", new SoundUrlDownloadClick(context, i, editText));
        builder.setNeutralButton("恢复默认", new SoundResetClick(context, i));
        builder.setNegativeButton("关闭", (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        alertDialogShow.setCanceledOnTouchOutside(false);
        alertDialogShow.getWindow().setSoftInputMode(16);
    }

    public static void showTextEditorDialog(Context context, String str) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("颜色覆盖");
        EditText editText = new EditText(context);
        editText.setInputType(131073);
        editText.setMinLines(5);
        editText.setTextSize(12.0f);
        editText.setPadding(60, 30, 60, 30);
        String colorConf;
        try {
            colorConf = SwipeManager.readColorConf();
        } catch (IOException e) {
            colorConf = "none";
        }
        if (!colorConf.equals("none")) {
            editText.setText(colorConf);
        }
        builder.setView(editText);
        builder.setPositiveButton("确定", new TextEditorConfirmClick(editText));
        builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
        builder.setNeutralButton("颜色编辑", (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        alertDialogShow.setCanceledOnTouchOutside(false);
        alertDialogShow.getWindow().setSoftInputMode(16);
        alertDialogShow.getButton(-3).setOnClickListener(new PickColorAtCursorClick(context, editText));
    }

    public static void showToolbarButtonDialog(Context context, int i) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("侧栏按钮 " + i + " 配置");
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(24, 16, 24, 16);
        Spinner spinner = new Spinner(context);
        String[] strArr = new String[FunctionManager.ACTION_COUNT];
        for (int i2 = 0; i2 < FunctionManager.ACTION_COUNT; i2++) {
            strArr[i2] = FunctionManager.getDisplayName(i2);
        }
        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, strArr);
        arrayAdapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);
        spinner.setAdapter((SpinnerAdapter) arrayAdapter);
        spinner.setSelection(FunctionManager.getActionIndex(SwipeManager.getConfigValue(toolbarBtnKey(i, "_func"))), false);
        tbLabel(linearLayout, context, "功能选择（指令优先）");
        styleField(spinner);
        linearLayout.addView(spinner);
        EditText editText = new EditText(context);
        String configValue = SwipeManager.getConfigValue(toolbarBtnKey(i, "_func"));
        if (configValue.startsWith("cmd:")) {
            editText.setText(configValue.substring(4));
        }
        editText.setTextSize(14.0f);
        editText.setSingleLine(false);
        editText.setGravity(48);
        tbLabel(linearLayout, context, "自定义指令（多条用 ;; 分隔）");
        styleField(editText);
        linearLayout.addView(editText);
        EditText editText2 = new EditText(context);
        tbEditTextPrefill(SwipeManager.getConfigValue(toolbarBtnKey(i, "_icon")), editText2);
        editText2.setVisibility(8);
        toolbarIconEditText = editText2;
        Button button = new Button(context);
        button.setText("选择应用");
        button.setOnClickListener(new AppPickerClick(context, editText, editText2));
        styleButton(button);
        linearLayout.addView(button);
        EditText editText3 = new EditText(context);
        tbEditTextPrefill(SwipeManager.getConfigValue(toolbarBtnKey(i, "_text")), editText3);
        appPickerLabelEt = editText3;
        editText3.setTextSize(14.0f);
        editText3.setSingleLine(false);
        editText3.setGravity(48);
        tbLabel(linearLayout, context, "显示文本");
        styleField(editText3);
        linearLayout.addView(editText3);
        TextView textView = new TextView(context);
        StringBuilder sb = new StringBuilder();
        sb.append("按钮图标（");
        String configValue2 = SwipeManager.getConfigValue(toolbarBtnKey(i, "_icon"));
        sb.append((configValue2.equals("none") || configValue2.isEmpty()) ? "未设置" : "已设置");
        sb.append("）");
        textView.setText(sb.toString());
        textView.setTextColor(-7829368);
        textView.setTextSize(12.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        int i3 = (int) (context.getResources().getDisplayMetrics().density * 6.0f);
        layoutParams.topMargin = 8;
        layoutParams.bottomMargin = i3;
        textView.setLayoutParams(layoutParams);
        linearLayout.addView(textView);
        toolbarIconStateText = textView;
        SafLaunchClick safLaunchClick = new SafLaunchClick(context, "toolbar_icon_" + i, textView);
        Button button2 = new Button(context);
        button2.setText("选择文件");
        button2.setOnClickListener(safLaunchClick);
        styleHalfButton(button2);
        Button button3 = new Button(context);
        button3.setText("清除图标");
        button3.setOnClickListener(new ToolbarIconClearClick(editText2, textView));
        styleHalfButton(button3);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.addView(button2);
        linearLayout2.addView(button3);
        linearLayout.addView(linearLayout2);
        tbLabel(linearLayout, context, "图标大小");
        EditText editText4 = new EditText(context);
        tbEditTextPrefill(SwipeManager.getConfigValue(toolbarBtnKey(i, "_isize")), editText4);
        editText4.setTextSize(14.0f);
        editText4.setSingleLine(true);
        toolbarIconSizeEditText = editText4;
        styleField(editText4);
        linearLayout.addView(editText4);
        EditText editText5 = new EditText(context);
        tbEditTextPrefill(SwipeManager.getConfigValue(toolbarBtnKey(i, "_ox")), editText5);
        editText5.setTextSize(14.0f);
        editText5.setSingleLine(true);
        tbLabel(linearLayout, context, "水平位移（正右负左）");
        styleField(editText5);
        linearLayout.addView(editText5);
        EditText editText6 = new EditText(context);
        tbEditTextPrefill(SwipeManager.getConfigValue(toolbarBtnKey(i, "_oy")), editText6);
        editText6.setTextSize(14.0f);
        editText6.setSingleLine(true);
        tbLabel(linearLayout, context, "垂直位移（正下负上）");
        styleField(editText6);
        linearLayout.addView(editText6);
        tbLabel(linearLayout, context, "文本字号");
        EditText editText7 = new EditText(context);
        tbEditTextPrefill(SwipeManager.getConfigValue(toolbarBtnKey(i, "_tsize")), editText7);
        editText7.setTextSize(14.0f);
        editText7.setSingleLine(true);
        toolbarSizeEditText = editText7;
        styleField(editText7);
        linearLayout.addView(editText7);
        tbLabel(linearLayout, context, "文本颜色");
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout.addView(linearLayout3);
        addDialogColorBlock(linearLayout3, context, toolbarBtnKey(i, "_tcolor"), "#FF222222");
        addDialogColorBlock(linearLayout3, context, toolbarBtnKey(i, "_tcolor_dark"), "#FFE0E0E0");
        tbLabel(linearLayout, context, "文本按钮背景");
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout.addView(linearLayout4);
        addDialogColorBlock(linearLayout4, context, toolbarBtnKey(i, "_bgcolor"), "#FFDADCE0");
        addDialogColorBlock(linearLayout4, context, toolbarBtnKey(i, "_bgcolor_dark"), "#FF3A3E45");
        tbLabel(linearLayout, context, "文本按钮背景圆角");
        EditText editText8 = new EditText(context);
        tbEditTextPrefill(SwipeManager.getConfigValue(toolbarBtnKey(i, "_radius")), editText8);
        editText8.setTextSize(14.0f);
        editText8.setSingleLine(true);
        toolbarRadiusEditText = editText8;
        styleField(editText8);
        linearLayout.addView(editText8);
        toolbarColorLightEditText = null;
        toolbarColorDarkEditText = null;
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        builder.setView(scrollView);
        builder.setPositiveButton("确定", new ToolbarBtnSaveClick(context, i, spinner, editText, editText3, editText2, editText5, editText6));
        builder.setNegativeButton("清除该按钮", (DialogInterface.OnClickListener) null);
        builder.setNeutralButton("取消", (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        alertDialogShow.getButton(-2).setOnClickListener(new ToolbarBtnClearConfirmClick(context, i, alertDialogShow));
    }

    public static void showToolbarSortMenu(Context context, int i) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("工具栏按钮");
        builder.setItems(new CharSequence[]{"✎ 编辑", "◀ 向左移动", "▶ 向右移动"}, new ToolbarSortMenuClick(context, i));
        builder.setNegativeButton("取消", (DialogInterface.OnClickListener) null);
        builder.show();
    }

    public static void showWallpaperEditorDialog(Context context) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("自定义键盘壁纸");
        EditText editText = new EditText(context);
        editText.setInputType(17);
        editText.setHint("图片/视频链接，支持 PNG/GIF/JPG/MP4");
        editText.setTextSize(12.0f);
        editText.setPadding(60, 30, 60, 30);
        TextView textView = new TextView(context);
        textView.setText(new File(SwipeManager.getWallpaperFilePath()).exists() ? "已设置（重新打开键盘生效）" : "未设置（重新打开键盘生效）");
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(48, 48, 48, 48);
        linearLayout.addView(textView);
        linearLayout.addView(editText);
        Button button = new Button(context);
        button.setText("从本地文件选择…");
        button.setOnClickListener(new SafLaunchClick(context, "wallpaper_bg", textView));
        styleButton(button);
        linearLayout.addView(button);
        builder.setView(linearLayout);
        builder.setPositiveButton("下载并应用", new WallpaperUrlDownloadClick(context, editText));
        builder.setNeutralButton("恢复默认", new WallpaperResetClick(context));
        builder.setNegativeButton("关闭", (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        alertDialogShow.setCanceledOnTouchOutside(false);
        alertDialogShow.getWindow().setSoftInputMode(16);
    }

    static void showWebServerDialog(Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(24, 16, 24, 16);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        styleField(linearLayout2);
        TextView textView = new TextView(context);
        textView.setText("启动管理服务器");
        textView.setTextSize(14.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2);
        layoutParams.weight = 1.0f;
        linearLayout2.addView(textView, layoutParams);
        SwitchMaterial switchMaterial = new SwitchMaterial(context);
        switchMaterial.setChecked(WebServer.isRunning());
        linearLayout2.addView(switchMaterial);
        linearLayout.addView(linearLayout2);
        tbLabel(linearLayout, context, "状态");
        EditText editText = new EditText(context);
        editText.setSingleLine(false);
        editText.setKeyListener(null);
        editText.setTextIsSelectable(true);
        editText.setTextSize(12.0f);
        editText.setMinLines(3);
        editText.setVerticalScrollBarEnabled(true);
        styleField(editText);
        editText.setText(webServerStatusText());
        linearLayout.addView(editText);
        switchMaterial.setOnCheckedChangeListener(new WebServerToggleListener(context, switchMaterial, editText));
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("管理服务器");
        builder.setView(scrollView);
        builder.setPositiveButton("复制地址", new WebServerCopyClick(context));
        builder.setNeutralButton("打开浏览器", new WebServerOpenClick(context));
        builder.setNegativeButton("关闭", (DialogInterface.OnClickListener) null);
        builder.show();
    }

    private static String specDef(String str) {
        int iIndexOf = str.indexOf(35);
        return iIndexOf >= 0 ? str.substring(iIndexOf) : "#FF000000";
    }

    private static String specKey(String str) {
        int iIndexOf = str.indexOf(35);
        return iIndexOf >= 0 ? str.substring(0, iIndexOf) : str;
    }

    private static void styleBg(View view) {
        int i;
        int i2;
        float f = view.getResources().getDisplayMetrics().density;
        if (ThemeManager.isDarkMode()) {
            i = -14276562;
            i2 = -12960187;
        } else {
            i = -789258;
            i2 = -1775637;
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        float f2 = 12.0f * f;
        gradientDrawable.setCornerRadius(f2);
        gradientDrawable.setColor(i);
        gradientDrawable.setStroke(1, i2);
        view.setBackground(gradientDrawable);
        int i3 = (int) f2;
        int i4 = (int) (f * 9.0f);
        view.setPadding(i3, i4, i3, i4);
    }

    public static void styleButton(Button button) {
        styleBg(button);
        button.setTextColor(ThemeManager.isDarkMode() ? -1513240 : -14737633);
        button.setStateListAnimator(null);
        button.setElevation(button.getResources().getDisplayMetrics().density * 2.0f);
        int i = (int) (button.getResources().getDisplayMetrics().density * 10.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = i;
        button.setLayoutParams(layoutParams);
    }

    public static void styleField(View view) {
        styleBg(view);
        float f = view.getResources().getDisplayMetrics().density;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = (int) (f * 10.0f);
        view.setLayoutParams(layoutParams);
    }

    private static void styleHalfButton(Button button) {
        styleButton(button);
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) button.getLayoutParams();
        layoutParams.width = 0;
        layoutParams.weight = 1.0f;
        layoutParams.rightMargin = 8;
    }

    public static void swapToolbarSlots(int i, int i2) throws NumberFormatException {
        String[] strArr = {"_func", "_text", "_icon", "_ox", "_oy", "_tsize", "_isize", "_tcolor", "_tcolor_dark", "_bgcolor", "_bgcolor_dark", "_radius"};
        for (int i3 = 0; i3 < 12; i3++) {
            String str = strArr[i3];
            String str2 = toolbarBtnKey(i, str);
            String str3 = toolbarBtnKey(i2, str);
            String swipeConfigRaw = SwipeManager.getSwipeConfigRaw(str2);
            SwipeManager.saveSwipeConfig(str2, SwipeManager.getSwipeConfigRaw(str3));
            SwipeManager.saveSwipeConfig(str3, swipeConfigRaw);
        }
    }

    private static EditText tbEdit(Context context, String str) {
        EditText editText = new EditText(context);
        editText.setTextSize(14.0f);
        editText.setSingleLine(true);
        if (str != null) {
            editText.setText(str);
        }
        return editText;
    }

    private static void tbEditTextPrefill(String str, EditText editText) {
        if (str.equals("none") || str.isEmpty()) {
            return;
        }
        editText.setText(str);
    }

    public static void tbLabel(LinearLayout linearLayout, Context context, String str) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(12.0f);
        textView.setTextColor(-7829368);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMargins(0, 8, 0, (int) (context.getResources().getDisplayMetrics().density * 6.0f));
        textView.setLayoutParams(layoutParams);
        linearLayout.addView(textView);
    }

    public static String toolbarBtnKey(int i, String str) {
        return "toolbar_btn_" + i + str;
    }

    public static int toolbarNeighborSlot(int i, int i2) {
        do {
            i += i2;
            if (i < 1 || i > 12) {
                return 0;
            }
        } while (toolbarSlotEmpty(i));
        return i;
    }

    public static boolean toolbarSlotEmpty(int i) {
        return SwipeManager.getConfigValue(toolbarBtnKey(i, "_func")).equals("none") && SwipeManager.getConfigValue(toolbarBtnKey(i, "_text")).equals("none") && SwipeManager.getConfigValue(toolbarBtnKey(i, "_icon")).equals("none");
    }

    public static void updateSaturationBackground(SeekBar seekBar, int i) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-1, i});
        gradientDrawable.setCornerRadius(10.0f);
        seekBar.setBackground(gradientDrawable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String webServerStatusText() {
        if (!WebServer.isRunning()) {
            return "未启动。";
        }
        String lanUrl = WebServer.getLanUrl();
        String loopbackUrl = WebServer.getLoopbackUrl();
        String token = WebServer.getToken();
        StringBuilder sb = new StringBuilder();
        sb.append("服务器已启动。\n\n");
        if (lanUrl != null) {
            sb.append("电脑浏览器（同一局域网）：\n").append(lanUrl).append("\n\n");
        }
        if (loopbackUrl != null) {
            sb.append("手机本机浏览器：\n").append(loopbackUrl).append("\n\n");
        }
        StringBuilder sbAppend = sb.append("token：");
        if (token == null) {
            token = "—";
        }
        sbAppend.append(token).append("\n\n");
        sb.append("关闭或重启输入法后服务自动停止。");
        return sb.toString();
    }
}
