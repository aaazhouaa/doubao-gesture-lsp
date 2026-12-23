package swipe;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.view.inputmethod.InputConnection;
import android.widget.Toast;
import com.bytedance.android.doubaoime.ImeService;
import com.bytedance.android.doubaoime.KeyboardJni;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;

/* Decompiled from the original swipe.dex. */
public class AITask implements Runnable {
    public String apiKey;
    public String apiUrl;
    public Context ctx;
    public boolean hadSel;
    public InputConnection ic;
    public int mode;
    public String model;
    public String prompt;
    public String result;
    public int selEnd;
    public int selStart;
    public String text;

    public static String escapeJson(String str) {
        if (str == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '\"') {
                sb.append("\\\"");
            } else if (cCharAt == '\\') {
                sb.append("\\\\");
            } else if (cCharAt == '\n') {
                sb.append("\\n");
            } else if (cCharAt == '\r') {
                sb.append("\\r");
            } else if (cCharAt == '\t') {
                sb.append("\\t");
            } else if (cCharAt >= ' ') {
                sb.append(cCharAt);
            }
        }
        return sb.toString();
    }

    public static boolean launchVoicePolish(String str) {
        ImeService service;
        InputConnection currentInputConnection;
        Context applicationContext;
        ExtractedText extractedText;
        if (!SwipeManager.getConfigValue("ai_voice_polish").equals("true")) {
            return false;
        }
        String configValue = SwipeManager.getConfigValue("ai_voice_prompt");
        if (configValue.equals("none") || configValue.isEmpty() || (service = KeyboardJni.getService()) == null || (currentInputConnection = service.getCurrentInputConnection()) == null || (applicationContext = service.getApplicationContext()) == null || (extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0)) == null) {
            return false;
        }
        AITask aITask = new AITask();
        aITask.prompt = configValue;
        aITask.text = str;
        CharSequence charSequence = extractedText.text;
        if (charSequence != null) {
            String string = charSequence.toString();
            if (string.equals(str)) {
                aITask.hadSel = true;
                aITask.selStart = 0;
                aITask.selEnd = string.length();
            } else {
                int iIndexOf = string.indexOf(str);
                if (iIndexOf >= 0) {
                    aITask.hadSel = true;
                    aITask.selStart = iIndexOf;
                    aITask.selEnd = iIndexOf + str.length();
                } else {
                    aITask.hadSel = false;
                }
            }
        } else {
            aITask.hadSel = false;
        }
        aITask.apiUrl = SwipeManager.getConfigValueOr("ai_api_url", SwipeManager.DEFAULT_AI_API_URL);
        aITask.apiKey = SwipeManager.getConfigValue("ai_api_key");
        aITask.model = SwipeManager.getConfigValueOr("ai_model", SwipeManager.DEFAULT_AI_MODEL);
        String str2 = aITask.apiUrl;
        String str3 = aITask.model;
        if (str2 == null || str2.equals("none") || str2.isEmpty() || str3 == null || str3.equals("none") || str3.isEmpty()) {
            ToastR toastR = new ToastR();
            toastR.c = applicationContext;
            toastR.m = "请先在设置中配置 AI 接口地址和模型";
            new Handler(Looper.getMainLooper()).post(toastR);
            return false;
        }
        if (SwipeManager.getConfigValue("ai_clip_backup").equals("true")) {
            ((ClipboardManager) applicationContext.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("text", aITask.text));
        }
        AiBusy.show(applicationContext);
        new Thread(aITask).start();
        return true;
    }

    @Override // java.lang.Runnable
    public void run() {
        InputConnection currentInputConnection;
        if (this.mode == 2) {
            AiBusy.hide();
            Context context = this.ctx;
            String str = this.result;
            if (context == null || str == null) {
                return;
            }
            Toast.makeText(context, str, 1).show();
            return;
        }
        if (this.mode == 1) {
            AiBusy.hide();
            try {
                ImeService service = KeyboardJni.getService();
                if (service == null || (currentInputConnection = service.getCurrentInputConnection()) == null) {
                    return;
                }
                currentInputConnection.beginBatchEdit();
                this.ic = currentInputConnection;
                if (!this.hadSel) {
                    ExtractedText extractedText = currentInputConnection.getExtractedText(new ExtractedTextRequest(), 0);
                    if (extractedText != null && extractedText.text != null) {
                        currentInputConnection.setSelection(0, extractedText.text.length());
                    }
                    currentInputConnection.endBatchEdit();
                    this.ic = null;
                    return;
                }
                currentInputConnection.setSelection(this.selStart, this.selEnd);
                currentInputConnection.commitText(this.result, 1);
                currentInputConnection.endBatchEdit();
                this.ic = null;
                return;
            } catch (Throwable th) {
                InputConnection inputConnection = this.ic;
                if (inputConnection != null) {
                    inputConnection.endBatchEdit();
                    this.ic = null;
                    return;
                }
                return;
            }
        }
        try {
            String strSubstring = this.apiUrl;
            while (true) {
                int length = strSubstring.length();
                if (length <= 0) {
                    break;
                }
                int i = length - 1;
                if (strSubstring.charAt(i) != '/') {
                    break;
                } else {
                    strSubstring = strSubstring.substring(0, i);
                }
            }
            if (!strSubstring.endsWith("/chat/completions")) {
                strSubstring = strSubstring + "/chat/completions";
            }
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(strSubstring).openConnection();
            httpURLConnection.setConnectTimeout(30000);
            httpURLConnection.setReadTimeout(30000);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            String str2 = this.apiKey;
            if (str2 != null && !str2.equals("none") && !str2.isEmpty()) {
                httpURLConnection.setRequestProperty("Authorization", "Bearer " + str2);
            }
            StringBuilder sb = new StringBuilder();
            sb.append("{\"model\":\"").append(escapeJson(this.model));
            sb.append("\",\"messages\":[{\"role\":\"system\",\"content\":\"");
            sb.append(escapeJson(this.prompt));
            sb.append("\"},{\"role\":\"user\",\"content\":\"");
            sb.append(escapeJson(this.text));
            sb.append("\"}]");
            String strAiEffortValue = SwipeManager.aiEffortValue();
            if (strAiEffortValue != null && !strAiEffortValue.isEmpty()) {
                sb.append(",\"reasoning_effort\":\"").append(escapeJson(strAiEffortValue)).append("\"");
            }
            sb.append("}");
            String string = sb.toString();
            httpURLConnection.setDoOutput(true);
            OutputStream outputStream = httpURLConnection.getOutputStream();
            outputStream.write(string.getBytes());
            outputStream.close();
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode != 200) {
                this.result = "AI 请求失败: HTTP " + responseCode;
                this.mode = 2;
            } else {
                InputStream inputStream = httpURLConnection.getInputStream();
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                while (true) {
                    int i2 = inputStream.read(bArr);
                    if (i2 <= 0) {
                        break;
                    } else {
                        byteArrayOutputStream.write(bArr, 0, i2);
                    }
                }
                inputStream.close();
                String string2 = new JSONObject(byteArrayOutputStream.toString("UTF-8")).getJSONArray("choices").getJSONObject(0).getJSONObject("message").getString("content");
                if (string2 != null) {
                    String strTrim = string2.trim();
                    if (strTrim.length() > 0) {
                        this.result = strTrim;
                        this.mode = 1;
                    } else {
                        this.result = "AI 返回为空";
                        this.mode = 2;
                    }
                } else {
                    this.result = "AI 返回为空";
                    this.mode = 2;
                }
            }
            new Handler(Looper.getMainLooper()).post(this);
        } catch (Throwable th2) {
            String message = th2.getMessage();
            if (message == null || message.isEmpty()) {
                message = "网络请求异常";
            }
            this.result = message;
            this.mode = 2;
            new Handler(Looper.getMainLooper()).post(this);
        }
    }
}
