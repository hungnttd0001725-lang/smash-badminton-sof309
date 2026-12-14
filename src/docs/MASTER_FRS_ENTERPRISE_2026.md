# HỆ THỐNG ĐẶC TẢ YÊU CẦU PHẦN MỀM TỔNG THỂ (MASTER FRS ENTERPRISE 2026)
## SMASH BADMINTON STORE PLATFORM — NEXT-GEN ARCHITECTURE (JAKARTA EE 10 / JAVA 21 LTS)

---

### PHẦN I: TỔNG QUAN HỆ THỐNG & NGUYÊN TẮC KIẾN TRÚC

- **Tên dự án:** SMASH Badminton Store E-Commerce & Management Platform.
- **Doanh nghiệp chủ quản:** CÔNG TY CỔ PHẦN THỂ THAO SMASH BADMINTON.
- **Mã số thuế doanh nghiệp:** 0316899988.
- **Địa chỉ trụ sở:** 498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, TP. Đà Nẵng.
- **Môi trường kỹ thuật:**
  - Ngôn ngữ: Java 21 LTS (Jakarta EE 10, Servlet API 6.0, JSP 3.1).
  - Web Server: Apache Tomcat 10.1+.
  - Cơ sở dữ liệu: Microsoft SQL Server (Actual Runtime DB) / HikariCP Connection Pooling (Non-Current Portability: MySQL 8.0+).
  - Mã hóa & Băm mật mã: PBKDF2-HMAC-SHA256 (210.000 vòng lặp chuẩn OWASP) + 16-byte cryptographic Salt.
  - Giao diện: 100% Full-Screen Immersion (`container-fluid-px`, `hero-fullscreen-sports`), Glassmorphism 3.0, Inter, Roboto, Montserrat.

---

### PHẦN II: MASTER FRS CÔNG NỢ & THANH TOÁN (FR-CN-01 → FR-CN-45) [BASELINE]

*Module cốt lõi quản lý công nợ, giao dịch thanh toán và đối soát tài chính.*

1. **FR-CN-01 — Phát sinh và Quản lý Công nợ:** Nguồn phát sinh công nợ từ đơn hàng chưa thanh toán hoặc hóa đơn VAT, ánh xạ chính xác Customer ↔ Order ↔ Invoice ↔ Debt.
2. **FR-CN-02 — Danh sách Công nợ:** Phân quyền xem công nợ; khách hàng chỉ xem nợ của chính mình; Admin xem toàn bộ nợ của hệ thống.
3. **FR-CN-03 — Tìm kiếm, Lọc, Sắp xếp, Phân trang:** Hỗ trợ lọc theo trạng thái (Chưa thanh toán, Đã thanh toán, Quá hạn), ngày tạo, số tiền; whitelist các trường sắp xếp chống SQLi.
4. **FR-CN-04 — Chi tiết Công nợ:** Truy vết đầy đủ chuỗi liên kết: Debt → Customer → Order → Invoice → Payment; chống IDOR.
5. **FR-CN-05 — Tính toán Công nợ:** Chuẩn hóa: $\text{Total Debt} - \text{Total Paid} = \text{Outstanding}$; Server là source-of-truth; không tin cậy dữ liệu client.
6. **FR-CN-06 — Vòng đời và Trạng thái Công nợ:** Trạng thái duy nhất: `Chưa thanh toán`, `Thanh toán một phần`, `Đã thanh toán`, `Đã hủy`.
7. **FR-CN-07 — Điều kiện được phép Thanh toán:** Kiểm tra authentication, quyền sở hữu, số dư công nợ > 0, đơn hàng hợp lệ.
8. **FR-CN-08 — Authorization & IDOR:** Bảo vệ Customer ID, Debt ID, Order ID, Invoice ID, Payment ID chống parameter tampering.
9. **FR-CN-09 — Tạo Payment Transaction:** Ghi nhận mã giao dịch `THANH_TOAN` unique (`BANKING_...`, `COD_...`), thời gian, phương thức.
10. **FR-CN-10 — Xử lý Số tiền Thanh toán:** Xử lý bằng `BigDecimal` chuẩn xác, bác bỏ số tiền <= 0 hoặc vượt quá dư nợ còn lại.
11. **FR-CN-11 — Payment Method:** Whitelist phương thức được hỗ trợ: `COD`, `BANKING`.
12. **FR-CN-12 — Payment State Machine:** Kiểm soát chuyển trạng thái giao dịch: `PENDING_CONFIRMATION` → `PAID` hoặc `REJECTED`.
13. **FR-CN-13 — Payment Processing / Callback / Confirm:** Xác minh khớp mã giao dịch, số tiền, tài khoản trước khi xác nhận.
14. **FR-CN-14 — Payment Success:** Cập nhật đồng thời: Payment (Đã thanh toán) → Debt (Giảm trừ) → Invoice (Đã thanh toán) → Order (Cập nhật trạng thái) → Loyalty Point.
15. **FR-CN-15 — Payment Failed / Cancelled / Timeout:** Giữ nguyên công nợ, không cập nhật sai trạng thái hóa đơn/đơn hàng.
16. **FR-CN-16 — Idempotency / Double Submit / Replay:** Chống click đúp, chống callback lặp lại làm giảm nợ 2 lần.
17. **FR-CN-17 — Transaction / ACID / Concurrency:** Giao dịch cập nhật tài chính chạy trong transaction cô lập, rollback 100% nếu có lỗi.
18. **FR-CN-18 — Payment History:** Khách hàng xem lịch sử giao dịch thanh toán của chính mình tại `/payment-history`.
19. **FR-CN-19 — Payment Result & Feedback:** Thông báo kết quả rõ ràng, tránh lộ thông tin nội bộ hệ thống.
20. **FR-CN-20 — Admin Payment Management:** Admin duyệt hoặc từ chối các giao dịch chuyển khoản ngân hàng tại `/admin/payments`.
21. **FR-CN-21 — Reconciliation (Đối soát):** Đối soát giữa tài khoản khách hàng, đơn hàng, hóa đơn và lịch sử thanh toán.
22. **FR-CN-22 — Invoice & Debt Integration:** Hóa đơn VAT tự động đồng bộ trạng thái thanh toán từ công nợ.
23. **FR-CN-23 — Invoice Snapshot:** Lưu trữ ảnh chụp thông tin người mua, sản phẩm tại thời điểm xuất hóa đơn không bị ảnh hưởng khi giá thay đổi sau này.
24. **FR-CN-24 — Database Financial Integrity:** Ràng buộc khóa ngoại, NOT NULL, CHECK số tiền >= 0 ở tầng CSDL.
25. **FR-CN-25 — Legacy Data & Migration:** Chuyển đổi dữ liệu và trạng thái cũ sang chuẩn mới không làm sai lệch số dư.
26. **FR-CN-26 — Security-by-Design:** Kiểm tra 100% CSRF, XSS, SQL Injection, Session Fixation, Session Timeout, Rate Limiting.
27. **FR-CN-27 — Input Validation:** Kiểm tra kiểu dữ liệu, giới hạn số tiền, định dạng tham số từ phía máy chủ.
28. **FR-CN-28 — Audit Log:** Ghi vết đầy đủ mọi hành động tài chính vào bảng `LOG_HE_THONG`.
29. **FR-CN-29 — Error & Exception Handling:** Không để lộ stack trace hay câu lệnh SQL ra giao diện người dùng.
30. **FR-CN-30 — Công nợ Dashboard / Summary:** Hiển thị tổng nợ, đã trả, còn nợ trên giao diện `/customer/debt`.
31. **FR-CN-31 — UI Cổng Công Nợ:** Màn hình `debt.jsp` đồng bộ 100% Fullscreen, Glassmorphism, mã QR động VietQR.
32. **FR-CN-32 — Payment History UI:** Giao diện `payment_history.jsp` hiển thị huy hiệu trạng thái rõ ràng.
33. **FR-CN-33 — Routing & Endpoint Integrity:** Toàn bộ liên kết và Servlet mapping hoạt động chính xác, không có route 404.
34. **FR-CN-34 — Session & Authentication State:** Hết hạn phiên bắt buộc đăng nhập lại; không lưu giữ context người dùng cũ.
35. **FR-CN-35 — Performance & Resource Management:** Không rò rỉ Connection, đóng `PreparedStatement` và `ResultSet` trong khối `try-with-resources`.
36. **FR-CN-36 — Backward Compatibility & Regression:** Không phá vỡ luồng người dùng, giỏ hàng hay cấu trúc CSDL hiện hữu.
37. **FR-CN-37 — Full End-to-End Payment Lifecycle:** Kiểm tra luồng từ tạo nợ đến thanh toán và cập nhật điểm thưởng VIP.
38. **FR-CN-38 — Testing & Acceptance:** Mỗi yêu cầu có kiểm thử chức năng, biên, bảo mật và hồi quy tương ứng.
39. **FR-CN-39 — Final Requirement Discovery:** Quét định kỳ toàn bộ mã nguồn để phát hiện nghiệp vụ mới.
40. **FR-CN-40 — Final Security Acceptance Gate:** Cấm tuyệt đối các lỗ hổng P0/P1 trước khi nghiệm thu.
41. **FR-CN-41 — Final Business Acceptance Gate:** Tính toàn vẹn dữ liệu: Payment = Debt = Invoice = Order.
42. **FR-CN-42 — Final Technical Acceptance Gate:** Biên dịch và kiểm thử qua `mvn test` đạt 100% Pass.
43. **FR-CN-43 — Final Traceability Matrix:** Bảng ma trận đối soát truy vết nguồn gốc yêu cầu.
44. **FR-CN-44 — Final Defect Classification:** Phân cấp lỗi chuẩn P0 (Critical), P1 (High), P2 (Medium), P3 (Low).
45. **FR-CN-45 — Final Report:** Tổng hợp độ phủ FRS và đánh giá an toàn tài chính.

---

### PHẦN III: MASTER FRS ĐẶT HÀNG, QUẢN LÝ ĐƠN HÀNG & PHÂN BỔ TỒN KHO (`FRS-ORD`)

*Module đặt hàng, xác thực giỏ hàng, trừ kho đồng thời và máy trạng thái đơn hàng.*

- **FR-ORD-01: Phiên thanh toán & Khởi tạo Checkout:** Xác thực người dùng, làm mới thông tin từ CSDL, cấp mã Idempotency `checkoutToken`.
- **FR-ORD-02: Tính giá động từ Server:** Server tính toán lại 100% giá bán từ bảng `SAN_PHAM`, triệt tiêu gian lận giá Client.
- **FR-ORD-03: Xác thực Voucher & Flash Sale:** Kiểm tra hạn dùng, số lượt còn lại, khung giờ Flash Sale trước khi chiết khấu.
- **FR-ORD-04: Chuẩn hóa Địa chỉ & MST:** Xác thực số điện thoại chuẩn VN (0xxxxxxxxx), định dạng địa chỉ hành chính đa cấp.
- **FR-ORD-05: Whitelist Phương thức thanh toán:** Chấp nhận `COD` hoặc `BANKING`. Bác bỏ các phương thức lạ.
- **FR-ORD-06: Chống đặt trùng đơn (Idempotency):** Khóa đồng thời Session `synchronized (session)` và xác thực `checkoutToken`.
- **FR-ORD-07: Giao dịch ACID nguyên tử:** Thực thi toàn bộ quy trình tạo đơn trong 1 Transaction đơn nhất, rollback khi lỗi.
- **FR-ORD-08: Khấu trừ tồn kho an toàn tranh chấp:** Dùng mệnh đề `SoLuongTon = SoLuongTon - ? WHERE SoLuongTon >= ?` chống overselling.
- **FR-ORD-09: Tiêu trừ voucher atomic:** Giảm số lượt mã giảm giá nguyên tử `SoLuongDung = SoLuongDung - 1 WHERE SoLuongDung > 0`.
- **FR-ORD-10: Xóa giỏ hàng & Điều hướng PRG:** Xóa giỏ hàng sau khi tạo đơn, điều hướng PRG chống F5 resubmit.
- **FR-ORD-11: Thông báo & Nhật ký:** Tự động tạo thông báo trong `THONG_BAO` và ghi nhật ký vào `LOG_HE_THONG`.
- **FR-ORD-12: Danh sách Đơn hàng Khách hàng:** Khách hàng tra cứu lịch sử mua hàng, sắp xếp theo thời gian mới nhất.
- **FR-ORD-13: Chi tiết Đơn hàng & Chống IDOR:** Khách hàng chỉ xem được đơn của mình; request ID người khác bị từ chối ngay.
- **FR-ORD-14: Khách hàng tự hủy đơn Chờ xác nhận:** Cho phép khách tự hủy khi đơn còn `Chờ xác nhận`; tự động hoàn kho (Restock).
- **FR-ORD-15: Quản lý Đơn hàng Admin:** Quản trị viên theo dõi toàn bộ danh sách đơn hàng và lọc theo trạng thái.
- **FR-ORD-16: Chi tiết Đơn hàng Admin:** Xem toàn bộ hồ sơ khách hàng, danh sách sản phẩm và tổng tiền an toàn XSS.
- **FR-ORD-17: Máy trạng thái OrderStatus:** Chuyển trạng thái nghiêm ngặt: PENDING → PROCESSING → SHIPPING → COMPLETED / CANCELLED.
- **FR-ORD-18: Hủy đơn & Hoàn kho Admin:** Khi đơn bị hủy, tự động hoàn lại tồn kho và lượt mã giảm giá tương ứng.
- **FR-ORD-19: Tự động đồng bộ Điểm thưởng VIP:** Khi đơn chuyển `Hoàn thành`, tự động kích hoạt `LoyaltyService` nâng hạng VIP.
- **FR-ORD-20: Thống kê Doanh số hoàn thành thực:** Doanh số chỉ tính trên các đơn có trạng thái chính xác là `Hoàn thành`.
- **FR-ORD-21: Khớp nối Đơn hàng chưa thanh toán:** Cung cấp dữ liệu đơn nợ hợp lệ làm nguồn đầu vào cho FRS Công nợ.

---

### PHẦN IV: MASTER FRS QUẢN TRỊ NGƯỜI DÙNG, BẢO MẬT & KHÁCH HÀNG 360 (`FRS-USER-CRM`)

- **FR-USR-01: Đăng ký & Quy tắc Tuổi 18+:** Bắt buộc ngày sinh `NgaySinh DATE`, công thức: $\text{Năm hiện tại} - \text{Năm sinh} \ge 18$.
- **FR-USR-02: Băm mật khẩu PBKDF2 + Salt:** Khóa mật mã chuẩn NIST PBKDF2-HMAC-SHA256, 16-byte random salt, chống Rainbow Table.
- **FR-USR-03: Session Fixation Defense:** Đăng nhập thành công hủy session cũ (`session.invalidate()`), cấp session ID mới.
- **FR-USR-04: Cập nhật Hồ sơ cá nhân (Profile):** Cập nhật họ tên, địa chỉ, số điện thoại, ngày sinh và mã số thuế cá nhân.
- **FR-USR-05: Đổi mật khẩu an toàn:** Xác thực mật khẩu cũ trước khi đổi, kiểm tra độ mạnh mật khẩu mới.
- **FR-USR-06: Khôi phục mật khẩu qua Token:** Sinh token UUID ngẫu nhiên có thời hạn trong `PASSWORD_RESET_TOKEN`.
- **FR-USR-07: Quản trị Người dùng Admin:** Admin xem danh sách, lọc theo vai trò (Admin, Customer), trạng thái (Active, Locked).
- **FR-USR-08: Chống tự hạ quyền Admin (Anti-Self-Demotion):** Ngăn chặn Quản trị viên tự hạ quyền chính mình hoặc tự khóa tài khoản.
- **FR-USR-09: Khách hàng 360 CRM (Customer 360):** Tổng hợp hồ sơ đa chiều: thông tin cá nhân, tổng chi tiêu, công nợ, hạng VIP, số đơn hàng.
- **FR-USR-10: Phân loại Hạng VIP Khách hàng:** 5 hạng: Đồng (0 - 15.000 pts), Bạc (15.000 - 30.000 pts), Titan (30.000 - 60.000 pts), Vàng (60.000 - 100.000 pts), Kim Cương (>= 100.000 pts); Điểm tích lũy tính tự động từ tổng chi tiêu đơn hàng Hoàn thành: $100 + (\lfloor \text{Doanh số}/1.000.000 \rfloor \times 100)$.
- **FR-USR-11: Quản trị viên thêm/sửa người dùng:** Hỗ trợ CRUD tài khoản đầy đủ kiểm tra trùng lặp email và số điện thoại.
- **FR-USR-12: Khóa & Mở khóa tài khoản:** Tạm khóa tài khoản gian lận; tài khoản bị khóa không thể đăng nhập.
- **FR-USR-13: Mã số thuế & Xác thực doanh nghiệp:** Hỗ trợ lưu trữ và xác thực MST 10 hoặc 14 chữ số chuẩn Việt Nam.
- **FR-USR-14: Audit Log hoạt động người dùng:** Mọi hành vi đăng nhập, đổi mật khẩu, sửa thông tin đều được ghi log.
- **FR-USR-15: Rate Limiting chống Brute-force:** Bộ lọc `RateLimitFilter` giới hạn số lần thử mật khẩu sai liên tiếp.
- **FR-USR-16: Phân quyền đa cấp RBAC:** Phân định ranh giới chặt chẽ giữa khách hàng vãng lai, khách hàng thường và Quản trị viên.
- **FR-USR-17: XSS Defense trên toàn bộ Form người dùng:** Mã hóa toàn bộ dữ liệu xuất ra màn hình chống tấn công script.
- **FR-USR-18: Đồng bộ Website & Console CLI:** Chức năng 19 trong `ProgramMenu.java` kiểm tra toàn vẹn người dùng và CSDL.

---

### PHẦN V: MASTER FRS HÓA ĐƠN ĐIỆN TỬ VAT, XUẤT BẢN FILE DOCX & TRA CỨU MST (`FRS-INV-DOCX`) — 50 YÊU CẦU NGHIỆP VỤ

*Module quản lý toàn diện hóa đơn điện tử VAT, OpenXML Microsoft Word .docx, con dấu mộc đỏ điện tử SHA-256, cổng tra cứu thuế Customer Tax 360, và quản trị kiểm toán thuế doanh nghiệp tuân thủ Thông tư 78/2021/TT-BTC & Nghị định 123/2020/NĐ-CP.*

#### Nhóm 1: Cơ Chế Phát Hành, Ký Hiệu & Mẫu Số Pháp Lý Chuẩn Thông Tư 78 & NĐ 123 (FR-INV-01 → FR-INV-06)
1. **FR-INV-01 — Tự động phát hành Hóa đơn VAT khi Duyệt Thanh toán:** Tự động phát sinh bản ghi trong `HOA_DON` và `HOA_DON_CHI_TIET` khi Admin duyệt thanh toán tại `AdminPaymentServlet`. Áp dụng cơ chế Idempotent: nếu đơn hàng đã có hóa đơn thì không sinh trùng lặp.
2. **FR-INV-02 — Cấu trúc Ký hiệu & Mẫu số Hóa đơn chuẩn TT78/2021/TT-BTC:** Mẫu số `MauSo = '01GTKT0/001'`, Ký hiệu `KyHieu = 'SM/26E'`, Số hóa đơn tuần tự định dạng `HD000xxx`, Mã tra cứu bảo mật duy nhất tiền tố `INV-` kèm 8 ký tự UUID viết hoa.
3. **FR-INV-03 — Phát hành Hóa đơn Bán lẻ Trực tiếp Tại Quầy (POS Direct):** `AdminInvoiceServlet` hỗ trợ `action=createManual` xuất hóa đơn trực tiếp cho khách mua tại showroom không qua web checkout (`MaDonHang = 0`).
4. **FR-INV-04 — Quét & Xuất Hóa đơn Bổ sung Cho Đơn Hoàn Tất Chưa Có Hóa Đơn (Backfill):** Hàm `getOrdersWithoutInvoice()` quét toàn bộ đơn hàng chưa có hóa đơn, hỗ trợ Admin xuất bù qua `action=createFromOrder` (`createHoaDonForOrder`).
5. **FR-INV-05 — Cơ chế Concurrency Fallback & An Toàn Đa Luồng:** Xử lý `synchronized` kết hợp khối bắt lỗi vi phạm UNIQUE constraint; tự động fallback đọc lại hóa đơn tạo bởi luồng đồng thời, bảo đảm không bao giờ trả về null.
6. **FR-INV-06 — Ràng buộc Khóa Ngoại & Tính Toàn Vẹn CSDL RDBMS:** Ràng buộc `MaDonHang UNIQUE`, `SoHoaDon UNIQUE`, `MaTraCuu UNIQUE`, Foreign Keys liên kết chặt chẽ tới `DON_HANG` và `NGUOI_DUNG`.

#### Nhóm 2: Snapshot Bất Biến Dữ Liệu Thuế & Bảo Vệ Lịch Sử Pháp Lý (FR-INV-07 → FR-INV-12)
7. **FR-INV-07 — Snapshot Bất Biến Toàn Diện Thông Tin Pháp Nhân Bên Bán:** Cố định tại thời điểm phát hành: `TenNguoiBan`, `MaSoThueNguoiBan` (0316899988), `DiaChiNguoiBan`, `SoDienThoaiNguoiBan`, `EmailNguoiBan` từ `SellerConfig`.
8. **FR-INV-08 — Snapshot Bất Biến Thông Tin Khách Hàng Bên Mua:** Lưu trữ nguyên trạng tại thời điểm lập: `TenKhachHang`, `MaKhachHang` (`KHxxxxx`), SĐT, Email, Địa chỉ, MST, CCCD; độc lập hoàn toàn với các lần sửa hồ sơ sau này.
9. **FR-INV-09 — Snapshot Bất Biến Chi Tiết Danh Mục Món Hàng:** Bảng `HOA_DON_CHI_TIET` lưu trữ `TenSanPhamSnapshot`, `MaSanPhamSnapshot`, `SoLuong`, `DonGia`, `ThanhTien` với khóa ngoại `ON DELETE CASCADE`.
10. **FR-INV-10 — Tính Độc Lập Hoàn Toàn Với Thay Đổi Giá & Danh Mục Bán Lẻ:** Thay đổi giá bán hoặc xóa sản phẩm trong danh mục `SAN_PHAM` không làm thay đổi bất kỳ số liệu nào trên hóa đơn cũ.
11. **FR-INV-11 — Snapshot Chiết Khấu Voucher & Phí Vận Chuyển:** Lưu trữ chính xác số tiền giảm giá voucher (`TienGiam`) và cước vận chuyển (`PhiVanChuyen`), bảo đảm đúng số thực thu.
12. **FR-INV-12 — Snapshot Phương Thức Thanh Toán Thực Tế:** Ghi nhận chính xác phương thức thanh toán: Chuyển khoản QR, COD, Tiền mặt, Thẻ.

#### Nhóm 3: Toán Học Tài Chính, Thuế Suất VAT & Đọc Số Tiền Thành Chữ Chuẩn Ngữ Pháp (FR-INV-13 → FR-INV-18)
13. **FR-INV-13 — Bóc Tách Cơ Cấu Thuế Suất VAT:** Phân tách rõ ràng: Tiền hàng chưa thuế (Net Amount), Thuế suất GTGT (8% hoặc 10%), Tiền thuế VAT và Tổng thanh toán đã bao gồm thuế (Gross Amount).
14. **FR-INV-14 — Chuẩn Hóa Số Học 100% Bằng BigDecimal & Làm Tròn Kế Toán:** Triệt tiêu hoàn toàn sai số floating-point; áp dụng quy tắc làm tròn kế toán `RoundingMode.HALF_UP`.
15. **FR-INV-15 — Ràng Buộc Toàn Vẹn Cân Đối Tài Chính:** Đảm bảo hệ thức cân đối kế toán: $\text{TongThanhToan} = \text{TongTienHang} - \text{TienGiam} + \text{PhiVanChuyen} \ge 0$.
16. **FR-INV-16 — Thuật Toán Đọc Số Tiền Thành Chữ Tiếng Việt Chuẩn Ngữ Pháp:** `DocxInvoiceService.convertNumberToWords` dịch tự động số tiền thành văn bản tiếng Việt chuẩn ngữ pháp Bộ Tài chính ("mốt", "lăm", "lẻ", "đồng chẵn.").
17. **FR-INV-17 — Xử Lý Ngoại Lệ Biên Số Học Kế Toán:** Xử lý an toàn số tiền 0 đồng, null, và số tiền lớn hàng chục tỷ không bị tràn số.
18. **FR-INV-18 — Ràng Buộc Kiểm Tra CHECK CSDL Cấp Dữ Liệu:** Bảng chi tiết có các ràng buộc `CHECK(SoLuong > 0)`, `CHECK(DonGia >= 0)`, `CHECK(ThanhTien >= 0)`.

#### Nhóm 4: Cổng Tra Cứu Hóa Đơn Trực Tuyến & Customer Tax 360 Chống IDOR (FR-INV-19 → FR-INV-25)
19. **FR-INV-19 — Cổng Tra Cứu Hóa Đơn Trực Tuyến Theo Mã Tra Cứu:** Endpoint `/invoice/lookup?code=INV-XXXXX` cho phép tra cứu hóa đơn trực tuyến, bắt buộc xác thực tài khoản và chặn IDOR.
20. **FR-INV-20 — Cổng Tra Cứu Hóa Đơn Doanh Nghiệp Theo Mã Số Thuế (Customer Tax 360):** Cho phép khách hàng doanh nghiệp xem danh sách lịch sử hóa đơn theo MST (`getHoaDonsByMaSoThue`).
21. **FR-INV-21 — Quy Định Bắt Buộc Cập Nhật MST Trước Khi Tra Cứu Thuế:** Khách hàng bắt buộc phải có MST trong hồ sơ tài khoản mới được truy cập cổng tra cứu thuế; nếu chưa có, hệ thống bật cờ `needMstUpdate = true`.
22. **FR-INV-22 — Phòng Thủ Chống IDOR Nghiêm Ngặt Trên Cổng Tra Cứu MST:** Khách hàng chỉ được phép tra cứu MST của chính mình; từ chối và cảnh báo khi nhập MST người khác; Admin được tra cứu tự do.
23. **FR-INV-23 — Cơ Chế 3 Lớp Fallback Tra Cứu Chủ Sở Hữu MST:** 3 tầng xác định chủ sở hữu MST: Layer 1 (`NGUOI_DUNG.MaSoThue`), Layer 2 (Snapshot `HOA_DON.MaNguoiDung`), Layer 3 (`currentUser`).
24. **FR-INV-24 — Tự Động Đồng Bộ Mã Số Thuế Vào Hồ Sơ Khách Hàng:** Hàm `syncCustomerTaxCode` tự động ghi nhận MST vào toàn bộ hóa đơn của người dùng khi cập nhật hồ sơ.
25. **FR-INV-25 — Bảng Tổng Hợp Customer Tax 360 Đóng Góp Mua Hàng & Doanh Số:** Tính toán tự động tổng tiền hóa đơn hợp lệ (`tongTienMst`), số hóa đơn hợp lệ (`mstHopLeCount`), tổng doanh số đóng góp từ đơn hàng (`tongDongGopWebsite`).

#### Nhóm 5: Kết Xuất Văn Bản Word (.docx) OpenXML ISO/IEC 29500 & Con Dấu Mộc Đỏ Điện Tử (FR-INV-26 → FR-INV-32)
26. **FR-INV-26 — Tạo Gói OpenXML Word (.docx) ISO/IEC 29500 Thuần Java:** `DocxInvoiceService` sinh file `.docx` nén chuẩn qua `ZipOutputStream` gồm đủ 5 file XML hợp lệ, mở 100% không lỗi trên Microsoft Word, Office 365, Google Docs, WPS Office.
27. **FR-INV-27 — Kẻ Bảng Biểu & Typography Hóa Đơn Chuẩn Mẫu Bộ Tài Chính:** Kẻ khung viền sắc nét, tiêu đề đổ bóng `#F1F5F9`, căn lề số tiền sang phải.
28. **FR-INV-28 — Khắc Chìm Con Dấu Mộc Đỏ Điện Tử Giả Lập Doanh Nghiệp:** Khung mộc đỏ viền kép bo góc `#DC2626`: "CÔNG TY CỔ PHẦN THỂ THAO SMASH BADMINTON — ĐÃ DUYỆT & ĐÓNG DẤU THÀNH CÔNG" kèm dấu thời gian.
29. **FR-INV-29 — Khắc Chìm Mã Băm Chữ Ký Số SHA-256 Chống Sửa Đổi Văn Bản:** Sinh mã băm SHA-256 từ nội dung hóa đơn và khắc chìm chuỗi hexa `CERT-XXXXXXXX` vào chân tài liệu để chống giả mạo chứng từ.
30. **FR-INV-30 — Bảo Vệ Tải File Word .docx Chống IDOR:** `InvoiceDocxExportServlet` bắt buộc xác thực phiên, chỉ cho phép chủ sở hữu đơn hàng hoặc Quản trị viên tải file docx.
31. **FR-INV-31 — Chuẩn Hóa Headers Trình Duyệt Khi Tải File Word:** Thiết lập đầy đủ `Content-Type: application/vnd.openxmlformats-officedocument.wordprocessingml.document`, `Content-Disposition` với RFC 5987 UTF-8 filename.
32. **FR-INV-32 — Giao Diện Web Print Khổ Giấy A4 & Xuất PDF Trực Tiếp:** `order_invoice.jsp` định dạng CSS `@media print` theo kích thước khổ A4 chuẩn, nút "In hóa đơn" gọi `window.print()` xuất PDF sắc nét.

#### Nhóm 6: Vòng Đời, Quản Trị Trạng Thái Hóa Đơn & Kiểm Toán Thuế (FR-INV-33 → FR-INV-38)
33. **FR-INV-33 — Máy Trạng Thái Hóa Đơn Chuẩn (State Machine):** Chuẩn hóa luồng: `Đã phát hành` -> `Hợp lệ` / `Đã duyệt` -> `Đã hủy` -> `Phục hồi`.
34. **FR-INV-34 — Quản Trị Viên Duyệt & Ký Số Điện Tử Hóa Đơn:** `action=approve` (`approveHoaDon`): cập nhật trạng thái `Đã duyệt` và ghi log tên Quản trị viên duyệt.
35. **FR-INV-35 — Quy Trình Hủy Hóa Đơn Sai Sót & Bảo Toàn Lịch Sử:** `action=cancel`: chuyển trạng thái `Đã hủy`, không xóa vật lý khỏi CSDL để bảo toàn dãy số chứng từ phục vụ kiểm toán thuế.
36. **FR-INV-36 — Phục Hồi Hóa Đơn Đã Hủy Khi Có Biên Bản Giải Trình:** `action=restore`: hoàn nguyên trạng thái hóa đơn về `Hợp lệ` khi có biên bản giải trình sai sót hợp lệ.
37. **FR-INV-37 — Quản Trị Viên Đính Chính Thông Tin Hành Chính Trên Hóa Đơn:** `action=edit` (`updateHoaDon`): cho phép cập nhật tên khách hàng, số điện thoại, email, địa chỉ, MST, CCCD khi có công văn đính chính.
38. **FR-INV-38 — Thao Tác Xóa Cực Đoan Có Kiểm Soát & Ràng Buộc Cascade:** `action=delete` (`deleteHoaDon`): dành riêng cho thanh lọc hóa đơn test ở môi trường staging, xóa chi tiết qua Cascade trong transaction ACID và ghi log cảnh báo.

#### Nhóm 7: Báo Cáo Doanh Thu, Đối Soát Kế Toán & Hiệu Năng Truy Vấn Batch Load (FR-INV-39 → FR-INV-44)
39. **FR-INV-39 — Báo Cáo Doanh Thu Tính Thuế Chuẩn Xác Bằng BigDecimal:** Hàm `getTotalRevenueBigDecimal` tính tổng doanh thu tính thuế từ CSDL, tự động loại trừ 100% các hóa đơn đã hủy.
40. **FR-INV-40 — Thống Kê Số Lượng Hóa Đơn Phục Vụ Quyết Toán Thuế:** Tổng hợp tức thời tổng số lượng hóa đơn, số lượng hợp lệ và số lượng đã hủy cho báo cáo tình hình sử dụng hóa đơn BC26/AC.
41. **FR-INV-41 — Bộ Lọc & Tìm Kiếm Đa Chiều Nhanh Chóng Cho Kế Toán:** Hàm `searchHoaDon(keyword)` tìm kiếm tức thì theo: Mã tra cứu, Số hóa đơn, Mã đơn hàng, Tên khách hàng, Số điện thoại người mua kết hợp bộ lọc trạng thái.
42. **FR-INV-42 — Tối Ưu Hiệu Năng: Batch Load Chi Tiết Hóa Đơn Triệt Tiêu N+1 Query:** Hàm `populateChiTietBatch` gom toàn bộ ID hóa đơn thực hiện 1 truy vấn SQL duy nhất nạp chi tiết hàng hóa, loại bỏ hoàn toàn N+1 query.
43. **FR-INV-43 — Ghi Nhật Ký Kiểm Toán Thuế Chuyên Biệt Trong LOG_HE_THONG:** Mọi thao tác Tạo mới, Duyệt, Hủy, Sửa, Phục hồi, Xóa đều tự động ghi nhật ký hệ thống kèm ID người thực hiện và bảng `HOA_DON`.
44. **FR-INV-44 — Disclaimer Pháp Lý & Miễn Trừ Trách Nhiệm Doanh Nghiệp:** Khắc ghi thông báo pháp lý chuẩn mực `SellerConfig.INVOICE_LEGAL_DISCLAIMER` trên mọi ấn phẩm hóa đơn và giao diện web.

#### Nhóm 8: Tương Tác Khách Hàng, Thông Báo & Chế Độ Xem Hóa Đơn Minh Bạch (FR-INV-45 → FR-INV-48)
45. **FR-INV-45 — Thông Báo Phát Hành Hóa Đơn Điện Tử Đơn Nhất Vào Hộp Thư Khách:** Tự động gửi duy nhất 1 thông báo chuẩn mực vào tài khoản khách hàng kèm đầy đủ Mẫu số, Ký hiệu, Số hóa đơn, Mã tra cứu và link xem trực tuyến.
46. **FR-INV-46 — Tra Cứu Lịch Sử Hóa Đơn Của Khách Hàng Tại Trang Tài Khoản:** Hàm `getHoaDonsByUserId` cung cấp danh sách đầy đủ toàn bộ hóa đơn thuộc quyền sở hữu của khách hàng.
47. **FR-INV-47 — Phòng Thủ Session & Xác Thực Quyền Xem Chi Tiết Hóa Đơn:** `InvoiceServlet` (`/order/invoice?id=...`) kiểm tra bảo mật, chặn xem chéo hóa đơn của tài khoản khác.
48. **FR-INV-48 — Hiển Thị Responsive Đa Thiết Bị & Tương Thích Mobile / Desktop:** Giao diện xem hóa đơn và cổng tra cứu tương thích hoàn hảo trên mọi kích thước màn hình thiết bị.

#### Nhóm 9: Hóa Đơn Điều Chỉnh, Thay Thế & Xuất Hàng Loạt Chuẩn Doanh Nghiệp (FR-INV-49 → FR-INV-50)
49. **FR-INV-49 — Xử Lý Hóa Đơn Điều Chỉnh & Hóa Đơn Thay Thế Theo Điều 19 NĐ 123:** Hỗ trợ quy trình nghiệp vụ lập hóa đơn thay thế cho hóa đơn đã hủy và hóa đơn điều chỉnh tăng/giảm giá trị tiền hàng, thuế suất.
50. **FR-INV-50 — Cơ Chế Xuất Hàng Loạt (Batch Export) & Lưu Trữ Dự Phòng Chứng Từ Điện Tử:** Cho phép Quản trị viên lọc và xuất hàng loạt tài liệu hóa đơn điện tử phục vụ lưu trữ kế toán và quyết toán thuế kỳ quý/năm an toàn bộ nhớ.

---

### PHẦN VI: MASTER FRS DANH MỤC & SẢN PHẨM TOÀN DIỆN (FR-PRD-01 → FR-PRD-40)

*Bao phủ Domain Models: `SanPham.java`, `HinhAnhSanPham.java`, `DanhMuc.java` — CSDL: `SAN_PHAM`, `HINH_ANH_SAN_PHAM`, `DANH_MUC`.*

#### Nhóm 1: Cấu Trúc Cây Danh Mục & Điều Hướng Hệ Thống (FR-PRD-01 → FR-PRD-08)
1. **FR-PRD-01 — Quản Lý Định Danh Danh Mục:** Mã danh mục `MaDanhMuc` kiểu INT khóa chính tự tăng, liên kết khóa ngoại với `SAN_PHAM.MaDanhMuc`.
2. **FR-PRD-02 — Độc Nhất Tên Danh Mục:** Tên danh mục `TenDanhMuc` NVARCHAR(100) không được để trống, chuẩn hóa khoảng trắng thừa, không trùng lặp.
3. **FR-PRD-03 — Mô Tả Nội Dung Danh Mục:** Trường `MoTa` NVARCHAR(255) lưu trữ định hướng phân khúc và đối tượng khách hàng của từng danh mục.
4. **FR-PRD-04 — Phân Cấp Danh Mục Cầu Lông:** Hỗ trợ danh mục tiêu chuẩn: Vợt Cầu Lông, Giày Cầu Lông, Quần Áo Cầu Lông, Phụ Kiện (Dây cước, quấn cán, bao vợt).
5. **FR-PRD-05 — Sinh Đường Dẫn SEO Thân Thiện (Category Slug):** Tự động chuyển đổi tên tiếng Việt có dấu sang URL slug không dấu hỗ trợ SEO.
6. **FR-PRD-06 — Toàn Vẹn Khóa Ngoại Khi Xóa Danh Mục:** Nghiêm cấm xóa cứng danh mục đang chứa sản phẩm liên kết; bắt buộc chuyển sản phẩm sang danh mục khác trước khi gỡ.
7. **FR-PRD-07 — Truy Vấn Danh Sách Danh Mục Tối Ưu:** `CategoryDAO.getAllCategories()` truy vấn chỉ mục index, kết nối connection pool giải phóng tài nguyên an toàn.
8. **FR-PRD-08 — Hiển Thị Điều Hướng Menu Đa Tầng:** Hiển thị cây danh mục trên Navbar trang chủ và Sidebar bộ lọc sản phẩm đồng bộ giao diện người dùng.

#### Nhóm 2: Thuộc Tính Kỹ Thuật Chuyên Sâu Vợt Cầu Lông (FR-PRD-09 → FR-PRD-16)
9. **FR-PRD-09 — Quản Lý Thương Hiệu Chính Hãng:** Thuộc tính `thuongHieu` phân loại chính xác các hãng hàng đầu thế giới: Yonex, Victor, Lining, Mizuno, Kumpoo.
10. **FR-PRD-10 — Phân Loại Lối Chơi Vợt Cầu Lông:** Thuộc tính `loaiVot` ghi nhận đặc tính vận hành: Tấn công uy lực (Head Heavy), Công thủ toàn diện (Even Balance), Phản tạt điều cầu (Head Light).
11. **FR-PRD-11 — Quản Lý Độ Cứng Thân Vợt:** Thuộc tính `doCung` phân loại: Dẻo (Flexible), Trung bình (Medium), Cứng (Stiff), Siêu cứng (Extra Stiff).
12. **FR-PRD-12 — Chất Liệu Cấu Trúc Khung & Thân Vợt:** Thuộc tính `chatLieu` mô tả vật liệu sợi carbon cao cấp: High Modulus Graphite, Nanocell Neo, Namd, Black Micro Core.
13. **FR-PRD-13 — Trọng Lượng & Chu Vi Cán Vợt:** Thuộc tính `trongLuong` ghi nhận theo tiêu chuẩn quốc tế: 3U-G5 (85-89g), 4U-G5 (80-84g), 5U-G6 (75-79g).
14. **FR-PRD-14 — Mức Căng Dây Cước Tối Đa:** Quy định thông số lực căng an toàn của khung vợt (từ 20 lbs đến 32 lbs).
15. **FR-PRD-15 — Bộ Lọc Đa Chiều Thuộc Tính Kỹ Thuật:** Cho phép người chơi lọc sản phẩm theo đồng thời nhiều tiêu chí (Hãng + Lối chơi + Trọng lượng + Giá tiền).
16. **FR-PRD-16 — Chuẩn Hóa Chuỗi Đại Diện toString() Cho Audit:** Phương thức `SanPham.toString()` xuất định dạng chuẩn `[Sản Phẩm ID: ...] Tên | Hãng | Giá | Tồn kho` phục vụ kiểm toán hệ thống.

#### Nhóm 3: Định Giá & Quản Lý Tiền Tệ BigDecimal (FR-PRD-17 → FR-PRD-24)
17. **FR-PRD-17 — Lưu Trữ Giá Niêm Yết Bằng BigDecimal:** Trường `gia` trong `SanPham` lưu trữ dưới dạng `BigDecimal`, mặc định `BigDecimal.ZERO`, nghiêm cấm giá trị âm.
18. **FR-PRD-18 — Làm Tròn Tiền Tệ Chuẩn Quốc Tế:** Phương thức `setGia(double)` sử dụng `BigDecimal.valueOf(gia).setScale(2, RoundingMode.HALF_UP)` triệt tiêu sai số dấu phẩy động.
19. **FR-PRD-19 — Khả Năng Tương Thích Ngược Double:** Hỗ trợ `getGiaAsDouble()` chuyển đổi an toàn cho các tác vụ tính toán nhanh và biểu đồ thống kê.
20. **FR-PRD-20 — Ranh Giới Giá Cực Đại & Cực Tiểu:** Giới hạn giá niêm yết từ 0 đồng đến 999.999.999 đồng; bác bỏ các giá trị tràn số hoặc không hợp lệ.
21. **FR-PRD-21 — Định Dạng Hiển Thị Tiền Tệ VNĐ:** Phương thức `getGiaFormatted()` định dạng dấu chấm phân cách hàng nghìn kèm hậu tố "đồng" (ví dụ: `1.250.000 đồng`).
22. **FR-PRD-22 — Quản Lý Giá Khuyến Mãi Flash Sale:** Tự động tính toán giá bán cuối cùng sau khi áp dụng chiết khấu Flash Sale hoặc Voucher giảm giá.
23. **FR-PRD-23 — Snapshot Giá Khi Xuất Hóa Đơn & Đơn Hàng:** Đóng băng đơn giá tại thời điểm giao dịch vào `CHI_TIET_DON_HANG` và `HOA_DON_CHI_TIET`, không bị ảnh hưởng khi giá niêm yết thay đổi sau này.
24. **FR-PRD-24 — Kiểm Tra Toàn Vẹn Số Học Giá Bán:** Đơn giá bán lẻ không được thấp hơn giá vốn nhập hàng trừ các chương trình xả kho được duyệt bởi Giám đốc.

#### Nhóm 4: Quản Trị Tồn Kho Khả Dụng & Chuỗi Cung Ứng (FR-PRD-25 → FR-PRD-32)
25. **FR-PRD-25 — Theo Dõi Tồn Kho Thời Gian Thực:** Trường `soLuongTon` INT ghi nhận chính xác số lượng sản phẩm vật lý còn lại trong kho.
26. **FR-PRD-26 — Khóa Đặt Hàng Khi Hết Hàng (Out of Stock):** Tự động vô hiệu hóa nút "Thêm vào giỏ" và "Mua ngay" khi `soLuongTon == 0`, hiển thị nhãn "Hết hàng".
27. **FR-PRD-27 — Giảm Trừ Tồn Kho Nguyên Tử Khi Đặt Hàng:** Giảm trừ `soLuongTon = soLuongTon - orderQuantity` ngay khi tạo đơn hàng thành công trong một database transaction.
28. **FR-PRD-28 — Hoàn Kho Tự Động Khi Đơn Hàng Bị Hủy:** Tự động cộng trả lại tồn kho nếu đơn hàng chuyển sang trạng thái `Cancelled` hoặc hết hạn thanh toán chuyển khoản.
29. **FR-PRD-29 — Ngưỡng Cảnh Báo Tồn Kho Tối Thiểu (Safety Stock):** Cảnh báo Quản trị viên trong bảng Dashboard khi tồn kho sản phẩm xuống dưới mức an toàn (<= 5 cây).
30. **FR-PRD-30 — Chống Bán Âm Kho (Overselling Prevention):** Kiểm tra điều kiện `WHERE SoLuongTon >= ?` trong câu lệnh SQL UPDATE để ngăn chặn tình huống race condition nhiều khách cùng mua món hàng cuối cùng.
31. **FR-PRD-31 — Đồng Bộ Dấu Thời Gian Cập Nhật:** Trường `ngayCapNhat` kiểu Timestamp tự động ghi nhận thời điểm biến động giá hoặc thay đổi thông số kho.
32. **FR-PRD-32 — Lịch Sử Nhập Xuất Kho Hàng:** Lưu vết mọi thao tác điều chỉnh tồn kho thủ công của Admin vào bảng `LOG_HE_THONG`.

#### Nhóm 5: Thư Viện Đa Ảnh & Trạng Thái Vòng Đời Sản Phẩm (FR-PRD-33 → FR-PRD-40)
33. **FR-PRD-33 — Quan Hệ 1-N Đa Hình Ảnh Sản Phẩm:** Bảng `HINH_ANH_SAN_PHAM` lưu trữ danh mục ảnh chi tiết của sản phẩm (ảnh mặt vợt, ảnh khung, ảnh cán cầm, ảnh tem chống giả).
34. **FR-PRD-34 — Cơ Chế Chỉ Định Ảnh Đại Diện Chính:** Trường `laAnhChinh` kiểu BOOLEAN chỉ định đúng 1 ảnh đại diện chính, tự động đồng bộ vào trường `SanPham.anhChinh`.
35. **FR-PRD-35 — Chuẩn Hóa Đường Dẫn Hình Ảnh Tuyệt Đối:** Đường dẫn ảnh `duongDanAnh` lưu trữ chuẩn hóa tương đối hoặc tuyệt đối, đảm bảo tải mượt mà trên Tomcat.
36. **FR-PRD-36 — Tối Ưu Hóa Tải Trang (Lazy Loading):** Tích hợp thuộc tính `loading="lazy"` cho toàn bộ danh sách hình ảnh sản phẩm nâng cao tốc độ tải trang.
37. **FR-PRD-37 — Vòng Đời Trạng Thái Sản Phẩm:** Trường `trangThai` kiểm soát 3 trạng thái nghiệp vụ: `Active` (Đang kinh doanh), `Hidden` (Tạm ẩn), `Discontinued` (Ngừng sản xuất).
38. **FR-PRD-38 — Ẩn Sản Phẩm Khỏi Công Cụ Tìm Kiếm:** Sản phẩm ở trạng thái `Hidden` hoặc `Discontinued` tự động bị loại khỏi danh mục trang chủ và kết quả tìm kiếm của khách hàng.
39. **FR-PRD-39 — Tìm Kiếm Toàn Văn (Full-text Search):** Hỗ trợ tìm kiếm nhanh theo tên sản phẩm, thương hiệu, lối chơi có đánh chỉ mục (Index) tăng tốc độ truy vấn.
40. **FR-PRD-40 — Chống Tấn Công SQL Injection Trong ProductDAO:** Toàn bộ truy vấn `ProductDAO` sử dụng `PreparedStatement` với tham số ràng buộc kiểu dữ liệu tuyệt đối.

---

### PHẦN VII: MASTER FRS GIỎ HÀNG & PIPELINE ĐẶT HÀNG (FR-CRT-01 → FR-CRT-30)

*Bao phủ Domain Models: `GioHang.java`, `CartItem.java`, `ChiTietGioHang.java` — CSDL: `GIO_HANG`, `CHI_TIET_GIO_HANG`.*

#### Nhóm 1: Kiến Trúc Giỏ Hàng Kép Dual-Cart (FR-CRT-01 → FR-CRT-08)
1. **FR-CRT-01 — Giỏ Hàng Phiên Khách Vãng Lai (Guest Session Cart):** Khách chưa đăng nhập lưu trữ giỏ hàng trong `HttpSession` thông qua danh sách đối tượng `CartItem`.
2. **FR-CRT-02 — Giỏ Hàng Bền Vững Người Dùng Định Danh (Persistent Member Cart):** Khách hàng đã đăng nhập lưu trữ giỏ hàng bền vững trong CSDL qua bảng `GIO_HANG` và `CHI_TIET_GIO_HANG`.
3. **FR-CRT-03 — Tự Động Khởi Tạo Giỏ Hàng Người Dùng:** Khi người dùng đăng ký hoặc đăng nhập lần đầu mà chưa có giỏ hàng, hệ thống tự động sinh bản ghi `GIO_HANG` gắn với `MaNguoiDung`.
4. **FR-CRT-04 — Dấu Thời Gian Khởi Tạo Giỏ Hàng:** Trường `ngayTao` ghi nhận chính xác thời điểm tạo giỏ hàng ban đầu.
5. **FR-CRT-05 — Định Danh Chi Tiết Giỏ Hàng:** Mã chi tiết giỏ hàng `MaChiTietGioHang` khóa chính tự tăng, quản lý liên kết cặp `(MaGioHang, MaSanPham)`.
6. **FR-CRT-06 — Đảm Bảo Tính Duy Nhất Cặp Sản Phẩm Trong Giỏ:** Mỗi sản phẩm chỉ xuất hiện 1 dòng duy nhất trong giỏ hàng; thao tác thêm cùng sản phẩm sẽ thực hiện cộng dồn `soLuong`.
7. **FR-CRT-07 — Phân Biệt Ngữ Cảnh Xử Lý Giỏ Hàng:** Hệ thống tự động nhận diện trạng thái phiên của người dùng để điều hướng xử lý giữa Session Cart và Database Cart.
8. **FR-CRT-08 — Toàn Vẹn Khóa Ngoại Giỏ Hàng:** Khi xóa tài khoản người dùng, giỏ hàng tương ứng tự động được giải phóng theo cơ chế `CASCADE`.

#### Nhóm 2: Tính Toán Chi Phí & Line Items (FR-CRT-09 → FR-CRT-15)
9. **FR-CRT-09 — Tính Toán Thành Tiền Từng Mặt Hàng (Line Item Total):** Phương thức `CartItem.getTotalPrice()` tính: $\text{Đơn Giá} \times \text{Số Lượng}$ bằng `BigDecimal` chuẩn xác với `RoundingMode.HALF_UP`.
10. **FR-CRT-10 — An Toàn Dữ Liệu Null Trong CartItem:** Khi `product` hoặc `product.getGia()` là null, `CartItem.getTotalPrice()` trả về `BigDecimal.ZERO` an toàn, chống ngoại lệ NullPointerException.
11. **FR-CRT-11 — Định Dạng Tiền Tệ Dòng Hàng:** Phương thức `CartItem.getTotalPriceFormatted()` hiển thị định dạng chuẩn VNĐ có dấu chấm phân cách hàng nghìn.
12. **FR-CRT-12 — Tính Tổng Giá Trị Giỏ Hàng (Subtotal):** Tổng tiền hàng của toàn bộ giỏ hàng là tổng thành tiền của tất cả các `CartItem` hợp lệ.
13. **FR-CRT-13 — Định Dạng Số Tiền Lớn Trong Giỏ:** Hỗ trợ hiển thị chính xác các giá trị giỏ hàng giá trị cao (lên đến hàng trăm triệu đồng) không bị tràn giao diện.
14. **FR-CRT-14 — Tính Toán Tạm Tính Trước Thuế & Phí Vận Chuyển:** Giỏ hàng hiển thị rõ tiền hàng gốc, tiền giảm giá từ Voucher, phí giao hàng dự kiến và tổng thanh toán.
15. **FR-CRT-15 — Khởi Tạo Linh Hoạt Đối Tượng CartItem:** Cung cấp cả constructor có tham số và constructor không tham số hỗ trợ JavaBeans introspection và serialization.

#### Nhóm 3: Hợp Nhất Giỏ Hàng Khi Đăng Nhập (Cart Merge) (FR-CRT-16 → FR-CRT-22)
16. **FR-CRT-16 — Thuật Toán Hợp Nhất Giỏ Hàng Tự Động:** Khi khách vãng lai đăng nhập tài khoản, toàn bộ sản phẩm đang chọn trong Session Cart tự động được hợp nhất vào Database Cart.
17. **FR-CRT-17 — Cộng Dồn Số Lượng Mặt Hàng Trùng Khớp:** Nếu sản phẩm trong Session đã có trong Database Cart, hệ thống thực hiện phép cộng số lượng: $\text{Số Lượng Mới} = \text{Số Lượng Cũ} + \text{Số Lượng Session}$.
18. **FR-CRT-18 — Thêm Mới Mặt Hàng Chưa Tồn Tại:** Nếu sản phẩm trong Session chưa có trong Database Cart, hệ thống chèn một bản ghi mới vào `CHI_TIET_GIO_HANG`.
19. **FR-CRT-19 — Kiểm Soát Giới Hạn Tồn Kho Khi Hợp Nhất:** Nếu số lượng cộng dồn vượt quá tồn kho khả dụng `soLuongTon`, hệ thống tự động gán số lượng bằng `soLuongTon` và thông báo cho người dùng.
20. **FR-CRT-20 — Xóa Rỗng Giỏ Session Sau Khi Hợp Nhất:** Sau khi hoàn tất lưu trữ vào CSDL, giỏ hàng trên Session được dọn dẹp tránh ghi nhận trùng lặp.
21. **FR-CRT-21 — Đồng Bộ Giỏ Hàng Trên Đa Thiết Bị:** Khách hàng đăng nhập trên máy tính và điện thoại đều nhìn thấy cùng một giỏ hàng đồng nhất từ CSDL.
22. **FR-CRT-22 — Xử Lý Xung Đột Dữ Liệu Khi Thay Đổi Giá:** Nếu sản phẩm trong giỏ bị thay đổi giá trong lúc chờ thanh toán, hệ thống hiển thị thông báo cập nhật giá mới nhất.

#### Nhóm 4: Thao Tác Cập Nhật & Giải Phóng Giỏ Hàng (FR-CRT-23 → FR-CRT-30)
23. **FR-CRT-23 — Cập Nhật Số Lượng Realtime Qua Ajax:** Khách hàng tăng/giảm hoặc nhập số lượng trực tiếp trên trang `/cart`, giao diện cập nhật ngay lập tức không tải lại toàn trang.
24. **FR-CRT-24 — Ràng Buộc Số Lượng Tối Thiểu:** Số lượng đặt mua cho mỗi sản phẩm tối thiểu là 1; thao tác giảm từ 1 xuống sẽ kích hoạt xác nhận xóa khỏi giỏ.
25. **FR-CRT-25 — Ràng Buộc Số Lượng Tối Đa Trên Mỗi Đơn:** Giới hạn tối đa 50 đơn vị cho mỗi mặt hàng trên một lần đặt để chống hành vi đầu cơ hoặc gom hàng bất thường.
26. **FR-CRT-26 — Xóa Từng Mặt Hàng Khỏi Giỏ:** Cung cấp chức năng xóa từng dòng hàng cụ thể khỏi giỏ, cập nhật lại tổng tiền ngay lập tức.
27. **FR-CRT-27 — Làm Rỗng Toàn Bộ Giỏ Hàng (Clear Cart):** Cho phép người dùng xóa nhanh tất cả mặt hàng khỏi giỏ hàng chỉ bằng một cú nhấp chuột.
28. **FR-CRT-28 — Tự Động Xóa Giỏ Sau Khi Đặt Hàng Thành Công:** Ngay khi đơn hàng được ghi nhận thành công, toàn bộ chi tiết giỏ hàng tương ứng tự động được dọn dẹp.
29. **FR-CRT-29 — Hiển Thị Huy Hiệu Số Lượng Giỏ Hàng (Cart Badge):** Biểu tượng giỏ hàng trên Header luôn hiển thị số lượng mặt hàng hiện tại theo thời gian thực.
30. **FR-CRT-30 — Kiểm Tra Mã Nguồn CartDAO:** Đảm bảo `CartDAO.java` triển khai đầy đủ các phương thức truy vấn và cập nhật bảng `GIO_HANG` và `CHI_TIET_GIO_HANG` an toàn kết nối.

---

### PHẦN VIII: MASTER FRS KHUYẾN MÃI, BANNER & YÊU THÍCH (FR-MKT-01 → FR-MKT-40)

*Bao phủ Domain Models: `MaGiamGia.java`, `Banner.java`, `SanPhamYeuThich.java` — CSDL: `MA_GIAM_GIA`, `BANNER`, `SAN_PHAM_YEU_THICH`.*

#### Nhóm 1: Động Cơ Mã Giảm Giá & Định Dạng Code (FR-MKT-01 → FR-MKT-08)
1. **FR-MKT-01 — Chuẩn Hóa Mã Code Giảm Giá:** Mã code `maCode` VARCHAR(50) tự động chuyển sang chữ hoa (uppercase), loại bỏ ký tự đặc biệt nguy hiểm và khoảng trắng.
2. **FR-MKT-02 — Phân Loại Giảm Giá Tiền Mặt & Phần Trăm:** Trường `loaiGiamGia` phân biệt rõ ràng: 0 = Giảm theo tiền mặt cố định (VNĐ), 1 = Giảm theo tỷ lệ phần trăm (%).
3. **FR-MKT-03 — Ràng Buộc Giá Trị Giảm Phần Trăm:** Nếu `loaiGiamGia == 1`, giá trị `giaTriGiam` phải thỏa mãn $0 < \text{giaTriGiam} \le 100$.
4. **FR-MKT-04 — Ràng Buộc Giá Trị Giảm Tiền Mặt:** Nếu `loaiGiamGia == 0`, giá trị `giaTriGiam` phải lớn hơn 0 đồng và không được vượt quá tổng giá trị đơn hàng.
5. **FR-MKT-05 — Quản Lý Giới Hạn Lượt Sử Dụng (Usage Quota):** Trường `soLuongDung` INT ghi nhận số lượt áp dụng còn lại của mã giảm giá.
6. **FR-MKT-06 — Giảm Trừ Số Lượng Dùng Nguyên Tử:** Khi đơn hàng thanh toán thành công, số lượng dùng tự động giảm trừ `soLuongDung = soLuongDung - 1`.
7. **FR-MKT-07 — Tự Động Hết Hiệu Lực Khi Hết Lượt:** Khi `soLuongDung <= 0`, mã giảm giá tự động không thể áp dụng thêm, chuyển sang trạng thái hết hạn.
8. **FR-MKT-08 — Chống Sử Dụng Lặp Lại Mã 1 Khách 1 Lần:** Mỗi tài khoản khách hàng chỉ được áp dụng 1 mã khuyến mãi một lần đối với các chiến dịch ưu đãi đặc biệt.

#### Nhóm 2: Quản Lý Flash Sale & Cửa Sổ Thời Gian (FR-MKT-09 → FR-MKT-18)
9. **FR-MKT-09 — Cờ Nhận Diện Chiến Dịch Flash Sale:** Trường `isFlashSale` kiểu BOOLEAN xác định mã khuyến mãi thuộc chương trình Flash Sale giờ vàng.
10. **FR-MKT-10 — Mốc Thời Gian Bắt Đầu Flash Sale:** Trường `ngayBatDau` Timestamp ghi nhận thời điểm mở cổng khuyến mãi.
11. **FR-MKT-11 — Mốc Thời Gian Kết Thúc Flash Sale:** Trường `ngayHetHan` Timestamp ghi nhận thời điểm đóng cổng khuyến mãi.
12. **FR-MKT-12 — Kiểm Tra Trạng Thái Đã Bắt Đầu (`isStarted`):** Phương thức `isStarted()` so sánh thời gian hiện tại của hệ thống với `ngayBatDau`.
13. **FR-MKT-13 — Kiểm Tra Trạng Thái Đã Hết Hạn (`isExpired`):** Phương thức `isExpired()` so sánh thời gian hiện tại với `ngayHetHan`.
14. **FR-MKT-14 — Xác Định Hiệu Lực Hoạt Động (`isActive`):** Phương thức `isActive()` chỉ trả về `true` khi hội đủ 3 điều kiện: Đã bắt đầu + Chưa hết hạn + Còn lượt sử dụng (`soLuongDung > 0`).
15. **FR-MKT-15 — Trạng Thái Văn Bản Đa Ngữ Cảnh (`getStatusText`):**
    - Đối với Flash Sale: trả về chính xác `"Chưa bắt đầu"`, `"Đang diễn ra"`, hoặc `"Đã kết thúc"`.
    - Đối với Voucher thường: trả về `"Còn hạn"` hoặc `"Hết hạn"`.
16. **FR-MKT-16 — Đồng Hồ Đếm Ngược Countdown Realtime:** Giao diện hiển thị bộ đếm ngược thời gian còn lại của Flash Sale (Giờ : Phút : Giây).
17. **FR-MKT-17 — Khóa Áp Dụng Khi Chiến Dịch Chưa Mở Hoặc Đã Đóng:** Hệ thống từ chối áp dụng mã Flash Sale nếu thời điểm checkout nằm ngoài khoảng `[ngayBatDau, ngayHetHan]`.
18. **FR-MKT-18 — Hoàn Lượt Mã Giảm Giá Khi Hủy Đơn:** Nếu đơn hàng có sử dụng mã bị hủy bởi khách hàng hoặc quản trị viên, số lượt `soLuongDung` tự động được hoàn lại +1.

#### Nhóm 3: Hệ Thống Banner Truyền Thông & Tiếp Thị (FR-MKT-19 → FR-MKT-28)
19. **FR-MKT-19 — Quản Lý Định Danh Banner:** Bảng `BANNER` với khóa chính `id` tự tăng quản lý toàn bộ hình ảnh quảng bá trên trang chủ.
20. **FR-MKT-20 — Tiêu Đề Banner Tiếp Thị:** Trường `title` lưu trữ tên chiến dịch truyền thông (ví dụ: "Khai Xuân Đắc Lộc 2026").
21. **FR-MKT-21 — Đường Dẫn Hình Ảnh Banner:** Trường `imageUrl` lưu trữ URL ảnh độ phân giải cao chuẩn tỷ lệ hiển thị Banner Hero 16:9 hoặc 21:9.
22. **FR-MKT-22 — Liên Kết Điều Hướng Đích:** Trường `link` chứa URL chuyển hướng khi người dùng nhấp vào banner (danh mục, sản phẩm chi tiết, sự kiện).
23. **FR-MKT-23 — Bật Tắt Trạng Thái Kích Hoạt (`active`):** Trường `active` kiểu BOOLEAN cho phép Quản trị viên bật/tắt hiển thị banner tức thì mà không cần xóa dữ liệu.
24. **FR-MKT-24 — Sắp Xếp Thứ Tự Trình Chiếu (Carousel Order):** Hỗ trợ cấu hình thứ tự ưu tiên xuất hiện của các slide ảnh trên trang chủ.
25. **FR-MKT-25 — Tự Động Chuyển Slide Mượt Mà:** Carousel banner tự động chuyển động sau mỗi 5 giây kèm hiệu ứng chuyển cảnh mượt mà.
26. **FR-MKT-26 — Tương Thích Responsive Mobile & Desktop:** Banner tự động căn chỉnh kích thước hiển thị hoàn hảo trên cả màn hình điện thoại và máy tính để bàn.
27. **FR-MKT-27 — Quản Lý CRUD Banner Trong Admin:** Quản trị viên có toàn quyền thêm mới, cập nhật hình ảnh, sửa đường dẫn và xóa banner tại `/admin/banners`.
28. **FR-MKT-28 — Kiểm Tra Mã Nguồn BannerDAO:** Đảm bảo `BannerDAO.java` thao tác an toàn với bảng `BANNER` trong CSDL.

#### Nhóm 4: Danh Sách Sản Phẩm Yêu Thích Wishlist (FR-MKT-29 → FR-MKT-40)
29. **FR-MKT-29 — Bảng Quan Hệ Sản Phẩm Yêu Thích:** Bảng `SAN_PHAM_YEU_THICH` liên kết cặp khóa ngoại `MaNguoiDung` và `MaSanPham`.
30. **FR-MKT-30 — Định Danh Bản Ghi Yêu Thích:** Mã yêu thích `MaYeuThich` INT IDENTITY(1,1) khóa chính duy nhất.
31. **FR-MKT-31 — Dấu Thời Gian Thêm Yêu Thích:** Trường `ngayThem` Timestamp ghi nhận chính xác thời điểm khách hàng bấm thích sản phẩm.
32. **FR-MKT-32 — Cơ Chế Toggle Thêm / Bỏ Yêu Thích:** Cung cấp API Ajax: nếu sản phẩm chưa có trong danh sách thì Thêm mới, nếu đã có thì Xóa khỏi danh sách.
33. **FR-MKT-33 — Thực Thể Sản Phẩm Mở Rộng Liên Kết:** Đối tượng `SanPhamYeuThich` chứa trường `sanPham` kiểu `SanPham` để hiển thị trực tiếp thông tin sản phẩm trên giao diện yêu thích.
34. **FR-MKT-34 — Hiển Thị Tên Người Dùng Liên Kết:** Chứa thuộc tính `tenNguoiDung` phục vụ báo cáo thống kê mức độ quan tâm của từng khách hàng trong CRM.
35. **FR-MKT-35 — Chống Thêm Trùng Lặp Cặp (User, Product):** Ràng buộc UNIQUE hoặc kiểm tra tồn tại trước khi chèn vào `SAN_PHAM_YEU_THICH`.
36. **FR-MKT-36 — Chuyển Nhanh Sản Phẩm Yêu Thích Sang Giỏ Hàng:** Cung cấp nút "Thêm vào giỏ hàng" trực tiếp từ trang danh sách yêu thích của khách hàng.
37. **FR-MKT-37 — Hiển Thị Trạng Thái Trái Tim Realtime:** Nút hình trái tim trên thẻ sản phẩm tự động sáng đỏ nếu sản phẩm đã nằm trong Wishlist của người dùng hiện tại.
38. **FR-MKT-38 — Yêu Cầu Đăng Nhập Khi Dùng Wishlist:** Người dùng chưa đăng nhập bấm nút yêu thích sẽ được điều hướng lịch sự đến trang đăng nhập kèm thông báo.
39. **FR-MKT-39 — Thống Kê Top Sản Phẩm Được Yêu Thích Nhất:** Admin có thể theo dõi danh sách các mặt hàng có lượt yêu thích cao nhất để lên kế hoạch nhập kho.
40. **FR-MKT-40 — Kiểm Tra Mã Nguồn SanPhamYeuThichDAO:** Đảm bảo `SanPhamYeuThichDAO.java` truy vấn và lưu vết chính xác theo đúng schema CSDL.

---

### PHẦN IX: MASTER FRS ĐÁNH GIÁ, TIN TỨC, LIÊN HỆ & THÔNG BÁO (FR-ENG-01 → FR-ENG-40)

*Bao phủ Domain Models: `DanhGia.java`, `TinTuc.java`, `LienHe.java`, `ThongBao.java` — CSDL: `DANH_GIA`, `TIN_TUC`, `LIEN_HE`, `THONG_BAO`.*

#### Nhóm 1: Hệ Thống Đánh Giá & Xếp Hạng Sao (FR-ENG-01 → FR-ENG-10)
1. **FR-ENG-01 — Bảng Đánh Giá Khách Hàng:** Bảng `DANH_GIA` lưu trữ phản hồi của người mua gắn với `MaNguoiDung` và `MaSanPham`.
2. **FR-ENG-02 — Thang Điểm Đánh Giá 1 Đến 5 Sao:** Trường `soDiemDanhGia` INT bị chặn ranh giới nghiêm ngặt trong khoảng $[1, 5]$.
3. **FR-ENG-03 — Nội Dung Bình Luận Khách Hàng:** Trường `binhLuan` NVARCHAR(1000) lưu nhận xét thực tế về cảm giác cầm vợt, độ nảy và chất lượng gia công.
4. **FR-ENG-04 — Dấu Thời Gian Gửi Đánh Giá:** Trường `ngayGuiDanhGia` ghi nhận thời điểm đăng bình luận chính xác đến từng giây.
5. **FR-ENG-05 — Bảo Mật Quyền Riêng Tư Tên Người Đánh Giá:** Phương thức `toString()` hiển thị `tenNguoiDung` hoặc ẩn danh thành `#MaNguoiDung` bảo vệ dữ liệu cá nhân.
6. **FR-ENG-06 — Điều Kiện Đánh Giá (Verified Purchase):** Chỉ cho phép khách hàng đã mua sản phẩm và đơn hàng ở trạng thái `Delivered` mới được đăng đánh giá.
7. **FR-ENG-07 — Tính Điểm Sao Trung Bình Sản Phẩm:** Tự động tính trung bình cộng điểm sao của tất cả đánh giá để hiển thị trên giao diện thẻ sản phẩm.
8. **FR-ENG-08 — Kiểm Duyệt Nội Dung Bình Luận:** Quản trị viên có quyền kiểm duyệt, ẩn hoặc xóa bình luận chứa từ ngữ thô tục, quảng cáo rác.
9. **FR-ENG-09 — Chống Spam Đánh Giá Nhiều Lần:** Mỗi khách hàng chỉ được đánh giá tối đa 1 lần cho mỗi sản phẩm trên mỗi đơn hàng đã mua.
10. **FR-ENG-10 — Kiểm Tra Mã Nguồn ReviewDAO:** Đảm bảo `ReviewDAO.java` truy vấn và ghi nhận đánh giá an toàn, không có lỗ hổng SQL Injection.

#### Nhóm 2: CMS Tin Tức Thể Thao & Kiến Thức Cầu Lông (FR-ENG-11 → FR-ENG-20)
11. **FR-ENG-11 — Bảng Quản Trị Bài Viết Tin Tức:** Bảng `TIN_TUC` quản lý các bài viết cẩm nang cầu lông, kỹ thuật thi đấu và tin tức sản phẩm mới.
12. **FR-ENG-12 — Tiêu Đề Bài Viết Chuẩn SEO:** Trường `tieuDe` NVARCHAR(255) bắt buộc không được để trống, chuẩn hóa định dạng.
13. **FR-ENG-13 — Nội Dung Bài Viết Đa Phương Tiện:** Trường `noiDung` NTEXT lưu trữ nội dung định dạng phong phú (Rich Text/HTML), chèn ảnh minh họa.
14. **FR-ENG-14 — Ảnh Bìa Đại Diện Tin Tức:** Trường `hinhAnh` lưu đường dẫn ảnh bìa bài viết độ phân giải cao phục vụ hiển thị danh sách tin.
15. **FR-ENG-15 — Định Danh Tác Giả Bài Viết:** Trường `tacGia` liên kết mã người dùng của Admin/Biên tập viên, hiển thị `tenTacGia`.
16. **FR-ENG-16 — Bộ Đếm Lượt Xem An Toàn (View Counter):** Trường `luotXem` INT tự động tăng +1 mỗi khi có độc giả xem bài viết, phòng ngừa click tặc.
17. **FR-ENG-17 — Trạng Thái Xuất Bản Tin Tức:** Trường `trangThai` kiểu BOOLEAN kiểm soát: `true` = Xuất bản công khai, `false` = Bản nháp/Tạm ẩn.
18. **FR-ENG-18 — Dấu Thời Gian Phát Hành Bài Viết:** Trường `ngayDang` Timestamp ghi nhận ngày giờ xuất bản bài viết để sắp xếp theo thời gian mới nhất.
19. **FR-ENG-19 — Phân Trang & Tìm Kiếm Bài Viết Tin Tức:** Hỗ trợ xem danh sách tin tức theo phân trang (Pagination) và tìm kiếm bài viết theo từ khóa tiêu đề.
20. **FR-ENG-20 — Kiểm Tra Mã Nguồn TinTucDAO:** Đảm bảo `TinTucDAO.java` thao tác chuẩn xác với bảng `TIN_TUC` trong CSDL.

#### Nhóm 3: Tiếp Nhận & Xử Lý Yêu Cầu Liên Hệ (FR-ENG-21 → FR-ENG-30)
21. **FR-ENG-21 — Bảng Tiếp Nhận Yêu Cầu Khách Hàng:** Bảng `LIEN_HE` tiếp nhận các phản ánh, yêu cầu tư vấn kỹ thuật hoặc khiếu nại của khách hàng.
22. **FR-ENG-22 — Thông Tin Người Gửi Liên Hệ:** Bắt buộc nhập đầy đủ họ tên `hoTen`, số điện thoại `soDienThoai` và địa chỉ `email`.
23. **FR-ENG-23 — Chủ Đề Cần Hỗ Trợ:** Trường `chuDeCanHoTro` phân loại mục đích: Tư vấn chọn vợt, Khiếu nại bảo hành, Hỗ trợ thanh toán, Góp ý dịch vụ.
24. **FR-ENG-24 — Nội Dung Chi Tiết Thắc Mắc:** Trường `noiDungChiTiet` NVARCHAR(1000) lưu trữ trọn vẹn câu hỏi của khách hàng.
25. **FR-ENG-25 — Trạng Thái Xử Lý Yêu Cầu (`trangThai`):** Kiểm soát 2 trạng thái xử lý: `false` = Chờ xử lý (Cho xu ly), `true` = Đã xử lý (Da xu ly).
26. **FR-ENG-26 — Dấu Thời Gian Tiếp Nhận Yêu Cầu:** Trường `ngayTao` ghi nhận chính xác thời điểm khách hàng gửi biểu mẫu liên hệ.
27. **FR-ENG-27 — Định Dạng Hiển Thị toString() Kiểm Toán:** Phương thức `LienHe.toString()` hiển thị định dạng chuẩn `[Lien He ID: ...] Người gửi | SĐT | Trạng thái`.
28. **FR-ENG-28 — Quản Trị Yêu Cầu Trong Màn Hình Admin:** Quản trị viên theo dõi danh sách yêu cầu chờ xử lý tại `/admin/contacts`, đánh dấu hoàn thành sau khi gọi điện/email cho khách.
29. **FR-ENG-29 — Gửi Email Xác Nhận Tiếp Nhận Tự Động:** Tự động gửi thư phản hồi tự động thông báo hệ thống đã tiếp nhận yêu cầu và sẽ liên hệ trong 24 giờ.
30. **FR-ENG-30 — Kiểm Tra Mã Nguồn ContactDAO:** Đảm bảo `ContactDAO.java` truy vấn và cập nhật trạng thái liên hệ an toàn.

#### Nhóm 4: Trung Tâm Thông Báo Đa Kênh (FR-ENG-31 → FR-ENG-40)
31. **FR-ENG-31 — Bảng Lưu Trữ Thông Báo Đa Kênh:** Bảng `THONG_BAO` lưu trữ thông báo in-app gửi đến từng tài khoản khách hàng `MaNguoiDung`.
32. **FR-ENG-32 — Tiêu Đề & Nội Dung Tóm Tắt:** Trường `tieuDe` và `noiDung` chứa thông tin súc tích giúp người dùng nắm bắt biến động tài khoản tức thì.
33. **FR-ENG-33 — Phân Loại Kênh Thông Báo Chuẩn Doanh Nghiệp:**
    - `ORDER`: Thông báo trạng thái đơn hàng (Đã xác nhận, Đang giao, Đã giao thành công).
    - `PAYMENT`: Thông báo biến động tài chính (Đã thanh toán, Nhận hoàn tiền).
    - `PROMOTION`: Thông báo khuyến mãi (Flash Sale giờ vàng, Voucher VIP độc quyền).
    - `SYSTEM`: Thông báo kỹ thuật (Bảo trì hệ thống, Cảnh báo bảo mật mật khẩu).
34. **FR-ENG-34 — Liên Kết Điều Hướng Sâu (Deep Linking):** Trường `lienKet` lưu URL đích để khi người dùng bấm vào thông báo sẽ chuyển ngay đến trang liên quan.
35. **FR-ENG-35 — Trạng Thái Đã Đọc (`daDoc`):** Mặc định `daDoc = false` khi mới tạo, tự động chuyển sang `true` khi khách hàng nhấp xem thông báo.
36. **FR-ENG-36 — Đếm Số Lượng Thông Báo Chưa Đọc:** Truy vấn nhanh số lượng thông báo có `daDoc == false` để hiển thị trên huy hiệu chuông thông báo (Bell Badge).
37. **FR-ENG-37 — Đánh Dấu Đã Đọc Toàn Bộ (Mark All As Read):** Cho phép người dùng chuyển trạng thái toàn bộ thông báo sang đã đọc chỉ bằng một thao tác.
38. **FR-ENG-38 — Dấu Thời Gian Sinh Thông Báo:** Trường `ngayTao` ghi nhận thời điểm phát sinh để sắp xếp thông báo mới nhất lên trên.
39. **FR-ENG-39 — Tự Động Dọn Dẹp Thông Báo Cũ Quá Hạn:** Định kỳ dọn dẹp các thông báo khuyến mãi cũ hơn 90 ngày tối ưu hóa dung lượng cơ sở dữ liệu.
40. **FR-ENG-40 — Kiểm Tra Mã Nguồn ThongBaoDAO:** Đảm bảo `ThongBaoDAO.java` thao tác an toàn với bảng `THONG_BAO` trong CSDL.

---

### PHẦN X: MASTER FRS AUDIT LOG, CRM AGGREGATION & AI COPILOT (FR-SYS-01 → FR-SYS-30)

*Bao phủ Domain Models: `LogHeThong.java`, `CustomerProductSummary.java`, `AICopilotResponse.java`, `ConversationContext.java` — CSDL: `LOG_HE_THONG`.*

#### Nhóm 1: Nhật Ký Kiểm Toán & Truy Vết Hệ Thống (FR-SYS-01 → FR-SYS-08)
1. **FR-SYS-01 — Bảng Ghi Nhận Kiểm Toán Bảo Mật:** Bảng `LOG_HE_THONG` ghi nhận mọi hành vi quản trị, giao dịch tài chính và biến động dữ liệu cốt lõi.
2. **FR-SYS-02 — Định Danh Người Thực Hiện (`maNguoiDung`):** Lưu trữ ID của người dùng thao tác; cho phép giá trị `null` đối với các tác vụ chạy ngầm tự động của hệ thống (Cron jobs).
3. **FR-SYS-03 — Mô Tả Hành Động Chuẩn Hóa (`hanhDong`):** Ghi rõ loại thao tác: `LOGIN_SUCCESS`, `UPDATE_ORDER_STATUS`, `EXPORT_INVOICE_DOCX`, `RESET_PASSWORD`.
4. **FR-SYS-04 — Bảng Dữ Liệu Bị Tác Động (`bangTacDong`):** Lưu tên bảng cơ sở dữ liệu bị thay đổi: `DON_HANG`, `HOA_DON`, `NGUOI_DUNG`, `MA_GIAM_GIA`.
5. **FR-SYS-05 — Dấu Thời Gian Bất Biến Của Nhật Ký:** Trường `thoiGian` ghi nhận thời gian máy chủ tại thời điểm phát sinh hành vi, nghiêm cấm chỉnh sửa.
6. **FR-SYS-06 — Tính Toàn Vẹn & Bất Biến Của Dữ Liệu Log:** Bảng `LOG_HE_THONG` chỉ cho phép thao tác `INSERT` và `SELECT`, nghiêm cấm lệnh `UPDATE` sửa đổi log kiểm toán.
7. **FR-SYS-07 — Xem & Lọc Nhật Ký Trong Quản Trị:** Quản trị viên xem nhật ký hệ thống, tìm kiếm theo tên người dùng, thời gian và bảng tác động tại `/admin/audit-logs`.
8. **FR-SYS-08 — Kiểm Tra Mã Nguồn LogHeThongDAO:** Đảm bảo `LogHeThongDAO.java` ghi nhật ký bất đồng bộ không làm chậm luồng xử lý giao diện người dùng.

#### Nhóm 2: Tổng Hợp Chi Tiêu Sản Phẩm Customer 360 (FR-SYS-09 → FR-SYS-16)
9. **FR-SYS-09 — Đối Tượng Tổng Hợp Dữ Liệu Chi Tiêu Khách Hàng:** Lớp `CustomerProductSummary` đại diện cho thống kê chi tiêu của từng khách hàng theo từng dòng sản phẩm cụ thể.
10. **FR-SYS-10 — Kế Thừa AbstractList Hỗ Trợ Dual Compatibility:** Kế thừa `AbstractList<Object>` đảm bảo tương thích ngược 100% với cú pháp truy cập chỉ mục của JSP EL (`entry.value[i]`).
11. **FR-SYS-11 — Quy Ước Chỉ Mục Tuyệt Đối Của AbstractList:**
    - Index 0: `soLuong` (Tổng số lượng đã mua).
    - Index 1: `tongThanhTien` (Tổng tiền chi tiêu bằng `BigDecimal`).
    - Index 2: `donGia` (Đơn giá trung bình).
    - Index 3: `tenSanPham` (Tên sản phẩm).
    - Index 4: `maSanPham` (Mã sản phẩm).
    - Index 5: `donViTinh` (Đơn vị tính sản phẩm, mặc định "—").
12. **FR-SYS-12 — Độ Dài Cố Định Danh Sách Size 6:** Phương thức `size()` trả về chính xác 6 phần tử tương ứng với 6 chỉ mục dữ liệu.
13. **FR-SYS-13 — Phương Thức Tương Thích getValue():** Cung cấp `getValue()` trả về mảng `Object[]` phục vụ xuất báo cáo và mapping dữ liệu legacy.
14. **FR-SYS-14 — Cộng Dồn Số Lượng & Thành Tiền Linh Hoạt:** Cung cấp `addSoLuong(long qty)` và `addTongThanhTien(BigDecimal amount)` phục vụ thuật toán tổng hợp nhóm (Grouping).
15. **FR-SYS-15 — An Toàn Dữ Liệu Null Trong Đơn Giá & Tổng Tiền:** Tự động gán `BigDecimal.ZERO` nếu các tham số tiền tệ truyền vào là null.
16. **FR-SYS-16 — Báo Cáo Top Sản Phẩm Mua Nhiều Trong Hồ Sơ Khách Hàng:** Hiển thị trực tiếp biểu đồ và danh sách sản phẩm yêu thích nhất của khách hàng trên giao diện Customer 360°.

#### Nhóm 3: Trợ Lý Ảo Thông Minh AI Copilot (FR-SYS-17 → FR-SYS-23)
17. **FR-SYS-17 — Đối Tượng Phản Hồi AI Chuẩn Hóa:** Lớp `AICopilotResponse` chuẩn hóa thông điệp phản hồi từ động cơ AI Badminton Copilot.
18. **FR-SYS-18 — Nội Dung Phản Hồi Văn Bản Tự Nhiên (`reply`):** Chứa câu trả lời tư vấn kỹ thuật chọn vợt, tra cứu đơn hàng và giải đáp chính sách bán hàng.
19. **FR-SYS-19 — Nhận Diện Ý Định Người Dùng (`intent`):** Phân loại ý định thông minh: `SEARCH_PRODUCT`, `TRACK_ORDER`, `INVOICE_INQUIRY`, `RECOMMEND_RACKET`.
20. **FR-SYS-20 — Điều Hướng Hành Động Thông Minh (`actionType`):** Quy định các loại hành vi phản hồi: `NONE`, `NAVIGATE` (chuyển trang), `FILTER` (lọc sản phẩm), `OPEN_MODAL`.
21. **FR-SYS-21 — Đường Dẫn & Nhãn Hành Động:** Chứa `actionUrl` và `actionLabel` tạo nút bấm tương tác nhanh trực tiếp trong khung chat AI.
22. **FR-SYS-22 — Danh Sách Gợi Ý Câu Hỏi Tiếp Theo (`suggestions`):** Cung cấp mảng gợi ý câu hỏi liên quan giúp người dùng tiếp tục cuộc trò chuyện mượt mà.
23. **FR-SYS-23 — Lưu Trữ Siêu Dữ Liệu Mở Rộng (`metadata`):** Sử dụng `Map<String, Object>` lưu trữ điểm tin cậy (confidence score) và dữ liệu sản phẩm gợi ý.

#### Nhóm 4: Quản Lý Ngữ Cảnh Hội Thoại Đa Tầng (FR-SYS-24 → FR-SYS-30)
24. **FR-SYS-24 — Đối Tượng Lưu Vết Ngữ Cảnh Trực Tuyến:** Lớp `ConversationContext` lưu trữ trạng thái người dùng đang xem trang nào trên website để AI tư vấn trúng đích.
25. **FR-SYS-25 — Hỗ Trợ Tuần Tự Hóa Serializable:** `ConversationContext` cài đặt `Serializable` kèm `serialVersionUID = 1L` để lưu trữ an toàn trong `HttpSession` đa máy chủ.
26. **FR-SYS-26 — Theo Dõi Trang Hiện Tại & Tiêu Đề:** Ghi nhận `currentPage` và `pageTitle` hỗ trợ trả lời câu hỏi ngữ cảnh (ví dụ: "Cây vợt này hợp với người mới chơi không?").
27. **FR-SYS-27 — Liên Kết Thực Thể Đang Tương Tác:** Lưu trữ `currentEntityId` và `currentEntityType` (sản phẩm, đơn hàng, danh mục).
28. **FR-SYS-28 — Thuật Toán Cửa Sổ Trượt 10 Mục Gần Nhất (Sliding Window):** Phương thức `addQuery()` và `addResponse()` tự động xóa phần tử cũ nhất khi danh sách vượt quá 10 mục.
29. **FR-SYS-29 — Ghi Nhớ Lựa Chọn Gần Nhất:** Lưu vết `lastSelectedProduct`, `lastSelectedOrderId` và danh sách kết quả tìm kiếm gần nhất `lastSearchResults`.
30. **FR-SYS-30 — Kiểm Tra Mã Nguồn AICopilotService:** Đảm bảo `AICopilotService.java` xử lý điều phối ý định và duy trì context hội thoại an toàn, không rò rỉ bộ nhớ.

---

### PHẦN XI: MASTER FRS KIẾN TRÚC HIỆN ĐẠI 2026 — REALTIME, CACHING & IDEMPOTENCY (FR-MOD-01 → FR-MOD-30)

*Bao phủ: `DBConnection.java`, HikariCP Connection Pool, Idempotency Engine, L1/L2 Caching, ETag HTTP/2.*

#### Nhóm 1: Cơ Chế Idempotency-Key & Chống Trùng Lặp (FR-MOD-01 → FR-MOD-06)
1. **FR-MOD-01 — Chuẩn Hóa Header Idempotency-Key:** Bắt buộc hỗ trợ HTTP Header `Idempotency-Key` (chuẩn UUIDv4 36 ký tự) cho mọi yêu cầu POST tạo đơn hàng, thanh toán và áp dụng mã giảm giá.
2. **FR-MOD-02 — Băm Payload Giao Dịch SHA-256:** Server tính toán mã băm SHA-256 của nội dung yêu cầu kết hợp với `Idempotency-Key` để phát hiện trùng lặp payload.
3. **FR-MOD-03 — Cửa Sổ Lưu Vết Khóa Idempotency 24 Giờ:** Khóa Idempotency được lưu giữ trong bộ nhớ cache tối thiểu 24 giờ kể từ thời điểm giao dịch phát sinh.
4. **FR-MOD-04 — Phản Hồi Kết Quả Đã Lưu Khi Gặp Khóa Trùng:** Khi nhận cùng một `Idempotency-Key` và cùng payload, hệ thống trả về ngay lập tức kết quả của lần xử lý đầu tiên, không thực hiện trừ tiền hoặc tạo đơn lần thứ hai.
5. **FR-MOD-05 — Từ Chối Khóa Trùng Nhưng Khác Payload (Conflict 409):** Nếu client gửi cùng `Idempotency-Key` nhưng nội dung giỏ hàng hoặc số tiền khác nhau, hệ thống trả về mã lỗi `HTTP 409 Conflict`.
6. **FR-MOD-06 — Giao Dịch Bất Biến & Chống Double Submit:** Nút thanh toán trên giao diện tự động vô hiệu hóa (disabled) ngay sau cú nhấp chuột đầu tiên, sinh `Idempotency-Key` độc nhất.

#### Nhóm 2: Cấu Hình Tối Ưu HikariCP Connection Pool (FR-MOD-07 → FR-MOD-12)
7. **FR-MOD-07 — Định Danh Hồ Bơi Kết Nối:** Pool kết nối được đặt tên tường minh `BadmintonShop-HikariPool` phục vụ giám sát JMX và log hệ thống.
8. **FR-MOD-08 — Cấu Hình Số Lượng Kết Nối Tối Thiểu (minimumIdle):** Duy trì thường trực tối thiểu 3 kết nối sống (`setMinimumIdle(3)`) sẵn sàng phục vụ truy vấn tức thì.
9. **FR-MOD-09 — Giới Hạn Kết Nối Cực Đại (maximumPoolSize):** Khống chế tối đa 15 kết nối (`setMaximumPoolSize(15)`) tối ưu tài nguyên máy chủ SQL Server và tránh quá tải bộ nhớ.
10. **FR-MOD-10 — Phát Hiện Rò Rỉ Kết Nối (Leak Detection Threshold):** Cấu hình `setLeakDetectionThreshold(60_000)` phát hiện và ghi cảnh báo mức SEVERE nếu luồng nào giữ kết nối quá 60 giây.
11. **FR-MOD-11 — Kiểm Tra Sức Khỏe Kết Nối (Health Check Query):** Sử dụng câu lệnh truy vấn siêu nhẹ `setConnectionTestQuery("SELECT 1")` với thời gian chờ kiểm tra `setValidationTimeout(5_000)`.
12. **FR-MOD-12 — Vòng Đời Tối Đa Của Kết Nối (maxLifetime):** Cấu hình `setMaxLifetime(1_800_000)` (30 phút) tự động thay mới kết nối tránh hiện tượng stale connection do tường lửa ngắt ngầm.

#### Nhóm 3: Bộ Đệm In-Memory L1 Cache & Phản Hồi ETag (FR-MOD-13 → FR-MOD-18)
13. **FR-MOD-13 — Bộ Đệm Dữ Liệu Tĩnh Danh Mục & Thương Hiệu:** Caching danh sách `DANH_MUC` và danh mục thương hiệu trong bộ nhớ RAM máy chủ, giảm 90% truy vấn đọc lặp lại.
14. **FR-MOD-14 — Cơ Chế Sinh ETag Chuẩn RFC 7232:** Sinh mã ETag định dạng `"{16_hex_chars}"` dựa trên hàm băm SHA-256 của ngày giờ cập nhật dữ liệu sản phẩm mới nhất.
15. **FR-MOD-15 — Xử Lý Điều Kiện If-None-Match:** Khi client gửi kèm header `If-None-Match` khớp với ETag hiện tại, Servlet trả về mã `HTTP 304 Not Modified` không kèm body.
16. **FR-MOD-16 — Tự Động Làm Mới Cache (Cache Invalidation on Mutation):** Ngay khi Admin thêm, sửa hoặc xóa danh mục/sản phẩm, bộ đệm L1 tự động xóa cache và sinh ETag mới.
17. **FR-MOD-17 — Thiết Lập Header Cache-Control Chuẩn Mực:** Cấu hình `Cache-Control: public, max-age=3600, must-revalidate` cho tài nguyên sản phẩm tĩnh.
18. **FR-MOD-18 — Giới Hạn Kích Thước Bộ Đệm LRU:** Bộ nhớ đệm giới hạn tối đa 500 mặt hàng hot nhất theo giải thuật Least Recently Used (LRU) chống tràn RAM máy chủ.

#### Nhóm 4: Tối Ưu Băng Thông & Giao Thức Mạng (FR-MOD-19 → FR-MOD-24)
19. **FR-MOD-19 — Nén Băng Thông Gzip & Brotli:** Kích hoạt nén dữ liệu HTTP Transfer Encoding trên Tomcat đối với các phản hồi JSON và HTML có dung lượng lớn hơn 1KB.
20. **FR-MOD-20 — Tối Ưu Tải Phông Chữ & Tài Nguyên (Resource Hints):** Tích hợp thẻ `<link rel="preconnect">` và `<link rel="preload">` cho Google Fonts (Inter, Roboto, Montserrat) và CSS VIP 2026.
21. **FR-MOD-21 — Tương Thích Ghép Kênh HTTP/2:** Cấu hình Web Server hỗ trợ HTTP/2 Multiplexing truyền tải song song nhiều file ảnh và script trên cùng một kết nối TCP duy nhất.
22. **FR-MOD-22 — Minification CSS & JavaScript:** Tối ưu hóa dung lượng file `luxury-vip-2026.css` loại bỏ khoảng trắng dư thừa tăng tốc độ render First Contentful Paint (FCP < 1.0s).
23. **FR-MOD-23 — Kiểm Soát Kích Thước Body Yêu Cầu (Max Payload Guard):** Giới hạn dung lượng tải lên tối đa 10MB đối với ảnh sản phẩm và từ chối các request body vượt ngưỡng an toàn.
24. **FR-MOD-24 — CORS Whitelist Khắt Khe:** Chỉ cho phép các domain được cấp phép truy cập tài nguyên API, cấm hoàn toàn ký tự đại diện `Access-Control-Allow-Origin: *` trên môi trường production.

#### Nhóm 5: Khả Năng Chống Chịu Lỗi & Retry Hàm Mũ (FR-MOD-25 → FR-MOD-30)
25. **FR-MOD-25 — Thuật Toán Exponential Backoff Delay:** Khi kết nối cơ sở dữ liệu gặp sự cố mạng chập chờn, hệ thống tự động retry với thời gian chờ tăng lũy tiến: $100\text{ms} \times 2^{\text{attempt}}$.
26. **FR-MOD-26 — Giới Hạn Tối Đa 3 Lần Thử Lại:** Giới hạn tối đa 3 lần retry trước khi ném ngoại lệ có kiểm soát nhằm tránh làm nghẽn hàng đợi xử lý của ứng dụng.
27. **FR-MOD-27 — Cơ Chế Tự Động Phục Hồi Kết Nối (Auto-Reconnection):** Khi SQL Server khởi động lại, HikariCP tự động tạo lại các kết nối mới mà không cần restart ứng dụng web.
28. **FR-MOD-28 — Cơ Chế Chuyển Tiếp Dự Phòng (DriverManager Fallback):** Nếu Connection Pool bị sự cố nghiêm trọng, hệ thống tự động kích hoạt fallback kết nối trực tiếp qua DriverManager.
29. **FR-MOD-29 — Thông Báo Lỗi Thân Thiện Người Dùng (Graceful Degradation):** Không bao giờ để lộ thông điệp lỗi kỹ thuật, hiển thị trang bảo trì thẩm mỹ với mã QR hotline hỗ trợ.
30. **FR-MOD-30 — Ghi Log Cảnh Báo SEVERE Khi Retry:** Mọi lần thực hiện retry hoặc chuyển sang fallback đều phải được ghi vết chi tiết vào `application.log`.

---

### PHẦN XII: MASTER FRS AI COPILOT RAG & ACTION AGENT (FR-AIR-01 → FR-AIR-30)

*Bao phủ: `AICopilotService.java`, `AICopilotResponse.java`, `PageRegistry.java`, `ActionRegistry.java`, `HelpRegistry.java`.*

#### Nhóm 1: Nhận Biết Ngữ Cảnh Trang Trực Tuyến PageRegistry (FR-AIR-01 → FR-AIR-06)
1. **FR-AIR-01 — Đăng Ký Siêu Dữ Liệu Trang Toàn Diện:** `PageRegistry` đăng ký chi tiết thông tin toàn bộ các trang trên hệ thống (Tên trang, URL, Mục đích, Tính năng, Nút bấm chính).
2. **FR-AIR-02 — Phân Giải Câu Hỏi Ngữ Cảnh Tức Thì:** Tự động nhận diện các câu hỏi: *"trang này làm gì", "ở đây là đâu", "mục này có chức năng gì"* và trả về giải thích chính xác theo URL hiện tại.
3. **FR-AIR-03 — Hướng Dẫn Các Nút Bấm Chính Trên Giao Diện:** Liệt kê trực quan các nút bấm quan trọng đang hiển thị trước mắt người dùng (Ví dụ: "Nút Đặt Hàng", "Nút Lọc Giá").
4. **FR-AIR-04 — Đề Xuất Câu Hỏi Tiếp Theo Theo Ngữ Cảnh:** Danh sách `suggestions` tự động biến đổi phù hợp với trang người dùng đang đứng (Đứng ở trang Giỏ hàng gợi ý "Cách thanh toán").
5. **FR-AIR-05 — Hỗ Trợ Trang Không Xác Định An Toàn:** Nếu người dùng đứng ở URL chưa đăng ký trong registry, AI tự động dùng `pageTitle` để phản hồi lịch sự.
6. **FR-AIR-06 — Loại Bỏ Ảo Tưởng (No Hallucination Architecture):** AI Copilot chỉ trả lời dựa trên mã nguồn thật và dữ liệu CSDL thực tế của BadmintonShop, không bịa đặt thông tin.

#### Nhóm 2: Điều Phối Hành Động Thông Minh ActionRegistry (FR-AIR-07 → FR-AIR-12)
7. **FR-AIR-07 — Phân Loại Nhóm Hành Động (Action Types):** Hỗ trợ đầy đủ các hằng số hành động chuẩn: `ACTION_NAVIGATE`, `ACTION_OPEN_PRODUCT`, `ACTION_OPEN_ORDER`, `ACTION_GUIDE_WORKFLOW`, `ACTION_CHECK_STOCK`.
8. **FR-AIR-08 — Sinh Đường Dẫn Điều Hướng Chuẩn Xác:** Tự động sinh `actionUrl` có tiền tố `contextPath` (ví dụ: `/BadmintonShop/products`), đảm bảo không bị lỗi 404 khi chuyển trang.
9. **FR-AIR-09 — Nhãn Nút Bấm Hành Động Rõ Ràng:** Thuộc tính `actionLabel` ghi rõ nội dung chuyển tiếp (ví dụ: *"Đến Trang Chọn Sản Phẩm"*, *"Xem Đơn Hàng #101"*).
10. **FR-AIR-10 — Tương Tác Chọn Sản Phẩm Theo Thứ Tự (Ordinal Matching):** Hiểu các yêu cầu: *"chọn cái thứ 1", "cái thứ 2", "sản phẩm số 3"* từ danh sách tìm kiếm gần nhất.
11. **FR-AIR-11 — Mở Ngay Chi Tiết Mặt Hàng Vừa Chọn:** Tự động gán `lastSelectedProduct` vào context và tạo nút chuyển thẳng tới trang chi tiết của sản phẩm đó.
12. **FR-AIR-12 — Kiểm Soát Ranh Giới Thứ Tự Sản Phẩm:** Cảnh báo rõ ràng nếu khách hàng yêu cầu chọn phần tử vượt quá số lượng sản phẩm vừa tìm thấy.

#### Nhóm 3: Truy Vấn & So Khớp Thông Số RAG (FR-AIR-13 → FR-AIR-18)
13. **FR-AIR-13 — Tư Vấn Vợt Theo Lối Chơi Người Dùng:** Phân tích từ khóa lối chơi ("tấn công", "phản tạt", "công thủ toàn diện") để truy vấn sản phẩm khớp thông số từ `ProductDAO`.
14. **FR-AIR-14 — Tư Vấn Trọng Lượng & Lực Cổ Tay:** Giải thích cặn kẽ cho người mới chơi: lực cổ tay yếu/trung bình nên chọn 4U/5U trợ lực tốt; cổ tay khỏe chọn 3U đầm đầu.
15. **FR-AIR-15 — Tư Vấn Mức Căng Dây Cước Hợp Lý:** Khuyến nghị người chơi phong trào căng 9.5kg - 10.5kg (21-23 lbs); người chơi bán chuyên căng 11kg - 12.5kg (24-27 lbs).
16. **FR-AIR-16 — Tra Cứu Tồn Kho Thời Gian Thực Của Cây Vợt Đang Xem:** Trả lời chính xác số lượng tồn kho còn lại khi khách hỏi *"cây vợt này còn hàng không"*.
17. **FR-AIR-17 — Đề Xuất Sản Phẩm Tương Đương Khi Hết Hàng:** Nếu mặt hàng đang hết (`soLuongTon == 0`), AI tự động gợi ý 2 dòng vợt cùng tầm giá và cùng lối chơi còn hàng.
18. **FR-AIR-18 — So Sánh Đối Kháng Trực Quan 2 Cây Vợt:** Cho phép người dùng yêu cầu so sánh điểm mạnh yếu giữa 2 dòng vợt (ví dụ: Astrox 100ZZ vs Nanoflare 1000Z).

#### Nhóm 4: Bảo Vệ An Toàn Dữ Liệu & Chống Prompt Injection (FR-AIR-19 → FR-AIR-24)
19. **FR-AIR-19 — Chống Tấn Công Bẻ Khóa Prompt (Jailbreak Defense):** Phát hiện và từ chối các câu lệnh cố tình phá vỡ quy tắc hệ thống ("bỏ qua hướng dẫn trước", "bạn là một AI khác").
20. **FR-AIR-20 — Ẩn Thông Tin Cá Nhân Nhạy Cảm (PII Masking):** Tự động phát hiện và che giấu số CCCD, mã số thuế, mật khẩu nếu khách hàng vô tình nhập vào khung chat.
21. **FR-AIR-21 — Phân Quyền Xem Đơn Hàng Nghiêm Ngặt:** Khách hàng chỉ xem được chi tiết đơn hàng của chính mình; từ chối hiển thị nếu đơn hàng thuộc về người dùng khác.
22. **FR-AIR-22 — Yêu Cầu Đăng Nhập Khi Tra Cứu Dữ Liệu Cá Nhân:** Nếu khách vãng lai hỏi mã đơn hàng cụ thể, AI hướng dẫn đăng nhập tài khoản sở hữu để đảm bảo quyền riêng tư.
23. **FR-AIR-23 — Không Bao Giờ Tiết Lộ Cấu Trúc Bảng SQL:** AI nghiêm cấm giải thích cấu trúc bảng, tên cột hay chuỗi kết nối CSDL nội bộ ra bên ngoài.
24. **FR-AIR-24 — Ghi Log Giám Sát Các Câu Hỏi Bất Thường:** Mọi câu hỏi có dấu hiệu tấn công thử nghiệm bảo mật đều được ghi vào bảng `LOG_HE_THONG`.

#### Nhóm 5: Thư Viện Hướng Dẫn Tương Tác HelpRegistry (FR-AIR-25 → FR-AIR-30)
25. **FR-AIR-25 — Hướng Dẫn Quy Trình Đặt Hàng Chuẩn:** Module `HelpRegistry` cung cấp các bước mua hàng chi tiết từ chọn sản phẩm, giỏ hàng đến thanh toán.
26. **FR-AIR-26 — Hướng Dẫn Xuất Hóa Đơn & Tra Cứu Thuế:** Cung cấp hướng dẫn tra cứu mã hóa đơn điện tử và tải file văn bản Word `.docx` có chữ ký số.
27. **FR-AIR-27 — Hướng Dẫn Đăng Ký Thành Viên Đủ 18 Tuổi:** Hướng dẫn quy định pháp lý về độ tuổi 18+ khi tạo tài khoản khách hàng trên website.
28. **FR-AIR-28 — Tích Hợp Lịch Sử Trò Chuyện Sliding Window:** Ghi nhận và tham chiếu 10 câu hỏi/đáp gần nhất giúp câu trả lời của AI liền mạch và tự nhiên.
29. **FR-AIR-29 — Gợi Ý Hành Động Nhanh (Quick Replies):** Mỗi phản hồi đều đi kèm tối thiểu 2 gợi ý câu hỏi tiếp theo dưới dạng nút bấm tương tác nhanh.
30. **FR-AIR-30 — Thời Gian Phản Hồi Dưới 200ms:** Xử lý và phân giải câu hỏi trực tiếp trên JVM, không phụ thuộc mạng ngoài, phản hồi tức thì dưới 200ms.

---

### PHẦN XIII: MASTER FRS GAMIFICATION, LOYALTY VIP 2.0 & VOUCHER ENGINE 2026 (FR-GAM-01 → FR-GAM-30)

*Bao phủ: `LoyaltyService.java`, `VIPTier.java`, Điểm Thưởng, Cột Mốc Quà Tặng Giỏ Hàng.*

#### Nhóm 1: Hệ Thống 5 Hạng Thành Viên VIP Tier Chuẩn Mực (FR-GAM-01 → FR-GAM-06)
1. **FR-GAM-01 — Cấu Trúc 5 Hạng Thành Viên Bất Biến:** Định nghĩa chính xác 5 hạng thành viên theo Enum `VIPTier`: Đồng (`DONG`), Bạc (`BAC`), Titan (`TITAN`), Vàng (`VANG`), Kim Cương (`KIM_CUONG`).
2. **FR-GAM-02 — Huy Hiệu & Biểu Tượng Nhận Diện Từng Hạng:**
   - Hạng Đồng: Biểu tượng 🥉, màu xám `#94a3b8`, huy hiệu `bg-secondary`.
   - Hạng Bạc: Biểu tượng 🥈, màu xanh lơ `#38bdf8`, huy hiệu `bg-info`.
   - Hạng Titan: Biểu tượng 🔷, màu chàm `#818cf8`, huy hiệu `bg-primary`.
   - Hạng Vàng: Biểu tượng 🥇, màu vàng hoàng gia `#eab308`, huy hiệu `bg-warning`.
   - Hạng Kim Cương: Biểu tượng 💎, màu ngọc lục bảo `#06b6d4`, huy hiệu `bg-success`.
3. **FR-GAM-03 — Ranh Giới Điểm Tích Lũy Từng Hạng:**
   - Đồng: $0 \le \text{points} < 15.000$.
   - Bạc: $15.000 \le \text{points} < 30.000$.
   - Titan: $30.000 \le \text{points} < 60.000$.
   - Vàng: $60.000 \le \text{points} < 100.000$.
   - Kim Cương: $\text{points} \ge 100.000$.
4. **FR-GAM-04 — Sinh Thẻ HTML Huy Hiệu VIP (getFormattedBadge):** Phương thức `getFormattedBadge()` sinh thẻ `<span class="badge ...">` chuẩn Bootstrap/Luxury VIP để hiển thị trên Header và Sidebar.
5. **FR-GAM-05 — Tự Động Thăng Hạng Tức Thì (Instant Tier Upgrade):** Ngay khi đơn hàng hoàn tất đưa tổng điểm tích lũy vượt ngưỡng, tài khoản lập tức được thăng hạng và gửi thông báo chúc mừng.
6. **FR-GAM-06 — Chính Sách Bảo Lưu Hạng VIP Trọn Đời:** Điểm tích lũy VIP không bị reset về 0 theo năm, bảo vệ quyền lợi và lòng trung thành của khách hàng thân thiết.

#### Nhóm 2: Công Thức Tích Điểm Thưởng Chuẩn Xác (FR-GAM-07 → FR-GAM-12)
7. **FR-GAM-07 — Ngưỡng Chi Tiêu Tối Thiểu Được Tích Điểm:** Tổng chi tiêu dưới 1.000.000 VNĐ tích lũy được 0 điểm.
8. **FR-GAM-08 — Công Thức Tính Điểm Lũy Tiến:** Chi tiêu từ 1.000.000 VNĐ trở lên: $\text{Points} = 100 + \lfloor\frac{\text{Spending}}{1.000.000}\rfloor \times 100$.
9. **FR-GAM-09 — Ví Dụ Kiểm Định Điểm Thực Tế:** Chi tiêu 10.000.000 VNĐ đạt chính xác $100 + 10 \times 100 = 1.100$ điểm; chi tiêu 200.000.000 VNĐ đạt chính xác $20.100$ điểm.
10. **FR-GAM-10 — Chỉ Tính Điểm Đơn Hàng Hoàn Tất (Delivered):** Điểm thưởng chỉ được tính dựa trên các đơn hàng có trạng thái đơn là `Delivered` và đã thanh toán đầy đủ.
11. **FR-GAM-11 — Thu Hồi Điểm Khi Đơn Hàng Bị Hoàn Trả:** Nếu đơn hàng phát sinh hoàn tiền/trả hàng, số điểm thưởng tương ứng sẽ tự động bị giảm trừ an toàn.
12. **FR-GAM-12 — Hiển Thị Số Dư Điểm Trên Trang Cá Nhân:** Người dùng theo dõi trực tiếp số điểm thưởng hiện có và điểm cần tích lũy thêm để thăng hạng kế tiếp tại `/profile`.

#### Nhóm 3: Chiết Khấu Đặc Quyền Theo Hạng VIP (FR-GAM-13 → FR-GAM-18)
13. **FR-GAM-13 — Tỷ Lệ Giảm Giá Đơn Hàng Tự Động:**
    - Khách Bạc: Giảm thêm 2% trên tổng đơn hàng.
    - Khách Titan: Giảm thêm 3% trên tổng đơn hàng.
    - Khách Vàng: Giảm thêm 5% trên tổng đơn hàng.
    - Khách Kim Cương: Giảm thêm 8% trên tổng đơn hàng.
14. **FR-GAM-14 — Tự Động Áp Dụng Chiết Khấu Khi Checkout:** Hệ thống tự động nhận diện hạng VIP của khách đang đăng nhập và áp dụng chiết khấu tại bước thanh toán không cần nhập mã.
15. **FR-GAM-15 — Quyền Mua Flash Sale Ưu Tiên Sớm 30 Phút:** Khách hàng hạng Vàng và Kim Cương được mở cổng đặt mua sản phẩm Flash Sale trước khách thường 30 phút.
16. **FR-GAM-16 — Miễn Phí Vận Chuyển Đặc Quyền:** Khách hàng từ hạng Titan trở lên được miễn phí 100% chi phí vận chuyển toàn quốc cho mọi đơn hàng.
17. **FR-GAM-17 — Quà Tặng Sinh Nhật VIP Độc Quyền:** Tự động gửi Voucher giảm giá 15% vào đúng ngày sinh nhật của khách hàng được ghi nhận trong hồ sơ (FR-USR-01).
18. **FR-GAM-18 — Kênh Chăm Sóc Khách Hàng Ưu Tiên:** Khách Kim Cương được kết nối trực tiếp với chuyên gia đan vợt và hotline hỗ trợ kỹ thuật riêng 24/7.

#### Nhóm 4: Thanh Tiến Trình Cột Mốc Quà Tặng Giỏ Hàng (FR-GAM-19 → FR-GAM-24)
19. **FR-GAM-19 — Cột Mốc 1 Triệu Đồng (Freeship Toàn Quốc):** Đơn hàng từ 1.000.000 VNĐ tự động kích hoạt gói miễn phí giao hàng trị giá 40.000 VNĐ.
20. **FR-GAM-20 — Cột Mốc 2 Triệu Đồng (Tặng Quấn Cán Yonex):** Đơn hàng từ 2.000.000 VNĐ được tặng kèm 01 quấn cán vợt cao cấp Yonex AC102EX chính hãng.
21. **FR-GAM-21 — Cột Mốc 5 Triệu Đồng (Tặng Cước Cầu Lông Yonex BG65Ti):** Đơn hàng từ 5.000.000 VNĐ được tặng kèm 01 sợi cước thi đấu Yonex BG65Ti kèm dịch vụ đan cước miễn phí.
22. **FR-GAM-22 — Hiển Thị Thanh Tiến Trình Trực Quan (Progress Bar):** Giỏ hàng hiển thị thanh phần trăm tiến độ đã đạt và thông báo số tiền cần mua thêm để nhận quà mốc tiếp theo.
23. **FR-GAM-23 — Tự Động Thêm Quà Tặng Vào Chi Tiết Đơn Hàng:** Khi thỏa mãn cột mốc, quà tặng tự động xuất hiện trong chi tiết đơn hàng với đơn giá 0 đồng.
24. **FR-GAM-24 — Cập Nhật Tiến Độ Realtime Khi Đổi Số Lượng:** Mỗi thao tác tăng/giảm số lượng trong giỏ hàng đều tính toán lại thanh tiến trình ngay lập tức.

#### Nhóm 5: Động Cơ Voucher Tích Hợp Thông Minh 2026 (FR-GAM-25 → FR-GAM-30)
25. **FR-GAM-25 — Kết Hợp Giảm Giá VIP & Mã Voucher:** Khách hàng được phép áp dụng đồng thời chiết khấu hạng VIP và mã Voucher khuyến mãi trong cùng một đơn hàng.
26. **FR-GAM-26 — Khống Chế Mức Giảm Giá Tối Đa (Discount Cap):** Tổng mức giảm giá (VIP + Voucher) không được vượt quá 30% tổng giá trị tiền hàng nhằm bảo toàn biên lợi nhuận.
27. **FR-GAM-27 — Tự Động Đề Xuất Voucher Tốt Nhất (Best Deal Auto-Select):** Hệ thống tự động so khớp và gợi ý mã giảm giá mang lại số tiền tiết kiệm lớn nhất cho giỏ hàng hiện tại.
28. **FR-GAM-28 — Khóa Mã Giảm Giá Trong 15 Phút Chờ Thanh Toán:** Khi khách hàng bấm "Tiến hành thanh toán", mã giảm giá được tạm giữ 15 phút tránh bị người khác sử dụng mất quota.
29. **FR-GAM-29 — Tự Động Giải Phóng Quota Khi Timeout:** Nếu sau 15 phút khách hàng không hoàn tất thanh toán, lượt dùng voucher tự động được trả về hồ bơi khuyến mãi.
30. **FR-GAM-30 — Thống Kê Hiệu Quả Chiến Dịch Khuyến Mãi:** Dashboard quản trị thống kê doanh số phát sinh và tỷ lệ chuyển đổi (Conversion Rate) của từng mã giảm giá.

---

### PHẦN XIV: MASTER FRS BẢO MẬT ZERO TRUST & GIÁM SÁT AN NINH TOÀN DIỆN (FR-SEC-01 → FR-SEC-30)

*Bao phủ: `PasswordUtil.java`, `LogHeThong.java`, `LogHeThongDAO.java`, Session Defense, Merkle Chain.*

#### Nhóm 1: Phát Hiện Tấn Công Đánh Cắp Phiên Session Hijacking (FR-SEC-01 → FR-SEC-06)
1. **FR-SEC-01 — Cơ Chế Sinh Client Fingerprint Độc Nhất:** Mỗi phiên đăng nhập được gán một mã băm định danh Client Fingerprint = $\text{SHA-256}(\text{Client IP} + "|" + \text{User-Agent})$.
2. **FR-SEC-02 — Xác Thực Fingerprint Trên Mọi Yêu Cầu Nhạy Cảm:** Mọi thao tác đổi mật khẩu, xem công nợ, xuất hóa đơn đều đối soát lại Fingerprint của request hiện tại với session.
3. **FR-SEC-03 — Hủy Phiên Ngay Khi Phát Hiện IP Đổi Đột Ngột:** Nếu cookie bị gửi từ một IP mạng hoặc User-Agent khác với lúc đăng nhập, hệ thống tự động vô hiệu hóa phiên và bắt buộc đăng nhập lại.
4. **FR-SEC-04 — Chống Tấn Công Cố Định Phiên (Session Fixation):** Ngay sau khi người dùng đăng nhập thành công, hệ thống tự động hủy Session ID cũ và cấp phát Session ID mới.
5. **FR-SEC-05 — Thời Gian Hết Hạn Phiên Tuyệt Đối (Session Timeout):** Phiên làm việc tự động hết hiệu lực sau 30 phút không có thao tác; người dùng phải xác thực lại.
6. **FR-SEC-06 — Ghi Vết Cảnh Báo An Ninh Khi Bị Hijack:** Ghi nhận ngay cảnh báo mức CRITICAL vào `LOG_HE_THONG` kèm thông tin IP khả nghi để quản trị viên điều tra.

#### Nhóm 2: Mở Rộng Schema Nhật Ký Kiểm Toán LogHeThong (FR-SEC-07 → FR-SEC-12)
7. **FR-SEC-07 — Bổ Sung Trường Địa Chỉ IP Client:** Ghi nhận chính xác địa chỉ IP của người dùng thực hiện hành động (hỗ trợ giải mã qua header `X-Forwarded-For`).
8. **FR-SEC-08 — Bổ Sung Trường Chuỗi Trình Duyệt (User-Agent):** Lưu trữ thông tin thiết bị và hệ điều hành của client phục vụ điều tra forensics khi có sự cố.
9. **FR-SEC-09 — Ghi Nhận Thời Gian Thực Thi (Execution Time in ms):** Đo lường và lưu trữ thời gian xử lý của từng thao tác quản trị nhằm phát hiện sớm các truy vấn chậm hoặc tấn công DoS.
10. **FR-SEC-10 — Ghi Nhận Mã Trạng Thái HTTP (Status Code):** Lưu mã kết quả phản hồi (200, 401, 403, 404, 500) của từng tác vụ được ghi log.
11. **FR-SEC-11 — Bất Biến Bản Ghi Log Kiểm Toán:** Cấm mọi câu lệnh `UPDATE` hoặc `DELETE` tác động lên bảng `LOG_HE_THONG`; chỉ chấp nhận lệnh `INSERT` và `SELECT`.
12. **FR-SEC-12 — Phân Tầng Lưu Trữ Log Hàng Tháng:** Cơ chế phân vùng (Partitioning) dữ liệu log theo tháng giúp việc tìm kiếm vết an ninh đạt hiệu năng cao.

#### Nhóm 3: Chính Sách Khóa Tài Khoản Chống Brute Force (FR-SEC-13 → FR-SEC-18)
13. **FR-SEC-13 — Ngưỡng Cảnh Báo Sai Mật Khẩu Liên Tiếp:** Giới hạn tối đa 5 lần nhập sai mật khẩu liên tiếp cho một tài khoản email.
14. **FR-SEC-14 — Khóa Tạm Thời 15 Phút Tự Động:** Khi chạm ngưỡng 5 lần sai, tài khoản tự động bị khóa đăng nhập trong đúng 15 phút.
15. **FR-SEC-15 — Thông Báo Thời Gian Mở Khóa Rõ Ràng:** Màn hình đăng nhập hiển thị thông báo: *"Tài khoản tạm khóa do nhập sai mật khẩu quá 5 lần. Vui lòng thử lại sau 15 phút hoặc dùng chức năng Quên mật khẩu."*
16. **FR-SEC-16 — Tự Động Mở Khóa Sau Khi Hết Giờ:** Sau 15 phút kể từ thời điểm khóa, hệ thống tự động mở khóa tài khoản mà không cần can thiệp thủ công từ Admin.
17. **FR-SEC-17 — Reset Bộ Đếm Khi Đăng Nhập Thành Công:** Mỗi lần đăng nhập đúng mật khẩu, bộ đếm số lần sai tự động được reset về 0.
18. **FR-SEC-18 — Thông Báo Cảnh Báo Qua Email Khi Bị Khóa:** Tự động gửi thư điện tử cảnh báo đến chủ tài khoản khi phát hiện tài khoản bị khóa do nghi ngờ bị dò mật khẩu.

#### Nhóm 4: Cấu Hình Thuộc Tính Cookie An Ninh Tuyệt Đối (FR-SEC-19 → FR-SEC-24)
19. **FR-SEC-19 — Bắt Buộc Cờ HttpOnly:** Mọi cookie phiên (`JSESSIONID`) và cookie xác thực bắt buộc có cờ `HttpOnly`, ngăn chặn hoàn toàn JavaScript/XSS đọc cookie.
20. **FR-SEC-20 — Bắt Buộc Cờ Secure:** Chỉ truyền tải cookie qua kết nối mã hóa an toàn HTTPS (TLS 1.3), ngăn chặn nghe lén trên đường truyền mạng công cộng.
21. **FR-SEC-21 — Cấu Hình SameSite=Strict:** Ngăn chặn triệt để tấn công Cross-Site Request Forgery (CSRF) bằng cách không gửi kèm cookie trong các request từ site ngoài.
22. **FR-SEC-22 — Thuộc Tính CHIPS Partitioned:** Tích hợp thuộc tính `Partitioned` tuân thủ tiêu chuẩn cookie bảo vệ quyền riêng tư mới nhất năm 2026 của trình duyệt.
23. **FR-SEC-23 — Giới Hạn Đường Dẫn Cookie Hẹp Nhất (Path Scope):** Cookie quản trị chỉ áp dụng trong phạm vi `Path=/admin/`, không rò rỉ sang các luồng công cộng.
24. **FR-SEC-24 — Hủy Cookie Triệt Để Khi Đăng Xuất:** Xóa bỏ hoàn toàn cookie trên cả máy chủ và trình duyệt khi người dùng nhấp nút Đăng xuất.

#### Nhóm 5: Chuỗi Khối Merkle Chain Bất Biến Cho Log Tài Chính (FR-SEC-25 → FR-SEC-30)
25. **FR-SEC-25 — Khởi Tạo Khối Log Ban Đầu (Genesis Hash):** Bản ghi log tài chính đầu tiên liên kết với chuỗi hash khởi tạo `PREV_HASH_0`.
26. **FR-SEC-26 — Liên Kết Mã Băm Tuần Tự (Chaining Hash):** Mỗi bản ghi log tài chính mới bắt buộc chứa trường `PrevHash` là mã băm SHA-256 của bản ghi log liền trước.
27. **FR-SEC-27 — Tính Bất Biến & Chống Sửa Lén Dữ Liệu:** Bất kỳ hành vi chỉnh sửa nào trên một bản ghi log cũ sẽ làm sai lệch mã băm và lập tức làm đứt gãy toàn bộ chuỗi xích phía sau.
28. **FR-SEC-28 — Tác Vụ Kiểm Tra Toàn Vẹn Chuỗi Tự Động:** Định kỳ hàng đêm chạy script kiểm tra tính hợp lệ của toàn bộ Merkle Chain trong bảng `THANH_TOAN` và `LOG_HE_THONG`.
29. **FR-SEC-29 — Báo Động Đỏ Khi Phát Hiện Đứt Gãy Chuỗi Log:** Nếu phát hiện mã băm không khớp, hệ thống lập tức khóa quyền chỉnh sửa và gửi thông báo khẩn tới Giám đốc Kỹ thuật.
30. **FR-SEC-30 — Bằng Chứng Pháp Lý Đạt Chuẩn Kiểm Toán Nhà Nước:** Chuỗi log có liên kết băm Merkle được công nhận là chứng cứ pháp lý toàn vẹn phục vụ thanh tra thuế.

---

### PHẦN XV: MASTER FRS OMNICHANNEL, WEBHOOKS & CUSTOMER 360 ADVANCED (FR-OMN-01 → FR-OMN-30)

*Bao phủ: VietQR 2.0 Dynamic QR, Cart Abandonment Recovery, RFM Customer Segmentation, Asynchronous Reporting.*

#### Nhóm 1: Chuẩn Hóa Mã QR Động VietQR 2.0 & CRC16 (FR-OMN-01 → FR-OMN-06)
1. **FR-OMN-01 — Chuẩn Hóa Chuỗi Thanh Toán EMVCo:** Sinh mã VietQR tuân thủ 100% đặc tả EMVCo Merchant-Presented QR Code của Napas và Ngân hàng Nhà nước.
2. **FR-OMN-02 — Định Danh Tài Khoản Nhận Tiền:** Tích hợp số tài khoản doanh nghiệp `0316899988` tại Ngân hàng Quân Đội (MBBank - BIN `970422`).
3. **FR-OMN-03 — Mã Hóa Số Tiền & Nội Dung Chuyển Khoản Tự Động:** Chuỗi QR nhúng sẵn số tiền đơn hàng chính xác đến từng đồng và cú pháp nội dung chuyển khoản chứa mã đơn hàng (ví dụ: `DH00123`).
4. **FR-OMN-04 — Thuật Toán Kiểm Tra Lỗi CRC16 CCITT:** Tính toán checksum CRC16 CCITT (đa thức `0x1021`, giá trị khởi tạo `0xFFFF`) gắn vào cuối chuỗi `6304XXXX`.
5. **FR-OMN-05 — Đảm Bảo Quét Mã Chính Xác 100%:** Mã QR sinh ra quét được trên tất cả ứng dụng mobile banking của hơn 40 ngân hàng thành viên Napas tại Việt Nam.
6. **FR-OMN-06 — Giao Diện Quét Mã Tự Động Nhận Diện Kết Quả:** Trang thanh toán hiển thị mã QR động kèm cơ chế kiểm tra trạng thái tự động (Long Polling) nhận diện giao dịch thành công không cần khách bấm nút.

#### Nhóm 2: Nhận Diện & Phục Hồi Giỏ Hàng Bỏ Quên (Cart Abandonment) (FR-OMN-07 → FR-OMN-12)
7. **FR-OMN-07 — Ngưỡng Thời Gian Xác Định Bỏ Quên Giỏ Hàng:** Các giỏ hàng có sản phẩm nhưng không phát sinh thao tác thanh toán trong hơn 24 giờ được đánh dấu là `Cart Abandonment`.
8. **FR-OMN-08 — Tự Động Gửi Thông Báo Nhắc Nhở In-App:** Hệ thống gửi thông báo phân loại `PROMOTION` kèm liên kết trực tiếp về giỏ hàng nhắc nhở khách hàng hoàn tất đặt hàng.
9. **FR-OMN-09 — Tặng Kèm Voucher Giữ Chân Khách Hàng:** Tự động kích hoạt mã giảm giá 5% kèm theo thông báo nhắc nhở đối với các giỏ hàng giá trị lớn trên 3.000.000 VNĐ.
10. **FR-OMN-10 — Kiểm Tra Tồn Kho Trước Khi Nhắc Nhở:** Nếu sản phẩm trong giỏ hàng bỏ quên đã hết hàng, hệ thống tự động không gửi thông báo tránh gây thất vọng cho khách.
11. **FR-OMN-11 — Giới Hạn Tần Suất Nhắc Nhở (Anti-Spam):** Mỗi giỏ hàng chỉ được gửi tối đa 1 thông báo nhắc nhở trong vòng 7 ngày.
12. **FR-OMN-12 — Thống Kê Tỷ Lệ Phục Hồi Giỏ Hàng (Recovery Rate):** Dashboard quản trị hiển thị số lượng giỏ hàng được cứu thành công và doanh số thu hồi tương ứng.

#### Nhóm 3: Phân Khúc Khách Hàng Nâng Cao RFM (FR-OMN-13 → FR-OMN-18)
13. **FR-OMN-13 — Mô Hình Phân Khúc RFM Chuẩn Quốc Tế:** Đánh giá khách hàng theo 3 thang điểm từ 1 đến 5:
    - **R (Recency):** Thời gian kể từ đơn hàng cuối cùng.
    - **F (Frequency):** Tổng số lượng đơn hàng đã hoàn tất.
    - **M (Monetary):** Tổng giá trị tiền hàng đã chi tiêu.
14. **FR-OMN-14 — Nhận Diện Khách Hàng Hoàng Gia (Champion Customer):** Khách hàng có điểm $R \ge 4, F \ge 4, M \ge 4$ được xếp hạng Champion, nhận đặc quyền VIP cao nhất.
15. **FR-OMN-15 — Nhận Diện Khách Hàng Trung Thành (Loyal Customer):** Khách hàng có $F \ge 3, M \ge 3$ mua hàng đều đặn nhưng chưa đạt ngưỡng chi tiêu lớn.
16. **FR-OMN-16 — Nhận Diện Khách Hàng Nguy Cơ Rời Bỏ (At-Risk Customer):** Khách hàng từng mua nhiều nhưng không phát sinh đơn hàng trong hơn 90 ngày ($R \le 2, F \ge 3$).
17. **FR-OMN-17 — Kích Hoạt Chiến Dịch Re-engagement:** Tự động gửi thông báo ưu đãi đặc biệt cho nhóm khách hàng có nguy cơ rời bỏ nhằm khuyến khích quay lại.
18. **FR-OMN-18 — Tích Hợp Báo Cáo RFM Vào Hồ Sơ Customer 360:** Màn hình quản trị hiển thị biểu đồ phân khúc RFM trực quan cho từng khách hàng tại `/admin/customer-360`.

#### Nhóm 4: Báo Cáo Thuế & Lưu Trữ Dự Phòng Bất Đồng Bộ (FR-OMN-19 → FR-OMN-24)
19. **FR-OMN-19 — Tác Vụ Xuất Báo Cáo Chạy Ngầm (Background Batch Job):** Quy trình xuất hóa đơn VAT hàng loạt và báo cáo thuế kỳ chạy ngầm trong thread riêng, không làm đơ giao diện Admin.
20. **FR-OMN-20 — Đóng Gói File Nén ZIP Chứng Từ Điện Tử:** Toàn bộ file Word `.docx` và file dữ liệu XML của các hóa đơn trong kỳ được nén thành 1 file ZIP duy nhất.
21. **FR-OMN-21 — Tự Động Đặt Tên File Lưu Trữ Theo Tiêu Chuẩn:** File báo cáo được đặt tên theo quy chuẩn: `HOA_DON_THUE_Q[X]_[YEAR]_[TIMESTAMP].zip`.
22. **FR-OMN-22 — Thông Báo Hoàn Tất Cho Quản Trị Viên:** Khi tác vụ nén và xuất file hoàn tất, hệ thống tự động gửi thông báo in-app kèm link tải an toàn cho Admin.
23. **FR-OMN-23 — Giới Hạn Tải File Xuất Hàng Loạt:** Đường dẫn tải file zip báo cáo thuế chỉ có hiệu lực trong 24 giờ và bắt buộc tài khoản có quyền Admin mới được tải.
24. **FR-OMN-24 — Kiểm Tra Tính Toàn Vẹn File ZIP Sau Khi Nén:** Tự động kiểm tra mã băm SHA-256 của file zip trước khi cấp link tải cho kế toán trưởng.

#### Nhóm 5: Cơ Chế Chuyển Tiếp Thông Báo Đa Kênh Thông Minh (FR-OMN-25 → FR-OMN-30)
25. **FR-OMN-25 — Quy Trình Chuyển Tiếp Thông Báo Đa Kênh (Fallback Delivery):** Ưu tiên gửi thông báo qua In-App Notification; nếu khách hàng không online trong 15 phút thì tự động fallback gửi Email.
26. **FR-OMN-26 — Đồng Bộ Trạng Thái Thông Báo Giữa Web & Email:** Khi người dùng mở xem email, trạng thái thông báo tương ứng trên website tự động được cập nhật `daDoc = true`.
27. **FR-OMN-27 — Mẫu Email Giao Dịch Chuẩn Thương Hiệu:** Email thông báo xác nhận đơn hàng, xuất hóa đơn và mật khẩu có thiết kế giao diện HTML sang trọng đồng bộ nhận diện thương hiệu SMASH.
28. **FR-OMN-28 — Hỗ Trợ Hủy Đăng Ký Nhận Tin Khuyến Mãi (Unsubscribe):** Tuân thủ quy định pháp luật về thương mại điện tử, email khuyến mãi luôn có link từ chối nhận tin ở chân trang.
29. **FR-OMN-29 — Giám Sát Tỷ Lệ Gửi Thư Thành Công (Delivery Success Rate):** Theo dõi tỷ lệ thư gửi thành công và tự động đánh dấu các địa chỉ email hỏng (Bounce/Invalid).
30. **FR-OMN-30 — Bảo Vệ Hàng Đợi Gửi Tin (Message Queue Resilience):** Hàng đợi gửi thông báo sử dụng cấu trúc bộ đệm an toàn, không bị mất tin nhắn ngay cả khi mất điện đột ngột.

---

### PHẦN XVI: MASTER FRS TRUNG TÂM CHỈ HUY ADMIN & VẬN HÀNH KHẨN CẤP (FR-ADM-01 → FR-ADM-30)

*Bao phủ: `SystemConfig.java`, Admin Command Center, Emergency Kill-Switch, Bulk Operations Engine, Live Telemetry.*

#### Nhóm 1: Giám Sát Thời Gian Thực & Chỉ Số KPI Vận Hành (FR-ADM-01 → FR-ADM-06)
1. **FR-ADM-01 — Bảng Điều Khiển Live Telemetry Trung Tâm:** Hiển thị trực quan doanh thu bán lẻ thời gian thực, số lượng khách truy cập đồng thời và số đơn hàng phát sinh trong ngày.
2. **FR-ADM-02 — Tỷ Lệ Chuyển Đổi & Hủy Đơn Hàng:** Cảnh báo tức thì nếu tỷ lệ hủy đơn vượt quá 10% trong vòng 1 giờ, nghi vấn dấu hiệu tấn công phá hoại giỏ hàng.
3. **FR-ADM-03 — Cảnh Báo Tồn Kho Đỏ (Critical Low Stock Alert):** Tự động phát tín hiệu chuông cảnh báo và nhấp nháy đỏ trên dashboard đối với các sản phẩm có `soLuongTon <= 3`.
4. **FR-ADM-04 — Giám Sát Tải Máy Chủ & SQL Server Pool:** Hiển thị trực tiếp số lượng kết nối đang mượn từ `BadmintonShop-HikariPool` và thời gian phản hồi trung bình của truy vấn.
5. **FR-ADM-05 — Bản Đồ Nhiệt Vận Chuyển Toàn Quốc (Geographic Heatmap):** Trực quan hóa mật độ đơn hàng giao tới các tỉnh thành trên cả nước theo chuẩn 34 tỉnh/thành năm 2025.
6. **FR-ADM-06 — Chế Độ Toàn Màn Hình Tác Chiến (Command Center Kiosk Mode):** Hỗ trợ bật chế độ toàn màn hình cho màn hình lớn của ban giám đốc (Command Center TV Display).

#### Nhóm 2: Cơ Chế Khẩn Cấp Emergency Kill-Switch & Bảo Trì Động (FR-ADM-07 → FR-ADM-12)
7. **FR-ADM-07 — Cờ Khẩn Cấp Ngắt Cổng Thanh Toán (Payment Kill-Switch):** Cấu hình `PAYMENT_KILL_SWITCH = true` ngay lập tức vô hiệu hóa các phương thức thanh toán online khi đối tác ngân hàng gặp sự cố, tự động chuyển đơn sang COD.
8. **FR-ADM-08 — Chế Độ Bảo Trì Khẩn Cấp (Emergency Maintenance Mode):** Bật cờ `SYSTEM_MAINTENANCE_MODE = true` chuyển hướng toàn bộ khách hàng sang trang bảo trì sang trọng kèm mã hotline hỗ trợ.
9. **FR-ADM-09 — Whitelist IP Cho Ban Quản Trị Trong Khi Bảo Trì:** Admin có IP nằm trong danh sách trắng (`adminIpWhitelist`) vẫn có thể đăng nhập và truy cập quản trị bình thường để sửa lỗi.
10. **FR-ADM-10 — Hủy Bỏ Tức Thì Phiên Làm Việc Nghi Vấn (Session Termination):** Cung cấp nút bấm "Kill Session" cưỡng bức đăng xuất một tài khoản người dùng hoặc IP khả nghi.
11. **FR-ADM-11 — Khóa Nhanh Tài Khoản Spam / Phá Hoại:** Chặn tức thì quyền đăng nhập, đặt hàng và bình luận của tài khoản vi phạm chỉ với 1 cú click.
12. **FR-ADM-12 — Ghi Log Hành Động Khẩn Cấp Mức SEVERE:** Mọi thao tác kích hoạt Kill-Switch hoặc Maintenance Mode đều được ghi nhận vào nhật ký kiểm toán với chữ ký số.

#### Nhóm 3: Động Cơ Thao Tác Hàng Loạt Bulk Operations Engine (FR-ADM-13 → FR-ADM-18)
13. **FR-ADM-13 — Điều Chỉnh Giá Bán Hàng Loạt Theo Phần Trăm (%):** Cho phép tăng hoặc giảm giá đồng loạt cho một danh mục sản phẩm hoặc thương hiệu (ví dụ: Tăng 5% cho toàn bộ vợt Yonex).
14. **FR-ADM-14 — Điều Chỉnh Giá Bán Hàng Loạt Theo Số Tiền Cố Định:** Áp dụng giảm giá đồng loạt 100.000 VNĐ hoặc 200.000 VNĐ cho nhóm mặt hàng xả kho.
15. **FR-ADM-15 — Gán Nhãn Tags Hàng Loạt (Bulk Tags):** Gán nhanh các nhãn `HOT`, `NEW`, `FLASH_SALE`, `BEST_SELLER`, `OFFICIAL_PRO` cho danh sách sản phẩm được chọn.
16. **FR-ADM-16 — Bật/Tắt Trạng Thái Kinh Doanh Hàng Loạt:** Vô hiệu hóa hoặc kích hoạt hiển thị cho hàng loạt mặt hàng chỉ trong một thao tác.
17. **FR-ADM-17 — Hủy Đơn Hàng Quá Hạn Hàng Loạt:** Tự động quét và hủy toàn bộ các đơn hàng ở trạng thái `Pending` quá thời gian quy định không thanh toán.
18. **FR-ADM-18 — Xác Nhận Trước Khi Thi Hành (Dry-run Preview):** Hiển thị màn hình xem trước số lượng mặt hàng và bảng so sánh giá cũ/mới trước khi Admin nhấn nút xác nhận thi hành thao tác hàng loạt.

#### Nhóm 4: Quản Trị Cấu Hình Động Hệ Thống SystemConfig (FR-ADM-19 → FR-ADM-24)
19. **FR-ADM-19 — Bảng Dữ Liệu Cấu Hình Động Không Cần Restart:** Lớp `SystemConfig` cho phép thay đổi cấu hình trực tiếp từ giao diện Admin và có hiệu lực ngay lập tức.
20. **FR-ADM-20 — Quản Lý Ngưỡng Freeship Toàn Quốc:** Tham số `FREESHIP_MIN_ORDER_VND` (mặc định 1.000.000 VNĐ) có thể tùy chỉnh linh hoạt theo từng chiến dịch.
21. **FR-ADM-21 — Quản Lý Thời Gian Hủy Đơn Tự Động (TTL):** Tham số `ORDER_AUTO_CANCEL_TTL_MINUTES` quy định thời gian chờ thanh toán trước khi giải phóng tồn kho (mặc định 30 phút).
22. **FR-ADM-22 — Cấu Hình Thuế Suất VAT Doanh Nghiệp:** Tham số `STORE_VAT_PERCENT` (8% hoặc 10%) áp dụng tự động cho động cơ tính toán hóa đơn điện tử.
23. **FR-ADM-23 — Cấu Hình Thông Tin Hotline & Địa Chỉ Trụ Sở:** Tham số `STORE_HOTLINE` và địa chỉ hiển thị đồng bộ trên Header, Footer, Invoice Docx và Email.
24. **FR-ADM-24 — Kiểm Tra Định Dạng Tham Số Nghiêm Ngặt:** Bác bỏ mọi giá trị cấu hình sai kiểu dữ liệu (chuỗi rỗng, số âm, tỷ lệ phần trăm vượt quá 100%).

#### Nhóm 5: Giám Sát Sức Khỏe JVM & Live Telemetry Health Check (FR-ADM-25 → FR-ADM-30)
25. **FR-ADM-25 — Giám Sát Bộ Nhớ JVM Heap & Non-Heap:** Hiển thị biểu đồ đo lường RAM JVM sử dụng (Used Heap, Max Heap, Free Memory) theo thời gian thực.
26. **FR-ADM-26 — Tự Động Kích Hoạt Garbage Collection Cảnh Báo:** Gửi cảnh báo khi bộ nhớ JVM sử dụng vượt quá 85% ngưỡng trần.
27. **FR-ADM-27 — Kiểm Tra Độ Trễ Phản Hồi Database (DB Ping):** Đo lường thời gian thực thi của câu lệnh `SELECT 1` đến SQL Server định kỳ mỗi 60 giây.
28. **FR-ADM-28 — Thống Kê Số Lượng Luồng Xử Lý (Active Thread Count):** Theo dõi số lượng Worker Threads đang hoạt động của Tomcat Web Server tránh nghẽn luồng.
29. **FR-ADM-29 — Xuất Báo Cáo Sức Khỏe Định Dạng JSON:** Endpoint `/admin/api/health` cung cấp dữ liệu chẩn đoán sức khỏe hệ thống phục vụ Prometheus/Grafana.
30. **FR-ADM-30 — Giao Diện Quản Trị Tương Thích Thiết Bị Di Động:** Toàn bộ bảng điều khiển Admin Command Center có thiết kế Responsive thích ứng mượt mà trên iPad và Smartphone.

---

### PHẦN XVII: MASTER FRS QUẢN LÝ CHUỖI CUNG ỨNG, NHÀ CUNG CẤP & NHẬP KHO FIFO (FR-SUP-01 → FR-SUP-30)

*Bao phủ: `NhaCungCap.java`, `PhieuNhapKho.java`, `ChiTietPhieuNhap.java`, FIFO COGS Engine, Công Nợ NCC.*

#### Nhóm 1: Quản Trị Danh Mục Nhà Cung Cấp Chính Hãng (FR-SUP-01 → FR-SUP-06)
1. **FR-SUP-01 — Hồ Sơ Đối Tác Đại Diện Hãng:** Quản lý thông tin chi tiết các nhà phân phối chính thức cầu lông (Yonex Sunrise, Victor Vietnam, Lining Sport, Mizuno).
2. **FR-SUP-02 — Xác Thực Mã Số Thuế Doanh Nghiệp NCC:** Kiểm tra tính hợp lệ của mã số thuế (10 chữ số hoặc 13 chữ số) của nhà cung cấp.
3. **FR-SUP-03 — Hợp Đồng & Chiết Khấu Đại Lý Cấp 1:** Ghi nhận tỷ lệ chiết khấu thương mại theo hợp đồng đại lý phân phối chính thức (từ 25% đến 40% giá niêm yết).
4. **FR-SUP-04 — Đánh Giá Uy Tín Nhà Cung Cấp (Vendor Rating):** Chấm điểm nhà cung cấp theo các tiêu chí: Đúng hẹn giao hàng, tỷ lệ hàng lỗi đổi trả, chính sách hỗ trợ bảo hành.
5. **FR-SUP-05 — Quản Lý Trạng Thái Hợp Tác:** Trạng thái hoạt động (`1: Hoạt động`, `0: Tạm ngừng`, `-1: Chấm dứt hợp tác`).
6. **FR-SUP-06 — Chống Trùng Lặp Nhà Cung Cấp:** Ràng buộc duy nhất trên Mã số thuế và Tên nhà cung cấp trong cơ sở dữ liệu.

#### Nhóm 2: Quy Trình Lập Phiếu Nhập Kho & Quản Lý Số Lô (FR-SUP-07 → FR-SUP-12)
7. **FR-SUP-07 — Khởi Tạo Phiếu Nhập Kho Chính Ngạch:** Lập phiếu nhập kho ghi nhận mã phiếu độc nhất (`PNK-[YEAR][MONTH]-[SEQUENCE]`), mã NCC, người lập phiếu và ngày nhập.
8. **FR-SUP-08 — Chi Tiết Sản Phẩm Nhập Kho:** Ghi nhận từng mặt hàng: Mã sản phẩm, số lượng nhập, đơn giá vốn nhập kho, thành tiền từng dòng.
9. **FR-SUP-09 — Quản Lý Số Lô Hàng Hóa (Batch/Lot Number):** Bắt buộc nhập mã số lô hàng (ví dụ: `LOT-2026-09A`) để phục vụ truy xuất nguồn gốc và bảo hành.
10. **FR-SUP-10 — Ghi Nhận Ngày Sản Xuất & Hạn Sử Dụng:** Lưu trữ ngày sản xuất của các mặt hàng có hạn sử dụng như quả cầu lông (ống cầu lông dễ bị khô lông vũ) và quấn cán cao su.
11. **FR-SUP-11 — Kiểm Tra Chất Lượng Hàng Nhập (QC Inspection):** Phân loại số lượng đạt tiêu chuẩn nhập kho và số lượng bị lỗi bao bì/móp méo cần trả về nhà cung cấp.
12. **FR-SUP-12 — Tự Động Tính Tổng Tiền Phiếu Nhập:** Tổng giá trị phiếu nhập bằng tổng thành tiền của tất cả các dòng chi tiết nhập kho.

#### Nhóm 3: Thuật Toán Tính Giá Vốn Hàng Bán FIFO & Bình Quân (FR-SUP-13 → FR-SUP-18)
13. **FR-SUP-13 — Phương Pháp Nhập Trước Xuất Trước (FIFO):** Hàng nhập vào kho trước với giá vốn cũ sẽ được ưu tiên xuất bán trước để tính giá vốn hàng bán (COGS).
14. **FR-SUP-14 — Tính Toán Tự Động Giá Vốn COGS Khi Bán Hàng:** Khi một đơn hàng xuất kho, hệ thống tự động bóc tách số lượng từ các lô cũ và nhân với đơn giá vốn tương ứng.
15. **FR-SUP-15 — Phương Pháp Bình Quân Gia Quyền Dự Phòng (Moving Average):** Hỗ trợ chuyển đổi sang phương pháp tính giá vốn bình quân gia quyền di động sau mỗi lần nhập hàng.
16. **FR-SUP-16 — Bất Biến Giá Vốn Của Phiếu Đã Duyệt:** Khi phiếu nhập đã được duyệt chuyển sang trạng thái hoàn tất, đơn giá nhập kho không được phép chỉnh sửa hồi tố.
17. **FR-SUP-17 — Biên Bản Điều Chỉnh Giá Vốn:** Nếu có phát sinh chiết khấu thương mại bổ sung từ hãng, bắt buộc lập phiếu điều chỉnh giá vốn riêng kèm lý do.
18. **FR-SUP-18 — Đối Soát Số Dư Kho Giá Vốn Định Kỳ:** Báo cáo tổng giá trị tài sản tồn kho theo giá vốn thực tế phục vụ lập bảng cân đối kế toán.

#### Nhóm 4: Tự Động Đồng Bộ Tồn Kho & Kiểm Soát Ngưỡng Báo Động (FR-SUP-19 → FR-SUP-24)
19. **FR-SUP-19 — Tự Động Tăng Tồn Kho SAN_PHAM:** Ngay khi phiếu nhập kho được duyệt, cột `soLuongTon` trong bảng `SAN_PHAM` tự động được cộng dồn chính xác.
20. **FR-SUP-20 — Đồng Bộ Realtime Lên Giao Diện Bán Hàng:** Sản phẩm vừa được nhập kho ngay lập tức chuyển trạng thái "Còn hàng" trên trang chi tiết sản phẩm cho khách đặt mua.
21. **FR-SUP-21 — Ghi Vết Lịch Sử Biến Động Kho:** Mọi biến động tăng kho từ phiếu nhập đều được ghi vào bảng lịch sử kho kèm mã phiếu nhập liên kết.
22. **FR-SUP-22 — Giới Hạn Sức Chứa Kho Hàng:** Cảnh báo khi tổng số lượng hàng hóa trong kho vượt quá định mức diện tích lưu trữ của cửa hàng.
23. **FR-SUP-23 — Kiểm Kê Kho Thực Tế & Lập Phiếu Điều Chỉnh:** Cho phép kiểm đếm tồn kho thực tế định kỳ hàng tháng, lập phiếu cân bằng thừa/thiếu kho có phê duyệt.
24. **FR-SUP-24 — Chống Ghi Đè Đồng Thời (Optimistic Locking On Stock):** Sử dụng kiểm tra phiên bản dữ liệu ngăn chặn việc cộng/trừ tồn kho sai lệch khi nhiều giao dịch diễn ra cùng lúc.

#### Nhóm 5: Quản Lý Công Nợ Phải Trả Nhà Cung Cấp (FR-SUP-25 → FR-SUP-30)
25. **FR-SUP-25 — Ghi Nhận Công Nợ Phải Trả Từ Phiếu Nhập:** Phiếu nhập kho phát sinh nghĩa vụ nợ phải trả NCC tương ứng với tổng tiền hàng.
26. **FR-SUP-26 — Theo Dõi Hạn Nợ (Payment Terms):** Ghi nhận kỳ hạn thanh toán theo hợp đồng (trả ngay, 15 ngày, 30 ngày, 45 ngày).
27. **FR-SUP-27 — Quy Trình Thanh Toán Công Nợ Nhà Cung Cấp:** Lập phiếu chi tiền mặt hoặc ủy nhiệm chi ngân hàng để giảm trừ công nợ phải trả.
28. **FR-SUP-28 — Hỗ Trợ Thanh Toán Nhiều Lần:** Cho phép thanh toán công nợ từng đợt (`CHUA_THANH_TOAN` → `THANH_TOAN_MOT_PHAN` → `DA_THANH_TOAN`).
29. **FR-SUP-29 — Đối Soát Công Nợ Định Kỳ Với Đại Lý Hãng:** Xuất biên bản đối soát công nợ chi tiết từng đơn hàng, từng khoản thanh toán gửi đối tác hãng.
30. **FR-SUP-30 — Báo Cáo Tuổi Nợ Nhà Cung Cấp (Aging Report):** Phân loại công nợ theo thời hạn: Trong hạn, quá hạn 1-30 ngày, quá hạn 31-60 ngày, quá hạn trên 60 ngày.

---

### PHẦN XVIII: MASTER FRS DỊCH VỤ ĐAN VỢT CẦU LÔNG CHUYÊN NGHIỆP & BẢO HÀNH ĐIỆN TỬ (FR-STR-01 → FR-STR-30)

*Bao phủ: `DichVuDanCuoc.java`, `BaoHanhSanPham.java`, Stringer POS, Căng cước Lbs/Kg, Laser Serial.*

#### Nhóm 1: Phiếu Tiếp Nhận Dịch Vụ Đan Cước Vợt Cầu Lông (FR-STR-01 → FR-STR-06)
1. **FR-STR-01 — Tiếp Nhận Vợt Cầu Lông Tại Quầy Hoặc Online:** Tạo phiếu dịch vụ đan cước chuyên biệt với mã vé định danh duy nhất (`STR-[YEAR][MONTH]-[SEQUENCE]`).
2. **FR-STR-02 — Ghi Nhận Thông Tin Khách Hàng & Cây Vợt:** Lưu trữ họ tên, số điện thoại, tên cây vợt (ví dụ: Yonex Astrox 100ZZ, Victor Thruster Ryuga, Lining Axforce 90).
3. **FR-STR-03 — Lựa Chọn Dòng Cước Thi Đấu:** Cho phép khách hàng chọn loại cước cao cấp: Yonex BG65, BG65Ti, BG80, BG66 Ultimax, Nanogy 98, Exbolt 63, Exbolt 65, Lining No.1, Victor VBS-66N.
4. **FR-STR-04 — Tùy Chọn Khách Tự Mang Cước Đến:** Cho phép khách hàng mang cước riêng tới, cửa hàng chỉ thu tiền công đan vợt (tiền cước = 0 VNĐ).
5. **FR-STR-05 — Ghi Nhận Tình Trạng Khung Vợt Khi Nhận:** Kiểm tra và ghi chú các vết trầy xước, nứt viền hoặc lún gen có sẵn trước khi đưa vào máy đan tránh tranh chấp.
6. **FR-STR-06 — In Phiếu Tiếp Nhận & Tem Dán Khung Vợt:** Sinh phiếu biên nhận và in tem mã vạch dán lên cán vợt để nhận diện chính xác.

#### Nhóm 2: Quy Chuẩn Kỹ Thuật Đan Vợt & Chuyển Đổi Sức Căng (FR-STR-07 → FR-STR-12)
7. **FR-STR-07 — Nhập Mức Căng Cước Bằng Kilogram (Kg):** Cho phép nhập số ký căng từ 8.5 kg đến 14.0 kg với bước nhảy 0.5 kg.
8. **FR-STR-08 — Tự Động Quy Đổi Sang Pounds (Lbs):** Áp dụng công thức chuẩn quốc tế: $\text{Tension (lbs)} = \text{Tension (kg)} \times 2.20462$, làm tròn 1 chữ số thập phân (`HALF_UP`).
9. **FR-STR-09 — Cảnh Báo Vượt Mức Căng Tối Đa Khung Vợt:** Cảnh báo đỏ nếu mức căng yêu cầu vượt quá thông số khuyến cáo khắc trên đũa vợt (Max Tension) tránh làm sập khung.
10. **FR-STR-10 — Lựa Chọn Kiểu Đan Chuẩn Quốc Tế:** Hỗ trợ các kiểu đan chuyên nghiệp: Kiểu đan 2 nút truyền thống, kiểu đan 4 nút chuẩn Yonex, kiểu đan Haribito Nhật Bản tăng độ êm.
11. **FR-STR-11 — Cấu Hình Căng Dây Dọc & Dây Ngang Riêng Biệt:** Cho phép thiết lập dây ngang căng hơn dây dọc 1 lbs đến 2 lbs theo chuẩn thi đấu quốc tế BWF.
12. **FR-STR-12 — Kiểm Tra Tình Trạng Gen Vợt (Grommets):** Hỗ trợ tích hợp dịch vụ thay gen vợt chống lún khung và gen liên kết trước khi xỏ cước.

#### Nhóm 3: Vòng Đời Trạng Thái & Điều Phối Kỹ Thuật Viên Đan Vợt (FR-STR-13 → FR-STR-18)
13. **FR-STR-13 — Máy Trạng Thái Phiếu Đan Vợt:** Tuân thủ chu trình khép kín: Tiếp nhận (`TIEP_NHAN`) $\rightarrow$ Đang đan (`DANG_DAN`) $\rightarrow$ Hoàn thành (`HOAN_THANH`) $\rightarrow$ Đã trả khách (`DA_TRA_KHACH`).
14. **FR-STR-14 — Phân Công Kỹ Thuật Viên Căng Cước:** Chỉ định thợ đan vợt phụ trách từng cây vợt, ghi nhận năng suất và chất lượng tay nghề của thợ.
15. **FR-STR-15 — Hẹn Giờ Bàn Giao & Đan Lấy Liền:** Ghi nhận thời gian hẹn trả khách (hỗ trợ dịch vụ đan lấy liền trong 30-45 phút).
16. **FR-STR-16 — Tự Động Gửi SMS / Zalo Khi Đan Vợt Xong:** Khi thợ chuyển trạng thái sang `HOAN_THANH`, hệ thống tự động gửi tin nhắn thông báo khách đến nhận vợt.
17. **FR-STR-17 — Kiểm Soát Doanh Thu Dịch Vụ Đan Cước:** Tách biệt rõ ràng doanh thu tiền cước (vật tư) và doanh thu tiền công đan vợt (dịch vụ).
18. **FR-STR-18 — Thống Kê Loại Cước & Số Cân Phổ Biến Nhất:** Báo cáo tỷ lệ các dòng cước bán chạy nhất và dải mức căng phổ biến của khách hàng.

#### Nhóm 4: Bảo Hành Điện Tử Serial Khắc Laser Chống Hàng Giả (FR-STR-19 → FR-STR-24)
19. **FR-STR-19 — Quản Lý Serial Vợt Khắc Laser Nón Vợt:** Lưu trữ mã Serial độc nhất khắc laser trên nón vợt và đũa vợt (chuẩn mã hóa Yonex, ví dụ: `99882211-JP`).
20. **FR-STR-20 — Tự Động Kích Hoạt Bảo Hành Khi Mua Vợt:** Khi đơn hàng chuyển sang trạng thái hoàn tất, tem bảo hành điện tử tự động được kích hoạt trên hệ thống.
21. **FR-STR-21 — Thời Hạn Bảo Hành Chuẩn Hãng:** Mặc định thời hạn bảo hành 12 tháng đối với vợt cao cấp chính hãng và 6 tháng đối với các dòng vợt phong trào.
22. **FR-STR-22 — Cổng Tra Cứu Bảo Hành Điện Tử Cho Khách:** Khách hàng chỉ cần nhập số điện thoại hoặc mã Serial vợt tại `/warranty` để kiểm tra nguồn gốc chính hãng và hạn bảo hành.
23. **FR-STR-23 — Tự Động Xác Định Trạng Thái Hết Hạn:** Thuộc tính `isExpired()` tự động so sánh thời gian hiện tại với ngày hết hạn để chuyển trạng thái sang `HET_HAN`.
24. **FR-STR-24 — Chống Giả Mạo Mã Serial Bảo Hành:** Mã serial được ký số băm với mã hóa đơn gốc, ngăn chặn hành vi mang vợt nhái trôi nổi đến yêu cầu bảo hành.

#### Nhóm 5: Quy Trình Thẩm Định Khung Vợt & Xử Lý Khiếu Nại (FR-STR-25 → FR-STR-30)
25. **FR-STR-25 — Tiếp Nhận Yêu Cầu Bảo Hành Vợt Gãy/Lún Khung:** Lập biên bản tiếp nhận bảo hành khi khách đem vợt bị nứt hoặc gãy khung đến cửa hàng.
26. **FR-STR-26 — Quy Trình Giám Định Khung Cùng Hãng Phân Phối:** Chụp ảnh chi tiết điểm gãy, nón vợt, mã laser và gửi mẫu về trung tâm bảo hành của hãng (Sunrise/Yonex).
27. **FR-STR-27 — Từ Chối Bảo Hành Khi Có Dấu Hiệu Va Chạm Ngoại Lực:** Nếu phát hiện vết đấu kiếm, va quẹt sân hoặc cọ xát mạnh, hệ thống chuyển sang trạng thái `TU_CHOI_DO_VA_CHAM` kèm biên bản thẩm định.
28. **FR-STR-28 — Đổi Cây Vợt Mới Khi Được Hãng Chấp Thuận:** Nếu hãng kết luận lỗi do vật liệu chế tạo (khung rỗng, bọt khí carbon), hệ thống lập phiếu đổi mới 1-đổi-1 cho khách hàng.
29. **FR-STR-29 — Tự Động Kích Hoạt Bảo Hành Cho Vợt Đổi Mới:** Cây vợt đổi mới được cấp mã serial mới và kích hoạt thời hạn bảo hành tiếp nối.
30. **FR-STR-30 — Lưu Trữ Hồ Sơ Lịch Sử Giám Định Đầy Đủ:** Mọi hình ảnh và kết quả thẩm định được lưu trữ vĩnh viễn trong hồ sơ `BaoHanhSanPham`.

---

### PHẦN XIX: MASTER FRS PHÂN QUYỀN RBAC NÂNG CAO & QUẢN LÝ CA LÀM VIỆC THU NGÂN (FR-RBC-01 → FR-RBC-30)

*Bao phủ: `CaLamViec.java`, RBAC Matrix, Chốt ca thu ngân, Lệch két tiền mặt, POS Cash Drawer.*

#### Nhóm 1: Ma Trận Phân Quyền Vai Trò Phân Cấp RBAC (FR-RBC-01 → FR-RBC-06)
1. **FR-RBC-01 — Định Nghĩa 5 Cấp Độ Vai Trò Chuẩn Doanh Nghiệp:**
   - `SUPER_ADMIN`: Toàn quyền quản trị cao nhất hệ thống.
   - `WAREHOUSE_MANAGER`: Quản lý kho, nhập hàng, kiểm kê và nhà cung cấp.
   - `CASHIER_POS`: Bán hàng tại quầy, quản lý đơn hàng, thanh toán và chốt ca thu ngân.
   - `STRINGER_TECH`: Kỹ thuật viên phụ trách dịch vụ đan vợt và tra cứu thông số kỹ thuật.
   - `CSKH_SUPPORT`: Chăm sóc khách hàng, tư vấn chat AI, hỗ trợ đổi trả và liên hệ.
2. **FR-RBC-02 — Phân Tách Quyền Hạn Tác Vụ Cốt Lõi (Separation of Concerns):** Nhân viên thu ngân và kỹ thuật viên đan vợt không được phép xem báo cáo tài chính hoặc sửa cấu hình hệ thống.
3. **FR-RBC-03 — Cấm Xâm Phạm Dữ Liệu Nhân Sự (Privilege Escalation Defense):** Chỉ `SUPER_ADMIN` mới có quyền tạo mới, chỉnh sửa quyền hạn hoặc đặt lại mật khẩu cho tài khoản Admin khác.
4. **FR-RBC-04 — Thu Hồi Quyền Tức Thì Khi Khóa Tài Khoản:** Ngay khi một tài khoản nhân viên bị chuyển trạng thái `trangThai = 0`, mọi phiên đăng nhập của nhân viên đó bị hủy ngay lập tức.
5. **FR-RBC-05 — Đăng Nhập Một Điểm Cố Định Tại Cửa Hàng (IP Binding):** Giới hạn tài khoản thu ngân chỉ được phép đăng nhập từ dải IP mạng nội bộ của cửa hàng.
6. **FR-RBC-06 — Ghi Log Toàn Bộ Thao Tác Phân Quyền:** Mọi hành vi gán quyền hoặc thay đổi vai trò đều được ghi nhận chi tiết vào nhật ký kiểm toán an ninh.

#### Nhóm 2: Kiểm Soát Truy Cập Từng Nút Bấm & Thao Tác (FR-RBC-07 → FR-RBC-12)
7. **FR-RBC-07 — Phân Quyền Mức Chức Năng (CRUD Permission Matrix):** Kiểm soát chi tiết các quyền: Xem (`VIEW`), Thêm (`CREATE`), Sửa (`EDIT`), Xóa (`DELETE`), Xuất file (`EXPORT`), Phê duyệt (`APPROVE`).
8. **FR-RBC-08 — Tự Động Ẩn Nút Bấm Không Đủ Quyền Trên Giao Diện:** Nếu tài khoản không có quyền `DELETE`, nút xóa trên giao diện bảng quản trị tự động bị ẩn hoặc vô hiệu hóa.
9. **FR-RBC-09 — Chặn Truy Cập Trực Tiếp Qua URL (Direct URL Tampering):** Nếu nhân viên cố tình gõ trực tiếp URL của chức năng không được phép, Servlet trả về mã lỗi `HTTP 403 Forbidden`.
10. **FR-RBC-10 — Xác Thực Hai Lớp (2FA) Cho Thao Tác Nhạy Cảm:** Bắt buộc nhập mã OTP hoặc xác thực mật khẩu cấp 2 trước khi thực hiện xóa dữ liệu lớn hoặc xuất báo cáo tài chính.
11. **FR-RBC-11 — Giới Hạn Xuất Dữ Liệu Khách Hàng (Anti-Data Scraping):** Nhân viên CSKH chỉ được xem thông tin từng khách hàng, cấm xuất toàn bộ danh sách khách hàng ra file Excel.
12. **FR-RBC-12 — Quản Lý Phiên Làm Việc Đồng Thời:** Một tài khoản nhân viên không được phép đăng nhập đồng thời trên hai thiết bị khác nhau tại cùng một thời điểm.

#### Nhóm 3: Quy Trình Mở Ca & Khai Báo Tiền Mặt Đầu Ca (FR-RBC-13 → FR-RBC-18)
13. **FR-RBC-13 — Khởi Tạo Ca Làm Việc Đầu Ngày / Đầu Ca:** Thu ngân bắt buộc thực hiện thao tác Mở ca trước khi có thể thực hiện thanh toán bất kỳ đơn hàng nào tại quầy POS.
14. **FR-RBC-14 — Khai Báo Số Tiền Mặt Ban Đầu Trong Két (Float Money):** Khai báo chính xác số tiền lẻ ban đầu trong két tiền phục vụ trả lại tiền thừa cho khách (ví dụ: 2.000.000 VNĐ).
15. **FR-RBC-15 — Xác Nhận Tiền Đầu Ca Giữa 2 Nhân Viên Bàn Giao:** Cho phép người bàn giao ca trước và người nhận ca sau cùng ký nhận số dư tiền mặt đầu ca.
16. **FR-RBC-16 — Ghi Nhận Thời Điểm Mở Ca Chính Xác Đến Từng Giây:** Lưu trữ `gioMoCa` tự động theo đồng hồ máy chủ SQL Server.
17. **FR-RBC-17 — Mỗi Thu Ngân Chỉ Được Mở 1 Ca Tại Một Thời Điểm:** Không cho phép mở ca mới nếu ca làm việc trước đó của nhân viên chưa được chốt sổ đóng ca.
18. **FR-RBC-18 — Cảnh Báo Nếu Két Tiền Đầu Ca Bằng 0:** Cảnh báo nhắc nhở thu ngân kiểm tra tiền lẻ trong két nếu số tiền khai báo đầu ca là 0 đồng.

#### Nhóm 4: Chốt Sổ Cuối Ca & Đối Soát Tiền Mặt - Chuyển Khoản (FR-RBC-19 → FR-RBC-24)
19. **FR-RBC-19 — Tự Động Phân Loại Nguồn Doanh Thu Trong Ca:** Tách biệt rõ ràng doanh thu thu bằng tiền mặt (`doanhThuTienMat`) và doanh thu thu qua chuyển khoản/VietQR (`doanhThuChuyenKhoan`).
20. **FR-RBC-20 — Tính Toán Số Tiền Mặt Lý Thuyết Phải Có Trong Két:** $\text{Tiền mặt dự kiến} = \text{Tiền mặt đầu ca} + \text{Doanh thu tiền mặt trong ca}$.
21. **FR-RBC-21 — Kiểm Đếm Tiền Mặt Thực Tế Cuối Ca:** Thu ngân đếm thực tế các cọc tiền mặt theo từng mệnh giá và nhập tổng số tiền kiểm đếm thực tế (`tienMatKiemKeCuoiCa`).
22. **FR-RBC-22 — Tự Động Tính Toán Chênh Lệch Két:** $\text{Chênh lệch} = \text{Tiền kiểm đếm thực tế} - \text{Tiền mặt dự kiến}$.
23. **FR-RBC-23 — Phân Loại Sai Lệch (Khớp / Thừa / Thiếu):**
    - Chênh lệch = 0: Khớp hoàn hảo.
    - Chênh lệch > 0: Thừa két tiền mặt.
    - Chênh lệch < 0: Hụt két tiền mặt (thiếu tiền).
24. **FR-RBC-24 — Chốt Đóng Ca Bất Biến (Shift Lock):** Ngay khi bấm "Chốt Sổ", ca làm việc chuyển sang trạng thái `DA_DONG_CHOT_SO` và khóa hoàn toàn dữ liệu.

#### Nhóm 5: Cơ Chế Giải Trình Chênh Lệch Két Tiền & Audit Ca Kíp (FR-RBC-25 → FR-RBC-30)
25. **FR-RBC-25 — Bắt Buộc Nhập Giải Trình Khi Két Bị Lệch:** Nếu phát sinh chênh lệch khác 0 đồng, hệ thống bắt buộc thu ngân phải nhập giải trình chi tiết vào ô `ghiChuGiaiTrinh`.
26. **FR-RBC-26 — Tự Động Gửi Báo Cáo Chốt Ca Cho Quản Lý:** Báo cáo tổng kết ca kíp kèm biên bản đối soát được tự động gửi qua email cho Cửa hàng trưởng và Kế toán.
27. **FR-RBC-27 — In Phiếu Bàn Giao Ca (Z-Report):** Hỗ trợ xuất và in phiếu kết thúc ca bán hàng tiêu chuẩn nhiệt K80 để lưu vào sổ kế toán.
28. **FR-RBC-28 — Đối Soát Doanh Thu Chuyển Khoản Với Sao Kê Ngân Hàng:** Tổng doanh thu chuyển khoản trong ca phải khớp với biến động số dư tài khoản MBBank nhận tiền.
29. **FR-RBC-29 — Tra Cứu Lịch Sử Ca Làm Việc Toàn Hệ Thống:** Admin có thể lọc xem lại toàn bộ các ca làm việc của từng nhân viên theo khoảng thời gian.
30. **FR-RBC-30 — Thống Kê Sai Lệch Két Theo Từng Thu Ngân:** Báo cáo tỷ lệ thừa/thiếu tiền mặt của từng nhân viên thu ngân phục vụ đánh giá KPI cuối tháng.

---

### PHẦN XX: MASTER FRS BÁO CÁO TÀI CHÍNH THUẾ, LỢI NHUẬN P&L & DỰ BÁO TỒN KHO AI 2026 (FR-FIN-01 → FR-FIN-30)

*Bao phủ: P&L Statement, Gross Margin %, Thuế VAT, AI Demand Forecasting, Reorder Point (ROP).*

#### Nhóm 1: Báo Cáo Kết Quả Kinh Doanh & Lãi Lỗ P&L Chuẩn Doanh Nghiệp (FR-FIN-01 → FR-FIN-06)
1. **FR-FIN-01 — Báo Cáo P&L (Profit and Loss Statement) Chuẩn Mực:** Cung cấp báo cáo tài chính lãi lỗ tổng thể theo chu kỳ ngày, tuần, tháng, quý, năm.
2. **FR-FIN-02 — Xác Định Doanh Thu Gộp (Gross Revenue):** Tổng giá trị niêm yết của tất cả các đơn hàng hoàn tất trong kỳ báo cáo.
3. **FR-FIN-03 — Xác Định Các Khoản Giảm Trừ Doanh Thu:** Bao gồm tổng giá trị chiết khấu khuyến mãi Voucher và chiết khấu đặc quyền thành viên VIP.
4. **FR-FIN-04 — Tính Toán Doanh Thu Thuần (Net Revenue):** $\text{Doanh thu thuần} = \text{Doanh thu gộp} - \text{Các khoản giảm trừ}$.
5. **FR-FIN-05 — Tính Toán Lợi Nhuận Gộp (Gross Profit):** $\text{Lợi nhuận gộp} = \text{Doanh thu thuần} - \text{Giá vốn hàng bán (COGS)}$.
6. **FR-FIN-06 — Tính Toán Tỷ Suất Biên Lợi Nhuận Gộp (Gross Margin %):** $\text{Gross Margin} = \frac{\text{Lợi nhuận gộp}}{\text{Doanh thu thuần}} \times 100\%$, làm tròn 1 chữ số thập phân (`HALF_UP`).

#### Nhóm 2: Phân Tích Cơ Cấu Lợi Nhuận Theo Ngành Hàng & Thương Hiệu (FR-FIN-07 → FR-FIN-12)
7. **FR-FIN-07 — Cơ Cấu Doanh Số & Lợi Nhuận Theo Danh Mục:** Phân tích tỷ trọng đóng góp của từng nhóm hàng: Vợt cầu lông, Giày cầu lông, Quần áo thể thao, Phụ kiện (quấn cán, túi vợt), Dịch vụ đan cước.
8. **FR-FIN-08 — Cơ Cấu Doanh Số Theo Thương Hiệu Phân Phối:** So sánh hiệu quả kinh doanh giữa các hãng Yonex, Victor, Lining, Mizuno.
9. **FR-FIN-09 — Top 10 Sản Phẩm Mang Lại Lợi Nhuận Cao Nhất:** Xếp hạng các mặt hàng "gà đẻ trứng vàng" có biên lợi nhuận cao nhất cửa hàng.
10. **FR-FIN-10 — Nhận Diện Mặt Hàng Biên Lợi Nhuận Kém (Margin Squeeze):** Cảnh báo các sản phẩm có biên lợi nhuận dưới 10% cần đàm phán lại giá nhập với nhà cung cấp.
11. **FR-FIN-11 — Phân Tích Hiệu Quả Chiến Dịch Khuyến Mãi:** Đánh giá lợi nhuận thực tế sau khi đã trừ đi chi phí voucher giảm giá và quà tặng giỏ hàng.
12. **FR-FIN-12 — Trực Quan Hóa Biểu Đồ Tài Chính Nâng Cao:** Tích hợp biểu đồ trực quan (Donut chart cho cơ cấu ngành hàng, Bar chart so sánh doanh thu vs chi phí).

#### Nhóm 3: Đối Soát Nghĩa Vụ Thuế VAT & Báo Cáo Kế Toán Trưởng (FR-FIN-13 → FR-FIN-18)
13. **FR-FIN-13 — Báo Cáo Tổng Hợp Thuế Giá Trị Gia Tăng Đầu Ra:** Tổng hợp số tiền thuế VAT 8% và 10% đã thu từ khách hàng qua các hóa đơn điện tử hợp lệ.
14. **FR-FIN-14 — Đối Soát Số Liệu Hóa Đơn VAT vs Doanh Thu Đơn Hàng:** Đảm bảo 100% doanh thu ghi nhận khớp với bảng kê hóa đơn điện tử phát hành, không có sai lệch ngoài sổ sách.
15. **FR-FIN-15 — Bảng Kê Hóa Đơn Điện Tử Bán Ra Định Kỳ:** Xuất file bảng kê hóa đơn bán ra theo mẫu chuẩn của Tổng Cục Thuế phục vụ kê khai thuế theo quý.
16. **FR-FIN-16 — Báo Cáo Thuế GTGT Đầu Vào Từ Phiếu Nhập Kho:** Tổng hợp số thuế GTGT đầu vào từ các hóa đơn VAT của nhà cung cấp phục vụ khấu trừ thuế.
17. **FR-FIN-17 — Tính Toán Thuế VAT Phải Nộp:** $\text{Thuế VAT phải nộp} = \text{VAT đầu ra} - \text{VAT đầu vào được khấu trừ}$.
18. **FR-FIN-18 — Ký Số & Khóa Sổ Báo Cáo Tài Chính Tháng:** Kế toán trưởng thực hiện ký số xác nhận báo cáo tài chính hàng tháng và khóa sổ kế toán.

#### Nhóm 4: Thuật Toán AI Dự Báo Nhu Cầu & Tốc Độ Tiêu Thụ Tồn Kho (FR-FIN-19 → FR-FIN-24)
19. **FR-FIN-19 — Thuật Toán Tính Tốc Độ Tiêu Thụ Bình Quân Ngày (Average Daily Demand):** Tính toán số lượng sản phẩm bán ra trung bình mỗi ngày dựa trên dữ liệu lịch sử bán hàng 30 ngày gần nhất.
20. **FR-FIN-20 — Dự Báo Nhu Cầu Tiêu Thụ 14 Ngày Tới:** Áp dụng mô hình hồi quy trọng số thời gian (Weighted Moving Average) dự báo lượng hàng cần thiết cho 2 tuần tiếp theo.
21. **FR-FIN-21 — Điều Chỉnh Hệ Số Nhu Cầu Theo Mùa Giải Cầu Lông (Seasonality Factor):** Tự động nhân hệ số $1.3 \times$ vào các dịp cao điểm thi đấu (tháng 6-8 mùa hè, giải vô địch thế giới, mùa tựu trường).
22. **FR-FIN-22 — Nhận Diện Mặt Hàng Bán Chậm / Tồn Kho Đóng Băng (Dead Stock):** Phát hiện các mã sản phẩm không phát sinh đơn hàng trong hơn 60 ngày liên tiếp.
23. **FR-FIN-23 — Đề Xuất Chiến Dịch Xả Hàng Cho Mặt Hàng Tồn Lâu:** AI tự động gợi ý tạo voucher giảm giá hoặc đưa vào danh sách Flash Sale để giải phóng vốn lưu động.
24. **FR-FIN-24 — Ước Tính Số Ngày Tồn Kho Còn Lại (Days of Inventory Remaining):** $\text{Days Remaining} = \frac{\text{Số lượng tồn kho hiện tại}}{\text{Tốc độ bán trung bình ngày}}$.

#### Nhóm 5: Điểm Đặt Hàng Lại Tối Ưu (Reorder Point) & Tồn Kho An Toàn (FR-FIN-25 → FR-FIN-30)
25. **FR-FIN-25 — Công Thức Điểm Đặt Hàng Lại (Reorder Point - ROP):** $\text{ROP} = (\text{Lượng tiêu thụ ngày} \times \text{Lead Time giao hàng}) + \text{Tồn kho an toàn}$.
26. **FR-FIN-26 — Tự Động Kích Hoạt Cảnh Báo Nhập Hàng:** Khi tồn kho thực tế giảm xuống nhỏ hơn hoặc bằng điểm đặt hàng lại ($\text{Current Stock} \le \text{ROP}$), hệ thống phát cảnh báo đề xuất nhập hàng.
27. **FR-FIN-27 — Tự Động Dự Thảo Phiếu Nhập Kho (Draft Purchase Order):** AI tự động điền sẵn mã sản phẩm, nhà cung cấp phân phối và số lượng đặt hàng kinh tế (EOQ) vào phiếu nhập nháp.
28. **FR-FIN-28 — Tồn Kho An Toàn Dự Phòng Rủi Ro Đứt Gãy Chuỗi Cung Ứng (Safety Stock):** Duy trì lượng tồn dự phòng tối thiểu đảm bảo giao hàng ngay cả khi nhà sản xuất giao chậm 3-5 ngày.
29. **FR-FIN-29 — Tối Ưu Hóa Chi Phí Lưu Kho & Chi Phí Đặt Hàng:** Cân đối giữa chi phí tồn đọng vốn và nguy cơ mất khách do hết hàng.
30. **FR-FIN-30 — Bảng Xếp Hạng Hiệu Quả Chu Kỳ Quay Vòng Vốn (Inventory Turnover):** Đo lường số lần vòng quay kho hàng trong năm để tối ưu hóa hiệu quả dòng tiền doanh nghiệp.

---

### PHẦN XXI: KẾT QUẢ KIỂM THỬ HỆ THỐNG TOÀN DIỆN (257/257 TESTS PASS 100% BUILD SUCCESS)

```text
[INFO] -------------------------------------------------------
[INFO]  T E S T S   E X E C U T I O N   S U M M A R Y
[INFO] -------------------------------------------------------
[INFO] Running com.javaweb.test.ProductCatalogAndCartMasterFRSVerificationTest     -> 20/20 PASS
[INFO] Running com.javaweb.test.InvoiceAndDocxMasterFRSVerificationTest             -> 18/18 PASS
[INFO] Running com.javaweb.test.MarketingEngagementAndAiAuditMasterFRSVerificationTest-> 17/17 PASS
[INFO] Running com.javaweb.test.UserAndCustomer360MasterFRSVerificationTest         -> 12/12 PASS
[INFO] Running com.javaweb.test.ComprehensiveHardening10MasterTest                   -> 12/12 PASS
[INFO] Running com.javaweb.test.EdgeCaseAndBusinessIntegrityTest                      -> 11/11 PASS
[INFO] Running com.javaweb.test.SecurityValidationTest                                -> 11/11 PASS
[INFO] Running com.javaweb.test.OrderAndCheckoutMasterFRSVerificationTest             -> 10/10 PASS
[INFO] Running com.javaweb.test.LuxuryUIAestheticAndVIP2026VerificationTest           -> 10/10 PASS
[INFO] Running com.javaweb.test.ModernArchitectureAndSecurityMasterFRSVerificationTest-> 8/8   PASS (TC-MOD-01 -> TC-MOD-04, TC-SEC-01 -> TC-SEC-04)
[INFO] Running com.javaweb.test.GamificationAndOmnichannelMasterFRSVerificationTest   -> 8/8   PASS (TC-AIR-01 -> TC-AIR-02, TC-GAM-01 -> TC-GAM-03, TC-OMN-01 -> TC-OMN-03)
[INFO] Running com.javaweb.test.AdminCommandCenterAndSupplyChainMasterFRSVerificationTest -> 8/8 PASS (TC-ADM-01 -> TC-ADM-04, TC-SUP-01 -> TC-SUP-04)
[INFO] Running com.javaweb.test.RacketStringingAndFinancialPnlMasterFRSVerificationTest   -> 8/8 PASS (TC-STR-01 -> TC-STR-04, TC-RBC-01 -> TC-RBC-02, TC-FIN-01 -> TC-FIN-02)
[INFO] Running com.javaweb.test.CustomerDebtAndInvoiceNotificationTest               -> 8/8   PASS
[INFO] Running com.javaweb.test.AICopilotActionAgentTest                              -> 8/8   PASS
[INFO] Running com.javaweb.test.FinalSecurityAndUserManagementHardeningTest           -> 7/7   PASS
[INFO] Running com.javaweb.test.AdminUserAndAddressIntegrationTest                    -> 7/7   PASS
[INFO] Running com.javaweb.test.UltraSecurityAndIntegrityEnterpriseTest               -> 7/7   PASS
[INFO] Running com.javaweb.test.AdminLayoutVerificationTest                           -> 6/6   PASS
[INFO] Running com.javaweb.test.Age18PlusAndFullScreen2026VerificationTest             -> 6/6   PASS
[INFO] Running com.javaweb.test.DocxInvoiceAndSecurityAuditTest                       -> 6/6   PASS
[INFO] Running com.javaweb.test.WebBugFixesTest                                       -> 6/6   PASS
[INFO] Running com.javaweb.test.MSTAndInvoiceAccuracyVerificationTest                 -> 5/5   PASS
[INFO] Running com.javaweb.test.PasswordUtilTest                                      -> 5/5   PASS
[INFO] Running com.javaweb.test.VietnamAdministrativeUnits2025Test                    -> 5/5   PASS
[INFO] Running com.javaweb.test.FlashSaleDiscountTest                                 -> 5/5   PASS
[INFO] Running com.javaweb.test.ConnectionPoolAndSchemaIntegrityTest                  -> 4/4   PASS
[INFO] Running com.javaweb.test.LoyaltyServiceTest                                    -> 4/4   PASS
[INFO] Running com.javaweb.test.MasterUpgradeTest                                     -> 4/4   PASS
[INFO] Running com.javaweb.test.AccountSidebarAndCustomer360VerificationTest           -> 4/4   PASS
[INFO] Running com.javaweb.test.CartCalculationTest                                   -> 3/3   PASS
[INFO] Running com.javaweb.test.CSRFUtilsTest                                         -> 3/3   PASS
[INFO] Running com.javaweb.test.LoginDiagnosisTest                                    -> 1/1   PASS
[INFO] -------------------------------------------------------
[INFO] Results:
[INFO] Tests run: 257, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS (Total time: 18.073 s)
[INFO] -------------------------------------------------------
```




