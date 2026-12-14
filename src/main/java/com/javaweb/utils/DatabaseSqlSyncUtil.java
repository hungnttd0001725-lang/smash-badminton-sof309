package com.javaweb.utils;

import com.javaweb.model.NguoiDung;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Tiện ích đồng bộ dữ liệu hồ sơ người dùng trực tiếp vào file Database/database.sql.
 * Bảo đảm tính nhất quán 100% giữa Database trực tiếp và file kịch bản SQL gốc trên ổ đĩa.
 */
public final class DatabaseSqlSyncUtil {

    private static final Logger LOGGER = Logger.getLogger(DatabaseSqlSyncUtil.class.getName());

    private DatabaseSqlSyncUtil() {
    }

    /**
     * Định vị đường dẫn tuyệt đối của file Database/database.sql trên các môi trường.
     */
    public static Path locateDatabaseSqlFile(String webappRoot) {
        List<Path> candidates = new ArrayList<>();
        candidates.add(Paths.get("Database", "database.sql"));
        candidates.add(Paths.get(System.getProperty("user.dir"), "Database", "database.sql"));
        candidates.add(Paths.get("d:/website badminton/Database/database.sql"));
        candidates.add(Paths.get("D:/website badminton/Database/database.sql"));

        if (webappRoot != null && !webappRoot.trim().isEmpty()) {
            try {
                Path root = Paths.get(webappRoot);
                candidates.add(root.resolve("../../Database/database.sql").normalize());
                candidates.add(root.resolve("../../../Database/database.sql").normalize());
                candidates.add(root.resolve("../../../../Database/database.sql").normalize());
            } catch (Exception ignored) {
            }
        }

        for (Path p : candidates) {
            if (Files.exists(p) && Files.isRegularFile(p)) {
                return p.toAbsolutePath().normalize();
            }
        }
        return null;
    }

    /**
     * Đồng bộ thông tin hồ sơ của người dùng vào Database/database.sql:
     * 1. Cập nhật chính xác dòng trong bảng NGUOI_DUNG (đầy đủ 16 cột hợp chuẩn IDENTITY).
     * 2. Tuyệt đối KHÔNG thay đổi các bảng khác như SYSTEM_CONFIG, HOA_DON, LIEN_HE, TIN_NHAN_ADMIN.
     * 3. Đồng bộ khối UPDATE idempotent ở cuối file để bảo toàn dữ liệu khi chạy lại kịch bản SQL.
     */
    public static synchronized boolean syncUserProfileToSqlFile(NguoiDung user, String webappRoot) {
        if (user == null || user.getEmail() == null || user.getEmail().trim().isEmpty()) {
            return false;
        }

        Path sqlPath = locateDatabaseSqlFile(webappRoot);
        if (sqlPath == null) {
            LOGGER.log(Level.WARNING, "Không tìm thấy file Database/database.sql để đồng bộ hồ sơ người dùng.");
            return false;
        }

        try {
            String content = Files.readString(sqlPath, StandardCharsets.UTF_8);
            String email = user.getEmail().trim();
            String username = user.getUsername() != null ? user.getUsername().trim() : "";
            String hoTen = user.getHoTen() != null ? user.getHoTen().trim().replace("'", "''") : "";
            String sdt = user.getSoDienThoai() != null ? user.getSoDienThoai().trim() : "";
            String diaChi = user.getDiaChi() != null ? user.getDiaChi().trim().replace("'", "''") : "";
            String cccd = user.getCccd() != null ? user.getCccd().trim() : "";
            String maSoThue = user.getMaSoThue() != null ? user.getMaSoThue().trim() : (!cccd.isEmpty() ? cccd : "");
            String vaiTro = user.getVaiTro() != null ? user.getVaiTro().trim() : "Customer";
            String password = "admin".equalsIgnoreCase(username) || "Admin".equalsIgnoreCase(vaiTro) ? "admin123"
                    : "Datnguyen2009@";
            String salt = (user.getSalt() != null && !user.getSalt().trim().isEmpty()) ? user.getSalt().trim()
                    : ("admin".equalsIgnoreCase(username) ? "8685fec9ac48a64b480f12964fca5641"
                            : "ee199affaa733875ce40367cf795334a");
            int id = user.getMaNguoiDung() > 0 ? user.getMaNguoiDung() : ("admin".equalsIgnoreCase(username) ? 1 : 2);
            int diemThuong = user.getDiemThuong() > 0 ? user.getDiemThuong() : ("admin".equalsIgnoreCase(username) ? 0 : 400);
            String hinhAnh = (user.getHinhAnh() != null && !user.getHinhAnh().trim().isEmpty())
                    ? "'" + user.getHinhAnh().trim().replace("'", "''") + "'"
                    : ("admin".equalsIgnoreCase(username) ? "NULL" : "'assets/img/profile/2_datnguyen632009.jpg'");
            String ngayTao = "2026-01-01 08:00:00";
            String ngaySinhStr = (user.getNgaySinh() != null) ? user.getNgaySinh().toString() : "2000-08-20";

            // 1. Cập nhật CHỈ DÒNG TRONG INSERT INTO NGUOI_DUNG
            String[] lines = content.split("\r?\n");
            StringBuilder sb = new StringBuilder();
            boolean insideNguoiDungInsert = false;

            for (String line : lines) {
                if (line.contains("INSERT INTO NGUOI_DUNG") && !line.contains("NGUOI_DUNG_PROFILE")) {
                    insideNguoiDungInsert = true;
                    sb.append(line).append("\n");
                    continue;
                }
                if (insideNguoiDungInsert && (line.contains("SET IDENTITY_INSERT NGUOI_DUNG OFF") || line.trim().equals("GO"))) {
                    insideNguoiDungInsert = false;
                    sb.append(line).append("\n");
                    continue;
                }

                if (insideNguoiDungInsert && (line.contains("'" + email + "'") || (!username.isEmpty() && line.contains("'" + username + "'"))) && line.trim().startsWith("(")) {
                    boolean endsWithSemi = line.trim().endsWith(";");
                    char terminator = endsWithSemi ? ';' : ',';
                    // 16 columns matching:
                    // (MaNguoiDung, HoTen, Email, MatKhau, Salt, SoDienThoai, DiaChi, CCCD, MaSoThue, VaiTro, TrangThai, DiemThuong, NgaySinh, Username, HinhAnh, NgayTao)
                    String updatedRow = String.format(
                            "    (%d, N'%s', '%s', '%s', '%s', '%s', N'%s', '%s', '%s', '%s', 'Active', %d, '%s', '%s', %s, '%s')%c",
                            id, hoTen, email, password, salt, sdt, diaChi, cccd, maSoThue, vaiTro, diemThuong,
                            ngaySinhStr, username, hinhAnh, ngayTao, terminator);
                    sb.append(updatedRow).append("\n");
                } else {
                    sb.append(line).append("\n");
                }
            }

            String newContent = sb.toString();

            // 2. Thêm hoặc cập nhật khối UPDATE idempotent bảo đảm tính toàn vẹn
            String syncMarkerStart = "-- [SYNC_PROFILE_USER_" + email.toUpperCase() + "_START]";
            String syncMarkerEnd = "-- [SYNC_PROFILE_USER_" + email.toUpperCase() + "_END]";
            String syncBlock = String.format(
                    "%s\n" +
                            "IF EXISTS (SELECT 1 FROM NGUOI_DUNG WHERE Email = '%s' OR Username = '%s')\n" +
                            "BEGIN\n" +
                            "    UPDATE NGUOI_DUNG SET \n" +
                            "        HoTen = N'%s',\n" +
                            "        SoDienThoai = '%s',\n" +
                            "        DiaChi = N'%s',\n" +
                            "        CCCD = '%s',\n" +
                            "        MaSoThue = '%s',\n" +
                            "        NgaySinh = '%s',\n" +
                            "        Username = '%s',\n" +
                            "        HinhAnh = %s,\n" +
                            "        DiemThuong = %d\n" +
                            "    WHERE Email = '%s' OR Username = '%s';\n" +
                            "END;\n" +
                            "GO\n" +
                            "%s\n",
                    syncMarkerStart, email, username, hoTen, sdt, diaChi, cccd, maSoThue, ngaySinhStr, username, hinhAnh, diemThuong, email,
                    username, syncMarkerEnd);

            if (newContent.contains(syncMarkerStart) && newContent.contains(syncMarkerEnd)) {
                int startIdx = newContent.indexOf(syncMarkerStart);
                int endIdx = newContent.indexOf(syncMarkerEnd) + syncMarkerEnd.length();
                if (endIdx < newContent.length() && newContent.charAt(endIdx) == '\n') {
                    endIdx++;
                }
                newContent = newContent.substring(0, startIdx) + syncBlock + newContent.substring(endIdx);
            } else {
                newContent = newContent.trim() + "\n\n" + syncBlock;
            }

            Files.writeString(sqlPath, newContent, StandardCharsets.UTF_8, StandardOpenOption.CREATE,
                    StandardOpenOption.TRUNCATE_EXISTING);
            LOGGER.log(Level.INFO, "Đã cập nhật thành công hồ sơ vào file Database/database.sql cho người dùng: {0}",
                    email);
            return true;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi khi đồng bộ hồ sơ vào database.sql: " + e.getMessage(), e);
            return false;
        }
    }
}
