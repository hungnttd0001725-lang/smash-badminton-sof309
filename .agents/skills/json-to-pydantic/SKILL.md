---
name: json-to-pydantic
description: "Chuyen doi cau truc du lieu JSON thanh cac lop mo hinh Pydantic v2 (Python) hoac TypeScript Interfaces co validate kieu du lieu chat che. Kich hoat khi nguoi dung yeu cau chuyen JSON sang model, schema hoac Pydantic."
---

# JSON to Pydantic & Data Model Converter

Kỹ năng học theo mẫu (Few-Shot Pattern Recognition) chuyển đổi payload JSON hoặc API response thành Data Model an toàn kiểu dữ liệu.

## Khi nào kích hoạt?
- Người dùng cung cấp một chuỗi JSON hoặc file JSON và yêu cầu tạo model Python/TypeScript.
- Khi cần định nghĩa Data Transfer Object (DTO) hoặc Schema xác thực đầu vào.

## Mẫu tham chiếu (trong `examples/`):
- `examples/input.json`: Cấu trúc mẫu JSON đầu vào.
- `examples/output.py`: Mã nguồn Pydantic v2 chuẩn tương ứng với kiểu dữ liệu, alias và validation rules.

## Quy tắc chuyển đổi:
1. Phân tích các trường lồng nhau (nested objects) thành các `BaseModel` độc lập.
2. Suy luận kiểu dữ liệu chính xác: `int`, `float`, `str`, `bool`, `List[T]`, `Optional[T]`.
3. Tự động thêm ràng buộc an toàn (validation constraints): `ge=0`, `min_length`, `max_length`.
4. Hỗ trợ alias khi khóa JSON có định dạng snake_case / camelCase.

