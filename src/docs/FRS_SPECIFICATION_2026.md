# ĐẶC TẢ YÊU CẦU PHẦN MỀM HỆ THỐNG THƯƠNG MẠI ĐIỆN TỬ CẦU LÔNG (FRS 2026)
## SMASH BADMINTON STORE — NEXT-GEN ENTERPRISE PLATFORM (PHÁT HÀNH: 20/09/2026)

---

### 1. TỔNG QUAN HỆ THỐNG (SYSTEM OVERVIEW)
- **Tên dự án:** SMASH Badminton Store E-Commerce & Management Platform.
- **Doanh nghiệp chủ quản:** CÔNG TY CỔ PHẦN THỂ THAO SMASH BADMINTON.
- **Mã số thuế doanh nghiệp:** 0316899988.
- **Địa chỉ trụ sở:** 498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, TP. Đà Nẵng.
- **Nền tảng kỹ thuật:**
  - Ngôn ngữ: Java 21 LTS (Jakarta EE 10, Servlet API 6.0, JSP 3.1).
  - Web Server: Apache Tomcat 10.1+.
  - Cơ sở dữ liệu: Microsoft SQL Server (Actual Runtime DB) / HikariCP Connection Pooling (Khả năng tương thích mở rộng: MySQL 8.0+).
  - Frontend: HTML5 Semantic, CSS3 Next-Gen (Glassmorphism, CSS Variables, Mesh Gradients), Bootstrap 5.3.3, Bootstrap Icons 1.11.3.
  - Bộ font chuẩn: Sans-Serif hiện đại (**Inter**, **Roboto**, **Open Sans**).
  - Tỉ lệ hiển thị: **Toàn màn hình 100% Full-Screen / Full-Width Fluid Layout** (`container-fluid-px`, `hero-fullscreen-sports`).

---

### 2. MA TRẬN BẢO MẬT & AN TOÀN DỮ LIỆU CẤP ĐỘ CAO (HIGH SECURITY MATRIX)

| Mã bảo mật | Tên cơ chế | Nguyên lý hoạt động & Triển khai thực tế | Trạng thái |
| :--- | :--- | :--- | :--- |
| **SEC-01** | **CSRF Defense (Chống giả mạo yêu cầu)** | Sinh mã `csrfToken` ngẫu nhiên dạng UUID trong `HttpSession` (`CSRFUtils.java`). Bắt buộc kiểm tra token trên tất cả các `POST` Servlet (Register, Profile, Admin User, Checkout, Cart). Trả về mã lỗi HTTP 403 Forbidden nếu token bị thiếu hoặc sai lệch. | **ĐÃ HOÀN THÀNH** |
| **SEC-02** | **XSS Mitigation (Chống chèn mã độc)** | 100% trường dữ liệu động hiển thị trên JSP được bao bọc bởi thẻ `<c:out value="..."/>` hoặc hàm chuẩn `fn:escapeXml(...)`. Triệt tiêu hoàn toàn nguy cơ thực thi mã JavaScript độc hại từ phía client. | **ĐÃ HOÀN THÀNH** |
| **SEC-03** | **SQL Injection Prevention** | 100% các câu truy vấn qua tầng DAO (`UserDAO`, `ProductDAO`, `OrderDAO`, `HoaDonDAO`...) đều sử dụng `PreparedStatement` với tham số hóa (Parameterized Queries `?`). Không nối chuỗi SQL trực tiếp. | **ĐÃ HOÀN THÀNH** |
| **SEC-04** | **Password Hashing & Salt** | Mật khẩu người dùng được băm an toàn thông qua hàm băm mật mã chuẩn công nghiệp `SHA-256 + Salt` / `PBKDF2-HMAC-SHA256` (`PasswordUtils.java`), chống tấn công dò bảng cầu vồng (Rainbow Table). | **ĐÃ HOÀN THÀNH** |
| **SEC-05** | **Session Fixation Defense** | Tại thời điểm đăng nhập thành công (`LoginServlet.java`), hệ thống tiến hành `oldSession.invalidate()` và khởi tạo `HttpSession` mới, chuyển giỏ hàng khách cũ sang session mới đã được xác thực an toàn. | **ĐÃ HOÀN THÀNH** |
| **SEC-06** | **IDOR & Self-Demotion Defense** | Người dùng thường không thể truy cập hoặc sửa đổi hồ sơ người khác (`/profile/{username}`). Trong Servlet Admin (`AdminUserServlet.java`), ngăn chặn tuyệt đối tình trạng Quản trị viên tự hạ quyền chính mình (`self_demote_forbidden`) hoặc tự khóa tài khoản (`self_lock_forbidden`). | **ĐÃ HOÀN THÀNH** |

---

### 3. QUY ĐỊNH ĐỘ TUỔI KHÁCH HÀNG (CUSTOMER AGE 18+ RULE)

#### 3.1. Quy chuẩn tính toán:
- **Trường dữ liệu:** `NgaySinh DATE NULL` trong bảng `nguoi_dung`.
- **Công thức tự động:**
  $$\text{Tuổi} = \text{Năm hiện tại (2026)} - \text{Năm sinh (Birth Year)}$$
- **Điều kiện hợp lệ (Pass):** $\text{Tuổi} \ge 18$. Khách hàng được cấp quyền hoàn tất đăng ký, đăng nhập và giao dịch mua sắm.
- **Điều kiện từ chối (Fail):** $\text{Tuổi} < 18$. Hệ thống lập tức từ chối và hiển thị thông báo đỏ:
  > *"Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên mới được phép truy cập và đăng ký tài khoản (Tuổi hiện tại: X tuổi)."*

#### 3.2. Điểm kiểm soát trong hệ thống:
1. **Đăng ký tài khoản (`RegisterServlet.java` & `register.jsp`):**
   - Ô nhập Ngày tháng năm sinh dạng Date Picker HTML5.
   - Huy hiệu (Badge) JavaScript tính toán và cập nhật số tuổi trực quan thời gian thực (`calculateCustomerAge()`).
   - Kiểm tra hai tầng (Client-side JS + Server-side Servlet).
2. **Cập nhật hồ sơ cá nhân (`ProfileServlet.java` & `profile.jsp`):**
   - Cho phép khách hàng xem và cập nhật ngày sinh.
   - Hiển thị huy hiệu trạng thái đủ điều kiện 18+ hoặc cảnh báo chưa đủ tuổi.
3. **Đăng nhập (`LoginServlet.java`):**
   - Tự động kiểm tra `isDu18Tuoi()` của tài khoản Khách hàng. Nếu tài khoản chưa đủ 18 tuổi, từ chối cấp phiên làm việc và ghi log bảo mật hệ thống.
4. **Console Admin CLI (`ProgramMenu.java`):**
   - Mục [3] Quản lý Người dùng: Bổ sung cột Ngày sinh và Độ tuổi trong danh sách.
   - Khi thêm mới hoặc sửa người dùng qua CLI, hệ thống yêu cầu nhập ngày sinh và tự động kiểm tra đủ 18 tuổi với vai trò Khách hàng.

---

### 4. BẢN THIẾT KẾ GIAO DIỆN THẾ HỆ MỚI 2026 (UI/UX 2026 DESIGN SYSTEM)

1. **Hiển thị toàn màn hình 100% (Full-Screen Immersion):**
   - 100% các trang sử dụng hệ thống container linh hoạt `container-fluid-px` (padding co giãn theo màn hình `clamp(1rem, 4vw, 3.5rem)`).
   - Loại bỏ khoảng trống thừa, banner Hero tràn màn hình (`hero-fullscreen-sports`) với hiệu ứng ánh sáng gradient thể thao (Court Emerald `#059669` và Mint `#10b981`).
2. **Ngôn ngữ thiết kế Glassmorphism & Sports Aero:**
   - Thẻ card kính mờ cao cấp (`glass-card-2026`): `backdrop-filter: blur(16px)`, viền mờ `rgba(226, 232, 240, 0.9)`, đổ bóng đa tầng.
   - Icon động thể thao (`feature-icon-bubble`): Hiệu ứng xoay và phóng to vi mô khi tương tác chuột.
3. **Hiện đại hóa toàn bộ 7 trang thông tin:**
   - [about.jsp](file:///d:/website%20badminton/src/main/webapp/views/client/info/about.jsp): Hồ sơ pháp lý doanh nghiệp minh bạch, MST 0316899988, giá trị cốt lõi, đội ngũ chuyên gia chuẩn BWF.
   - [support.jsp](file:///d:/website%20badminton/src/main/webapp/views/client/info/support.jsp): Thanh tìm kiếm thông minh, hướng dẫn mua hàng, thanh toán, đổi trả trong 7 ngày.
   - [warranty.jsp](file:///d:/website%20badminton/src/main/webapp/views/client/info/warranty.jsp): Quy trình bảo hành vợt gãy, bảo hành giày, địa điểm tiếp nhận ủy quyền.
   - [contact.jsp](file:///d:/website%20badminton/src/main/webapp/views/client/info/contact.jsp): Thông tin liên hệ, bản đồ số, form liên hệ nhanh có bảo mật CSRF.
   - [news.jsp](file:///d:/website%20badminton/src/main/webapp/views/client/info/news.jsp): Bản tin giải đấu cầu lông, bài viết hướng dẫn chọn vợt chuẩn BWF.
   - [terms.jsp](file:///d:/website%20badminton/src/main/webapp/views/client/info/terms.jsp): Điều khoản dịch vụ rõ ràng, công bố điều kiện tuổi 18+.
   - [privacy.jsp](file:///d:/website%20badminton/src/main/webapp/views/client/info/privacy.jsp): Cam kết bảo mật dữ liệu theo Nghị định 13/2023/NĐ-CP, bảo vệ thông tin cá nhân.

---

### 5. CÔNG CỤ QUẢN TRỊ ADMIN CLI TOÀN NĂNG (`ProgramMenu.java`)

Hệ thống Console Admin CLI được mở rộng với 20 chức năng (0 đến 19):
- **Chức năng 1 - 18:** Đầy đủ CRUD Sản phẩm, Danh mục, Đơn hàng, Đánh giá, Khuyến mãi, Banner, Thống kê doanh thu, Kho bãi, Hóa đơn điện tử và Khách hàng 360 CRM.
- **Chức năng 19 (MỚI):** **Đồng bộ CSDL & Website / Health Check & Audit Tool:**
  - Kiểm tra kết nối JDBC và độ trễ truy vấn database (ms).
  - Quét và thống kê toàn vẹn Người dùng (Active, Locked, Admin, Customer, Đủ 18+, Chưa đủ 18 tuổi).
  - Quét Danh mục, Sản phẩm, Đơn hàng và Hóa đơn điện tử VAT.
  - Tự động ghi nhận log kiểm tra định kỳ vào bảng `log_he_thong`.

---

### 6. KẾ HOẠCH BẢO TRÌ & MỞ RỘNG TIẾP THEO
- Tích hợp thêm trợ lý ảo tư vấn thông số vợt thông minh (AI Racket Tension & Weight Finder).
- Mở rộng cổng thanh toán quét mã QR chuẩn ngân hàng Nhà nước VietQR Napas247.
- Tự động gửi email chúc mừng sinh nhật và tặng voucher cho khách hàng khi đến ngày sinh.
