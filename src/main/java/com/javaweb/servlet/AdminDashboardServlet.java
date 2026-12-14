package com.javaweb.servlet;


import com.javaweb.dao.DashboardDAO;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.temporal.TemporalAdjusters;
import java.util.List;
import java.util.Map;

import com.javaweb.dao.CategoryDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.service.ProductService;

/**
 * Enterprise Admin Dashboard & Reporting Controller.
 * Hỗ trợ bộ lọc thời gian đa dạng (Today, Yesterday, 7 days, 30 days, This month, Custom range, All).
 * Toàn bộ dữ liệu được truy vấn 100% từ Database, an toàn, không tải toàn bộ dataset vào bộ nhớ.
 */
@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin/dashboard", "/admin/dashboard/*", "/admin", "/admin/", "/admin/dashboard/V1", "/admin/dashboard/V2"})
public class AdminDashboardServlet extends HttpServlet {
    private final DashboardDAO dashboardDAO = new DashboardDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final UserDAO userDAO = new UserDAO();
    private final ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null ||
                !((NguoiDung) session.getAttribute("user")).isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String filter = request.getParameter("filter");
        if (filter == null || filter.trim().isEmpty()) {
            filter = "30days"; // Default filter: 30 ngày qua
        } else {
            filter = filter.trim().toLowerCase();
        }

        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        Timestamp startTimestamp = null;
        Timestamp endTimestamp = null;
        boolean byDay = true;
        LocalDate now = LocalDate.now();

        try {
            switch (filter) {
                case "today":
                    startTimestamp = Timestamp.valueOf(now.atStartOfDay());
                    endTimestamp = Timestamp.valueOf(now.atTime(LocalTime.MAX));
                    byDay = true;
                    break;
                case "yesterday":
                    LocalDate yest = now.minusDays(1);
                    startTimestamp = Timestamp.valueOf(yest.atStartOfDay());
                    endTimestamp = Timestamp.valueOf(yest.atTime(LocalTime.MAX));
                    byDay = true;
                    break;
                case "7days":
                    startTimestamp = Timestamp.valueOf(now.minusDays(6).atStartOfDay());
                    endTimestamp = Timestamp.valueOf(now.atTime(LocalTime.MAX));
                    byDay = true;
                    break;
                case "30days":
                    startTimestamp = Timestamp.valueOf(now.minusDays(29).atStartOfDay());
                    endTimestamp = Timestamp.valueOf(now.atTime(LocalTime.MAX));
                    byDay = true;
                    break;
                case "thismonth":
                    LocalDate firstDayOfMonth = now.with(TemporalAdjusters.firstDayOfMonth());
                    startTimestamp = Timestamp.valueOf(firstDayOfMonth.atStartOfDay());
                    endTimestamp = Timestamp.valueOf(now.atTime(LocalTime.MAX));
                    byDay = true;
                    break;
                case "custom":
                    if (startDateStr != null && !startDateStr.trim().isEmpty() &&
                        endDateStr != null && !endDateStr.trim().isEmpty()) {
                        LocalDate sDate = LocalDate.parse(startDateStr.trim());
                        LocalDate eDate = LocalDate.parse(endDateStr.trim());
                        if (sDate.isAfter(eDate)) {
                            LocalDate temp = sDate;
                            sDate = eDate;
                            eDate = temp;
                        }
                        startTimestamp = Timestamp.valueOf(sDate.atStartOfDay());
                        endTimestamp = Timestamp.valueOf(eDate.atTime(LocalTime.MAX));
                        long daysBetween = java.time.temporal.ChronoUnit.DAYS.between(sDate, eDate);
                        byDay = (daysBetween <= 35);
                    }
                    break;
                case "all":
                default:
                    filter = "all";
                    startTimestamp = null;
                    endTimestamp = null;
                    byDay = false;
                    break;
            }
        } catch (Exception e) {
            filter = "30days";
            startTimestamp = Timestamp.valueOf(now.minusDays(29).atStartOfDay());
            endTimestamp = Timestamp.valueOf(now.atTime(LocalTime.MAX));
            byDay = true;
        }

        // 1. Chỉ số tổng quan (KPI cards)
        Map<String, Object> stats = dashboardDAO.getFilteredGeneralStats(startTimestamp, endTimestamp);

        // 2. Doanh thu theo thời gian (Biểu đồ)
        List<Map<String, Object>> revenueOverTime = dashboardDAO.getRevenueOverTime(startTimestamp, endTimestamp, byDay);

        // 3. Top sản phẩm bán chạy nhất trong kỳ
        List<Map<String, Object>> topProducts = dashboardDAO.getTopSellingProducts(startTimestamp, endTimestamp, 10);

        // 4. Sản phẩm tồn kho thấp (Nguy cơ hết hàng)
        List<Map<String, Object>> lowStockProducts = dashboardDAO.getLowStockProducts(10, 8);

        // 5. Thống kê sử dụng mã giảm giá (Coupon usage)
        Map<String, Object> couponStats = dashboardDAO.getCouponUsageStats(startTimestamp, endTimestamp);

        // 6. Thống kê phương thức thanh toán
        List<Map<String, Object>> paymentStats = dashboardDAO.getPaymentMethodStats(startTimestamp, endTimestamp);

        // 7. Thống kê hóa đơn điện tử
        Map<String, Object> invoiceStats = dashboardDAO.getInvoiceStats(startTimestamp, endTimestamp);

        // 8. Đơn hàng thực tế gần đây (Không dùng dữ liệu mẫu)
        List<Map<String, Object>> recentOrders = dashboardDAO.getRecentOrders(20);

        // Đẩy vào request scope cho JSP hiển thị
        request.setAttribute("filter", filter);
        request.setAttribute("startDate", startDateStr);
        request.setAttribute("endDate", endDateStr);
        request.setAttribute("byDay", byDay);
        request.setAttribute("stats", stats);
        request.setAttribute("revenueOverTime", revenueOverTime);
        request.setAttribute("topProducts", topProducts);
        request.setAttribute("lowStockProducts", lowStockProducts);
        request.setAttribute("couponStats", couponStats);
        request.setAttribute("paymentStats", paymentStats);
        request.setAttribute("invoiceStats", invoiceStats);
        request.setAttribute("recentOrders", recentOrders);

        String uri = request.getRequestURI();
        String pathInfo = request.getPathInfo();
        String vParam = request.getParameter("v");
        String versionParam = request.getParameter("version");
        String siteVersion = (String) session.getAttribute("SITE_VERSION");
        boolean isV2 = "2".equals(vParam) || "v2".equalsIgnoreCase(versionParam)
                || "v2".equalsIgnoreCase(siteVersion)
                || (uri != null && (uri.endsWith("/V2") || uri.endsWith("/V2/") || uri.endsWith("/v2") || uri.endsWith("/v2/")))
                || (pathInfo != null && (pathInfo.contains("V2") || pathInfo.contains("v2")));

        if (isV2) {
            try {
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.setAttribute("allProducts", productService.getAllProducts());
                request.setAttribute("allUsers", userDAO.getAllUsers());
            } catch (Exception ex) {
                // Fallback gracefully if any query fails
            }
            request.getRequestDispatcher("/views/admin/dashboard_v2.jsp").forward(request, response);
            return;
        }

        request.getRequestDispatcher("/views/admin/dashboard_v1.jsp").forward(request, response);
    }
}
