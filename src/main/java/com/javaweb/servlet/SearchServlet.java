package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.CategoryDAO;
import com.javaweb.dao.ProductDAO;
import com.javaweb.model.SanPham;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

/**
 * FR-10: Tìm kiếm sản phẩm
 */
@WebServlet(name = "SearchServlet", urlPatterns = {"/search"})
public class SearchServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String query = request.getParameter("q");
        
        if (query == null || query.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        List<SanPham> allProducts = productDAO.searchProducts(query.trim());
        int totalProducts = allProducts.size();
        int pageSize = 12;
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);

        String pageStr = request.getParameter("page");
        int page = 1;
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Math.max(1, Integer.parseInt(pageStr));
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        if (page > totalPages && totalPages > 0) {
            page = totalPages;
        }

        int fromIndex = Math.min((page - 1) * pageSize, totalProducts);
        int toIndex = Math.min(fromIndex + pageSize, totalProducts);
        List<SanPham> pagedProducts = allProducts.subList(fromIndex, toIndex);
        
        request.setAttribute("products", pagedProducts);
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("searchQuery", query.trim());
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalProducts", totalProducts);

        // Tái sử dụng giao diện danh sách sản phẩm
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "product_list")).forward(request, response);
    }
}
