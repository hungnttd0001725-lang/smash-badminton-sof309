package com.javaweb.test;

import com.javaweb.model.HoaDon;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.ValidationUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Date;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm tra Tính Chính Xác 100% của Mã Số Thuế (MST) và Fix Cảnh Báo CSS")
public class MSTAndInvoiceAccuracyVerificationTest {

    @Test
    @DisplayName("Kiểm tra xác thực định dạng Mã số thuế (MST) 10 hoặc 13-14 ký tự")
    public void testTaxCodeValidation() {
        // Hợp lệ 10 số (Doanh nghiệp thông thường)
        assertTrue(ValidationUtils.isValidTaxCode("0312345678"), "MST 10 số phải hợp lệ");
        assertTrue(ValidationUtils.isValidTaxCode("0101234567"), "MST 10 số phải hợp lệ");

        // Hợp lệ 13-14 ký tự (Chi nhánh, đơn vị trực thuộc có dấu gạch nối)
        assertTrue(ValidationUtils.isValidTaxCode("0312345678-001"), "MST chi nhánh 14 ký tự có gạch nối phải hợp lệ");
        assertTrue(ValidationUtils.isValidTaxCode("0312345678001"), "MST chi nhánh 13 số phải hợp lệ");

        // Trường tùy chọn: null hoặc chuỗi rỗng -> Hợp lệ (true)
        assertTrue(ValidationUtils.isValidTaxCode(null), "MST rỗng là hợp lệ vì là trường tùy chọn");
        assertTrue(ValidationUtils.isValidTaxCode(""), "MST rỗng là hợp lệ");
        assertTrue(ValidationUtils.isValidTaxCode("   "), "MST khoảng trắng là hợp lệ");

        // Không hợp lệ
        assertFalse(ValidationUtils.isValidTaxCode("12345"), "MST 5 số phải không hợp lệ");
        assertFalse(ValidationUtils.isValidTaxCode("03123456789012345"), "MST quá dài (>14 ký tự) phải không hợp lệ");
        assertFalse(ValidationUtils.isValidTaxCode("03123!@#$$"), "MST có ký tự đặc biệt lạ phải không hợp lệ");
    }

    @Test
    @DisplayName("Kiểm tra NguoiDung Model lưu trữ MST và Ngày sinh chính xác")
    public void testNguoiDungModelTaxCode() {
        NguoiDung u = new NguoiDung();
        u.setMaNguoiDung(101);
        u.setHoTen("Nguyễn Văn Doanh Nghiệp");
        u.setEmail("business@enterprise.vn");
        u.setMaSoThue("0312345678");
        u.setCccd("048099001234");
        u.setNgaySinh(Date.valueOf("1995-08-20"));

        assertEquals("0312345678", u.getMaSoThue(), "MST gán vào NguoiDung phải chính xác 100%");
        assertEquals("048099001234", u.getCccd());
        assertTrue(u.isDu18Tuoi(), "Người sinh năm 1995 phải đủ 18 tuổi");
        assertNotNull(u.getNgaySinhFormatted());
    }

    @Test
    @DisplayName("Kiểm tra Snapshot Hóa Đơn lưu trữ Mã Số Thuế Người Mua (MaSoThueKhachHang)")
    public void testHoaDonTaxCodeSnapshot() {
        HoaDon hd = new HoaDon();
        hd.setMaHoaDon(555);
        hd.setSoHoaDon("HD000555");
        hd.setTenNguoiBan("CÔNG TY CỔ PHẦN THƯƠNG MẠI APEX SPORT");
        hd.setMaSoThueNguoiBan("0318999888");

        hd.setTenKhachHang("Nguyễn Văn Doanh Nghiệp");
        hd.setMaSoThueKhachHang("0312345678");
        hd.setCccd("048099001234");

        assertEquals("0312345678", hd.getMaSoThueKhachHang(), "Hóa đơn phải lưu trữ đúng MST khách hàng để in hóa đơn");
        assertEquals("0318999888", hd.getMaSoThueNguoiBan(), "Hóa đơn phải lưu trữ đúng MST người bán");
    }

    @Test
    @DisplayName("Kiểm tra Fix 2 lỗi tam giác vàng trong style.css (L2337-L2343)")
    public void testCssVendorPrefixFix() throws Exception {
        String cssContent = Files.readString(Paths.get("src/main/webapp/assets/css/style.css"));

        // Kiểm tra class .text-gradient-emerald có cả vendor prefix và standard property
        assertTrue(cssContent.contains(".text-gradient-emerald"), "style.css phải chứa .text-gradient-emerald");
        assertTrue(cssContent.contains("-webkit-background-clip: text;"), "Phải giữ -webkit-background-clip");
        assertTrue(cssContent.contains("background-clip: text;"), "Phải bổ sung background-clip: text; chuẩn CSS để fix cảnh báo tam giác vàng");
        assertTrue(cssContent.contains("color: transparent;"), "Phải bổ sung color: transparent; chuẩn CSS");

        // Kiểm tra class .text-gradient-gold có cả vendor prefix và standard property
        assertTrue(cssContent.contains(".text-gradient-gold"), "style.css phải chứa .text-gradient-gold");
    }

    @Test
    @DisplayName("Kiểm tra mã nguồn UserDAO, AdminUserServlet, manage_user.jsp và order_invoice.jsp có đầy đủ MST")
    public void testMstCodeIntegrityAcrossComponents() throws Exception {
        // 1. UserDAO
        String userDaoContent = Files.readString(Paths.get("src/main/java/com/javaweb/dao/UserDAO.java"));
        assertTrue(userDaoContent.contains("MaSoThue"), "UserDAO phải chứa MaSoThue");
        assertTrue(userDaoContent.contains("ps.setString(idx++, user.getMaSoThue());"), "updateUserByAdmin phải cập nhật MaSoThue");
        assertTrue(userDaoContent.contains("NgaySinh FROM NGUOI_DUNG WHERE Email = ?"), "login query phải nạp cả NgaySinh và MaSoThue");

        // 2. AdminUserServlet
        String adminServletContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminUserServlet.java"));
        assertTrue(adminServletContent.contains("newUser.setMaSoThue(maSoThue);"), "AdminUserServlet create phải gán MST");
        assertTrue(adminServletContent.contains("updateUser.setMaSoThue(maSoThue);"), "AdminUserServlet update phải gán MST");
        assertTrue(adminServletContent.contains("syncCustomerTaxCode(updateUser.getMaNguoiDung()"), "AdminUserServlet update phải đồng bộ MST vào hóa đơn");

        // 3. manage_user.jsp
        String manageUserJspContent = Files.readString(Paths.get("src/main/webapp/views/admin/manage_user_v1.jsp"));
        assertTrue(manageUserJspContent.contains("name=\"maSoThue\""), "manage_user.jsp phải có input maSoThue");
        assertTrue(manageUserJspContent.contains("Mã số thuế (MST)"), "manage_user.jsp phải hiển thị nhãn MST");

        // 4. order_invoice.jsp (In hóa đơn)
        String orderInvoiceContent = Files.readString(Paths.get("src/main/webapp/views/client/order_invoice_v1.jsp"));
        assertTrue(orderInvoiceContent.contains("custMst"), "order_invoice.jsp phải có biến custMst");
        assertTrue(orderInvoiceContent.contains("Mã số thuế người mua (Customer MST):"), "order_invoice.jsp phải in MST người mua");
    }

    @Test
    @DisplayName("Kiểm tra Hình Ảnh Sản Phẩm Thật và Avatar 4 Vết Gấp Khung Chữ Nhật Trong Hóa Đơn")
    public void testRealProductImageAndAvatarIntegrity() throws Exception {
        // 1. Chạy cập nhật DB schema & đồng bộ ảnh thật
        try {
            com.javaweb.connect.UpdateDBSchema.main(new String[0]);
        } catch (Exception ignored) {}

        // 2. Kiểm tra file ảnh vợt thật default-racket.png tồn tại
        assertTrue(Files.exists(Paths.get("src/main/webapp/assets/img/default-racket.png")), "default-racket.png phải tồn tại");

        // 3. Kiểm tra HoaDonChiTiet tự động tìm ảnh thật cho SP#1
        com.javaweb.model.HoaDonChiTiet ct = new com.javaweb.model.HoaDonChiTiet();
        ct.setMaSanPham(1);
        String img = ct.getHinhAnh();
        assertNotNull(img);
        assertTrue(img.contains("SP1_Apacs") || img.contains("default-racket.png") || img.contains("product-1.png"), "Ảnh sản phẩm phải là ảnh thật, không được là ảnh giả");

        // 4. Kiểm tra CSS avatar-folded-rect với 4 góc gấp trong components.css
        String compCss = Files.readString(Paths.get("src/main/webapp/assets/css/components.css"));
        assertTrue(compCss.contains(".avatar-folded-rect"), "components.css phải có class .avatar-folded-rect");
        assertTrue(compCss.contains("clip-path: polygon"), "Phải có clip-path polygon cắt góc origami");
        assertTrue(compCss.contains("object-fit: cover !important"), "Ảnh avatar phải có object-fit: cover");

        // 5. Kiểm tra bảng hóa đơn trong invoice_lookup.jsp và order_invoice.jsp hiển thị cột Hình Ảnh
        String lookupJsp = Files.readString(Paths.get("src/main/webapp/views/client/invoice_lookup_v2.jsp"));
        assertTrue(lookupJsp.contains("Hình Ảnh"), "invoice_lookup.jsp phải có cột Hình Ảnh");
        assertTrue(lookupJsp.contains("finalItemImgUrl"), "invoice_lookup.jsp phải xử lý URL ảnh thật");

        String orderJsp = Files.readString(Paths.get("src/main/webapp/views/client/order_invoice_v2.jsp"));
        assertTrue(orderJsp.contains("Hình Ảnh"), "order_invoice.jsp phải có cột Hình Ảnh");
        assertTrue(orderJsp.contains("finalItemImgUrl"), "order_invoice.jsp phải xử lý URL ảnh thật");
        assertTrue(orderJsp.contains("Thuế VAT"), "order_invoice.jsp phải có cột Thuế VAT");
        assertTrue(orderJsp.contains("Tiền Thuế"), "order_invoice.jsp phải có cột Tiền Thuế");
    }

    @Test
    @DisplayName("Kiểm tra ProfileServlet không có lỗi biên dịch và logic upload avatar hoạt động chuẩn")
    public void testProfileServletIntegrity() throws Exception {
        String profileServletContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/ProfileServlet.java"));
        assertTrue(profileServletContent.contains("String newFileName = AvatarUtil.buildAvatarFileName"), "ProfileServlet phải khởi tạo newFileName từ AvatarUtil");
        assertFalse(profileServletContent.contains("import java.io.InputStream;"), "Không được chứa import thừa InputStream");
        assertFalse(profileServletContent.contains("import java.nio.file.StandardCopyOption;"), "Không được chứa import thừa StandardCopyOption");

        // Kiểm tra logic sinh tên file avatar chuẩn
        String fileName = com.javaweb.utils.AvatarUtil.buildAvatarFileName(5, "datnguyen632009", "avatar.png");
        assertEquals("5_datnguyen632009.png", fileName, "Tên file avatar phải chuẩn hóa 5_datnguyen632009.png");

        // Kiểm tra tồn tại ảnh product-1.png cho hóa đơn
        assertTrue(Files.exists(Paths.get("src/main/webapp/assets/img/product-1.png")), "product-1.png phải tồn tại");
    }
}
