package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.ProductDAO;
import com.javaweb.dao.ReviewDAO;
import com.javaweb.model.SanPham;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "CompareServlet", urlPatterns = {"/compare", "/compare/add", "/compare/remove", "/compare/clear"})
public class CompareServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final ReviewDAO reviewDAO = new ReviewDAO();
    private static final int MAX_COMPARE_ITEMS = 4;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        @SuppressWarnings("unchecked")
        List<Integer> compareIds = (List<Integer>) session.getAttribute("compareIds");
        if (compareIds == null) {
            compareIds = new ArrayList<>();
            session.setAttribute("compareIds", compareIds);
            session.setAttribute("compareCount", 0);
        }

        List<SanPham> compareProducts = new ArrayList<>();
        Map<Integer, Double> productRatings = new HashMap<>();
        Map<Integer, Integer> productReviewCounts = new HashMap<>();

        for (Integer id : compareIds) {
            SanPham sp = productDAO.getProductById(id);
            if (sp != null) {
                compareProducts.add(sp);
                productRatings.put(sp.getMaSanPham(), reviewDAO.getAverageRating(sp.getMaSanPham()));
                productReviewCounts.put(sp.getMaSanPham(), reviewDAO.countReviews(sp.getMaSanPham()));
            }
        }

        // List all products for quick-add dropdown in compare modal
        List<SanPham> allProducts = productDAO.getAllProducts();

        request.setAttribute("compareProducts", compareProducts);
        request.setAttribute("productRatings", productRatings);
        request.setAttribute("productReviewCounts", productReviewCounts);
        request.setAttribute("allProducts", allProducts);

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "compare")).forward(request, response);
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

        @SuppressWarnings("unchecked")
        List<Integer> compareIds = (List<Integer>) session.getAttribute("compareIds");
        if (compareIds == null) {
            compareIds = new ArrayList<>();
        }

        String action = request.getParameter("action");
        if (action == null) {
            String path = request.getServletPath();
            if ("/compare/add".equals(path)) action = "add";
            else if ("/compare/remove".equals(path)) action = "remove";
            else if ("/compare/clear".equals(path)) action = "clear";
        }

        if ("add".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.trim().isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr.trim());
                    if (!compareIds.contains(id)) {
                        if (compareIds.size() >= MAX_COMPARE_ITEMS) {
                            session.setAttribute("errorMessage", "Chỉ có thể so sánh tối đa " + MAX_COMPARE_ITEMS + " sản phẩm cùng lúc.");
                        } else {
                            compareIds.add(id);
                            SanPham sp = productDAO.getProductById(id);
                            session.setAttribute("successMessage", "Đã thêm \"" + (sp != null ? sp.getTenSanPham() : "sản phẩm") + "\" vào danh sách so sánh!");
                        }
                    } else {
                        session.setAttribute("infoMessage", "Sản phẩm này đã có trong danh sách so sánh.");
                    }
                } catch (NumberFormatException ignored) {}
            }
        } else if ("remove".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.trim().isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr.trim());
                    compareIds.remove(Integer.valueOf(id));
                    session.setAttribute("successMessage", "Đã xóa sản phẩm khỏi danh sách so sánh.");
                } catch (NumberFormatException ignored) {}
            }
        } else if ("clear".equals(action)) {
            compareIds.clear();
            session.setAttribute("successMessage", "Đã làm trống danh sách so sánh.");
        }

        session.setAttribute("compareIds", compareIds);
        session.setAttribute("compareCount", compareIds.size());

        String redirect = request.getParameter("redirect");
        response.sendRedirect(com.javaweb.utils.RedirectUtil.sanitize(request, redirect, "/compare"));
    }
}
