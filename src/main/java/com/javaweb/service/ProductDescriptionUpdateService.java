package com.javaweb.service;

import com.javaweb.connect.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Service chuẩn hóa và cập nhật tự động mô tả chi tiết sản phẩm (3 câu kỹ thuật thực chiến)
 * liên kết trực tiếp và đồng bộ 100% trong Database (Bảng SAN_PHAM.MoTa & SAN_PHAM.DacTinhThucChien).
 */
public class ProductDescriptionUpdateService {

    private static final Logger LOGGER = Logger.getLogger(ProductDescriptionUpdateService.class.getName());

    /**
     * Sinh mô tả 3 câu kỹ thuật chi tiết dựa trên thông số nếu sản phẩm chưa có trong danh sách định sẵn.
     */
    public static String generateThreeSentenceDescription(String tenSanPham, String thuongHieu, String loaiVot, String doCung, String chatLieu, String trongLuong) {
        if (tenSanPham != null) {
            String trimmedName = tenSanPham.trim();
            String combatDesc = ProductCombatDescriptionsData.getDescription(trimmedName);
            if (combatDesc != null) {
                return combatDesc;
            }
        }

        String brand = (thuongHieu != null && !thuongHieu.trim().isEmpty()) ? thuongHieu.trim() : "chính hãng";
        String style = (loaiVot != null && !loaiVot.trim().isEmpty()) ? loaiVot.trim() : "công thủ toàn diện";
        String stiff = (doCung != null && !doCung.trim().isEmpty()) ? doCung.trim() : "trung bình";
        String mat   = (chatLieu != null && !chatLieu.trim().isEmpty()) ? chatLieu.trim() : "Carbon Fiber Nano Pro";
        String wt    = (trongLuong != null && !trongLuong.trim().isEmpty()) ? trongLuong.trim() : "4U (80-84g)";

        // Câu 1: Vật liệu & Công nghệ khung
        String sentence1 = String.format("Khung vợt %s %s được đúc từ sợi than chì %s cao cấp với cấu trúc khí động học xé gió, gia tăng độ cứng vững và độ ổn định vung vợt tuyệt đối.",
                brand, (tenSanPham != null ? tenSanPham : ""), mat);

        // Câu 2: Lối chơi & Đối tượng
        String sentence2 = String.format("Trọng lượng tiêu chuẩn %s kết hợp đũa vợt có độ cứng %s hỗ trợ đắc lực cho lối đánh %s, bộc phát uy lực đập cầu smash mạnh mẽ và phản tạt tì đè thoát cầu sắc bén.",
                wt, stiff, style.toLowerCase());

        // Câu 3: Trải nghiệm thực chiến & âm thanh
        String sentence3 = "Trục vợt hấp thụ triệt để rung chấn kết hợp khả năng chịu mức căng cước thi đấu lên đến 30 lbs, mang lại cảm giác tiếp xúc cầu êm ái, đầm tay và tiếng nổ cầu giòn tan đầy uy lực.";

        return sentence1 + " " + sentence2 + " " + sentence3;
    }

    /**
     * Đóng tài nguyên an toàn không ném ngoại lệ
     */
    private static void closeQuietly(AutoCloseable resource) {
        if (resource != null) {
            try {
                resource.close();
            } catch (Exception ignored) {
            }
        }
    }

    /**
     * Cập nhật toàn bộ mô tả & đặc tính thực chiến 3 câu vào Database cho tất cả sản phẩm trong bảng SAN_PHAM.
     */
    public static int syncProductDescriptionsToDatabase() {
        int updatedCount = 0;
        String selectSql = "SELECT MaSanPham, TenSanPham, MoTa, DacTinhThucChien, ThuongHieu, LoaiVot, DoCung, ChatLieu, TrongLuong FROM SAN_PHAM";
        String updateSql = "UPDATE SAN_PHAM SET DacTinhThucChien = ?, MoTa = ? WHERE MaSanPham = ?";

        Connection conn = null;
        Statement stmtAlter = null;
        Statement stmt = null;
        ResultSet rs = null;
        PreparedStatement psUpdate = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) {
                LOGGER.warning("ProductDescriptionUpdateService: Unable to obtain Database Connection.");
                return 0;
            }

            // Đảm bảo cột DacTinhThucChien tồn tại trong CSDL
            try {
                stmtAlter = conn.createStatement();
                stmtAlter.execute("IF NOT EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('SAN_PHAM') AND name = 'DacTinhThucChien') " +
                                  "ALTER TABLE SAN_PHAM ADD DacTinhThucChien NVARCHAR(MAX)");
            } catch (Exception e) {
                LOGGER.log(Level.FINE, "DacTinhThucChien column check notice: " + e.getMessage());
            }

            stmt = conn.createStatement();
            rs = stmt.executeQuery(selectSql);
            psUpdate = conn.prepareStatement(updateSql);

            while (rs.next()) {
                int id = rs.getInt("MaSanPham");
                String name = rs.getString("TenSanPham");
                String currentDesc = rs.getString("MoTa");
                String currentCombat = null;
                try {
                    currentCombat = rs.getString("DacTinhThucChien");
                } catch (Exception ignored) {
                }
                String brand = rs.getString("ThuongHieu");
                String style = rs.getString("LoaiVot");
                String stiff = rs.getString("DoCung");
                String mat = rs.getString("ChatLieu");
                String wt = rs.getString("TrongLuong");

                String richCombat = generateThreeSentenceDescription(name, brand, style, stiff, mat, wt);
                boolean needsCombatUpdate = (currentCombat == null || !currentCombat.trim().equals(richCombat));
                boolean needsDescUpdate = (currentDesc == null || currentDesc.trim().length() < 50 || currentDesc.contains("Vợt cầu lông cao cấp"));

                if (needsCombatUpdate || needsDescUpdate) {
                    String richDesc = (currentDesc != null && currentDesc.trim().length() >= 50 && !currentDesc.contains("Vợt cầu lông cao cấp")) 
                                      ? currentDesc 
                                      : richCombat;

                    psUpdate.setString(1, richCombat);
                    psUpdate.setString(2, richDesc);
                    psUpdate.setInt(3, id);
                    psUpdate.addBatch();
                    updatedCount++;
                }
            }

            if (updatedCount > 0) {
                psUpdate.executeBatch();
                LOGGER.info("ProductDescriptionUpdateService: Successfully synchronized " + updatedCount + " product DacTinhThucChien records in SAN_PHAM.");
            } else {
                LOGGER.info("ProductDescriptionUpdateService: All product combat descriptions are already up to date.");
            }

        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "ProductDescriptionUpdateService: Failed to update product descriptions: " + e.getMessage(), e);
        } finally {
            closeQuietly(rs);
            closeQuietly(stmt);
            closeQuietly(stmtAlter);
            closeQuietly(psUpdate);
            closeQuietly(conn);
        }

        return updatedCount;
    }

    public static void main(String[] args) {
        LOGGER.info("Starting Product Description Sync Service...");
        int count = syncProductDescriptionsToDatabase();
        LOGGER.info("Finished! Synchronized " + count + " products.");
    }
}
