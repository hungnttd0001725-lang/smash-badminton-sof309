package com.javaweb.servlet;

import com.javaweb.dao.ReviewDAO;
import com.javaweb.model.DanhGia;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * FR-22: Gửi đánh giá sản phẩm
 */
@WebServlet(name = "ReviewServlet", urlPatterns = {"/review"})
public class ReviewServlet extends HttpServlet {
    private ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung user = session != null ? (NguoiDung) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Validate CSRF Token
        String sessionCsrf = (String) session.getAttribute("csrfToken");
        String requestCsrf = request.getParameter("csrfToken");
        if (sessionCsrf != null && (requestCsrf == null || !sessionCsrf.equals(requestCsrf))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
            return;
        }

        String productIdStr = request.getParameter("productId");

        try {
            int productId = Integer.parseInt(productIdStr);
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");
            
            if (!com.javaweb.utils.ValidationUtils.isValidRating(rating)) {
                response.sendRedirect(request.getContextPath() + "/product/detail?id=" + productId + "&error=rating");
                return;
            }

            // Kiểm tra xem đã mua hàng và giao thành công chưa
            if (!reviewDAO.canUserReview(user.getMaNguoiDung(), productId)) {
                response.sendRedirect(request.getContextPath() + "/product/detail?id=" + productId + "&error=not_purchased");
                return;
            }

            // Kiểm tra xem đã từng đánh giá sản phẩm này chưa (chống spam/flooding)
            if (reviewDAO.hasUserReviewed(user.getMaNguoiDung(), productId)) {
                response.sendRedirect(request.getContextPath() + "/product/detail?id=" + productId + "&error=already_reviewed");
                return;
            }

            // Phòng thủ Stored XSS: Làm sạch HTML và giới hạn tối đa 1000 ký tự
            String sanitizedComment = com.javaweb.utils.ValidationUtils.sanitizePlainText(comment, 1000);
            sanitizedComment = com.javaweb.utils.ValidationUtils.escapeHtml(sanitizedComment);

            DanhGia dg = new DanhGia();
            dg.setMaNguoiDung(user.getMaNguoiDung());
            dg.setMaSanPham(productId);
            dg.setSoDiemDanhGia(rating);
            dg.setBinhLuan(sanitizedComment);

            boolean success = reviewDAO.insertReview(dg);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/product/detail?id=" + productId + "&message=review_success");
            } else {
                response.sendRedirect(request.getContextPath() + "/product/detail?id=" + productId + "&error=review_failed");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}
