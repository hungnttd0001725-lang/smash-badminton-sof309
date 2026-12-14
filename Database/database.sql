-- =========================================================================
-- HỆ THỐNG CƠ SỞ DỮ LIỆU CỬA HÀNG CẦU LÔNG (BADMINTON SHOP DATABASE)
-- PHIÊN BẢN HỢP NHẤT TOÀN DIỆN 1 FILE DUY NHẤT (SINGLE SOURCE OF TRUTH)
-- ĐÃ HỢP NHẤT HOÀN TOÀN: update_100_products_combat_desc.sql VÀO database.sql
-- BẢO LƯU: 100% CẤU TRÚC 33 BẢNG, 22 CHỈ MỤC, 2 TRIGGERS, 2 VIEWS, 2 PROCEDURES,
--           100% DỮ LIỆU GỐC: CHỈ DUY NHẤT 3 BẢNG (NGUOI_DUNG, DANH_MUC, SAN_PHAM)
--           (2 TÀI KHOẢN, 5 DANH MỤC, 100 SẢN PHẨM & 100 MÔ TẢ ĐẶC TÍNH THỰC CHIẾN)
-- TỐI ƯU HÓA: TÍCH HỢP TRỰC TIẾP VÀO INSERT INTO, LOẠI BỎ TOÀN BỘ LỆNH UPDATE THỪA
-- TUÂN THỦ: ĐẦY ĐỦ LỆNH GO CHO TỪNG BATCH/LỆNH, BẢO TOÀN DỮ LIỆU, KHÔNG THÊM DỮ LIỆU ẢO
-- =========================================================================

IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = 'BadmintonShopDB')
BEGIN
    CREATE DATABASE BadmintonShopDB;
END;
GO

USE BadmintonShopDB;
GO

SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

-- =========================================================================
-- PHẦN 1: DỌN DẸP BẢNG CŨ (REVERSE DEPENDENCY SAFE DROP)
-- =========================================================================
IF OBJECT_ID('CHI_TIET_PHIEU_NHAP', 'U') IS NOT NULL DROP TABLE CHI_TIET_PHIEU_NHAP;
GO
IF OBJECT_ID('PHIEU_NHAP_KHO', 'U') IS NOT NULL DROP TABLE PHIEU_NHAP_KHO;
GO
IF OBJECT_ID('NHA_CUNG_CAP', 'U') IS NOT NULL DROP TABLE NHA_CUNG_CAP;
GO
IF OBJECT_ID('CA_LAM_VIEC', 'U') IS NOT NULL DROP TABLE CA_LAM_VIEC;
GO
IF OBJECT_ID('DICH_VU_DAN_CUOC', 'U') IS NOT NULL DROP TABLE DICH_VU_DAN_CUOC;
GO
IF OBJECT_ID('NGUOI_DUNG_PROFILE', 'U') IS NOT NULL DROP TABLE NGUOI_DUNG_PROFILE;
GO
IF OBJECT_ID('TIN_NHAN_ADMIN', 'U') IS NOT NULL DROP TABLE TIN_NHAN_ADMIN;
GO
IF OBJECT_ID('ADMIN_REACT_PREFERENCES', 'U') IS NOT NULL DROP TABLE ADMIN_REACT_PREFERENCES;
GO
IF OBJECT_ID('ADMIN_REACT_QUICK_ACTIONS', 'U') IS NOT NULL DROP TABLE ADMIN_REACT_QUICK_ACTIONS;
GO
IF OBJECT_ID('ADMIN_REACT_AUDIT_LOG', 'U') IS NOT NULL DROP TABLE ADMIN_REACT_AUDIT_LOG;
GO
IF OBJECT_ID('ADMIN_REACT_DASHBOARD_WIDGET', 'U') IS NOT NULL DROP TABLE ADMIN_REACT_DASHBOARD_WIDGET;
GO
IF OBJECT_ID('BAO_HANH_SAN_PHAM', 'U') IS NOT NULL DROP TABLE BAO_HANH_SAN_PHAM;
GO
IF OBJECT_ID('SYSTEM_CONFIG', 'U') IS NOT NULL DROP TABLE SYSTEM_CONFIG;
GO
IF OBJECT_ID('HOA_DON_CHI_TIET', 'U') IS NOT NULL DROP TABLE HOA_DON_CHI_TIET;
GO
IF OBJECT_ID('HOA_DON', 'U') IS NOT NULL DROP TABLE HOA_DON;
GO
IF OBJECT_ID('CHI_TIET_DON_HANG', 'U') IS NOT NULL DROP TABLE CHI_TIET_DON_HANG;
GO
IF OBJECT_ID('THANH_TOAN', 'U') IS NOT NULL DROP TABLE THANH_TOAN;
GO
IF OBJECT_ID('DON_HANG', 'U') IS NOT NULL DROP TABLE DON_HANG;
GO
IF OBJECT_ID('CHI_TIET_GIO_HANG', 'U') IS NOT NULL DROP TABLE CHI_TIET_GIO_HANG;
GO
IF OBJECT_ID('GIO_HANG', 'U') IS NOT NULL DROP TABLE GIO_HANG;
GO
IF OBJECT_ID('HINH_ANH_SAN_PHAM', 'U') IS NOT NULL DROP TABLE HINH_ANH_SAN_PHAM;
GO
IF OBJECT_ID('DANH_GIA', 'U') IS NOT NULL DROP TABLE DANH_GIA;
GO
IF OBJECT_ID('SAN_PHAM_YEU_THICH', 'U') IS NOT NULL DROP TABLE SAN_PHAM_YEU_THICH;
GO
IF OBJECT_ID('TIN_TUC', 'U') IS NOT NULL DROP TABLE TIN_TUC;
GO
IF OBJECT_ID('LOG_HE_THONG', 'U') IS NOT NULL DROP TABLE LOG_HE_THONG;
GO
IF OBJECT_ID('THONG_BAO', 'U') IS NOT NULL DROP TABLE THONG_BAO;
GO
IF OBJECT_ID('PASSWORD_RESET_TOKEN', 'U') IS NOT NULL DROP TABLE PASSWORD_RESET_TOKEN;
GO
IF OBJECT_ID('SAN_PHAM', 'U') IS NOT NULL DROP TABLE SAN_PHAM;
GO
IF OBJECT_ID('DANH_MUC', 'U') IS NOT NULL DROP TABLE DANH_MUC;
GO
IF OBJECT_ID('MA_GIAM_GIA', 'U') IS NOT NULL DROP TABLE MA_GIAM_GIA;
GO
IF OBJECT_ID('LIEN_HE', 'U') IS NOT NULL DROP TABLE LIEN_HE;
GO
IF OBJECT_ID('BANNER', 'U') IS NOT NULL DROP TABLE BANNER;
GO
IF OBJECT_ID('NGUOI_DUNG', 'U') IS NOT NULL DROP TABLE NGUOI_DUNG;
GO

-- =========================================================================
-- PHẦN 2: TẠO CẤU TRÚC BẢNG (33 TABLE SCHEMAS CHUẨN PRODUCTION)
-- =========================================================================
-- 1. Bảng NGUOI_DUNG
CREATE TABLE NGUOI_DUNG (
MaNguoiDung INT IDENTITY(1,1) PRIMARY KEY,
HoTen NVARCHAR(100) NOT NULL,
Email VARCHAR(100) NOT NULL UNIQUE,
MatKhau VARCHAR(255) NOT NULL,
Salt VARCHAR(255) NOT NULL,
SoDienThoai VARCHAR(15),
DiaChi NVARCHAR(255),
CCCD VARCHAR(20),
MaSoThue VARCHAR(30),
VaiTro NVARCHAR(50) DEFAULT 'Customer' CHECK (VaiTro IN ('Admin', 'Customer')),
TrangThai NVARCHAR(20) DEFAULT 'Active', -- 'Active' hoặc 'Locked'
DiemThuong INT DEFAULT 0,
NgayTao DATETIME DEFAULT GETDATE(),
NgaySinh DATE NULL, -- Ngày tháng năm sinh khách hàng (kiểm tra đủ 18 tuổi)
Username VARCHAR(50) NULL,
HinhAnh NVARCHAR(500) NULL
);
GO

-- 2. Bảng DANH_MUC
CREATE TABLE DANH_MUC (
MaDanhMuc INT IDENTITY(1,1) PRIMARY KEY,
TenDanhMuc NVARCHAR(100) NOT NULL,
MoTa NVARCHAR(500)
);
GO

-- 3. Bảng SAN_PHAM
CREATE TABLE SAN_PHAM (
MaSanPham INT IDENTITY(1,1) PRIMARY KEY,
MaDanhMuc INT NOT NULL,
TenSanPham NVARCHAR(200) NOT NULL,
MoTa NVARCHAR(MAX),
Gia DECIMAL(18,2) NOT NULL,
SoLuongTon INT NOT NULL DEFAULT 0,
ThuongHieu NVARCHAR(100),
LoaiVot NVARCHAR(50),
DoCung NVARCHAR(50),
ChatLieu NVARCHAR(100),
TrongLuong NVARCHAR(50),
TrangThai NVARCHAR(20) DEFAULT 'Active', -- 'Active' hoặc 'Hidden'
DacTinhThucChien NVARCHAR(MAX) NULL,
NgayCapNhat DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaDanhMuc) REFERENCES DANH_MUC(MaDanhMuc)
);
GO

-- Đảm bảo tương thích di chuyển cột DacTinhThucChien (Idempotent Migration)
IF COL_LENGTH('SAN_PHAM', 'DacTinhThucChien') IS NULL
BEGIN
    ALTER TABLE SAN_PHAM ADD DacTinhThucChien NVARCHAR(MAX);
END;
GO

-- 4. Bảng HINH_ANH_SAN_PHAM
CREATE TABLE HINH_ANH_SAN_PHAM (
MaHinhAnh INT IDENTITY(1,1) PRIMARY KEY,
MaSanPham INT NOT NULL,
DuongDanAnh NVARCHAR(500) NOT NULL,
LaAnhChinh BIT DEFAULT 0,
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham) ON DELETE CASCADE
);
GO

-- 5. Bảng MA_GIAM_GIA
CREATE TABLE MA_GIAM_GIA (
MaGiamGia INT IDENTITY(1,1) PRIMARY KEY,
MaCode VARCHAR(50) NOT NULL UNIQUE,
GiaTriGiam DECIMAL(18,2) NOT NULL,
LoaiGiamGia INT DEFAULT 0, -- 0: Số tiền (VND), 1: Phần trăm (%)
NgayHetHan DATETIME NOT NULL,
SoLuongDung INT NOT NULL DEFAULT 0,
IsFlashSale BIT DEFAULT 0, -- 0: Giảm giá thường, 1: Flash Sale
NgayBatDau DATETIME NULL,  -- Thời gian bắt đầu Flash Sale
DonToiThieu DECIMAL(18,2) DEFAULT 0 -- Giá trị đơn hàng tối thiểu áp dụng mã
);
GO

-- 6. Bảng GIO_HANG
CREATE TABLE GIO_HANG (
MaGioHang INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL UNIQUE,
NgayTao DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 7. Bảng CHI_TIET_GIO_HANG
CREATE TABLE CHI_TIET_GIO_HANG (
MaChiTietGioHang INT IDENTITY(1,1) PRIMARY KEY,
MaGioHang INT NOT NULL,
MaSanPham INT NOT NULL,
SoLuong INT NOT NULL DEFAULT 1,
FOREIGN KEY (MaGioHang) REFERENCES GIO_HANG(MaGioHang) ON DELETE CASCADE,
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham)
);
GO

-- 8. Bảng DON_HANG
CREATE TABLE DON_HANG (
MaDonHang INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL,
MaGiamGia INT,
TongTien DECIMAL(18,2) NOT NULL,
TrangThaiDonHang NVARCHAR(50) DEFAULT N'Chờ xác nhận', -- 'Chờ xác nhận', 'Đang xử lý', 'Đang giao hàng', 'Hoàn thành', 'Đã hủy'
DiaChiGiaoHang NVARCHAR(255) NOT NULL,
SoDienThoaiNhan VARCHAR(15) NOT NULL,
GhiChu NVARCHAR(500),
LyDoHuy NVARCHAR(500),
PhuongThucThanhToan NVARCHAR(50) DEFAULT 'COD', -- 'COD', 'Chuyển khoản QR'
TrangThaiThanhToan NVARCHAR(50) DEFAULT N'Chưa thanh toán', -- 'Chưa thanh toán', 'Chờ xác nhận', 'Đã thanh toán', 'Từ chối'
NgayDat DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung),
FOREIGN KEY (MaGiamGia) REFERENCES MA_GIAM_GIA(MaGiamGia)
);
GO

-- 9. Bảng CHI_TIET_DON_HANG
CREATE TABLE CHI_TIET_DON_HANG (
MaChiTietDonHang INT IDENTITY(1,1) PRIMARY KEY,
MaDonHang INT NOT NULL,
MaSanPham INT NOT NULL,
SoLuong INT NOT NULL,
GiaBan DECIMAL(18,2) NOT NULL,
FOREIGN KEY (MaDonHang) REFERENCES DON_HANG(MaDonHang) ON DELETE CASCADE,
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham)
);
GO

-- 10. Bảng THANH_TOAN
CREATE TABLE THANH_TOAN (
MaThanhToan INT IDENTITY(1,1) PRIMARY KEY,
MaDonHang INT NOT NULL UNIQUE,
MaGiaoDich VARCHAR(100),
PhuongThucThanhToan NVARCHAR(50) NOT NULL,
TrangThai NVARCHAR(50) DEFAULT N'Chưa thanh toán',
ThoiGianThanhToan DATETIME,
FOREIGN KEY (MaDonHang) REFERENCES DON_HANG(MaDonHang) ON DELETE CASCADE
);
GO

-- 11. Bảng DANH_GIA
CREATE TABLE DANH_GIA (
MaDanhGia INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL,
MaSanPham INT NOT NULL,
SoDiemDanhGia INT CHECK(SoDiemDanhGia BETWEEN 1 AND 5),
BinhLuan NVARCHAR(MAX),
NgayGuiDanhGia DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung),
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham)
);
GO

-- 12. Bảng BANNER
CREATE TABLE BANNER (
MaBanner INT IDENTITY(1,1) PRIMARY KEY,
TieuDe NVARCHAR(200),
DuongDanAnh VARCHAR(500) NOT NULL,
LienKet VARCHAR(500),
ThuTu INT DEFAULT 0,
TrangThai BIT DEFAULT 1,
NgayTao DATETIME DEFAULT GETDATE()
);
GO

-- 13. Bảng LIEN_HE
CREATE TABLE LIEN_HE (
MaLienHe INT IDENTITY(1,1) PRIMARY KEY,
HoTen NVARCHAR(100) NOT NULL,
SoDienThoai VARCHAR(15),
Email VARCHAR(100) NOT NULL,
ChuDeCanHoTro NVARCHAR(200),
NoiDungChiTiet NVARCHAR(MAX),
TrangThai BIT DEFAULT 0, -- 0: Chờ xử lý, 1: Đã xử lý
NgayTao DATETIME DEFAULT GETDATE(),
PhanHoiAdmin NVARCHAR(MAX) NULL,
NgayPhanHoi DATETIME NULL
);
GO

-- 14. Bảng TIN_TUC
CREATE TABLE TIN_TUC (
MaTinTuc INT IDENTITY(1,1) PRIMARY KEY,
TieuDe NVARCHAR(300) NOT NULL,
NoiDung NVARCHAR(MAX) NOT NULL,
HinhAnh VARCHAR(500),
TacGia INT,
LuotXem INT DEFAULT 0,
TrangThai BIT DEFAULT 1,
NgayDang DATETIME DEFAULT GETDATE(),
FOREIGN KEY (TacGia) REFERENCES NGUOI_DUNG(MaNguoiDung)
);
GO

-- 15. Bảng SAN_PHAM_YEU_THICH
CREATE TABLE SAN_PHAM_YEU_THICH (
MaYeuThich INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL,
MaSanPham INT NOT NULL,
NgayThem DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE,
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham),
CONSTRAINT UQ_WISHLIST UNIQUE (MaNguoiDung, MaSanPham)
);
GO

-- 16. Bảng LOG_HE_THONG
CREATE TABLE LOG_HE_THONG (
MaLog INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT,
HanhDong NVARCHAR(MAX) NOT NULL,
BangTacDong VARCHAR(100),
ThoiGian DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung)
);
GO

-- 17. Bảng THONG_BAO
CREATE TABLE THONG_BAO (
MaThongBao INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL,
TieuDe NVARCHAR(200) NOT NULL,
NoiDung NVARCHAR(MAX) NOT NULL,
LoaiThongBao NVARCHAR(50) DEFAULT 'ORDER', -- 'ORDER', 'PAYMENT', 'PROMOTION', 'SYSTEM'
LienKet VARCHAR(500),
DaDoc BIT DEFAULT 0,
NgayTao DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 18. Bảng PASSWORD_RESET_TOKEN
CREATE TABLE PASSWORD_RESET_TOKEN (
MaToken INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL,
TokenHash VARCHAR(255) NOT NULL,
ExpiresAt DATETIME NOT NULL,
UsedAt DATETIME,
CreatedAt DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 19. Bảng HOA_DON
CREATE TABLE HOA_DON (
MaHoaDon INT IDENTITY(1,1) PRIMARY KEY,
MaDonHang INT NOT NULL UNIQUE,
SoHoaDon VARCHAR(50) NOT NULL UNIQUE,
MauSo VARCHAR(20) NOT NULL DEFAULT '01GTKT0/001',
KyHieu VARCHAR(20) NOT NULL DEFAULT 'SM/26E',
MaTraCuu VARCHAR(50) NOT NULL UNIQUE,
MaNguoiDung INT NOT NULL,
-- Snapshot Người Bán
TenNguoiBan NVARCHAR(200) NOT NULL,
MaSoThueNguoiBan VARCHAR(50) NOT NULL,
DiaChiNguoiBan NVARCHAR(255) NOT NULL,
SoDienThoaiNguoiBan VARCHAR(20) NOT NULL,
EmailNguoiBan VARCHAR(100) NOT NULL,
-- Snapshot Người Mua (Khách hàng)
TenKhachHang NVARCHAR(100) NOT NULL,
MaKhachHang VARCHAR(20) NOT NULL,
SoDienThoaiKhachHang VARCHAR(20) NOT NULL,
EmailKhachHang VARCHAR(100),
DiaChiKhachHang NVARCHAR(255),
MaSoThueKhachHang VARCHAR(50),
CCCD VARCHAR(20),
-- Phương thức thanh toán & Tài chính
PhuongThucThanhToan NVARCHAR(50) NOT NULL,
TongTienHang DECIMAL(18,2) NOT NULL,
TienGiam DECIMAL(18,2) NOT NULL DEFAULT 0,
PhiVanChuyen DECIMAL(18,2) NOT NULL DEFAULT 0,
TongThanhToan DECIMAL(18,2) NOT NULL,
TrangThai NVARCHAR(50) DEFAULT N'Đã phát hành',
NgayLap DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaDonHang) REFERENCES DON_HANG(MaDonHang),
FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung)
);
GO

-- 20. Bảng HOA_DON_CHI_TIET
CREATE TABLE HOA_DON_CHI_TIET (
MaHoaDonChiTiet INT IDENTITY(1,1) PRIMARY KEY,
MaHoaDon INT NOT NULL,
MaSanPham INT NOT NULL,
TenSanPhamSnapshot NVARCHAR(200) NOT NULL,
MaSanPhamSnapshot VARCHAR(50),
SoLuong INT NOT NULL CHECK(SoLuong > 0),
DonGia DECIMAL(18,2) NOT NULL CHECK(DonGia >= 0),
ThanhTien DECIMAL(18,2) NOT NULL CHECK(ThanhTien >= 0),
FOREIGN KEY (MaHoaDon) REFERENCES HOA_DON(MaHoaDon) ON DELETE CASCADE,
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham)
);
GO

-- 21. Bảng BAO_HANH_SAN_PHAM
CREATE TABLE BAO_HANH_SAN_PHAM (
MaBaoHanh INT IDENTITY(1,1) PRIMARY KEY,
SerialVot VARCHAR(100) NOT NULL UNIQUE,
MaDonHang INT NULL,
MaKhachHang INT NULL,
MaSanPham INT NULL,
TenSanPham NVARCHAR(200) NOT NULL,
NgayKichHoat DATETIME DEFAULT GETDATE(),
ThoiHanThang INT DEFAULT 12,
NgayHetHan DATETIME NULL,
TrangThai NVARCHAR(50) DEFAULT 'HIEU_LUC', -- 'HIEU_LUC', 'DANG_XU_LY', 'DUOC_BAO_HANH', 'TU_CHOI_BAO_HANH', 'HET_HAN'
LyDoBaoHanh NVARCHAR(500) NULL,
KetQuaThamDinh NVARCHAR(500) NULL,
MaDinhDanhDH NVARCHAR(200) NULL,
NgayHenTra DATETIME NULL,
MaPhieuBaoHanh VARCHAR(50) NULL,
FOREIGN KEY (MaKhachHang) REFERENCES NGUOI_DUNG(MaNguoiDung),
FOREIGN KEY (MaDonHang) REFERENCES DON_HANG(MaDonHang),
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham)
);
GO

-- 22. Bảng SYSTEM_CONFIG
CREATE TABLE SYSTEM_CONFIG (
ConfigKey VARCHAR(100) PRIMARY KEY,
ConfigValue NVARCHAR(1000) NOT NULL,
Description NVARCHAR(500) NULL,
LastUpdated DATETIME DEFAULT GETDATE(),
UpdatedBy NVARCHAR(100) NULL
);
GO

-- 23. Bảng DICH_VU_DAN_CUOC
CREATE TABLE DICH_VU_DAN_CUOC (
MaPhieuDan INT IDENTITY(1,1) PRIMARY KEY,
MaKhachHang INT NULL,
MaSanPham INT NULL,
TenKhachHang NVARCHAR(150) NOT NULL,
SoDienThoai VARCHAR(20) NOT NULL,
TenVot NVARCHAR(200) NOT NULL,
LoaiCuoc NVARCHAR(100) NOT NULL,
SoKyCangKg DECIMAL(4,1) NOT NULL,
SoKyCangLbs DECIMAL(4,1) NOT NULL,
KieuDan NVARCHAR(50) DEFAULT '4 Nút',
KyThuatVien NVARCHAR(100) NULL,
GiaCuoc DECIMAL(18,2) DEFAULT 0,
TienCong DECIMAL(18,2) DEFAULT 0,
TongChiPhi DECIMAL(18,2) DEFAULT 0,
TrangThai NVARCHAR(50) DEFAULT 'TIEP_NHAN', -- 'CHO_BAO_GIA', 'CHO_THANH_TOAN', 'DA_THANH_TOAN', 'TIEP_NHAN', 'DANG_DAN', 'HOAN_THANH', 'DA_TRA_KHACH'
DaThanhToan BIT DEFAULT 0,
PhuongThucThanhToan NVARCHAR(50) NULL,
NgayTiepNhan DATETIME DEFAULT GETDATE(),
NgayHenTra DATETIME NULL,
GhiChu NVARCHAR(500) NULL,
FOREIGN KEY (MaKhachHang) REFERENCES NGUOI_DUNG(MaNguoiDung),
FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham)
);
GO

-- 24. Bảng CA_LAM_VIEC
CREATE TABLE CA_LAM_VIEC (
MaCa INT IDENTITY(1,1) PRIMARY KEY,
MaNhanVien INT NOT NULL,
TenNhanVien NVARCHAR(150) NOT NULL,
GioMoCa DATETIME DEFAULT GETDATE(),
GioDongCa DATETIME NULL,
TienMatDauCa DECIMAL(18,2) DEFAULT 0,
DoanhThuTienMat DECIMAL(18,2) DEFAULT 0,
DoanhThuChuyenKhoan DECIMAL(18,2) DEFAULT 0,
TienMatKiemKeCuoiCa DECIMAL(18,2) DEFAULT 0,
ChenhLech DECIMAL(18,2) DEFAULT 0,
TrangThai NVARCHAR(50) DEFAULT 'DANG_MO',
GhiChuGiaiTrinh NVARCHAR(500) NULL
);
GO

-- 25. Bảng NHA_CUNG_CAP
CREATE TABLE NHA_CUNG_CAP (
MaNCC INT IDENTITY(1,1) PRIMARY KEY,
MaNhaCungCap NVARCHAR(50) NULL,
TenNCC NVARCHAR(255) NOT NULL,
NguoiLienHe NVARCHAR(100) NULL,
MaSoThue VARCHAR(30) NULL,
SoDienThoai VARCHAR(20) NULL,
Email VARCHAR(100) NULL,
DiaChi NVARCHAR(500) NULL,
HangPhanPhoi NVARCHAR(100) NULL,
TrangThai INT DEFAULT 1,
NgayTao DATETIME DEFAULT GETDATE()
);
GO

-- 26. Bảng PHIEU_NHAP_KHO
CREATE TABLE PHIEU_NHAP_KHO (
MaPhieuNhap INT IDENTITY(1,1) PRIMARY KEY,
MaNCC INT NOT NULL,
TenNCC NVARCHAR(255) NULL,
MaNguoiNhap INT NULL,
NgayNhap DATETIME DEFAULT GETDATE(),
TongTienNhap DECIMAL(18,2) DEFAULT 0,
TrangThaiThanhToan VARCHAR(50) DEFAULT 'CHUA_THANH_TOAN',
GhiChu NVARCHAR(500) NULL
);
GO

-- 27. Bảng CHI_TIET_PHIEU_NHAP
CREATE TABLE CHI_TIET_PHIEU_NHAP (
MaChiTiet INT IDENTITY(1,1) PRIMARY KEY,
MaPhieuNhap INT NOT NULL,
MaSanPham INT NOT NULL,
TenSanPham NVARCHAR(255) NULL,
SoLuongNhap INT NOT NULL,
DonGiaNhap DECIMAL(18,2) NOT NULL,
ThanhTien DECIMAL(18,2) NOT NULL,
SoLo VARCHAR(50) NULL,
NgaySanXuat DATE NULL
);
GO

-- 28. Bảng TIN_NHAN_ADMIN
CREATE TABLE TIN_NHAN_ADMIN (
MaTinNhan   INT IDENTITY(1,1) PRIMARY KEY,
MaLienHe   INT NULL,                           -- FK tới LIEN_HE nếu là phản hồi liên hệ
GuiTu      NVARCHAR(150) NOT NULL,              -- Tên người gửi (Admin / Khách hàng)
EmailGuiTu VARCHAR(100) NOT NULL,
NoiDung    NVARCHAR(MAX) NOT NULL,
TuAdmin    BIT DEFAULT 0,                       -- 0: từ khách hàng, 1: từ admin
DaDoc      BIT DEFAULT 0,
NgayGui    DATETIME DEFAULT GETDATE(),
FOREIGN KEY (MaLienHe) REFERENCES LIEN_HE(MaLienHe) ON DELETE SET NULL
);
GO

-- 29. Bảng ADMIN_REACT_PREFERENCES
CREATE TABLE ADMIN_REACT_PREFERENCES (
MaPreference INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL,
ThemeMode NVARCHAR(20) DEFAULT 'dark',
SidebarCollapsed BIT DEFAULT 0,
ActiveTab NVARCHAR(50) DEFAULT 'dashboard',
ChartTimeRange NVARCHAR(20) DEFAULT '30days',
CompactMode BIT DEFAULT 0,
AutoRefreshInterval INT DEFAULT 30,
NgayCapNhat DATETIME DEFAULT GETDATE(),
CONSTRAINT FK_ReactPref_User FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 30. Bảng ADMIN_REACT_QUICK_ACTIONS
CREATE TABLE ADMIN_REACT_QUICK_ACTIONS (
MaAction INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL,
TieuDeAction NVARCHAR(100) NOT NULL,
DuongDan VARCHAR(255) NOT NULL,
IconClass VARCHAR(100) DEFAULT 'bi-lightning-charge',
ThuTuHienThi INT DEFAULT 1,
KichHoat BIT DEFAULT 1,
NgayTao DATETIME DEFAULT GETDATE(),
CONSTRAINT FK_ReactAction_User FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 31. Bảng ADMIN_REACT_AUDIT_LOG
CREATE TABLE ADMIN_REACT_AUDIT_LOG (
MaAudit INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NULL,
HanhDong NVARCHAR(100) NOT NULL,
Module NVARCHAR(50) NOT NULL,
ChiTiet NVARCHAR(MAX) NULL,
IpAddress VARCHAR(50) NULL,
UserAgent VARCHAR(255) NULL,
ThoiGian DATETIME DEFAULT GETDATE(),
CONSTRAINT FK_ReactAudit_User FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE SET NULL
);
GO

-- 32. Bảng ADMIN_REACT_DASHBOARD_WIDGET
CREATE TABLE ADMIN_REACT_DASHBOARD_WIDGET (
MaWidget INT IDENTITY(1,1) PRIMARY KEY,
MaWidgetCode VARCHAR(50) NOT NULL UNIQUE,
TenWidget NVARCHAR(100) NOT NULL,
ViTriCot INT DEFAULT 1,
ThuTuSapXep INT DEFAULT 1,
TrangThaiHienThi BIT DEFAULT 1,
NgayTao DATETIME DEFAULT GETDATE()
);
GO

-- 33. Bảng NGUOI_DUNG_PROFILE
CREATE TABLE NGUOI_DUNG_PROFILE (
MaProfile INT IDENTITY(1,1) PRIMARY KEY,
MaNguoiDung INT NOT NULL UNIQUE,
Username VARCHAR(50) NOT NULL UNIQUE,
HinhAnhDaiDien NVARCHAR(500) NULL,
TieuSuBio NVARCHAR(500) NULL,
CauLacBo NVARCHAR(200) NULL,
TrinhDoChoi NVARCHAR(100) DEFAULT N'Phong trào',
TayThuan NVARCHAR(50) DEFAULT N'Tay phải',
VotYeuThich NVARCHAR(200) NULL,
NgayCapNhat DATETIME DEFAULT GETDATE(),
CONSTRAINT FK_Profile_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE
);
GO

-- =========================================================================
-- PHẦN 3: CHỈ MỤC TỐI ƯU TRUY VẤN (INDEXES - 22 CHỈ MỤC HIỆU NĂNG CAO)
-- =========================================================================
-- 1. Chỉ mục IX_NGUOI_DUNG_Username
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
CREATE UNIQUE NONCLUSTERED INDEX IX_NGUOI_DUNG_Username 
ON NGUOI_DUNG(Username) 
WHERE Username IS NOT NULL;
GO

-- 2. Chỉ mục IX_NGUOI_DUNG_Email
CREATE INDEX IX_NGUOI_DUNG_Email ON NGUOI_DUNG(Email);
GO

-- 3. Chỉ mục IX_SAN_PHAM_MaDanhMuc
CREATE INDEX IX_SAN_PHAM_MaDanhMuc ON SAN_PHAM(MaDanhMuc);
GO

-- 4. Chỉ mục IX_SAN_PHAM_TenSanPham
CREATE INDEX IX_SAN_PHAM_TenSanPham ON SAN_PHAM(TenSanPham);
GO

-- 5. Chỉ mục IX_SAN_PHAM_ThuongHieu
CREATE INDEX IX_SAN_PHAM_ThuongHieu ON SAN_PHAM(ThuongHieu);
GO

-- 6. Chỉ mục IX_SAN_PHAM_Gia
CREATE INDEX IX_SAN_PHAM_Gia ON SAN_PHAM(Gia);
GO

-- 7. Chỉ mục IX_DON_HANG_MaNguoiDung
CREATE INDEX IX_DON_HANG_MaNguoiDung ON DON_HANG(MaNguoiDung);
GO

-- 8. Chỉ mục IX_DON_HANG_NgayDat
CREATE INDEX IX_DON_HANG_NgayDat ON DON_HANG(NgayDat);
GO

-- 9. Chỉ mục IX_DON_HANG_TrangThai
CREATE INDEX IX_DON_HANG_TrangThai ON DON_HANG(TrangThaiDonHang);
GO

-- 10. Chỉ mục IX_DANH_GIA_MaSanPham
CREATE INDEX IX_DANH_GIA_MaSanPham ON DANH_GIA(MaSanPham);
GO

-- 11. Chỉ mục IX_THANH_TOAN_MaDonHang
CREATE INDEX IX_THANH_TOAN_MaDonHang ON THANH_TOAN(MaDonHang);
GO

-- 12. Chỉ mục IX_THONG_BAO_MaNguoiDung
CREATE INDEX IX_THONG_BAO_MaNguoiDung ON THONG_BAO(MaNguoiDung);
GO

-- 13. Chỉ mục IX_PASSWORD_RESET_TOKEN_Hash
CREATE INDEX IX_PASSWORD_RESET_TOKEN_Hash ON PASSWORD_RESET_TOKEN(TokenHash);
GO

-- 14. Chỉ mục IX_HOA_DON_MaTraCuu
CREATE INDEX IX_HOA_DON_MaTraCuu ON HOA_DON(MaTraCuu);
GO

-- 15. Chỉ mục IX_HOA_DON_SoHoaDon
CREATE INDEX IX_HOA_DON_SoHoaDon ON HOA_DON(SoHoaDon);
GO

-- 16. Chỉ mục IX_HOA_DON_MaDonHang
CREATE INDEX IX_HOA_DON_MaDonHang ON HOA_DON(MaDonHang);
GO

-- 17. Chỉ mục IX_HOA_DON_MaNguoiDung
CREATE INDEX IX_HOA_DON_MaNguoiDung ON HOA_DON(MaNguoiDung);
GO

-- 18. Chỉ mục IX_HOA_DON_CHI_TIET_MaHoaDon
CREATE INDEX IX_HOA_DON_CHI_TIET_MaHoaDon ON HOA_DON_CHI_TIET(MaHoaDon);
GO

-- 19. Chỉ mục IX_TIN_NHAN_MaLienHe
CREATE INDEX IX_TIN_NHAN_MaLienHe ON TIN_NHAN_ADMIN(MaLienHe);
GO

-- 20. Chỉ mục IX_TIN_NHAN_NgayGui
CREATE INDEX IX_TIN_NHAN_NgayGui  ON TIN_NHAN_ADMIN(NgayGui DESC);
GO

-- 21. Chỉ mục IX_PROFILE_MaNguoiDung
CREATE INDEX IX_PROFILE_MaNguoiDung ON NGUOI_DUNG_PROFILE(MaNguoiDung);
GO

-- 22. Chỉ mục IX_PROFILE_Username
CREATE INDEX IX_PROFILE_Username ON NGUOI_DUNG_PROFILE(Username);
GO

-- =========================================================================
-- PHẦN 4: TRIGGERS XỬ LÝ LOGIC TỰ ĐỘNG & AUDIT LOG
-- =========================================================================
CREATE OR ALTER TRIGGER TRG_SAN_PHAM_AUDIT
ON SAN_PHAM
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO LOG_HE_THONG (HanhDong, BangTacDong)
    SELECT 
        N'Cập nhật sản phẩm: ' + i.TenSanPham + N' (Giá cũ: ' + CAST(d.Gia AS NVARCHAR) + N' -> Mới: ' + CAST(i.Gia AS NVARCHAR) + N')',
        'SAN_PHAM'
    FROM inserted i
    JOIN deleted d ON i.MaSanPham = d.MaSanPham;
END;
GO

CREATE OR ALTER TRIGGER TRG_DON_HANG_STATUS
ON DON_HANG
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(TrangThaiDonHang)
    BEGIN
        INSERT INTO LOG_HE_THONG (HanhDong, BangTacDong)
        SELECT 
            N'Đơn hàng #' + CAST(i.MaDonHang AS NVARCHAR) + N' đổi trạng thái: ' + d.TrangThaiDonHang + N' -> ' + i.TrangThaiDonHang,
            'DON_HANG'
        FROM inserted i
        JOIN deleted d ON i.MaDonHang = d.MaDonHang;
    END
END;
GO

-- =========================================================================
-- PHẦN 5: VIEWS BÁO CÁO & THỐNG KÊ KINH DOANH
-- =========================================================================
CREATE OR ALTER VIEW V_THONG_KE_TONG_QUAN AS
SELECT 
    (SELECT COUNT(*) FROM NGUOI_DUNG WHERE VaiTro = 'Customer') AS TongKhachHang,
    (SELECT COUNT(*) FROM SAN_PHAM WHERE TrangThai = 'Active') AS TongSanPham,
    (SELECT COUNT(*) FROM DON_HANG) AS TongDonHang,
    (SELECT ISNULL(SUM(TongTien), 0) FROM DON_HANG WHERE TrangThaiDonHang = N'Hoàn thành') AS TongDoanhThu,
    (SELECT COUNT(*) FROM DON_HANG WHERE TrangThaiDonHang = N'Chờ xác nhận') AS DonHangChoXuLy,
    (SELECT COUNT(*) FROM SAN_PHAM WHERE SoLuongTon <= 5 AND TrangThai = 'Active') AS SanPhamSapHetHang;
GO

CREATE OR ALTER VIEW V_SAN_PHAM_BAN_CHAY AS
SELECT TOP 10
    sp.MaSanPham,
    sp.TenSanPham,
    sp.Gia,
    sp.SoLuongTon,
    dm.TenDanhMuc,
    ISNULL(SUM(ct.SoLuong), 0) AS DaBan,
    ISNULL(SUM(ct.SoLuong * ct.GiaBan), 0) AS DoanhThu
FROM SAN_PHAM sp
JOIN DANH_MUC dm ON sp.MaDanhMuc = dm.MaDanhMuc
LEFT JOIN CHI_TIET_DON_HANG ct ON sp.MaSanPham = ct.MaSanPham
LEFT JOIN DON_HANG dh ON ct.MaDonHang = dh.MaDonHang AND dh.TrangThaiDonHang = N'Hoàn thành'
WHERE sp.TrangThai = 'Active'
GROUP BY sp.MaSanPham, sp.TenSanPham, sp.Gia, sp.SoLuongTon, dm.TenDanhMuc
ORDER BY DaBan DESC;
GO

-- =========================================================================
-- PHẦN 6: STORED PROCEDURES PHÂN TÍCH DOANH THU
-- =========================================================================
CREATE OR ALTER PROCEDURE SP_THONG_KE_DOANH_THU
    @TuNgay DATE,
    @DenNgay DATE
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        CAST(NgayDat AS DATE) AS Ngay,
        COUNT(*) AS SoDonHang,
        SUM(TongTien) AS DoanhThu,
        AVG(TongTien) AS GiaTriTrungBinh
    FROM DON_HANG
    WHERE TrangThaiDonHang = N'Hoàn thành'
      AND CAST(NgayDat AS DATE) BETWEEN @TuNgay AND @DenNgay
    GROUP BY CAST(NgayDat AS DATE)
    ORDER BY Ngay ASC;
END;
GO

CREATE OR ALTER PROCEDURE SP_DOANH_THU_THEO_THANG
    @Nam INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        MONTH(NgayDat) AS Thang,
        COUNT(*) AS SoDon,
        SUM(TongTien) AS DoanhThu
    FROM DON_HANG
    WHERE TrangThaiDonHang = N'Hoàn thành'
      AND YEAR(NgayDat) = @Nam
    GROUP BY MONTH(NgayDat)
    ORDER BY Thang;
END;
GO

-- =========================================================================
-- =========================================================================
-- =========================================================================
-- =========================================================================
-- =========================================================================
-- =========================================================================
-- =========================================================================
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
SET IDENTITY_INSERT SAN_PHAM ON;
INSERT INTO SAN_PHAM (MaSanPham, MaDanhMuc, TenSanPham, MoTa, Gia, SoLuongTon, ThuongHieu, LoaiVot, DoCung, ChatLieu, TrongLuong, TrangThai, DacTinhThucChien) VALUES
(1, 5, N'Apacs Z Ziggler', N'Khung vợt vát cạnh Compact Quad Voltaic siêu mỏng kết hợp sợi Carbon Toray 40T Nhật Bản giúp gia tăng gia tốc vung vợt chớp nhoáng. Thiết kế nặng đầu chuyên biệt cho lối đánh tấn công dồn dập, bộc phát uy lực đập cầu smash búa bổ khiến đối thủ không kịp trở tay. Thân vợt trợ lực tối ưu với khả năng chịu cân lên tới 38 lbs, đem lại cảm giác đầm tay và độ phản hồi nhạy bén trong mọi pha cầu.', 1650000, 13, N'Apacs', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt vát cạnh Compact Quad Voltaic siêu mỏng kết hợp sợi Carbon Toray 40T Nhật Bản giúp gia tăng gia tốc vung vợt chớp nhoáng. Thiết kế nặng đầu chuyên biệt cho lối đánh tấn công dồn dập, bộc phát uy lực đập cầu smash búa bổ khiến đối thủ không kịp trở tay. Thân vợt trợ lực tối ưu với khả năng chịu cân lên tới 38 lbs, đem lại cảm giác đầm tay và độ phản hồi nhạy bén trong mọi pha cầu.'),
(2, 3, N'Li-Ning Aeronaut 9000C', N'Công nghệ rãnh thoát khí Aeronaut độc quyền xẻ dọc khung vợt giúp triệt tiêu sức cản gió và duy trì tốc độ vung vợt mượt mà đỉnh cao. Thân vợt có độ cứng trung bình trợ lực hoàn hảo cho những pha gài cầu tinh tế, phản tạt đôi công chớp nhoáng và đập cầu gập cổ tay hiểm hóc. Hệ thống sợi carbon cấp độ quân sự cùng công nghệ hấp thụ xung chấn Wing Stabilizer mang lại cảm giác cầu chân thật và tiếng nổ đanh giòn mê hoặc.', 2070000, 90, N'Li-Ning', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Công nghệ rãnh thoát khí Aeronaut độc quyền xẻ dọc khung vợt giúp triệt tiêu sức cản gió và duy trì tốc độ vung vợt mượt mà đỉnh cao. Thân vợt có độ cứng trung bình trợ lực hoàn hảo cho những pha gài cầu tinh tế, phản tạt đôi công chớp nhoáng và đập cầu gập cổ tay hiểm hóc. Hệ thống sợi carbon cấp độ quân sự cùng công nghệ hấp thụ xung chấn Wing Stabilizer mang lại cảm giác cầu chân thật và tiếng nổ đanh giòn mê hoặc.'),
(3, 2, N'Victor Auraspeed 90K II', N'Tích hợp cấu trúc khung vát Dynamic-Sword và công nghệ Nano Fortify TR+ cho khả năng tái tạo lực đánh thần tốc sau mỗi cú đánh. Cây vợt là vũ khí tối thượng cho các tay vợt ưa chuộng lối đánh đánh chặn trên lưới, tì đè phản tạt và bọc lót khu vực cuối sân linh hoạt. Trục vợt WES 2.0 đàn hồi vượt trội giúp giải phóng năng lượng smash nhanh như chớp và duy trì độ ổn định tuyệt đối suốt trận đấu.', 3060000, 92, N'Victor', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Tích hợp cấu trúc khung vát Dynamic-Sword và công nghệ Nano Fortify TR+ cho khả năng tái tạo lực đánh thần tốc sau mỗi cú đánh. Cây vợt là vũ khí tối thượng cho các tay vợt ưa chuộng lối đánh đánh chặn trên lưới, tì đè phản tạt và bọc lót khu vực cuối sân linh hoạt. Trục vợt WES 2.0 đàn hồi vượt trội giúp giải phóng năng lượng smash nhanh như chớp và duy trì độ ổn định tuyệt đối suốt trận đấu.'),
(4, 5, N'Apacs Lethal 10', N'Thiết kế khung Isometric tăng cường diện tích điểm ngọt tối đa kết hợp chất liệu Carbon Graphite chịu va đập cực tốt. Phù hợp hoàn hảo cho người chơi phong trào ưa chuộng lối đánh tấn công mạnh mẽ với những cú phông cầu cuối sân thanh thoát và đập cầu đầm tay. Độ cứng thân vợt vừa phải trợ lực êm ái, giảm thiểu tối đa áp lực lên khớp cổ tay và hỗ trợ mức căng cước an toàn lên đến 30 lbs.', 1540000, 85, N'Apacs', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Thiết kế khung Isometric tăng cường diện tích điểm ngọt tối đa kết hợp chất liệu Carbon Graphite chịu va đập cực tốt. Phù hợp hoàn hảo cho người chơi phong trào ưa chuộng lối đánh tấn công mạnh mẽ với những cú phông cầu cuối sân thanh thoát và đập cầu đầm tay. Độ cứng thân vợt vừa phải trợ lực êm ái, giảm thiểu tối đa áp lực lên khớp cổ tay và hỗ trợ mức căng cước an toàn lên đến 30 lbs.'),
(5, 5, N'Apacs EdgeSaber 10', N'Sở hữu khung vợt cân bằng công thủ toàn diện với công nghệ Slim Frame khí động học giúp tăng tốc độ xử lý cầu trong cự ly hẹp. Cây vợt đem đến khả năng điều cầu chính xác tuyệt đối, hỗ trợ xoay chuyển linh hoạt giữa các pha bỏ nhỏ tinh tế và phòng thủ phản tạt thoát cầu. Khung carbon dẻo dai chống rung chấn hiệu quả, mang lại độ bền cơ học ấn tượng cùng trải nghiệm cầm nắm thoải mái suốt thời gian thi đấu.', 4410000, 18, N'Apacs', N'Cân bằng', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Sở hữu khung vợt cân bằng công thủ toàn diện với công nghệ Slim Frame khí động học giúp tăng tốc độ xử lý cầu trong cự ly hẹp. Cây vợt đem đến khả năng điều cầu chính xác tuyệt đối, hỗ trợ xoay chuyển linh hoạt giữa các pha bỏ nhỏ tinh tế và phòng thủ phản tạt thoát cầu. Khung carbon dẻo dai chống rung chấn hiệu quả, mang lại độ bền cơ học ấn tượng cùng trải nghiệm cầm nắm thoải mái suốt thời gian thi đấu.'),
(6, 4, N'Mizuno Fortius 10 Quick', N'Thiết kế khung Torque Technology T8 hạn chế tối đa độ xoắn vặn và nâng cao độ chuẩn xác tới từng milimet trong quỹ đạo bay của quả cầu. Độ cân bằng hoàn hảo giúp lông thủ chuyển đổi trạng thái từ phòng thủ sang tấn công phản công một cách chớp nhoáng và thanh thoát. Vật liệu than chì cao cấp đến từ Nhật Bản triệt tiêu xung lực thừa, mang lại cảm giác êm tay và bảo vệ cổ tay an toàn tối đa.', 3440000, 75, N'Mizuno', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Thiết kế khung Torque Technology T8 hạn chế tối đa độ xoắn vặn và nâng cao độ chuẩn xác tới từng milimet trong quỹ đạo bay của quả cầu. Độ cân bằng hoàn hảo giúp lông thủ chuyển đổi trạng thái từ phòng thủ sang tấn công phản công một cách chớp nhoáng và thanh thoát. Vật liệu than chì cao cấp đến từ Nhật Bản triệt tiêu xung lực thừa, mang lại cảm giác êm tay và bảo vệ cổ tay an toàn tối đa.'),
(7, 2, N'Victor Auraspeed 100X', N'Cấu trúc khung kết hợp công nghệ SRS và chất liệu Pyrofil siêu nhẹ mang lại tốc độ vung vợt phi thường cùng khả năng hồi phục khung thần tốc. Được thiết kế tối ưu cho lối đánh đôi tốc độ cao với các pha phản tạt bắt lưới nhạy bén và phòng thủ cài cầu sâu cuối sân cực kỳ chuẩn xác. Trục vợt chống rung Anti-Torsion System đem đến cảm giác cầu đầm chắc, triệt tiêu phản lực rung lắc khi tiếp xúc cầu uy lực.', 2450000, 47, N'Victor', N'Thiên thủ', N'Cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Cấu trúc khung kết hợp công nghệ SRS và chất liệu Pyrofil siêu nhẹ mang lại tốc độ vung vợt phi thường cùng khả năng hồi phục khung thần tốc. Được thiết kế tối ưu cho lối đánh đôi tốc độ cao với các pha phản tạt bắt lưới nhạy bén và phòng thủ cài cầu sâu cuối sân cực kỳ chuẩn xác. Trục vợt chống rung Anti-Torsion System đem đến cảm giác cầu đầm chắc, triệt tiêu phản lực rung lắc khi tiếp xúc cầu uy lực.'),
(8, 4, N'Mizuno Caliber AF', N'Khung vợt hình lục giác khí động học Aero Hexagram tối ưu hóa tốc độ xé gió, gia tăng sức mạnh bộc phát cho từng pha vung vợt. Thân vợt cứng cáp hỗ trợ người chơi có lực cổ tay tốt phát huy tối đa các cú đập cầu chéo sân cắm vạch và cắt cầu hiểm hóc. Công nghệ Nano PEF siêu bền gia cố độ cứng vững cho khung, giúp vợt chịu được mức căng cao và giữ vững quỹ đạo cầu ổn định.', 3500000, 24, N'Mizuno', N'Thiên thủ', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt hình lục giác khí động học Aero Hexagram tối ưu hóa tốc độ xé gió, gia tăng sức mạnh bộc phát cho từng pha vung vợt. Thân vợt cứng cáp hỗ trợ người chơi có lực cổ tay tốt phát huy tối đa các cú đập cầu chéo sân cắm vạch và cắt cầu hiểm hóc. Công nghệ Nano PEF siêu bền gia cố độ cứng vững cho khung, giúp vợt chịu được mức căng cao và giữ vững quỹ đạo cầu ổn định.'),
(9, 5, N'Apacs Vanguard 11', N'Khung vợt chế tác từ Carbon Nano cao cấp kết hợp đũa vợt dẻo trợ lực vượt trội cho những pha phông cầu nhẹ nhàng không tốn sức. Lối chơi công thủ linh hoạt, rất thích hợp cho người mới bắt đầu và người chơi phong trào cần cây vợt dễ thuần và hỗ trợ cổ tay tối đa. Độ bền bỉ trứ danh của dòng Vanguard giúp bạn an tâm thi đấu cọ xát với mức căng cước linh hoạt từ 24 đến 28 lbs.', 3540000, 97, N'Apacs', N'Cân bằng', N'Dẻo', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt chế tác từ Carbon Nano cao cấp kết hợp đũa vợt dẻo trợ lực vượt trội cho những pha phông cầu nhẹ nhàng không tốn sức. Lối chơi công thủ linh hoạt, rất thích hợp cho người mới bắt đầu và người chơi phong trào cần cây vợt dễ thuần và hỗ trợ cổ tay tối đa. Độ bền bỉ trứ danh của dòng Vanguard giúp bạn an tâm thi đấu cọ xát với mức căng cước linh hoạt từ 24 đến 28 lbs.'),
(10, 2, N'Victor Auraspeed 70K', N'Ứng dụng công nghệ Sword Frame tăng cường sức mạnh cắt gió và gia tốc vung vợt trong các pha đôi công áp đảo tốc độ cao. Cây vợt hỗ trợ đắc lực cho những pha bắt lưới nhanh như chớp và phản tạt sắc bén, đẩy đối phương vào thế bị động phòng thủ. Độ cứng đũa vợt cao tạo cảm giác chạm cầu đanh chắc và đường cầu đi cắm, thỏa mãn đam mê thi đấu bán chuyên đỉnh cao.', 4400000, 91, N'Victor', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Ứng dụng công nghệ Sword Frame tăng cường sức mạnh cắt gió và gia tốc vung vợt trong các pha đôi công áp đảo tốc độ cao. Cây vợt hỗ trợ đắc lực cho những pha bắt lưới nhanh như chớp và phản tạt sắc bén, đẩy đối phương vào thế bị động phòng thủ. Độ cứng đũa vợt cao tạo cảm giác chạm cầu đanh chắc và đường cầu đi cắm, thỏa mãn đam mê thi đấu bán chuyên đỉnh cao.'),
(11, 5, N'Apacs Commander 80', N'Thiết kế khung gia cường chịu lực Armor High Speed Frame cho phép thực hiện những cú vung vợt nhanh với độ ổn định khung cực cao. Thân vợt siêu cứng kết hợp điểm cân bằng đầm đầu kiến tạo nên những cú smash uy lực sấm sét xé tan hàng phòng ngự đối phương. Vật liệu Graphite 30T chịu lực va đập vượt trội, chịu mức căng khủng lên tới 35 lbs cho âm thanh tiếng nổ cầu giòn tan vang dội.', 2130000, 82, N'Apacs', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Thiết kế khung gia cường chịu lực Armor High Speed Frame cho phép thực hiện những cú vung vợt nhanh với độ ổn định khung cực cao. Thân vợt siêu cứng kết hợp điểm cân bằng đầm đầu kiến tạo nên những cú smash uy lực sấm sét xé tan hàng phòng ngự đối phương. Vật liệu Graphite 30T chịu lực va đập vượt trội, chịu mức căng khủng lên tới 35 lbs cho âm thanh tiếng nổ cầu giòn tan vang dội.'),
(12, 1, N'Yonex Astrox 100 ZZ', N'Sử dụng vật liệu Namd tiên tiến nhất cùng thiết kế đũa Hyper Slim Shaft siêu mảnh giảm thiểu tối đa sức cản không khí khi vung vợt. Hệ thống phân bổ trọng lượng đối trọng Rotational Generator System độc quyền tối đa hóa năng lượng cho những cú đập cầu dốc thẳng đầy hủy diệt. Khung vợt Isometric mở rộng vùng điểm ngọt kết hợp khả năng kiểm soát cầu tinh vi, xứng danh cây vợt huyền thoại của các nhà vô địch thế giới.', 1040000, 15, N'Yonex', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Sử dụng vật liệu Namd tiên tiến nhất cùng thiết kế đũa Hyper Slim Shaft siêu mảnh giảm thiểu tối đa sức cản không khí khi vung vợt. Hệ thống phân bổ trọng lượng đối trọng Rotational Generator System độc quyền tối đa hóa năng lượng cho những cú đập cầu dốc thẳng đầy hủy diệt. Khung vợt Isometric mở rộng vùng điểm ngọt kết hợp khả năng kiểm soát cầu tinh vi, xứng danh cây vợt huyền thoại của các nhà vô địch thế giới.'),
(13, 3, N'Li-Ning Axforce 80', N'Ứng dụng sợi carbon cấp độ quân sự TB Nano siêu bền cùng công nghệ trục vợt UHB Shaft tối ưu hóa điểm uốn trợ lực mạnh mẽ. Dành riêng cho các lông thủ theo đuổi phong cách tấn công áp đảo toàn diện với những cú smash uy lực và phông cầu đầm tay. Đầu vợt đầm kết hợp công nghệ triệt tiêu chấn động Wing Stabilizer mang lại cảm giác vung vợt dứt khoát và tiếng nổ cầu đanh thép.', 3260000, 77, N'Li-Ning', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Ứng dụng sợi carbon cấp độ quân sự TB Nano siêu bền cùng công nghệ trục vợt UHB Shaft tối ưu hóa điểm uốn trợ lực mạnh mẽ. Dành riêng cho các lông thủ theo đuổi phong cách tấn công áp đảo toàn diện với những cú smash uy lực và phông cầu đầm tay. Đầu vợt đầm kết hợp công nghệ triệt tiêu chấn động Wing Stabilizer mang lại cảm giác vung vợt dứt khoát và tiếng nổ cầu đanh thép.'),
(14, 2, N'Victor Jetspeed S12 II', N'Phiên bản nâng cấp huyền thoại tích hợp công nghệ Nano Fortify TR+ và cấu trúc đũa vợt Pyrofil tăng cường độ đàn hồi vượt trội. Khả năng xoay chuyển nhịp nhàng giữa tấn công và phòng thủ, bộc phát tốc độ phản tạt nhanh như cắt tại khu vực giữa sân. Khung vợt Aero-Sword giảm sức cản không khí tối đa, tạo nên cảm giác tiếp xúc cầu mượt mà, thanh thoát và vô cùng chính xác.', 4150000, 24, N'Victor', N'Cân bằng', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Phiên bản nâng cấp huyền thoại tích hợp công nghệ Nano Fortify TR+ và cấu trúc đũa vợt Pyrofil tăng cường độ đàn hồi vượt trội. Khả năng xoay chuyển nhịp nhàng giữa tấn công và phòng thủ, bộc phát tốc độ phản tạt nhanh như cắt tại khu vực giữa sân. Khung vợt Aero-Sword giảm sức cản không khí tối đa, tạo nên cảm giác tiếp xúc cầu mượt mà, thanh thoát và vô cùng chính xác.'),
(15, 1, N'Yonex Nanoflare 800 Pro', N'Thiết kế khung Wide Profile Frame kết hợp công nghệ Sonic Flare System cho tốc độ ra vợt nhanh nhất trong lịch sử các dòng vợt Yonex. Cực kỳ phù hợp cho người chơi chuyên nghiệp yêu thích lối đánh tì đè phản tạt, bắt lưới thần tốc và phản công chớp nhoáng. Vật liệu M40X và Super HMG thế hệ mới mang lại độ nảy cầu đàn hồi phi thường cùng cảm giác chạm cầu sắc bén, chuẩn xác.', 3020000, 59, N'Yonex', N'Cân bằng', N'Siêu cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thiết kế khung Wide Profile Frame kết hợp công nghệ Sonic Flare System cho tốc độ ra vợt nhanh nhất trong lịch sử các dòng vợt Yonex. Cực kỳ phù hợp cho người chơi chuyên nghiệp yêu thích lối đánh tì đè phản tạt, bắt lưới thần tốc và phản công chớp nhoáng. Vật liệu M40X và Super HMG thế hệ mới mang lại độ nảy cầu đàn hồi phi thường cùng cảm giác chạm cầu sắc bén, chuẩn xác.'),
(16, 2, N'Victor DriveX 9X', N'Khung vợt hình hộp Dynamic-Hex kết hợp vật liệu Spiral Carbon đan chéo mang lại độ đầm chắc và kiểm soát nhịp độ trận đấu hoàn hảo. Thân vợt dẻo dai hỗ trợ người chơi điều tiết các pha cầu gài góc khó, phông cầu cuối sân chính xác và bung lực phản tạt thoát hiểm. Cán cầm Free Core tổng hợp nhân tạo hấp thụ sốc tối đa, đem lại cảm giác cầm êm ái và bảo vệ cơ bắp tay trong những pha cầu căng thẳng.', 2000000, 29, N'Victor', N'Cân bằng', N'Dẻo', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt hình hộp Dynamic-Hex kết hợp vật liệu Spiral Carbon đan chéo mang lại độ đầm chắc và kiểm soát nhịp độ trận đấu hoàn hảo. Thân vợt dẻo dai hỗ trợ người chơi điều tiết các pha cầu gài góc khó, phông cầu cuối sân chính xác và bung lực phản tạt thoát hiểm. Cán cầm Free Core tổng hợp nhân tạo hấp thụ sốc tối đa, đem lại cảm giác cầm êm ái và bảo vệ cơ bắp tay trong những pha cầu căng thẳng.'),
(17, 3, N'Li-Ning Turbo Charging 75', N'Đột phá với thiết kế khung vát rãnh Turbo Charging hình thang giúp giải phóng sức gió tối đa, tạo gia tốc vung vợt mãnh liệt. Cân bằng công thủ tuyệt đỉnh, mang lại lợi thế bọc lót linh hoạt từ các pha gài lưới đến đập cầu ghi điểm quyết định. Hệ thống vật liệu Carbon sinh học dẻo dai giúp tăng độ bền cơ học và giữ vững độ ổn định sau hàng ngàn giờ thi đấu liên tục.', 4960000, 75, N'Li-Ning', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Đột phá với thiết kế khung vát rãnh Turbo Charging hình thang giúp giải phóng sức gió tối đa, tạo gia tốc vung vợt mãnh liệt. Cân bằng công thủ tuyệt đỉnh, mang lại lợi thế bọc lót linh hoạt từ các pha gài lưới đến đập cầu ghi điểm quyết định. Hệ thống vật liệu Carbon sinh học dẻo dai giúp tăng độ bền cơ học và giữ vững độ ổn định sau hàng ngàn giờ thi đấu liên tục.'),
(18, 4, N'Mizuno Fortius 11 Power', N'Khung vợt phân bổ năng lượng Trans Force Frame tập trung toàn bộ động năng vào điểm tiếp xúc cầu, tạo ra lực phát cầu bùng nổ. Dòng vợt smash đỉnh cao của Mizuno, biến những pha tấn công cuối sân thành những phát bắn sấm sét có độ cắm sát vạch biên. Hệ thống kiểm soát rung Torque Core System giữ mặt vợt luôn cân bằng, đem lại tiếng nổ uy lực làm nức lòng khán giả trên khán đài.', 1000000, 84, N'Mizuno', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt phân bổ năng lượng Trans Force Frame tập trung toàn bộ động năng vào điểm tiếp xúc cầu, tạo ra lực phát cầu bùng nổ. Dòng vợt smash đỉnh cao của Mizuno, biến những pha tấn công cuối sân thành những phát bắn sấm sét có độ cắm sát vạch biên. Hệ thống kiểm soát rung Torque Core System giữ mặt vợt luôn cân bằng, đem lại tiếng nổ uy lực làm nức lòng khán giả trên khán đài.'),
(19, 4, N'Mizuno Luminasonic IF', N'Khung vợt siêu nhẹ với công nghệ nén Carbon cao cấp tạo nên sự thanh thoát tuyệt đối trong từng đường cầu kỹ thuật. Đặc biệt xuất sắc trong các pha xoay sở nơi cự ly hẹp, gài cầu lưới tinh vi và phòng ngự phản tạt giải vây áp lực. Đũa vợt uốn cong nhịp nhàng trợ lực tối ưu cho người có lực tay vừa phải, giữ cho cổ tay luôn dẻo dai và không bị mỏi cơ.', 4230000, 17, N'Mizuno', N'Thiên thủ', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt siêu nhẹ với công nghệ nén Carbon cao cấp tạo nên sự thanh thoát tuyệt đối trong từng đường cầu kỹ thuật. Đặc biệt xuất sắc trong các pha xoay sở nơi cự ly hẹp, gài cầu lưới tinh vi và phòng ngự phản tạt giải vây áp lực. Đũa vợt uốn cong nhịp nhàng trợ lực tối ưu cho người có lực tay vừa phải, giữ cho cổ tay luôn dẻo dai và không bị mỏi cơ.'),
(20, 3, N'Li-Ning Aeronaut 8000', N'Thừa hưởng công nghệ rãnh gió khí động học Aeronaut kết hợp đũa vợt cứng cáp chuẩn thi đấu quốc tế cho độ ổn định mặt vợt tuyệt đối. Lối chơi toàn diện chuẩn mực, kiểm soát không gian sân cầu bằng những pha gài cầu điểm rơi và đập cầu gập cổ tay sắc sảo. Vật liệu MPCF Reinforcing tăng cường mật độ sợi carbon, đảm bảo khả năng chịu va chạm bền bỉ và mức căng cước thi đấu lên đến 32 lbs.', 3690000, 42, N'Li-Ning', N'Cân bằng', N'Cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thừa hưởng công nghệ rãnh gió khí động học Aeronaut kết hợp đũa vợt cứng cáp chuẩn thi đấu quốc tế cho độ ổn định mặt vợt tuyệt đối. Lối chơi toàn diện chuẩn mực, kiểm soát không gian sân cầu bằng những pha gài cầu điểm rơi và đập cầu gập cổ tay sắc sảo. Vật liệu MPCF Reinforcing tăng cường mật độ sợi carbon, đảm bảo khả năng chịu va chạm bền bỉ và mức căng cước thi đấu lên đến 32 lbs.'),
(21, 1, N'Yonex Astrox 99 Pro', N'Vợt được trang bị vật liệu Volume Cut Resin và Namd trên toàn bộ khung, gia tăng thời gian giữ cầu và chuyển hóa 100% lực vung thành uy lực đập. Cây vợt tấn công đơn và đôi nam đỉnh cao dành cho người chơi có cổ tay khỏe, mang lại những quả smash nặng nề cắm sát vạch sân. Công nghệ Rotational Generator System cải tiến hỗ trợ hồi phục góc vung vợt nhanh chóng để sẵn sàng cho cú đánh tiếp theo.', 3560000, 68, N'Yonex', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Vợt được trang bị vật liệu Volume Cut Resin và Namd trên toàn bộ khung, gia tăng thời gian giữ cầu và chuyển hóa 100% lực vung thành uy lực đập. Cây vợt tấn công đơn và đôi nam đỉnh cao dành cho người chơi có cổ tay khỏe, mang lại những quả smash nặng nề cắm sát vạch sân. Công nghệ Rotational Generator System cải tiến hỗ trợ hồi phục góc vung vợt nhanh chóng để sẵn sàng cho cú đánh tiếp theo.'),
(22, 2, N'Victor Thruster F Claw', N'Thiết kế khung Tri-Formation kết hợp phần đầu đầm nặng kiến tạo nên những cú smash búa bổ có độ cắm hiểm hóc bậc nhất. Đũa vợt Anti-Torsion 6.5mm gia cố độ chính xác cho từng pha phông cầu cuối sân và đập nhồi liên tục áp đảo hoàn toàn đối thủ. Vật liệu Pyrofil mang lại phản xạ đàn hồi tức thì, bảo vệ cổ tay tối ưu và tạo nên tiếng chạm cầu đanh giòn vang dội sân đấu.', 2850000, 56, N'Victor', N'Thiên thủ', N'Cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thiết kế khung Tri-Formation kết hợp phần đầu đầm nặng kiến tạo nên những cú smash búa bổ có độ cắm hiểm hóc bậc nhất. Đũa vợt Anti-Torsion 6.5mm gia cố độ chính xác cho từng pha phông cầu cuối sân và đập nhồi liên tục áp đảo hoàn toàn đối thủ. Vật liệu Pyrofil mang lại phản xạ đàn hồi tức thì, bảo vệ cổ tay tối ưu và tạo nên tiếng chạm cầu đanh giòn vang dội sân đấu.'),
(23, 1, N'Yonex Nanoflare 1000Z', N'Khung vợt AERO Frame với diện tích mặt cắt siêu mỏng tạo ra tốc độ vung vợt nhanh kỷ lục cùng khả năng thoát cầu xé gió. Đem lại lợi thế áp đảo trong các pha phản tạt tì đè và bắt lưới tốc độ cao, biến các pha cầu bị động thành đòn phản công hiểm hóc. Vật liệu M40X kết hợp trục Ultra Slim Shaft siêu cứng truyền tải toàn bộ lực đánh vào quả cầu, tạo tiếng nổ cầu đanh tai đầy phấn khích.', 1540000, 82, N'Yonex', N'Cân bằng', N'Cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt AERO Frame với diện tích mặt cắt siêu mỏng tạo ra tốc độ vung vợt nhanh kỷ lục cùng khả năng thoát cầu xé gió. Đem lại lợi thế áp đảo trong các pha phản tạt tì đè và bắt lưới tốc độ cao, biến các pha cầu bị động thành đòn phản công hiểm hóc. Vật liệu M40X kết hợp trục Ultra Slim Shaft siêu cứng truyền tải toàn bộ lực đánh vào quả cầu, tạo tiếng nổ cầu đanh tai đầy phấn khích.'),
(24, 3, N'Li-Ning Bladex 800', N'Cấu trúc khung sắc bén Flying Shark kết hợp vật liệu carbon dẻo dai M46 + Ultra Carbon cho tốc độ vung vợt chớp nhoáng trên lưới. Tối ưu cho lối đánh đôi hiện đại với khả năng bắt lưới chớp nhoáng, chặn cầu tì đè và bẻ hướng cầu cực kỳ bất ngờ. Đũa vợt siêu mỏng 6.8mm đàn hồi cao giúp phục hồi vị trí sẵn sàng ngay tức khắc sau mỗi pha đôi công nảy lửa.', 1230000, 64, N'Li-Ning', N'Cân bằng', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Cấu trúc khung sắc bén Flying Shark kết hợp vật liệu carbon dẻo dai M46 + Ultra Carbon cho tốc độ vung vợt chớp nhoáng trên lưới. Tối ưu cho lối đánh đôi hiện đại với khả năng bắt lưới chớp nhoáng, chặn cầu tì đè và bẻ hướng cầu cực kỳ bất ngờ. Đũa vợt siêu mỏng 6.8mm đàn hồi cao giúp phục hồi vị trí sẵn sàng ngay tức khắc sau mỗi pha đôi công nảy lửa.'),
(25, 3, N'Li-Ning Halbertec 8000', N'Dòng vợt kiểm soát thế hệ mới với công nghệ trục 6.8mm UHB Shaft và vật liệu T1100 Carbon cao cấp mang lại sự cân bằng hoàn mỹ. Hỗ trợ người chơi làm chủ hoàn toàn thế trận với những cú phông cầu cao sâu, gài lưới hiểm hóc và đập cầu góc rộng khó lường. Khả năng giảm chấn tuyệt vời giúp cảm giác chạm cầu êm ái, đầm chắc và loại bỏ hoàn toàn hiện tượng rung lắc đầu vợt.', 2370000, 11, N'Li-Ning', N'Thiên thủ', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Dòng vợt kiểm soát thế hệ mới với công nghệ trục 6.8mm UHB Shaft và vật liệu T1100 Carbon cao cấp mang lại sự cân bằng hoàn mỹ. Hỗ trợ người chơi làm chủ hoàn toàn thế trận với những cú phông cầu cao sâu, gài lưới hiểm hóc và đập cầu góc rộng khó lường. Khả năng giảm chấn tuyệt vời giúp cảm giác chạm cầu êm ái, đầm chắc và loại bỏ hoàn toàn hiện tượng rung lắc đầu vợt.'),
(26, 5, N'Apacs Virtuoso Performance', N'Khung vợt High Speed Slim kết hợp công nghệ gia cường Nano Sponge mang lại tốc độ cắt gió phi thường và khả năng tích lũy động năng. Lối chơi thiên công dũng mãnh, trợ lực mạnh mẽ cho những cú đập cầu smash bộc phát và những pha đẩy cầu sâu về hai góc sân. Khả năng chịu mức căng lên tới 35 lbs đảm bảo độ bền vô địch, đem đến trải nghiệm thi đấu chuyên nghiệp với chi phí tối ưu.', 2650000, 41, N'Apacs', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt High Speed Slim kết hợp công nghệ gia cường Nano Sponge mang lại tốc độ cắt gió phi thường và khả năng tích lũy động năng. Lối chơi thiên công dũng mãnh, trợ lực mạnh mẽ cho những cú đập cầu smash bộc phát và những pha đẩy cầu sâu về hai góc sân. Khả năng chịu mức căng lên tới 35 lbs đảm bảo độ bền vô địch, đem đến trải nghiệm thi đấu chuyên nghiệp với chi phí tối ưu.'),
(27, 2, N'Victor Hypernano X 900', N'Cấu trúc khung Aero-Diamond kết hợp vật liệu Nano Fortify gia tăng khả năng kiểm soát cầu và duy trì độ ổn định khung ở mức tối đa. Cực kỳ thích hợp cho các trận đấu đôi căng thẳng đòi hỏi sự cơ động trong phòng thủ tì đè và phản công nhanh chớp nhoáng. Trục vợt 6.8mm trợ lực êm ái giúp triệt tiêu rung chấn, bảo vệ khớp vai và cổ tay an toàn trong suốt các set đấu kéo dài.', 4910000, 94, N'Victor', N'Thiên thủ', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Cấu trúc khung Aero-Diamond kết hợp vật liệu Nano Fortify gia tăng khả năng kiểm soát cầu và duy trì độ ổn định khung ở mức tối đa. Cực kỳ thích hợp cho các trận đấu đôi căng thẳng đòi hỏi sự cơ động trong phòng thủ tì đè và phản công nhanh chớp nhoáng. Trục vợt 6.8mm trợ lực êm ái giúp triệt tiêu rung chấn, bảo vệ khớp vai và cổ tay an toàn trong suốt các set đấu kéo dài.'),
(28, 3, N'Li-Ning Tectonic 7', N'Công nghệ sợi carbon Tectonic đàn hồi cao bố trí tại góc 5 giờ và 7 giờ giúp tích tụ năng lượng uốn và giải phóng uy lực bùng nổ khi tiếp xúc cầu. Khả năng phản xạ linh hoạt trong các pha đôi công, hỗ trợ đập cầu smash cắm sâu và chuyển đổi phòng thủ sang phản công trong nháy mắt. Vật liệu TB Nano cao cấp chống xoắn vặn mặt vợt, mang lại quỹ đạo bay chuẩn xác tuyệt đối và tiếng nổ cầu đanh chắc.', 3720000, 51, N'Li-Ning', N'Thiên công', N'Cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Công nghệ sợi carbon Tectonic đàn hồi cao bố trí tại góc 5 giờ và 7 giờ giúp tích tụ năng lượng uốn và giải phóng uy lực bùng nổ khi tiếp xúc cầu. Khả năng phản xạ linh hoạt trong các pha đôi công, hỗ trợ đập cầu smash cắm sâu và chuyển đổi phòng thủ sang phản công trong nháy mắt. Vật liệu TB Nano cao cấp chống xoắn vặn mặt vợt, mang lại quỹ đạo bay chuẩn xác tuyệt đối và tiếng nổ cầu đanh chắc.'),
(29, 1, N'Yonex Arcsaber 7 Pro', N'Sở hữu khung vợt linh hoạt Arcsaber Frame với khả năng uốn cong giữ quả cầu lâu hơn trên mặt vợt để kiểm soát hướng đánh tinh vi. Lý tưởng cho lối chơi điều cầu, gài lưới và phòng thủ bền bỉ nhờ độ chính xác đến từng centimet trong từng pha chạm cầu. Công nghệ Ultra PEF siêu nhẹ trợ lực đắc lực cho những pha phông cầu cao sâu và ve cầu trái tay thoát cầu mượt mà.', 1410000, 28, N'Yonex', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Sở hữu khung vợt linh hoạt Arcsaber Frame với khả năng uốn cong giữ quả cầu lâu hơn trên mặt vợt để kiểm soát hướng đánh tinh vi. Lý tưởng cho lối chơi điều cầu, gài lưới và phòng thủ bền bỉ nhờ độ chính xác đến từng centimet trong từng pha chạm cầu. Công nghệ Ultra PEF siêu nhẹ trợ lực đắc lực cho những pha phông cầu cao sâu và ve cầu trái tay thoát cầu mượt mà.'),
(30, 3, N'Li-Ning Axforce 100', N'Đỉnh cao công nghệ tấn công của Li-Ning với vật liệu Superb Carbon M50 siêu cứng cáp và đũa vợt siêu mỏng 6.0mm linh hoạt. Sức công phá hủy diệt trên sân cầu, biến mỗi cú smash thành một quả đạn pháo cắm thẳng xuống mặt sân đối phương. Hệ thống hấp thụ sốc HDF Shock Absorption System loại bỏ hoàn toàn dư chấn, tạo cảm giác tiếp xúc cầu cực đầm và âm thanh nổ rền vang.', 4360000, 88, N'Li-Ning', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Đỉnh cao công nghệ tấn công của Li-Ning với vật liệu Superb Carbon M50 siêu cứng cáp và đũa vợt siêu mỏng 6.0mm linh hoạt. Sức công phá hủy diệt trên sân cầu, biến mỗi cú smash thành một quả đạn pháo cắm thẳng xuống mặt sân đối phương. Hệ thống hấp thụ sốc HDF Shock Absorption System loại bỏ hoàn toàn dư chấn, tạo cảm giác tiếp xúc cầu cực đầm và âm thanh nổ rền vang.'),
(31, 1, N'Yonex Astrox 77 Pro', N'Phiên bản nâng cấp trang bị vật liệu Flex Fuse ở khớp nối chữ T giúp hấp thụ sốc tối đa và kéo dài cảm giác tiếp xúc cầu êm ái. Lối chơi công thủ toàn diện với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. Đũa vợt Namd trợ lực tối ưu giúp các tay vợt phong trào dễ dàng thuần thục và tung ra những cú đánh uy lực từ mọi vị trí trên sân.', 3080000, 80, N'Yonex', N'Cân bằng', N'Cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Phiên bản nâng cấp trang bị vật liệu Flex Fuse ở khớp nối chữ T giúp hấp thụ sốc tối đa và kéo dài cảm giác tiếp xúc cầu êm ái. Lối chơi công thủ toàn diện với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. Đũa vợt Namd trợ lực tối ưu giúp các tay vợt phong trào dễ dàng thuần thục và tung ra những cú đánh uy lực từ mọi vị trí trên sân.'),
(32, 3, N'Li-Ning Halbertec 9000', N'Được mệnh danh là thanh bảo kiếm kiểm soát trận đấu với hệ thống khung Composite Carbon T1100 và đũa vợt đàn hồi cực đại 6.6mm. Khả năng điều phối nhịp độ trận đấu tinh tế, kiến tạo những đường cầu hiểm hóc và kết liễu đối thủ bằng những pha smash bất ngờ. Khung vợt chống rung chấn đa trục giữ cho mặt vợt luôn vững vàng, đem lại cảm giác cầu thanh thoát và tiếng chạm cầu giòn tan vang dội.', 3670000, 72, N'Li-Ning', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Được mệnh danh là thanh bảo kiếm kiểm soát trận đấu với hệ thống khung Composite Carbon T1100 và đũa vợt đàn hồi cực đại 6.6mm. Khả năng điều phối nhịp độ trận đấu tinh tế, kiến tạo những đường cầu hiểm hóc và kết liễu đối thủ bằng những pha smash bất ngờ. Khung vợt chống rung chấn đa trục giữ cho mặt vợt luôn vững vàng, đem lại cảm giác cầu thanh thoát và tiếng chạm cầu giòn tan vang dội.'),
(33, 3, N'Li-Ning Axforce 90 Tiger', N'Mang biểu tượng mãnh hổ với trọng tâm đầu vợt nặng đầm kết hợp đũa vợt 6.2mm UHB Shaft dồn toàn bộ quán tính vào quả đập cầu. Lối đánh tấn công vũ bão áp đảo hoàn toàn đối phương, đặc biệt phát huy uy lực tối đa trong những pha đập cầu ghi điểm quyết định. Sợi carbon M50 gia cố khả năng chịu lực va đập, bảo đảm độ bền vượt thời gian và đem lại cảm giác vung vợt chắc nịch.', 1720000, 27, N'Li-Ning', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Mang biểu tượng mãnh hổ với trọng tâm đầu vợt nặng đầm kết hợp đũa vợt 6.2mm UHB Shaft dồn toàn bộ quán tính vào quả đập cầu. Lối đánh tấn công vũ bão áp đảo hoàn toàn đối phương, đặc biệt phát huy uy lực tối đa trong những pha đập cầu ghi điểm quyết định. Sợi carbon M50 gia cố khả năng chịu lực va đập, bảo đảm độ bền vượt thời gian và đem lại cảm giác vung vợt chắc nịch.'),
(34, 5, N'Apacs Finapi 232', N'Khung vợt khí động học Aero Wide Frame kết hợp công nghệ Nano Carbon bền chắc giúp tăng cường lực đẩy cầu trong từng pha vung vợt. Cây vợt cân bằng quốc dân cực kỳ dễ thuần, hỗ trợ lối chơi công thủ toàn diện linh hoạt cho cả người mới chơi lẫn lông thủ lâu năm. Độ bền cơ học ấn tượng với khả năng chịu mức căng cước lên tới 35 lbs, đem lại sự an tâm tuyệt đối khi thi đấu đối kháng.', 2040000, 13, N'Apacs', N'Cân bằng', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt khí động học Aero Wide Frame kết hợp công nghệ Nano Carbon bền chắc giúp tăng cường lực đẩy cầu trong từng pha vung vợt. Cây vợt cân bằng quốc dân cực kỳ dễ thuần, hỗ trợ lối chơi công thủ toàn diện linh hoạt cho cả người mới chơi lẫn lông thủ lâu năm. Độ bền cơ học ấn tượng với khả năng chịu mức căng cước lên tới 35 lbs, đem lại sự an tâm tuyệt đối khi thi đấu đối kháng.'),
(35, 5, N'Apacs Blizzard Pro', N'Khung vợt chế tác từ Graphite 40T Nhật Bản gia cường công nghệ Armor Hexagon tăng cường tốc độ xoay chuyển và độ cứng vững cấu trúc. Thân vợt siêu cứng hỗ trợ người chơi có nền tảng thể lực tốt kiểm soát từng milimet đường cầu và tung ra những cú đập cầu cắm sân. Khả năng triệt tiêu rung chấn đỉnh cao giúp mặt vợt không bị vặn xoắn, giữ cho mọi đường cầu luôn đạt độ chính xác cao nhất.', 2660000, 46, N'Apacs', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt chế tác từ Graphite 40T Nhật Bản gia cường công nghệ Armor Hexagon tăng cường tốc độ xoay chuyển và độ cứng vững cấu trúc. Thân vợt siêu cứng hỗ trợ người chơi có nền tảng thể lực tốt kiểm soát từng milimet đường cầu và tung ra những cú đập cầu cắm sân. Khả năng triệt tiêu rung chấn đỉnh cao giúp mặt vợt không bị vặn xoắn, giữ cho mọi đường cầu luôn đạt độ chính xác cao nhất.'),
(36, 1, N'Yonex Astrox 88D Pro', N'Được thiết kế chuyên biệt cho vị trí cầu sau trong đánh đôi với công nghệ Rotational Generator System gia tăng lực truyền động tối đa. Khung vợt mở rộng vùng điểm ngọt trên đỉnh đầu vợt, giúp mọi cú đập cầu smash đều đạt độ dốc và uy lực bùng nổ vượt bậc. Trục vợt Extra Slim Shaft cứng cáp triệt tiêu rung lắc, đảm bảo quỹ đạo cầu bay chuẩn xác và ổn định ở cường độ thi đấu cao.', 3100000, 82, N'Yonex', N'Cân bằng', N'Dẻo', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Được thiết kế chuyên biệt cho vị trí cầu sau trong đánh đôi với công nghệ Rotational Generator System gia tăng lực truyền động tối đa. Khung vợt mở rộng vùng điểm ngọt trên đỉnh đầu vợt, giúp mọi cú đập cầu smash đều đạt độ dốc và uy lực bùng nổ vượt bậc. Trục vợt Extra Slim Shaft cứng cáp triệt tiêu rung lắc, đảm bảo quỹ đạo cầu bay chuẩn xác và ổn định ở cường độ thi đấu cao.'),
(37, 3, N'Li-Ning Windstorm 72', N'Trọng lượng siêu nhẹ chỉ 72g (6U) kết hợp công nghệ Super Light Carbon Fiber phá vỡ mọi giới hạn tốc độ vung vợt trên sân đấu. Cực kỳ linh hoạt trong các pha xoay sở phản tạt, bắt lưới thần tốc và ve cầu hiểm hóc khiến đối phương không kịp phòng ngự. Đũa vợt dẻo trợ lực êm ái giúp phông cầu nhẹ nhàng không tốn sức, bảo vệ cổ tay tối đa cho các tay vợt nữ và người chơi kỹ thuật.', 3530000, 40, N'Li-Ning', N'Cân bằng', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Trọng lượng siêu nhẹ chỉ 72g (6U) kết hợp công nghệ Super Light Carbon Fiber phá vỡ mọi giới hạn tốc độ vung vợt trên sân đấu. Cực kỳ linh hoạt trong các pha xoay sở phản tạt, bắt lưới thần tốc và ve cầu hiểm hóc khiến đối phương không kịp phòng ngự. Đũa vợt dẻo trợ lực êm ái giúp phông cầu nhẹ nhàng không tốn sức, bảo vệ cổ tay tối đa cho các tay vợt nữ và người chơi kỹ thuật.'),
(38, 2, N'Victor Thruster K Onigiri', N'Cấu trúc khung Power Box hình hộp vững chãi kết hợp vật liệu Maganense Graphite gia tăng tối đa sức nén và truyền lực đập cầu. Lối chơi thiên công dũng mãnh, đặc biệt lợi hại trong các pha smash cầu dốc và đập cầu góc hẹp áp đảo đối phương. Trục vợt 6.4mm thanh mảnh triệt tiêu lực cản không khí, đem lại cảm giác tiếp xúc cầu đầm tay và tiếng nổ cầu đanh thép đầy tự tin.', 1660000, 74, N'Victor', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Cấu trúc khung Power Box hình hộp vững chãi kết hợp vật liệu Maganense Graphite gia tăng tối đa sức nén và truyền lực đập cầu. Lối chơi thiên công dũng mãnh, đặc biệt lợi hại trong các pha smash cầu dốc và đập cầu góc hẹp áp đảo đối phương. Trục vợt 6.4mm thanh mảnh triệt tiêu lực cản không khí, đem lại cảm giác tiếp xúc cầu đầm tay và tiếng nổ cầu đanh thép đầy tự tin.'),
(39, 2, N'Victor Thruster Ryuga', N'Lấy cảm hứng từ loài rồng dũng mãnh với khung vợt tích hợp sợi Pyrofil và công nghệ Hard Cored Technology gia cố độ cứng vững tối đa. Đầu vợt nặng đầm chuyên dụng cho các tay đập hạng nặng, kiến tạo nên những cú smash sấm sét xuyên thủng mọi hàng phòng thủ kiên cố. Cán vợt Free Core tổng hợp nhân tạo hấp thụ hoàn toàn xung lực thừa, mang lại cảm giác vung vợt mượt mà và tiếng nổ cầu rền vang.', 3620000, 44, N'Victor', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Lấy cảm hứng từ loài rồng dũng mãnh với khung vợt tích hợp sợi Pyrofil và công nghệ Hard Cored Technology gia cố độ cứng vững tối đa. Đầu vợt nặng đầm chuyên dụng cho các tay đập hạng nặng, kiến tạo nên những cú smash sấm sét xuyên thủng mọi hàng phòng thủ kiên cố. Cán vợt Free Core tổng hợp nhân tạo hấp thụ hoàn toàn xung lực thừa, mang lại cảm giác vung vợt mượt mà và tiếng nổ cầu rền vang.'),
(40, 3, N'Li-Ning Halbertec 7000', N'Thiết kế khung Dynamic-Optimum Frame kết hợp công nghệ sợi carbon T1100 đem lại sự cân bằng hoàn hảo giữa tấn công và phòng ngự. Hỗ trợ người chơi thực hiện các pha phản tạt sắc bén, gài cầu lưới khéo léo và smash nhồi liên tục giữ vững thế trận chủ động. Khả năng hấp thụ xung lực tuyệt hảo từ trục vợt 6.8mm giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi tay.', 1160000, 94, N'Li-Ning', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Thiết kế khung Dynamic-Optimum Frame kết hợp công nghệ sợi carbon T1100 đem lại sự cân bằng hoàn hảo giữa tấn công và phòng ngự. Hỗ trợ người chơi thực hiện các pha phản tạt sắc bén, gài cầu lưới khéo léo và smash nhồi liên tục giữ vững thế trận chủ động. Khả năng hấp thụ xung lực tuyệt hảo từ trục vợt 6.8mm giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi tay.'),
(41, 4, N'Mizuno Fortius 11 Quick', N'Ứng dụng công nghệ khung Beyond Force System phân bổ trọng lượng thông minh giúp tốc độ vung vợt đạt gia tốc tối đa trong tích tắc. Vũ khí tối thượng cho các pha đôi công bắt lưới tốc độ cao, tì đè chớp nhoáng và ép đối phương vào thế phòng thủ bị động. Vật liệu than chì cao cấp Nhật Bản triệt tiêu rung chấn tức thì, đem lại cảm giác chạm cầu đanh giòn và độ chính xác tuyệt đối.', 4110000, 47, N'Mizuno', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Ứng dụng công nghệ khung Beyond Force System phân bổ trọng lượng thông minh giúp tốc độ vung vợt đạt gia tốc tối đa trong tích tắc. Vũ khí tối thượng cho các pha đôi công bắt lưới tốc độ cao, tì đè chớp nhoáng và ép đối phương vào thế phòng thủ bị động. Vật liệu than chì cao cấp Nhật Bản triệt tiêu rung chấn tức thì, đem lại cảm giác chạm cầu đanh giòn và độ chính xác tuyệt đối.'),
(42, 5, N'Apacs Tantrum 200', N'Huyền thoại bền bỉ của Apacs với khung vợt Carbon Nano Tube gia cường độ cứng vững và khả năng chịu va chạm tuyệt vời. Cây vợt công thủ toàn diện với khả năng điều cầu chính xác, trợ lực phông cầu cuối sân thanh thoát và thủ cầu ổn định. Khả năng chịu mức căng cước kỷ lục lên đến 35 lbs khẳng định chất lượng vượt trội, thỏa mãn đam mê thi đấu của mọi lông thủ.', 2600000, 87, N'Apacs', N'Thiên thủ', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Huyền thoại bền bỉ của Apacs với khung vợt Carbon Nano Tube gia cường độ cứng vững và khả năng chịu va chạm tuyệt vời. Cây vợt công thủ toàn diện với khả năng điều cầu chính xác, trợ lực phông cầu cuối sân thanh thoát và thủ cầu ổn định. Khả năng chịu mức căng cước kỷ lục lên đến 35 lbs khẳng định chất lượng vượt trội, thỏa mãn đam mê thi đấu của mọi lông thủ.'),
(43, 3, N'Li-Ning Bladex 900 Sun', N'Phiên bản Sun rực lửa với trọng tâm đầu đầm hơn kết hợp sợi carbon Accele Tech tối ưu hóa tốc độ ra vợt và uy lực công phá. Chuyên trị các pha bắt lưới tốc độ cao và đập cầu góc hẹp chớp nhoáng, dồn ép đối thủ vào chân tường trong tích tắc. Đũa vợt siêu mỏng 6.6mm đàn hồi cao giúp hoàn trả năng lượng nhanh chóng, tạo cảm giác cầu thanh thoát và tiếng nổ đanh tai.', 3100000, 94, N'Li-Ning', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Phiên bản Sun rực lửa với trọng tâm đầu đầm hơn kết hợp sợi carbon Accele Tech tối ưu hóa tốc độ ra vợt và uy lực công phá. Chuyên trị các pha bắt lưới tốc độ cao và đập cầu góc hẹp chớp nhoáng, dồn ép đối thủ vào chân tường trong tích tắc. Đũa vợt siêu mỏng 6.6mm đàn hồi cao giúp hoàn trả năng lượng nhanh chóng, tạo cảm giác cầu thanh thoát và tiếng nổ đanh tai.'),
(44, 1, N'Yonex Arcsaber 11 Pro', N'Tuyệt tác kiểm soát trận đấu với công nghệ Enhanced Arcsaber Frame gia tăng thời gian tiếp xúc cầu để người chơi định vị điểm rơi chuẩn xác. Đem lại những đường cầu gài lưới điêu luyện, phòng thủ phản tạt thoát hiểm hoàn hảo và đập cầu có độ hiểm hóc cao. Vật liệu Pocketing Booster và đũa Super HMG mang lại cảm giác chạm cầu êm ái, đầm tay và tiếng nổ cầu giòn vang tinh tế.', 4150000, 29, N'Yonex', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Tuyệt tác kiểm soát trận đấu với công nghệ Enhanced Arcsaber Frame gia tăng thời gian tiếp xúc cầu để người chơi định vị điểm rơi chuẩn xác. Đem lại những đường cầu gài lưới điêu luyện, phòng thủ phản tạt thoát hiểm hoàn hảo và đập cầu có độ hiểm hóc cao. Vật liệu Pocketing Booster và đũa Super HMG mang lại cảm giác chạm cầu êm ái, đầm tay và tiếng nổ cầu giòn vang tinh tế.'),
(45, 4, N'Mizuno JPX 8.5', N'Khung vợt Aero Hexagram kết hợp vát 3D Power Matrix tăng cường độ cứng vững và hạn chế triệt để hiện tượng biến dạng khi vung mạnh. Lối đánh tấn công linh hoạt, hỗ trợ đập cầu smash uy lực và điều chuyển hướng cầu linh hoạt đẩy đối phương vào thế bị động. Công nghệ Nano PEF giảm chấn tối ưu, đem lại trải nghiệm cầm vợt đầm chắc và bảo vệ an toàn cho khớp cổ tay.', 2110000, 51, N'Mizuno', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt Aero Hexagram kết hợp vát 3D Power Matrix tăng cường độ cứng vững và hạn chế triệt để hiện tượng biến dạng khi vung mạnh. Lối đánh tấn công linh hoạt, hỗ trợ đập cầu smash uy lực và điều chuyển hướng cầu linh hoạt đẩy đối phương vào thế bị động. Công nghệ Nano PEF giảm chấn tối ưu, đem lại trải nghiệm cầm vợt đầm chắc và bảo vệ an toàn cho khớp cổ tay.'),
(46, 2, N'Victor Thruster K 9900', N'Cấu trúc khung Power Box kết hợp công nghệ Energy Bow System tích lũy năng lượng tối đa khi vung vợt để bộc phát cú đập búa bổ. Rất thích hợp cho lông thủ ưa chuộng lối đánh tấn công áp đảo từ cuối sân với các quả smash nặng nề có quỹ đạo cắm sâu. Hệ thống giảm chấn Multi-Layer Graphene mang lại độ bền cơ học cao, triệt tiêu rung chấn và tạo tiếng nổ cầu đanh giòn.', 1210000, 23, N'Victor', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Cấu trúc khung Power Box kết hợp công nghệ Energy Bow System tích lũy năng lượng tối đa khi vung vợt để bộc phát cú đập búa bổ. Rất thích hợp cho lông thủ ưa chuộng lối đánh tấn công áp đảo từ cuối sân với các quả smash nặng nề có quỹ đạo cắm sâu. Hệ thống giảm chấn Multi-Layer Graphene mang lại độ bền cơ học cao, triệt tiêu rung chấn và tạo tiếng nổ cầu đanh giòn.'),
(47, 5, N'Apacs Feather Weight 55', N'Cây vợt nhẹ nhất thế giới với trọng lượng kỷ lục chỉ 58g (8U) mang lại tốc độ vung vợt thần sầu không đối thủ nào sánh bằng. Khả năng xoay xở bắt lưới chớp nhoáng, phản tạt tì đè và ve cầu thoát hiểm cực kỳ linh hoạt không tốn chút sức lực nào. Khung vợt Armor High Speed gia cường sợi Carbon 30T chịu mức căng lên đến 30 lbs, đảm bảo độ bền bỉ đáng kinh ngạc.', 4520000, 97, N'Apacs', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Cây vợt nhẹ nhất thế giới với trọng lượng kỷ lục chỉ 58g (8U) mang lại tốc độ vung vợt thần sầu không đối thủ nào sánh bằng. Khả năng xoay xở bắt lưới chớp nhoáng, phản tạt tì đè và ve cầu thoát hiểm cực kỳ linh hoạt không tốn chút sức lực nào. Khung vợt Armor High Speed gia cường sợi Carbon 30T chịu mức căng lên đến 30 lbs, đảm bảo độ bền bỉ đáng kinh ngạc.'),
(48, 3, N'Li-Ning Windstorm 78', N'Trọng lượng nhẹ 78g (5U) kết hợp công nghệ Super Light Carbon đem lại sự cân bằng xuất sắc giữa tốc độ và lực đánh. Lối chơi công thủ toàn diện với khả năng phản tạt bắt lưới nhạy bén, đồng thời vẫn giữ được uy lực smash tương đối đầm tay. Đũa vợt có độ dẻo đàn hồi tốt trợ lực tối đa cho những pha phông cầu cuối sân, giảm thiểu áp lực lên cổ tay người chơi.', 1880000, 95, N'Li-Ning', N'Thiên công', N'Cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Trọng lượng nhẹ 78g (5U) kết hợp công nghệ Super Light Carbon đem lại sự cân bằng xuất sắc giữa tốc độ và lực đánh. Lối chơi công thủ toàn diện với khả năng phản tạt bắt lưới nhạy bén, đồng thời vẫn giữ được uy lực smash tương đối đầm tay. Đũa vợt có độ dẻo đàn hồi tốt trợ lực tối đa cho những pha phông cầu cuối sân, giảm thiểu áp lực lên cổ tay người chơi.'),
(49, 5, N'Apacs Nano Fusion Speed 722', N'Thiết kế khung mỏng Slim Frame kết hợp công nghệ Nano Fusion tăng cường tốc độ xé gió và độ linh hoạt khi xử lý cầu nhanh. Phù hợp tuyệt vời cho người mới bắt đầu và người chơi phong trào cần cây vợt nhẹ đầu dễ thuần, thủ cầu chắc và phản tạt êm. Mức chịu căng lên tới 30 lbs cùng độ bền cơ học cao giúp bạn tự tin tung hoành trong các trận cầu giao lưu sôi động.', 2170000, 69, N'Apacs', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Thiết kế khung mỏng Slim Frame kết hợp công nghệ Nano Fusion tăng cường tốc độ xé gió và độ linh hoạt khi xử lý cầu nhanh. Phù hợp tuyệt vời cho người mới bắt đầu và người chơi phong trào cần cây vợt nhẹ đầu dễ thuần, thủ cầu chắc và phản tạt êm. Mức chịu căng lên tới 30 lbs cùng độ bền cơ học cao giúp bạn tự tin tung hoành trong các trận cầu giao lưu sôi động.'),
(50, 2, N'Victor Thruster K Falcon', N'Phiên bản gắn liền với huyền thoại Tai Tzu Ying, trang bị sợi Pyrofil siêu nhẹ và cấu trúc khung Tri-Formation xé gió uy lực. Hỗ trợ các pha xử lý cầu biến hóa khôn lường, từ bỏ nhỏ gài lưới tinh tế đến những cú đập cầu smash bất ngờ cắm vạch biên. Hệ thống Anti-Torsion System giữ cho mặt vợt luôn ổn định tuyệt đối, đem lại cảm giác cầu thanh thoát và tiếng nổ cầu đanh thép.', 3860000, 85, N'Victor', N'Thiên công', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Phiên bản gắn liền với huyền thoại Tai Tzu Ying, trang bị sợi Pyrofil siêu nhẹ và cấu trúc khung Tri-Formation xé gió uy lực. Hỗ trợ các pha xử lý cầu biến hóa khôn lường, từ bỏ nhỏ gài lưới tinh tế đến những cú đập cầu smash bất ngờ cắm vạch biên. Hệ thống Anti-Torsion System giữ cho mặt vợt luôn ổn định tuyệt đối, đem lại cảm giác cầu thanh thoát và tiếng nổ cầu đanh thép.'),
(51, 3, N'Li-Ning Tectonic 9', N'Công nghệ sợi Carbon Tectonic cao cấp tại điểm uốn khung giải phóng lực đàn hồi cực đại trong từng pha ra vợt tấn công. Vũ khí ưa chuộng của các vận động viên đơn nam hàng đầu, biến các cú đập cầu smash thành những đòn kết liễu không thể chống đỡ. Hệ thống hấp thụ chấn động Wing Stabilizer triệt tiêu rung chấn tức thì, mang lại cảm giác vung vợt chắc nịch và tiếng nổ vang dội.', 4200000, 84, N'Li-Ning', N'Thiên thủ', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Công nghệ sợi Carbon Tectonic cao cấp tại điểm uốn khung giải phóng lực đàn hồi cực đại trong từng pha ra vợt tấn công. Vũ khí ưa chuộng của các vận động viên đơn nam hàng đầu, biến các cú đập cầu smash thành những đòn kết liễu không thể chống đỡ. Hệ thống hấp thụ chấn động Wing Stabilizer triệt tiêu rung chấn tức thì, mang lại cảm giác vung vợt chắc nịch và tiếng nổ vang dội.'),
(52, 5, N'Apacs Terrific 168', N'Khung vợt Isometric mở rộng diện tích tiếp xúc cầu tối ưu kết hợp công nghệ Hi-Tech Carbon Graphite gia tăng độ bền chắc. Lối đánh công thủ toàn diện đầm tay, hỗ trợ điều cầu chính xác và bộc phát lực smash mạnh mẽ khi có cơ hội thuận lợi. Khả năng chịu mức căng thi đấu lên tới 35 lbs đem lại độ tin cậy tuyệt đối cho mọi tay vợt phong trào và bán chuyên.', 2620000, 63, N'Apacs', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt Isometric mở rộng diện tích tiếp xúc cầu tối ưu kết hợp công nghệ Hi-Tech Carbon Graphite gia tăng độ bền chắc. Lối đánh công thủ toàn diện đầm tay, hỗ trợ điều cầu chính xác và bộc phát lực smash mạnh mẽ khi có cơ hội thuận lợi. Khả năng chịu mức căng thi đấu lên tới 35 lbs đem lại độ tin cậy tuyệt đối cho mọi tay vợt phong trào và bán chuyên.'),
(53, 2, N'Victor Thruster Ryuga Metallic', N'Đột phá với lớp phủ hợp kim Metallic Carbon trên khung vợt mang lại độ cứng vững siêu việt và khả năng truyền lực không thất thoát. Tạo ra những quả đập cầu smash nặng đô có tốc độ kinh hoàng, dồn ép mọi hàng thủ đối phương vào thế vỡ trận hoàn toàn. Trục vợt WES 2.0 đàn hồi cao kết hợp cán Free Core giúp cảm giác chạm cầu đầm chắc và âm thanh tiếng nổ cầu đanh thép vang dội.', 3530000, 21, N'Victor', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Đột phá với lớp phủ hợp kim Metallic Carbon trên khung vợt mang lại độ cứng vững siêu việt và khả năng truyền lực không thất thoát. Tạo ra những quả đập cầu smash nặng đô có tốc độ kinh hoàng, dồn ép mọi hàng thủ đối phương vào thế vỡ trận hoàn toàn. Trục vợt WES 2.0 đàn hồi cao kết hợp cán Free Core giúp cảm giác chạm cầu đầm chắc và âm thanh tiếng nổ cầu đanh thép vang dội.'),
(54, 2, N'Victor DriveX 7K', N'Khung vợt Dynamic-Hex lục giác tối ưu hóa sức cản không khí kết hợp vật liệu Nano Fortify TR gia cố độ bền cấu trúc. Chuyên trị lối đánh điều tiết nhịp độ trận đấu, bắt lưới phản tạt tốc độ cao và phông cầu chuẩn xác đến từng milimet. Đũa vợt chống xoắn vặn hiệu quả mang lại sự ổn định tuyệt đối cho mặt vợt trong những pha đôi công căng thẳng nhất.', 1450000, 62, N'Victor', N'Cân bằng', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt Dynamic-Hex lục giác tối ưu hóa sức cản không khí kết hợp vật liệu Nano Fortify TR gia cố độ bền cấu trúc. Chuyên trị lối đánh điều tiết nhịp độ trận đấu, bắt lưới phản tạt tốc độ cao và phông cầu chuẩn xác đến từng milimet. Đũa vợt chống xoắn vặn hiệu quả mang lại sự ổn định tuyệt đối cho mặt vợt trong những pha đôi công căng thẳng nhất.'),
(55, 4, N'Mizuno D-Drive', N'Cấu trúc khung AeroBox tối tân của Mizuno kết hợp vật liệu than chì cao cấp mang lại cảm giác vung vợt thanh thoát và đầm tay. Hỗ trợ hoàn hảo cho lối đánh đôi toàn diện, tì đè phản tạt sắc lẹm trên lưới và phòng ngự bền bỉ giải tỏa áp lực đối phương. Công nghệ giảm chấn độc quyền triệt tiêu rung lắc, bảo vệ cổ tay và mang lại âm thanh chạm cầu giòn tan đầy uy lực.', 2660000, 76, N'Mizuno', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Cấu trúc khung AeroBox tối tân của Mizuno kết hợp vật liệu than chì cao cấp mang lại cảm giác vung vợt thanh thoát và đầm tay. Hỗ trợ hoàn hảo cho lối đánh đôi toàn diện, tì đè phản tạt sắc lẹm trên lưới và phòng ngự bền bỉ giải tỏa áp lực đối phương. Công nghệ giảm chấn độc quyền triệt tiêu rung lắc, bảo vệ cổ tay và mang lại âm thanh chạm cầu giòn tan đầy uy lực.'),
(56, 1, N'Yonex Arcsaber FB', N'Mẫu vợt siêu nhẹ trứ danh của Yonex với trọng lượng chỉ 73g (F) tích hợp vật liệu Nanometric giúp tăng tốc độ ra vợt tối đa. Đem lại khả năng kiểm soát cầu tuyệt đối, xoay trở cực nhanh trên lưới và thực hiện các pha bỏ nhỏ tinh vi đến từng centimet. Khung Arcsaber uốn cong giữ cầu êm ái, mang lại trải nghiệm thi đấu nhẹ nhàng, thanh thoát và không gây áp lực lên cổ tay.', 1570000, 85, N'Yonex', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Mẫu vợt siêu nhẹ trứ danh của Yonex với trọng lượng chỉ 73g (F) tích hợp vật liệu Nanometric giúp tăng tốc độ ra vợt tối đa. Đem lại khả năng kiểm soát cầu tuyệt đối, xoay trở cực nhanh trên lưới và thực hiện các pha bỏ nhỏ tinh vi đến từng centimet. Khung Arcsaber uốn cong giữ cầu êm ái, mang lại trải nghiệm thi đấu nhẹ nhàng, thanh thoát và không gây áp lực lên cổ tay.'),
(57, 5, N'Apacs Assailant Pro', N'Khung vợt khí động học High Speed kết hợp công nghệ Nano Sponge tăng cường mật độ phân tử carbon, tăng lực phát cầu tối đa. Lối chơi công thủ linh hoạt, rất thích hợp cho các tay vợt ưa chuộng phản tạt đôi công cự ly hẹp và smash hiểm hóc. Mức căng cước an toàn lên tới 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, khẳng định đẳng cấp dòng vợt Pro của Apacs.', 4530000, 59, N'Apacs', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt khí động học High Speed kết hợp công nghệ Nano Sponge tăng cường mật độ phân tử carbon, tăng lực phát cầu tối đa. Lối chơi công thủ linh hoạt, rất thích hợp cho các tay vợt ưa chuộng phản tạt đôi công cự ly hẹp và smash hiểm hóc. Mức căng cước an toàn lên tới 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, khẳng định đẳng cấp dòng vợt Pro của Apacs.'),
(58, 5, N'Apacs Slayer 99', N'Thiết kế khung tăng cường gia tốc với công nghệ Slim Frame khí động học giúp người chơi thực hiện các pha vung vợt chớp nhoáng. Cây vợt hỗ trợ tối đa cho các pha tấn công smash dồn dập, ép đối thủ lùi sâu và tạo cơ hội kết liễu trận đấu nhanh chóng. Khả năng hấp thụ xung lực tuyệt hảo từ trục carbon cao cấp giúp cổ tay luôn êm ái và không bị chấn động sau các pha va chạm mạnh.', 2580000, 11, N'Apacs', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thiết kế khung tăng cường gia tốc với công nghệ Slim Frame khí động học giúp người chơi thực hiện các pha vung vợt chớp nhoáng. Cây vợt hỗ trợ tối đa cho các pha tấn công smash dồn dập, ép đối thủ lùi sâu và tạo cơ hội kết liễu trận đấu nhanh chóng. Khả năng hấp thụ xung lực tuyệt hảo từ trục carbon cao cấp giúp cổ tay luôn êm ái và không bị chấn động sau các pha va chạm mạnh.'),
(59, 1, N'Yonex Duora 10', N'Công nghệ Dual Optimum System mang tính cách mạng kết hợp mặt Box đập cầu sấm sét cho thuận tay và mặt Aero phản tạt chớp nhoáng cho trái tay. Kiểm soát toàn diện mọi tình huống trên sân, giúp lông thủ làm chủ thế trận từ các pha smash búa bổ đến phản tạt thoát cầu sắc lẹm. Vật liệu Nanometric DR và Ni-Ti Fiber gia cố độ đàn hồi tối đa, đem lại cảm giác chạm cầu đầm chắc và tiếng nổ cầu giòn vang.', 1790000, 14, N'Yonex', N'Cân bằng', N'Siêu cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Công nghệ Dual Optimum System mang tính cách mạng kết hợp mặt Box đập cầu sấm sét cho thuận tay và mặt Aero phản tạt chớp nhoáng cho trái tay. Kiểm soát toàn diện mọi tình huống trên sân, giúp lông thủ làm chủ thế trận từ các pha smash búa bổ đến phản tạt thoát cầu sắc lẹm. Vật liệu Nanometric DR và Ni-Ti Fiber gia cố độ đàn hồi tối đa, đem lại cảm giác chạm cầu đầm chắc và tiếng nổ cầu giòn vang.'),
(60, 1, N'Yonex Voltric Z-Force II', N'Huyền thoại tấn công số một thế giới với hệ thống Tri-Voltage System độc quyền kết hợp đũa vợt Extra Slim mỏng nhất lịch sử Yonex. Tạo ra những cú smash có vận tốc kỷ lục thế giới, quỹ đạo cầu cắm sát vạch sân xé toạc mọi hàng phòng ngự kiên cố nhất. Cấu trúc Sound Filter triệt tiêu rung chấn thừa và tạo nên âm thanh tiếng nổ cầu đanh giòn sấm sét làm nức lòng khán giả.', 3370000, 70, N'Yonex', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Huyền thoại tấn công số một thế giới với hệ thống Tri-Voltage System độc quyền kết hợp đũa vợt Extra Slim mỏng nhất lịch sử Yonex. Tạo ra những cú smash có vận tốc kỷ lục thế giới, quỹ đạo cầu cắm sát vạch sân xé toạc mọi hàng phòng ngự kiên cố nhất. Cấu trúc Sound Filter triệt tiêu rung chấn thừa và tạo nên âm thanh tiếng nổ cầu đanh giòn sấm sét làm nức lòng khán giả.'),
(61, 1, N'Yonex Nanoflare 700', N'Thiết kế khung Aero Frame kết hợp công nghệ Sonic Flare System sử dụng vật liệu Torayca M40X thế hệ mới gia tăng lực đẩy cầu bùng nổ. Lối chơi đôi công chớp nhoáng, hỗ trợ bắt lưới thần tốc, tì đè phản tạt và phông cầu cao sâu không tốn chút sức lực. Trọng lượng nhẹ kết hợp độ đàn hồi đũa vợt tuyệt hảo giúp bảo vệ khớp tay tối đa và tạo tiếng nổ cầu giòn tan vang dội.', 1110000, 18, N'Yonex', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Thiết kế khung Aero Frame kết hợp công nghệ Sonic Flare System sử dụng vật liệu Torayca M40X thế hệ mới gia tăng lực đẩy cầu bùng nổ. Lối chơi đôi công chớp nhoáng, hỗ trợ bắt lưới thần tốc, tì đè phản tạt và phông cầu cao sâu không tốn chút sức lực. Trọng lượng nhẹ kết hợp độ đàn hồi đũa vợt tuyệt hảo giúp bảo vệ khớp tay tối đa và tạo tiếng nổ cầu giòn tan vang dội.'),
(62, 5, N'Apacs Furious 2000', N'Khung vợt Armor High Speed kết hợp công nghệ tăng cường độ bền sợi than chì giúp gia tăng tốc độ xử lý cầu trong mọi góc sân. Thiên về lối đánh tấn công mạnh mẽ với các pha đập cầu smash đầm tay và phông cầu sâu đẩy đối thủ vào góc sân khó đỡ. Chịu được mức căng cước kỷ lục lên đến 35 lbs, đem lại độ bền bỉ cơ học vô song cùng chi phí đầu tư cực kỳ hợp lý.', 4660000, 46, N'Apacs', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt Armor High Speed kết hợp công nghệ tăng cường độ bền sợi than chì giúp gia tăng tốc độ xử lý cầu trong mọi góc sân. Thiên về lối đánh tấn công mạnh mẽ với các pha đập cầu smash đầm tay và phông cầu sâu đẩy đối thủ vào góc sân khó đỡ. Chịu được mức căng cước kỷ lục lên đến 35 lbs, đem lại độ bền bỉ cơ học vô song cùng chi phí đầu tư cực kỳ hợp lý.'),
(63, 2, N'Victor DriveX 10 Metallic', N'Tích hợp sợi hợp kim Metallic Carbon trên toàn bộ thân và khung vợt, tối ưu hóa độ truyền lực chính xác và tốc độ phản hồi tức thì. Lối chơi công thủ toàn diện đỉnh cao, kiểm soát nhịp độ trận đấu tinh vi với các pha điều cầu sắc bén và smash uy lực. Cán cầm Free Core tổng hợp hấp thụ sốc tối đa, đem lại cảm giác tiếp xúc cầu mượt mà, đầm chắc và không bị rung tay.', 2480000, 84, N'Victor', N'Cân bằng', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Tích hợp sợi hợp kim Metallic Carbon trên toàn bộ thân và khung vợt, tối ưu hóa độ truyền lực chính xác và tốc độ phản hồi tức thì. Lối chơi công thủ toàn diện đỉnh cao, kiểm soát nhịp độ trận đấu tinh vi với các pha điều cầu sắc bén và smash uy lực. Cán cầm Free Core tổng hợp hấp thụ sốc tối đa, đem lại cảm giác tiếp xúc cầu mượt mà, đầm chắc và không bị rung tay.'),
(64, 1, N'Yonex Astrox 88 Play', N'Kế thừa thiết kế danh tiếng từ dòng 88 Pro với hệ thống Rotational Generator System phân bổ trọng lượng đối trọng linh hoạt. Rất thích hợp cho người mới bắt đầu và người chơi phong trào cần cây vợt dễ thuần, công thủ toàn diện và hỗ trợ lực phông cầu. Khung Isometric mở rộng điểm ngọt tối đa kết hợp đũa dẻo trợ lực êm ái, mang lại trải nghiệm thi đấu hứng khởi và thoải mái.', 3560000, 30, N'Yonex', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Kế thừa thiết kế danh tiếng từ dòng 88 Pro với hệ thống Rotational Generator System phân bổ trọng lượng đối trọng linh hoạt. Rất thích hợp cho người mới bắt đầu và người chơi phong trào cần cây vợt dễ thuần, công thủ toàn diện và hỗ trợ lực phông cầu. Khung Isometric mở rộng điểm ngọt tối đa kết hợp đũa dẻo trợ lực êm ái, mang lại trải nghiệm thi đấu hứng khởi và thoải mái.'),
(65, 2, N'Victor Brave Sword 12', N'Thanh kiếm huyền thoại với cấu trúc khung vát hình thanh kiếm Sword Frame độc quyền xé toạc không khí với tốc độ vung vợt chớp nhoáng. Vũ khí đánh đôi hoàn hảo cho những pha tì đè phản tạt bắt lưới nhanh như cắt và phòng thủ thoát cầu cực kỳ chuẩn xác. Vật liệu Ultra High Modulus Graphite đem lại độ bền bỉ vượt thời gian cùng âm thanh tiếng nổ cầu đanh giòn mê hoặc mọi lông thủ.', 1260000, 51, N'Victor', N'Thiên công', N'Cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Thanh kiếm huyền thoại với cấu trúc khung vát hình thanh kiếm Sword Frame độc quyền xé toạc không khí với tốc độ vung vợt chớp nhoáng. Vũ khí đánh đôi hoàn hảo cho những pha tì đè phản tạt bắt lưới nhanh như cắt và phòng thủ thoát cầu cực kỳ chuẩn xác. Vật liệu Ultra High Modulus Graphite đem lại độ bền bỉ vượt thời gian cùng âm thanh tiếng nổ cầu đanh giòn mê hoặc mọi lông thủ.'),
(66, 3, N'Li-Ning 3D Calibar 900B', N'Thiết kế khung vát đa giác 3D Calibar độc đáo giảm thiểu lực cản không khí tối đa, gia tăng tốc độ vung vợt trong từng pha cầu. Độ cân bằng hoàn hảo hỗ trợ lối đánh công thủ toàn diện sắc sảo, chuyển đổi nhịp nhàng giữa phòng thủ và tấn công ghi điểm. Vật liệu sợi carbon cấp độ quân sự TB Nano mang lại độ cứng vững kết cấu tuyệt đối và khả năng chống rung lắc mặt vợt ấn tượng.', 3400000, 91, N'Li-Ning', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Thiết kế khung vát đa giác 3D Calibar độc đáo giảm thiểu lực cản không khí tối đa, gia tăng tốc độ vung vợt trong từng pha cầu. Độ cân bằng hoàn hảo hỗ trợ lối đánh công thủ toàn diện sắc sảo, chuyển đổi nhịp nhàng giữa phòng thủ và tấn công ghi điểm. Vật liệu sợi carbon cấp độ quân sự TB Nano mang lại độ cứng vững kết cấu tuyệt đối và khả năng chống rung lắc mặt vợt ấn tượng.'),
(67, 5, N'Apacs Accurate 99', N'Khung vợt khí động học Compact Frame kết hợp công nghệ High Modulus Carbon tăng cường độ chính xác cho từng đường cầu kỹ thuật. Thiên về lối đánh tấn công kiểm soát, hỗ trợ đập cầu smash đầm chắc và điều cầu điểm rơi hiểm hóc khiến đối thủ bất ngờ. Khả năng chịu mức căng lên tới 35 lbs đảm bảo độ bền cơ học ấn tượng, mang lại tiếng nổ cầu đanh thép đầy tự tin.', 3730000, 25, N'Apacs', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt khí động học Compact Frame kết hợp công nghệ High Modulus Carbon tăng cường độ chính xác cho từng đường cầu kỹ thuật. Thiên về lối đánh tấn công kiểm soát, hỗ trợ đập cầu smash đầm chắc và điều cầu điểm rơi hiểm hóc khiến đối thủ bất ngờ. Khả năng chịu mức căng lên tới 35 lbs đảm bảo độ bền cơ học ấn tượng, mang lại tiếng nổ cầu đanh thép đầy tự tin.'),
(68, 4, N'Mizuno Altius 01 Speed', N'Khung vợt Beyond Force System phân bổ năng lượng đối trọng tối ưu giúp nâng cao tốc độ ra vợt lên mức đỉnh cao. Lựa chọn hoàn hảo cho lối đánh tì đè phản tạt cự ly ngắn, bắt lưới thần tốc và phản công chớp nhoáng tại khu vực giữa sân. Than chì cao cấp đến từ Nhật Bản triệt tiêu hoàn toàn xung chấn thừa, đem lại cảm giác chạm cầu êm ái và kiểm soát tuyệt đối.', 3510000, 39, N'Mizuno', N'Cân bằng', N'Dẻo', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt Beyond Force System phân bổ năng lượng đối trọng tối ưu giúp nâng cao tốc độ ra vợt lên mức đỉnh cao. Lựa chọn hoàn hảo cho lối đánh tì đè phản tạt cự ly ngắn, bắt lưới thần tốc và phản công chớp nhoáng tại khu vực giữa sân. Than chì cao cấp đến từ Nhật Bản triệt tiêu hoàn toàn xung chấn thừa, đem lại cảm giác chạm cầu êm ái và kiểm soát tuyệt đối.'),
(69, 1, N'Yonex Voltric 80 E-tune', N'Đột phá với hệ thống gen liên kết E-tune cho phép tùy chỉnh trọng lượng đầu vợt để tối đa hóa uy lực đập cầu theo phong cách riêng. Công nghệ Tri-Voltage System kết hợp đũa vợt siêu cứng đem lại những quả smash nặng nề có sức công phá búa bổ không thể cản phá. Vật liệu Nanopreme gia cường cấu trúc khung, mang lại độ nảy cầu phi thường cùng cảm giác tiếp xúc cầu đầm chắc chuẩn thi đấu.', 3960000, 75, N'Yonex', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Đột phá với hệ thống gen liên kết E-tune cho phép tùy chỉnh trọng lượng đầu vợt để tối đa hóa uy lực đập cầu theo phong cách riêng. Công nghệ Tri-Voltage System kết hợp đũa vợt siêu cứng đem lại những quả smash nặng nề có sức công phá búa bổ không thể cản phá. Vật liệu Nanopreme gia cường cấu trúc khung, mang lại độ nảy cầu phi thường cùng cảm giác tiếp xúc cầu đầm chắc chuẩn thi đấu.'),
(70, 3, N'Li-Ning Bladex 700', N'Cấu trúc khung sắc bén Flying Shark kết hợp trục vợt mỏng 6.8mm đàn hồi cao tối ưu hóa tốc độ ra vợt trong các pha đôi công. Chuyên trị các pha bắt lưới tốc độ cao, tì đè phản tạt và gài cầu lưới tinh tế đẩy đối phương vào thế bị động phòng thủ. Vật liệu carbon M46 bền chắc chống vặn xoắn mặt vợt, đem lại cảm giác tiếp xúc cầu thanh thoát và tiếng nổ đanh giòn.', 2980000, 13, N'Li-Ning', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Cấu trúc khung sắc bén Flying Shark kết hợp trục vợt mỏng 6.8mm đàn hồi cao tối ưu hóa tốc độ ra vợt trong các pha đôi công. Chuyên trị các pha bắt lưới tốc độ cao, tì đè phản tạt và gài cầu lưới tinh tế đẩy đối phương vào thế bị động phòng thủ. Vật liệu carbon M46 bền chắc chống vặn xoắn mặt vợt, đem lại cảm giác tiếp xúc cầu thanh thoát và tiếng nổ đanh giòn.'),
(71, 3, N'Li-Ning Axforce Cannon', N'Mệnh danh là khẩu thần công trên sân đấu với trọng tâm đầu vợt đầm chắc và đũa vợt trợ lực tối đa cho người chơi phong trào. Dễ dàng tung ra những cú smash bùng nổ uy lực và những pha phông cầu nhẹ nhàng bay sâu xuống tận cuối sân đối phương. Cấu trúc carbon đa lớp chịu lực va đập tuyệt vời, hỗ trợ mức căng thi đấu cao và mang lại tiếng nổ cầu giòn tan vang dội.', 3510000, 56, N'Li-Ning', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Mệnh danh là khẩu thần công trên sân đấu với trọng tâm đầu vợt đầm chắc và đũa vợt trợ lực tối đa cho người chơi phong trào. Dễ dàng tung ra những cú smash bùng nổ uy lực và những pha phông cầu nhẹ nhàng bay sâu xuống tận cuối sân đối phương. Cấu trúc carbon đa lớp chịu lực va đập tuyệt vời, hỗ trợ mức căng thi đấu cao và mang lại tiếng nổ cầu giòn tan vang dội.'),
(72, 2, N'Victor Auraspeed 80X', N'Ứng dụng cấu trúc khung Dynamic-Sword kết hợp công nghệ Sonic-Rebound System giúp hồi phục vị trí khung vợt trong chớp mắt. Vũ khí đánh đôi tốc độ cao với các pha phản tạt bắt lưới nhạy bén, tì đè thoát cầu và điều cầu biến hóa khôn lường. Trục vợt chống rung Anti-Torsion System giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.', 3450000, 57, N'Victor', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Ứng dụng cấu trúc khung Dynamic-Sword kết hợp công nghệ Sonic-Rebound System giúp hồi phục vị trí khung vợt trong chớp mắt. Vũ khí đánh đôi tốc độ cao với các pha phản tạt bắt lưới nhạy bén, tì đè thoát cầu và điều cầu biến hóa khôn lường. Trục vợt chống rung Anti-Torsion System giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.'),
(73, 5, N'Apacs Nano 900 Power', N'Khung vợt gia cường Carbon Nano Tube tăng cường độ cứng vững và lực đẩy cầu trong từng pha vung vợt quyết định. Lối chơi công thủ linh hoạt, rất thích hợp cho lông thủ phong trào cần cây vợt đầm tay, thủ cầu chắc và smash có lực. Độ bền cơ học trứ danh của dòng Nano 900 với mức chịu căng lên tới 35 lbs đem lại sự an tâm tuyệt đối suốt quá trình tập luyện.', 2440000, 82, N'Apacs', N'Cân bằng', N'Siêu cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt gia cường Carbon Nano Tube tăng cường độ cứng vững và lực đẩy cầu trong từng pha vung vợt quyết định. Lối chơi công thủ linh hoạt, rất thích hợp cho lông thủ phong trào cần cây vợt đầm tay, thủ cầu chắc và smash có lực. Độ bền cơ học trứ danh của dòng Nano 900 với mức chịu căng lên tới 35 lbs đem lại sự an tâm tuyệt đối suốt quá trình tập luyện.'),
(74, 3, N'Li-Ning Tectonic 6', N'Ứng dụng công nghệ sợi carbon Tectonic đàn hồi cao giúp tích lũy và giải phóng năng lượng uốn cực nhanh trong các pha va chạm cầu. Lối chơi kiểm soát trận đấu toàn diện, kiến tạo những cú gài lưới tinh xảo và phản tạt đôi công chớp nhoáng áp đảo đối phương. Khung vợt chống xoắn vặn tối ưu giữ cho đường cầu luôn đi đúng quỹ đạo dự kiến, tạo cảm giác cầu cực êm và ổn định.', 3890000, 52, N'Li-Ning', N'Thiên thủ', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Ứng dụng công nghệ sợi carbon Tectonic đàn hồi cao giúp tích lũy và giải phóng năng lượng uốn cực nhanh trong các pha va chạm cầu. Lối chơi kiểm soát trận đấu toàn diện, kiến tạo những cú gài lưới tinh xảo và phản tạt đôi công chớp nhoáng áp đảo đối phương. Khung vợt chống xoắn vặn tối ưu giữ cho đường cầu luôn đi đúng quỹ đạo dự kiến, tạo cảm giác cầu cực êm và ổn định.'),
(75, 5, N'Apacs Dual Power', N'Thiết kế khung vợt kép Dual Frame độc đáo tối ưu hóa khí động học cho cả pha tấn công đập cầu và phòng thủ phản tạt. Thân vợt cứng cáp hỗ trợ người chơi có lực tay tốt phát huy tối đa các cú smash uy lực và điều cầu có độ chính xác cao. Vật liệu Graphite cao cấp chịu mức căng cước lên tới 35 lbs, khẳng định độ bền bỉ vượt trội của thương hiệu Apacs.', 1500000, 25, N'Apacs', N'Thiên công', N'Cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thiết kế khung vợt kép Dual Frame độc đáo tối ưu hóa khí động học cho cả pha tấn công đập cầu và phòng thủ phản tạt. Thân vợt cứng cáp hỗ trợ người chơi có lực tay tốt phát huy tối đa các cú smash uy lực và điều cầu có độ chính xác cao. Vật liệu Graphite cao cấp chịu mức căng cước lên tới 35 lbs, khẳng định độ bền bỉ vượt trội của thương hiệu Apacs.'),
(76, 5, N'Apacs Honor Pro', N'Khung vợt gia cường Armor High Speed kết hợp sợi Carbon Toray 40T cao cấp mang lại tốc độ vung vợt thanh thoát và lực đẩy mạnh mẽ. Chuyên biệt cho lối đánh tấn công dồn dập, bộc phát uy lực đập cầu smash búa bổ khiến đối thủ không kịp trở tay. Trục vợt siêu mỏng 6.4mm triệt tiêu lực cản không khí, đem lại cảm giác chạm cầu đầm tay và tiếng nổ cầu giòn tan đanh vang.', 4480000, 36, N'Apacs', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt gia cường Armor High Speed kết hợp sợi Carbon Toray 40T cao cấp mang lại tốc độ vung vợt thanh thoát và lực đẩy mạnh mẽ. Chuyên biệt cho lối đánh tấn công dồn dập, bộc phát uy lực đập cầu smash búa bổ khiến đối thủ không kịp trở tay. Trục vợt siêu mỏng 6.4mm triệt tiêu lực cản không khí, đem lại cảm giác chạm cầu đầm tay và tiếng nổ cầu giòn tan đanh vang.'),
(77, 3, N'Li-Ning 3D Calibar 900', N'Cấu trúc khung vát hình học 3D Calibar giảm thiểu sức cản gió tối đa, giúp gia tăng gia tốc vung vợt trong các pha tấn công. Đầu vợt đầm nặng kiến tạo nên những cú smash dốc thẳng đầy uy lực, dồn ép đối thủ vào chân tường với thế trận áp đảo. Công nghệ sợi carbon quân sự TB Nano tăng cường độ bền cơ học, đảm bảo mặt vợt luôn vững chãi ở cường độ thi đấu đỉnh cao.', 1650000, 87, N'Li-Ning', N'Thiên công', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Cấu trúc khung vát hình học 3D Calibar giảm thiểu sức cản gió tối đa, giúp gia tăng gia tốc vung vợt trong các pha tấn công. Đầu vợt đầm nặng kiến tạo nên những cú smash dốc thẳng đầy uy lực, dồn ép đối thủ vào chân tường với thế trận áp đảo. Công nghệ sợi carbon quân sự TB Nano tăng cường độ bền cơ học, đảm bảo mặt vợt luôn vững chãi ở cường độ thi đấu đỉnh cao.'),
(78, 2, N'Victor Light Fighter 7400', N'Dòng vợt siêu nhẹ trứ danh Light Fighter với trọng lượng chỉ khoảng 76g kết hợp cấu trúc khung Aero-Sword xé gió mượt mà. Cực kỳ linh hoạt trong các pha bắt lưới tốc độ cao, ve cầu thoát hiểm và phản tạt cự ly ngắn không tốn sức lực. Vật liệu than chì cao cấp hấp thụ triệt để xung chấn, đem lại cảm giác chạm cầu thanh thoát và bảo vệ cổ tay người chơi an toàn.', 1800000, 10, N'Victor', N'Thiên thủ', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Dòng vợt siêu nhẹ trứ danh Light Fighter với trọng lượng chỉ khoảng 76g kết hợp cấu trúc khung Aero-Sword xé gió mượt mà. Cực kỳ linh hoạt trong các pha bắt lưới tốc độ cao, ve cầu thoát hiểm và phản tạt cự ly ngắn không tốn sức lực. Vật liệu than chì cao cấp hấp thụ triệt để xung chấn, đem lại cảm giác chạm cầu thanh thoát và bảo vệ cổ tay người chơi an toàn.'),
(79, 5, N'Apacs Slayer 88', N'Khung vợt Slim Box kết hợp vật liệu High Modulus Carbon tăng cường độ ổn định cấu trúc và độ chính xác trong từng đường cầu. Lối chơi công thủ toàn diện với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. Mức căng cước thi đấu an toàn lên đến 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, thỏa mãn niềm đam mê của mọi lông thủ.', 1150000, 78, N'Apacs', N'Thiên công', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt Slim Box kết hợp vật liệu High Modulus Carbon tăng cường độ ổn định cấu trúc và độ chính xác trong từng đường cầu. Lối chơi công thủ toàn diện với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. Mức căng cước thi đấu an toàn lên đến 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, thỏa mãn niềm đam mê của mọi lông thủ.'),
(80, 4, N'Mizuno Altius 05 Pace', N'Khung vợt Beyond Force System phân bổ trọng lượng đối trọng linh hoạt giúp lông thủ dễ dàng làm chủ tốc độ trận đấu. Hỗ trợ tối ưu cho các pha điều cầu gài góc khó, phông cầu cuối sân thanh thoát và phòng thủ phản tạt tì đè chuẩn xác. Chất liệu than chì Nhật Bản cao cấp triệt tiêu rung động tức thì, đem lại cảm giác tiếp xúc cầu êm ái và đầm chắc.', 1630000, 43, N'Mizuno', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt Beyond Force System phân bổ trọng lượng đối trọng linh hoạt giúp lông thủ dễ dàng làm chủ tốc độ trận đấu. Hỗ trợ tối ưu cho các pha điều cầu gài góc khó, phông cầu cuối sân thanh thoát và phòng thủ phản tạt tì đè chuẩn xác. Chất liệu than chì Nhật Bản cao cấp triệt tiêu rung động tức thì, đem lại cảm giác tiếp xúc cầu êm ái và đầm chắc.'),
(81, 2, N'Victor Thruster Ryuga II', N'Phiên bản nâng cấp tối thượng tích hợp trục WES 2.0 đàn hồi cao và cán cầm Free Core tổng hợp nhân tạo hấp thụ sốc tối đa. Đầu vợt nặng đầm bộc phát những quả smash sấm sét có độ cắm sát vạch sân, biến mọi pha tấn công thành điểm số trực tiếp. Vật liệu Pyrofil siêu bền gia cố độ cứng vững cho khung, đem lại cảm giác chạm cầu chắc nịch và tiếng nổ cầu đanh thép vang dội.', 3400000, 34, N'Victor', N'Thiên thủ', N'Cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Phiên bản nâng cấp tối thượng tích hợp trục WES 2.0 đàn hồi cao và cán cầm Free Core tổng hợp nhân tạo hấp thụ sốc tối đa. Đầu vợt nặng đầm bộc phát những quả smash sấm sét có độ cắm sát vạch sân, biến mọi pha tấn công thành điểm số trực tiếp. Vật liệu Pyrofil siêu bền gia cố độ cứng vững cho khung, đem lại cảm giác chạm cầu chắc nịch và tiếng nổ cầu đanh thép vang dội.'),
(82, 3, N'Li-Ning Axforce 90 Dragon', N'Biểu tượng rồng thiêng với thiết kế đầu vợt đầm chắc kết hợp đũa vợt 6.2mm UHB Shaft dồn toàn bộ năng lượng vào quả đập cầu. Lối đánh tấn công vũ bão áp đảo hoàn toàn đối phương, đặc biệt phát huy uy lực tối đa trong những pha đập cầu ghi điểm quyết định. Sợi carbon M50 gia cố khả năng chịu lực va đập, bảo đảm độ bền vượt thời gian và đem lại cảm giác vung vợt chắc nịch.', 4060000, 28, N'Li-Ning', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Biểu tượng rồng thiêng với thiết kế đầu vợt đầm chắc kết hợp đũa vợt 6.2mm UHB Shaft dồn toàn bộ năng lượng vào quả đập cầu. Lối đánh tấn công vũ bão áp đảo hoàn toàn đối phương, đặc biệt phát huy uy lực tối đa trong những pha đập cầu ghi điểm quyết định. Sợi carbon M50 gia cố khả năng chịu lực va đập, bảo đảm độ bền vượt thời gian và đem lại cảm giác vung vợt chắc nịch.'),
(83, 3, N'Li-Ning Aeronaut 9000I', N'Phiên bản Instinct siêu nhẹ với công nghệ rãnh gió khí động học Aeronaut giúp gia tăng tốc độ vung vợt lên mức chớp nhoáng. Vũ khí tối thượng cho các tay vợt ưa chuộng lối đánh đánh chặn trên lưới, tì đè phản tạt và bọc lót khu vực giữa sân linh hoạt. Hệ thống hấp thụ chấn động Wing Stabilizer giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.', 3290000, 12, N'Li-Ning', N'Cân bằng', N'Siêu cứng', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Phiên bản Instinct siêu nhẹ với công nghệ rãnh gió khí động học Aeronaut giúp gia tăng tốc độ vung vợt lên mức chớp nhoáng. Vũ khí tối thượng cho các tay vợt ưa chuộng lối đánh đánh chặn trên lưới, tì đè phản tạt và bọc lót khu vực giữa sân linh hoạt. Hệ thống hấp thụ chấn động Wing Stabilizer giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.'),
(84, 2, N'Victor Auraspeed 98K', N'Khung vợt khí động học Sword Frame kết hợp vật liệu Pyrofil gia tăng gia tốc vung vợt và tốc độ phản xạ trong các pha cầu nhanh. Chuyên trị các pha bắt lưới tốc độ cao, tì đè phản tạt và gài cầu lưới tinh tế đẩy đối phương vào thế bị động phòng thủ. Trục vợt chống rung Anti-Torsion System giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.', 4820000, 28, N'Victor', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Khung vợt khí động học Sword Frame kết hợp vật liệu Pyrofil gia tăng gia tốc vung vợt và tốc độ phản xạ trong các pha cầu nhanh. Chuyên trị các pha bắt lưới tốc độ cao, tì đè phản tạt và gài cầu lưới tinh tế đẩy đối phương vào thế bị động phòng thủ. Trục vợt chống rung Anti-Torsion System giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.'),
(85, 4, N'Mizuno Speedflex 7.1', N'Khung vợt Aero Hexagram hình lục giác vát mỏng giảm ma sát không khí tối đa, gia tăng tốc độ ra vợt trong tích tắc. Cây vợt cân bằng công thủ toàn diện cực kỳ dễ thuần, hỗ trợ lối chơi linh hoạt cho cả người mới chơi lẫn lông thủ lâu năm. Vật liệu Nano PEF giảm chấn tối ưu, đem lại trải nghiệm cầm vợt đầm chắc và bảo vệ an toàn cho khớp cổ tay.', 2390000, 87, N'Mizuno', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt Aero Hexagram hình lục giác vát mỏng giảm ma sát không khí tối đa, gia tăng tốc độ ra vợt trong tích tắc. Cây vợt cân bằng công thủ toàn diện cực kỳ dễ thuần, hỗ trợ lối chơi linh hoạt cho cả người mới chơi lẫn lông thủ lâu năm. Vật liệu Nano PEF giảm chấn tối ưu, đem lại trải nghiệm cầm vợt đầm chắc và bảo vệ an toàn cho khớp cổ tay.'),
(86, 4, N'Mizuno JPX Limited Edition', N'Phiên bản giới hạn đỉnh cao với khung vợt vát 3D Power Matrix kết hợp vật liệu than chì cao cấp đến từ Nhật Bản. Lối đánh tấn công mạnh mẽ với những cú phông cầu cuối sân thanh thoát và đập cầu smash búa bổ có độ cắm sát vạch sân. Khả năng triệt tiêu rung chấn hoàn hảo giúp mặt vợt không bị vặn xoắn, giữ cho mọi đường cầu luôn đạt độ chính xác cao nhất.', 1370000, 69, N'Mizuno', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Phiên bản giới hạn đỉnh cao với khung vợt vát 3D Power Matrix kết hợp vật liệu than chì cao cấp đến từ Nhật Bản. Lối đánh tấn công mạnh mẽ với những cú phông cầu cuối sân thanh thoát và đập cầu smash búa bổ có độ cắm sát vạch sân. Khả năng triệt tiêu rung chấn hoàn hảo giúp mặt vợt không bị vặn xoắn, giữ cho mọi đường cầu luôn đạt độ chính xác cao nhất.'),
(87, 5, N'Apacs Force 80 II', N'Khung vợt gia cường Armor High Speed Frame cho phép thực hiện những cú vung vợt nhanh với độ ổn định khung cực cao. Thân vợt dẻo dai trợ lực tối ưu cho các pha phông cầu cuối sân nhẹ nhàng không tốn sức và phòng ngự phản tạt thoát cầu. Chịu được mức căng cước thi đấu lên đến 35 lbs, đem lại độ bền bỉ cơ học vô song cùng tiếng nổ cầu đanh giòn sảng khoái.', 4860000, 98, N'Apacs', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt gia cường Armor High Speed Frame cho phép thực hiện những cú vung vợt nhanh với độ ổn định khung cực cao. Thân vợt dẻo dai trợ lực tối ưu cho các pha phông cầu cuối sân nhẹ nhàng không tốn sức và phòng ngự phản tạt thoát cầu. Chịu được mức căng cước thi đấu lên đến 35 lbs, đem lại độ bền bỉ cơ học vô song cùng tiếng nổ cầu đanh giòn sảng khoái.'),
(88, 2, N'Victor JetSpeed S 08', N'Cấu trúc khung Aero-Sword giảm thiểu lực cản gió tối đa kết hợp công nghệ Nano Fortify tăng độ đàn hồi thân vợt vượt bậc. Lối chơi đôi công tốc độ cao, hỗ trợ đắc lực cho những pha bắt lưới nhanh như chớp và phản tạt sắc bén đẩy đối phương vào thế bị động. Khả năng hấp thụ xung lực tuyệt hảo giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi tay.', 2720000, 66, N'Victor', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Cấu trúc khung Aero-Sword giảm thiểu lực cản gió tối đa kết hợp công nghệ Nano Fortify tăng độ đàn hồi thân vợt vượt bậc. Lối chơi đôi công tốc độ cao, hỗ trợ đắc lực cho những pha bắt lưới nhanh như chớp và phản tạt sắc bén đẩy đối phương vào thế bị động. Khả năng hấp thụ xung lực tuyệt hảo giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi tay.'),
(89, 3, N'Li-Ning Axforce 90 Max', N'Đỉnh cao dòng Axforce với sự kết hợp hoàn hảo giữa vật liệu Superb Carbon M50 và đũa vợt siêu mỏng 6.2mm truyền lực nguyên bản. Sức công phá bùng nổ trên sân cầu, biến mỗi cú smash thành một quả đạn pháo cắm thẳng xuống mặt sân đối phương. Hệ thống hấp thụ sốc HDF Shock Absorption System loại bỏ hoàn toàn dư chấn, tạo cảm giác tiếp xúc cầu cực đầm và âm thanh nổ rền vang.', 3140000, 22, N'Li-Ning', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Đỉnh cao dòng Axforce với sự kết hợp hoàn hảo giữa vật liệu Superb Carbon M50 và đũa vợt siêu mỏng 6.2mm truyền lực nguyên bản. Sức công phá bùng nổ trên sân cầu, biến mỗi cú smash thành một quả đạn pháo cắm thẳng xuống mặt sân đối phương. Hệ thống hấp thụ sốc HDF Shock Absorption System loại bỏ hoàn toàn dư chấn, tạo cảm giác tiếp xúc cầu cực đầm và âm thanh nổ rền vang.'),
(90, 2, N'Victor Jetspeed S10', N'Huyền thoại phản tạt tốc độ với đũa vợt siêu cứng và khung Aero-Sword vát mỏng tạo nên tốc độ ra vợt nhanh như một tia chớp. Được mệnh danh là hung thần tì đè trên lưới với những pha bắt cầu chớp nhoáng và đập cầu gập cổ tay hiểm hóc đến nghẹt thở. Công nghệ Pyrofil và Nano Fortify gia cố độ bền cấu trúc, đem lại cảm giác chạm cầu đanh giòn và tiếng nổ cầu vang dội sân đấu.', 2290000, 63, N'Victor', N'Thiên công', N'Siêu cứng', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Huyền thoại phản tạt tốc độ với đũa vợt siêu cứng và khung Aero-Sword vát mỏng tạo nên tốc độ ra vợt nhanh như một tia chớp. Được mệnh danh là hung thần tì đè trên lưới với những pha bắt cầu chớp nhoáng và đập cầu gập cổ tay hiểm hóc đến nghẹt thở. Công nghệ Pyrofil và Nano Fortify gia cố độ bền cấu trúc, đem lại cảm giác chạm cầu đanh giòn và tiếng nổ cầu vang dội sân đấu.'),
(91, 4, N'Mizuno Carbo Pro 825', N'Khung vợt cân bằng công thủ toàn diện đúc từ sợi than chì Carbon Graphite cao cấp với độ bền cơ học ấn tượng. Hỗ trợ người chơi thực hiện các pha phản tạt sắc bén, gài cầu lưới khéo léo và smash nhồi liên tục giữ vững thế trận chủ động. Khả năng hấp thụ xung lực tuyệt hảo giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi cổ tay.', 4110000, 67, N'Mizuno', N'Cân bằng', N'Cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt cân bằng công thủ toàn diện đúc từ sợi than chì Carbon Graphite cao cấp với độ bền cơ học ấn tượng. Hỗ trợ người chơi thực hiện các pha phản tạt sắc bén, gài cầu lưới khéo léo và smash nhồi liên tục giữ vững thế trận chủ động. Khả năng hấp thụ xung lực tuyệt hảo giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi cổ tay.'),
(92, 3, N'Li-Ning Bladex 900 Moon', N'Phiên bản Moon ánh trăng với trọng tâm cân bằng hơn kết hợp sợi carbon Accele Tech tối ưu hóa khả năng kiểm soát và phản xạ. Cực kỳ phù hợp cho người chơi chuyên nghiệp yêu thích lối đánh tì đè phản tạt, bắt lưới thần tốc và phản công chớp nhoáng. Đũa vợt siêu mỏng 6.6mm đàn hồi cao giúp hoàn trả năng lượng nhanh chóng, tạo cảm giác cầu thanh thoát và tiếng nổ đanh tai.', 1440000, 36, N'Li-Ning', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Phiên bản Moon ánh trăng với trọng tâm cân bằng hơn kết hợp sợi carbon Accele Tech tối ưu hóa khả năng kiểm soát và phản xạ. Cực kỳ phù hợp cho người chơi chuyên nghiệp yêu thích lối đánh tì đè phản tạt, bắt lưới thần tốc và phản công chớp nhoáng. Đũa vợt siêu mỏng 6.6mm đàn hồi cao giúp hoàn trả năng lượng nhanh chóng, tạo cảm giác cầu thanh thoát và tiếng nổ đanh tai.'),
(93, 2, N'Victor Auraspeed Metallic', N'Ứng dụng lớp phủ hợp kim Metallic Carbon trên khung vợt mang lại độ cứng vững siêu việt và khả năng truyền lực không thất thoát. Cực kỳ thích hợp cho các trận đấu đôi căng thẳng đòi hỏi sự cơ động trong phòng thủ tì đè và phản công nhanh chớp nhoáng. Trục vợt WES 2.0 đàn hồi cao kết hợp cán Free Core giúp cảm giác chạm cầu đầm chắc và âm thanh tiếng nổ cầu đanh thép vang dội.', 3950000, 26, N'Victor', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Ứng dụng lớp phủ hợp kim Metallic Carbon trên khung vợt mang lại độ cứng vững siêu việt và khả năng truyền lực không thất thoát. Cực kỳ thích hợp cho các trận đấu đôi căng thẳng đòi hỏi sự cơ động trong phòng thủ tì đè và phản công nhanh chớp nhoáng. Trục vợt WES 2.0 đàn hồi cao kết hợp cán Free Core giúp cảm giác chạm cầu đầm chắc và âm thanh tiếng nổ cầu đanh thép vang dội.'),
(94, 4, N'Mizuno Altius 01 Feel', N'Cấu trúc khung Beyond Force System phân bổ trọng lượng đối trọng thông minh giúp tối đa hóa cảm giác tiếp xúc cầu chân thật. Đem lại những đường cầu gài lưới điêu luyện, phòng thủ phản tạt thoát hiểm hoàn hảo và đập cầu có độ hiểm hóc cao. Vật liệu than chì cao cấp Nhật Bản triệt tiêu xung chấn tức thì, đem lại cảm giác chạm cầu đanh giòn và độ chính xác tuyệt đối.', 1340000, 75, N'Mizuno', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'4U (80-84g)', 'Active', N'Cấu trúc khung Beyond Force System phân bổ trọng lượng đối trọng thông minh giúp tối đa hóa cảm giác tiếp xúc cầu chân thật. Đem lại những đường cầu gài lưới điêu luyện, phòng thủ phản tạt thoát hiểm hoàn hảo và đập cầu có độ hiểm hóc cao. Vật liệu than chì cao cấp Nhật Bản triệt tiêu xung chấn tức thì, đem lại cảm giác chạm cầu đanh giòn và độ chính xác tuyệt đối.'),
(95, 5, N'Apacs Stardom Pro', N'Khung vợt Slim Aero Box kết hợp công nghệ sợi than chì Toray cao cấp tăng cường gia tốc vung vợt và độ ổn định mặt vợt. Lối chơi công thủ toàn diện với khả năng điều cầu chính xác, trợ lực phông cầu cuối sân thanh thoát và thủ cầu ổn định. Mức căng cước thi đấu an toàn lên đến 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, thỏa mãn niềm đam mê của mọi lông thủ.', 3380000, 53, N'Apacs', N'Cân bằng', N'Trung bình', N'Carbon Fiber', N'5U (75-79g)', 'Active', N'Khung vợt Slim Aero Box kết hợp công nghệ sợi than chì Toray cao cấp tăng cường gia tốc vung vợt và độ ổn định mặt vợt. Lối chơi công thủ toàn diện với khả năng điều cầu chính xác, trợ lực phông cầu cuối sân thanh thoát và thủ cầu ổn định. Mức căng cước thi đấu an toàn lên đến 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, thỏa mãn niềm đam mê của mọi lông thủ.'),
(96, 5, N'Apacs Sensuous 10', N'Thiết kế khung Isometric tăng cường diện tích điểm ngọt tối đa kết hợp đũa vợt dẻo trợ lực êm ái cho người có lực tay vừa phải. Hỗ trợ xoay chuyển linh hoạt giữa các pha bỏ nhỏ tinh tế và phòng thủ phản tạt thoát cầu nhẹ nhàng không tốn sức. Khung carbon dẻo dai chống rung chấn hiệu quả, mang lại độ bền cơ học ấn tượng cùng trải nghiệm cầm nắm thoải mái suốt thời gian thi đấu.', 3600000, 26, N'Apacs', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thiết kế khung Isometric tăng cường diện tích điểm ngọt tối đa kết hợp đũa vợt dẻo trợ lực êm ái cho người có lực tay vừa phải. Hỗ trợ xoay chuyển linh hoạt giữa các pha bỏ nhỏ tinh tế và phòng thủ phản tạt thoát cầu nhẹ nhàng không tốn sức. Khung carbon dẻo dai chống rung chấn hiệu quả, mang lại độ bền cơ học ấn tượng cùng trải nghiệm cầm nắm thoải mái suốt thời gian thi đấu.'),
(97, 1, N'Yonex Astrox 88S Pro', N'Thiết kế chuyên biệt cho vị trí cầu trước trong đánh đôi với công nghệ Rotational Generator System và đũa vợt dài hơn 5mm linh hoạt. Làm chủ hoàn toàn khu vực trên lưới với những pha bắt cầu chớp nhoáng, tì đè phản tạt sắc bén và gài cầu bỏ nhỏ tinh tế. Vật liệu Namd và Volume Cut Resin gia tăng thời gian giữ cầu trên mặt vợt, mang lại độ chuẩn xác tới từng milimet và tiếng nổ cầu đanh giòn.', 3130000, 84, N'Yonex', N'Cân bằng', N'Siêu cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thiết kế chuyên biệt cho vị trí cầu trước trong đánh đôi với công nghệ Rotational Generator System và đũa vợt dài hơn 5mm linh hoạt. Làm chủ hoàn toàn khu vực trên lưới với những pha bắt cầu chớp nhoáng, tì đè phản tạt sắc bén và gài cầu bỏ nhỏ tinh tế. Vật liệu Namd và Volume Cut Resin gia tăng thời gian giữ cầu trên mặt vợt, mang lại độ chuẩn xác tới từng milimet và tiếng nổ cầu đanh giòn.'),
(98, 3, N'Li-Ning Turbo Charging 70', N'Thiết kế khung rãnh thoát khí Turbo Charging hình thang giúp giảm thiểu sức cản không khí, tăng cường tốc độ vung vợt trong cự ly hẹp. Khả năng xoay chuyển nhịp nhàng giữa tấn công và phòng thủ, bộc phát tốc độ phản tạt nhanh như cắt tại khu vực giữa sân. Hệ thống vật liệu Carbon sinh học dẻo dai giúp tăng độ bền cơ học và giữ vững độ ổn định sau hàng ngàn giờ thi đấu liên tục.', 2080000, 29, N'Li-Ning', N'Thiên thủ', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Thiết kế khung rãnh thoát khí Turbo Charging hình thang giúp giảm thiểu sức cản không khí, tăng cường tốc độ vung vợt trong cự ly hẹp. Khả năng xoay chuyển nhịp nhàng giữa tấn công và phòng thủ, bộc phát tốc độ phản tạt nhanh như cắt tại khu vực giữa sân. Hệ thống vật liệu Carbon sinh học dẻo dai giúp tăng độ bền cơ học và giữ vững độ ổn định sau hàng ngàn giờ thi đấu liên tục.'),
(99, 4, N'Mizuno Prototype X', N'Khung vợt khí động học Aero Hexagram độc đáo với các cạnh vát kim cương giảm ma sát gió, tạo tốc độ vung vợt sắc bén. Lối đánh thiên công chớp nhoáng giúp người chơi dễ dàng thực hiện những cú gõ cầu và smash nhanh bất ngờ đẩy đối thủ vào thế bị động. Vật liệu Nano PEF siêu nhẹ hấp thụ chấn động tối ưu, đảm bảo độ đầm tay tuyệt vời và tiếng nổ cầu đanh thép vang dội.', 2560000, 33, N'Mizuno', N'Thiên công', N'Dẻo', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Khung vợt khí động học Aero Hexagram độc đáo với các cạnh vát kim cương giảm ma sát gió, tạo tốc độ vung vợt sắc bén. Lối đánh thiên công chớp nhoáng giúp người chơi dễ dàng thực hiện những cú gõ cầu và smash nhanh bất ngờ đẩy đối thủ vào thế bị động. Vật liệu Nano PEF siêu nhẹ hấp thụ chấn động tối ưu, đảm bảo độ đầm tay tuyệt vời và tiếng nổ cầu đanh thép vang dội.'),
(100, 1, N'Yonex Astrox Nextage', N'Tích hợp vật liệu lưới giảm chấn VDM (Vibration Dampening Mesh) tại khung vợt giúp triệt tiêu triệt để rung chấn và bảo vệ khớp tay người chơi. Lối chơi công thủ toàn diện êm ái với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. Khung Isometric mở rộng vùng điểm ngọt kết hợp hệ thống đối trọng Rotational Generator System tạo nên trải nghiệm thi đấu đẳng cấp thế hệ mới.', 3540000, 21, N'Yonex', N'Thiên thủ', N'Siêu cứng', N'Carbon Fiber', N'3U (85-89g)', 'Active', N'Tích hợp vật liệu lưới giảm chấn VDM (Vibration Dampening Mesh) tại khung vợt giúp triệt tiêu triệt để rung chấn và bảo vệ khớp tay người chơi. Lối chơi công thủ toàn diện êm ái với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. Khung Isometric mở rộng vùng điểm ngọt kết hợp hệ thống đối trọng Rotational Generator System tạo nên trải nghiệm thi đấu đẳng cấp thế hệ mới.');
SET IDENTITY_INSERT SAN_PHAM OFF;
GO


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
