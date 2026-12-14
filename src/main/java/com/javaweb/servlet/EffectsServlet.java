package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.Serial;

/**
 * Controller phục vụ trang thư viện hiệu ứng UI/UX & Animation Website
 * Ánh xạ tới cả hai đường dẫn: /effects và /effects-demo
 */
@WebServlet(name = "EffectsServlet", urlPatterns = {"/effects", "/effects-demo"})
public class EffectsServlet extends HttpServlet {
    @Serial
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("pageTitle", "Kho Hiệu Ứng UI/UX & Animation Website");
        String targetView = ViewResolver.resolve(request, "client", "effects_demo");
        request.getRequestDispatcher(targetView).forward(request, response);
    }
}

