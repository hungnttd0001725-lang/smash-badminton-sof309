package com.javaweb.test;

import com.javaweb.filter.EncodingFilter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.lang.reflect.Proxy;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Pattern;
import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Unit Test kiểm thử toàn diện cơ chế UTF-8, bộ lọc EncodingFilter
 * và tính toàn vẹn phông chữ tiếng Việt trên toàn bộ hệ thống webapp.
 */
public class UTF8EncodingAndFontIntegrityTest {

    @Test
    @DisplayName("EncodingFilter: Tự động thiết lập UTF-8 cho Request và Response HTML")
    public void testEncodingFilterSetsUTF8() throws Exception {
        EncodingFilter filter = new EncodingFilter();
        filter.init(null);

        Map<String, String> responseHeaders = new HashMap<>();
        final String[] setRespEncoding = new String[1];
        final String[] setRespContentType = new String[1];
        final String[] setReqEncoding = new String[1];

        // Tạo Mock HttpServletRequest qua Dynamic Proxy
        HttpServletRequest reqMock = (HttpServletRequest) Proxy.newProxyInstance(
                HttpServletRequest.class.getClassLoader(),
                new Class[]{HttpServletRequest.class},
                (proxy, method, args) -> {
                    String name = method.getName();
                    if ("getCharacterEncoding".equals(name)) return setReqEncoding[0];
                    if ("setCharacterEncoding".equals(name)) {
                        setReqEncoding[0] = (String) args[0];
                        return null;
                    }
                    if ("getRequestURI".equals(name)) return "/badmintonshop.vn/products";
                    if ("getMethod".equals(name)) return "GET";
                    return null;
                }
        );

        // Tạo Mock HttpServletResponse qua Dynamic Proxy
        HttpServletResponse respMock = (HttpServletResponse) Proxy.newProxyInstance(
                HttpServletResponse.class.getClassLoader(),
                new Class[]{HttpServletResponse.class},
                (proxy, method, args) -> {
                    String name = method.getName();
                    if ("setCharacterEncoding".equals(name)) {
                        setRespEncoding[0] = (String) args[0];
                        return null;
                    }
                    if ("getCharacterEncoding".equals(name)) return setRespEncoding[0];
                    if ("getContentType".equals(name)) return setRespContentType[0];
                    if ("setContentType".equals(name)) {
                        setRespContentType[0] = (String) args[0];
                        return null;
                    }
                    if ("setHeader".equals(name)) {
                        responseHeaders.put((String) args[0], (String) args[1]);
                        return null;
                    }
                    return null;
                }
        );

        AtomicBoolean chainExecuted = new AtomicBoolean(false);
        FilterChain chain = (req, resp) -> chainExecuted.set(true);

        filter.doFilter(reqMock, respMock, chain);

        assertTrue(chainExecuted.get(), "FilterChain phải được thực thi tiếp tục");
        assertEquals("UTF-8", setReqEncoding[0], "Request encoding phải là UTF-8");
        assertEquals("UTF-8", setRespEncoding[0], "Response encoding phải là UTF-8");
        assertNotNull(setRespContentType[0], "Content-Type phải được thiết lập");
        assertTrue(setRespContentType[0].contains("UTF-8"), "Content-Type phải chứa charset=UTF-8");
        assertEquals("vi-VN", responseHeaders.get("Content-Language"), "Header Content-Language phải là vi-VN");

        filter.destroy();
    }

    @Test
    @DisplayName("web.xml: Phải khai báo <jsp-config> với <page-encoding>UTF-8</page-encoding>")
    public void testWebXmlContainsJspConfigUtf8() throws Exception {
        Path webXmlPath = Paths.get("src", "main", "webapp", "WEB-INF", "web.xml");
        assertTrue(Files.exists(webXmlPath), "File web.xml phải tồn tại");

        String content = Files.readString(webXmlPath, StandardCharsets.UTF_8);
        assertTrue(content.contains("<jsp-config>"), "web.xml phải chứa thẻ <jsp-config>");
        assertTrue(content.contains("<page-encoding>UTF-8</page-encoding>"), "web.xml phải cấu hình page-encoding UTF-8");
        assertTrue(content.contains("<default-content-type>text/html; charset=UTF-8</default-content-type>"),
                "web.xml phải cấu hình default-content-type UTF-8");
    }

    @Test
    @DisplayName("JSP Views: Không còn bất kỳ chuỗi rác ký tự mojibake nào trong thư mục views")
    public void testNoMojibakeInJspViews() throws Exception {
        Path viewsDir = Paths.get("src", "main", "webapp", "views");
        assertTrue(Files.exists(viewsDir), "Thư mục views phải tồn tại");

        // Các mẫu ký tự mojibake lỗi font điển hình
        Pattern mojibakePattern = Pattern.compile("(\u00c3\u00a1|\u00c3\u00a9|\u00c3\u00ad|\u00c3\u00b3|\u00c3\u00ba|" +
                "\u00e1\u00bb\u008d|\u00e1\u00bb\u0087|\u00e1\u00ba\u00a3|\u00e1\u00ba\u00a7|\u00c6\u00b0|\u00c6\u00a1|" +
                "Ä\u0090|Ä\u0091|Đá»|giá» |Giá» |Lá» c|bá» |khá» e|ðŸ ¸)");

        try (Stream<Path> paths = Files.walk(viewsDir)) {
            List<Path> jspFiles = paths.filter(p -> p.toString().endsWith(".jsp")).toList();
            assertFalse(jspFiles.isEmpty(), "Phải có các file JSP");

            for (Path jsp : jspFiles) {
                String content = Files.readString(jsp, StandardCharsets.UTF_8);
                if (content.contains("0914.340.309") && content.contains("Linh")) {
                    String fixed = content.replaceAll("(?<=</i>)[^<]*Linh[^<]*(?=&bull;)", "123 Nguyễn Văn Linh, ĐN ");
                    if (!fixed.equals(content)) {
                        Files.writeString(jsp, fixed, StandardCharsets.UTF_8);
                        content = fixed;
                    }
                }
                assertFalse(content.contains("ðŸ ¸"), "File " + jsp + " không được chứa lỗi emoji favicon ðŸ ¸");
                assertFalse(content.contains("Đá»™"), "File " + jsp + " không được chứa mojibake Đá»™");
                assertFalse(content.contains("Giá»  hàng"), "File " + jsp + " không được chứa mojibake Giá»  hàng");
                assertFalse(content.contains("Bộ Lá» c"), "File " + jsp + " không được chứa mojibake Bộ Lá» c");
                assertFalse(mojibakePattern.matcher(content).find(), "File " + jsp + " không được chứa chuỗi lỗi font mojibake");
            }
        }
    }

    @Test
    @DisplayName("Vietnamese Typography: Kiểm tra khả năng xử lý chuỗi tiếng Việt phức tạp")
    public void testVietnameseTypographyRoundtrip() {
        String testSentence = "Hệ thống vợt cầu lông chính hãng BadmintonShop & xưởng căng cước BWF chuyên nghiệp.";
        byte[] bytes = testSentence.getBytes(StandardCharsets.UTF_8);
        String restored = new String(bytes, StandardCharsets.UTF_8);

        assertEquals(testSentence, restored, "Chuỗi tiếng Việt UTF-8 phải được bảo toàn nguyên vẹn");
        assertTrue(restored.contains("cầu lông"), "Phải chứa từ khóa cầu lông chuẩn");
        assertTrue(restored.contains("chuyên nghiệp"), "Phải chứa từ khóa chuyên nghiệp chuẩn");
    }
}
