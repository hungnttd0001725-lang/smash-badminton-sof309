package com.javaweb.utils;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.StandardOpenOption;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Tiện ích quản lý lưu trữ và chuẩn hóa tên file ảnh đại diện Avatar cá nhân:
 * Format chuẩn: {MaNguoiDung}_{cleanUsername}.[png|jpg|jpeg|webp]
 * Thư mục nguồn cố định: website badminton/src/main/webapp/assets/img/profile/
 * Cơ chế: Xóa sạch toàn bộ ảnh cũ của tài khoản đó ngay lập tức khi đổi avatar mới.
 */
public class AvatarUtil {

    private static final Logger LOGGER = Logger.getLogger(AvatarUtil.class.getName());

    public static final String PROFILE_DIR_RELATIVE = "assets/img/profile";
    public static final String DEFAULT_AVATAR = "assets/img/profile/default-avatar.svg";

    /**
     * Sinh tên file chuẩn gắn cố định với Mã người dùng (Mã tài khoản):
     * Format: {MaNguoiDung}_{cleanUsername}.{ext}
     */
    public static String buildAvatarFileName(int userId, String username, String originalFileName) {
        String ext = "png";
        if (originalFileName != null && originalFileName.contains(".")) {
            ext = originalFileName.substring(originalFileName.lastIndexOf(".") + 1).toLowerCase().trim();
            if (!ext.matches("^(png|jpg|jpeg|webp)$")) {
                ext = "png";
            }
        }
        String cleanUsername = (username != null && !username.trim().isEmpty())
                ? username.replaceAll("[^a-zA-Z0-9_-]", "")
                : "user";
        if (cleanUsername.isEmpty()) {
            cleanUsername = "user";
        }

        return userId + "_" + cleanUsername + "." + ext;
    }

    /**
     * Thu thập toàn bộ các thư mục đích cần đồng bộ (Source Webapp, Target Exploded, Tomcat Deploy)
     */
    public static List<File> resolveProfileDirectories(String tomcatRoot) {
        Set<File> dirs = new LinkedHashSet<>();

        // 1. Thư mục Source vật lý (ưu tiên số 1 để không bị mất khi redeploy)
        String userDir = System.getProperty("user.dir");
        if (userDir != null && !userDir.trim().isEmpty()) {
            dirs.add(new File(userDir, "src/main/webapp/assets/img/profile"));
        }
        dirs.add(new File("src/main/webapp/assets/img/profile"));
        dirs.add(new File("D:/website badminton/src/main/webapp/assets/img/profile"));
        dirs.add(new File("D:\\website badminton\\src\\main\\webapp\\assets\\img\\profile"));

        // 2. Thư mục Target exploded của Maven
        dirs.add(new File("target/Java_web_mvc-1.0-SNAPSHOT/assets/img/profile"));
        dirs.add(new File("D:/website badminton/target/Java_web_mvc-1.0-SNAPSHOT/assets/img/profile"));

        // 3. Thư mục Tomcat Root (nếu có context webapp đang chạy)
        if (tomcatRoot != null && !tomcatRoot.trim().isEmpty()) {
            dirs.add(new File(tomcatRoot, "assets/img/profile"));
        }

        Set<File> uniqueDirs = new LinkedHashSet<>();
        for (File dir : dirs) {
            try {
                if (!dir.exists()) {
                    dir.mkdirs();
                }
                uniqueDirs.add(dir.getCanonicalFile());
            } catch (Exception ex) {
                uniqueDirs.add(dir.getAbsoluteFile());
            }
        }
        return new ArrayList<>(uniqueDirs);
    }

    /**
     * Xóa file một cách an toàn và dứt điểm trên cả môi trường Windows và Linux.
     */
    private static boolean deleteFileRobustly(File f) {
        if (f == null || !f.exists()) {
            return true;
        }

        // 1. Thử xóa tiêu chuẩn
        if (f.delete() || !f.exists()) {
            return true;
        }

        // 2. Thử xóa qua Java NIO Files API
        try {
            if (Files.deleteIfExists(f.toPath()) || !f.exists()) {
                return true;
            }
        } catch (Exception ignored) {
        }

        // 3. Cơ chế thử lại chống file lock tạm thời của Windows Search Indexer / Antivirus
        for (int retry = 0; retry < 10; retry++) {
            try {
                Thread.sleep(25);
                System.gc();
                if (f.delete() || Files.deleteIfExists(f.toPath()) || !f.exists()) {
                    return true;
                }
            } catch (Exception ignored) {
            }
        }

        if (f.exists()) {
            f.deleteOnExit();
        }
        return !f.exists();
    }

    /**
     * Xóa ngay lập tức tất cả ảnh đại diện cũ của người dùng này khỏi mọi thư mục lưu trữ.
     */
    public static void deleteOldUserAvatarsImmediately(int userId, String tomcatRoot) {
        String prefix = userId + "_";
        String altPrefix = "user_" + userId;
        String exactPrefix = userId + ".";

        List<File> dirs = resolveProfileDirectories(tomcatRoot);
        for (File dir : dirs) {
            try {
                if (dir.exists() && dir.isDirectory()) {
                    File[] files = dir.listFiles();
                    if (files != null) {
                        for (File f : files) {
                            if (!f.isFile()) continue;
                            String name = f.getName().toLowerCase();
                            // Bỏ qua default avatar
                            if (name.startsWith("default-avatar")) continue;

                            if (name.startsWith(prefix.toLowerCase()) || name.startsWith(altPrefix.toLowerCase()) || name.startsWith(exactPrefix.toLowerCase())) {
                                boolean deleted = deleteFileRobustly(f);
                                LOGGER.log(Level.INFO, "[AVATAR-CLEANUP] Đã xóa ảnh cũ ngay lập tức: " + f.getAbsolutePath() + " => " + deleted);
                            }
                        }
                    }
                }
            } catch (Exception ex) {
                LOGGER.log(Level.FINE, "[AVATAR-CLEANUP] Lỗi dọn tệp cũ: " + ex.getMessage());
            }
        }
    }

    /**
     * Kiểm tra Magic Bytes tiêu chuẩn của file ảnh để phòng chống tấn công Polyglot / WebShell giả dạng ảnh:
     * - PNG: 89 50 4E 47
     * - JPEG: FF D8 FF
     * - GIF: 47 49 46 38
     * - WebP: 52 49 46 46 ... 57 45 42 50
     */
    public static boolean isValidImageBytes(byte[] data) {
        if (data == null || data.length < 8) {
            return false;
        }
        // PNG check: 89 50 4E 47
        if ((data[0] & 0xFF) == 0x89 && data[1] == 0x50 && data[2] == 0x4E && data[3] == 0x47) {
            return true;
        }
        // JPEG check: FF D8 FF
        if ((data[0] & 0xFF) == 0xFF && (data[1] & 0xFF) == 0xD8 && (data[2] & 0xFF) == 0xFF) {
            return true;
        }
        // GIF check: GIF8 (47 49 46 38)
        if (data[0] == 'G' && data[1] == 'I' && data[2] == 'F' && data[3] == '8') {
            return true;
        }
        // WebP check: RIFF....WEBP
        if (data.length >= 12 && data[0] == 'R' && data[1] == 'I' && data[2] == 'F' && data[3] == 'F'
                && data[8] == 'W' && data[9] == 'E' && data[10] == 'B' && data[11] == 'P') {
            return true;
        }
        return false;
    }

    /**
     * Ghi ảnh đại diện mới vào tất cả các thư mục lưu trữ (bao gồm cả thư mục source gốc).
     */
    public static void saveAvatarToAllLocations(String fileName, byte[] data, String tomcatRoot) throws IOException {
        if (data == null || data.length == 0) {
            throw new IllegalArgumentException("Dữ liệu ảnh đại diện rỗng");
        }
        if (!isValidImageBytes(data)) {
            throw new IllegalArgumentException("Tệp tin không phải là hình ảnh hợp lệ (Phát hiện Magic Bytes không tương thích).");
        }
        List<File> dirs = resolveProfileDirectories(tomcatRoot);
        boolean savedAtLeastOnce = false;
        IOException lastError = null;

        for (File dir : dirs) {
            try {
                if (!dir.exists()) {
                    dir.mkdirs();
                }
                File dest = new File(dir, fileName);
                Files.write(dest.toPath(), data, StandardOpenOption.CREATE, StandardOpenOption.TRUNCATE_EXISTING);
                savedAtLeastOnce = true;
                LOGGER.log(Level.INFO, "[AVATAR-SAVE] Đã lưu avatar thành công tại: " + dest.getAbsolutePath());
            } catch (IOException ex) {
                lastError = ex;
                LOGGER.log(Level.WARNING, "[AVATAR-SAVE] Không thể ghi avatar vào " + dir.getAbsolutePath() + ": " + ex.getMessage());
            }
        }

        if (!savedAtLeastOnce && lastError != null) {
            throw lastError;
        }
    }

    /**
     * Đảm bảo thư mục profile tồn tại trên ổ đĩa vật lý
     */
    public static File ensureProfileDirectory(String realPath) {
        File dir = new File(realPath);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        return dir;
    }
}
