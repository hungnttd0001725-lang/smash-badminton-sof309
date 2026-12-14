---
name: license-header-adder
description: "Tu dong chen phan dau ban quyen (License Header - Apache 2.0, MIT) vao dau cac tap tin ma nguon theo quy chuan Google Open Source. Kich hoat khi nguoi dung yeu cau chen ban quyen, them copyright hoac license."
---

# License Header Adder Skill

Kỹ năng tự động quét và chèn thông tin bản quyền (Copyright / Open-Source License) vào đầu các tệp tin mã nguồn.

## Khi nào kích hoạt?
- Người dùng yêu cầu thêm header bản quyền cho tệp tin (ví dụ: "thêm license cho file", "chèn header bản quyền").
- Cần chuẩn hóa tài liệu tuân thủ chuẩn mã nguồn mở quốc tế.

## Mẫu License có sẵn (trong `resources/`):
- `resources/mit.txt`: Giấy phép MIT ngắn gọn, linh hoạt.
- `resources/apache-2.0.txt`: Giấy phép Apache 2.0 tiêu chuẩn doanh nghiệp.

## Quy tắc áp dụng:
1. Đọc nội dung mẫu tương ứng từ thư mục `resources/`.
2. Định dạng khối comment theo đúng cú pháp của ngôn ngữ lập trình:
   - Java / JavaScript / TypeScript / CSS: Khối comment `/* ... */`
   - Python / Shell / Bash: Khối comment `# ...`
   - HTML / JSP / XML: Khối comment `<!-- ... -->`
3. Đặt khối bản quyền ở dòng đầu tiên của tệp tin, giữ nguyên cấu trúc code bên dưới.

