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
 * FR-08, FR-09, FR-12: Xem danh sách, Lọc, Sắp xếp, Phân trang sản phẩm
 */
@WebServlet(name = "ProductListServlet", urlPatterns = {"/products"})
public class ProductListServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Lấy tham số filter
        String cateIdStr = request.getParameter("category");
        String brand = request.getParameter("brand");
        String priceRange = request.getParameter("price");
        String loaiVot = request.getParameter("loaiVot");
        String sort = request.getParameter("sort");
        String pageStr = request.getParameter("page");

        int maDanhMuc = 0;
        if (cateIdStr != null && !cateIdStr.isEmpty()) {
            try { 
                maDanhMuc = Integer.parseInt(cateIdStr); 
            } catch (NumberFormatException e) {
                // Nếu cateIdStr là text (như "Giay", "Phu kien"), tìm ID trong DB
                List<com.javaweb.model.DanhMuc> categories = categoryDAO.getAllCategories();
                for (com.javaweb.model.DanhMuc dm : categories) {
                    // Loại bỏ dấu, chuyển thành chữ thường để so sánh (VD: "giay cau long" -> "giay")
                    String tenDM = dm.getTenDanhMuc().toLowerCase();
                    String paramLC = cateIdStr.toLowerCase().replace("-", " ");
                    if (tenDM.contains(paramLC)) {
                        maDanhMuc = dm.getMaDanhMuc();
                        break;
                    }
                }
            }
        }

        // Lấy khoảng giá thực tế Min - Max từ toàn bộ sản phẩm trong CSDL
        double[] dbPriceRange = productDAO.getMinMaxProductPrice();
        double dbMinPrice = dbPriceRange[0];
        double dbMaxPrice = dbPriceRange[1];

        double minPrice = 0, maxPrice = 0;
        String maxPriceParam = request.getParameter("maxPrice");
        if (maxPriceParam != null && !maxPriceParam.trim().isEmpty()) {
            try {
                maxPrice = Double.parseDouble(maxPriceParam.trim());
                minPrice = dbMinPrice;
            } catch (NumberFormatException ignored) {}
        }

        if (priceRange != null && !priceRange.trim().isEmpty()) {
            String[] parts = priceRange.trim().split("-");
            if (parts.length == 2) {
                try {
                    minPrice = Double.parseDouble(parts[0].trim());
                    maxPrice = Double.parseDouble(parts[1].trim());
                } catch (NumberFormatException ignored) {}
            } else if (parts.length == 1 && priceRange.endsWith("+")) {
                try {
                    minPrice = Double.parseDouble(priceRange.replace("+", "").trim());
                    maxPrice = dbMaxPrice;
                } catch (NumberFormatException ignored) {}
            } else if (parts.length == 1) {
                try {
                    maxPrice = Double.parseDouble(parts[0].trim());
                    minPrice = dbMinPrice;
                } catch (NumberFormatException ignored) {}
            }
        }

        // Nếu chọn bao phủ toàn bộ khoảng giá từ Min đến Max thì không giới hạn (hiển thị tất cả)
        if (maxPrice >= dbMaxPrice && minPrice <= dbMinPrice) {
            minPrice = 0;
            maxPrice = 0;
        }

        int page = 1;
        if (pageStr != null && !pageStr.isEmpty()) {
            try { 
                page = Math.max(1, Integer.parseInt(pageStr)); 
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        int pageSize = 20; // Chuẩn 20 sản phẩm/trang: 5 sản phẩm/hàng x 4 hàng theo yêu cầu

        // Query database
        List<SanPham> products = productDAO.getProductsWithFilter(maDanhMuc, brand, minPrice, maxPrice, loaiVot, sort, page, pageSize);
        int totalProducts = productDAO.countProductsWithFilter(maDanhMuc, brand, minPrice, maxPrice, loaiVot);
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);

        // Set attributes
        request.setAttribute("products", products);
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalProducts", totalProducts);

        // Min - Max khoảng giá tự động phục vụ thanh trượt và hiển thị
        request.setAttribute("dbMinPrice", (long) dbMinPrice);
        request.setAttribute("dbMaxPrice", (long) dbMaxPrice);
        request.setAttribute("currentMaxPrice", maxPrice > 0 ? (long) maxPrice : (long) dbMaxPrice);

        // Keep filter state
        request.setAttribute("selectedCategory", maDanhMuc);
        request.setAttribute("selectedBrand", brand);
        request.setAttribute("selectedPrice", priceRange);
        request.setAttribute("selectedLoaiVot", loaiVot);
        request.setAttribute("selectedSort", sort);

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "product_list")).forward(request, response);
    }
}
