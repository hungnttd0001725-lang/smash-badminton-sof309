package com.javaweb.test;

import com.javaweb.connect.DBConnection;
import java.io.File;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class CleanDatabaseUsers {
    public static void main(String[] args) {
        System.out.println("Cleaning database users, keeping ONLY ID 1 and ID 2...");
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement()) {

            String[] cleanQueries = {
                    "DELETE FROM BAO_HANH_SAN_PHAM WHERE MaKhachHang NOT IN (1, 2)",
                    "DELETE FROM DICH_VU_DAN_CUOC WHERE MaKhachHang NOT IN (1, 2)",
                    "DELETE FROM TIN_NHAN_ADMIN WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM LIEN_HE WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM CHI_TIET_DON_HANG WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2))",
                    "DELETE FROM HOA_DON_CHI_TIET WHERE MaHoaDon IN (SELECT MaHoaDon FROM HOA_DON WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2)))",
                    "DELETE FROM HOA_DON WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2))",
                    "DELETE FROM THANH_TOAN WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2))",
                    "DELETE FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM CHI_TIET_GIO_HANG WHERE MaGioHang IN (SELECT MaGioHang FROM GIO_HANG WHERE MaNguoiDung NOT IN (1, 2))",
                    "DELETE FROM GIO_HANG WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM DANH_GIA WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM SAN_PHAM_YEU_THICH WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM THONG_BAO WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM LOG_HE_THONG WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM PASSWORD_RESET_TOKEN WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM NGUOI_DUNG_PROFILE WHERE MaNguoiDung NOT IN (1, 2)",
                    "DELETE FROM NGUOI_DUNG WHERE MaNguoiDung NOT IN (1, 2)",
                    "UPDATE NGUOI_DUNG SET HoTen = N'Quản Trị Viên (Admin Master)', Email = 'admin@badminton.com', VaiTro = 'Admin', HinhAnh = 'assets/img/profile/1_admin.png' WHERE MaNguoiDung = 1",
                    "UPDATE NGUOI_DUNG SET HoTen = N'Nguyễn Tiến Đạt', Email = 'datnguyen632009@gmail.com', CCCD = '048209002281', MaSoThue = '048209002281', VaiTro = 'Customer', HinhAnh = 'assets/img/profile/2_datnguyen.jpg' WHERE MaNguoiDung = 2"
            };

            for (String q : cleanQueries) {
                try {
                    int affected = stmt.executeUpdate(q);
                    System.out.println("Executed: " + q.substring(0, Math.min(q.length(), 60)) + "... => " + affected);
                } catch (Exception e) {
                    System.out.println("Ignored error for: " + q + " -> " + e.getMessage());
                }
            }

            // Verify remaining users
            ResultSet rs = stmt.executeQuery(
                    "SELECT MaNguoiDung, HoTen, Email, VaiTro, HinhAnh FROM NGUOI_DUNG ORDER BY MaNguoiDung");
            System.out.println("\n--- REMAINING USERS IN DATABASE ---");
            int count = 0;
            while (rs.next()) {
                count++;
                System.out.println("ID: #" + rs.getInt("MaNguoiDung") + " | " + rs.getString("HoTen") + " | "
                        + rs.getString("Email") + " | Role: " + rs.getString("VaiTro") + " | Avatar: "
                        + rs.getString("HinhAnh"));
            }
            System.out.println("TOTAL USERS REMAINING: " + count);

            // Clean physical file 5_datnguyen632009.jpg if exists
            File f5 = new File("src/main/webapp/assets/img/profile/5_datnguyen632009.jpg");
            if (f5.exists())
                f5.delete();
            File f5Target = new File("target/Java_web_mvc-1.0-SNAPSHOT/assets/img/profile/5_datnguyen632009.jpg");
            if (f5Target.exists())
                f5Target.delete();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
