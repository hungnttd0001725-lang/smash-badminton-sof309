package com.javaweb.selenium;

import org.junit.jupiter.params.provider.Arguments;

import java.util.stream.Stream;

/**
 * Lớp TestData chứa toàn bộ dữ liệu kiểm thử (Test Data) và cấu hình URL
 * được ánh xạ trực tiếp từ mã nguồn và CSDL của website Badminton Shop.
 *
 * Nguồn tham chiếu thực tế trong dự án:
 * - Context Path: /badmintonshop.vn (src/main/webapp/META-INF/context.xml)
 * - Servlet: LoginServlet (/login), LogoutServlet (/logout), ProfileServlet (/profile)
 * - Database: NGUOI_DUNG trong Database/database.sql
 */
public final class TestData {

    private TestData() {
        // Lớp tiện ích chỉ chứa hằng số và dữ liệu tĩnh
    }

    // ==================== CẤU HÌNH ĐƯỜNG DẪN HỆ THỐNG ====================
    // Cho phép ghi đè qua tham số Maven: mvn clean test -DbaseUrl=http://localhost:8080/badmintonshop.vn
    public static final String BASE_URL = System.getProperty("baseUrl", "http://localhost:8080/badmintonshop.vn");

    // Đường dẫn trang Đăng nhập (LoginServlet - @WebServlet("/login"))
    public static final String LOGIN_URL = BASE_URL + "/login";

    // Đường dẫn Đăng xuất (LogoutServlet - @WebServlet("/logout"))
    public static final String LOGOUT_URL = BASE_URL + "/logout";

    // Đường dẫn Trang chủ sau khi Khách hàng đăng nhập thành công
    public static final String HOME_URL = BASE_URL + "/home";

    // Đường dẫn Đăng ký và Quản lý Sản phẩm Admin (Y4 Selenium)
    public static final String REGISTER_URL = BASE_URL + "/register";
    public static final String ADMIN_PRODUCTS_URL = BASE_URL + "/admin/products";

    // Các trang Khu vực bảo mật (Secure Area) yêu cầu phải đăng nhập
    public static final String CUSTOMER_DASHBOARD_URL = BASE_URL + "/customer/dashboard";
    public static final String PROFILE_URL = BASE_URL + "/profile";
    public static final String ADMIN_DASHBOARD_URL = BASE_URL + "/admin/dashboard";

    // ==================== TIÊU ĐỀ TRANG MONG ĐỢI ====================
    // Tiêu đề trong login_v1.jsp: "Đăng Nhập Supreme Pro - Badminton Shop"
    // Tiêu đề trong login_v2.jsp: "Đăng Nhập Cyber V2 | Badminton Shop Pro Đà Nẵng"
    public static final String EXPECTED_LOGIN_TITLE_KEYWORD = "Đăng Nhập";
    public static final String EXPECTED_SITE_KEYWORD = "Badminton Shop";

    // ==================== TÀI KHOẢN HỢP LỆ (TRONG DATABASE.SQL) ====================
    // Tài khoản Khách hàng mẫu (Customer - Nguyễn Tiến Đạt)
    public static final String VALID_CUSTOMER_EMAIL = "datnguyen632009@gmail.com";
    public static final String VALID_CUSTOMER_PASSWORD = "Datnguyen2009@";
    public static final String VALID_CUSTOMER_USERNAME = "datnguyen632009";

    // Tài khoản Quản trị viên mẫu (Admin Master)
    public static final String VALID_ADMIN_EMAIL = "admin@badminton.com";
    public static final String VALID_ADMIN_PASSWORD = "admin123";

    // ==================== THÔNG BÁO LỖI TỪ LOGINSERVLET.JAVA ====================
    // LoginServlet dòng 297: Khi tài khoản không tồn tại hoặc sai mật khẩu
    public static final String ERR_WRONG_CREDENTIALS = "Tài khoản không tồn tại hoặc sai mật khẩu";

    // LoginServlet dòng 127: Khi chuỗi có '@' nhưng sai định dạng Email
    public static final String ERR_INVALID_EMAIL_FORMAT = "Định dạng Email không hợp lệ.";

    // LoginServlet dòng 139: Khi Username không khớp ^[a-zA-Z0-9_]{3,50}$
    public static final String ERR_INVALID_USERNAME_FORMAT = "Tên đăng nhập (Username) phải từ 3 đến 50 ký tự";

    // LoginServlet dòng 116: Khi bỏ trống Email hoặc Password gửi lên Server
    public static final String ERR_EMPTY_FIELDS_SERVER = "Vui lòng nhập đầy đủ thông tin đăng nhập.";

    // ==================== DỮ LIỆU CHO @PARAMETERIZEDTEST ====================

    /**
     * Cung cấp các trường hợp Username/Email không hợp lệ để chạy @ParameterizedTest.
     * Gồm: Email sai cú pháp, Username chứa ký tự đặc biệt, Username quá ngắn, Email không tồn tại.
     */
    public static Stream<Arguments> invalidUsernameProvider() {
        return Stream.of(
                Arguments.of("khong_hop_le@", "Datnguyen2009@", ERR_INVALID_EMAIL_FORMAT),
                Arguments.of("user!$%^&*", "Datnguyen2009@", ERR_INVALID_USERNAME_FORMAT),
                Arguments.of("ab", "Datnguyen2009@", ERR_INVALID_USERNAME_FORMAT),
                Arguments.of("khongtontai_999@badminton.vn", "Datnguyen2009@", ERR_WRONG_CREDENTIALS)
        );
    }

    /**
     * Cung cấp các mật khẩu sai để kiểm thử đăng nhập thất bại với @ParameterizedTest.
     * Lưu ý: Sử dụng tối đa 2-3 bộ để tránh kích hoạt cơ chế khóa Brute-force (5 lần sai) của LoginSecurityManager.
     */
    public static Stream<String> invalidPasswordProvider() {
        return Stream.of(
                "SaiMatKhau123",
                "WrongPass@2026"
        );
    }
}
