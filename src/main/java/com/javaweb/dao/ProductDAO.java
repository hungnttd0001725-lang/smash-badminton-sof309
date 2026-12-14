package com.javaweb.dao;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.SanPham;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {
    private static final Logger LOGGER = Logger.getLogger(ProductDAO.class.getName());


    /** Hàm helper trích xuất SanPham từ ResultSet và lấy luôn đường dẫn ảnh chính (hỗ trợ JOIN chống N+1) */
    private SanPham extractProduct(ResultSet rs) throws Exception {
        SanPham sp = new SanPham();
        sp.setMaSanPham(rs.getInt("MaSanPham"));
        sp.setMaDanhMuc(rs.getInt("MaDanhMuc"));
        sp.setTenSanPham(rs.getString("TenSanPham"));
        sp.setMoTa(rs.getString("MoTa"));
        try { sp.setDacTinhThucChien(rs.getString("DacTinhThucChien")); } catch (Exception ignored) {}
        sp.setGia(rs.getBigDecimal("Gia"));
        sp.setSoLuongTon(rs.getInt("SoLuongTon"));
        sp.setNgayCapNhat(rs.getTimestamp("NgayCapNhat"));
        
        try { sp.setThuongHieu(rs.getString("ThuongHieu")); } catch (Exception ignored) {}
        try { sp.setLoaiVot(rs.getString("LoaiVot")); } catch (Exception ignored) {}
        try { sp.setDoCung(rs.getString("DoCung")); } catch (Exception ignored) {}
        try { sp.setChatLieu(rs.getString("ChatLieu")); } catch (Exception ignored) {}
        try { sp.setTrongLuong(rs.getString("TrongLuong")); } catch (Exception ignored) {}
        try { sp.setTrangThai(rs.getString("TrangThai")); } catch (Exception ignored) {}
        try { sp.setTenDanhMuc(rs.getString("TenDanhMuc")); } catch (Exception ignored) {}

        // Kiểm tra xem DuongDanAnh đã được join sẵn từ query chưa (chống N+1 query)
        String joinedImg = null;
        try {
            joinedImg = rs.getString("DuongDanAnh");
        } catch (Exception ignored) {}

        if (joinedImg != null) {
            sp.setAnhChinh(joinedImg);
        } else {
            // Fallback truy vấn riêng chỉ khi query gốc chưa join ảnh
            String imgQuery = "SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = ? ORDER BY LaAnhChinh DESC, MaHinhAnh ASC";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement psImg = conn.prepareStatement(imgQuery)) {
                psImg.setInt(1, sp.getMaSanPham());
                try (ResultSet rsImg = psImg.executeQuery()) {
                    if (rsImg.next()) {
                        sp.setAnhChinh(rsImg.getString("DuongDanAnh"));
                    } else {
                        sp.setAnhChinh("");
                    }
                }
            } catch (Exception e) {
                LOGGER.log(Level.WARNING, "Lỗi lấy ảnh sản phẩm id=" + sp.getMaSanPham(), e);
                sp.setAnhChinh("");
            }
        }
        // Tự động kiểm tra: nếu file trên đĩa đã bị xóa -> xóa lun trong DB và gán sp.anhChinh = ""
        com.javaweb.service.ProductImageSyncService.cleanIfFileDeleted(sp, com.javaweb.service.ProductImageSyncService.getWebappRoot());

        return sp;
    }

    public List<SanPham> getAllProducts() {
        List<SanPham> list = new ArrayList<>();
        String query = "SELECT sp.*, dm.TenDanhMuc, img.DuongDanAnh FROM SAN_PHAM sp " +
                       "LEFT JOIN DANH_MUC dm ON sp.MaDanhMuc = dm.MaDanhMuc " +
                       "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = sp.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img " +
                       "ORDER BY sp.MaSanPham ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractProduct(rs));
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /** FR-08, FR-09: Phân trang và Lọc sản phẩm */
    public List<SanPham> getProductsWithFilter(int maDanhMuc, String thuongHieu, double minPrice, double maxPrice, String loaiVot, String sort, int page, int pageSize) {
        List<SanPham> list = new ArrayList<>();
        StringBuilder query = new StringBuilder(
            "SELECT sp.*, img.DuongDanAnh FROM SAN_PHAM sp " +
            "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = sp.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img " +
            "WHERE (sp.TrangThai = 'Active' OR sp.TrangThai IS NULL) "
        );
        
        if (maDanhMuc > 0) query.append(" AND sp.MaDanhMuc = ? ");
        if (thuongHieu != null && !thuongHieu.isEmpty()) query.append(" AND sp.ThuongHieu = ? ");
        boolean customLoaiVot = false;
        if (loaiVot != null && !loaiVot.isEmpty()) {
            if ("Tấn công".equalsIgnoreCase(loaiVot) || "Thiên công".equalsIgnoreCase(loaiVot)) {
                query.append(" AND (sp.LoaiVot = N'Tấn công' OR sp.LoaiVot = N'Thiên công' OR sp.LoaiVot LIKE N'%công%') ");
                customLoaiVot = true;
            } else if ("Phòng thủ".equalsIgnoreCase(loaiVot) || "Thiên thủ".equalsIgnoreCase(loaiVot)) {
                query.append(" AND (sp.LoaiVot = N'Phòng thủ' OR sp.LoaiVot = N'Thiên thủ' OR sp.LoaiVot LIKE N'%thủ%') ");
                customLoaiVot = true;
            } else if ("Cân bằng".equalsIgnoreCase(loaiVot)) {
                query.append(" AND (sp.LoaiVot = N'Cân bằng' OR sp.LoaiVot LIKE N'%bằng%') ");
                customLoaiVot = true;
            } else {
                query.append(" AND sp.LoaiVot = ? ");
            }
        }
        if (maxPrice > 0) query.append(" AND sp.Gia BETWEEN ? AND ? ");

        if ("price_asc".equals(sort)) query.append(" ORDER BY sp.Gia ASC ");
        else if ("price_desc".equals(sort)) query.append(" ORDER BY sp.Gia DESC ");
        else if ("banchay".equals(sort)) query.append(" ORDER BY (SELECT ISNULL(SUM(SoLuong), 0) FROM CHI_TIET_DON_HANG ctdh WHERE ctdh.MaSanPham = sp.MaSanPham) DESC ");
        else if ("discount".equals(sort) || "khuyenmai".equals(sort)) query.append(" ORDER BY sp.Gia ASC, sp.NgayCapNhat DESC ");
        else query.append(" ORDER BY sp.NgayCapNhat DESC ");

        // Phân trang SQL Server
        query.append(" OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query.toString())) {
            
            int paramIndex = 1;
            if (maDanhMuc > 0) ps.setInt(paramIndex++, maDanhMuc);
            if (thuongHieu != null && !thuongHieu.isEmpty()) ps.setString(paramIndex++, thuongHieu);
            if (loaiVot != null && !loaiVot.isEmpty() && !customLoaiVot) ps.setString(paramIndex++, loaiVot);
            if (maxPrice > 0) {
                ps.setDouble(paramIndex++, minPrice);
                ps.setDouble(paramIndex++, maxPrice);
            }
            
            ps.setInt(paramIndex++, (page - 1) * pageSize);
            ps.setInt(paramIndex++, pageSize);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractProduct(rs));
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /** Đếm tổng số sản phẩm theo filter (dùng cho phân trang) */
    public int countProductsWithFilter(int maDanhMuc, String thuongHieu, double minPrice, double maxPrice, String loaiVot) {
        StringBuilder query = new StringBuilder("SELECT COUNT(*) FROM SAN_PHAM WHERE (TrangThai = 'Active' OR TrangThai IS NULL) ");
        
        if (maDanhMuc > 0) query.append(" AND MaDanhMuc = ? ");
        if (thuongHieu != null && !thuongHieu.isEmpty()) query.append(" AND ThuongHieu = ? ");
        boolean customLoaiVot = false;
        if (loaiVot != null && !loaiVot.isEmpty()) {
            if ("Tấn công".equalsIgnoreCase(loaiVot) || "Thiên công".equalsIgnoreCase(loaiVot)) {
                query.append(" AND (LoaiVot = N'Tấn công' OR LoaiVot = N'Thiên công' OR LoaiVot LIKE N'%công%') ");
                customLoaiVot = true;
            } else if ("Phòng thủ".equalsIgnoreCase(loaiVot) || "Thiên thủ".equalsIgnoreCase(loaiVot)) {
                query.append(" AND (LoaiVot = N'Phòng thủ' OR LoaiVot = N'Thiên thủ' OR LoaiVot LIKE N'%thủ%') ");
                customLoaiVot = true;
            } else if ("Cân bằng".equalsIgnoreCase(loaiVot)) {
                query.append(" AND (LoaiVot = N'Cân bằng' OR LoaiVot LIKE N'%bằng%') ");
                customLoaiVot = true;
            } else {
                query.append(" AND LoaiVot = ? ");
            }
        }
        if (maxPrice > 0) query.append(" AND Gia BETWEEN ? AND ? ");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query.toString())) {
            
            int paramIndex = 1;
            if (maDanhMuc > 0) ps.setInt(paramIndex++, maDanhMuc);
            if (thuongHieu != null && !thuongHieu.isEmpty()) ps.setString(paramIndex++, thuongHieu);
            if (loaiVot != null && !loaiVot.isEmpty() && !customLoaiVot) ps.setString(paramIndex++, loaiVot);
            if (maxPrice > 0) {
                ps.setDouble(paramIndex++, minPrice);
                ps.setDouble(paramIndex++, maxPrice);
            }
            
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return 0;
    }

    /**
     * Tự động tìm khoảng giá MIN - MAX của toàn bộ sản phẩm thực tế trong CSDL
     * @return mảng 2 phần tử: [0] = MinGia, [1] = MaxGia
     */
    public double[] getMinMaxProductPrice() {
        double[] range = new double[]{200000.0, 6000000.0};
        String query = "SELECT ISNULL(MIN(Gia), 200000) AS MinGia, ISNULL(MAX(Gia), 6000000) AS MaxGia " +
                       "FROM SAN_PHAM WHERE (TrangThai = 'Active' OR TrangThai IS NULL)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                double min = rs.getDouble("MinGia");
                double max = rs.getDouble("MaxGia");
                if (max > 0) {
                    range[0] = min;
                    range[1] = Math.max(min, max);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return range;
    }

    public SanPham getProductById(int id) {
        String query = "SELECT sp.*, dm.TenDanhMuc, img.DuongDanAnh FROM SAN_PHAM sp " +
                       "LEFT JOIN DANH_MUC dm ON sp.MaDanhMuc = dm.MaDanhMuc " +
                       "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = sp.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img " +
                       "WHERE sp.MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return extractProduct(rs);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    /** FR-13: Lấy sản phẩm liên quan (cùng danh mục, trừ sản phẩm hiện tại) */
    public List<SanPham> getRelatedProducts(int maDanhMuc, int maSanPhamExclude) {
        List<SanPham> list = new ArrayList<>();
        String query = "SELECT TOP 4 sp.*, img.DuongDanAnh FROM SAN_PHAM sp " +
                       "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = sp.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img " +
                       "WHERE sp.MaDanhMuc = ? AND sp.MaSanPham != ? AND (sp.TrangThai = 'Active' OR sp.TrangThai IS NULL)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maDanhMuc);
            ps.setInt(2, maSanPhamExclude);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractProduct(rs));
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    public List<SanPham> searchProducts(String keyword) {
        List<SanPham> list = new ArrayList<>();
        String query = "SELECT sp.*, img.DuongDanAnh FROM SAN_PHAM sp " +
                       "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = sp.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img " +
                       "WHERE (sp.TenSanPham LIKE ? OR sp.ThuongHieu LIKE ?) AND (sp.TrangThai = 'Active' OR sp.TrangThai IS NULL)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            String pattern = "%" + keyword + "%";
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractProduct(rs));
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    public int insertProduct(SanPham sp) {
        String query = "INSERT INTO SAN_PHAM (MaDanhMuc, TenSanPham, MoTa, DacTinhThucChien, Gia, SoLuongTon, ThuongHieu, LoaiVot, DoCung, ChatLieu, TrongLuong, TrangThai) " +
                       "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query, java.sql.Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, sp.getMaDanhMuc());
            ps.setString(2, sp.getTenSanPham());
            ps.setString(3, sp.getMoTa());
            ps.setString(4, sp.getDacTinhThucChien() != null ? sp.getDacTinhThucChien() : sp.getMoTa());
            ps.setBigDecimal(5, sp.getGia());
            ps.setInt(6, sp.getSoLuongTon());
            ps.setString(7, sp.getThuongHieu());
            ps.setString(8, sp.getLoaiVot());
            ps.setString(9, sp.getDoCung());
            ps.setString(10, sp.getChatLieu());
            ps.setString(11, sp.getTrongLuong());
            ps.setString(12, sp.getTrangThai() != null ? sp.getTrangThai() : "Active");
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return -1;
    }

    public boolean insertProductImage(int maSanPham, String imagePath) {
        String query = "INSERT INTO HINH_ANH_SAN_PHAM (MaSanPham, DuongDanAnh, LaAnhChinh) VALUES (?, ?, 1)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maSanPham);
            ps.setString(2, imagePath);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    private static volatile boolean columnTypeChecked = false;
    private static void ensureUnicodeColumn(Connection conn) {
        if (!columnTypeChecked) {
            synchronized (ProductDAO.class) {
                if (!columnTypeChecked) {
                    try (PreparedStatement ps = conn.prepareStatement(
                            "ALTER TABLE HINH_ANH_SAN_PHAM ALTER COLUMN DuongDanAnh NVARCHAR(500) NOT NULL")) {
                        ps.executeUpdate();
                    } catch (Exception ignored) {}
                    columnTypeChecked = true;
                }
            }
        }
    }

    public boolean updateProductImage(int maSanPham, String imagePath) {
        // XÓA TẤT CẢ ảnh cũ trước, sau đó INSERT mới trong 1 Transaction — tránh duplicate và mất ảnh
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ensureUnicodeColumn(conn);
            conn.setAutoCommit(false);

            // Bước 1: Xóa tất cả ảnh cũ của sản phẩm này
            String deleteQuery = "DELETE FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = ?";
            try (PreparedStatement psDelete = conn.prepareStatement(deleteQuery)) {
                psDelete.setInt(1, maSanPham);
                psDelete.executeUpdate();
            }

            // Bước 2: Insert record mới với đường dẫn đúng
            String insertQuery = "INSERT INTO HINH_ANH_SAN_PHAM (MaSanPham, DuongDanAnh, LaAnhChinh) VALUES (?, ?, 1)";
            boolean ok = false;
            try (PreparedStatement psInsert = conn.prepareStatement(insertQuery)) {
                psInsert.setInt(1, maSanPham);
                psInsert.setString(2, imagePath);
                ok = psInsert.executeUpdate() > 0;
            }

            conn.commit();
            LOGGER.log(Level.INFO, "[IMG] updateProductImage id={0} path={1} => {2}", new Object[]{maSanPham, imagePath, ok});
            return ok;
        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (Exception ignored) {}
            }
            LOGGER.log(Level.SEVERE, "[IMG] Lỗi updateProductImage: " + e.getMessage(), e);
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); conn.close(); } catch (Exception ignored) {}
            }
        }
        return false;
    }

    public boolean deleteProductImage(int maSanPham) {
        String query = "DELETE FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maSanPham);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean deleteProductImageByPath(String path) {
        String query = "DELETE FROM HINH_ANH_SAN_PHAM WHERE DuongDanAnh = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, path);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean updateProduct(SanPham sp) {
        String query = "UPDATE SAN_PHAM SET MaDanhMuc = ?, TenSanPham = ?, MoTa = ?, DacTinhThucChien = ?, Gia = ?, SoLuongTon = ?, " +
                       "ThuongHieu = ?, LoaiVot = ?, DoCung = ?, ChatLieu = ?, TrongLuong = ?, TrangThai = ? " +
                       "WHERE MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, sp.getMaDanhMuc());
            ps.setString(2, sp.getTenSanPham());
            ps.setString(3, sp.getMoTa());
            ps.setString(4, sp.getDacTinhThucChien() != null ? sp.getDacTinhThucChien() : sp.getMoTa());
            ps.setBigDecimal(5, sp.getGia());
            ps.setInt(6, sp.getSoLuongTon());
            ps.setString(7, sp.getThuongHieu());
            ps.setString(8, sp.getLoaiVot());
            ps.setString(9, sp.getDoCung());
            ps.setString(10, sp.getChatLieu());
            ps.setString(11, sp.getTrongLuong());
            ps.setString(12, sp.getTrangThai() != null ? sp.getTrangThai() : "Active");
            ps.setInt(13, sp.getMaSanPham());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean deleteProduct(int id) {
        // Thay vì xóa cứng, ta chuyển trạng thái thành Inactive để không mất lịch sử đơn hàng
        String query = "UPDATE SAN_PHAM SET TrangThai = 'Inactive' WHERE MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean activateProduct(int id) {
        String query = "UPDATE SAN_PHAM SET TrangThai = 'Active' WHERE MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }
}
