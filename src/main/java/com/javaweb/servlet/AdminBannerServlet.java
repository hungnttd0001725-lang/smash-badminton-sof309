package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.BannerDAO;
import com.javaweb.dao.LogHeThongDAO;
import com.javaweb.model.Banner;
import com.javaweb.model.NguoiDung;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(urlPatterns = {"/admin/banners", "/admin/banners/add", "/admin/banners/edit", "/admin/banners/delete"})
public class AdminBannerServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(AdminBannerServlet.class.getName());

    private BannerDAO bannerDAO;
    private final LogHeThongDAO logDAO = new LogHeThongDAO();

    @Override
    public void init() throws ServletException {
        bannerDAO = new BannerDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        if (user == null || !"Admin".equals(user.getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getServletPath();
        String action = request.getParameter("action");
        if ("/admin/banners/add".equals(path) || "add".equals(action) || "new".equals(action)) {
            request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "banner_form")).forward(request, response);
        } else if ("/admin/banners/edit".equals(path) || "edit".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Banner banner = bannerDAO.getAllBanners().stream().filter(b -> b.getId() == id).findFirst().orElse(null);
                if (banner != null) {
                    request.setAttribute("banner", banner);
                    request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "banner_form")).forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/banners");
                }
            } catch (Exception e) {
                response.sendRedirect(request.getContextPath() + "/admin/banners");
            }
        } else {
            List<Banner> list = bannerDAO.getAllBanners();
            request.setAttribute("banners", list);
            request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_banner")).forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        if (currentUser == null || !"Admin".equals(currentUser.getVaiTro())) {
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

        String path = request.getServletPath();
        String action = request.getParameter("action");
        
        if ("/admin/banners/delete".equals(path) || "delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean ok = bannerDAO.deleteBanner(id);
                if (ok) {
                    logDAO.insertLog(currentUser.getMaNguoiDung(), "Xóa banner #" + id, "BANNER");
                    session.setAttribute("successMessage", "Xóa banner thành công.");
                } else {
                    session.setAttribute("errorMessage", "Xóa banner thất bại.");
                }
            } catch (Exception e) {
                LOGGER.log(Level.SEVERE, "Lỗi xóa banner: " + e.getMessage(), e);
                session.setAttribute("errorMessage", "Xóa banner thất bại. Vui lòng kiểm tra lại dữ liệu.");
            }
            response.sendRedirect(request.getContextPath() + "/admin/banners");
            return;
        }

        try {
            String title = request.getParameter("title");
            String imageUrl = request.getParameter("imageUrl");
            String link = request.getParameter("link");
            boolean active = request.getParameter("active") != null;

            Banner b = new Banner();
            b.setTitle(title != null ? title.trim() : "");
            b.setImageUrl(imageUrl);
            b.setLink(link);
            b.setActive(active);

            if ("/admin/banners/add".equals(path)) {
                if (bannerDAO.insertBanner(b)) {
                    logDAO.insertLog(currentUser.getMaNguoiDung(), "Thêm banner mới: " + b.getTitle(), "BANNER");
                    session.setAttribute("successMessage", "Thêm banner thành công!");
                } else {
                    session.setAttribute("errorMessage", "Thêm banner thất bại.");
                }
            } else if ("/admin/banners/edit".equals(path)) {
                b.setId(Integer.parseInt(request.getParameter("id")));
                if (bannerDAO.updateBanner(b)) {
                    logDAO.insertLog(currentUser.getMaNguoiDung(), "Cập nhật banner #" + b.getId(), "BANNER");
                    session.setAttribute("successMessage", "Cập nhật banner thành công!");
                } else {
                    session.setAttribute("errorMessage", "Cập nhật banner thất bại.");
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
            session.setAttribute("errorMessage", "Có lỗi xảy ra khi lưu thông tin banner. Vui lòng kiểm tra lại dữ liệu.");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/banners");
    }
}
