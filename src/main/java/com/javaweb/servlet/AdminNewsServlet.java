package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.LogHeThongDAO;
import com.javaweb.dao.TinTucDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.TinTuc;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminNewsServlet", urlPatterns = {"/admin/news"})
public class AdminNewsServlet extends HttpServlet {
    private final TinTucDAO tinTucDAO = new TinTucDAO();
    private final LogHeThongDAO logDAO = new LogHeThongDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if ("add".equals(action) || "new".equals(action)) {
            request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "news_form")).forward(request, response);
        } else if ("edit".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                List<TinTuc> list = tinTucDAO.getAllTinTuc();
                TinTuc current = null;
                for (TinTuc t : list) {
                    if (t.getMaTinTuc() == id) {
                        current = t;
                        break;
                    }
                }
                request.setAttribute("newsItem", current);
                request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "news_form")).forward(request, response);
            } catch (Exception e) {
                response.sendRedirect(request.getContextPath() + "/admin/news");
            }
        } else {
            List<TinTuc> newsList = tinTucDAO.getAllTinTuc();
            request.setAttribute("newsList", newsList);
            request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_news")).forward(request, response);
        }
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
                int id = Integer.parseInt(request.getParameter("id"));
                tinTucDAO.deleteTinTuc(id);
                if (currentUser != null) {
                    logDAO.insertLog(currentUser.getMaNguoiDung(), "Xóa bài viết tin tức #" + id, "TIN_TUC");
                }
                session.setAttribute("successMessage", "Xóa tin tức thành công!");
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Xóa tin tức thất bại!");
            }
            response.sendRedirect(request.getContextPath() + "/admin/news");
            return;
        }

        String idStr = request.getParameter("maTinTuc");
        String title = request.getParameter("tieuDe");
        String content = request.getParameter("noiDung");
        String image = request.getParameter("hinhAnh");
        boolean status = request.getParameter("trangThai") != null;

        int authorId = (currentUser != null) ? currentUser.getMaNguoiDung() : 1; 

        TinTuc t = new TinTuc();
        t.setTieuDe(title != null ? title.trim() : "");
        t.setNoiDung(content);
        t.setHinhAnh(image);
        t.setTacGia(authorId);
        t.setTrangThai(status);

        boolean isNew = (idStr == null || idStr.trim().isEmpty());
        if (isNew) {
            tinTucDAO.insertTinTuc(t);
            if (currentUser != null) {
                logDAO.insertLog(currentUser.getMaNguoiDung(), "Đăng bài viết mới: " + t.getTieuDe(), "TIN_TUC");
            }
        } else {
            t.setMaTinTuc(Integer.parseInt(idStr.trim()));
            tinTucDAO.updateTinTuc(t);
            if (currentUser != null) {
                logDAO.insertLog(currentUser.getMaNguoiDung(), "Cập nhật bài viết #" + t.getMaTinTuc(), "TIN_TUC");
            }
        }
        session.setAttribute("successMessage", isNew ? "Đăng tin tức thành công!" : "Cập nhật tin tức thành công!");
        response.sendRedirect(request.getContextPath() + "/admin/news");
    }
}
