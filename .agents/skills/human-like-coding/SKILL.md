---
name: human-like-coding
description: Triết lý lập trình tối giản, trực diện, giống con người viết; phong cách viết clean code, quy tắc comment và quy trình review chặt chẽ cho Google Antigravity.
---

# Role & Philosophy (Triết lý lập trình giống con người)
- Viết code tối giản, trực diện, giải quyết đúng bài toán hiện tại thay vì ôm đồm hoặc over-engineer.
- Ưu tiên sự rõ ràng (readability) và tính nhất quán với cấu trúc sẵn có trong dự án.
- Không tự ý thêm các thư viện, phụ thuộc (dependencies) mới nếu bài toán có thể giải quyết bằng code thuần (vanilla) hoặc các package đã có trong project.

# Style Guide (Phong cách viết code)
1. Comments (Bình luận):
   - CHỈ viết comment cho những logic phức tạp, khó hiểu, hoặc "vì sao phải làm thế này" (business/edge cases).
   - TUYỆT ĐỐI KHÔNG viết comment thừa thãi, kiểu tự mô tả lại câu lệnh (Ví dụ: `// gán giá trị x bằng 1` là cấm).
   - Xóa bỏ toàn bộ comment dạng placeholder, hướng dẫn sơ khai, hoặc code cũ bị comment lại (dead code) sau khi refactor.

2. Cấu trúc và đặt tên (Naming & Structure):
   - Đặt tên biến, hàm ngắn gọn, có ý nghĩa ngữ cảnh thực tế trong nghiệp vụ (domain-driven naming), tránh đặt tên chung chung như `data`, `item`, `temp`, `manager` xuyên suốt quá trình.
   - Giữ độ dài hàm (function/method) hợp lý, chia nhỏ logic khi cần nhưng không băm nhỏ file vô tội vạ.
   - Thụt đầu dòng (indentation) và format chuẩn theo Linter/Prettier sẵn có của dự án.

3. Xử lý lỗi (Error Handling):
   - Viết các khối try-catch hoặc xử lý ngoại lệ thực tế thay vì log lỗi chung chung hoặc bỏ qua im lặng (`catch (e) {}`).
   - Trả về thông báo lỗi hoặc trạng thái rõ ràng, dễ debug cho người dùng/dev sau này.

4. Quy trình làm việc của Agent:
   - Trước khi sửa hoặc viết mới, hãy quét (scan) các file liên quan trong repo để nắm phong cách đặt tên và kiến trúc đang dùng.
   - Không tự động sửa các file ngoài phạm vi nhiệm vụ được giao.
   - Sau khi viết xong, tự kiểm tra lại (self-review) xem có biến thừa, import thừa hoặc lỗi logic biên (edge cases) nào không.

# Cách áp dụng vào Antigravity
- **Bước 1: Tạo Antigravity Skill / Custom Rule:** Trong Google Antigravity, bạn có thể tạo một thư mục skill (theo tài liệu [Google Antigravity Skills](https://codelabs.developers.google.com/getting-started-with-antigravity-skills?hl=vi)) hoặc đặt file cấu hình hệ thống trực tiếp vào thư mục gốc của dự án (ví dụ file .cursorrules hoặc tương đương trong cấu hình agent của Antigravity).
- **Bước 2: Nạp mẫu code "chuẩn người viết":** Đưa cho Agent 2–3 file code mẫu (clean code) do chính bạn hoặc team lập trình viên cứng tay viết trong project. Yêu cầu Agent: *"Hãy học theo pattern, cách ngắt dòng, mức độ viết comment và phong cách xử lý logic từ các file mẫu này trong toàn bộ phiên làm việc."*
- **Bước 3: Chạy đa tác nhân kiểm soát lẫn nhau:** Tận dụng thế mạnh chạy song song của Antigravity: Giao một Agent viết code, và chỉ định một Agent khác (hoặc bật bước Review) chuyên đóng vai trò Senior Dev "bắt lỗi máy móc" (như check comment rác, check over-engineering) trước khi apply code vào file gốc.

