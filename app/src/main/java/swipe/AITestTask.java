package swipe;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.widget.EditText;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;

/* Decompiled from the original swipe.dex. */
public class AITestTask implements Runnable {
    public String apiKey;
    public String apiUrl;
    public String body;
    public Context ctx;
    public int mode;
    public EditText respEt;
    public String result;

    public static String buildBody(String str, String str2) {
        StringBuilder sb = new StringBuilder();
        sb.append("{\"model\":\"").append(AITask.escapeJson(str));
        sb.append("\",\"messages\":[{\"role\":\"user\",\"content\":\"");
        sb.append("你好");
        sb.append("\"}]");
        if (str2 != null && !str2.isEmpty()) {
            sb.append(",\"reasoning_effort\":\"").append(AITask.escapeJson(str2)).append("\"");
        }
        sb.append("}");
        return sb.toString();
    }

    public static String contentOf(String str) {
        try {
            return new JSONObject(str).getJSONArray("choices").getJSONObject(0).getJSONObject("message").getString("content").trim();
        } catch (Throwable th) {
            return "";
        }
    }

    private static String endpoint(String str) {
        if (str == null) {
            return "";
        }
        while (true) {
            int length = str.length();
            if (length <= 0) {
                break;
            }
            int i = length - 1;
            if (str.charAt(i) != '/') {
                break;
            }
            str = str.substring(0, i);
        }
        return str.endsWith("/chat/completions") ? str : str + "/chat/completions";
    }

    private static String readAll(InputStream inputStream) throws IOException {
        if (inputStream == null) {
            return "";
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int i = inputStream.read(bArr);
            if (i <= 0) {
                inputStream.close();
                return byteArrayOutputStream.toString("UTF-8");
            }
            byteArrayOutputStream.write(bArr, 0, i);
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.mode != 0) {
            EditText editText = this.respEt;
            String str = this.result;
            if (editText == null || str == null) {
                return;
            }
            editText.setText(str);
            return;
        }
        try {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(endpoint(this.apiUrl)).openConnection();
            httpURLConnection.setConnectTimeout(30000);
            httpURLConnection.setReadTimeout(30000);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            String str2 = this.apiKey;
            if (str2 != null && !str2.equals("none") && !str2.isEmpty()) {
                httpURLConnection.setRequestProperty("Authorization", "Bearer " + str2);
            }
            httpURLConnection.setDoOutput(true);
            OutputStream outputStream = httpURLConnection.getOutputStream();
            outputStream.write(this.body.getBytes());
            outputStream.close();
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode != 200) {
                this.result = "HTTP " + responseCode + "\n" + readAll(httpURLConnection.getErrorStream());
            } else {
                this.result = readAll(httpURLConnection.getInputStream());
            }
        } catch (Throwable th) {
            String message = th.getMessage();
            if (message == null || message.isEmpty()) {
                message = "网络请求异常";
            }
            this.result = message;
        }
        this.mode = 1;
        new Handler(Looper.getMainLooper()).post(this);
    }
}
