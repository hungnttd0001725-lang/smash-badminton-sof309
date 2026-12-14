package com.javaweb.test;

import com.javaweb.connect.DBConnection;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.PasswordUtil;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;

import static org.junit.jupiter.api.Assertions.*;

public class LoginDiagnosisTest {

    @Test
    @DisplayName("Kiểm tra kết nối CSDL, đồng bộ schema tự động và đăng nhập tài khoản thực tế")
    public void testDatabaseAndLoginDiagnostic() {
        System.out.println("=== BẮT ĐẦU CHẨN ĐOÁN HỆ THỐNG ĐĂNG NHẬP & DATABASE ===");

        // 1. Kích hoạt tự động cập nhật schema
        UserDAO.ensureSchemaUpToDate();

        // 2. Kiểm tra kết nối DB và các cột
        try (Connection conn = DBConnection.getConnection()) {
            assertNotNull(conn, "Kết nối DB không được null");
            System.out.println("[1] Kết nối CSDL: THÀNH CÔNG!");

            DatabaseMetaData meta = conn.getMetaData();
            ResultSet rsCols = meta.getColumns(null, null, "NGUOI_DUNG", null);
            boolean hasNgaySinh = false;
            boolean hasMaSoThue = false;
            boolean hasCCCD = false;
            boolean hasSalt = false;
            while (rsCols.next()) {
                String col = rsCols.getString("COLUMN_NAME");
                if ("NgaySinh".equalsIgnoreCase(col)) hasNgaySinh = true;
                if ("MaSoThue".equalsIgnoreCase(col)) hasMaSoThue = true;
                if ("CCCD".equalsIgnoreCase(col)) hasCCCD = true;
                if ("Salt".equalsIgnoreCase(col)) hasSalt = true;
            }
            System.out.println("   Có NgaySinh? " + hasNgaySinh);
            System.out.println("   Có MaSoThue? " + hasMaSoThue);
            System.out.println("   Có CCCD? " + hasCCCD);
            System.out.println("   Có Salt? " + hasSalt);
            assertTrue(hasNgaySinh, "Bảng NGUOI_DUNG phải có cột NgaySinh sau khi ensureSchemaUpToDate");

            // 3. Test UserDAO.login
            UserDAO dao = new UserDAO();
            
            // Login Admin
            NguoiDung admin = dao.login("admin@badminton.com", "admin123");
            assertNotNull(admin, "Đăng nhập admin@badminton.com với admin123 phải thành công");
            assertEquals("Admin", admin.getVaiTro(), "Vai trò admin phải là Admin");
            assertNull(admin.getMatKhau(), "Mật khẩu phải được làm sạch khỏi session");
            assertNull(admin.getSalt(), "Salt phải được làm sạch khỏi session");
            System.out.println("[2] Đăng nhập Admin: THÀNH CÔNG (Họ tên: " + admin.getHoTen() + ", Vai trò: " + admin.getVaiTro() + ")");

            // Login Customer
            NguoiDung dat = dao.login("datnguyen632009@gmail.com", "Datnguyen2009@");
            assertNotNull(dat, "Đăng nhập datnguyen632009@gmail.com với Datnguyen2009@ phải thành công");
            assertEquals("Customer", dat.getVaiTro(), "Vai trò user phải là Customer");
            System.out.println("[3] Đăng nhập Customer: THÀNH CÔNG (Họ tên: " + dat.getHoTen() + ", Ngày sinh: " + dat.getNgaySinh() + ", Tuổi: " + dat.getTuoi() + ")");

            // Kiểm tra mật khẩu sai -> Trả về null
            NguoiDung wrongPw = dao.login("admin@badminton.com", "wrongpass");
            assertNull(wrongPw, "Mật khẩu sai phải trả về null");

            // Kiểm tra tài khoản không tồn tại -> Trả về null
            NguoiDung notFound = dao.login("nonexistent@domain.com", "123456");
            assertNull(notFound, "Email không tồn tại phải trả về null");
            System.out.println("[4] Kiểm tra bảo mật mật khẩu sai và email không tồn tại: THÀNH CÔNG!");

        } catch (Exception e) {
            System.out.println("[LỖI KẾT NỐI/TRUY VẤN CSDL]: " + e.getMessage());
            e.printStackTrace();
            fail("Lỗi kết nối DB hoặc đăng nhập: " + e.getMessage());
        }

        // 4. Kiểm tra PBKDF2 hash từ database.sql
        String adminSqlHash = "PBKDF2$210000$5f1e87d6d5199ad4859af545c26a01e6a78425d3f75e2920fdf3c9ebca84b956";
        String adminSqlSalt = "aa7d3b32cea4642ad71b01a6ff7c1c8d";
        assertTrue(PasswordUtil.verifyPassword("admin123", adminSqlHash, adminSqlSalt), "admin123 phải khớp hash trong database.sql");

        String datSqlHash = "PBKDF2$210000$0ba53c5f155d52dcb726028903d594f605ff698f39fb106933f252b9f48138c0";
        String datSqlSalt = "7e6a85f8d430faef423f6af40346b817";
        assertTrue(PasswordUtil.verifyPassword("Datnguyen2009@", datSqlHash, datSqlSalt), "Datnguyen2009@ phải khớp hash trong database.sql");
        System.out.println("[5] Khớp mã băm PBKDF2 database.sql: 100% CHÍNH XÁC!");
    }
}
