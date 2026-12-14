---
name: git-commit-formatter
description: "Dinh dang va chuan hoa thong diep Git Commit theo quy chuan Conventional Commits (feat, fix, refactor, docs, chore, test, perf). Kich hoat khi nguoi dung yeu cau viet commit message hoac tao commit."
---

# Git Commit Formatter Skill

Kỹ năng định dạng thông điệp commit theo chuẩn quốc tế Conventional Commits v1.0.0.

## Khi nào kích hoạt?
- Người dùng yêu cầu tạo thông điệp Git commit (ví dụ: "viết commit message", "hãy commit thay đổi vừa rồi").
- Cần chuẩn hóa lịch sử commit theo định dạng chuyên nghiệp.

## Cấu trúc chuẩn Conventional Commits
```text
<type>(<scope>): <short summary>

[optional body explaining WHY the change was made]

[optional footer(s): BREAKING CHANGE, Closes #123]
```

### Phân loại Type:
- `feat`: Tính năng mới cho người dùng.
- `fix`: Sửa lỗi (bug fix) trong hệ thống.
- `refactor`: Tái cấu trúc code nhưng không thay đổi hành vi nghiệp vụ.
- `perf`: Tối ưu hóa hiệu năng, giảm thời gian thực thi.
- `test`: Bổ sung hoặc cập nhật unit tests/integration tests.
- `docs`: Cập nhật tài liệu, README, hướng dẫn kỹ thuật.
- `chore`: Cập nhật cấu hình build, dependencies, tooling.

## Quy tắc bắt buộc:
1. Dòng tiêu đề không vượt quá 72 ký tự, viết thì hiện tại ("add", "fix", không dùng "added", "fixed").
2. Chữ cái đầu tiên sau dấu `:` viết thường, không có dấu chấm ở cuối câu.
3. Phần thân (body) tập trung trả lời câu hỏi **VÌ SAO** thay vì **LÀM CÁI GÌ**.

