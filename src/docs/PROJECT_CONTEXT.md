# TÀI LIỆU KIẾN TRÚC VÀ NGHIỆP VỤ HỆ THỐNG (PROJECT CONTEXT)
**Dự Án:** SMASH Badminton Shop — Hệ Thống Bán Lẻ & Dịch Vụ Cầu Lông Cao Cấp Enterprise  
**Tech Stack:** Java 21, Jakarta EE 10 (Servlet 6.0, JSP 3.1, JSTL 3.0), Microsoft SQL Server, HikariCP 5.1.0, Apache Tomcat 10.1+, Vanilla CSS & Modern JS, OpenXML (.DOCX).

---

## 1. TỔNG QUAN KIẾN TRÚC HỆ THỐNG (SYSTEM ARCHITECTURE)

Dự án áp dụng mô hình kiến trúc phân tầng sạch chuẩn doanh nghiệp (**Layered Clean Architecture**):

```mermaid
graph TD
    A["Trình Duyệt (Browser / Client)"] -->|"HTTP GET / POST / AJAX"| B["Tầng Filter (Security & Routing)"]
    B -->|"EncodingFilter, SecurityFilter, RateLimitFilter, XSSFilter, CSRFFilter, AuthFilter, VersionRoutingFilter"| C["Tầng Controller / Servlet"]
    C -->|"Gọi nghiệp vụ (Business Rules)"| D["Tầng Service"]
    D -->|"Truy vấn CSDL & Transaction"| E["Tầng Data Access Object (DAO)"]
    E -->|"HikariCP Pool / SQL Server JDBC"| F[("Hệ Quản Trị CSDL: Microsoft SQL Server")]
    F -->|"ResultSet / Generated Keys"| E
    E -->|"Model / DTO"| D
    D -->|"Kết quả nghiệp vụ"| C
    C -->|"Forward (ViewResolver) / JSON / Redirect"| G["Tầng View (JSP / JSTL / EL / Modern CSS / JS)"]
    G -->|"Rendered HTML/CSS/JS/DOCX"| A
```

### Các Tầng Chức Năng Cốt Lõi:
1. **Presentation Layer (Web / View):**
   - Hơn 140 file JSP tổ chức theo kiến trúc giao diện đa tầng (**Tri-Layer Multi-Version UI**): Bản gốc (`*.jsp`), Bản cổ điển V1 (`*_v1.jsp`), Bản Cyber Modern V2 (`*_v2.jsp`), và SPA React Admin Dashboard (`dashboard_v2_react.jsp`).
   - Phân giải tự động thông qua [ViewResolver](file:///d:/website%20badminton/src/main/java/com/javaweb/utils/ViewResolver.java) dựa trên Session/Cookie `SITE_VERSION`.
2. **Filter & Interceptor Layer:**
   - 9 Web Filters xử lý chuỗi: UTF-8 encoding (`EncodingFilter`), HTTP Security Headers (`SecurityFilter`), Tracing request ID (`RequestTracingFilter`), In-memory Rate Limiting Token Bucket (`RateLimitFilter`), Chống XSS Input Sanitization (`XSSFilter`), Chống CSRF (`CSRFFilter`), Phân quyền RBAC Admin/Staff/Warehouse/Technician (`AuthFilter`), Điều phối URL 3 tầng (`VersionRoutingFilter`).
3. **Controller Layer (Servlets):**
   - 43 Servlets điều phối xử lý theo REST/MVC pattern, nhận request, kiểm tra validation server-side, điều hướng và phản hồi.
4. **Service Layer (Nghiệp vụ chuyên sâu):**
   - 9 Services: [UserService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/UserService.java), [ProductService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/ProductService.java), [OrderService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/OrderService.java), [LoyaltyService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/LoyaltyService.java), [PasswordResetService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/PasswordResetService.java), [ProductImageSyncService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/ProductImageSyncService.java), [ProvinceService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/ProvinceService.java), [DocxInvoiceService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/DocxInvoiceService.java), [AICopilotService](file:///d:/website%20badminton/src/main/java/com/javaweb/service/AICopilotService.java).
5. **Data Access Layer (DAO):**
   - 23 DAOs giao tiếp CSDL bằng `PreparedStatement`, cam kết 100% không dính SQL Injection, quản lý Transaction ACID nguyên tử cho các giao dịch đặt hàng, xuất kho, chốt ca, hóa đơn.
6. **Data Source & Connection Pooling:**
   - [DBConnection](file:///d:/website%20badminton/src/main/java/com/javaweb/connect/DBConnection.java) quản trị HikariCP Connection Pool (Max pool: 15, Min idle: 3, Connection timeout: 30s, Idle timeout: 10m, Max lifetime: 30m, Leak detection threshold: 60s), tự động fallback sang DriverManager nếu pool không thể khởi tạo.

---

## 2. CẤU TRÚC THƯ MỤC DỰ ÁN (DIRECTORY LAYOUT)

```
d:/website badminton/
├── .agents/                                # Customizations & agent rules
├── AGENTS.md                               # Nguyên tắc phát triển phần mềm Antigravity
├── Database/
│   └── database.sql                        # Schema 27 bảng chính + 4 bảng React + 2 bảng Profile
├── docs/                                   # FRS Specification & Master Audit Docs
├── pom.xml                                 # Cấu hình Maven (Java 21, Jakarta EE 10, HikariCP)
├── src/
│   ├── main/
│   │   ├── java/com/javaweb/
│   │   │   ├── ai/registry/                # PageRegistry, ActionRegistry, HelpRegistry, PageInfo
│   │   │   ├── connect/                    # DBConnection, DBConnectionPoolListener, UpdateDBSchema
│   │   │   ├── console/                    # ProgramMenu (CLI Admin)
│   │   │   ├── constant/                   # OrderStatus (State Machine), PaymentStatus
│   │   │   ├── controller/                 # NewsServlet, WishlistServlet, WishlistsServlet
│   │   │   ├── dao/                        # 23 Data Access Objects (UserDAO, ProductDAO, OrderDAO...)
│   │   │   ├── filter/                     # 9 Web Filters (Auth, CSRF, XSS, RateLimit, Encoding...)
│   │   │   ├── model/                      # 31 Model Entities (NguoiDung, SanPham, DonHang...)
│   │   │   ├── service/                    # 9 Services (AICopilot, DocxInvoice, Loyalty, Province...)
│   │   │   ├── servlet/                    # 40 Servlets (Checkout, Login, AdminDashboard...)
│   │   │   └── utils/                      # PasswordUtil (PBKDF2), ValidationUtils, ViewResolver...
│   │   ├── resources/
│   │   │   └── data/
│   │   │       └── vietnam_administrative_units_2025.json # Địa giới 34 tỉnh, 3.321 xã phường
│   │   └── webapp/
│   │       ├── assets/                     # css, js, data, img (ảnh sản phẩm SP{id}_*.png)
│   │       ├── META-INF/context.xml        # Tomcat context, UTF-8 URI encoding
│   │       ├── WEB-INF/web.xml             # Servlet 6.0 deployment descriptor, error pages
│   │       └── views/
│   │           ├── admin/                  # Dashboard, Quản lý sản phẩm, đơn hàng, hóa đơn...
│   │           ├── client/                 # Home, Sản phẩm, Giỏ hàng, Thanh toán, Hồ sơ, Tra cứu HĐ...
│   │           │   └── info/               # Giới thiệu, liên hệ, chính sách, bảo hành...
│   │           ├── error/                  # Trang lỗi thẩm mỹ 403, 404, 500
│   │           ├── layout/                 # header, footer, admin_header, sidebar_admin, ai_copilot
│   │           └── technician/             # Bàn làm việc kỹ thuật viên đan vợt & bảo hành
│   └── test/java/com/javaweb/test/         # 51 Master Integration & Unit Test classes
└── admin-dashboard/ & admin-react/         # SPA React UI source code & build artifacts
```

---

## 3. CƠ SỞ DỮ LIỆU & QUAN HỆ BẢNG (DATABASE SCHEMA)

Cơ sở dữ liệu: **BadmintonShopDB** (Microsoft SQL Server).

### 3.1. Danh Sách 33 Bảng:
1. `NGUOI_DUNG`: Khách hàng, Quản trị viên, Nhân viên, Kỹ thuật viên, Thủ kho. Có trường `MatKhau`, `Salt` (PBKDF2-HMAC-SHA256), `CCCD`, `MaSoThue`, `NgaySinh` (kiểm tra đủ 18 tuổi), `Username`, `HinhAnh`.
2. `NGUOI_DUNG_PROFILE`: Hồ sơ vận động viên mở rộng (Tiểu sử bio, CLB, trình độ chơi, tay thuận, vợt yêu thích).
3. `DANH_MUC`: Phân loại vợt theo thương hiệu (Yonex, Victor, Li-Ning, Mizuno, Apacs).
4. `SAN_PHAM`: Vợt cầu lông, phụ kiện. Trường `Gia` (DECIMAL 18,2), `SoLuongTon`, `ThuongHieu`, `LoaiVot` (Thiên công, Thiên thủ, Cân bằng), `DoCung`, `ChatLieu`, `TrongLuong` (3U, 4U, 5U), `TrangThai` ('Active' / 'Hidden').
5. `HINH_ANH_SAN_PHAM`: Lưu đường dẫn ảnh, cờ `LaAnhChinh` (1: ảnh đại diện). Liên kết ON DELETE CASCADE với SAN_PHAM.
6. `MA_GIAM_GIA`: Mã Voucher & Flash Sale. Hỗ trợ giảm theo số tiền (LoaiGiamGia=0) hoặc theo % (LoaiGiamGia=1), trường `IsFlashSale`, `NgayBatDau`, `NgayHetHan`, `SoLuongDung`.
7. `GIO_HANG`: Giỏ hàng của người dùng (1-1 với NGUOI_DUNG).
8. `CHI_TIET_GIO_HANG`: Sản phẩm trong giỏ và số lượng.
9. `DON_HANG`: Đơn hàng khách đặt. Gồm `TongTien`, `TrangThaiDonHang`, `PhuongThucThanhToan` (COD, BANKING, DEBT), `TrangThaiThanhToan` (Chưa thanh toán, Chờ xác nhận, Đã thanh toán, Công nợ).
10. `CHI_TIET_DON_HANG`: Sản phẩm trong đơn, số lượng, giá bán tại thời điểm đặt.
11. `THANH_TOAN`: Bản ghi thanh toán đi kèm đơn hàng (1-1 với DON_HANG).
12. `DANH_GIA`: Đánh giá sao (1-5) và bình luận của khách hàng về sản phẩm.
13. `BANNER`: Banner quảng cáo hiển thị Carousel trang chủ.
14. `LIEN_HE`: Tin nhắn khách hàng gửi qua form `/contact`, kèm `PhanHoiAdmin`, `NgayPhanHoi`.
15. `TIN_NHAN_ADMIN`: Lịch sử trao đổi hai chiều giữa Admin và khách hàng.
16. `TIN_TUC`: Bài viết kiến thức kỹ thuật cầu lông, tin giải đấu, tăng lượt xem `LuotXem`.
17. `SAN_PHAM_YEU_THICH`: Danh sách Wishlist lưu trữ các sản phẩm yêu thích của khách hàng.
18. `LOG_HE_THONG`: Nhật ký kiểm toán thao tác hệ thống (Audit trail).
19. `THONG_BAO`: Thông báo đơn hàng, thanh toán, khuyến mãi cho người dùng và admin.
20. `PASSWORD_RESET_TOKEN`: Token khôi phục mật khẩu (băm SHA-256), thời hạn 1 giờ, dùng 1 lần.
21. `HOA_DON`: Snapshot hóa đơn bán hàng điện tử bất biến. Lưu đầy đủ thông tin Người Bán, Người Mua, Mã Tra Cứu, Mẫu Số, Ký Hiệu, Tiền Hàng, Tiền Giảm, Tổng Thanh Toán.
22. `HOA_DON_CHI_TIET`: Snapshot từng sản phẩm trong hóa đơn (`TenSanPhamSnapshot`, `DonGia`, `ThanhTien`).
23. `DICH_VU_DAN_CUOC`: Phiếu dịch vụ đan vợt cầu lông chuyên nghiệp (Vợt, loại cước, số kg căng Kg/Lbs, kiểu đan 2 nút/4 nút, kỹ thuật viên, tiền công, chi phí, trạng thái TIEP_NHAN, DANG_DAN, HOAN_THANH, DA_TRA_KHACH).
24. `BAO_HANH_SAN_PHAM`: Thẻ bảo hành điện tử theo Serial Laser vợt, thời hạn tháng, trạng thái hiệu lực, thẩm định bảo hành.
25. `CA_LAM_VIEC`: Quản lý ca làm việc thu ngân POS, tiền mặt đầu ca, doanh thu tiền mặt, doanh thu chuyển khoản, kiểm kê chênh lệch.
26. `NHA_CUNG_CAP`: Nhà cung cấp thiết bị và phụ kiện thể thao cầu lông.
27. `PHIEU_NHAP_KHO`: Phiếu nhập hàng hóa từ nhà cung cấp vào kho.
28. `CHI_TIET_PHIEU_NHAP`: Chi tiết sản phẩm nhập kho FIFO, đơn giá nhập, số lô, ngày sản xuất.
29. `SYSTEM_CONFIG`: Cấu hình hệ thống runtime key-value.
30. `ADMIN_REACT_PREFERENCES`: Tuỳ chọn giao diện cá nhân hoá Admin React (themeMode, activeTab...).
31. `ADMIN_REACT_QUICK_ACTIONS`: Các nút thao tác nhanh trên Admin React.
32. `ADMIN_REACT_AUDIT_LOG`: Log kiểm toán module React Admin.
33. `ADMIN_REACT_DASHBOARD_WIDGET`: Cấu hình vị trí widget dashboard.

### 3.2. Sơ Đồ Quan Hệ Cốt Lõi (Entity Relationships):
- `NGUOI_DUNG` (1) ────< (N) `DON_HANG` (1) ────< (N) `CHI_TIET_DON_HANG` >──── (N) `SAN_PHAM`
- `DON_HANG` (1) ──── (1) `THANH_TOAN`
- `DON_HANG` (1) ──── (1) `HOA_DON` (1) ────< (N) `HOA_DON_CHI_TIET`
- `NGUOI_DUNG` (1) ──── (1) `GIO_HANG` (1) ────< (N) `CHI_TIET_GIO_HANG` >──── (N) `SAN_PHAM`
- `NGUOI_DUNG` (1) ──── (1) `NGUOI_DUNG_PROFILE`
- `DANH_MUC` (1) ────< (N) `SAN_PHAM` (1) ────< (N) `HINH_ANH_SAN_PHAM`
- `MA_GIAM_GIA` (1) ────< (N) `DON_HANG`

---

## 4. CHI TIẾT CÁC LUỒNG XỬ LÝ (END-TO-END FLOWS)

### Luồng 1: Đăng nhập hệ thống (Authentication & Dual Login)
1. **Browser:** Người dùng gửi POST `/login` kèm `email` (hoặc username), `password`, `remember`, `csrfToken`.
2. **Filters:**
   - `EncodingFilter`: Đảm bảo UTF-8.
   - `RateLimitFilter`: Giới hạn tối đa 15 lần/phút/IP (chống brute-force).
   - `XSSFilter`: Làm sạch input, giữ nguyên mật khẩu trong `XSSRequestWrapper`.
   - `CSRFFilter`: Miễn trừ session-check đối với entrypoint `/login`.
3. **Controller (`LoginServlet`):**
   - Validate định dạng email / username qua `ValidationUtils`.
   - Gọi `userService.login(identifier, password)`.
4. **Service & DAO (`UserService` -> `UserDAO`):**
   - `UserDAO.login()` tìm kiếm người dùng theo Email hoặc Username.
   - Gọi [PasswordUtil.verifyPassword()](file:///d:/website%20badminton/src/main/java/com/javaweb/utils/PasswordUtil.java): Kiểm tra mã băm PBKDF2WithHmacSHA256 (210.000 vòng).
   - Nếu mật khẩu cũ ở dạng SHA-256 hoặc plaintext: Xác thực thành công và **tự động nâng cấp (Auto-Migration)** lưu mã băm mới PBKDF2 kèm salt ngẫu nhiên 16 bytes vào CSDL.
5. **Session Fixation & Age Check:**
   - Kiểm tra điều kiện đủ 18 tuổi: `user.isDu18Tuoi()`. Nếu dưới 18 tuổi -> từ chối và ghi log.
   - Invalidate session cũ, tạo session mới, bảo toàn `cart` và `wishlistCount` của khách.
   - Tạo mới CSRF Token cho session.
6. **Response:**
   - Chặn Open Redirect qua `RedirectUtil.sanitize`.
   - Phân quyền điều hướng: Admin -> `/admin/dashboard`, Technician -> `/technician`, Customer -> `/home` (chặn Customer vào `/admin/*`).

---

### Luồng 2: Tìm kiếm, Duyệt và Thêm vào giỏ hàng
1. **Browser:** Khách hàng duyệt `/products` hoặc tìm kiếm từ khóa `/search?keyword=...`.
2. **Controller (`ProductListServlet` / `SearchServlet`):**
   - Đọc các tham số filter: danh mục, thương hiệu, mức giá min/max, loại vợt (tấn công/phòng thủ/cân bằng), sắp xếp, trang hiện tại.
   - Gọi `ProductDAO.getProductsWithFilter()` và `ProductDAO.countProductsWithFilter()`.
3. **DAO (`ProductDAO`):**
   - Thực thi câu lệnh SQL với `OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = sp.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img` để lấy ảnh đại diện trong 1 lần truy vấn, triệt tiêu lỗi N+1 query.
   - Gọi `ProductImageSyncService.cleanIfFileDeleted()`: Kiểm tra nếu file ảnh vật lý trên ổ đĩa bị xóa thì tự động xóa bản ghi trong CSDL và ẩn ảnh hỏng.
4. **View:** Forward tới `views/client/product_list_v1.jsp` hoặc `_v2.jsp` theo `ViewResolver`.
5. **Thêm vào giỏ (`CartServlet` - POST `/cart` action="add"):**
   - Kiểm tra CSRF Token.
   - Kiểm tra tồn kho sản phẩm: `product.getSoLuongTon() > 0`.
   - Thêm `CartItem` vào `List<CartItem>` trong HttpSession. Cập nhật `totalCartPrice`.
   - Hỗ trợ trả về JSON nếu là request AJAX hoặc redirect `/cart`.

---

### Luồng 3: Đặt hàng & Thanh toán (ACID Atomic Transaction Checkout)
1. **Browser:** Khách hàng tại `/checkout` gửi POST thông tin người nhận, địa chỉ 3 cấp (Tỉnh/Thành phố, Phường/Xã, Số nhà/Đường), phương thức thanh toán (COD, BANKING, DEBT), mã giảm giá và `checkoutToken`.
2. **Controller (`CheckoutServlet`):**
   - Kiểm tra CSRF Token và Idempotency Token `checkoutToken` (chống resubmit form trùng lặp).
   - Kiểm tra khóa luồng `isProcessingCheckout` trong Session (chống click đúp).
   - Chuẩn hóa địa chỉ hành chính qua `ProvinceService.getInstance().formatAddressWithHistoricalSupport()`.
   - Nếu có nhập Mã Số Thuế cá nhân/doanh nghiệp: Tự động cập nhật MST vào hồ sơ `NGUOI_DUNG`.
   - **Tính toán lại giá độc lập từ CSDL (Server-side recalculation):** Truy vấn từng sản phẩm từ `ProductDAO`, nhân số lượng và cộng dồn bằng `BigDecimal`, kiểm tra tồn kho từng món (`quantity <= dbProduct.getSoLuongTon()`).
   - **Xác thực Voucher / Flash Sale:** Kiểm tra mã có tồn tại, còn lượt sử dụng (`soLuongDung > 0`), chưa hết hạn, nếu là Flash Sale thì phải nằm trong khung giờ bắt đầu, đạt giá trị đơn tối thiểu (`donToiThieu`).
3. **DAO (`OrderDAO.placeOrder()`):** Thực thi **Giao dịch đơn Transaction ACID**:
   - Bước 1: Trừ tồn kho có điều kiện nguyên tử:
     ```sql
     UPDATE SAN_PHAM SET SoLuongTon = SoLuongTon - ? WHERE MaSanPham = ? AND SoLuongTon >= ?
     ```
     Nếu số dòng ảnh hưởng = 0 -> Throw SQLException (Overselling defense), kích hoạt rollback toàn bộ.
   - Bước 2: Trừ lượt mã giảm giá nguyên tử:
     ```sql
     UPDATE MA_GIAM_GIA SET SoLuongDung = SoLuongDung - 1 WHERE MaGiamGia = ? AND SoLuongDung > 0
     ```
   - Bước 3: Insert `DON_HANG` và lấy `MaDonHang` tự sinh (`RETURN_GENERATED_KEYS`).
   - Bước 4: Batch Insert `CHI_TIET_DON_HANG` lưu giá bán snapshot tại thời điểm đặt.
   - Bước 5: Insert `THANH_TOAN` tương ứng.
   - Bước 6: `conn.commit()`.
4. **Hậu mãi:**
   - Tạo thông báo `THONG_BAO` cho khách hàng.
   - Ghi audit log `LOG_HE_THONG`.
   - Xóa sạch giỏ hàng trong session.
   - Nếu chọn BANKING -> Redirect `/customer/debt?orderId=...&autoOpen=true` để quét mã QR VietQR.
   - Nếu chọn COD/DEBT -> Redirect `/checkout?success=true` (Áp dụng triệt để mô hình Post/Redirect/Get).

---

### Luồng 4: Phát hành & Xuất Hóa Đơn Bán Hàng Điện Tử (.DOCX)
1. **Trigger phát hành:** Khi đơn hàng hoàn thành hoặc duyệt thanh toán, `HoaDonDAO.createHoaDon()` tạo snapshot hóa đơn bất biến trong bảng `HOA_DON` và `HOA_DON_CHI_TIET`.
2. **Khách hàng / Doanh nghiệp tra cứu:** Truy cập `/invoice/lookup`, nhập Mã đơn hàng hoặc Mã Số Thuế cá nhân.
3. **Xuất file Word (`InvoiceDocxExportServlet` -> `DocxInvoiceService`):**
   - Sinh file `.docx` thuần Java bằng `ZipOutputStream` theo chuẩn quốc tế OpenXML (ISO/IEC 29500), không phụ thuộc thư viện bên ngoài cồng kềnh.
   - Cấu trúc OpenXML gồm: `[Content_Types].xml`, `_rels/.rels`, `word/_rels/document.xml.rels`, `word/styles.xml`, `word/document.xml`.
   - Bảng thông tin Doanh nghiệp bán ([SellerConfig](file:///d:/website%20badminton/src/main/java/com/javaweb/utils/SellerConfig.java)), thông tin Khách mua hàng, bảng chi tiết sản phẩm kẻ viền chuẩn xác.
   - Tự động chuyển đổi tổng tiền thành chữ Tiếng Việt (`DocxInvoiceService.convertNumberToVietnameseWords()`).
   - Khắc con dấu số mộc đỏ điện tử kèm mã băm chứng thực số SHA-256 (`CERT-XXXXXXXX`).
   - Mở mượt mà trên Microsoft Word, Office 365, Google Docs, WPS Office không lỗi định dạng.

---

### Luồng 5: Trợ lý AI Copilot (Action Agent & Context-Aware Engine)
1. **Browser:** Khách hàng hoặc Admin gửi câu hỏi qua widget chat hoặc API POST `/api/ai-copilot` kèm `query` và `currentPage`.
2. **Filters & Controller (`AICopilotServlet`):**
   - Rate limit tối đa 35 requests/phút/IP.
   - Gọi `AICopilotService.getInstance().processQuery()`.
3. **Logic Action Agent:**
   - **Hiểu trang hiện tại:** Phân giải từ khóa "trang này", "ở đây làm gì", tra cứu qua `PageRegistry` để giải thích mục đích, tính năng và nút bấm giao diện của trang tương ứng.
   - **Xử lý ordinal thứ tự:** Hiểu "cái thứ 1", "cái thứ 2" từ kết quả tìm kiếm trước đó trong `ConversationContext`.
   - **Kiểm tra tồn kho thực:** Truy vấn CSDL thật qua `ProductDAO`, báo chính xác số cây còn trong kho, từ chối thông tin ảo.
   - **Tra cứu đơn hàng có phân quyền RBAC:** Chỉ cho phép khách xem đơn hàng của chính mình (chống rò rỉ IDOR), Admin xem được mọi đơn.
   - **Interactive Guide:** Hướng dẫn 8 bước đặt hàng, hướng dẫn tra cứu MST, hướng dẫn chọn mức căng cước theo kg/lbs, hướng dẫn phân loại vợt công/thủ.
   - **Điều hướng Whitelist:** Chỉ cho phép sinh link điều hướng nội bộ (`ActionRegistry.isWhitelisted()`), chặn injection URL độc hại.

---

## 5. PHÂN QUYỀN HỆ THỐNG (ROLE-BASED ACCESS CONTROL - RBAC)

Hệ thống hỗ trợ 5 vai trò (Role) phân tầng chặt chẽ:

| Vai Trò | Quyền Hạn & Phạm Vi Truy Cập | Cơ Chế Kiểm Tra Trong Code |
| :--- | :--- | :--- |
| **Admin** | Toàn quyền kiểm soát toàn bộ hệ thống (Quản trị viên tối cao): Dashboard, Đơn hàng, Tồn kho, Người dùng, Hóa đơn, Khuyến mãi, Doanh thu, Cấu hình, Phân quyền. | `user.isAdmin()` (`vaiTro.equalsIgnoreCase("Admin")`) |
| **Staff** | Nhân viên bán hàng & Thu ngân POS: Bán hàng tại quầy POS, Quản lý đơn hàng, Quản lý sản phẩm, Chốt ca làm việc (`/admin/shifts`), Xem Dashboard. | `user.isStaff()` (Admin hoặc vaiTro chứa "Staff", "Thu ngân", "Bán hàng") |
| **Warehouse**| Nhân viên quản lý kho hàng: Quản lý tồn kho (`/admin/inventory`), Quản lý nhà cung cấp (`/admin/suppliers`), Quản lý nhập kho FIFO (`/admin/goods-receipts`), Xem Dashboard. | `user.isWarehouse()` (Admin hoặc vaiTro chứa "Warehouse", "Thủ kho") |
| **Technician**| Kỹ thuật viên đan vợt & thẩm định: Tiếp nhận và xử lý đan vợt điện tử (`/admin/stringing`, `/technician`), Thẩm định bảo hành Serial Laser (`/admin/warranty`), Xem Dashboard. | `user.isTechnician()` (Admin, Staff hoặc vaiTro chứa "Technician", "Kỹ thuật", "Thợ đan") |
| **Customer** | Khách hàng thành viên: Mua sắm, Đặt hàng, Xem lịch sử mua, Quản lý công nợ VietQR, Tra cứu hóa đơn MST, Đặt lịch căng vợt, Yêu cầu bảo hành. Bị chặn 100% khi vào `/admin/*` (Hiển thị 403 Forbidden). | `user.isCustomer()` (Người dùng không thuộc 4 vai trò quản trị trên) |

---

## 6. CÁC QUY TẮC BẢO MẬT & CHUẨN MỰC CHẤT LƯỢNG (SECURITY & STANDARDS)

1. **Mật khẩu an toàn chuẩn OWASP:**
   - Sử dụng **PBKDF2WithHmacSHA256** với **210.000 vòng lặp (Iterations)** và Salt ngẫu nhiên 16 bytes sinh bằng `SecureRandom`.
   - So sánh chuỗi thời gian hằng số (**Constant-time comparison**) bằng `MessageDigest.isEqual` triệt tiêu Timing Attack.
   - Hỗ trợ cơ chế tự động nâng cấp mật khẩu cũ (Auto-migration) khi đăng nhập lần đầu.
2. **Phòng chống Cross-Site Request Forgery (CSRF):**
   - Sinh token cryptographically strong ngẫu nhiên 32 bytes qua `CSRFUtils.generateRawToken()`.
   - Bắt buộc kiểm tra token trên tất cả các request thay đổi trạng thái (POST / PUT / DELETE) ngoại trừ các public entrypoints.
   - Miễn trừ cho Admin/Staff/Technician trong phiên làm việc nội bộ để đảm bảo thông suốt tác vụ.
3. **Phòng chống Cross-Site Scripting (XSS):**
   - [XSSFilter](file:///d:/website%20badminton/src/main/java/com/javaweb/filter/XSSFilter.java) và [XSSRequestWrapper](file:///d:/website%20badminton/src/main/java/com/javaweb/filter/XSSRequestWrapper.java) loại bỏ script tags, javascript:, eval, onload/onerror trên mọi parameters.
   - Miễn trừ các tham số mật khẩu (`password`, `matkhau`, `oldPassword`...) để không làm biến dạng ký tự đặc biệt hợp lệ.
   - Header `X-XSS-Protection: 1; mode=block` và Content-Security-Policy nghiêm ngặt.
4. **Phòng chống Open Redirect (CWE-601):**
   - [RedirectUtil.sanitize()](file:///d:/website%20badminton/src/main/java/com/javaweb/utils/RedirectUtil.java) lọc sạch protocol scheme (`http:`, `https:`, `javascript:`), chặn CRLF injection (`\r\n`), chặn protocol-relative (`//example.com`, `\\example.com`), chỉ cho phép đường dẫn nội bộ bắt đầu bằng contextPath.
5. **Rate Limiting & Chống DoS:**
   - [RateLimitFilter](file:///d:/website%20badminton/src/main/java/com/javaweb/filter/RateLimitFilter.java) lưu trữ in-memory theo sliding window 60s trên từng IP. Ngưỡng giới hạn chặt chẽ: Login 15 lần/phút, Register 6 lần/phút, Forgot-pw 6 lần/phút, AI Copilot 35 lần/phút. Trả về mã HTTP 429 Too Many Requests kèm Retry-After header.
6. **Bảo toàn dữ liệu tiền tệ:**
   - 100% tính toán tài chính (giá sản phẩm, giỏ hàng, tổng tiền đơn hàng, chiết khấu voucher, hóa đơn) sử dụng `java.math.BigDecimal` với `RoundingMode.HALF_UP`. Tuyệt đối không dùng `float`/`double` cho tính toán lưu trữ CSDL nhằm tránh sai số dấu phẩy động.
