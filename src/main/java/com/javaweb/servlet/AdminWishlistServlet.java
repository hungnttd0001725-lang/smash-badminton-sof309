package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.SanPhamYeuThichDAO;
import com.javaweb.model.SanPhamYeuThich;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminWishlistServlet", urlPatterns = {"/admin/wishlists"})
public class AdminWishlistServlet extends HttpServlet {
    private SanPhamYeuThichDAO wishlistDAO = new SanPhamYeuThichDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<SanPhamYeuThich> wishlists = wishlistDAO.getAllWishlists();
        request.setAttribute("wishlists", wishlists);
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_wishlist")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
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

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            try {
                int userId = Integer.parseInt(request.getParameter("userId"));
                int productId = Integer.parseInt(request.getParameter("productId"));
                wishlistDAO.removeFromWishlist(userId, productId);
                response.sendRedirect(request.getContextPath() + "/admin/wishlists?message=deleted");
                return;
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/wishlists?error=invalid_data");
                return;
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/wishlists");
    }
}
