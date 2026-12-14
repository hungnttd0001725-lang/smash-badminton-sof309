package com.javaweb.test;

import com.javaweb.dao.DashboardDAO;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm tra DashboardDAO cho Admin V2")
public class AdminDashboardV2DiagnosticTest {

    @Test
    public void testAllDashboardDAOQueries() {
        DashboardDAO dashboardDAO = new DashboardDAO();
        LocalDate now = LocalDate.now();
        Timestamp start = Timestamp.valueOf(now.minusDays(29).atStartOfDay());
        Timestamp end = Timestamp.valueOf(now.atTime(LocalTime.MAX));

        assertDoesNotThrow(() -> {
            Map<String, Object> stats = dashboardDAO.getFilteredGeneralStats(start, end);
            assertNotNull(stats);
            System.out.println("Stats: " + stats);

            List<Map<String, Object>> revenueOverTime = dashboardDAO.getRevenueOverTime(start, end, true);
            assertNotNull(revenueOverTime);
            System.out.println("RevenueOverTime count: " + revenueOverTime.size());

            List<Map<String, Object>> topProducts = dashboardDAO.getTopSellingProducts(start, end, 10);
            assertNotNull(topProducts);
            System.out.println("TopProducts count: " + topProducts.size());

            List<Map<String, Object>> lowStockProducts = dashboardDAO.getLowStockProducts(10, 8);
            assertNotNull(lowStockProducts);
            System.out.println("LowStockProducts count: " + lowStockProducts.size());

            Map<String, Object> couponStats = dashboardDAO.getCouponUsageStats(start, end);
            assertNotNull(couponStats);
            System.out.println("CouponStats: " + couponStats);

            List<Map<String, Object>> paymentStats = dashboardDAO.getPaymentMethodStats(start, end);
            assertNotNull(paymentStats);
            System.out.println("PaymentStats: " + paymentStats);

            Map<String, Object> invoiceStats = dashboardDAO.getInvoiceStats(start, end);
            assertNotNull(invoiceStats);
            System.out.println("InvoiceStats: " + invoiceStats);

            List<Map<String, Object>> recentOrders = dashboardDAO.getRecentOrders(20);
            assertNotNull(recentOrders);
            System.out.println("RecentOrders count: " + recentOrders.size());
        });
    }
}
