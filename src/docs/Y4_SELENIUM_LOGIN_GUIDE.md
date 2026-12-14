# TÀI LIỆU Y4: KIỂM THỬ TỰ ĐỘNG SELENIUM WEBDRIVER + JUNIT 5 CHO WEBSITE BADMINTON SHOP

## 1. PHÂN TÍCH WEBSITE BADMINTON SHOP (MAPPING THỰC TẾ)

Dựa trên khảo sát trực tiếp mã nguồn hệ thống **SMASH Badminton Shop** (`META-INF/context.xml`, `LoginServlet.java`, `LogoutServlet.java`, `AuthFilter.java`, `ProfileServlet.java`, `CustomerCommandCenterServlet.java`, `login_v1.jsp`, `login_v2.jsp`, `header_v1.jsp`, `admin_header_v1.jsp`):

- **Base URL mặc định trên Tomcat:** `http://localhost:8080/badmintonshop.vn`
- **Trang Login:** `http://localhost:8080/badmintonshop.vn/login`
- **Tiêu đề trang (`<title>`):**
  - Giao diện mặc định V1 (`login_v1.jsp`): `Đăng Nhập Supreme Pro - Badminton Shop`
  - Giao diện V2 (`login_v2.jsp`): `Đăng Nhập Cyber V2 | Badminton Shop Pro Đà Nẵng`

### Bảng khảo sát HTML Element, ID, Name, CSS Selector và XPath

| Thành phần | Tệp nguồn JSP | ID | Name | CSS Selector (Chuẩn hóa V1 & V2) | XPath |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Trường Username / Email** | `login_v1.jsp` (647)<br>`login_v2.jsp` (328) | `email` | `email` | `input#email` hoặc `input[name='email']` | `//input[@id='email' or @name='email']` |
| **Trường Password** | `login_v1.jsp` (652)<br>`login_v2.jsp` (336) | `password` | `password` | `input#password` hoặc `input[name='password']` | `//input[@id='password' or @name='password']` |
| **Nút Submit** | `login_v1.jsp` (665)<br>`login_v2.jsp` (354) | `submitBtn` (V1)<br>`submitLoginBtn` (V2) | *(không có)* | `form button[type='submit']` | `//form//button[@type='submit']` |
| **Thông báo lỗi (Error)** | `login_v1.jsp` (569)<br>`login_v2.jsp` (272) | *(không có)* | *(không có)* | `div.alert.alert-danger` | `//div[contains(@class, 'alert-danger')]//span` |
| **Menu Dropdown Tài khoản** | `header_v1.jsp` (1909)<br>`header_v2.jsp` (2105) | *(không có)* | *(không có)* | `a[data-bs-toggle='dropdown'] .user-nav-name` | `//a[@data-bs-toggle='dropdown']//span[contains(@class,'user-nav-name')]` |
| **Nút Logout** | `header_v1.jsp` (1972)<br>`admin_header_v1.jsp` (366) | *(không có)* | *(không có)* | `a[href$='/logout']` | `//a[contains(@href, '/logout')]` |

### Các thông báo lỗi thực tế từ `LoginServlet.java`
1. **Sai tài khoản hoặc sai mật khẩu:** `"Tài khoản không tồn tại hoặc sai mật khẩu"`
2. **Email sai định dạng (chứa `@` nhưng không hợp lệ):** `"Định dạng Email không hợp lệ."`
3. **Username sai định dạng (không khớp `^[a-zA-Z0-9_]{3,50}$`):** `"Tên đăng nhập (Username) phải từ 3 đến 50 ký tự và không chứa ký tự đặc biệt."`
4. **Bỏ trống thông tin khi gửi lên Server:** `"Vui lòng nhập đầy đủ thông tin đăng nhập."`
5. **Nhập sai 5 lần liên tiếp (`LoginSecurityManager`):** `"Bạn đã nhập sai mật khẩu 5 lần liên tiếp. Tài khoản tạm thời bị khóa 5 phút để bảo đảm an toàn."`

### Khu vực Secure Area sau khi đăng nhập
- **Khách hàng (Customer):**
  - Tài khoản mẫu từ `Database/database.sql`: `datnguyen632009@gmail.com` / `Datnguyen2009@`
  - Sau đăng nhập chuyển về `/home`. Các khu vực bảo mật là `/customer/dashboard` và `/profile`. Nếu chưa đăng nhập hoặc đã `/logout`, truy cập trực tiếp sẽ bị đẩy về `/login`.
- **Quản trị viên (Admin):**
  - Tài khoản mẫu từ `Database/database.sql`: `admin@badminton.com` / `admin123`
  - Sau đăng nhập chuyển thẳng vào `/admin/dashboard` (được bảo vệ bởi `AuthFilter` trên pattern `/admin/*`).

---

## 2. BỘ 16 TEST CASES KIỂM THỬ CHỨC NĂNG LOGIN

| ID | Tên Test Case | Phương thức / Annotation | Kết quả mong đợi |
| :--- | :--- | :--- | :--- |
| `TC_LOGIN_01` | Kiểm tra tải trang Login | `@Test`, `driver.get()`, `getCurrentUrl()` | Mở `/login` thành công, form hiển thị đầy đủ |
| `TC_LOGIN_02` | Kiểm tra tiêu đề trang | `@Test`, `driver.getTitle()`, `Assertions` | Tiêu đề chứa `"Đăng Nhập"` và `"Badminton Shop"` |
| `TC_LOGIN_03` | Kiểm tra trường Username | `@Test`, `isDisplayed()`, `sendKeys()` | Ô `#email` hiển thị, enabled, nhận đúng text |
| `TC_LOGIN_04` | Kiểm tra trường Password | `@Test`, `isDisplayed()`, `getAttribute("type")` | Ô `#password` hiển thị, `type="password"` |
| `TC_LOGIN_05` | Kiểm tra nút Submit | `@Test`, `isDisplayed()`, `getText()` | Nút Submit hiển thị, enabled, chữ `"Đăng Nhập..."` |
| `TC_LOGIN_06` | Đăng nhập thành công (Customer) | `@Test`, `WebDriverWait`, `ExpectedConditions` | Đăng nhập với `datnguyen632009@gmail.com` chuyển hướng về `/home` |
| `TC_LOGIN_07` | Đăng nhập thành công (Admin) | `@Test`, `ExpectedConditions.urlContains` | Đăng nhập với `admin@badminton.com` vào `/admin/dashboard` |
| `TC_LOGIN_08` | Chuyển hướng Secure Area | `@Test`, `driver.get()` | Chưa login bị chặn; login xong vào được `/customer/dashboard` |
| `TC_LOGIN_09` | Kiểm tra nút Logout | `@Test`, `click()` | Nhấn Logout thành công, chuyển về `/home` |
| `TC_LOGIN_10` | Truy cập lại Secure Area sau Logout | `@Test`, `ExpectedConditions.urlContains` | Vào lại `/admin/dashboard` & `/profile` bị chặn về `/login` |
| `TC_LOGIN_11` | Username không hợp lệ (4 bộ data) | `@ParameterizedTest`, `@MethodSource` | Hiển thị lỗi tương ứng từ `LoginServlet` |
| `TC_LOGIN_12` | Password không hợp lệ (2 bộ data) | `@ParameterizedTest`, `@MethodSource` | Hiển thị `"Tài khoản không tồn tại hoặc sai mật khẩu"` |
| `TC_LOGIN_13` | Username bỏ trống | `@Test` | Trình duyệt chặn submit (`validationMessage`), giữ ở `/login` |
| `TC_LOGIN_14` | Password bỏ trống | `@Test` | Trình duyệt chặn submit (`validationMessage`), giữ ở `/login` |
| `TC_LOGIN_15` | Cả hai trường bỏ trống | `@Test` | Trình duyệt chặn submit, không rời khỏi `/login` |
| `TC_LOGIN_16` | Kiểm tra thông báo lỗi Server | `@Test`, `getText()` | Tắt `novalidate` HTML5 -> Server trả lỗi `"Vui lòng nhập đầy đủ thông tin đăng nhập."` |

---

## 3. HƯỚNG DẪN CÀI ĐẶT VÀ CHẠY TRÊN ECLIPSE TỪNG BƯỚC

### Bước 1: Chuẩn bị môi trường
1. Cài đặt **JDK 17+** (khuyến nghị **JDK 21** khớp với `pom.xml` hiện tại của dự án).
2. Cài đặt **Eclipse IDE for Enterprise Java and Web Developers**.
3. Cài đặt **Google Chrome** phiên bản mới nhất (WebDriverManager sẽ tự động tải `chromedriver.exe` tương thích).
4. Khởi động **Microsoft SQL Server** (khớp cấu hình `BadmintonShopDB` trong `DBConnection.java`) và deploy dự án lên **Apache Tomcat 10.1+** với context path `/badmintonshop.vn` (đảm bảo truy cập được `http://localhost:8080/badmintonshop.vn/login`).

### Bước 2: Import dự án Maven vào Eclipse
1. Mở Eclipse -> Chọn **File** -> **Import...**
2. Chọn **Maven** -> **Existing Maven Projects** -> Nhấn **Next**.
3. Tại mục **Root Directory**, trỏ tới thư mục gốc của dự án `website badminton` (nơi chứa file `pom.xml`).
4. Đảm bảo file `pom.xml` được tích chọn -> Nhấn **Finish**.
5. Chuột phải vào project -> **Maven** -> **Update Project...** (hoặc nhấn `Alt + F5`) -> Tích chọn **Force Update of Snapshots/Releases** -> **OK** để Maven tải `selenium-java` (`4.27.0`), `webdrivermanager` (`5.9.2`) và `junit-jupiter` (`5.10.2`).

### Bước 3: Chạy kiểm thử trên Eclipse
- **Cách 1 (Chạy bằng JUnit Runner của Eclipse):**
  1. Mở thư mục `src/test/java` -> package `com.javaweb.selenium`.
  2. Chuột phải vào file `LoginTest.java` -> Chọn **Run As** -> **JUnit Test**.
  3. Quan sát cửa sổ **JUnit** bên trái hiển thị kết quả từng test case (xanh = PASS, đỏ = FAIL) và tab **Console** hiển thị log `✅ [PASS]` / `❌ [FAIL]`.
- **Cách 2 (Chạy bằng Maven Surefire trên Eclipse hoặc Terminal):**
  1. Chuột phải vào `pom.xml` -> **Run As** -> **Maven build...**
  2. Tại mục **Goals**, nhập: `clean test -Dtest=LoginTest` (hoặc chạy trực tiếp `mvn clean test -Dtest=LoginTest` trong Terminal).
  3. Nếu muốn chạy ở chế độ ẩn trình duyệt (Headless): `mvn clean test -Dtest=LoginTest -Dheadless=true`.
  4. Nếu Tomcat chạy ở cổng khác (VD: `8081`): `mvn clean test -Dtest=LoginTest -DbaseUrl=http://localhost:8081/badmintonshop.vn`.

### Bước 4: Xem báo cáo kết quả & Ảnh chụp màn hình lỗi
- **Báo cáo Maven Surefire:** Xem tại thư mục `target/surefire-reports/` (gồm file `.txt` và `.xml` chi tiết cho `com.javaweb.selenium.LoginTest`).
- **Ảnh chụp màn hình khi có Test Case thất bại:** Tự động được lưu dưới dạng `.png` tại thư mục `target/screenshots/` theo định dạng `<TenPhuongThuc>_<NgayGio>.png`.
