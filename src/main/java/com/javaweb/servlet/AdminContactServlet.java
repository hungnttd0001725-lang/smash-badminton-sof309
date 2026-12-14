package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.ContactDAO;
import com.javaweb.model.LienHe;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminContactServlet", urlPatterns = {"/admin/contacts"})
public class AdminContactServlet extends HttpServlet {
    private ContactDAO contactDAO = new ContactDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<LienHe> listContact = contactDAO.getAllContacts();
        request.setAttribute("listContact", listContact);
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_contacts")).forward(request, response);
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
        
        try {
            if ("updateStatus".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean status = Boolean.parseBoolean(request.getParameter("status"));
                boolean success = contactDAO.updateContactStatus(id, status);
                if (success) {
                    request.getSession().setAttribute("successMessage", "Cập nhật trạng thái thành công!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Cập nhật thất bại!");
                }
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean success = contactDAO.deleteContact(id);
                if (success) {
                    request.getSession().setAttribute("successMessage", "Xóa liên hệ thành công!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Xóa liên hệ thất bại!");
                }
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Lỗi dữ liệu đầu vào!");
        }
        response.sendRedirect(request.getContextPath() + "/admin/contacts");
    }
}
