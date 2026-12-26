package work.doubao.gesture.runtime;

import static org.junit.Assert.assertTrue;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

import org.junit.Test;

public class TextEditPanelTest {
    @Test
    public void textEditActionIsRegisteredInFunctionManager() throws Exception {
        Path src = locate("src/main/java/swipe/FunctionManager.java");
        String code = new String(Files.readAllBytes(src), StandardCharsets.UTF_8);
        assertTrue(code.contains("\"openapp\", \"textedit\"}"));
        assertTrue(code.contains("\"打开应用\", \"文字编辑\"}"));
        assertTrue(code.contains("public static final int ACTION_COUNT = 23;"));
        assertTrue(code.contains("case 22:"));
        assertTrue(code.contains("TextEditPanel.toggle("));
    }

    @Test
    public void textEditPanelUsesNativeToolbarSlotAndNativeClipboard() throws Exception {
        Path src = locate("src/main/java/swipe/TextEditPanel.java");
        String code = new String(Files.readAllBytes(src), StandardCharsets.UTF_8);
        assertTrue(code.contains("btn_toolbar_voice_send"));
        assertTrue(code.contains("injectToolbarConfig"));
        assertTrue(code.contains("RES_MAIN_CONTAINER"));
        assertTrue(code.contains("showSubView(inputRoot, content)"));
        assertTrue(code.contains("interceptToolbarTouch"));
        assertTrue(code.contains("consumeToolbarClickSuppression"));
        assertTrue(code.contains("上滑清空"));
        assertTrue(code.contains("deleteAll"));
        assertTrue(code.contains("FunctionManager.Clipboard()"));
        assertTrue(code.contains("new ScaledSquareLayout(context, padSize)"));
        assertTrue(code.contains("super.onMeasure(exactSide, exactSide)"));
        assertTrue(code.contains("content.setScaleX(scale)"));
        assertTrue(code.contains("resolveOrientation("));
        assertTrue(code.contains("contextForOrientation("));
        assertTrue(code.contains("buildLandscapePanelContent(panelContext)"));
        assertTrue(code.contains("buildPanelContent(panelContext)"));
        assertTrue(code.contains("buildSelectCell(context)"));
        assertTrue(code.contains("buildDirectionPad(context, padArea)"));
        assertTrue(code.contains("\"全选\""));
        assertTrue(code.contains("\"空格\""));
        assertTrue(code.contains("inputSpace()"));
        assertTrue(code.contains("KEYCODE_ENTER"));
        assertTrue(code.contains("\"剪切\""));
        assertTrue(code.contains("cutSelection()"));
        assertTrue(code.contains("FunctionManager.Cut()"));
        assertTrue(code.contains("\"剪贴板\""));
    }

    @Test
    public void nativeToolbarHooksCoverReorderRemoveAddAndGrid() throws Exception {
        Path src = locate("src/main/java/work/doubao/gesture/runtime/RuntimeBootstrap.java");
        String code = new String(Files.readAllBytes(src), StandardCharsets.UTF_8);
        assertTrue(code.contains("fm.d$a"));
        assertTrue(code.contains("OptionItemView"));
        assertTrue(code.contains("y7.q"));
        assertTrue(code.contains("y7.u"));
        assertTrue(code.contains("mTextEditConfigChanged"));
        assertTrue(code.contains("onConfigurationChanged"));
    }

    private static Path locate(String relative) {
        Path dir = Paths.get("").toAbsolutePath();
        for (int i = 0; i < 4 && dir != null; i++) {
            Path candidate = dir.resolve(relative);
            if (Files.isRegularFile(candidate)) return candidate;
            dir = dir.getParent();
        }
        throw new IllegalStateException("cannot locate " + relative);
    }
}
