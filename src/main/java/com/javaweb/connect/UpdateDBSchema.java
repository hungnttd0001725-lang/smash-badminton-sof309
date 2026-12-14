package com.javaweb.connect;

import java.util.logging.Level;

import java.util.logging.Logger;



import java.sql.Connection;

import java.sql.Statement;



public class UpdateDBSchema {

    private static final Logger LOGGER = Logger.getLogger(UpdateDBSchema.class.getName());



    public static void main(String[] args) {

        try (Connection conn = DBConnection.getConnection();

             Statement stmt = conn.createStatement()) {

            

            // Check if column exists before adding it

            try {

                stmt.execute("ALTER TABLE DON_HANG ADD PhuongThucThanhToan NVARCHAR(50) DEFAULT 'COD'");

                LOGGER.info("Added PhuongThucThanhToan column.");

            } catch (Exception e) {

                LOGGER.fine("PhuongThucThanhToan might already exist: " + e.getMessage());

            }



            try {

                stmt.execute("ALTER TABLE DON_HANG ADD TrangThaiThanhToan NVARCHAR(50) DEFAULT N'Chưa thanh toán'");

                LOGGER.info("Added TrangThaiThanhToan column.");

            } catch (Exception e) {

                LOGGER.fine("TrangThaiThanhToan might already exist: " + e.getMessage());

            }



            try {

                stmt.execute("ALTER TABLE NGUOI_DUNG ADD CCCD VARCHAR(20)");

                LOGGER.info("Added CCCD column to NGUOI_DUNG.");

            } catch (Exception e) {

                LOGGER.fine("CCCD might already exist: " + e.getMessage());

            }



            try {

                stmt.execute("ALTER TABLE NGUOI_DUNG ADD MaSoThue VARCHAR(30)");

                LOGGER.info("Added MaSoThue column to NGUOI_DUNG.");

            } catch (Exception e) {

                LOGGER.fine("MaSoThue might already exist: " + e.getMessage());

            }



            try {

                stmt.execute("IF NOT EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('NGUOI_DUNG') AND name = 'NgaySinh') ALTER TABLE NGUOI_DUNG ADD NgaySinh DATE NULL");

            } catch (Exception ignored) {}



            try {

                stmt.execute("IF OBJECT_ID('HOA_DON', 'U') IS NULL " +

                        "CREATE TABLE HOA_DON (" +

                        "MaHoaDon INT IDENTITY(1,1) PRIMARY KEY, " +

                        "MaDonHang INT NOT NULL UNIQUE, " +

                        "SoHoaDon VARCHAR(50) NOT NULL UNIQUE, " +

                        "MauSo VARCHAR(20) NOT NULL DEFAULT '01GTKT0/001', " +

                        "KyHieu VARCHAR(20) NOT NULL DEFAULT 'SM/26E', " +

                        "MaTraCuu VARCHAR(50) NOT NULL UNIQUE, " +

                        "MaNguoiDung INT NOT NULL, " +

                        "TenNguoiBan NVARCHAR(200) NOT NULL, " +

                        "MaSoThueNguoiBan VARCHAR(50) NOT NULL, " +

                        "DiaChiNguoiBan NVARCHAR(255) NOT NULL, " +

                        "SoDienThoaiNguoiBan VARCHAR(20) NOT NULL, " +

                        "EmailNguoiBan VARCHAR(100) NOT NULL, " +

                        "TenKhachHang NVARCHAR(100) NOT NULL, " +

                        "MaKhachHang VARCHAR(20) NOT NULL, " +

                        "SoDienThoaiKhachHang VARCHAR(20) NOT NULL, " +

                        "EmailKhachHang VARCHAR(100), " +

                        "DiaChiKhachHang NVARCHAR(255), " +

                        "MaSoThueKhachHang VARCHAR(50), " +

                        "CCCD VARCHAR(20), " +

                        "PhuongThucThanhToan NVARCHAR(50) NOT NULL, " +

                        "TongTienHang DECIMAL(18,2) NOT NULL, " +

                        "TienGiam DECIMAL(18,2) NOT NULL DEFAULT 0, " +

                        "PhiVanChuyen DECIMAL(18,2) NOT NULL DEFAULT 0, " +

                        "TongThanhToan DECIMAL(18,2) NOT NULL, " +

                        "TrangThai NVARCHAR(50) DEFAULT N'Đã phát hành', " +

                        "NgayLap DATETIME DEFAULT GETDATE(), " +

                        "FOREIGN KEY (MaDonHang) REFERENCES DON_HANG(MaDonHang), " +

                        "FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung))");

                LOGGER.info("Verified HOA_DON table.");

            } catch (Exception e) {

                LOGGER.fine("HOA_DON setup: " + e.getMessage());

            }



            try {

                stmt.execute("IF OBJECT_ID('HOA_DON_CHI_TIET', 'U') IS NULL " +

                        "CREATE TABLE HOA_DON_CHI_TIET (" +

                        "MaHoaDonChiTiet INT IDENTITY(1,1) PRIMARY KEY, " +

                        "MaHoaDon INT NOT NULL, " +

                        "MaSanPham INT NOT NULL, " +

                        "TenSanPhamSnapshot NVARCHAR(200) NOT NULL, " +

                        "MaSanPhamSnapshot VARCHAR(50), " +

                        "SoLuong INT NOT NULL CHECK(SoLuong > 0), " +

                        "DonGia DECIMAL(18,2) NOT NULL CHECK(DonGia >= 0), " +

                        "ThanhTien DECIMAL(18,2) NOT NULL CHECK(ThanhTien >= 0), " +

                        "FOREIGN KEY (MaHoaDon) REFERENCES HOA_DON(MaHoaDon) ON DELETE CASCADE, " +

                        "FOREIGN KEY (MaSanPham) REFERENCES SAN_PHAM(MaSanPham))");

                LOGGER.info("Verified HOA_DON_CHI_TIET table.");

            } catch (Exception e) {

                LOGGER.fine("HOA_DON_CHI_TIET setup: " + e.getMessage());

            }



            try {

                // Xóa bỏ mã giả 0401234567 nếu đã từng gán tạm trước đây

                stmt.execute("UPDATE NGUOI_DUNG SET MaSoThue = NULL WHERE MaSoThue = '0401234567'");

                stmt.execute("UPDATE HOA_DON SET MaSoThueKhachHang = NULL WHERE MaSoThueKhachHang = '0401234567'");

                

                // Cơ chế động 100%: Đồng bộ MST chính xác từ tài khoản người dùng sang hóa đơn tương ứng (10 user thì có 10 MST riêng biệt)

                stmt.execute("UPDATE hd SET hd.MaSoThueKhachHang = u.MaSoThue " +

                             "FROM HOA_DON hd INNER JOIN NGUOI_DUNG u ON hd.MaNguoiDung = u.MaNguoiDung " +

                             "WHERE (hd.MaSoThueKhachHang IS NULL OR LTRIM(RTRIM(hd.MaSoThueKhachHang)) = '') " +

                             "AND u.MaSoThue IS NOT NULL AND LTRIM(RTRIM(u.MaSoThue)) <> ''");

                // Tự động liên kết ảnh đại diện nếu tệp ảnh đã tồn tại trên đĩa

                // Dọn dẹp tài khoản thừa, chỉ giữ đúng 2 tài khoản: ID 1 (Admin) và ID 2 (Nguyễn Tiến Đạt)

                try {

                    stmt.execute("DELETE FROM NGUOI_DUNG_PROFILE WHERE MaNguoiDung NOT IN (1, 2)");

                    stmt.execute("DELETE FROM YEU_THICH WHERE MaNguoiDung NOT IN (1, 2)");

                    stmt.execute("DELETE FROM DANH_GIA_SAN_PHAM WHERE MaNguoiDung NOT IN (1, 2)");

                    stmt.execute("DELETE FROM CHI_TIET_GIO_HANG WHERE MaGioHang IN (SELECT MaGioHang FROM GIO_HANG WHERE MaNguoiDung NOT IN (1, 2))");

                    stmt.execute("DELETE FROM GIO_HANG WHERE MaNguoiDung NOT IN (1, 2)");

                    stmt.execute("DELETE FROM HOA_DON_CHI_TIET WHERE MaHoaDon IN (SELECT MaHoaDon FROM HOA_DON WHERE MaNguoiDung NOT IN (1, 2))");

                    stmt.execute("DELETE FROM HOA_DON WHERE MaNguoiDung NOT IN (1, 2)");

                    stmt.execute("DELETE FROM CHI_TIET_DON_HANG WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2))");

                    stmt.execute("DELETE FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2)");

                    stmt.execute("DELETE FROM NGUOI_DUNG WHERE MaNguoiDung NOT IN (1, 2)");

                } catch (Exception exDel) {

                    LOGGER.fine("Cleanup extra users: " + exDel.getMessage());

                }



                // Tự động liên kết ảnh đại diện nếu tệp ảnh đã tồn tại trên đĩa

                stmt.execute("UPDATE NGUOI_DUNG SET HinhAnh = 'assets/img/profile/2_datnguyen632009.jpg' WHERE (MaNguoiDung = 2 OR Email = 'datnguyen632009@gmail.com') AND (HinhAnh IS NULL OR LTRIM(RTRIM(HinhAnh)) = '' OR HinhAnh LIKE '%5_datnguyen%')");

                stmt.execute("IF EXISTS (SELECT 1 FROM NGUOI_DUNG_PROFILE WHERE MaNguoiDung = 2) " +

                             "UPDATE NGUOI_DUNG_PROFILE SET HinhAnhDaiDien = 'assets/img/profile/2_datnguyen632009.jpg' WHERE MaNguoiDung = 2 AND (HinhAnhDaiDien IS NULL OR LTRIM(RTRIM(HinhAnhDaiDien)) = '' OR HinhAnhDaiDien LIKE '%5_datnguyen%')");



                // Liên kết ảnh sản phẩm thật vào HINH_ANH_SAN_PHAM (Đảm bảo chuẩn ASCII để Tomcat phục vụ 100% không lỗi URL UTF-8)

                stmt.execute("IF NOT EXISTS (SELECT 1 FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = 1) " +

                             "INSERT INTO HINH_ANH_SAN_PHAM (MaSanPham, DuongDanAnh, LaAnhChinh) " +

                             "VALUES (1, 'assets/img/product-1.png', 1) " +

                             "ELSE UPDATE HINH_ANH_SAN_PHAM SET DuongDanAnh = 'assets/img/product-1.png' WHERE MaSanPham = 1");



                LOGGER.info("Dynamic customer tax code and product image sync completed.");

            } catch (Exception ignored) {}



            try {

                // Thêm cột DacTinhThucChien vào bảng SAN_PHAM nếu chưa tồn tại

                stmt.execute("IF NOT EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('SAN_PHAM') AND name = 'DacTinhThucChien') " +

                             "ALTER TABLE SAN_PHAM ADD DacTinhThucChien NVARCHAR(MAX)");

                LOGGER.info("Verified column DacTinhThucChien in SAN_PHAM table.");

            } catch (Exception e) {

                LOGGER.fine("DacTinhThucChien setup: " + e.getMessage());

            }



            try {

                // Tự động chuẩn hóa và đồng bộ 3 câu mô tả kỹ thuật thực chiến cho từng sản phẩm trong database

                com.javaweb.service.ProductDescriptionUpdateService.syncProductDescriptionsToDatabase();

            } catch (Exception e) {

                LOGGER.warning("Could not sync product descriptions: " + e.getMessage());

            }

            

        } catch (Exception e) {

            LOGGER.log(Level.SEVERE, e.getMessage(), e);

        }

    }

}

