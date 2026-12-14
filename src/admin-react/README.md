# BadmintonShop — Modern Enterprise Admin Dashboard

Hệ thống quản trị thương mại điện tử chuyên nghiệp dành cho **BadmintonShop**, xây dựng trên nền tảng React 18, TypeScript, Vite, Tailwind CSS, Zustand, và Recharts.

---

## 🏸 Cấu trúc điều hướng thanh bên trái (Sidebar Navigation)

Mọi chức năng trên thanh sidebar bên trái đều được liên kết chính xác đến trang chức năng độc lập chuyên biệt, **tuyệt đối không bị chuyển hướng về Dashboard**:

| Chức năng | Đường dẫn (Route) | Mô tả & Nghiệp vụ |
| :--- | :--- | :--- |
| **Dashboard** | `/dashboard` | Tổng quan doanh thu, KPI tăng trưởng, biểu đồ dòng tiền 7 ngày, tỷ trọng danh mục, đơn hàng gần đây |
| **Sản phẩm** | `/products` | Quản lý thiết bị (Vợt, Giày, Cầu...), bộ lọc trạng thái & tồn kho, modal thêm/sửa, xem chi tiết, xóa an toàn |
| **Danh mục** | `/categories` | Nhóm phân loại thiết bị cầu lông, đếm sản phẩm theo thời gian thực, bảo vệ chống xóa danh mục còn hàng |
| **Đơn hàng** | `/orders` | Chu trình 5 trạng thái chuẩn tiếng Việt (`Chờ xác nhận`, `Đang xử lý`, `Đang giao hàng`, `Hoàn thành`, `Đã hủy`), lọc theo tab, hóa đơn chi tiết |
| **Khách hàng** | `/customers` | Hồ sơ thành viên, điểm VIP tích lũy, tổng chi tiêu, lịch sử đặt hàng, bộ lọc phân quyền |
| **Báo cáo** | `/analytics` | Phân tích doanh số đa khung thời gian (7 ngày, 30 ngày, 90 ngày), AOV, tỷ lệ hoàn tất đơn, xuất file CSV |
| **Tin nhắn** | `/messages` | Hộp thư hỗ trợ khách hàng chia 2 cột (split view), đánh dấu đọc/chưa đọc, phản hồi email tức thì |
| **Cài đặt** | `/settings` | Thông tin cửa hàng, chính sách freeship & phí vận chuyển, cổng thanh toán (COD / Chuyển khoản QR), bảo mật Admin |

---

## 🚀 Hướng dẫn khởi chạy

```bash
# 1. Cài đặt các gói phụ thuộc
npm install

# 2. Khởi chạy môi trường phát triển (Dev server)
npm run dev

# 3. Biên dịch bản đóng gói thương mại (Production build)
npm run build

# 4. Xem trước bản build trên máy chủ cục bộ
npm run preview -- --port 4173
```

---

## 🎨 Điểm nổi bật về UI/UX

- **Design System cao cấp**: Tông màu chủ đạo Emerald (`#059669`) đặc trưng cho bộ môn Cầu Lông, kết hợp hệ thống Dark Mode / Light Mode mượt mà.
- **Micro-animations & Phản hồi thời gian thực**: Toasts thông báo tự động ẩn sau 4 giây, hộp thoại xác nhận (Confirm Dialog) an toàn trước khi xóa dữ liệu.
- **Responsive Layout**: Hỗ trợ đầy đủ màn hình từ Mobile Drawer đến Màn hình máy tính Desktop mở rộng với tính năng thu gọn Sidebar.
