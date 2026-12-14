package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.OrderDAO;
import com.javaweb.model.CartItem;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import com.javaweb.service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * FR-14, FR-15, FR-16: Xem, Thêm, Xóa, Cập nhật giỏ hàng, Mua lại đơn hàng (/cart/reorder).
 * Quản lý giỏ hàng an toàn bằng Session và POST CSRF.
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/cart", "/cart/reorder"})
public class CartServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String servletPath = request.getServletPath();
        if ("/cart/reorder".equals(servletPath)) {
            response.sendRedirect(request.getContextPath() + "/order-history");
            return;
        }
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "cart")).forward(request, response);
    }

    /**
     * Mua lại toàn bộ sản phẩm từ một đơn hàng đã đặt trước đó.
     * Kiểm tra chặt chẽ authentication và quyền sở hữu (IDOR defense).
     */
    private void handleReorder(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?message=login_required");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/order-history");
            return;
        }

        try {
            int orderId = Integer.parseInt(idStr.trim());
            DonHang order = orderDAO.getOrderById(orderId);
            if (order == null || order.getMaNguoiDung() != user.getMaNguoiDung()) {
                session.setAttribute("errorMessage", "Không tìm thấy đơn hàng hợp lệ để mua lại.");
                response.sendRedirect(request.getContextPath() + "/order-history");
                return;
            }

            List<ChiTietDonHang> details = orderDAO.getOrderDetails(orderId);
            if (details == null || details.isEmpty()) {
                session.setAttribute("errorMessage", "Đơn hàng không có sản phẩm nào.");
                response.sendRedirect(request.getContextPath() + "/order-history");
                return;
            }

            @SuppressWarnings("unchecked")
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if (cart == null) {
                cart = new ArrayList<>();
            }

            int addedCount = 0;
            for (ChiTietDonHang dt : details) {
                SanPham p = productService.getProductById(dt.getMaSanPham());
                if (p != null && ("Active".equalsIgnoreCase(p.getTrangThai()) || p.getTrangThai() == null) && p.getSoLuongTon() > 0) {
                    int desiredQty = Math.min(dt.getSoLuong(), p.getSoLuongTon());
                    boolean found = false;
                    for (CartItem ci : cart) {
                        if (ci.getProduct().getMaSanPham() == p.getMaSanPham()) {
                            int newQty = Math.min(ci.getQuantity() + desiredQty, p.getSoLuongTon());
                            ci.setQuantity(newQty);
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                        cart.add(new CartItem(p, desiredQty));
                    }
                    addedCount++;
                }
            }

            session.setAttribute("cart", cart);
            updateCartTotal(session);

            if (addedCount > 0) {
                session.setAttribute("successMessage", "Đã thêm các sản phẩm từ đơn hàng #" + orderId + " vào giỏ hàng!");
            } else {
                session.setAttribute("errorMessage", "Các sản phẩm trong đơn hàng này hiện đã hết hàng hoặc tạm ngưng bán.");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Mã đơn hàng không hợp lệ.");
        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Validate CSRF Token
        String sessionCsrf = (String) session.getAttribute("csrfToken");
        String requestCsrf = request.getParameter("csrfToken");
        if (sessionCsrf != null && (requestCsrf == null || !sessionCsrf.equals(requestCsrf))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
            return;
        }

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            addItem(request, response);
        } else if ("update".equals(action)) {
            updateItem(request, response);
        } else if ("remove".equals(action)) {
            removeItem(request, response);
        } else if ("reorder".equals(action)) {
            handleReorder(request, response);
        } else if ("clear".equals(action)) {
            session.removeAttribute("cart");
            session.removeAttribute("totalCartPrice");
            session.removeAttribute("totalCartPriceFormatted");
            response.sendRedirect(request.getContextPath() + "/cart");
        } else {
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    private void addItem(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        int productId;
        try {
            productId = Integer.parseInt(request.getParameter("productId"));
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        int quantity;
        try {
            quantity = Integer.parseInt(request.getParameter("quantity"));
        } catch (NumberFormatException e) {
            quantity = 1;
        }
        if (quantity < 1) quantity = 1;

        SanPham product = productService.getProductById(productId);
        if (product == null || (!"Active".equalsIgnoreCase(product.getTrangThai()) && product.getTrangThai() != null) || product.getSoLuongTon() <= 0) {
            session.setAttribute("errorMessage", "Sản phẩm hiện đang tạm hết hàng hoặc tạm ngừng kinh doanh.");
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        boolean found = false;
        for (CartItem item : cart) {
            if (item.getProduct().getMaSanPham() == productId) {
                int stock = product.getSoLuongTon();
                if (item.getQuantity() >= stock) {
                    session.setAttribute("errorMessage", "Số lượng sản phẩm trong giỏ đã đạt mức tối đa hiện có trong kho (" + stock + " sản phẩm).");
                } else {
                    int newQty = Math.min(item.getQuantity() + quantity, stock);
                    item.setQuantity(newQty);
                    session.setAttribute("successMessage", "Đã cập nhật số lượng \"" + product.getTenSanPham() + "\" trong giỏ hàng!");
                }
                found = true;
                break;
            }
        }

        if (!found) {
            int stock = product.getSoLuongTon();
            int newQty = Math.min(quantity, stock);
            cart.add(new CartItem(product, newQty));
            session.setAttribute("successMessage", "Đã thêm \"" + product.getTenSanPham() + "\" vào giỏ hàng thành công!");
        }

        session.setAttribute("cart", cart);
        updateCartTotal(session);

        // Kiểm tra nếu là Guest (chưa đăng nhập) -> chuyển hướng sang trang đăng nhập để đăng nhập tài khoản Customer
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        if (currentUser == null) {
            session.setAttribute("infoMessage", "Sản phẩm \"" + product.getTenSanPham() + "\" đã được lưu sẵn trong giỏ hàng! Vui lòng đăng nhập tài khoản Khách hàng để tiến hành thanh toán.");
            String returnUrl = request.getContextPath() + "/cart";
            response.sendRedirect(request.getContextPath() + "/login?returnUrl=" + java.net.URLEncoder.encode(returnUrl, java.nio.charset.StandardCharsets.UTF_8) + "&message=login_to_add_cart");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void updateItem(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            HttpSession session = request.getSession();
            @SuppressWarnings("unchecked")
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

            if (cart != null) {
                for (CartItem item : cart) {
                    if (item.getProduct().getMaSanPham() == productId) {
                        if (quantity <= 0) {
                            cart.remove(item);
                        } else {
                            SanPham freshProduct = productService.getProductById(productId);
                            int stock = (freshProduct != null) ? freshProduct.getSoLuongTon() : item.getProduct().getSoLuongTon();
                            if (freshProduct != null) {
                                item.setProduct(freshProduct);
                            }
                            if (quantity > stock) {
                                quantity = Math.max(1, stock);
                            }
                            item.setQuantity(quantity);
                        }
                        break;
                    }
                }
            }

            session.setAttribute("cart", cart);
            updateCartTotal(session);
        } catch (NumberFormatException ignored) {}

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void removeItem(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));

            HttpSession session = request.getSession();
            @SuppressWarnings("unchecked")
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

            if (cart != null) {
                cart.removeIf(item -> item.getProduct().getMaSanPham() == productId);
            }

            session.setAttribute("cart", cart);
            updateCartTotal(session);
        } catch (NumberFormatException ignored) {}

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void updateCartTotal(HttpSession session) {
        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        java.math.BigDecimal total = java.math.BigDecimal.ZERO;
        if (cart != null) {
            for (CartItem item : cart) {
                if (item.getTotalPrice() != null) {
                    total = total.add(item.getTotalPrice());
                }
            }
        }
        session.setAttribute("totalCartPrice", total);
        
        java.text.DecimalFormat df = new java.text.DecimalFormat("#,###");
        session.setAttribute("totalCartPriceFormatted", df.format(total).replace(',', '.') + " đồng");

        // DEF-01: Re-validate voucher minimum order condition when cart total drops
        Object discountObj = session.getAttribute("appliedDiscount");
        if (discountObj instanceof com.javaweb.model.MaGiamGia) {
            com.javaweb.model.MaGiamGia discount = (com.javaweb.model.MaGiamGia) discountObj;
            if (discount.getDonToiThieu() != null && discount.getDonToiThieu().compareTo(java.math.BigDecimal.ZERO) > 0 && total.compareTo(discount.getDonToiThieu()) < 0) {
                session.removeAttribute("appliedDiscount");
                session.removeAttribute("appliedCoupon");
                session.removeAttribute("couponCode");
                session.setAttribute("warningMessage", "Mã giảm giá đã bị gỡ do giá trị đơn hàng không còn đạt mức tối thiểu " + df.format(discount.getDonToiThieu()).replace(',', '.') + " đồng!");
            }
        }
    }
}
