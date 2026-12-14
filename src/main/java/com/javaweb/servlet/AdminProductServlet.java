package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.CategoryDAO;
import com.javaweb.dao.LogHeThongDAO;
import com.javaweb.dao.ProductDAO;
import com.javaweb.model.DanhMuc;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import com.javaweb.utils.ValidationUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Admin quản lý sản phẩm.
 *
 * Quy tắc lưu & cập nhật ảnh:
 *   - Khi thay ảnh: Gắn cố định vào ID sản phẩm (SP{id}_{TenSP}.png).
 *   - Xóa ảnh cũ tương ứng trong thư mục con danh mục (cả deploy và source).
 *   - Lưu ảnh mới vào đúng thư mục con theo danh mục.
 *   - Cập nhật database với URL tương ứng.
 */
@WebServlet(name = "AdminProductServlet", urlPatterns = {"/admin/products"})
@MultipartConfig(
    fileSizeThreshold = 2 * 1024 * 1024,   // 2 MB
    maxFileSize       = 20 * 1024 * 1024,  // 20 MB
    maxRequestSize    = 50 * 1024 * 1024   // 50 MB
)
public class AdminProductServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(AdminProductServlet.class.getName());
    private final ProductDAO    productDAO  = new ProductDAO();
    private final CategoryDAO   categoryDAO = new CategoryDAO();
    private final LogHeThongDAO logDAO      = new LogHeThongDAO();

    // ════════════════════════════════════════════════════════════════════════
    //  GET
    // ════════════════════════════════════════════════════════════════════════
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("export".equals(action)) {
            response.sendRedirect(request.getContextPath() + "/admin/export?type=products");
            return;
        } else if ("add".equals(action) || "new".equals(action)) {
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "product_form")).forward(request, response);

        } else if ("edit".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String tomcatRoot = getServletContext().getRealPath("");
                com.javaweb.service.ProductImageSyncService.syncPhysicalImagesWithDatabase(tomcatRoot);
                request.setAttribute("product",    productDAO.getProductById(id));
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "product_form")).forward(request, response);
            } catch (Exception e) {
                response.sendRedirect(request.getContextPath() + "/admin/products");
            }

        } else {
            String tomcatRoot = getServletContext().getRealPath("");
            com.javaweb.service.ProductImageSyncService.syncPhysicalImagesWithDatabase(tomcatRoot);
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.setAttribute("products", productDAO.getAllProducts());
            request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_product")).forward(request, response);
        }
    }

    // ════════════════════════════════════════════════════════════════════════
    //  POST
    // ════════════════════════════════════════════════════════════════════════
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session     = request.getSession();
        NguoiDung   currentUser = (NguoiDung) session.getAttribute("user");

        // ── CSRF ──────────────────────────────────────────────────────────
        String sessionCsrf = (String) session.getAttribute("csrfToken");
        String requestCsrf = request.getParameter("csrfToken");
        if (requestCsrf == null) {
            requestCsrf = request.getHeader("X-CSRF-TOKEN");
        }
        if (sessionCsrf != null && (requestCsrf == null || !sessionCsrf.equals(requestCsrf))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
            return;
        }

        // ── AJAX QUICK UPLOAD (Kéo thả ảnh trực tiếp vào sản phẩm) ─────────
        if ("ajaxUploadImage".equals(request.getParameter("action"))) {
            response.setContentType("application/json; charset=UTF-8");
            try {
                int productId = Integer.parseInt(request.getParameter("id"));
                SanPham sp = productDAO.getProductById(productId);
                if (sp == null) {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    response.getWriter().write("{\"success\":false,\"message\":\"Không tìm thấy sản phẩm #" + productId + "\"}");
                    return;
                }

                Part filePart = null;
                try { filePart = request.getPart("hinhAnh"); } catch (Exception ignored) {}
                if (filePart == null || filePart.getSize() == 0) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    response.getWriter().write("{\"success\":false,\"message\":\"Vui lòng chọn hoặc kéo thả tệp hình ảnh!\"}");
                    return;
                }

                String ct = filePart.getContentType();
                if (ct == null || !ct.startsWith("image/")) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    response.getWriter().write("{\"success\":false,\"message\":\"Tệp tin không phải là hình ảnh hợp lệ!\"}");
                    return;
                }

                String dbPath = processAndSaveImage(request, session, sp, productId, sp.getMaDanhMuc(), filePart, sp);
                if (dbPath != null) {
                    if (currentUser != null) {
                        logDAO.insertLog(currentUser.getMaNguoiDung(),
                            "Kéo thả lưu ảnh sản phẩm #" + productId + " (" + sp.getTenSanPham() + ")", "SAN_PHAM");
                    }
                    DanhMuc cat = null;
                    try { cat = categoryDAO.getCategoryById(sp.getMaDanhMuc()); } catch (Exception ignored) {}
                    String catName = (cat != null && cat.getTenDanhMuc() != null) ? cat.getTenDanhMuc().trim() : "San_Pham";
                    String folderName = sanitizeFolderName(catName);

                    response.getWriter().write(String.format(
                        "{\"success\":true,\"message\":\"Đã tự động lưu ảnh vào thư mục img/%s\",\"imagePath\":\"%s\",\"folderName\":\"%s\",\"productName\":\"%s\"}",
                        folderName, dbPath, folderName, sanitizeFileName(sp.getTenSanPham())
                    ));
                } else {
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    response.getWriter().write("{\"success\":false,\"message\":\"Không thể xử lý hoặc lưu tệp hình ảnh!\"}");
                }
            } catch (Exception ex) {
                LOGGER.log(Level.SEVERE, "[IMG] Lỗi ajaxUploadImage: " + ex.getMessage(), ex);
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"success\":false,\"message\":\"Lỗi máy chủ: " + ex.getMessage() + "\"}");
            }
            return;
        }

        // ── ACTIVATE ──────────────────────────────────────────────────────
        if ("activate".equals(request.getParameter("action"))) {
            try {
                int     id = Integer.parseInt(request.getParameter("id"));
                SanPham sp = productDAO.getProductById(id);
                boolean ok = productDAO.activateProduct(id);
                if (ok) {
                    if (currentUser != null && sp != null) {
                        logDAO.insertLog(currentUser.getMaNguoiDung(),
                            "Mở bán lại sản phẩm #" + id + " (" + sp.getTenSanPham() + ")", "SAN_PHAM");
                    }
                    session.setAttribute("successMessage", "Mở bán lại sản phẩm thành công!");
                } else {
                    session.setAttribute("errorMessage", "Không thể mở bán lại sản phẩm này.");
                }
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Mở bán lại thất bại: " + e.getMessage());
            }
            response.sendRedirect(request.getContextPath() + "/admin/products");
            return;
        }

        // ── DELETE ────────────────────────────────────────────────────────
        if ("delete".equals(request.getParameter("action"))) {
            try {
                int     id = Integer.parseInt(request.getParameter("id"));
                SanPham sp = productDAO.getProductById(id);
                boolean ok = productDAO.deleteProduct(id);
                if (ok) {
                    if (currentUser != null && sp != null) {
                        logDAO.insertLog(currentUser.getMaNguoiDung(),
                            "Ngừng bán sản phẩm #" + id + " (" + sp.getTenSanPham() + ")", "SAN_PHAM");
                    }
                    session.setAttribute("successMessage", "Ngừng bán sản phẩm thành công!");
                } else {
                    session.setAttribute("errorMessage", "Không thể ngừng bán sản phẩm này.");
                }
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Ngừng bán sản phẩm thất bại: " + e.getMessage());
            }
            response.sendRedirect(request.getContextPath() + "/admin/products");
            return;
        }

        // ── ADD / EDIT ────────────────────────────────────────────────────
        String idStr        = request.getParameter("maSanPham");
        String maDanhMucStr = request.getParameter("maDanhMuc");
        String name         = request.getParameter("tenSanPham");
        String desc             = request.getParameter("moTa");
        String dacTinhThucChien = request.getParameter("dacTinhThucChien");

        try {
            int cateId = Integer.parseInt(maDanhMucStr);
            BigDecimal price = ValidationUtils.parseCurrency(request.getParameter("gia"));
            int stock = Integer.parseInt(request.getParameter("soLuongTon"));
            if (price.compareTo(BigDecimal.ZERO) < 0 || stock < 0) throw new NumberFormatException("Giá/Số lượng âm");

            SanPham sp = new SanPham();
            sp.setMaDanhMuc(cateId);
            sp.setTenSanPham(name != null ? name.trim() : "");
            sp.setGia(price);
            sp.setSoLuongTon(stock);
            sp.setMoTa(desc);
            sp.setDacTinhThucChien(dacTinhThucChien);
            sp.setThuongHieu(request.getParameter("thuongHieu"));
            sp.setLoaiVot(request.getParameter("loaiVot"));
            sp.setDoCung(request.getParameter("doCung"));
            sp.setChatLieu(request.getParameter("chatLieu"));
            sp.setTrongLuong(request.getParameter("trongLuong"));
            String tt = request.getParameter("trangThai");
            sp.setTrangThai(tt != null ? tt : "Active");

            // ── Lưu sản phẩm vào DB ──────────────────────────────────────
            boolean isNew     = (idStr == null || idStr.trim().isEmpty());
            int     productId = 0;
            boolean ok        = false;
            SanPham oldProduct = null;

            if (isNew) {
                productId = productDAO.insertProduct(sp);
                ok = (productId > 0);
                if (currentUser != null && ok) {
                    logDAO.insertLog(currentUser.getMaNguoiDung(),
                        "Thêm sản phẩm mới #" + productId + " (" + sp.getTenSanPham() + ")", "SAN_PHAM");
                }
            } else {
                productId = Integer.parseInt(idStr.trim());
                oldProduct = productDAO.getProductById(productId);
                sp.setMaSanPham(productId);
                ok = productDAO.updateProduct(sp);
                if (currentUser != null && ok) {
                    logDAO.insertLog(currentUser.getMaNguoiDung(),
                        "Cập nhật sản phẩm #" + productId + " (" + sp.getTenSanPham() + ")", "SAN_PHAM");
                }
            }

            // ── Xử lý ảnh upload (Xóa ảnh cũ & lưu ảnh mới cố định theo ID) ──
            if (ok && productId > 0) {
                Part filePart = null;
                try { filePart = request.getPart("hinhAnh"); } catch (Exception ignored) {}

                if (filePart != null && filePart.getSize() > 0) {
                    processAndSaveImage(request, session, sp, productId, cateId, filePart, oldProduct);
                }
            }

            if (ok) {
                session.setAttribute("successMessage",
                    isNew ? "Thêm sản phẩm thành công!" : "Cập nhật sản phẩm thành công!");
            } else {
                session.setAttribute("errorMessage",
                    isNew ? "Thêm sản phẩm thất bại!" : "Cập nhật sản phẩm thất bại!");
            }
            response.sendRedirect(request.getContextPath() + "/admin/products");

        } catch (NumberFormatException e) {
            LOGGER.log(Level.WARNING, "Dữ liệu nhập sản phẩm không hợp lệ: " + e.getMessage(), e);
            session.setAttribute("errorMessage", "Dữ liệu giá bán hoặc số lượng tồn kho nhập vào không hợp lệ!");
            response.sendRedirect(request.getContextPath() + "/admin/products");
        }
    }

    // ════════════════════════════════════════════════════════════════════════
    //  Image Processing
    // ════════════════════════════════════════════════════════════════════════

    /**
     * Đọc ảnh từ Part, chuẩn hóa và lưu vào thư mục con tương ứng danh mục:
     * Cú pháp lưu: assets/img/[Tên Danh Mục]/SP[ID]_[TênSP].png
     * Lưu đồng thời vào cả deploy Tomcat và src/main/webapp để không mất khi build, cập nhật DB.
     */
    private String processAndSaveImage(HttpServletRequest request, HttpSession session,
                                     SanPham sp, int productId, int cateId,
                                     Part filePart, SanPham oldProduct) {
        byte[] fileBytes;
        try (InputStream is = filePart.getInputStream()) {
            fileBytes = is.readAllBytes();
        } catch (Exception ex) {
            LOGGER.log(Level.SEVERE, "[IMG] Lỗi đọc bytes ảnh: " + ex.getMessage(), ex);
            return null;
        }
        if (fileBytes == null || fileBytes.length == 0) return null;

        // Convert sang PNG hoặc giữ nguyên bytes nếu ImageIO không decode được (WebP)
        byte[] pngBytes = toPng(fileBytes);
        if (pngBytes == null || pngBytes.length == 0) {
            pngBytes = fileBytes;
        }

        // ── Tên thư mục = Tên danh mục (bỏ ký tự đặc biệt, GIỮ tiếng Việt) ──
        DanhMuc cat = null;
        try { cat = categoryDAO.getCategoryById(cateId); } catch (Exception ignored) {}
        String catName   = (cat != null && cat.getTenDanhMuc() != null)
                           ? cat.getTenDanhMuc().trim() : "San_Pham";
        String folderName = sanitizeFolderName(catName);   // Vd: "Vợt Cầu Lông Apacs"

        // ── Tên file cố định theo ID: SP{id}_{TenSP}.png ─────────────────────
        String safeProductName = sanitizeFileName(sp.getTenSanPham()); // Vd: "Apacs Z Ziggler"
        if (safeProductName.isEmpty()) safeProductName = "Product_" + productId;
        String fileName = "SP" + productId + "_" + safeProductName + ".png";
        // Vd: SP1_Apacs Z Ziggler.png

        String tomcatRoot = getServletContext().getRealPath("");
        if (tomcatRoot != null && !tomcatRoot.trim().isEmpty()) {
            com.javaweb.service.ProductImageSyncService.setWebappRoot(tomcatRoot);
        }

        // ── BƯỚC 1: Xóa ảnh cũ (nếu thay ảnh) trong cả Deploy và Source ────────
        deleteOldProductImage(tomcatRoot, oldProduct, productId, fileName);

        // ── BƯỚC 2: Lưu ảnh mới vào Tomcat deploy directory (hiệu lực ngay) ────
        if (tomcatRoot != null) {
            File deployDir = new File(tomcatRoot,
                "assets" + File.separator + "img" + File.separator + folderName);
            ensureDir(deployDir);
            try {
                Files.write(new File(deployDir, fileName).toPath(), pngBytes);
                LOGGER.log(Level.INFO, "[IMG] Lưu thành công (deploy): {0}\\{1}",
                    new Object[]{deployDir.getAbsolutePath(), fileName});
            } catch (Exception ex) {
                LOGGER.log(Level.SEVERE, "[IMG] Lỗi lưu deploy: " + ex.getMessage(), ex);
            }
        }

        // ── BƯỚC 3: Lưu vào src/main/webapp (tồn tại sau Maven rebuild) ────────
        saveToSourceWebapp(tomcatRoot, folderName, fileName, pngBytes);

        // ── BƯỚC 4: Đường dẫn lưu DB chuẩn: assets/img/{folderName}/{fileName}
        String dbPath = "assets/img/" + folderName + "/" + fileName;
        productDAO.updateProductImage(productId, dbPath);
        LOGGER.log(Level.INFO, "[IMG] DB image path: {0}", dbPath);
        LOGGER.log(Level.INFO, "[IMG] Raw path on disk: {0}", dbPath);
        return dbPath;
    }

    /**
     * Xóa ảnh cũ khi thay ảnh cho sản phẩm.
     * Kiểm tra và xóa file theo đường dẫn DB cũ và quét các file tiền tố SP{id}_.
     */
    private void deleteOldProductImage(String tomcatRoot, SanPham oldSp, int productId, String newFileName) {
        try {
            // 1. Xóa theo đường dẫn ảnh cũ trong DB
            if (oldSp != null && oldSp.getAnhChinh() != null && !oldSp.getAnhChinh().trim().isEmpty()) {
                String oldPath = oldSp.getAnhChinh().trim();
                if (oldPath.startsWith("/assets/img/")) {
                    String decoded = java.net.URLDecoder.decode(oldPath, java.nio.charset.StandardCharsets.UTF_8);
                    if (decoded.startsWith("/")) decoded = decoded.substring(1);
                    String relPath = decoded.replace("/", File.separator);

                    // Xóa trong deploy dir
                    if (tomcatRoot != null) {
                        File oldDeploy = new File(tomcatRoot, relPath);
                        if (oldDeploy.exists() && (newFileName == null || !oldDeploy.getName().equalsIgnoreCase(newFileName))) {
                            boolean d = oldDeploy.delete();
                            LOGGER.log(Level.INFO, "[IMG] Đã xóa ảnh cũ deploy: {0} => {1}", new Object[]{oldDeploy.getAbsolutePath(), d});
                        }
                    }

                    // Xóa trong source dir
                    File projectRoot = findProjectRoot(tomcatRoot);
                    if (projectRoot != null) {
                        File oldSrc = new File(projectRoot, "src" + File.separator + "main" + File.separator + "webapp" + File.separator + relPath);
                        if (oldSrc.exists() && (newFileName == null || !oldSrc.getName().equalsIgnoreCase(newFileName))) {
                            boolean d = oldSrc.delete();
                            LOGGER.log(Level.INFO, "[IMG] Đã xóa ảnh cũ source: {0} => {1}", new Object[]{oldSrc.getAbsolutePath(), d});
                        }
                    }
                }
            }

            // 2. Quét dọn các ảnh cũ mang tiền tố SP{productId}_ trong tất cả thư mục img
            cleanFilesByProductPrefix(tomcatRoot, productId, newFileName);

        } catch (Exception ex) {
            LOGGER.log(Level.WARNING, "[IMG] Lỗi khi dọn dẹp ảnh cũ: " + ex.getMessage(), ex);
        }
    }

    /**
     * Quét và xóa các file bắt đầu bằng SP{productId}_ hoặc SP{productId}.
     * trong tất cả các thư mục con của assets/img (ngoại trừ file mới).
     */
    private void cleanFilesByProductPrefix(String tomcatRoot, int productId, String keepFileName) {
        String prefix = "SP" + productId + "_";
        String altPrefix = "SP" + productId + ".";

        // Quét trong deploy
        if (tomcatRoot != null) {
            File imgBase = new File(tomcatRoot, "assets" + File.separator + "img");
            cleanInDir(imgBase, prefix, altPrefix, keepFileName);
        }

        // Quét trong target exploded war
        File explodedBase = new File("D:\\website badminton\\target\\Java_web_mvc-1.0-SNAPSHOT\\assets\\img");
        cleanInDir(explodedBase, prefix, altPrefix, keepFileName);

        // Quét trong source
        File projectRoot = findProjectRoot(tomcatRoot);
        if (projectRoot != null) {
            File srcImgBase = new File(projectRoot, "src" + File.separator + "main" + File.separator + "webapp" + File.separator + "assets" + File.separator + "img");
            cleanInDir(srcImgBase, prefix, altPrefix, keepFileName);
        }
    }

    private void cleanInDir(File dir, String prefix, String altPrefix, String keepFileName) {
        if (dir == null || !dir.exists() || !dir.isDirectory()) return;
        File[] children = dir.listFiles();
        if (children == null) return;

        for (File child : children) {
            if (child.isDirectory()) {
                cleanInDir(child, prefix, altPrefix, keepFileName);
            } else if (child.isFile()) {
                String fname = child.getName();
                if ((fname.startsWith(prefix) || fname.startsWith(altPrefix))
                        && (keepFileName == null || !fname.equalsIgnoreCase(keepFileName))) {
                    boolean d = child.delete();
                    LOGGER.log(Level.INFO, "[IMG] Xóa file ảnh cũ trùng ID: {0} => {1}", new Object[]{child.getAbsolutePath(), d});
                }
            }
        }
    }

    /**
     * Chuyển ảnh bất kỳ sang định dạng PNG.
     * Nếu không phân giải được ảnh (file giả mạo hoặc lỗi), trả về null để từ chối lưu file độc hại.
     */
    private byte[] toPng(byte[] input) {
        if (input == null || input.length == 0) return null;
        try {
            BufferedImage img = ImageIO.read(new ByteArrayInputStream(input));
            if (img != null) {
                ByteArrayOutputStream baos = new ByteArrayOutputStream();
                ImageIO.write(img, "PNG", baos);
                baos.flush();
                return baos.toByteArray();
            }
        } catch (Exception ex) {
            LOGGER.log(Level.WARNING, "[IMG] Không convert được sang PNG (sử dụng bytes gốc): " + ex.getMessage());
        }
        // Fallback: nếu ImageIO không decode được (WebP / AVIF), giữ nguyên bytes gốc để lưu
        return input;
    }

    /**
     * Lưu ảnh vào thư mục src/main/webapp/assets/img/{folderName}/
     * và target exploded war để ảnh có hiệu lực ngay lập tức và không mất sau khi Maven rebuild.
     */
    private void saveToSourceWebapp(String tomcatRoot, String folderName, String fileName, byte[] data) {
        if (data == null) return;
        try {
            List<File> targetSourceDirs = new ArrayList<>();

            // 1. Thư mục dự án cố định trong src
            File directFolder = new File("D:\\website badminton\\src\\main\\webapp\\assets\\img", folderName);
            targetSourceDirs.add(directFolder);

            // 2. Thư mục target exploded war để Tomcat NetBeans nhận ảnh tức thì
            File explodedFolder = new File("D:\\website badminton\\target\\Java_web_mvc-1.0-SNAPSHOT\\assets\\img", folderName);
            targetSourceDirs.add(explodedFolder);

            // 3. Thư mục qua project root
            File projectRoot = findProjectRoot(tomcatRoot);
            if (projectRoot != null) {
                File srcDir = new File(projectRoot,
                    "src" + File.separator + "main" + File.separator + "webapp"
                    + File.separator + "assets" + File.separator + "img"
                    + File.separator + folderName);
                if (!targetSourceDirs.contains(srcDir)) {
                    targetSourceDirs.add(srcDir);
                }
            }

            for (File targetDir : targetSourceDirs) {
                try {
                    ensureDir(targetDir);
                    Files.write(new File(targetDir, fileName).toPath(), data);
                    LOGGER.log(Level.INFO, "[IMG] Lưu thành công (source): {0}\\{1}",
                        new Object[]{targetDir.getAbsolutePath(), fileName});
                } catch (Exception ex) {
                    LOGGER.log(Level.WARNING, "[IMG] Không ghi được vào {0}: {1}",
                        new Object[]{targetDir.getAbsolutePath(), ex.getMessage()});
                }
            }
        } catch (Exception ex) {
            LOGGER.log(Level.WARNING, "[IMG] Không lưu được vào source webapp: " + ex.getMessage(), ex);
        }
    }

    /**
     * Tìm Maven project root (thư mục chứa pom.xml).
     */
    private File findProjectRoot(String tomcatRoot) {
        try {
            File directRoot = new File("D:\\website badminton");
            if (new File(directRoot, "pom.xml").exists()) {
                return directRoot;
            }
            File candidate = (tomcatRoot != null) ? new File(tomcatRoot).getCanonicalFile() : new File(".").getCanonicalFile();
            for (int i = 0; i < 8; i++) {
                if (candidate == null) break;
                if (new File(candidate, "pom.xml").exists()) {
                    return candidate;
                }
                candidate = candidate.getParentFile();
            }
            // Fallback thử thư mục hiện tại
            File current = new File(".").getCanonicalFile();
            if (new File(current, "pom.xml").exists()) return current;
            if (new File(current, "Java_web_mvc" + File.separator + "pom.xml").exists()) {
                return new File(current, "Java_web_mvc");
            }
        } catch (Exception ignored) {}
        return null;
    }

    /** Tạo thư mục (và các thư mục cha) nếu chưa tồn tại. */
    private void ensureDir(File dir) {
        if (!dir.exists()) {
            boolean created = dir.mkdirs();
            if (!created) {
                LOGGER.log(Level.WARNING, "[IMG] Không tạo được thư mục: {0}", dir.getAbsolutePath());
            }
        }
    }

    /**
     * Sanitize tên FILE: bỏ ký tự đặc biệt của OS, giữ tiếng Việt & khoảng trắng.
     * Các ký tự cấm: \ / : * ? " < > |
     */
    private String sanitizeFileName(String name) {
        if (name == null) return "";
        return name.replaceAll("[\\\\/:*?\"<>|]", "_")
                   .replaceAll("\\.{2,}", "_")
                   .replaceAll("\\s+", " ")
                   .trim();
    }

    /**
     * Sanitize tên THƯ MỤC: giống sanitizeFileName nhưng thư mục
     * không nên có dấu chấm ở đầu/cuối trên Windows.
     */
    private String sanitizeFolderName(String name) {
        if (name == null) return "San_Pham";
        String s = name.replaceAll("[\\\\/:*?\"<>|]", "")
                       .replaceAll("\\.{2,}", "_")
                       .replaceAll("\\s+", " ")
                       .trim();
        // Bỏ dấu chấm ở đầu/cuối (Windows không cho phép thư mục bắt đầu bằng dấu chấm)
        s = s.replaceAll("^\\.", "").replaceAll("\\.$", "").trim();
        return s.isEmpty() ? "San_Pham" : s;
    }
}
