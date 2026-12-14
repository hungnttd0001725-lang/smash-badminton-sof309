package com.javaweb.service;

import com.javaweb.connect.DBConnection;
import com.javaweb.dao.ProductDAO;
import com.javaweb.model.SanPham;
import java.io.File;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Service đồng bộ tự động ảnh sản phẩm giữa thư mục vật lý (assets/img) và CSDL:
 * 1. Gắn cố định ảnh trong thư mục IMG với từng sản phẩm (theo quy chuẩn SP{id}_*.png).
 * 2. Khi file ảnh trong thư mục bị xóa (trên đĩa):
 *    - Tự động xóa bản ghi trong bảng HINH_ANH_SAN_PHAM của CSDL.
 *    - Cập nhật hiển thị trang web (sp.anhChinh = "") tránh lỗi ảnh hỏng (broken image).
 * 3. Khi file ảnh mới được thêm vào hoặc cập nhật, tự động liên kết với sản phẩm tương ứng.
 */
public class ProductImageSyncService {
    private static final Logger LOGGER = Logger.getLogger(ProductImageSyncService.class.getName());
    private static volatile String cachedWebappRoot = null;

    public static void setWebappRoot(String webappRoot) {
        if (webappRoot != null && !webappRoot.trim().isEmpty()) {
            cachedWebappRoot = webappRoot;
        }
    }

    public static String getWebappRoot() {
        return cachedWebappRoot;
    }

    /**
     * Tìm danh sách các thư mục chứa ảnh assets/img trên hệ thống (cả deploy tomcat và src/main/webapp).
     */
    public static List<File> getImageBaseDirectories(String webappRoot) {
        List<File> dirs = new ArrayList<>();
        // 1. Thư mục mã nguồn gốc của dự án (nguồn chính yếu)
        File fixedSrc = new File("D:\\website badminton\\src\\main\\webapp\\assets\\img");
        if (fixedSrc.exists() && fixedSrc.isDirectory()) {
            dirs.add(fixedSrc);
        }
        // 2. Thư mục deploy của Tomcat
        if (webappRoot != null && !webappRoot.trim().isEmpty()) {
            File deployImg = new File(webappRoot, "assets" + File.separator + "img");
            if (deployImg.exists() && deployImg.isDirectory() && !dirs.contains(deployImg)) {
                dirs.add(deployImg);
            }
        }
        // 3. Cached webapp root
        if (cachedWebappRoot != null && !cachedWebappRoot.trim().isEmpty()) {
            File cDeploy = new File(cachedWebappRoot, "assets" + File.separator + "img");
            if (cDeploy.exists() && cDeploy.isDirectory() && !dirs.contains(cDeploy)) {
                dirs.add(cDeploy);
            }
        }
        return dirs;
    }

    /**
     * Kiểm tra xem đường dẫn ảnh trong DB có thực sự tồn tại file vật lý trên đĩa không.
     * Nếu người dùng xóa file trong thư mục src/main/webapp/assets/img:
     * Tự động xóa file cache trong target/deploy và trả về false để CSDL xóa ảnh theo.
     */
    public static boolean isImageFileExists(String webappRoot, String dbImagePath) {
        if (dbImagePath == null || dbImagePath.trim().isEmpty()) {
            return false;
        }
        String cleanPath = dbImagePath.trim();
        if (cleanPath.startsWith("http://") || cleanPath.startsWith("https://")) {
            return true;
        }
        try {
            cleanPath = URLDecoder.decode(cleanPath, StandardCharsets.UTF_8);
        } catch (Exception ignored) {}

        if (cleanPath.startsWith("/")) {
            cleanPath = cleanPath.substring(1);
        }
        // cleanPath dạng: "assets/img/Vợt Cầu Lông Yonex/SP12_Yonex Astrox 100 ZZ.png"
        cleanPath = cleanPath.replace("/", File.separator).replace("\\", File.separator);

        File projectSrcBase = new File("D:\\website badminton\\src\\main\\webapp\\assets\\img");
        if (projectSrcBase.exists() && projectSrcBase.isDirectory()) {
            // Môi trường dự án: thư mục src là nguồn chuẩn duy nhất
            File srcFile = new File("D:\\website badminton\\src\\main\\webapp", cleanPath);
            if (srcFile.exists() && srcFile.isFile()) {
                // File tồn tại trên đĩa trong src -> Đảm bảo target và deploy cũng có file để web server phục vụ ngay
                File targetFile = new File("D:\\website badminton\\target\\Java_web_mvc-1.0-SNAPSHOT", cleanPath);
                if (!targetFile.exists()) {
                    try {
                        targetFile.getParentFile().mkdirs();
                        java.nio.file.Files.copy(srcFile.toPath(), targetFile.toPath());
                    } catch (Exception ignored) {}
                }
                if (webappRoot != null && !webappRoot.trim().isEmpty()) {
                    File deployFile = new File(webappRoot, cleanPath);
                    if (!deployFile.exists()) {
                        try {
                            deployFile.getParentFile().mkdirs();
                            java.nio.file.Files.copy(srcFile.toPath(), deployFile.toPath());
                        } catch (Exception ignored) {}
                    }
                }
                return true;
            } else {
                // File KHÔNG còn tồn tại trong thư mục src -> Đã bị xóa trong thư mục!
                // Xóa luôn các bản sao cache trong target và deploy
                File targetFile = new File("D:\\website badminton\\target\\Java_web_mvc-1.0-SNAPSHOT", cleanPath);
                if (targetFile.exists() && targetFile.isFile()) {
                    targetFile.delete();
                }
                if (webappRoot != null && !webappRoot.trim().isEmpty()) {
                    File deployFile = new File(webappRoot, cleanPath);
                    if (deployFile.exists() && deployFile.isFile()) {
                        deployFile.delete();
                    }
                }
                return false;
            }
        }

        // Môi trường không có source tree: kiểm tra theo deploy webappRoot
        if (webappRoot != null && !webappRoot.trim().isEmpty()) {
            File f = new File(webappRoot, cleanPath);
            if (f.exists() && f.isFile()) {
                return true;
            }
        }
        if (cachedWebappRoot != null && !cachedWebappRoot.equals(webappRoot)) {
            File f = new File(cachedWebappRoot, cleanPath);
            if (f.exists() && f.isFile()) {
                return true;
            }
        }
        return false;
    }

    /**
     * Quét toàn bộ thư mục assets/img để tìm file ảnh gắn với MaSanPham: SP{id}_*.png
     * Trả về đường dẫn web chuẩn (ví dụ: "assets/img/Vợt Cầu Lông Yonex/SP12_Yonex Astrox 100 ZZ.png")
     */
    public static String findPhysicalImageForProduct(String webappRoot, int productId) {
        List<File> baseDirs = getImageBaseDirectories(webappRoot);
        String prefix = "SP" + productId + "_";

        for (File baseDir : baseDirs) {
            String found = scanDirectoryForProductImage(baseDir, baseDir, prefix);
            if (found != null) {
                return found;
            }
        }
        return null;
    }

    private static String scanDirectoryForProductImage(File currentDir, File baseImgDir, String prefix) {
        File[] files = currentDir.listFiles();
        if (files == null) return null;

        for (File file : files) {
            if (file.isDirectory()) {
                String sub = scanDirectoryForProductImage(file, baseImgDir, prefix);
                if (sub != null) return sub;
            } else if (file.isFile()) {
                String name = file.getName();
                if (name.startsWith(prefix) && (name.toLowerCase().endsWith(".png") || name.toLowerCase().endsWith(".jpg") || name.toLowerCase().endsWith(".jpeg") || name.toLowerCase().endsWith(".webp"))) {
                    // Xây dựng đường dẫn web tương đối
                    String subPath = file.getAbsolutePath().substring(baseImgDir.getAbsolutePath().length())
                            .replace(File.separator, "/");
                    if (!subPath.startsWith("/")) {
                        subPath = "/" + subPath;
                    }
                    return "assets/img" + subPath;
                }
            }
        }
        return null;
    }

    /**
     * Hàm đồng bộ 2 chiều cốt lõi:
     * - Khi ảnh bị xóa trong thư mục: Xóa lun khỏi CSDL (HINH_ANH_SAN_PHAM) và website.
     * - Khi có ảnh trong thư mục: Gắn cố định vào CSDL cho sản phẩm tương ứng.
     */
    public static synchronized void syncPhysicalImagesWithDatabase(String webappRoot) {
        if (webappRoot != null) {
            setWebappRoot(webappRoot);
        }
        LOGGER.info("[IMG-SYNC] Bắt đầu đồng bộ ảnh giữa thư mục vật lý và CSDL...");

        // 1. Quét CSDL: Xóa những ảnh trong CSDL mà file trên đĩa đã bị xóa
        String selectSql = "SELECT MaHinhAnh, MaSanPham, DuongDanAnh FROM HINH_ANH_SAN_PHAM";
        String deleteSql = "DELETE FROM HINH_ANH_SAN_PHAM WHERE MaHinhAnh = ?";

        int deletedCount = 0;
        int synchronizedCount = 0;

        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) {
                LOGGER.warning("[IMG-SYNC] Không thể kết nối CSDL để đồng bộ ảnh.");
                return;
            }

            Map<Integer, String> currentDbImages = new HashMap<>();
            try (PreparedStatement ps = conn.prepareStatement(selectSql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int maHinhAnh = rs.getInt("MaHinhAnh");
                    int maSanPham = rs.getInt("MaSanPham");
                    String duongDan = rs.getString("DuongDanAnh");

                    // Kiểm tra file vật lý trên đĩa
                    if (!isImageFileExists(webappRoot, duongDan)) {
                        // File trên đĩa đã bị xóa -> Xóa record trong DB
                        try (PreparedStatement psDel = conn.prepareStatement(deleteSql)) {
                            psDel.setInt(1, maHinhAnh);
                            psDel.executeUpdate();
                            deletedCount++;
                            LOGGER.info(String.format("[IMG-SYNC] Đã xóa ảnh DB cho SP#%d do file trên đĩa không còn: %s", maSanPham, duongDan));
                        }
                    } else {
                        currentDbImages.put(maSanPham, duongDan);
                    }
                }
            }

            // 2. Quét sản phẩm trong SAN_PHAM: Gắn cố định các file ảnh SP{id}_*.png có trên đĩa
            String selectSpSql = "SELECT MaSanPham, TenSanPham FROM SAN_PHAM";
            try (PreparedStatement psSp = conn.prepareStatement(selectSpSql);
                 ResultSet rsSp = psSp.executeQuery()) {
                while (rsSp.next()) {
                    int maSp = rsSp.getInt("MaSanPham");
                    String physicalPath = findPhysicalImageForProduct(webappRoot, maSp);

                    if (physicalPath != null) {
                        String currentDbPath = currentDbImages.get(maSp);
                        if (currentDbPath == null || !currentDbPath.equalsIgnoreCase(physicalPath)) {
                            // Gắn cố định ảnh vào CSDL
                            new ProductDAO().updateProductImage(maSp, physicalPath);
                            synchronizedCount++;
                            LOGGER.info(String.format("[IMG-SYNC] Đã liên kết cố định SP#%d với ảnh: %s", maSp, physicalPath));
                        }
                    } else if (currentDbImages.containsKey(maSp)) {
                        // Không có file vật lý nào cho SP này -> xóa khỏi DB
                        new ProductDAO().deleteProductImage(maSp);
                        deletedCount++;
                    }
                }
            }

            LOGGER.info(String.format("[IMG-SYNC] Hoàn tất đồng bộ: Đã xóa %d ảnh không tồn tại, đã liên kết/cập nhật %d ảnh.", deletedCount, synchronizedCount));
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "[IMG-SYNC] Lỗi khi đồng bộ ảnh: " + e.getMessage(), e);
        }
    }

    /**
     * Xác thực ảnh của 1 đối tượng SanPham khi truy vấn:
     * Nếu file vật lý trên đĩa đã bị xóa -> xóa lun trong DB và gán sp.anhChinh = "".
     */
    public static void cleanIfFileDeleted(SanPham sp, String webappRoot) {
        if (sp == null || sp.getAnhChinh() == null || sp.getAnhChinh().trim().isEmpty()) {
            return;
        }
        if (!isImageFileExists(webappRoot, sp.getAnhChinh())) {
            // File vật lý trên đĩa không còn -> Xóa trong DB và xóa trên object
            LOGGER.info(String.format("[IMG-SYNC] Phát hiện ảnh bị xóa trên đĩa cho SP#%d (%s) -> Xóa khỏi DB và web.", sp.getMaSanPham(), sp.getAnhChinh()));
            new ProductDAO().deleteProductImage(sp.getMaSanPham());
            sp.setAnhChinh("");
        }
    }
}
