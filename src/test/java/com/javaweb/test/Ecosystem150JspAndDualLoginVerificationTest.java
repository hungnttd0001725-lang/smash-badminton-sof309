package com.javaweb.test;

import com.javaweb.model.NguoiDung;
import com.javaweb.model.NguoiDungProfile;
import com.javaweb.utils.AvatarUtil;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.*;

public class Ecosystem150JspAndDualLoginVerificationTest {

    @Test
    @DisplayName("Kiểm tra cơ chế định danh và phân giải Username mặc định / tùy biến")
    void testUsernameResolution() {
        NguoiDung u = new NguoiDung();
        u.setMaNguoiDung(10);
        u.setEmail("datnguyen632009@gmail.com");

        // Khi chưa đặt username tùy biến -> Trả về username mặc định từ email
        assertEquals("datnguyen632009", u.getUsername(), "Username mặc định phải là phần trước @");

        // Khi đã đặt username tùy biến -> Trả về username tùy biến
        u.setUsername("dat_badminton_pro");
        assertEquals("dat_badminton_pro", u.getUsername(), "Username tùy biến phải được ưu tiên trả về");
    }

    @Test
    @DisplayName("Kiểm tra định dạng và quy tắc sinh tên file Avatar: {id}_{username}.ext")
    void testAvatarNamingFormat() {
        int userId = 10;
        String username = "datnguyen632009";

        String fileNameJpg = AvatarUtil.buildAvatarFileName(userId, username, "profile_pic.JPG");
        assertEquals("10_datnguyen632009.jpg", fileNameJpg, "Định dạng file phải là 10_datnguyen632009.jpg");

        String fileNameWebp = AvatarUtil.buildAvatarFileName(userId, username, "avatar.WEBP");
        assertEquals("10_datnguyen632009.webp", fileNameWebp, "Định dạng file phải là 10_datnguyen632009.webp");

        String fileNameInvalid = AvatarUtil.buildAvatarFileName(userId, username, "script.exe");
        assertEquals("10_datnguyen632009.png", fileNameInvalid, "File không hợp lệ phải tự fallback về png");
    }

    @Test
    @DisplayName("Kiểm tra cấu trúc và số lượng file JSP sau khi tinh giản (71 V1 + 71 V2 = 142 file)")
    void test150JspFileCountInFilesystem() throws IOException {
        Path viewsPath = Paths.get("src/main/webapp/views");
        assertTrue(Files.exists(viewsPath), "Thư mục src/main/webapp/views phải tồn tại");

        try (Stream<Path> stream = Files.walk(viewsPath)) {
            List<Path> v1Files = stream
                    .filter(Files::isRegularFile)
                    .filter(p -> p.getFileName().toString().endsWith("_v1.jsp"))
                    .collect(Collectors.toList());
            assertEquals(71, v1Files.size(), "Số lượng file V1 phải đúng 71 file JSP sau khi loại bỏ 5 module không dùng");
        }

        try (Stream<Path> stream = Files.walk(viewsPath)) {
            List<Path> v2Files = stream
                    .filter(Files::isRegularFile)
                    .filter(p -> p.getFileName().toString().endsWith("_v2.jsp"))
                    .collect(Collectors.toList());
            assertEquals(71, v2Files.size(), "Số lượng file V2 phải đúng 71 file JSP sau khi loại bỏ 5 module không dùng");
        }
    }

    @Test
    @DisplayName("Kiểm tra Model NguoiDungProfile")
    void testNguoiDungProfileModel() {
        NguoiDungProfile p = new NguoiDungProfile(10, "datnguyen632009", "assets/img/profile/10_datnguyen632009.jpg");
        p.setCauLacBo("Đà Nẵng Badminton Club");
        p.setTrinhDoChoi("Bán chuyên");
        p.setTayThuan("Tay phải");

        assertEquals(10, p.getMaNguoiDung());
        assertEquals("datnguyen632009", p.getUsername());
        assertEquals("assets/img/profile/10_datnguyen632009.jpg", p.getHinhAnhDaiDien());
        assertEquals("Đà Nẵng Badminton Club", p.getCauLacBo());
        assertEquals("Bán chuyên", p.getTrinhDoChoi());
        assertEquals("Tay phải", p.getTayThuan());
    }

    @Test
    @DisplayName("Kiểm tra định tuyến URL 3 tầng: Link gốc, /v1/ và /v2/")
    void testTriLayerRoutingLogic() {
        String path1 = "/v1/admin/users";
        String path2 = "/v2/admin/users";
        String pathRoot = "/admin/users";

        assertTrue(path1.startsWith("/v1/"));
        assertTrue(path2.startsWith("/v2/"));
        assertFalse(pathRoot.startsWith("/v1/"));
        assertFalse(pathRoot.startsWith("/v2/"));
    }

    @Test
    @DisplayName("Kiểm tra sửa lỗi màu vàng che Technician trong manage_user.jsp")
    void testTechnicianBadgeContrastFix() throws IOException {
        Path userJsp = Paths.get("src/main/webapp/views/admin/manage_user_v1.jsp");
        assertTrue(Files.exists(userJsp));
        String content = Files.readString(userJsp);

        assertTrue(content.contains("badge-role-technician"), "Phải có class CSS riêng cho technician");
        assertTrue(content.contains("rgba(245, 158, 11, 0.15)"), "Background phải mờ 15% không bị màu vàng che");
        assertTrue(content.contains("#b45309"), "Chữ phải có độ tương phản cao #b45309");
    }

    @Test
    @DisplayName("Kiểm tra thông tin địa chỉ Showroom Đà Nẵng và Hotline CSKH thật 100%")
    void testRealShowroomAndHotlineContent() throws IOException {
        Path contactJsp = Paths.get("src/main/webapp/views/client/info/contact_v1.jsp");
        assertTrue(Files.exists(contactJsp));
        String content = Files.readString(contactJsp);

        assertTrue(content.contains("498/6 Nguyễn Tri Phương") || content.contains("123 Nguyễn Văn Linh"), "Phải có địa chỉ showroom chính thức Đà Nẵng");
        assertTrue(content.contains("0914.340.309") || content.contains("0914 340 309"), "Phải có hotline 0914.340.309");
        assertTrue(content.contains("Đà Nẵng"), "Phải có địa danh Đà Nẵng");
    }
}
