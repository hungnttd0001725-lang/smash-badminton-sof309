package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.DashboardDAO;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.dao.PhieuNhapKhoDAO;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.PhieuNhapKho;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminFinancialPnlServlet", urlPatterns = {"/admin/financial-pnl", "/admin/financial-pnl/", "/admin/financial", "/admin/pnl"})
public class AdminFinancialPnlServlet extends HttpServlet {
    private final DashboardDAO dashboardDAO = new DashboardDAO();
    private final DichVuDanCuocDAO stringingDAO = new DichVuDanCuocDAO();
    private final PhieuNhapKhoDAO receiptDAO = new PhieuNhapKhoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        if (currentUser == null || !currentUser.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Map<String, Object> stats = dashboardDAO.getFilteredGeneralStats(null, null);
        BigDecimal productRevenue = (BigDecimal) stats.getOrDefault("TongDoanhThu", BigDecimal.ZERO);
        if (productRevenue == null) productRevenue = BigDecimal.ZERO;

        // Calculate stringing service revenue
        BigDecimal stringingRevenue = BigDecimal.ZERO;
        List<DichVuDanCuoc> tickets = stringingDAO.getAllTickets();
        for (DichVuDanCuoc t : tickets) {
            if (DichVuDanCuoc.STATUS_COMPLETED.equalsIgnoreCase(t.getTrangThai()) ||
                DichVuDanCuoc.STATUS_RETURNED.equalsIgnoreCase(t.getTrangThai())) {
                if (t.getTongChiPhi() != null) {
                    stringingRevenue = stringingRevenue.add(t.getTongChiPhi());
                }
            }
        }

        BigDecimal grossRevenue = productRevenue.add(stringingRevenue);

        // Calculate Cost of Goods Sold (COGS) from goods receipts
        BigDecimal totalCogs = BigDecimal.ZERO;
        List<PhieuNhapKho> receipts = receiptDAO.getAllReceipts();
        for (PhieuNhapKho r : receipts) {
            if (r.getTongTienNhap() != null) {
                totalCogs = totalCogs.add(r.getTongTienNhap());
            }
        }

        BigDecimal grossProfit = grossRevenue.subtract(totalCogs);
        BigDecimal operatingExpenseRate = new BigDecimal("0.10"); // 10% operating overhead estimate
        BigDecimal estimatedOperatingExpense = grossRevenue.multiply(operatingExpenseRate);
        BigDecimal netProfit = grossProfit.subtract(estimatedOperatingExpense);

        BigDecimal profitMargin = BigDecimal.ZERO;
        if (grossRevenue.compareTo(BigDecimal.ZERO) > 0) {
            profitMargin = netProfit.divide(grossRevenue, 4, RoundingMode.HALF_UP).multiply(new BigDecimal("100"));
        }

        request.setAttribute("productRevenue", productRevenue);
        request.setAttribute("stringingRevenue", stringingRevenue);
        request.setAttribute("grossRevenue", grossRevenue);
        request.setAttribute("totalCogs", totalCogs);
        request.setAttribute("grossProfit", grossProfit);
        request.setAttribute("estimatedOperatingExpense", estimatedOperatingExpense);
        request.setAttribute("netProfit", netProfit);
        request.setAttribute("profitMargin", profitMargin);
        request.setAttribute("recentReceipts", receipts);

        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "financial_pnl")).forward(request, response);
    }
}
