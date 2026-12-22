package work.doubao.gesture;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import work.doubao.gesture.runtime.RuntimeBootstrap;

/** Module-process launcher. The real, recovered settings screen runs inside the target app. */
public final class SettingsActivity extends Activity {
    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(Color.rgb(245, 247, 251));
        getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setBackgroundColor(Color.rgb(245, 247, 251));
        LinearLayout column = new LinearLayout(this);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setPadding(dp(22), dp(30), dp(22), dp(32));
        scroll.addView(column, new ScrollView.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView title = text("豆包下滑手势", 27, Color.rgb(24, 27, 33), true);
        column.addView(title);
        TextView subtitle = text("独立 LSPosed 模块 · 2.1.26 · 目标官方豆包输入法 1.5.10 / 1.5.11", 14,
                Color.rgb(104, 112, 125), false);
        LinearLayout.LayoutParams subtitleLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subtitleLp.topMargin = dp(8);
        column.addView(subtitle, subtitleLp);

        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(20), dp(20), dp(20), dp(20));
        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setColor(Color.WHITE);
        cardBg.setCornerRadius(dp(18));
        card.setBackground(cardBg);
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardLp.topMargin = dp(24);
        column.addView(card, cardLp);

        card.addView(text("精简版：3 个核心功能 + 配置备份", 18, Color.rgb(24, 27, 33), true));
        TextView body = text("当前只保留：26 键下滑、下滑标签、附加功能，并在附加功能中提供横屏 9 键数字全宽开关及下滑与上滑配置的备份/恢复。"
                + "已移除顶部声明、9 键下滑、增强侧栏、触摸特效、立体效果、动态模糊、界面微调、颜色覆盖和调试菜单。\n\n"
                + "默认配置：26 键的 C / X / V 分别对应 全复制 / 全剪切 / 粘贴。其余按键动作、标签、上滑符号都可在设置中调整。", 15,
                Color.rgb(67, 74, 86), false);
        body.setLineSpacing(dp(3), 1f);
        LinearLayout.LayoutParams bodyLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bodyLp.topMargin = dp(12);
        card.addView(body, bodyLp);

        Button open = new Button(this);
        open.setText("打开下滑手势设置");
        open.setAllCaps(false);
        open.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        open.setTypeface(Typeface.DEFAULT_BOLD);
        open.setTextColor(Color.WHITE);
        GradientDrawable buttonBg = new GradientDrawable();
        buttonBg.setColor(Color.rgb(70, 108, 255));
        buttonBg.setCornerRadius(dp(14));
        open.setBackground(buttonBg);
        open.setOnClickListener(v -> openTargetSettings());
        LinearLayout.LayoutParams openLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
        openLp.topMargin = dp(24);
        column.addView(open, openLp);

        LinearLayout stepsCard = new LinearLayout(this);
        stepsCard.setOrientation(LinearLayout.VERTICAL);
        stepsCard.setPadding(dp(20), dp(18), dp(20), dp(18));
        GradientDrawable stepsBg = new GradientDrawable();
        stepsBg.setColor(Color.rgb(235, 240, 255));
        stepsBg.setCornerRadius(dp(16));
        stepsCard.setBackground(stepsBg);
        LinearLayout.LayoutParams stepsLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        stepsLp.topMargin = dp(18);
        column.addView(stepsCard, stepsLp);
        stepsCard.addView(text("使用前确认", 16, Color.rgb(36, 63, 145), true));
        TextView steps = text("1. 安装官方豆包输入法 1.5.11（不要安装旧的修改版）。\n"
                + "2. 在 LSPosed 中启用“豆包下滑手势”，作用域勾选豆包输入法。\n"
                + "3. 强行停止豆包输入法后重新打开，切换一次输入法或重开键盘。\n"
                + "4. 点击上方按钮；也可在输入法的“关于输入法”里点“下滑手势”。", 14,
                Color.rgb(49, 66, 112), false);
        steps.setLineSpacing(dp(4), 1f);
        LinearLayout.LayoutParams stepsTextLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        stepsTextLp.topMargin = dp(10);
        stepsCard.addView(steps, stepsTextLp);

        TextView note = text("首次进入后先配置至少一个按键动作，并打开“显示下滑功能标签”。剪贴板自动关闭、横屏 9 键数字全宽位于“附加功能”中；横屏开关修改后需重启输入法，配置备份按钮位于设置页底部。", 13,
                Color.rgb(118, 125, 137), false);
        note.setLineSpacing(dp(2), 1f);
        LinearLayout.LayoutParams noteLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        noteLp.topMargin = dp(18);
        column.addView(note, noteLp);

        try {
            work.doubao.gesture.runtime.UpdateChecker.addSection(column, this);
        } catch (Throwable ignored) {
        }

        setContentView(scroll);
    }

    private TextView text(String value, float sizeSp, int color, boolean bold) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp);
        view.setTextColor(color);
        view.setGravity(Gravity.START);
        if (bold) view.setTypeface(Typeface.DEFAULT_BOLD);
        return view;
    }

    private void openTargetSettings() {
        try {
            Intent intent = new Intent();
            intent.setClassName(RuntimeBootstrap.TARGET_PACKAGE, RuntimeBootstrap.SETTINGS_ACTIVITY);
            intent.putExtra(RuntimeBootstrap.EXTRA_OPEN, true);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(intent);
        } catch (Throwable error) {
            Toast.makeText(this, "无法打开豆包输入法设置，请确认已安装官方 1.5.11 并启用模块。", Toast.LENGTH_LONG).show();
        }
    }
}
