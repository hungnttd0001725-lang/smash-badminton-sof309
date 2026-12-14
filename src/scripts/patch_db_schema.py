# -*- coding: utf-8 -*-
with open("src/main/java/com/javaweb/connect/UpdateDBSchema.java", "r", encoding="utf-8") as f:
    c = f.read()

target = """                // Tự động liên kết ảnh đại diện nếu tệp ảnh đã tồn tại trên đĩa
                stmt.execute("UPDATE NGUOI_DUNG SET HinhAnh = 'assets/img/profile/5_datnguyen632009.jpg' WHERE (MaNguoiDung = 2 OR Email = 'datnguyen632009@gmail.com')");
                stmt.execute("IF EXISTS (SELECT 1 FROM NGUOI_DUNG_PROFILE WHERE MaNguoiDung = 2) " +
                             "UPDATE NGUOI_DUNG_PROFILE SET HinhAnhDaiDien = 'assets/img/profile/5_datnguyen632009.jpg' WHERE MaNguoiDung = 2");"""

replacement = """                // Tự động liên kết ảnh đại diện hợp lệ nếu chưa có hoặc đang trỏ tới tệp 5_datnguyen cũ không tồn tại
                stmt.execute("UPDATE NGUOI_DUNG SET HinhAnh = 'assets/img/profile/2_datnguyen632009.jpg' WHERE (MaNguoiDung = 2 OR Email = 'datnguyen632009@gmail.com') AND (HinhAnh IS NULL OR LTRIM(RTRIM(HinhAnh)) = '' OR HinhAnh LIKE '%5_datnguyen%')");
                stmt.execute("IF EXISTS (SELECT 1 FROM NGUOI_DUNG_PROFILE WHERE MaNguoiDung = 2) " +
                             "UPDATE NGUOI_DUNG_PROFILE SET HinhAnhDaiDien = 'assets/img/profile/2_datnguyen632009.jpg' WHERE MaNguoiDung = 2 AND (HinhAnhDaiDien IS NULL OR LTRIM(RTRIM(HinhAnhDaiDien)) = '' OR HinhAnhDaiDien LIKE '%5_datnguyen%')");"""

# Normalize CRLF
c_norm = c.replace("\r\n", "\n")
target_norm = target.replace("\r\n", "\n")
replacement_norm = replacement.replace("\r\n", "\n")

if target_norm in c_norm:
    c_norm = c_norm.replace(target_norm, replacement_norm, 1)
    if "\r\n" in c:
        c = c_norm.replace("\n", "\r\n")
    else:
        c = c_norm
    with open("src/main/java/com/javaweb/connect/UpdateDBSchema.java", "w", encoding="utf-8") as f:
        f.write(c)
    print("UpdateDBSchema.java patched successfully")
else:
    print("Could not find target in UpdateDBSchema.java")

