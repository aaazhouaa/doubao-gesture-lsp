package swipe;

import android.content.Context;
import android.os.ParcelFileDescriptor;
import android.os.Process;
import android.util.Xml;
import com.bytedance.android.doubaoime.KeyboardJni;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.StringReader;
import java.io.UnsupportedEncodingException;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.NetworkInterface;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.SocketException;
import java.security.SecureRandom;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* Decompiled from the original swipe.dex. */
public final class WebServer {
    private static final int DEFAULT_PORT = 18081;
    private static volatile WebServer INSTANCE = null;
    private static final long MAX_BODY_TEXT = 67108864;
    private static final long MAX_DOWNLOAD_BYTES = 67108864;
    private static final long MAX_UPLOAD = 268435456;
    private static final String TAG = "DBI-Web";
    private final Context appCtx;
    private final HashMap<String, byte[]> assetCache = new HashMap<>();
    private final File filesDir;
    private final File filesRoot;
    private volatile int port;
    private volatile boolean running;
    private ServerSocket server;
    private final String token;

    private WebServer(String str, File file, Context context) {
        this.token = str;
        this.filesDir = file;
        File parentFile = file == null ? null : file.getParentFile();
        this.filesRoot = parentFile != null ? parentFile : file;
        this.appCtx = context;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void acceptLoop() {
        while (this.running) {
            try {
                final Socket socketAccept = this.server.accept();
                Thread thread = new Thread(new Runnable() {
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            WebServer.this.handle(socketAccept);
                        } catch (Exception e) {
                            android.util.Log.w(TAG, "处理连接出错: " + e);
                        }
                    }
                }, "dbi-web-conn");
                thread.setDaemon(true);
                thread.start();
            } catch (IOException e) {
                if (this.running) {
                    android.util.Log.w(TAG, "accept 退出: " + e);
                    return;
                }
                return;
            }
        }
    }

    private boolean bind(int i) {
        try {
            ServerSocket serverSocket = new ServerSocket();
            serverSocket.setReuseAddress(true);
            serverSocket.bind(new InetSocketAddress(i));
            this.server = serverSocket;
            this.port = serverSocket.getLocalPort();
            return true;
        } catch (IOException e) {
            android.util.Log.w(TAG, "bind(" + i + ") 失败: " + e);
            return false;
        }
    }

    private static int clamp(int i, int i2, int i3) {
        return i < i2 ? i2 : i > i3 ? i3 : i;
    }

    private String clipCountJson() {
        try {
            return "{\"ok\":true,\"total\":" + NativeManager.getClipboardCount() + "}";
        } catch (Throwable th) {
            return errorJson("clipboard 不可用: " + th);
        }
    }

    private void clipExport(Socket socket) throws IOException {
        int iIndexOf;
        int iIndexOf2;
        int clipboardCount = NativeManager.getClipboardCount();
        StringBuilder sb = new StringBuilder("[");
        boolean z = true;
        for (int i = 0; i < clipboardCount; i++) {
            String clipboardEntryAt = NativeManager.getClipboardEntryAt(i, 0);
            if (clipboardEntryAt != null && !clipboardEntryAt.isEmpty() && (iIndexOf = clipboardEntryAt.indexOf(2)) >= 0 && (iIndexOf2 = clipboardEntryAt.indexOf(2, iIndexOf + 1)) >= 0) {
                long j = parseLong(clipboardEntryAt.substring(0, iIndexOf), 0L);
                String strSubstring = clipboardEntryAt.substring(iIndexOf2 + 1);
                if (!strSubstring.isEmpty()) {
                    if (!z) {
                        sb.append(',');
                    }
                    sb.append("{\"ts\":").append(j).append(",\"text\":").append(jsonStr(strSubstring)).append('}');
                    z = false;
                }
            }
        }
        sb.append(']');
        byte[] bytes = sb.toString().getBytes("UTF-8");
        OutputStream outputStream = socket.getOutputStream();
        writeHead(outputStream, 200, "application/json; charset=utf-8", bytes.length, "no-store", contentDisposition("clipboard.json"));
        outputStream.write(bytes);
        outputStream.flush();
    }

    private void clipImport(Socket socket, InputStream inputStream, long j) throws IOException {
        byte[] bodyBytes = readBodyBytes(inputStream, j);
        if (bodyBytes == null) {
            respond(socket, 413, "application/json; charset=utf-8", errorJson("文件过大"));
            return;
        }
        NativeManager.beginClipImport();
        try {
            JSONArray jSONArray = new JSONArray(new String(bodyBytes, "UTF-8"));
            int i = 0;
            for (int length = jSONArray.length() - 1; length >= 0; length--) {
                JSONObject jSONObject = jSONArray.getJSONObject(length);
                String strOptString = jSONObject.optString("text", "");
                if (!strOptString.isEmpty()) {
                    long jOptLong = jSONObject.optLong("ts", 0L);
                    if (jOptLong <= 0) {
                        jOptLong = System.currentTimeMillis() / 1000;
                    }
                    NativeManager.addClipboardTextAt(strOptString, jOptLong);
                    i++;
                }
            }
            NativeManager.endClipImport();
            respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"added\":" + i + "}");
        } catch (Throwable th) {
            try {
                respond(socket, 400, "application/json; charset=utf-8", errorJson("JSON 解析失败: " + th));
            } finally {
                NativeManager.endClipImport();
            }
        }
    }

    private String clipItemJson(String str) {
        long j;
        int i = parseInt(param(str, "index"), -1);
        if (i < 0) {
            return errorJson("index 必填");
        }
        try {
            String clipboardEntryAt = NativeManager.getClipboardEntryAt(i, clamp(parseInt(param(str, "preview"), 0), 0, 100000000));
            if (clipboardEntryAt == null || clipboardEntryAt.isEmpty()) {
                return errorJson("越界或空条目");
            }
            int iIndexOf = clipboardEntryAt.indexOf(2);
            long j2 = 0;
            if (iIndexOf >= 0) {
                long j3 = parseLong(clipboardEntryAt.substring(0, iIndexOf), 0L);
                int i2 = iIndexOf + 1;
                int iIndexOf2 = clipboardEntryAt.indexOf(2, i2);
                if (iIndexOf2 >= 0) {
                    long j4 = parseLong(clipboardEntryAt.substring(i2, iIndexOf2), 0L);
                    clipboardEntryAt = clipboardEntryAt.substring(iIndexOf2 + 1);
                    j = j4;
                    j2 = j3;
                } else {
                    clipboardEntryAt = clipboardEntryAt.substring(i2);
                    j = 0;
                    j2 = j3;
                }
            } else {
                j = 0;
            }
            return "{\"ok\":true,\"i\":" + i + ",\"ts\":" + j2 + ",\"orig\":" + j + ",\"text\":" + jsonStr(clipboardEntryAt) + "}";
        } catch (Throwable th) {
            return errorJson("clipboard 不可用: " + th);
        }
    }

    private String clipListJson(String str) {
        int offset = Math.max(0, parseInt(param(str, "offset"), 0));
        int limit = clamp(parseInt(param(str, "limit"), 50), 1, 500);
        int preview = clamp(parseInt(param(str, "preview"), 200), 0, 100000);
        try {
            int total = NativeManager.getClipboardCount();
            JSONArray items = null;
            if (offset < total) {
                try {
                    String page = NativeManager.clipEnginePage(offset, Math.min(limit, total - offset));
                    items = page != null ? new JSONObject(page).optJSONArray("items") : null;
                } catch (Throwable th) {
                    items = null;
                }
            }
            StringBuilder sb = new StringBuilder();
            if (items != null) {
                int shown = 0;
                for (int i = 0; i < items.length() && shown < limit; i++) {
                    JSONObject item = items.optJSONObject(i);
                    if (item == null) {
                        continue;
                    }
                    String phrase = item.optString("phrase", "");
                    if (phrase.isEmpty()) {
                        continue;
                    }
                    long timestamp = item.optLong("timestamp", 0L) / 1000L;
                    long originalLength = item.optLong("content_length", phrase.length());
                    String text = phrase;
                    if (preview > 0 && phrase.length() > preview) {
                        text = phrase.substring(0, preview);
                    }
                    boolean truncated = originalLength > text.length();
                    if (shown > 0) {
                        sb.append(',');
                    }
                    sb.append("{\"i\":").append(offset + i)
                            .append(",\"id\":").append(jsonStr(item.optString("id", "")))
                            .append(",\"ts\":").append(timestamp)
                            .append(",\"len\":").append(text.length())
                            .append(",\"orig\":").append(originalLength)
                            .append(",\"truncated\":").append(truncated)
                            .append(",\"text\":").append(jsonStr(text))
                            .append('}');
                    shown++;
                }
            }
            return "{\"ok\":true,\"total\":" + total + ",\"offset\":" + offset + ",\"limit\":" + limit + ",\"items\":[" + sb + "]}";
        } catch (Throwable th) {
            return errorJson("clipboard 不可用: " + th);
        }
    }

    private String clipSearchJson(String str) throws UnsupportedEncodingException {
        String strUrlDecode = urlDecode(param(str, "q"));
        if (strUrlDecode.isEmpty()) {
            return errorJson("q 必填");
        }
        try {
            String strSearchClipboardHistoryEx = NativeManager.searchClipboardHistoryEx(strUrlDecode, clamp(parseInt(param(str, "limit"), 50), 1, 1000), clamp(parseInt(param(str, "preview"), 200), 0, 100000));
            int i = -1;
            String[] strArrSplit = strSearchClipboardHistoryEx == null ? new String[0] : strSearchClipboardHistoryEx.split("\u0001", -1);
            int i2 = strArrSplit.length > 0 ? parseInt(strArrSplit[0], 0) : 0;
            StringBuilder sb = new StringBuilder();
            int i3 = 1;
            int i4 = 0;
            while (i3 <= i2 && i3 < strArrSplit.length) {
                String[] strArrSplit2 = strArrSplit[i3].split("\u0002", 5);
                if (strArrSplit2.length >= 5) {
                    int i5 = parseInt(strArrSplit2[0], i);
                    long j = parseLong(strArrSplit2[1], 0L);
                    long j2 = parseLong(strArrSplit2[2], 0L);
                    String str2 = strArrSplit2[3];
                    String str3 = strArrSplit2[4];
                    if (i4 > 0) {
                        sb.append(',');
                    }
                    sb.append("{\"i\":").append(i5).append(",\"id\":").append(jsonStr(str2)).append(",\"ts\":").append(j).append(",\"previewLen\":").append(str3.length()).append(",\"orig\":").append(j2).append(",\"truncated\":").append(j2 > ((long) str3.length())).append(",\"text\":").append(jsonStr(str3)).append('}');
                    i4++;
                }
                i3++;
                i = -1;
            }
            return "{\"ok\":true,\"q\":" + jsonStr(strUrlDecode) + ",\"count\":" + i2 + ",\"shown\":" + i4 + ",\"items\":[" + ((Object) sb) + "]}";
        } catch (Throwable th) {
            return errorJson("clipboard 不可用: " + th);
        }
    }

    private String clipStatsJson(String str) {
        long j;
        boolean z = "1".equals(param(str, "all")) || "true".equalsIgnoreCase(param(str, "all"));
        int i = 366;
        int iClamp = clamp(parseInt(param(str, "days"), 14), 1, 366);
        try {
            int clipboardCount = NativeManager.getClipboardCount();
            long epochDay = LocalDate.now().toEpochDay();
            int iMax = Math.max(0, clipboardCount);
            long[] jArr = new long[iMax];
            long j2 = Long.MAX_VALUE;
            int i2 = 0;
            int i3 = 0;
            while (true) {
                if (i2 >= clipboardCount) {
                    j = 0;
                    break;
                }
                try {
                    long[] jArrClipEngineTimestamps = NativeManager.clipEngineTimestamps(i2, 50);
                    if (jArrClipEngineTimestamps == null) {
                        j = 0;
                        break;
                    }
                    j = 0;
                    if (jArrClipEngineTimestamps.length == 0) {
                        break;
                    }
                    for (long j3 : jArrClipEngineTimestamps) {
                        if (j3 > 0) {
                            if (i3 < iMax) {
                                jArr[i3] = j3;
                                i3++;
                            }
                            if (j3 < j2) {
                                j2 = j3;
                            }
                        }
                    }
                    i2 += 50;
                } catch (Throwable th) {
                    j = 0;
                }
            }
            if (!z || i3 <= 0) {
                i = iClamp;
            } else {
                int epochDay2 = ((int) (epochDay - Instant.ofEpochSecond(j2).atZone(ZoneId.systemDefault()).toLocalDate().toEpochDay())) + 1;
                int i4 = epochDay2 >= 1 ? epochDay2 : 1;
                if (i4 <= 366) {
                    i = i4;
                }
            }
            long[] jArr2 = new long[i];
            ZoneId zoneIdSystemDefault = ZoneId.systemDefault();
            for (int i5 = 0; i5 < i3; i5++) {
                long epochDay3 = epochDay - Instant.ofEpochSecond(jArr[i5]).atZone(zoneIdSystemDefault).toLocalDate().toEpochDay();
                if (epochDay3 >= j && epochDay3 < i) {
                    int i6 = (int) ((i - 1) - epochDay3);
                    jArr2[i6] = jArr2[i6] + 1;
                }
            }
            StringBuilder sb = new StringBuilder();
            for (int i7 = 0; i7 < i; i7++) {
                long epochSecond = LocalDate.ofEpochDay(epochDay - ((i - 1) - i7)).atStartOfDay(zoneIdSystemDefault).toEpochSecond();
                if (i7 > 0) {
                    sb.append(',');
                }
                sb.append("{\"t\":").append(epochSecond).append(",\"c\":").append(jArr2[i7]).append('}');
            }
            return "{\"ok\":true,\"total\":" + clipboardCount + ",\"days\":" + i + ",\"buckets\":[" + ((Object) sb) + "]}";
        } catch (Throwable th2) {
            return errorJson("clipboard 不可用: " + th2);
        }
    }

    private static void collectFiles(File file, List<File> list) {
        if (file.isFile()) {
            String name = file.getName();
            if (name.endsWith(".webtmp") || name.startsWith(".web_")) {
                return;
            }
            list.add(file);
            return;
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            return;
        }
        Arrays.sort(fileArrListFiles);
        for (File file2 : fileArrListFiles) {
            collectFiles(file2, list);
        }
    }

    private static String commonPrefix(List<String> list) {
        if (list.isEmpty()) {
            return "";
        }
        String[] strArrSplit = list.get(0).split(File.separator);
        int length = strArrSplit.length;
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            String[] strArrSplit2 = it.next().split(File.separator);
            int iMin = Math.min(length, strArrSplit2.length);
            int i = 0;
            while (i < iMin && strArrSplit[i].equals(strArrSplit2[i])) {
                i++;
            }
            length = i;
        }
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < length; i2++) {
            if (i2 > 0) {
                sb.append(File.separator);
            }
            sb.append(strArrSplit[i2]);
        }
        return sb.toString();
    }

    private void configExport(Socket socket) throws IOException {
        File fileConfigFile = configFile();
        if (fileConfigFile == null || !fileConfigFile.isFile()) {
            respond(socket, 404, "text/plain; charset=utf-8", "配置文件不存在");
            return;
        }
        long length = fileConfigFile.length();
        OutputStream outputStream = socket.getOutputStream();
        writeHead(outputStream, 200, "text/xml; charset=utf-8", length, "no-store", contentDisposition("swipe_preferences.xml"));
        FileInputStream fileInputStream = new FileInputStream(fileConfigFile);
        try {
            byte[] bArr = new byte[16384];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (i <= 0) {
                    fileInputStream.close();
                    outputStream.flush();
                    return;
                }
                outputStream.write(bArr, 0, i);
            }
        } catch (Throwable th) {
            fileInputStream.close();
            throw th;
        }
    }

    private File configFile() {
        File parentFile;
        if (this.filesDir == null || (parentFile = this.filesDir.getParentFile()) == null) {
            return null;
        }
        return new File(new File(parentFile, "shared_prefs"), "swipe_preferences.xml");
    }

    private String configGetJson() throws IOException {
        String str;
        File fileConfigFile = configFile();
        if (fileConfigFile == null) {
            return errorJson("配置接口不可用（启动时没有 Context）");
        }
        if (fileConfigFile.isFile()) {
            try {
                int length = (int) fileConfigFile.length();
                byte[] bArr = new byte[length];
                FileInputStream fileInputStream = new FileInputStream(fileConfigFile);
                int i = 0;
                while (i < length) {
                    try {
                        int i2 = fileInputStream.read(bArr, i, length - i);
                        if (i2 < 0) {
                            break;
                        }
                        i += i2;
                    } catch (Throwable th) {
                        fileInputStream.close();
                        throw th;
                    }
                }
                fileInputStream.close();
                str = new String(bArr, 0, i, "UTF-8");
            } catch (Exception e) {
                return errorJson("读取失败: " + e);
            }
        } else {
            str = "";
        }
        return "{\"ok\":true,\"exists\":" + fileConfigFile.isFile() + ",\"bytes\":" + fileConfigFile.length() + ",\"text\":" + jsonStr(str) + "}";
    }

    private void configSet(Socket socket, InputStream inputStream, long j) throws XmlPullParserException, IOException {
        File fileConfigFile = configFile();
        if (fileConfigFile == null) {
            respond(socket, 500, "application/json; charset=utf-8", errorJson("配置接口不可用（启动时没有 Context）"));
            return;
        }
        String textBody = readTextBody(inputStream, j);
        if (textBody == null) {
            respond(socket, 413, "application/json; charset=utf-8", errorJson("内容过大"));
            return;
        }
        String strConfigValidationError = configValidationError(textBody);
        if (strConfigValidationError != null) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson(strConfigValidationError));
            return;
        }
        try {
            File parentFile = fileConfigFile.getParentFile();
            if (parentFile != null && !parentFile.exists()) {
                parentFile.mkdirs();
            }
            FileOutputStream fileOutputStream = new FileOutputStream(fileConfigFile);
            try {
                fileOutputStream.write(textBody.getBytes("UTF-8"));
                respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"bytes\":" + fileConfigFile.length() + "}");
            } finally {
                fileOutputStream.close();
            }
        } catch (Exception e) {
            respond(socket, 500, "application/json; charset=utf-8", errorJson("写入失败: " + e));
        }
    }

    private static String configValidationError(String str) throws XmlPullParserException, IOException {
        if (str == null || str.trim().isEmpty()) {
            return "配置内容为空";
        }
        try {
            XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
            boolean z = false;
            xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
            xmlPullParserNewPullParser.setInput(new StringReader(str));
            StringBuilder sb = null;
            String attributeValue = null;
            boolean z2 = false;
            for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                if (eventType == 2) {
                    if (!z2) {
                        if (!"map".equals(xmlPullParserNewPullParser.getName())) {
                            return "根元素必须是 <map>";
                        }
                        z2 = true;
                    }
                    attributeValue = xmlPullParserNewPullParser.getAttributeValue(null, "name");
                    sb = attributeValue == null ? null : new StringBuilder();
                } else if (eventType == 4) {
                    if (sb != null) {
                        sb.append(xmlPullParserNewPullParser.getText());
                    }
                } else if (eventType == 3) {
                    if (attributeValue != null && "initialized".equals(attributeValue) && "true".equals(sb.toString().trim())) {
                        z = true;
                    }
                    sb = null;
                    attributeValue = null;
                }
            }
            if (z) {
                return null;
            }
            return "不是有效的配置（缺少 initialized=true）";
        } catch (Exception e) {
            android.util.Log.w(TAG, "配置文件解析失败: " + e);
            return "XML 语法错误：" + e.getMessage();
        }
    }

    private static String contentDisposition(String str) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt < ' ' || cCharAt > '~' || cCharAt == '\"' || cCharAt == '\\') {
                sb.append('_');
            } else {
                sb.append(cCharAt);
            }
        }
        return "Content-Disposition: attachment; filename=\"" + ((Object) sb) + "\"; filename*=UTF-8''" + urlEncode(str) + "\r\n";
    }

    private static String contentType(String str) {
        String lowerCase = str.toLowerCase(Locale.US);
        return (lowerCase.endsWith(".txt") || lowerCase.endsWith(".log") || lowerCase.endsWith(".md") || lowerCase.endsWith(".dat")) ? "text/plain; charset=utf-8" : lowerCase.endsWith(".json") ? "application/json; charset=utf-8" : lowerCase.endsWith(".xml") ? "application/xml; charset=utf-8" : (lowerCase.endsWith(".html") || lowerCase.endsWith(".htm")) ? "text/html; charset=utf-8" : lowerCase.endsWith(".png") ? "image/png" : (lowerCase.endsWith(".jpg") || lowerCase.endsWith(".jpeg")) ? "image/jpeg" : lowerCase.endsWith(".gif") ? "image/gif" : lowerCase.endsWith(".webp") ? "image/webp" : lowerCase.endsWith(".svg") ? "image/svg+xml" : lowerCase.endsWith(".mp4") ? "video/mp4" : lowerCase.endsWith(".apk") ? "application/vnd.android.package-archive" : (lowerCase.endsWith(".js") || lowerCase.endsWith(".mjs")) ? "text/javascript; charset=utf-8" : lowerCase.endsWith(".css") ? "text/css; charset=utf-8" : lowerCase.endsWith(".woff2") ? "font/woff2" : lowerCase.endsWith(".woff") ? "font/woff" : lowerCase.endsWith(".ico") ? "image/x-icon" : lowerCase.endsWith(".map") ? "application/json; charset=utf-8" : "application/octet-stream";
    }

    private static String css() {
        return "<style>:root{color-scheme:light dark}*{box-sizing:border-box}body{margin:0;background:#f5f6f8;color:#111827;font:15px/1.6 -apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,'PingFang SC','Microsoft YaHei',sans-serif}.wrap{max-width:720px;margin:0 auto;padding:28px 18px 48px}header{display:flex;align-items:center;gap:10px;margin-bottom:4px}h1{font-size:20px;margin:0;font-weight:650;letter-spacing:.2px}.badge{font-size:11px;font-weight:600;color:#4f46e5;background:#eef2ff;border:1px solid #e0e7ff;border-radius:999px;padding:1px 8px}.sub{color:#6b7280;margin:2px 0 18px}.card{background:#fff;border:1px solid #e5e7eb;border-radius:12px;padding:16px 18px;margin-bottom:14px}.card h2{font-size:14px;margin:0 0 10px;font-weight:600;color:#374151}dl{display:grid;grid-template-columns:96px 1fr;gap:6px 12px;margin:0}dt{color:#6b7280}dd{margin:0;font-variant-numeric:tabular-nums}ul{margin:0;padding-left:18px}li{margin:2px 0}code{background:#f3f4f6;border:1px solid #e5e7eb;border-radius:6px;padding:1px 6px;font-size:13px}.muted{color:#6b7280}.foot{color:#9ca3af;font-size:13px;margin-top:18px}@media(prefers-color-scheme:dark){body{background:#0b0d12;color:#e5e7eb}.card{background:#141821;border-color:#232a36}.card h2{color:#cbd5e1}dt,.sub,.muted{color:#94a3b8}code{background:#1b2130;border-color:#2a3242}.badge{color:#a5b4fc;background:#1e1b4b;border-color:#312e81}}</style>";
    }

    private void dictExport(Socket socket, String str) throws IOException {
        String str2;
        String str3;
        int i;
        if (this.filesDir == null) {
            respond(socket, 500, "text/plain; charset=utf-8", "文件接口不可用（启动时没有 Context）");
            return;
        }
        String strParam = param(str, "format");
        if ("full".equals(strParam)) {
            i = 1;
            str2 = "user_dict_full.txt";
            str3 = "text/plain; charset=utf-8";
        } else if ("raw".equals(strParam)) {
            i = 2;
            str3 = "application/octet-stream";
            str2 = "usr.dat";
        } else {
            str2 = "user_dict.txt";
            str3 = "text/plain; charset=utf-8";
            i = 0;
        }
        File file = new File(this.filesDir, ".web_dict_export.tmp");
        ParcelFileDescriptor parcelFileDescriptorOpen = null;
        try {
            new FileOutputStream(file).close();
            parcelFileDescriptorOpen = ParcelFileDescriptor.open(file, 805306368);
            int iExportUserDictToFd = NativeManager.exportUserDictToFd(parcelFileDescriptorOpen.getFd(), i);
            if (parcelFileDescriptorOpen != null) {
                try {
                    parcelFileDescriptorOpen.close();
                } catch (IOException e) {
                }
            }
            if (iExportUserDictToFd < 0) {
                file.delete();
                respond(socket, 500, "text/plain; charset=utf-8", "导出失败（" + iExportUserDictToFd + "）");
                return;
            }
            long length = file.length();
            if (length > 67108864) {
                file.delete();
                respond(socket, 413, "text/plain; charset=utf-8", "文件过大");
                return;
            }
            OutputStream outputStream = socket.getOutputStream();
            writeHead(outputStream, 200, str3, length, "no-store", contentDisposition(str2));
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                byte[] bArr = new byte[16384];
                while (true) {
                    int i2 = fileInputStream.read(bArr);
                    if (i2 <= 0) {
                        fileInputStream.close();
                        file.delete();
                        outputStream.flush();
                        return;
                    }
                    outputStream.write(bArr, 0, i2);
                }
            } catch (Throwable th) {
                fileInputStream.close();
                file.delete();
                throw th;
            }
        } catch (Throwable th2) {
            try {
                file.delete();
                respond(socket, 500, "text/plain; charset=utf-8", "导出失败: " + th2);
                if (parcelFileDescriptorOpen != null) {
                    try {
                        parcelFileDescriptorOpen.close();
                    } catch (IOException e2) {
                    }
                }
            } finally {
            }
        }
    }

    private static String[] dictInfo() {
        try {
            String userDictInfo = NativeManager.getUserDictInfo();
            if (userDictInfo == null) {
                return new String[]{"-1", "-1", "0"};
            }
            String[] strArrSplit = userDictInfo.split("\u0001");
            return strArrSplit.length < 3 ? new String[]{"-1", "-1", "0"} : strArrSplit;
        } catch (Throwable th) {
            android.util.Log.w(TAG, "getUserDictInfo 调用失败: " + th);
            return new String[]{"-1", "-1", "0"};
        }
    }

    private String dictInfoJson() {
        String[] strArrDictInfo = dictInfo();
        int i = parseInt(strArrDictInfo[2], 0);
        return "{\"ok\":" + (i == 1) + ",\"count\":" + parseInt(strArrDictInfo[0], -1) + ",\"bytes\":" + parseInt(strArrDictInfo[1], -1) + ",\"state\":" + i + "}";
    }

    private String dictListJson(String str) {
        boolean z;
        int iMax = Math.max(0, parseInt(param(str, "offset"), 0));
        boolean z2 = true;
        int iClamp = clamp(parseInt(param(str, "limit"), 50), 1, 1000);
        int iClamp2 = clamp(parseInt(param(str, "preview"), 200), 0, 100000);
        String strTrim = urlDecode(param(str, "q")).trim();
        try {
            String userDictPage = NativeManager.getUserDictPage(iMax, iClamp, sortIndex(param(str, "sort")), "desc".equalsIgnoreCase(param(str, "order")) ? 1 : 0, strTrim.isEmpty() ? null : strTrim, iClamp2, timeFloor(param(str, "days"), param(str, "all")));
            String[] strArrSplit = userDictPage == null ? new String[0] : userDictPage.split("\u0001", -1);
            int i = strArrSplit.length > 0 ? parseInt(strArrSplit[0], 0) : 0;
            StringBuilder sb = new StringBuilder();
            int i2 = 0;
            int i3 = 1;
            while (i3 < strArrSplit.length) {
                String[] strArrSplit2 = strArrSplit[i3].split("\u0002", 5);
                if (strArrSplit2.length < 5) {
                    z = z2;
                } else {
                    if (i2 > 0) {
                        sb.append(',');
                    }
                    z = z2;
                    sb.append("{\"i\":").append(iMax + i2).append(",\"freq\":").append(parseLong(strArrSplit2[0], 0L)).append(",\"seq\":").append(parseLong(strArrSplit2[z ? 1 : 0], 0L)).append(",\"ts\":").append(parseLong(strArrSplit2[2], 0L)).append(",\"pinyin\":").append(jsonStr(strArrSplit2[3])).append(",\"word\":").append(jsonStr(strArrSplit2[4])).append('}');
                    i2++;
                }
                i3++;
                z2 = z;
            }
            return "{\"ok\":true,\"total\":" + i + ",\"offset\":" + iMax + ",\"limit\":" + iClamp + ",\"q\":" + jsonStr(strTrim) + ",\"items\":[" + ((Object) sb) + "]}";
        } catch (Throwable th) {
            return errorJson("词库不可用: " + th);
        }
    }

    private String dictStatsJson(String str) {
        try {
            String userDictStats = NativeManager.getUserDictStats(clamp(parseInt(param(str, "days"), 14), 1, 366), "1".equals(param(str, "all")) || "true".equalsIgnoreCase(param(str, "all")) ? 1 : 0);
            String[] strArrSplit = userDictStats == null ? new String[0] : userDictStats.split("\u0001", -1);
            int i = strArrSplit.length > 0 ? parseInt(strArrSplit[0], 0) : 0;
            StringBuilder sb = new StringBuilder();
            for (int i2 = 1; i2 < strArrSplit.length; i2++) {
                String[] strArrSplit2 = strArrSplit[i2].split("\u0002", 2);
                if (strArrSplit2.length >= 2) {
                    if (sb.length() > 0) {
                        sb.append(',');
                    }
                    sb.append("{\"t\":").append(parseLong(strArrSplit2[0], 0L)).append(",\"c\":").append(parseLong(strArrSplit2[1], 0L)).append('}');
                }
            }
            return "{\"ok\":true,\"days\":" + i + ",\"buckets\":[" + ((Object) sb) + "]}";
        } catch (Throwable th) {
            return errorJson("词库不可用: " + th);
        }
    }

    private static String errorJson(String str) {
        return "{\"ok\":false,\"error\":" + jsonStr(str) + "}";
    }

    private static String esc(String str) {
        return str == null ? "" : str.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");
    }

    private String fallbackIndexPage() {
        String[] strArrDictInfo = dictInfo();
        int i = parseInt(strArrDictInfo[2], 0);
        int clipboardCount = -1;
        String str = i == 1 ? "正常" : i == -1 ? "未找到词库文件（还没输入过词）" : i == -2 ? "词库解析失败" : "不可用（" + i + "）";
        String str2 = i == 1 ? strArrDictInfo[0] : "—";
        String str3 = i == 1 ? strArrDictInfo[1] : "—";
        try {
            clipboardCount = NativeManager.getClipboardCount();
        } catch (Throwable th) {
        }
        StringBuilder sb = new StringBuilder();
        sb.append("<!doctype html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\">");
        sb.append("<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">");
        sb.append("<title>豆包输入法 · 本地管理</title>").append(css()).append("</head><body>");
        sb.append("<div class=\"wrap\">");
        sb.append("<header><h1>豆包输入法 · 本地管理</h1><span class=\"badge\">P2</span></header>");
        sb.append("<p class=\"sub\">本页面由手机上的输入法进程直接提供，局域网与本机浏览器均可访问。</p>");
        sb.append("<section class=\"card\"><h2>用户词库</h2><dl>");
        sb.append("<dt>状态</dt><dd>").append(esc(str)).append("</dd>");
        sb.append("<dt>词条数</dt><dd>").append(esc(str2)).append("</dd>");
        sb.append("<dt>文件字节</dt><dd>").append(esc(str3)).append("</dd>");
        sb.append("</dl></section>");
        sb.append("<section class=\"card\"><h2>剪贴板</h2><dl>");
        sb.append("<dt>条目数</dt><dd>").append(clipboardCount < 0 ? "不可用" : String.valueOf(clipboardCount)).append("</dd>");
        sb.append("</dl></section>");
        sb.append("<section class=\"card\"><h2>只读接口</h2><ul>");
        sb.append("<li><code>GET /api/dict/info</code></li>");
        sb.append("<li><code>GET /api/clip/count</code> · <code>/api/clip/list</code> · ");
        sb.append("<code>/api/clip/item</code> · <code>/api/clip/search</code></li>");
        sb.append("<li><code>GET /api/files/list?path=</code> · <code>/api/files/download?path=</code></li>");
        sb.append("</ul><p class=\"muted\">都需带 <code>?token=</code>。</p></section>");
        sb.append("<section class=\"card\"><h2>即将接入（P3）</h2><ul>");
        sb.append("<li>前端页面：词库表格 / 剪贴板时间线 / 文件浏览器</li>");
        sb.append("<li>写操作：编辑 / 导入 / 导出 / 上传 / 删除</li>");
        sb.append("</ul></section>");
        sb.append("<p class=\"foot\">token: <code>").append(esc(this.token)).append("</code></p>");
        sb.append("</div></body></html>");
        return sb.toString();
    }

    private void filesDelete(Socket socket, String str) throws IOException {
        File[] fileArrListFiles;
        String strUrlDecode = urlDecode(param(str, "path"));
        File fileResolveInside = resolveInside(strUrlDecode);
        if (fileResolveInside == null || strUrlDecode.isEmpty()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("路径非法"));
            return;
        }
        if (!fileResolveInside.exists()) {
            respond(socket, 404, "application/json; charset=utf-8", errorJson("不存在"));
        } else if (!fileResolveInside.isDirectory() || (fileArrListFiles = fileResolveInside.listFiles()) == null || fileArrListFiles.length <= 0) {
            respond(socket, 200, "application/json; charset=utf-8", fileResolveInside.delete() ? okJson() : errorJson("删除失败"));
        } else {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("目录非空（暂不支持递归删除）"));
        }
    }

    private String filesListJson(String str) throws IOException {
        if (this.filesDir == null) {
            return errorJson("文件接口不可用（启动时没有 Context）");
        }
        File fileResolveInside = resolveInside(urlDecode(param(str, "path")));
        if (fileResolveInside == null) {
            return errorJson("路径越界或非法");
        }
        if (!fileResolveInside.exists()) {
            return errorJson("路径不存在");
        }
        if (!fileResolveInside.isDirectory()) {
            return errorJson("不是目录");
        }
        File[] fileArrListFiles = fileResolveInside.listFiles();
        if (fileArrListFiles == null) {
            fileArrListFiles = new File[0];
        }
        Arrays.sort(fileArrListFiles, new Comparator<File>() { // from class: swipe.WebServer.3
            @Override // java.util.Comparator
            public int compare(File file, File file2) {
                boolean zIsDirectory = file.isDirectory();
                return zIsDirectory != file2.isDirectory() ? zIsDirectory ? -1 : 1 : file.getName().compareToIgnoreCase(file2.getName());
            }
        });
        StringBuilder sb = new StringBuilder();
        sb.append("{\"ok\":true,\"path\":").append(jsonStr(relPath(fileResolveInside))).append(",\"root\":").append(jsonStr(this.filesRoot.getName())).append(",\"entries\":[");
        for (int i = 0; i < fileArrListFiles.length; i++) {
            File file = fileArrListFiles[i];
            if (i > 0) {
                sb.append(',');
            }
            boolean zIsDirectory = file.isDirectory();
            sb.append("{\"name\":").append(jsonStr(file.getName())).append(",\"dir\":").append(zIsDirectory).append(",\"size\":").append(zIsDirectory ? 0L : file.length()).append(",\"mtime\":").append(file.lastModified() / 1000).append(",\"path\":").append(jsonStr(relPath(file))).append('}');
        }
        sb.append("]}");
        return sb.toString();
    }

    private void filesMkdir(Socket socket, String str) throws IOException {
        String strUrlDecode = urlDecode(param(str, "path"));
        File fileResolveInside = resolveInside(strUrlDecode);
        if (fileResolveInside == null || strUrlDecode.isEmpty()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("路径非法"));
        } else if (fileResolveInside.exists()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("已存在"));
        } else {
            respond(socket, 200, "application/json; charset=utf-8", fileResolveInside.mkdirs() ? okJson() : errorJson("创建失败"));
        }
    }

    private void filesRename(Socket socket, String str) throws IOException {
        String strUrlDecode = urlDecode(param(str, "from"));
        String strUrlDecode2 = urlDecode(param(str, "to"));
        File fileResolveInside = resolveInside(strUrlDecode);
        File fileResolveInside2 = resolveInside(strUrlDecode2);
        if (fileResolveInside == null || fileResolveInside2 == null || strUrlDecode.isEmpty() || strUrlDecode2.isEmpty()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("路径非法"));
            return;
        }
        if (!fileResolveInside.exists()) {
            respond(socket, 404, "application/json; charset=utf-8", errorJson("源不存在"));
            return;
        }
        if (fileResolveInside2.exists()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("目标已存在"));
            return;
        }
        File parentFile = fileResolveInside2.getParentFile();
        if (parentFile != null && !parentFile.exists()) {
            parentFile.mkdirs();
        }
        respond(socket, 200, "application/json; charset=utf-8", fileResolveInside.renameTo(fileResolveInside2) ? okJson() : errorJson("重命名失败"));
    }

    private void filesZip(Socket socket, InputStream inputStream, long j) throws IOException {
        File fileResolveInside;
        if (this.filesDir == null) {
            respond(socket, 500, "application/json; charset=utf-8", errorJson("文件接口不可用"));
            return;
        }
        String textBody = readTextBody(inputStream, j);
        if (textBody == null) {
            respond(socket, 413, "application/json; charset=utf-8", errorJson("请求过大"));
            return;
        }
        ArrayList<File> arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        long length = 0;
        for (String str : textBody.split("\n")) {
            String strTrim = str.trim();
            if (!strTrim.isEmpty() && (fileResolveInside = resolveInside(strTrim)) != null && fileResolveInside.exists()) {
                arrayList2.add(fileResolveInside.isDirectory() ? fileResolveInside.getAbsolutePath() : parentPath(fileResolveInside));
                collectFiles(fileResolveInside, arrayList);
                for (int size = 0; size < arrayList.size(); size++) {
                    length += ((File) arrayList.get(size)).length();
                }
            }
        }
        if (arrayList.isEmpty()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("没有可打包的文件"));
            return;
        }
        if (length > 67108864) {
            respond(socket, 413, "application/json; charset=utf-8", errorJson("所选内容过大（>64MB）"));
            return;
        }
        String strCommonPrefix = commonPrefix(arrayList2);
        File file = new File(this.filesDir, ".web_zip.tmp");
        ZipOutputStream zipOutputStream = null;
        try {
            ZipOutputStream zipOutputStream2 = new ZipOutputStream(new FileOutputStream(file));
            try {
                byte[] bArr = new byte[16384];
                for (File file2 : arrayList) {
                    zipOutputStream2.putNextEntry(new ZipEntry(relEntryName(strCommonPrefix, file2.getAbsolutePath())));
                    FileInputStream fileInputStream = new FileInputStream(file2);
                    while (true) {
                        try {
                            int i = fileInputStream.read(bArr);
                            if (i > 0) {
                                zipOutputStream2.write(bArr, 0, i);
                            } else {
                                break;
                            }
                        } catch (Throwable th) {
                            fileInputStream.close();
                            throw th;
                        }
                    }
                    fileInputStream.close();
                    zipOutputStream2.closeEntry();
                }
                try {
                    zipOutputStream2.close();
                } catch (IOException e) {
                }
                long length2 = file.length();
                OutputStream outputStream = socket.getOutputStream();
                writeHead(outputStream, 200, "application/zip", length2, "no-store", contentDisposition("files.zip"));
                FileInputStream fileInputStream2 = new FileInputStream(file);
                try {
                    byte[] bArr2 = new byte[16384];
                    while (true) {
                        int i2 = fileInputStream2.read(bArr2);
                        if (i2 <= 0) {
                            fileInputStream2.close();
                            file.delete();
                            outputStream.flush();
                            return;
                        }
                        outputStream.write(bArr2, 0, i2);
                    }
                } catch (Throwable th2) {
                    fileInputStream2.close();
                    file.delete();
                    throw th2;
                }
            } catch (Throwable th3) {
                Throwable th = th3;
                zipOutputStream = zipOutputStream2;
                try {
                    file.delete();
                    respond(socket, 500, "application/json; charset=utf-8", errorJson("打包失败: " + th));
                    if (zipOutputStream != null) {
                        try {
                            zipOutputStream.close();
                        } catch (IOException e2) {
                        }
                    }
                } finally {
                }
            }
        } catch (Throwable th4) {
            Throwable th = th4;
            android.util.Log.w(TAG, "打包失败: " + th);
        }
    }

    private static List<String> findLanIpv4s() {
        ArrayList arrayList = new ArrayList();
        try {
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            if (networkInterfaces != null) {
                Iterator it = Collections.list(networkInterfaces).iterator();
                while (it.hasNext()) {
                    NetworkInterface networkInterface = (NetworkInterface) it.next();
                    if (networkInterface.isUp() && !networkInterface.isLoopback()) {
                        Iterator it2 = Collections.list(networkInterface.getInetAddresses()).iterator();
                        while (it2.hasNext()) {
                            InetAddress inetAddress = (InetAddress) it2.next();
                            if ((inetAddress instanceof Inet4Address) && !inetAddress.isLoopbackAddress()) {
                                arrayList.add(inetAddress.getHostAddress());
                            }
                        }
                    }
                }
            }
        } catch (Exception e) {
            android.util.Log.w(TAG, "枚举网卡失败: " + e);
        }
        return arrayList;
    }

    public static synchronized String getLanUrl() {
        WebServer webServer = INSTANCE;
        if (webServer != null && webServer.running) {
            List<String> listFindLanIpv4s = findLanIpv4s();
            if (listFindLanIpv4s.isEmpty()) {
                return null;
            }
            return "http://" + listFindLanIpv4s.get(0) + ":" + webServer.port + "/?token=" + webServer.token;
        }
        return null;
    }

    public static synchronized String getLoopbackUrl() {
        WebServer webServer = INSTANCE;
        if (webServer != null && webServer.running) {
            return "http://127.0.0.1:" + webServer.port + "/?token=" + webServer.token;
        }
        return null;
    }

    public static synchronized int getPort() {
        WebServer webServer;
        webServer = INSTANCE;
        return (webServer == null || !webServer.running) ? -1 : webServer.port;
    }

    public static synchronized String getPrimaryUrl() {
        String lanUrl;
        lanUrl = getLanUrl();
        if (lanUrl == null) {
            lanUrl = getLoopbackUrl();
        }
        return lanUrl;
    }

    public static synchronized String getToken() {
        WebServer webServer;
        webServer = INSTANCE;
        return (webServer == null || !webServer.running) ? null : webServer.token;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handle(Socket socket) throws IOException {
        InputStream inputStream;
        String line;
        String str;
        String str2;
        try {
            socket.setSoTimeout(20000);
            inputStream = socket.getInputStream();
            line = readLine(inputStream);
        } catch (Exception e) {
            android.util.Log.w(TAG, "处理请求出错: " + e);
            try {
                socket.close();
            } catch (IOException ignored) {
            }
            return;
        }
        if (line == null) {
            try {
                socket.close();
                return;
            } catch (IOException e2) {
                return;
            }
        }
        String strSubstring = "/";
        int iIndexOf = line.indexOf(32);
        if (iIndexOf > 0) {
            String strSubstring2 = line.substring(0, iIndexOf);
            int i = iIndexOf + 1;
            int iIndexOf2 = line.indexOf(32, i);
            strSubstring = iIndexOf2 > 0 ? line.substring(i, iIndexOf2) : line.substring(i);
            str = strSubstring2;
        } else {
            str = "";
        }
        long j = 0;
        while (true) {
            String line2 = readLine(inputStream);
            if (line2 == null || line2.length() <= 0) {
                break;
            }
            int iIndexOf3 = line2.indexOf(58);
            if (iIndexOf3 > 0 && "content-length".equals(line2.substring(0, iIndexOf3).trim().toLowerCase(Locale.US))) {
                j = parseLong(line2.substring(iIndexOf3 + 1).trim(), 0L);
            }
        }
        int iIndexOf4 = strSubstring.indexOf(63);
        if (iIndexOf4 >= 0) {
            String strSubstring3 = strSubstring.substring(0, iIndexOf4);
            String strSubstring4 = strSubstring.substring(iIndexOf4 + 1);
            strSubstring = strSubstring3;
            str2 = strSubstring4;
        } else {
            str2 = "";
        }
        if (strSubstring.startsWith("/api/") && !this.token.equals(param(str2, "token"))) {
            respond(socket, 401, "text/html; charset=utf-8", unauthorizedPage());
            try {
                socket.close();
                return;
            } catch (IOException e3) {
                return;
            }
        }
        if ("GET".equalsIgnoreCase(str)) {
            handleGet(socket, strSubstring, str2);
        } else if ("POST".equalsIgnoreCase(str)) {
            handlePost(socket, inputStream, strSubstring, str2, j);
        } else {
            respond(socket, 405, "text/plain; charset=utf-8", "Method Not Allowed");
        }
        try {
            socket.close();
        } catch (IOException e4) {
        }
    }

    private void handleGet(Socket socket, String str, String str2) throws IOException {
        if ("/api/ping".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"service\":\"doubao-ime-web\",\"phase\":\"P5\"}");
            return;
        }
        if ("/api/dict/info".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", dictInfoJson());
            return;
        }
        if ("/api/dict/list".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", dictListJson(str2));
            return;
        }
        if ("/api/dict/stats".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", dictStatsJson(str2));
            return;
        }
        if ("/api/dict/export".equals(str)) {
            dictExport(socket, str2);
            return;
        }
        if ("/api/clip/count".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", clipCountJson());
            return;
        }
        if ("/api/clip/list".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", clipListJson(str2));
            return;
        }
        if ("/api/clip/item".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", clipItemJson(str2));
            return;
        }
        if ("/api/clip/search".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", clipSearchJson(str2));
            return;
        }
        if ("/api/clip/stats".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", clipStatsJson(str2));
            return;
        }
        if ("/api/files/list".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", filesListJson(str2));
            return;
        }
        if ("/api/files/download".equals(str)) {
            serveDownload(socket, str2);
            return;
        }
        if ("/api/phrase/list".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", phraseListJson());
            return;
        }
        if ("/api/clip/export".equals(str)) {
            clipExport(socket);
            return;
        }
        if ("/api/phrase/export".equals(str)) {
            phraseExport(socket);
            return;
        }
        if ("/api/config".equals(str)) {
            respond(socket, 200, "application/json; charset=utf-8", configGetJson());
        } else if ("/api/config/export".equals(str)) {
            configExport(socket);
        } else {
            serveStatic(socket, str);
        }
    }

    private void handlePost(Socket socket, InputStream inputStream, String str, String str2, long j) {
        try {
            if ("/api/clip/add".equals(str)) {
                String textBody = readTextBody(inputStream, j);
                if (textBody == null) {
                    respond(socket, 413, "application/json; charset=utf-8", errorJson("内容过大"));
                } else if (textBody.isEmpty()) {
                    respond(socket, 400, "application/json; charset=utf-8", errorJson("内容为空"));
                } else {
                    respond(socket, 200, "application/json; charset=utf-8", NativeManager.addClipboardText(textBody) == 0 ? okJson() : errorJson("添加失败"));
                }
            } else if ("/api/clip/delete".equals(str)) {
                String textBody2 = readTextBody(inputStream, j);
                if (textBody2 == null) {
                    respond(socket, 413, "application/json; charset=utf-8", errorJson("内容过大"));
                } else {
                    respond(socket, 200, "application/json; charset=utf-8", NativeManager.removeClipboardText(textBody2) == 0 ? okJson() : errorJson("删除失败"));
                }
            } else if ("/api/clip/delete_ids".equals(str)) {
                String textBody3 = readTextBody(inputStream, j);
                if (textBody3 == null) {
                    respond(socket, 413, "application/json; charset=utf-8", errorJson("内容过大"));
                } else {
                    try {
                        JSONArray jSONArray = new JSONArray(textBody3);
                        ArrayList arrayList = new ArrayList(jSONArray.length());
                        for (int i = 0; i < jSONArray.length(); i++) {
                            arrayList.add(jSONArray.optString(i, ""));
                        }
                        int iRemoveClipboardEntriesById = NativeManager.removeClipboardEntriesById(arrayList);
                        respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"deleted\":" + iRemoveClipboardEntriesById + ",\"failed\":" + (arrayList.size() - iRemoveClipboardEntriesById) + "}");
                    } catch (Throwable th) {
                        respond(socket, 400, "application/json; charset=utf-8", errorJson("id 列表无效: " + th));
                    }
                }
            } else if ("/api/files/upload".equals(str)) {
                serveUpload(socket, inputStream, j, str2);
            } else if ("/api/files/zip".equals(str)) {
                filesZip(socket, inputStream, j);
            } else if ("/api/files/delete".equals(str)) {
                filesDelete(socket, str2);
            } else if ("/api/files/rename".equals(str)) {
                filesRename(socket, str2);
            } else if ("/api/files/mkdir".equals(str)) {
                filesMkdir(socket, str2);
            } else if ("/api/dict/import".equals(str)) {
                serveDictImport(socket, inputStream, j, str2);
            } else if ("/api/dict/delete".equals(str)) {
                String strUrlDecode = urlDecode(param(str2, "word"));
                if (strUrlDecode.isEmpty()) {
                    respond(socket, 400, "application/json; charset=utf-8", errorJson("word 必填"));
                } else {
                    try {
                        int iDeleteUserDictEntry = NativeManager.deleteUserDictEntry(strUrlDecode);
                        if (iDeleteUserDictEntry < 0) {
                            respond(socket, 200, "application/json; charset=utf-8", errorJson("删除失败（" + iDeleteUserDictEntry + "）"));
                        } else {
                            respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"removed\":" + iDeleteUserDictEntry + "}");
                        }
                    } catch (Throwable th2) {
                        respond(socket, 500, "application/json; charset=utf-8", errorJson("词库不可用: " + th2));
                    }
                }
            } else if ("/api/phrase/add".equals(str)) {
                respond(socket, 200, "application/json; charset=utf-8", phraseAddJson(str2));
            } else if ("/api/phrase/delete".equals(str)) {
                respond(socket, 200, "application/json; charset=utf-8", phraseDeleteJson(str2));
            } else if ("/api/phrase/update".equals(str)) {
                respond(socket, 200, "application/json; charset=utf-8", phraseUpdateJson(str2));
            } else if ("/api/phrase/reorder".equals(str)) {
                String textBody4 = readTextBody(inputStream, j);
                if (textBody4 == null) {
                    respond(socket, 413, "application/json; charset=utf-8", errorJson("body 过大"));
                } else {
                    respond(socket, 200, "application/json; charset=utf-8", phraseReorderJson(textBody4));
                }
            } else if ("/api/clip/import".equals(str)) {
                clipImport(socket, inputStream, j);
            } else if ("/api/phrase/import".equals(str)) {
                phraseImport(socket, inputStream, j);
            } else if ("/api/config".equals(str)) {
                configSet(socket, inputStream, j);
            } else if ("/api/clip/move".equals(str)) {
                try {
                    respond(socket, 200, "application/json; charset=utf-8", NativeManager.moveClipboardEntry(parseInt(param(str2, "from"), -1), parseInt(param(str2, "to"), -1)) == 0 ? okJson() : errorJson("移动失败"));
                } catch (Throwable th3) {
                    respond(socket, 500, "application/json; charset=utf-8", errorJson("剪贴板不可用: " + th3));
                }
            } else if ("/api/restart".equals(str)) {
                respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"restarting\":true}");
                scheduleRestart();
            } else {
                respond(socket, 404, "text/plain; charset=utf-8", "Not Found");
            }
        } catch (Exception e) {
            android.util.Log.w(TAG, "POST 处理出错: " + e);
            respond(socket, 500, "application/json; charset=utf-8", errorJson(String.valueOf(e)));
        }
    }

    public static synchronized boolean isRunning() {
        return INSTANCE != null && INSTANCE.running;
    }

    private static String jsonStr(String str) {
        if (str == null) {
            return "null";
        }
        StringBuilder sb = new StringBuilder(str.length() + 16);
        sb.append('\"');
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            switch (cCharAt) {
                case '\b':
                    sb.append("\\b");
                    break;
                case '\t':
                    sb.append("\\t");
                    break;
                case '\n':
                    sb.append("\\n");
                    break;
                case '\f':
                    sb.append("\\f");
                    break;
                case '\r':
                    sb.append("\\r");
                    break;
                case '\"':
                    sb.append("\\\"");
                    break;
                case '\\':
                    sb.append("\\\\");
                    break;
                default:
                    if (cCharAt < ' ') {
                        sb.append(String.format(Locale.US, "\\u%04x", Integer.valueOf(cCharAt)));
                        break;
                    } else {
                        sb.append(cCharAt);
                        break;
                    }
            }
        }
        sb.append('\"');
        return sb.toString();
    }

    private void logEndpoints() {
        android.util.Log.i(TAG, "服务已启动 port=" + this.port + " token=" + this.token);
        android.util.Log.i(TAG, "本机: http://127.0.0.1:" + this.port + "/?token=" + this.token);
        Iterator<String> it = findLanIpv4s().iterator();
        while (it.hasNext()) {
            android.util.Log.i(TAG, "局域网: http://" + it.next() + ":" + this.port + "/?token=" + this.token);
        }
    }

    private static String newToken() {
        byte[] bArr = new byte[4];
        new SecureRandom().nextBytes(bArr);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 4; i++) {
            sb.append(String.format(Locale.US, "%02x", Integer.valueOf(bArr[i] & 255)));
        }
        return sb.toString();
    }

    private static String okJson() {
        return "{\"ok\":true}";
    }

    private static String param(String str, String str2) {
        if (str == null || str.isEmpty()) {
            return "";
        }
        for (String str3 : str.split("&")) {
            int iIndexOf = str3.indexOf(61);
            if (iIndexOf > 0 && str2.equals(str3.substring(0, iIndexOf))) {
                return str3.substring(iIndexOf + 1);
            }
        }
        return "";
    }

    private static String parentPath(File file) {
        String parent = file.getParent();
        return parent != null ? parent : file.getAbsolutePath();
    }

    private static int parseInt(String str, int i) {
        try {
            return Integer.parseInt(str.trim());
        } catch (Exception e) {
            return i;
        }
    }

    private static long parseLong(String str, long j) {
        try {
            return Long.parseLong(str.trim());
        } catch (Exception e) {
            return j;
        }
    }

    private String phraseAddJson(String str) throws UnsupportedEncodingException {
        String strUrlDecode = urlDecode(param(str, "phrase"));
        String strUrlDecode2 = urlDecode(param(str, "input"));
        if (strUrlDecode.isEmpty()) {
            return errorJson("phrase 必填");
        }
        try {
            KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
            if (keyboardJni == null) {
                return errorJson("常用语引擎未就绪");
            }
            int iInsertCommonPhrase = keyboardJni.insertCommonPhrase(strUrlDecode2, strUrlDecode);
            keyboardJni.saveCommonPhraseToDict();
            return "{\"ok\":true,\"status\":" + iInsertCommonPhrase + "}";
        } catch (Throwable th) {
            return errorJson("添加失败: " + th);
        }
    }

    private String phraseArrayJson() throws Exception {
        KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
        if (keyboardJni == null) {
            throw new IllegalStateException("常用语引擎未就绪");
        }
        int commonPhraseCount = keyboardJni.getCommonPhraseCount();
        StringBuilder sb = new StringBuilder("[");
        boolean z = true;
        for (int i = 1; i <= commonPhraseCount; i++) {
            String commonPhraseItem = keyboardJni.getCommonPhraseItem(i, 1);
            if (commonPhraseItem != null && !commonPhraseItem.isEmpty()) {
                JSONObject jSONObject = new JSONObject(commonPhraseItem);
                String strOptString = jSONObject.optString("phrase", "");
                if (!strOptString.isEmpty()) {
                    if (!z) {
                        sb.append(',');
                    }
                    sb.append("{\"phrase\":").append(jsonStr(strOptString)).append(",\"input\":").append(jsonStr(jSONObject.optString("input", ""))).append('}');
                    z = false;
                }
            }
        }
        sb.append(']');
        return sb.toString();
    }

    private String phraseDeleteJson(String str) throws UnsupportedEncodingException {
        String strUrlDecode = urlDecode(param(str, "phrase"));
        String strUrlDecode2 = urlDecode(param(str, "input"));
        if (strUrlDecode.isEmpty()) {
            return errorJson("phrase 必填");
        }
        try {
            KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
            if (keyboardJni == null) {
                return errorJson("常用语引擎未就绪");
            }
            int iDeleteCommonPhrase = keyboardJni.deleteCommonPhrase(strUrlDecode2, strUrlDecode);
            keyboardJni.saveCommonPhraseToDict();
            return "{\"ok\":true,\"status\":" + iDeleteCommonPhrase + "}";
        } catch (Throwable th) {
            return errorJson("删除失败: " + th);
        }
    }

    private void phraseExport(Socket socket) throws IOException {
        try {
            byte[] bytes = phraseArrayJson().getBytes("UTF-8");
            OutputStream outputStream = socket.getOutputStream();
            writeHead(outputStream, 200, "application/json; charset=utf-8", bytes.length, "no-store", contentDisposition("phrases.json"));
            outputStream.write(bytes);
            outputStream.flush();
        } catch (Throwable th) {
            respond(socket, 500, "application/json; charset=utf-8", errorJson("导出失败: " + th));
        }
    }

    private void phraseImport(Socket socket, InputStream inputStream, long j) throws IOException {
        String textBody = readTextBody(inputStream, j);
        if (textBody == null) {
            respond(socket, 413, "application/json; charset=utf-8", errorJson("内容过大"));
            return;
        }
        try {
            JSONArray jSONArray = new JSONArray(textBody);
            KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
            if (keyboardJni == null) {
                respond(socket, 200, "application/json; charset=utf-8", errorJson("常用语引擎未就绪"));
                return;
            }
            int i = 0;
            for (int length = jSONArray.length() - 1; length >= 0; length--) {
                JSONObject jSONObject = jSONArray.getJSONObject(length);
                String strOptString = jSONObject.optString("phrase", "");
                if (!strOptString.isEmpty()) {
                    keyboardJni.insertCommonPhrase(jSONObject.optString("input", ""), strOptString);
                    i++;
                    Thread.sleep(60L);
                }
            }
            keyboardJni.saveCommonPhraseToDict();
            respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"added\":" + i + "}");
        } catch (Throwable th) {
            respond(socket, 200, "application/json; charset=utf-8", errorJson("导入失败: " + th));
        }
    }

    private String phraseListJson() {
        String strOptString;
        try {
            KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
            if (keyboardJni == null) {
                return errorJson("常用语引擎未就绪");
            }
            int commonPhraseCount = keyboardJni.getCommonPhraseCount();
            StringBuilder sb = new StringBuilder();
            int i = 0;
            for (int i2 = 1; i2 <= commonPhraseCount; i2++) {
                String commonPhraseItem = keyboardJni.getCommonPhraseItem(i2, 1);
                if (commonPhraseItem != null && !commonPhraseItem.isEmpty()) {
                    try {
                        JSONObject jSONObject = new JSONObject(commonPhraseItem);
                        commonPhraseItem = jSONObject.optString("phrase", commonPhraseItem);
                        strOptString = jSONObject.optString("input", "");
                    } catch (Throwable th) {
                        strOptString = "";
                    }
                    if (i > 0) {
                        sb.append(',');
                    }
                    sb.append("{\"i\":").append(i2).append(",\"phrase\":").append(jsonStr(commonPhraseItem)).append(",\"input\":").append(jsonStr(strOptString)).append('}');
                    i++;
                }
            }
            return "{\"ok\":true,\"total\":" + i + ",\"items\":[" + ((Object) sb) + "]}";
        } catch (Throwable th2) {
            return errorJson("常用语不可用: " + th2);
        }
    }

    private String phraseReorderJson(String str) {
        try {
            JSONArray jSONArray = new JSONArray(str);
            KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
            if (keyboardJni == null) {
                return errorJson("常用语引擎未就绪");
            }
            int commonPhraseCount = keyboardJni.getCommonPhraseCount();
            ArrayList<String[]> arrayList = new ArrayList();
            int i = 1;
            while (true) {
                String strOptString = "";
                if (i > commonPhraseCount) {
                    break;
                }
                String commonPhraseItem = keyboardJni.getCommonPhraseItem(i, 1);
                if (commonPhraseItem != null && !commonPhraseItem.isEmpty()) {
                    try {
                        JSONObject jSONObject = new JSONObject(commonPhraseItem);
                        commonPhraseItem = jSONObject.optString("phrase", commonPhraseItem);
                        strOptString = jSONObject.optString("input", "");
                    } catch (Throwable th) {
                    }
                    arrayList.add(new String[]{strOptString, commonPhraseItem});
                }
                i++;
            }
            for (String[] strArr : arrayList) {
                keyboardJni.deleteCommonPhrase(strArr[0], strArr[1]);
            }
            for (int length = jSONArray.length() - 1; length >= 0; length--) {
                JSONObject jSONObject2 = jSONArray.getJSONObject(length);
                keyboardJni.insertCommonPhrase(jSONObject2.optString("input", ""), jSONObject2.optString("phrase", ""));
                if (length > 0) {
                    try {
                        Thread.sleep(60L);
                    } catch (InterruptedException e) {
                    }
                }
            }
            keyboardJni.saveCommonPhraseToDict();
            return "{\"ok\":true,\"total\":" + jSONArray.length() + "}";
        } catch (Throwable th2) {
            return errorJson("排序失败: " + th2);
        }
    }

    private String phraseUpdateJson(String str) throws UnsupportedEncodingException {
        String strUrlDecode = urlDecode(param(str, "oldPhrase"));
        String strUrlDecode2 = urlDecode(param(str, "oldInput"));
        String strUrlDecode3 = urlDecode(param(str, "phrase"));
        String strUrlDecode4 = urlDecode(param(str, "input"));
        if (strUrlDecode3.isEmpty()) {
            return errorJson("phrase 必填");
        }
        try {
            KeyboardJni keyboardJni = KeyboardJni.getKeyboardJni();
            if (keyboardJni == null) {
                return errorJson("常用语引擎未就绪");
            }
            String strUpdateCommonPhrase = keyboardJni.updateCommonPhrase(strUrlDecode2, strUrlDecode, strUrlDecode4, strUrlDecode3);
            keyboardJni.saveCommonPhraseToDict();
            return "{\"ok\":true,\"status\":" + jsonStr(strUpdateCommonPhrase) + "}";
        } catch (Throwable th) {
            return errorJson("修改失败: " + th);
        }
    }

    private byte[] readAsset(String str) throws IOException {
        InputStream inputStreamOpen;
        synchronized (this.assetCache) {
            byte[] bArr = this.assetCache.get(str);
            if (bArr != null) {
                return bArr;
            }
            if (this.appCtx == null) {
                return null;
            }
            try {
                inputStreamOpen = this.appCtx.getAssets().open(str);
            } catch (Throwable th) {
                inputStreamOpen = null;
            }
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr2 = new byte[8192];
                while (true) {
                    int i = inputStreamOpen.read(bArr2);
                    if (i <= 0) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr2, 0, i);
                }
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                synchronized (this.assetCache) {
                    this.assetCache.put(str, byteArray);
                }
                if (inputStreamOpen != null) {
                    try {
                        inputStreamOpen.close();
                    } catch (IOException e) {
                    }
                }
                return byteArray;
            } catch (Throwable th2) {
                if (inputStreamOpen != null) {
                    try {
                        inputStreamOpen.close();
                    } catch (IOException e2) {
                    }
                }
                return null;
            }
        }
    }

    private static byte[] readBodyBytes(InputStream inputStream, long j) throws IOException {
        if (j <= 0) {
            return new byte[0];
        }
        if (j > MAX_UPLOAD) {
            return null;
        }
        int i = (int) j;
        byte[] bArr = new byte[i];
        int i2 = 0;
        while (i2 < i) {
            int i3 = inputStream.read(bArr, i2, i - i2);
            if (i3 < 0) {
                break;
            }
            i2 += i3;
        }
        if (i2 == i) {
            return bArr;
        }
        byte[] bArr2 = new byte[i2];
        System.arraycopy(bArr, 0, bArr2, 0, i2);
        return bArr2;
    }

    private static byte[] readBytesBody(InputStream inputStream, long j) throws IOException {
        if (j <= 0) {
            return new byte[0];
        }
        if (j > 67108864) {
            return null;
        }
        int i = (int) j;
        byte[] bArr = new byte[i];
        int i2 = 0;
        while (i2 < i) {
            int i3 = inputStream.read(bArr, i2, i - i2);
            if (i3 < 0) {
                break;
            }
            i2 += i3;
        }
        if (i2 == i) {
            return bArr;
        }
        byte[] bArr2 = new byte[i2];
        System.arraycopy(bArr, 0, bArr2, 0, i2);
        return bArr2;
    }

    private static String readLine(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(128);
        boolean z = false;
        while (true) {
            int i = inputStream.read();
            if (i == -1) {
                break;
            }
            if (i == 10) {
                z = true;
                break;
            }
            byteArrayOutputStream.write(i);
            z = true;
        }
        if (!z) {
            return null;
        }
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        int length = byteArray.length;
        if (length > 0 && byteArray[length - 1] == 13) {
            length--;
        }
        return new String(byteArray, 0, length, "ISO-8859-1");
    }

    private static String readTextBody(InputStream inputStream, long j) throws IOException {
        byte[] bytesBody = readBytesBody(inputStream, j);
        if (bytesBody == null) {
            return null;
        }
        return new String(bytesBody, "UTF-8");
    }

    private static String reason(int i) {
        switch (i) {
            case 200:
                break;
            case 401:
                break;
            case 404:
                break;
            case 405:
                break;
            case 413:
                break;
            case 500:
                break;
        }
        return "OK";
    }

    private static String relEntryName(String str, String str2) {
        if (!str.isEmpty() && str2.startsWith(str)) {
            str2 = str2.substring(str.length());
        }
        while (str2.startsWith(File.separator)) {
            str2 = str2.substring(1);
        }
        if (str2.isEmpty()) {
            str2 = "file";
        }
        return str2.replace(File.separatorChar, '/');
    }

    private String relPath(File file) {
        String absolutePath = this.filesRoot.getAbsolutePath();
        String absolutePath2 = file.getAbsolutePath();
        return absolutePath2.equals(absolutePath) ? "/" : absolutePath2.startsWith(new StringBuilder().append(absolutePath).append(File.separator).toString()) ? absolutePath2.substring(absolutePath.length()) : absolutePath2;
    }

    private File resolveInside(String str) throws IOException {
        if (this.filesRoot == null) {
            return null;
        }
        if (str == null) {
            str = "";
        }
        while (str.startsWith("/")) {
            try {
                str = str.substring(1);
            } catch (Exception e) {
                return null;
            }
        }
        File file = str.isEmpty() ? this.filesRoot : new File(this.filesRoot, str);
        String canonicalPath = file.getCanonicalPath();
        String canonicalPath2 = this.filesRoot.getCanonicalPath();
        if (!canonicalPath.equals(canonicalPath2)) {
            if (!canonicalPath.startsWith(canonicalPath2 + File.separator)) {
                return null;
            }
        }
        return file;
    }

    private void respond(Socket socket, int i, String str, String str2) {
        try {
            respondBytes(socket, i, str, str2.getBytes("UTF-8"), "no-store");
        } catch (Exception e) {
            android.util.Log.w(TAG, "写响应失败: " + e);
        }
    }

    private void respondBytes(Socket socket, int i, String str, byte[] bArr, String str2) throws IOException {
        try {
            OutputStream outputStream = socket.getOutputStream();
            writeHead(outputStream, i, str, bArr.length, str2);
            outputStream.write(bArr);
            outputStream.flush();
        } catch (IOException e) {
            android.util.Log.w(TAG, "写响应失败: " + e);
        }
    }

    private void scheduleRestart() {
        Thread thread = new Thread(new Runnable() { // from class: swipe.WebServer.4
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Thread.sleep(600L);
                } catch (InterruptedException e) {
                }
                android.util.Log.i(WebServer.TAG, "按网页请求重启输入法进程");
                Process.killProcess(Process.myPid());
            }
        }, "dbi-web-restart");
        thread.setDaemon(true);
        thread.start();
    }

    private void serve() {
        this.running = true;
        Thread thread = new Thread(new Runnable() { // from class: swipe.WebServer.1
            @Override // java.lang.Runnable
            public void run() {
                WebServer.this.acceptLoop();
            }
        }, "dbi-web-accept");
        thread.setDaemon(true);
        thread.start();
        logEndpoints();
    }

    private void serveDictImport(Socket socket, InputStream inputStream, long j, String str) throws IOException {
        ParcelFileDescriptor parcelFileDescriptorOpen;
        if (this.filesDir == null) {
            respond(socket, 500, "application/json; charset=utf-8", errorJson("文件接口不可用"));
            return;
        }
        byte[] bytesBody = readBytesBody(inputStream, j);
        if (bytesBody == null) {
            respond(socket, 413, "application/json; charset=utf-8", errorJson("词表过大"));
            return;
        }
        if (bytesBody.length == 0) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("内容为空"));
            return;
        }
        String strParam = param(str, "replace");
        boolean z = "1".equals(strParam) || "true".equalsIgnoreCase(strParam);
        int iClamp = clamp(parseInt(param(str, "freq"), 1), 1, 1000000);
        File file = new File(this.filesDir, ".web_dict_import.tmp");
        FileOutputStream fileOutputStream = null;
        parcelFileDescriptorOpen = null;
        try {
            fileOutputStream = new FileOutputStream(file);
            fileOutputStream.write(bytesBody);
            fileOutputStream.close();
            fileOutputStream = null;
            parcelFileDescriptorOpen = ParcelFileDescriptor.open(file, 268435456);
            int iImportUserDictFromFd = NativeManager.importUserDictFromFd(parcelFileDescriptorOpen.getFd(), z, iClamp);
            if (iImportUserDictFromFd < 0) {
                respond(socket, 200, "application/json; charset=utf-8", errorJson(iImportUserDictFromFd == -2 ? "没有解析出任何词条：请确认选的是文本词表，或完整的原始 usr.dat" : "导入失败（" + iImportUserDictFromFd + "）"));
            } else {
                respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"changed\":" + iImportUserDictFromFd + ",\"replace\":" + z + "}");
            }
        } catch (Throwable th) {
            respond(socket, 500, "application/json; charset=utf-8", errorJson("导入失败: " + th));
        } finally {
            if (parcelFileDescriptorOpen != null) {
                try {
                    parcelFileDescriptorOpen.close();
                } catch (IOException e2) {
                }
            }
            if (fileOutputStream != null) {
                try {
                    fileOutputStream.close();
                } catch (IOException e3) {
                }
            }
            file.delete();
        }
    }

    private void serveDownload(Socket socket, String str) throws IOException {
        if (this.filesDir == null) {
            respond(socket, 500, "text/plain; charset=utf-8", "文件接口不可用（启动时没有 Context）");
            return;
        }
        File fileResolveInside = resolveInside(urlDecode(param(str, "path")));
        if (fileResolveInside == null || !fileResolveInside.isFile()) {
            respond(socket, 404, "text/plain; charset=utf-8", "Not Found");
            return;
        }
        long length = fileResolveInside.length();
        if (length > 67108864) {
            respond(socket, 413, "text/plain; charset=utf-8", "文件过大（>64MB）");
            return;
        }
        OutputStream outputStream = socket.getOutputStream();
        writeHead(outputStream, 200, contentType(fileResolveInside.getName()), length, "no-store", contentDisposition(fileResolveInside.getName()));
        FileInputStream fileInputStream = new FileInputStream(fileResolveInside);
        try {
            byte[] bArr = new byte[16384];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (i <= 0) {
                    fileInputStream.close();
                    outputStream.flush();
                    return;
                }
                outputStream.write(bArr, 0, i);
            }
        } catch (Throwable th) {
            fileInputStream.close();
            throw th;
        }
    }

    private void serveStatic(Socket socket, String str) throws IOException {
        if (str.startsWith("/")) {
            str = str.substring(1);
        }
        if (str.isEmpty()) {
            str = "index.html";
        }
        if (str.contains("..")) {
            respond(socket, 404, "text/plain; charset=utf-8", "Not Found");
            return;
        }
        byte[] asset = readAsset("web/" + str);
        if (asset != null) {
            respondBytes(socket, 200, contentType(str), asset, str.startsWith("assets/") ? "public, max-age=31536000, immutable" : "no-store");
        } else if (str.equals("index.html")) {
            respond(socket, 200, "text/html; charset=utf-8", fallbackIndexPage());
        } else {
            respond(socket, 404, "text/plain; charset=utf-8", "Not Found");
        }
    }

    private void serveUpload(Socket socket, InputStream inputStream, long j, String str) throws IOException {
        if (this.filesDir == null) {
            respond(socket, 500, "application/json; charset=utf-8", errorJson("文件接口不可用"));
            return;
        }
        String strUrlDecode = urlDecode(param(str, "path"));
        File fileResolveInside = resolveInside(strUrlDecode);
        if (fileResolveInside == null || strUrlDecode == null || strUrlDecode.isEmpty()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("路径非法"));
            return;
        }
        if (fileResolveInside.isDirectory()) {
            respond(socket, 400, "application/json; charset=utf-8", errorJson("目标是目录"));
            return;
        }
        if (j < 0 || j > MAX_UPLOAD) {
            respond(socket, 413, "application/json; charset=utf-8", errorJson("文件过大"));
            return;
        }
        File parentFile = fileResolveInside.getParentFile();
        if (parentFile != null && !parentFile.exists()) {
            parentFile.mkdirs();
        }
        File file = new File(fileResolveInside.getAbsolutePath() + ".webtmp");
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        byte[] bArr = new byte[16384];
        long j2 = j;
        long j3 = 0;
        for (long j4 = 0; j2 > j4; j4 = 0) {
            try {
                int i = inputStream.read(bArr, 0, (int) Math.min(16384L, j2));
                if (i < 0) {
                    break;
                }
                fileOutputStream.write(bArr, 0, i);
                long j5 = i;
                j3 += j5;
                j2 -= j5;
            } catch (Throwable th) {
                fileOutputStream.close();
                throw th;
            }
        }
        fileOutputStream.close();
        if (file.renameTo(fileResolveInside)) {
            respond(socket, 200, "application/json; charset=utf-8", "{\"ok\":true,\"bytes\":" + j3 + "}");
        } else {
            file.delete();
            respond(socket, 500, "application/json; charset=utf-8", errorJson("写入失败"));
        }
    }

    private void shutdown() {
        this.running = false;
        ServerSocket serverSocket = this.server;
        if (serverSocket != null) {
            try {
                serverSocket.close();
            } catch (IOException e) {
            }
        }
        android.util.Log.i(TAG, "服务已停止");
    }

    private static int sortIndex(String str) {
        if ("pinyin".equalsIgnoreCase(str)) {
            return 1;
        }
        if ("freq".equalsIgnoreCase(str)) {
            return 2;
        }
        return "ts".equalsIgnoreCase(str) ? 3 : 0;
    }

    public static synchronized String start(Context context) {
        File filesDir = null;
        WebServer webServer = INSTANCE;
        if (webServer != null && webServer.running) {
            return webServer.token;
        }
        if (context != null) {
            try {
                filesDir = context.getFilesDir();
            } catch (Throwable th) {
                android.util.Log.w(TAG, "取 getFilesDir 失败: " + th);
            }
        } else {
            filesDir = null;
        }
        WebServer webServer2 = new WebServer(newToken(), filesDir, context == null ? null : context.getApplicationContext());
        if (!webServer2.bind(DEFAULT_PORT) && !webServer2.bind(0)) {
            android.util.Log.e(TAG, "启动失败：没有可用端口");
            return null;
        }
        INSTANCE = webServer2;
        webServer2.serve();
        return webServer2.token;
    }

    public static synchronized void stop() {
        WebServer webServer = INSTANCE;
        if (webServer != null) {
            webServer.shutdown();
        }
        INSTANCE = null;
    }

    private static long timeFloor(String str, String str2) {
        int iClamp;
        if ("1".equals(str2) || "true".equalsIgnoreCase(str2) || (iClamp = clamp(parseInt(str, 0), 0, 366)) <= 0) {
            return 0L;
        }
        return LocalDate.now().minusDays(iClamp - 1).atStartOfDay(ZoneId.systemDefault()).toEpochSecond();
    }

    private static long u32(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    private static long u64(byte[] bArr, int i) {
        return (u32(bArr, i + 4) << 32) | u32(bArr, i);
    }

    private String unauthorizedPage() {
        return "<!doctype html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width,initial-scale=1\"><title>需要 token</title>" + css() + "</head><body><div class=\"wrap\"><header><h1>豆包输入法 · 本地管理</h1></header><section class=\"card\"><h2>需要访问 token</h2><p>请在地址后面加上启动服务时生成的 token，例如：</p><p><code>http://&lt;本机或局域网IP&gt;:" + this.port + "/?token=&lt;token&gt;</code></p><p class=\"muted\">token 会打印在 logcat（标签 <code>DBI-Web</code>）。</p></section></div></body></html>";
    }

    private static String urlDecode(String str) {
        if (str == null || str.isEmpty()) {
            return "";
        }
        String source = str;
        if (source.indexOf(43) >= 0) {
            source = source.replace('+', ' ');
        }
        if (source.indexOf(37) < 0) {
            return source;
        }
        ByteArrayOutputStream out = new ByteArrayOutputStream(source.length());
        int i = 0;
        while (i < source.length()) {
            char c = source.charAt(i);
            if (c == '%' && i + 2 < source.length()) {
                int high = Character.digit(source.charAt(i + 1), 16);
                int low = Character.digit(source.charAt(i + 2), 16);
                if (high >= 0 && low >= 0) {
                    out.write((high << 4) | low);
                    i += 3;
                    continue;
                }
            }
            try {
                byte[] bytes = String.valueOf(c).getBytes("UTF-8");
                out.write(bytes, 0, bytes.length);
            } catch (Exception e) {
                out.write((byte) c);
            }
            i++;
        }
        try {
            return new String(out.toByteArray(), "UTF-8");
        } catch (Exception e) {
            return source;
        }
    }

    private static String urlEncode(String str) {
        StringBuilder sb = new StringBuilder();
        try {
            for (byte b : str.getBytes("UTF-8")) {
                int i = b & 255;
                if ((i < 65 || i > 90) && ((i < 97 || i > 122) && !((i >= 48 && i <= 57) || i == 45 || i == 95 || i == 46 || i == 126))) {
                    sb.append('%');
                    sb.append(Character.toUpperCase(Character.forDigit((i >> 4) & 15, 16)));
                    sb.append(Character.toUpperCase(Character.forDigit(i & 15, 16)));
                } else {
                    sb.append((char) i);
                }
            }
            return sb.toString();
        } catch (Exception e) {
            return str;
        }
    }

    private static void writeHead(OutputStream outputStream, int i, String str, long j, String str2) throws IOException {
        writeHead(outputStream, i, str, j, str2, null);
    }

    private static void writeHead(OutputStream outputStream, int i, String str, long j, String str2, String str3) throws IOException {
        StringBuilder sb = new StringBuilder();
        sb.append("HTTP/1.1 ").append(i).append(' ').append(reason(i)).append("\r\n");
        sb.append("Content-Type: ").append(str).append("\r\n");
        sb.append("Content-Length: ").append(j).append("\r\n");
        sb.append("Cache-Control: ").append(str2).append("\r\n");
        if (str3 != null) {
            sb.append(str3);
        }
        sb.append("Connection: close\r\n\r\n");
        outputStream.write(sb.toString().getBytes("UTF-8"));
    }
}
