package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.model.SanPham;
import com.javaweb.service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

/**
 * FR-11: Xem chi tiết sản phẩm.
 * FR-13: Sản phẩm liên quan.
 */
@WebServlet(name = "ProductDetailServlet", urlPatterns = { "/product/detail", "/product-detail" })
public class ProductDetailServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(ProductDetailServlet.class.getName());

    private ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                SanPham product = productService.getProductById(id);
                if (product != null) {
                    boolean isActive = product.getTrangThai() == null
                            || "Active".equalsIgnoreCase(product.getTrangThai());
                    jakarta.servlet.http.HttpSession session = request.getSession(false);
                    com.javaweb.model.NguoiDung currentUser = session != null
                            ? (com.javaweb.model.NguoiDung) session.getAttribute("user")
                            : null;
                    boolean isAdmin = currentUser != null && "Admin".equalsIgnoreCase(currentUser.getVaiTro());

                    if (!isActive && !isAdmin) {
                        response.sendRedirect(request.getContextPath() + "/products?error=product_unavailable");
                        return;
                    }

                    request.setAttribute("product", product);

                    // FR-13: Get related products
                    List<SanPham> relatedProducts = productService.getRelatedProducts(product.getMaDanhMuc(),
                            product.getMaSanPham());
                    request.setAttribute("relatedProducts", relatedProducts);

                    // FR-22: Lấy đánh giá sản phẩm
                    com.javaweb.dao.ReviewDAO reviewDAO = new com.javaweb.dao.ReviewDAO();
                    List<com.javaweb.model.DanhGia> reviews = reviewDAO.getReviewsByProductId(id);
                    double avgRating = reviewDAO.getAverageRating(id);
                    int totalReviews = reviewDAO.countReviews(id);

                    request.setAttribute("reviews", reviews);
                    request.setAttribute("avgRating", avgRating);
                    request.setAttribute("totalReviews", totalReviews);

                    request.getRequestDispatcher(ViewResolver.resolve(request, "client", "product_detail"))
                            .forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                LOGGER.log(Level.SEVERE, e.getMessage(), e);
            }
        }
        response.sendRedirect(request.getContextPath() + "/products");
    }
}
