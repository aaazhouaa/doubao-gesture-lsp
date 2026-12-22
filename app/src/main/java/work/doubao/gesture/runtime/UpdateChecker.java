package work.doubao.gesture.runtime;

import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * "检测更新" block appended at the bottom of the settings screen.
 *
 * <p>No server is needed: the public GitHub Releases API of the project is the
 * update source.  The user only needs an internet connection that can reach
 * api.github.com.  If the JSON has a newer {@code tag_name} than this build,
 * a dialog offers to open the release page in a browser.
 */
public final class UpdateChecker {
    /** Keep in sync with app/build.gradle versionName. */
    public static final String CURRENT_VERSION = "2.1.22";

    private static final String REPO = "screaminrain/doubao-gesture-lsp";
    public static final String RELEASES_PAGE =
            "https://github.com/" + REPO + "/releases/latest";
    public static final String PROJECT_URL = "https://github.com/screaminrain/doubao-gesture-lsp";

    private static final int TIMEOUT_MS = 8000;

    private UpdateChecker() {
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    /** Appends the "检测更新" card to the bottom of the module settings page. */
    public static void addSection(LinearLayout parent, Context context) {
        if (context == null || parent == null) return;
        try {
            LinearLayout card = new LinearLayout(context);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setPadding(dp(context, 20), dp(context, 18), dp(context, 20), dp(context, 18));
            GradientDrawable background = new GradientDrawable();
            background.setColor(Color.WHITE);
            background.setCornerRadius(dp(context, 14));
            card.setBackground(background);
            card.setElevation(dp(context, 1));
            LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            cardLp.setMargins(dp(context, 16), dp(context, 12), dp(context, 16), dp(context, 6));
            parent.addView(card, cardLp);

            TextView title = new TextView(context);
            title.setText("检测更新");
            title.setTextColor(Color.rgb(32, 36, 43));
            title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
            title.setTypeface(Typeface.DEFAULT_BOLD);
            card.addView(title);

            TextView hint = new TextView(context);
            hint.setText("通过 GitHub Releases 查询最新版本。");
            hint.setTextColor(Color.rgb(108, 116, 128));
            hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            hint.setLineSpacing(dp(context, 2), 1f);
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hintLp.topMargin = dp(context, 8);
            card.addView(hint, hintLp);

            final TextView status = new TextView(context);
            status.setText("当前版本：v" + CURRENT_VERSION);
            status.setTextColor(Color.rgb(108, 116, 128));
            status.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            LinearLayout.LayoutParams statusLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            statusLp.topMargin = dp(context, 8);
            card.addView(status, statusLp);

            Button check = new Button(context);
            check.setText("检查更新");
            check.setAllCaps(false);
            check.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            check.setTypeface(Typeface.DEFAULT_BOLD);
            check.setTextColor(Color.rgb(44, 78, 190));
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(Color.rgb(235, 240, 255));
            bg.setCornerRadius(dp(context, 11));
            check.setBackground(bg);

            Button github = new Button(context);
            github.setText("GitHub");
            github.setAllCaps(false);
            github.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            github.setTypeface(Typeface.DEFAULT_BOLD);
            github.setTextColor(Color.rgb(44, 78, 190));
            GradientDrawable bgGithub = new GradientDrawable();
            bgGithub.setColor(Color.rgb(235, 240, 255));
            bgGithub.setCornerRadius(dp(context, 11));
            github.setBackground(bgGithub);
            github.setOnClickListener(v -> openUrl(context, PROJECT_URL));

            LinearLayout buttons = new LinearLayout(context);
            buttons.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams buttonsLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            buttonsLp.topMargin = dp(context, 12);
            card.addView(buttons, buttonsLp);

            LinearLayout.LayoutParams checkLp = new LinearLayout.LayoutParams(0, dp(context, 46), 1f);
            buttons.addView(check, checkLp);
            LinearLayout.LayoutParams githubLp = new LinearLayout.LayoutParams(0, dp(context, 46), 1f);
            githubLp.leftMargin = dp(context, 10);
            buttons.addView(github, githubLp);
            check.setOnClickListener(v -> checkUpdate(context, status, check));
        } catch (Throwable error) {
            Bridge.logError("add update section", error);
        }
    }

    private static void checkUpdate(Context context, TextView status, Button button) {
        if (button != null) button.setEnabled(false);
        status.setTextColor(Color.rgb(108, 116, 128));
        status.setText("正在检查更新…");
        new Thread(() -> {
            String message;
            boolean hasUpdate = false;
            String newVersion = "";
            String body = "";
            String url = RELEASES_PAGE;
            try {
                JSONObject latest = fetchLatest();
                String tag = latest.optString("tag_name", "").trim();
                newVersion = tag.startsWith("v") || tag.startsWith("V") ? tag.substring(1) : tag;
                if (newVersion.isEmpty()) throw new IOException("返回缺少 tag_name");
                body = latest.optString("body", "");
                url = latest.optString("html_url", RELEASES_PAGE);
                if (url == null || url.isEmpty()) url = RELEASES_PAGE;
                int cmp = compareVersions(newVersion, CURRENT_VERSION);
                if (cmp > 0) {
                    hasUpdate = true;
                    message = "发现新版本 v" + newVersion + "（当前 v" + CURRENT_VERSION + "）";
                } else if (cmp < 0) {
                    message = "当前已是最新版本（v" + CURRENT_VERSION + "，发布页 v" + newVersion + "）";
                } else {
                    message = "当前已是最新版本（v" + CURRENT_VERSION + "）";
                }
            } catch (Throwable error) {
                message = "检查更新失败：" + error.getClass().getSimpleName()
                        + (error.getMessage() == null ? "" : "：" + error.getMessage());
            }
            final String finalMessage = message;
            final boolean finalHasUpdate = hasUpdate;
            final String finalVersion = newVersion;
            final String finalBody = body;
            final String finalUrl = url;
            new Handler(Looper.getMainLooper()).post(() -> {
                if (button != null) button.setEnabled(true);
                status.setText(finalMessage);
                status.setTextColor(finalHasUpdate ? Color.rgb(200, 60, 20) : Color.rgb(108, 116, 128));
                if (finalHasUpdate) showUpdateDialog(context, finalVersion, finalBody, finalUrl);
            });
        }, "doubao-update-check").start();
    }

    private static void showUpdateDialog(Context context, String version, String body, String url) {
        try {
            String message = (body == null || body.trim().isEmpty())
                    ? "点击「前往下载」打开 GitHub Releases 页面。" : body;
            new AlertDialog.Builder(context)
                    .setTitle("发现新版本 v" + version)
                    .setMessage(message)
                    .setPositiveButton("前往下载", (dialog, which) -> openUrl(context, url))
                    .setNegativeButton("关闭", null)
                    .show();
        } catch (Throwable error) {
            Bridge.logError("show update dialog", error);
            try {
                Toast.makeText(context, "发现新版本 v" + version, Toast.LENGTH_LONG).show();
            } catch (Throwable ignored) {
            }
        }
    }

    private static void openUrl(Context context, String url) {
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
        } catch (Throwable error) {
            Bridge.logError("open release page", error);
            try {
                Toast.makeText(context, "无法打开浏览器： " + url, Toast.LENGTH_SHORT).show();
            } catch (Throwable ignored) {
            }
        }
    }

    /**
     * Reads the latest release from github.com's public "releases/latest" page.
     *
     * <p>Do NOT call api.github.com here: the unauthenticated REST API is
     * limited to 60 requests per hour per IP and answers HTTP 403 once the
     * shared quota is spent (2.1.20/2.1.21 used to hit exactly that).  The
     * github.com page instead answers 302 -> /releases/tag/<tag> with no
     * such quota.
     */
    private static JSONObject fetchLatest() throws Exception {
        HttpURLConnection connection = null;
        try {
            connection = (HttpURLConnection) new URL(RELEASES_PAGE).openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(TIMEOUT_MS);
            connection.setReadTimeout(TIMEOUT_MS);
            connection.setInstanceFollowRedirects(true);
            connection.setRequestProperty("Accept", "text/html,application/xhtml+xml");
            connection.setRequestProperty("User-Agent", "DoubaoGestureLSP/" + CURRENT_VERSION);
            int code = connection.getResponseCode();
            String finalUrl = connection.getURL().toString();
            InputStream stream = code >= 200 && code < 300
                    ? connection.getInputStream() : connection.getErrorStream();
            String text = readAll(stream);
            if (code < 200 || code >= 300) {
                throw new IOException("HTTP " + code);
            }
            String tag = extractTag(finalUrl);
            if (tag == null || tag.isEmpty()) tag = extractTagFromHtml(text);
            if (tag == null || tag.isEmpty()) throw new IOException("无法解析最新版本号");
            JSONObject info = new JSONObject();
            info.put("tag_name", tag);
            info.put("body", "");
            info.put("html_url", finalUrl.indexOf("/releases/tag/") >= 0 ? finalUrl : RELEASES_PAGE);
            return info;
        } finally {
            if (connection != null) connection.disconnect();
        }
    }

    private static String extractTag(String url) {
        if (url == null) return null;
        int at = url.indexOf("/releases/tag/");
        if (at < 0) return null;
        String tag = url.substring(at + "/releases/tag/".length());
        int cut = tag.length();
        for (int i = 0; i < tag.length(); i++) {
            char c = tag.charAt(i);
            if (c == '?' || c == '#' || c == '/' || c == '&') { cut = i; break; }
        }
        try {
            return URLDecoder.decode(tag.substring(0, cut), "UTF-8");
        } catch (Throwable ignored) {
            return tag.substring(0, cut);
        }
    }

    private static String extractTagFromHtml(String html) {
        if (html == null) return null;
        try {
            Matcher m = Pattern.compile("/releases/tag/([^\\s\"'<>?#&/]+)").matcher(html);
            if (m.find()) return URLDecoder.decode(m.group(1), "UTF-8");
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static String readAll(InputStream stream) throws IOException {
        if (stream == null) return "";
        StringBuilder builder = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(stream, StandardCharsets.UTF_8))) {
            char[] buffer = new char[4096];
            int count;
            while ((count = reader.read(buffer)) > 0) {
                builder.append(buffer, 0, count);
                if (builder.length() > 512 * 1024) break;
            }
        }
        return builder.toString();
    }

    /** Compares dotted numeric versions ("2.1.19" / "v2.1.19"). */
    public static int compareVersions(String a, String b) {
        if (a == null) a = "";
        if (b == null) b = "";
        String[] pa = a.trim().replaceAll("^[vV]", "").split("[.]");
        String[] pb = b.trim().replaceAll("^[vV]", "").split("[.]");
        int n = Math.max(pa.length, pb.length);
        for (int i = 0; i < n; i++) {
            int va = parsePart(pa, i);
            int vb = parsePart(pb, i);
            if (va != vb) return Integer.compare(va, vb);
        }
        return 0;
    }

    private static int parsePart(String[] parts, int i) {
        if (i >= parts.length) return 0;
        String value = parts[i].trim();
        int end = 0;
        while (end < value.length() && Character.isDigit(value.charAt(end))) end++;
        if (end == 0) return 0;
        try {
            return Integer.parseInt(value.substring(0, end));
        } catch (NumberFormatException ignored) {
            return 0;
        }
    }
}
