package com.javaweb.test;

import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.ValidationUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Date;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm tra Đồng bộ Tự động Mã Số Thuế (MST) liên kết với CCCD theo Đề án 06")
public class CccdMstAutoLinkVerificationTest {

    @Test
    @DisplayName("1. Kiểm tra 12 chữ số CCCD hoàn toàn hợp lệ làm Mã Số Thuế cá nhân")
    public void testCccdAsTaxCodeValidation() {
        String cccd12 = "048099001234";
        assertTrue(ValidationUtils.isValidTaxCode(cccd12), "12 số CCCD phải được xem là MST cá nhân hợp lệ");
        
        String cccd12Another = "001095012345";
        assertTrue(ValidationUtils.isValidTaxCode(cccd12Another), "12 số CCCD Hà Nội/toàn quốc phải là MST hợp lệ");
        
        // Doanh nghiệp 10 số hoặc 14 số vẫn hợp lệ
        assertTrue(ValidationUtils.isValidTaxCode("0312345678"), "MST doanh nghiệp 10 số phải hợp lệ");
        assertTrue(ValidationUtils.isValidTaxCode("0312345678-001"), "MST chi nhánh 14 ký tự phải hợp lệ");
    }

    @Test
    @DisplayName("2. Kiểm tra UserDAO.register tự động gán MST bằng CCCD khi MST rỗng")
    public void testUserDaoRegisterAutoLinkMst() {
        NguoiDung user = new NguoiDung();
        user.setHoTen("Nguyễn Văn Công Dân");
        user.setEmail("congdan" + System.currentTimeMillis() + "@test.vn");
        user.setMatKhau("Pass1234@");
        user.setSoDienThoai("0987654321");
        user.setDiaChi("123 Phố Huế, Phường Phạm Đình Hổ, Hà Nội");
        user.setCccd("048099009876");
        user.setMaSoThue(null); // Không nhập MST
        user.setNgaySinh(Date.valueOf("2000-01-01"));

        UserDAO userDAO = new UserDAO();
        boolean registered = userDAO.register(user);

        // Kiểm tra sau khi gọi register: kết quả thành công và user entity tự động liên kết MST = CCCD
        assertTrue(registered, "Đăng ký tài khoản thành công vào CSDL với MST tự động đồng bộ theo CCCD");
        assertEquals("048099009876", user.getMaSoThue(), "MST phải tự động gắn kết với CCCD nếu để trống");
        NguoiDung registeredUser = userDAO.findByEmail(user.getEmail());
        if (registeredUser != null && registeredUser.getMaNguoiDung() > 2) {
            userDAO.deleteUser(registeredUser.getMaNguoiDung());
        }
    }

    @Test
    @DisplayName("3. Kiểm tra UserDAO.updateProfile tự động gán MST bằng CCCD khi MST rỗng")
    public void testUserDaoUpdateProfileAutoLinkMst() {
        NguoiDung user = new NguoiDung();
        user.setMaNguoiDung(9999);
        user.setHoTen("Trần Thị Test");
        user.setSoDienThoai("0912345678");
        user.setDiaChi("456 Lê Lợi, Quận 1, TP Hồ Chí Minh");
        user.setCccd("079098005432");
        user.setMaSoThue(""); // Để trống chuỗi rỗng

        UserDAO userDAO = new UserDAO();
        userDAO.updateProfile(user);

        assertEquals("079098005432", user.getMaSoThue(), "updateProfile phải đồng bộ MST theo CCCD khi MST rỗng");
    }

    @Test
    @DisplayName("4. Kiểm tra Register JSP v1 & v2 có đầy đủ input CCCD, MST, Badge và Script đồng bộ thời gian thực")
    public void testRegisterJspSyncElements() throws Exception {
        String v1 = Files.readString(Paths.get("src/main/webapp/views/client/register_v1.jsp"));
        assertTrue(v1.contains("id=\"cccdInput\""), "register_v1.jsp phải có input cccdInput");
        assertTrue(v1.contains("id=\"mstInput\""), "register_v1.jsp phải có input mstInput");
        assertTrue(v1.contains("id=\"mstLinkedBadge\""), "register_v1.jsp phải có badge mstLinkedBadge");
        assertTrue(v1.contains("id=\"btnSyncMstWithCccd\""), "register_v1.jsp phải có nút btnSyncMstWithCccd");
        assertTrue(v1.contains("cccdInput.addEventListener('input'"), "register_v1.jsp phải có JS lắng nghe input CCCD để tự động điền MST");

        String v2 = Files.readString(Paths.get("src/main/webapp/views/client/register_v2.jsp"));
        assertTrue(v2.contains("id=\"cccdInput\""), "register_v2.jsp phải có input cccdInput");
        assertTrue(v2.contains("id=\"mstInput\""), "register_v2.jsp phải có input mstInput");
        assertTrue(v2.contains("id=\"mstLinkedBadge\""), "register_v2.jsp phải có badge mstLinkedBadge");
        assertTrue(v2.contains("id=\"btnSyncMstWithCccd\""), "register_v2.jsp phải có nút btnSyncMstWithCccd");
        assertTrue(v2.contains("cccdInput.addEventListener('input'"), "register_v2.jsp phải có JS lắng nghe input CCCD để tự động điền MST");
    }

    @Test
    @DisplayName("5. Kiểm tra RegisterServlet và ProfileServlet có cơ chế tự động gán MST = CCCD")
    public void testServletsAutoLinkIntegrity() throws Exception {
        String regServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/RegisterServlet.java"));
        assertTrue(regServlet.contains("mst = cccd.trim();"), "RegisterServlet phải gán mst = cccd.trim() khi mst rỗng");

        String profileServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/ProfileServlet.java"));
        assertTrue(profileServlet.contains("maSoThue = cccd.trim();"), "ProfileServlet phải gán maSoThue = cccd.trim() khi maSoThue rỗng");
    }

    @Test
    @DisplayName("6. Kiểm tra AdminUserServlet và CheckoutServlet có cơ chế gán MST = CCCD")
    public void testAdminUserAndCheckoutAutoLink() throws Exception {
        String adminServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminUserServlet.java"));
        assertTrue(adminServlet.contains("maSoThue = cccd;"), "AdminUserServlet phải có logic gán maSoThue = cccd khi maSoThue để trống");

        String checkoutServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/CheckoutServlet.java"));
        assertTrue(checkoutServlet.contains("maSoThue = user.getCccd().trim();"), "CheckoutServlet phải gán maSoThue = user.getCccd() nếu hóa đơn chưa có MST");
    }
}
