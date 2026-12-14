package com.javaweb.servlet;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * NewsletterServlet - Xử lý đăng ký nhận bản tin.
 * Tặng mã giảm giá cố định SMASH10 (10%) cho đơn hàng đầu tiên.
 * Mã này được đảm bảo tồn tại trong DB với SoLuongDung = 9999 (nhiều lượt dùng).
 */
@WebServlet(name = "NewsletterServlet", urlPatterns = {"/newsletter"})
public class NewsletterServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(NewsletterServlet.class.getName());


    // Mã giảm giá cố định 10% cho newsletter
    private static final String NEWSLETTER_CODE = "SMASH10";
    private static final double DISCOUNT_VALUE = 10.0; // 10%

    @Override
    public void init() throws ServletException {
        super.init();
        // Đảm bảo mã giảm giá tồn tại khi server khởi động
        ensureNewsletterDiscountExists();
    }

    /**
     * Tạo hoặc đảm bảo mã SMASH10 tồn tại trong bảng MA_GIAM_GIA.
     * Nếu mã chưa tồn tại → INSERT mới. Nếu đã tồn tại → bỏ qua.
     */
    private void ensureNewsletterDiscountExists() {
        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) return;

            // Kiểm tra mã đã tồn tại chưa
            String checkSql = "SELECT COUNT(*) FROM MA_GIAM_GIA WHERE MaCode = ?";
            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setString(1, NEWSLETTER_CODE);
                ResultSet rs = ps.executeQuery();
                if (rs.next() && rs.getInt(1) > 0) {
                    // Đã tồn tại → không cần INSERT
                    return;
                }
            }

            // Chưa tồn tại → INSERT mã mới với 9999 lượt dùng, hết hạn 31/12/2099
            String insertSql = "INSERT INTO MA_GIAM_GIA (MaCode, GiaTriGiam, NgayHetHan, SoLuongDung) " +
                               "VALUES (?, ?, '2099-12-31 23:59:59', 9999)";
            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setString(1, NEWSLETTER_CODE);
                ps.setDouble(2, DISCOUNT_VALUE);
                ps.executeUpdate();
                LOGGER.log(Level.INFO, String.valueOf("[NewsletterServlet] Đã tạo mã giảm giá: " + NEWSLETTER_CODE));
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "[NewsletterServlet] Không thể tạo mã giảm giá: ", e);
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        String email = request.getParameter("email");
        if (!com.javaweb.utils.ValidationUtils.isValidEmail(email)) {
            out.print("{\"success\": false, \"message\": \"Vui lòng nhập địa chỉ email hợp lệ (Ví dụ: name@example.com).\"}");
            return;
        }

        // Đảm bảo mã tồn tại trong DB (gọi lại để chắc chắn)
        ensureNewsletterDiscountExists();

        // Luôn trả về thành công với mã cố định SMASH10
        String successMsg = "Đăng ký thành công! Mã giảm 10% của bạn: " + NEWSLETTER_CODE;
        out.print("{\"success\": true, \"code\": \"" + NEWSLETTER_CODE + "\", \"message\": \"" + successMsg + "\"}");
    }
}
