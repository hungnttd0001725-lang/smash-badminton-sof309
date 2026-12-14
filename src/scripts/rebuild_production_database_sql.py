# -*- coding: utf-8 -*-
import os, sys, re

def build_database_sql():
    sql_path = 'Database/database.sql'
    with open(sql_path, 'r', encoding='utf-8') as f:
        content = f.read()

    # 1. Clean repetitive migration blocks in table definitions
    idx_t3_end = content.find("FOREIGN KEY (MaDanhMuc) REFERENCES DANH_MUC(MaDanhMuc)\n);\nGO")
    if idx_t3_end != -1:
        idx_t3_end += len("FOREIGN KEY (MaDanhMuc) REFERENCES DANH_MUC(MaDanhMuc)\n);\nGO\n")
    else:
        raise Exception("Could not find table 3 end")

    idx_t4_start = content.find("CREATE TABLE HINH_ANH_SAN_PHAM")
    if idx_t4_start == -1:
        raise Exception("Could not find CREATE TABLE HINH_ANH_SAN_PHAM")

    clean_t4_header = """
-- Đảm bảo tương thích di chuyển cột DacTinhThucChien (Idempotent Migration)
IF COL_LENGTH('SAN_PHAM', 'DacTinhThucChien') IS NULL
BEGIN
    ALTER TABLE SAN_PHAM ADD DacTinhThucChien NVARCHAR(MAX);
END;
GO

-- 4. Bảng HINH_ANH_SAN_PHAM
"""

    part1_and_t3 = content[:idx_t3_end]
    rest_from_t4 = content[idx_t4_start:]

    # 2. In rest_from_t4, ensure MA_GIAM_GIA has DonToiThieu
    if 'DonToiThieu' not in rest_from_t4[:rest_from_t4.find('CREATE TABLE GIO_HANG')]:
        rest_from_t4 = re.sub(
            r'NgayBatDau\s+DATETIME\s+NULL\s+--\s*Thời gian bắt đầu Flash Sale\s*\);',
            'NgayBatDau DATETIME NULL,  -- Thời gian bắt đầu Flash Sale\nDonToiThieu DECIMAL(18,2) DEFAULT 0 -- Giá trị đơn hàng tối thiểu áp dụng mã\n);',
            rest_from_t4
        )

    # 3. Ensure BAO_HANH_SAN_PHAM has NgayHenTra and MaPhieuBaoHanh
    if 'MaPhieuBaoHanh' not in rest_from_t4[:rest_from_t4.find('CREATE TABLE SYSTEM_CONFIG')]:
        rest_from_t4 = re.sub(
            r'MaDinhDanhDH\s+NVARCHAR\(200\)\s+NULL,',
            'MaDinhDanhDH NVARCHAR(200) NULL,\nNgayHenTra DATETIME NULL,\nMaPhieuBaoHanh VARCHAR(50) NULL,',
            rest_from_t4
        )

    assembled_schema = part1_and_t3 + clean_t4_header + rest_from_t4

    # 4. Locate Section 7 (Dữ liệu ban đầu) and extract 100 products
    idx_p7 = assembled_schema.find("-- PHẦN 7: DỮ LIỆU BAN ĐẦU")
    if idx_p7 == -1:
        idx_p7 = assembled_schema.find("-- PHẦN 7: DỮ LIỆU THỰC TOÀN DIỆN")
    if idx_p7 == -1:
        raise Exception("Could not find PHẦN 7")

    schema_and_logic = assembled_schema[:idx_p7]

    # Extract 100 products from original content
    idx_prod_start = content.find("SET IDENTITY_INSERT SAN_PHAM ON;")
    idx_prod_end = content.find("SET IDENTITY_INSERT SAN_PHAM OFF;\nGO", idx_prod_start)
    if idx_prod_start == -1 or idx_prod_end == -1:
        raise Exception("Could not find SAN_PHAM block")
    idx_prod_end += len("SET IDENTITY_INSERT SAN_PHAM OFF;\nGO\n")
    san_pham_block = content[idx_prod_start:idx_prod_end]

    # 5. Build Seed Data Section: ONLY NGUOI_DUNG, DANH_MUC, SAN_PHAM
    real_data_sql = f"""-- =========================================================================
-- PHẦN 7: DỮ LIỆU BAN ĐẦU HỆ THỐNG (CHỈ GIỮ NGUOI_DUNG, DANH_MUC, SAN_PHAM)
-- =========================================================================

-- 7.1. Tài khoản người dùng chính thức (Mật khẩu mặc định: admin123 | Chuẩn mã hóa PBKDF2)
SET IDENTITY_INSERT NGUOI_DUNG ON;
INSERT INTO NGUOI_DUNG (MaNguoiDung, HoTen, Email, MatKhau, Salt, SoDienThoai, DiaChi, CCCD, MaSoThue, VaiTro, TrangThai, DiemThuong, NgaySinh, Username, HinhAnh, NgayTao) VALUES 
    (1, N'Quản Trị Viên (Admin Master)', 'admin@badminton.com', 'admin123', '8685fec9ac48a64b480f12964fca5641', '0914340309', N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng', '048095000001', '0318999888', 'Admin', 'Active', 0, '1995-05-15', 'admin', NULL, '2026-01-01 08:00:00'),
    (2, N'Nguyễn Tiến Đạt', 'datnguyen632009@gmail.com', 'Datnguyen2009@', 'ee199affaa733875ce40367cf795334a', '0914340309', N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng', '048209002281', '048209002281', 'Customer', 'Active', 400, '2000-08-20', 'datnguyen632009', 'assets/img/profile/2_datnguyen632009.jpg', '2026-01-01 08:00:00');
SET IDENTITY_INSERT NGUOI_DUNG OFF;
GO

-- 7.2. Danh mục sản phẩm (5 Thương hiệu cầu lông hàng đầu thế giới)
SET IDENTITY_INSERT DANH_MUC ON;
INSERT INTO DANH_MUC (MaDanhMuc, TenDanhMuc, MoTa) VALUES
    (1, N'Vợt Cầu Lông Yonex', N'Thương hiệu vợt cầu lông số 1 thế giới đến từ Nhật Bản, dẫn đầu về công nghệ trợ lực và độ chính xác.'),
    (2, N'Vợt Cầu Lông Victor', N'Thương hiệu vợt danh tiếng đến từ Đài Loan, nổi bật với tốc độ vung vợt và khả năng phản tạt chớp nhoáng.'),
    (3, N'Vợt Cầu Lông Li-Ning', N'Thương hiệu thể thao hàng đầu châu Á, nổi tiếng với thiết kế khí động học thoát gió và sức mạnh smash hủy diệt.'),
    (4, N'Vợt Cầu Lông Mizuno', N'Đỉnh cao cơ khí chính xác Nhật Bản, cảm giác chạm cầu đầm chắc và khả năng triệt tiêu rung chấn hoàn hảo.'),
    (5, N'Vợt Cầu Lông Apacs', N'Dòng vợt bền bỉ chịu lực căng siêu khủng, mang lại hiệu năng thi đấu đỉnh cao với mức giá thành tối ưu.');
SET IDENTITY_INSERT DANH_MUC OFF;
GO

-- 7.3. 100 Sản phẩm vợt cầu lông chính hãng (Kèm đầy đủ thông số kỹ thuật & 100 mô tả đặc tính thực chiến)
{san_pham_block}

-- =========================================================================
-- PHẦN 8: KIỂM TRA TOÀN VẸN HỆ THỐNG SAU KHI THIẾT LẬP
-- =========================================================================
SELECT COUNT(*) AS TongSoBangHeThong FROM sys.tables WHERE is_ms_shipped = 0;
GO
SELECT COUNT(*) AS TongSoChiMuc FROM sys.indexes WHERE is_primary_key = 0 AND is_unique_constraint = 0 AND name IS NOT NULL;
GO
SELECT COUNT(*) AS TongSoSanPhamHienCo FROM SAN_PHAM;
GO
SELECT COUNT(*) AS SoSanPhamCoDacTinhThucChien FROM SAN_PHAM WHERE DacTinhThucChien IS NOT NULL AND LEN(DacTinhThucChien) > 0;
GO
SELECT TOP 5 MaSanPham, TenSanPham, ThuongHieu, Gia, LEFT(DacTinhThucChien, 75) + N'...' AS DacTinhThucChien_TomTat FROM SAN_PHAM ORDER BY MaSanPham ASC;
GO
-- =========================================================================
-- TRUY VẤN KIỂM ĐỊNH TOÀN BỘ CƠ SỞ DỮ LIỆU BADMINTON SHOP (33 BẢNG CỐT LÕI)
-- =========================================================================
SELECT * FROM NGUOI_DUNG;
SELECT * FROM DANH_MUC;
SELECT * FROM SAN_PHAM;
SELECT * FROM HINH_ANH_SAN_PHAM;
SELECT * FROM MA_GIAM_GIA;
SELECT * FROM GIO_HANG;
SELECT * FROM CHI_TIET_GIO_HANG;
SELECT * FROM DON_HANG;
SELECT * FROM CHI_TIET_DON_HANG;
SELECT * FROM THANH_TOAN;
SELECT * FROM DANH_GIA;
SELECT * FROM BANNER;
SELECT * FROM LIEN_HE;
SELECT * FROM TIN_TUC;
SELECT * FROM SAN_PHAM_YEU_THICH;
SELECT * FROM LOG_HE_THONG;
SELECT * FROM THONG_BAO;
SELECT * FROM PASSWORD_RESET_TOKEN;
SELECT * FROM HOA_DON;
SELECT * FROM HOA_DON_CHI_TIET;
SELECT * FROM BAO_HANH_SAN_PHAM;
SELECT * FROM SYSTEM_CONFIG;
SELECT * FROM DICH_VU_DAN_CUOC;
SELECT * FROM CA_LAM_VIEC;
SELECT * FROM NHA_CUNG_CAP;
SELECT * FROM PHIEU_NHAP_KHO;
SELECT * FROM CHI_TIET_PHIEU_NHAP;
SELECT * FROM TIN_NHAN_ADMIN;
SELECT * FROM ADMIN_REACT_PREFERENCES;
SELECT * FROM ADMIN_REACT_QUICK_ACTIONS;
SELECT * FROM ADMIN_REACT_AUDIT_LOG;
SELECT * FROM ADMIN_REACT_DASHBOARD_WIDGET;
SELECT * FROM NGUOI_DUNG_PROFILE;
GO

-- [SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_START]
IF EXISTS (SELECT 1 FROM NGUOI_DUNG WHERE Email = 'datnguyen632009@gmail.com' OR Username = 'datnguyen632009')
BEGIN
    UPDATE NGUOI_DUNG SET 
        HoTen = N'Nguyễn Tiến Đạt',
        SoDienThoai = '0914340309',
        DiaChi = N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng',
        CCCD = '048209002281',
        MaSoThue = '048209002281',
        NgaySinh = '2000-08-20',
        Username = 'datnguyen632009',
        HinhAnh = 'assets/img/profile/2_datnguyen632009.jpg',
        DiemThuong = 400
    WHERE Email = 'datnguyen632009@gmail.com' OR Username = 'datnguyen632009';
END;
GO
-- [SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_END]
"""

    full_final_sql = schema_and_logic + real_data_sql

    with open('Database/database.sql', 'w', encoding='utf-8') as f:
        f.write(full_final_sql)
    print("Successfully built production database.sql with ONLY NguoiDung, DanhMuc, SanPham seed inserts!")

if __name__ == '__main__':
    build_database_sql()
