package com.javaweb.test;

import com.javaweb.model.NguoiDung;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Date;
import java.util.Calendar;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm tra Nghiệp vụ Đủ 18 Tuổi, Toàn màn hình Fullscreen 2026 & CLI Sync Tool")
public class Age18PlusAndFullScreen2026VerificationTest {

    @Test
    @DisplayName("Kiểm tra công thức tính tuổi: Năm hiện tại - Năm sinh >= 18")
    public void testCustomerAgeCalculationAnd18PlusRule() {
        int currentYear = Calendar.getInstance().get(Calendar.YEAR);

        // Trường hợp 1: Sinh năm 2000 -> Tuổi = 26 -> Đủ 18+ (PASS)
        NguoiDung u1 = new NguoiDung();
        u1.setNgaySinh(Date.valueOf("2000-06-15"));
        assertEquals(currentYear - 2000, u1.getTuoi(), "Số tuổi tính toán cho người sinh năm 2000 phải chính xác");
        assertTrue(u1.isDu18Tuoi(), "Người sinh năm 2000 phải đủ 18 tuổi");

        // Trường hợp 2: Sinh năm 2008 -> Tuổi = 18 -> Đủ 18+ (PASS)
        NguoiDung u2 = new NguoiDung();
        u2.setNgaySinh(Date.valueOf("2008-01-01"));
        assertEquals(currentYear - 2008, u2.getTuoi());
        assertTrue(u2.isDu18Tuoi(), "Người sinh năm 2008 phải đủ 18 tuổi");

        // Trường hợp 3: Sinh năm 2009 -> Tuổi = 17 -> Chưa đủ 18 (FAIL / TỪ CHỐI)
        NguoiDung u3 = new NguoiDung();
        u3.setNgaySinh(Date.valueOf("2009-05-20"));
        assertEquals(currentYear - 2009, u3.getTuoi());
        assertFalse(u3.isDu18Tuoi(), "Người sinh năm 2009 chưa đủ 18 tuổi, phải bị từ chối");

        // Trường hợp 4: Sinh năm 2012 -> Tuổi = 14 -> Chưa đủ 18 (FAIL / TỪ CHỐI)
        NguoiDung u4 = new NguoiDung();
        u4.setNgaySinh(Date.valueOf("2012-10-10"));
        assertFalse(u4.isDu18Tuoi(), "Người sinh năm 2012 chưa đủ 18 tuổi");

        // Trường hợp 5: Chưa cập nhật ngày sinh -> getTuoi() == 0, isDu18Tuoi() == false
        NguoiDung u5 = new NguoiDung();
        u5.setNgaySinh(null);
        assertEquals(0, u5.getTuoi());
        assertFalse(u5.isDu18Tuoi());
    }

    @Test
    @DisplayName("Kiểm tra 100% Fullscreen và Thiết kế thể thao 2026 trên các trang thông tin")
    public void testFullScreenInfoPagesAesthetics() throws Exception {
        String baseDir = "src/main/webapp/views/client/info/";
        String[] pages = {
                "about_v1.jsp",
                "support_v1.jsp",
                "warranty_v1.jsp",
                "contact_v1.jsp",
                "news_v1.jsp",
                "terms_v1.jsp",
                "privacy_v1.jsp"
        };

        for (String page : pages) {
            File f = new File(baseDir + page);
            assertTrue(f.exists(), "Trang " + page + " phải tồn tại");
            String content = Files.readString(f.toPath());

            assertTrue(content.contains("container-fluid-px") || content.contains("container-fluid"),
                    "Trang " + page + " phải sử dụng container-fluid / container-fluid-px để phủ kín toàn màn hình 100%");
            assertTrue(content.contains("hero-fullscreen-sports"),
                    "Trang " + page + " phải có class hero-fullscreen-sports tràn màn hình đẳng cấp 2026");
        }
    }

    @Test
    @DisplayName("Kiểm tra tích hợp Ngày sinh & Xác thực tuổi trên Register và Profile")
    public void testRegistrationAndProfileAgeIntegration() throws Exception {
        String registerContent = Files.readString(Paths.get("src/main/webapp/views/client/register_v1.jsp"));
        assertTrue(registerContent.contains("name=\"dob\""), "register.jsp phải có trường ngày sinh name='dob'");
        assertTrue(registerContent.contains("calculateCustomerAge"), "register.jsp phải có hàm JavaScript tính tuổi tự động");
        assertTrue(registerContent.contains("validateRegisterAge"), "register.jsp phải có hàm kiểm tra đủ 18 tuổi trước khi submit");

        String profileContent = Files.readString(Paths.get("src/main/webapp/views/client/profile_v1.jsp"));
        assertTrue(profileContent.contains("name=\"dob\""), "profile.jsp phải có trường ngày sinh name='dob'");
        assertTrue(profileContent.contains("calculateProfileAge"), "profile.jsp phải có hàm JavaScript tính tuổi profile");
        assertTrue(profileContent.contains("validateProfileAge"), "profile.jsp phải có hàm validate tuổi 18+ khi cập nhật");
    }

    @Test
    @DisplayName("Kiểm tra ProgramMenu CLI có Menu 19 và quản lý Ngày sinh / Tuổi")
    public void testProgramMenuCLIEnhancements() throws Exception {
        String cliContent = Files.readString(Paths.get("src/main/java/com/javaweb/console/ProgramMenu.java"));
        assertTrue(cliContent.contains("19. Đồng bộ CSDL & Web"), "ProgramMenu phải hiển thị chức năng 19 trong menu chính");
        assertTrue(cliContent.contains("case 19 -> dongBoCSDLVaWebsite();"), "ProgramMenu phải có case 19 gọi dongBoCSDLVaWebsite()");
        assertTrue(cliContent.contains("dongBoCSDLVaWebsite()"), "ProgramMenu phải cài đặt phương thức dongBoCSDLVaWebsite()");
        assertTrue(cliContent.contains("isDu18Tuoi()"), "ProgramMenu phải kiểm tra quy định đủ 18 tuổi");
    }

    @Test
    @DisplayName("Kiểm tra tài liệu Đặc tả Yêu cầu Phần mềm FRS 2026")
    public void testFRSDocumentationExists() throws Exception {
        File frsFile = new File("docs/FRS_SPECIFICATION_2026.md");
        if (!frsFile.exists()) {
            frsFile = new File("src/docs/FRS_SPECIFICATION_2026.md");
        }
        assertTrue(frsFile.exists(), "Tài liệu FRS_SPECIFICATION_2026.md phải tồn tại trong src/docs/ hoặc docs/");
        String frsContent = Files.readString(frsFile.toPath());
        assertTrue(frsContent.contains("SEC-01"), "FRS phải có ma trận bảo mật CSRF");
        assertTrue(frsContent.contains("SEC-04"), "FRS phải có chuẩn băm mật khẩu PBKDF2 / SHA-256 + Salt");
        assertTrue(frsContent.contains("CUSTOMER AGE 18+ RULE"), "FRS phải có mục đặc tả quy định đủ 18 tuổi");
    }

    @Test
    @DisplayName("Kiểm tra 100% Toàn màn hình (Fullscreen) trên tất cả các trang Client và Layout")
    public void testAllPagesFullScreen100Percent() throws Exception {
        // 1. Kiểm tra Footer và Header
        String footerContent = Files.readString(Paths.get("src/main/webapp/views/layout/footer_v1.jsp"));
        assertTrue(footerContent.contains("container-fluid-px") && footerContent.contains("max-width: 100% !important;"),
                "footer.jsp phải sử dụng container-fluid-px và max-width: 100% !important để tràn 100% màn hình");

        String headerContent = Files.readString(Paths.get("src/main/webapp/views/layout/header_v1.jsp"));
        assertTrue(headerContent.contains("container-fluid-px"),
                "header.jsp phải sử dụng container-fluid-px để tràn 100% màn hình");

        // 2. Kiểm tra style.css chứa override 100% fullscreen
        String styleCss = Files.readString(Paths.get("src/main/webapp/assets/css/style.css"));
        assertTrue(styleCss.contains("max-width: 100% !important;"),
                "style.css phải chứa quy tắc 100% toàn màn hình cho container");

        // 3. Kiểm tra các trang client chính
        String[] clientPages = {
                "home_v1.jsp",
                "product_list_v1.jsp",
                "product_detail_v1.jsp",
                "cart_v1.jsp",
                "order_history_v1.jsp",
                "payment_history_v1.jsp",
                "wishlist_v1.jsp",
                "news_v1.jsp",
                "profile_v1.jsp",
                "debt_v1.jsp",
                "compare_v1.jsp"
        };
        for (String cp : clientPages) {
            File f = new File("src/main/webapp/views/client/" + cp);
            assertTrue(f.exists(), "Trang client " + cp + " phải tồn tại");
            String content = Files.readString(f.toPath());
            assertTrue(content.contains("container-fluid") || content.contains("container-fluid-px"),
                    "Trang client " + cp + " phải sử dụng container-fluid / container-fluid-px để đạt 100% toàn màn hình");
        }
    }
}
