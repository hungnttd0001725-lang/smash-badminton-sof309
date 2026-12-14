package com.javaweb.controller;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.SanPhamYeuThichDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPhamYeuThich;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/wishlist")
public class WishlistServlet extends HttpServlet {
    private final SanPhamYeuThichDAO wishlistDAO = new SanPhamYeuThichDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        NguoiDung user = (NguoiDung) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login?message=login_required");
            return;
        }

        List<SanPhamYeuThich> wishlist = wishlistDAO.getWishlistByUserId(user.getMaNguoiDung());
        req.setAttribute("wishlist", wishlist);
        req.getSession().setAttribute("wishlistCount", wishlist.size());
        
        req.getRequestDispatcher(ViewResolver.resolve(req, "client", "wishlist")).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        NguoiDung user = (NguoiDung) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login?message=login_required");
            return;
        }

        // Validate CSRF Token
        String sessionCsrf = (String) req.getSession().getAttribute("csrfToken");
        String requestCsrf = req.getParameter("csrfToken");
        if (sessionCsrf != null && (requestCsrf == null || !sessionCsrf.equals(requestCsrf))) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
            return;
        }

        String action = req.getParameter("action");
        String prodIdStr = req.getParameter("productId");
        if (prodIdStr != null) {
            try {
                int productId = Integer.parseInt(prodIdStr.trim());
                if ("add".equals(action)) {
                    wishlistDAO.addToWishlist(user.getMaNguoiDung(), productId);
                } else if ("remove".equals(action)) {
                    wishlistDAO.removeFromWishlist(user.getMaNguoiDung(), productId);
                }
            } catch (NumberFormatException ignored) {}
        }

        // Update count
        int count = wishlistDAO.getWishlistByUserId(user.getMaNguoiDung()).size();
        req.getSession().setAttribute("wishlistCount", count);

        String referer = req.getHeader("Referer");
        resp.sendRedirect(sanitizeRedirect(req, referer, "/wishlist"));
    }

    private String sanitizeRedirect(HttpServletRequest req, String targetUrl, String defaultUrl) {
        String ctx = req != null ? req.getContextPath() : "";
        String fallback = (defaultUrl != null && !defaultUrl.startsWith(ctx)) ? (ctx + defaultUrl) : defaultUrl;
        if (targetUrl == null || targetUrl.trim().isEmpty() || targetUrl.contains("\r") || targetUrl.contains("\n")) {
            return fallback;
        }
        String url = targetUrl.trim();
        if (url.contains("://") || url.toLowerCase().startsWith("javascript:") || url.toLowerCase().startsWith("data:")) {
            return fallback;
        }
        if (url.startsWith("/")) {
            return url.startsWith(ctx) ? url : (ctx + url);
        }
        return fallback;
    }
}
