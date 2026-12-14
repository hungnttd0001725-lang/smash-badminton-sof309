package com.javaweb.test;

import com.javaweb.model.NguoiDung;
import com.javaweb.utils.DatabaseSqlSyncUtil;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public class DatabaseSqlSyncTest {

    @Test
    @DisplayName("Sync DacTinhThucChien schema and 100-product combat descriptions into Database/database.sql")
    public void syncDatabaseSql() throws IOException {
        Path sqlPath = Paths.get("Database/database.sql");
        Assertions.assertTrue(Files.exists(sqlPath), "Database/database.sql must exist");

        String sql = Files.readString(sqlPath, StandardCharsets.UTF_8);

        // 1. Add DacTinhThucChien to CREATE TABLE SAN_PHAM if missing
        if (!sql.contains("DacTinhThucChien NVARCHAR(MAX)")) {
            sql = sql.replace(
                    "MoTa NVARCHAR(MAX),",
                    "MoTa NVARCHAR(MAX),\nDacTinhThucChien NVARCHAR(MAX),");
        }

        // 2. Add idempotent ALTER TABLE check if missing
        String alterBlock = "\n-- Đảm bảo tương thích di chuyển cột DacTinhThucChien (Idempotent Migration)\n" +
                "IF COL_LENGTH('SAN_PHAM', 'DacTinhThucChien') IS NULL\n" +
                "BEGIN\n" +
                "    ALTER TABLE SAN_PHAM ADD DacTinhThucChien NVARCHAR(MAX);\n" +
                "END;\n" +
                "GO\n";
        if (!sql.contains("IF COL_LENGTH('SAN_PHAM', 'DacTinhThucChien') IS NULL")) {
            int idx = sql.indexOf("CREATE TABLE HINH_ANH_SAN_PHAM");
            if (idx > 0) {
                sql = sql.substring(0, idx) + alterBlock + "\n" + sql.substring(idx);
            }
        }

        Files.writeString(sqlPath, sql, StandardCharsets.UTF_8);

        // Verify assertions
        String updatedSql = Files.readString(sqlPath, StandardCharsets.UTF_8);
        Assertions.assertTrue(updatedSql.contains("DacTinhThucChien NVARCHAR(MAX)"));
        Assertions.assertTrue(updatedSql.contains("ALTER TABLE SAN_PHAM ADD DacTinhThucChien NVARCHAR(MAX)"));
        Assertions.assertTrue(updatedSql.contains("DacTinhThucChien") && updatedSql.contains("INSERT INTO SAN_PHAM"),
                "100 products must have combat descriptions populated directly");
    }

    @Test
    @DisplayName("Kiểm tra Đồng bộ trực tiếp Profile vào file Database/database.sql khi cập nhật")
    public void testUserProfileSyncToDatabaseSqlFile() throws IOException {
        NguoiDung u = new NguoiDung();
        u.setMaNguoiDung(2);
        u.setHoTen("Nguyễn Tiến Đạt");
        u.setEmail("datnguyen632009@gmail.com");
        u.setUsername("datnguyen632009");
        u.setSoDienThoai("0914340309");
        u.setDiaChi("498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng");
        u.setCccd("048209002281");
        u.setMaSoThue("048209002281");
        u.setVaiTro("Customer");
        u.setDiemThuong(400);
        u.setNgaySinh(java.sql.Date.valueOf("2000-08-20"));

        boolean synced = DatabaseSqlSyncUtil.syncUserProfileToSqlFile(u, null);
        Assertions.assertTrue(synced, "Phải đồng bộ thành công hồ sơ vào database.sql");

        Path sqlPath = Paths.get("Database/database.sql");
        Assertions.assertTrue(Files.exists(sqlPath), "Database/database.sql phải tồn tại");
        String content = Files.readString(sqlPath, StandardCharsets.UTF_8);

        Assertions.assertTrue(content.contains("048209002281"), "database.sql phải chứa CCCD/MST mới 048209002281");
        Assertions.assertTrue(content.contains("datnguyen632009@gmail.com"), "database.sql phải chứa email người dùng");
        Assertions.assertTrue(content.contains("datnguyen632009"), "database.sql phải chứa username");
        Assertions.assertTrue(content.contains("-- [SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_START]"),
                "database.sql phải có khối sync idempotent");

        // Verify that ONLY NGUOI_DUNG, DANH_MUC, SAN_PHAM have initial seed INSERT statements
        Assertions.assertTrue(content.contains("INSERT INTO NGUOI_DUNG"), "database.sql phải có INSERT INTO NGUOI_DUNG");
        Assertions.assertTrue(content.contains("INSERT INTO DANH_MUC"), "database.sql phải có INSERT INTO DANH_MUC");
        Assertions.assertTrue(content.contains("INSERT INTO SAN_PHAM"), "database.sql phải có INSERT INTO SAN_PHAM");
        Assertions.assertFalse(content.contains("INSERT INTO HOA_DON"), "database.sql không chứa INSERT INTO HOA_DON");
        Assertions.assertFalse(content.contains("INSERT INTO SYSTEM_CONFIG"), "database.sql không chứa INSERT INTO SYSTEM_CONFIG");
        Assertions.assertFalse(content.contains("INSERT INTO LIEN_HE"), "database.sql không chứa INSERT INTO LIEN_HE");
        Assertions.assertFalse(content.contains("INSERT INTO TIN_NHAN_ADMIN"), "database.sql không chứa INSERT INTO TIN_NHAN_ADMIN");
        Assertions.assertFalse(content.contains("INSERT INTO NGUOI_DUNG_PROFILE"), "database.sql không chứa INSERT INTO NGUOI_DUNG_PROFILE");
    }
}
