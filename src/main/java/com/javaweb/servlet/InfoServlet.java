package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "InfoServlet", urlPatterns = {
    "/info",
    "/about",
    "/support",
    "/privacy",
    "/terms",
    "/warranty",
    "/warranty-policy",
    "/store-system",
    "/he-thong-cua-hang",
    "/gioi-thieu",
    "/ho-tro",
    "/chinh-sach-bao-hanh",
    "/chinh-sach-bao-mat",
    "/dieu-khoan-su-dung",
    "/dieu-khoan"
})
public class InfoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String servletPath = request.getServletPath();
        String page = request.getParameter("page");

        if (servletPath != null) {
            String path = servletPath.toLowerCase();
            if (path.contains("about") || path.contains("gioi-thieu")) {
                page = "about";
            } else if (path.contains("support") || path.contains("ho-tro")) {
                page = "support";
            } else if (path.contains("warranty") || path.contains("chinh-sach-bao-hanh")) {
                page = "warranty";
            } else if (path.contains("privacy") || path.contains("chinh-sach-bao-mat")) {
                page = "privacy";
            } else if (path.contains("terms") || path.contains("dieu-khoan")) {
                page = "terms";
            } else if (path.contains("store-system") || path.contains("he-thong-cua-hang")) {
                response.sendRedirect(request.getContextPath() + "/contact");
                return;
            }
        }

        if (page == null || page.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        String viewPath;
        switch (page.toLowerCase()) {
            case "about":
                viewPath = ViewResolver.resolve(request, "client/info", "about");
                break;
            case "contact":
                response.sendRedirect(request.getContextPath() + "/contact");
                return;
            case "news":
                response.sendRedirect(request.getContextPath() + "/news");
                return;
            case "support":
                viewPath = ViewResolver.resolve(request, "client/info", "support");
                break;
            case "warranty":
                viewPath = ViewResolver.resolve(request, "client/info", "warranty");
                break;
            case "privacy":
                viewPath = ViewResolver.resolve(request, "client/info", "privacy");
                break;
            case "terms":
                viewPath = ViewResolver.resolve(request, "client/info", "terms");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/home");
                return;
        }

        request.getRequestDispatcher(viewPath).forward(request, response);
    }
}
