package com.javaweb.service;

import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.UserDAO;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Service quản lý Điểm Tích Lũy (Loyalty Points) & Hạng VIP (VIP Tier).
 * Tính toán chuẩn xác từ tổng chi tiêu các đơn hàng trạng thái "Hoàn thành".
 */
public class LoyaltyService {
    private static final Logger LOGGER = Logger.getLogger(LoyaltyService.class.getName());
    private static final LoyaltyService INSTANCE = new LoyaltyService();

    private final OrderDAO orderDAO;
    private final UserDAO userDAO;

    public static LoyaltyService getInstance() {
        return INSTANCE;
    }

    public LoyaltyService() {
        this.orderDAO = new OrderDAO();
        this.userDAO = new UserDAO();
    }

    public LoyaltyService(OrderDAO orderDAO, UserDAO userDAO) {
        this.orderDAO = orderDAO;
        this.userDAO = userDAO;
    }

    /**
     * Định nghĩa các Hạng VIP thành viên theo số điểm tích lũy.
     */
    public enum VIPTier {
        DONG("Đồng", "🥉", "#94a3b8", "bg-secondary", 0, 15000),
        BAC("Bạc", "🥈", "#38bdf8", "bg-info", 15000, 30000),
        TITAN("Titan", "🔷", "#818cf8", "bg-primary", 30000, 60000),
        VANG("Vàng", "🥇", "#eab308", "bg-warning", 60000, 100000),
        KIM_CUONG("Kim Cương", "💎", "#06b6d4", "bg-success", 100000, Integer.MAX_VALUE);

        private final String displayName;
        private final String icon;
        private final String color;
        private final String badgeClass;
        private final int minPoints;
        private final int maxPoints;

        VIPTier(String displayName, String icon, String color, String badgeClass, int minPoints, int maxPoints) {
            this.displayName = displayName;
            this.icon = icon;
            this.color = color;
            this.badgeClass = badgeClass;
            this.minPoints = minPoints;
            this.maxPoints = maxPoints;
        }

        public String getDisplayName() { return displayName; }
        public String getIcon() { return icon; }
        public String getColor() { return color; }
        public String getBadgeClass() { return badgeClass; }
        public int getMinPoints() { return minPoints; }
        public int getMaxPoints() { return maxPoints; }

        public String getFormattedBadge() {
            return String.format("<span class=\"badge %s text-white rounded-pill px-2.5 py-1\"><span class=\"me-1\">%s</span>Hạng %s</span>",
                    badgeClass, icon, displayName);
        }
    }

    /**
     * Tính toán điểm thưởng loyalty từ tổng chi tiêu các đơn hàng Hoàn thành.
     * Quy tắc:
     * - Dưới 1.000.000 đồng: 0 điểm
     * - Từ 1.000.000 đồng trở lên: 100 + (spending / 1.000.000) * 100
     *   (Ví dụ: 1M -> 200 pts, 2M -> 300 pts, 9M -> 1000 pts, 10M -> 1100 pts, 149M -> 15.000 pts, 999M -> 100.000 pts)
     */
    public int calculatePoints(BigDecimal totalSpending) {
        if (totalSpending == null) return 0;
        BigDecimal oneMillion = new BigDecimal("1000000");
        if (totalSpending.compareTo(oneMillion) < 0) {
            return 0;
        }

        long millions = totalSpending.divide(oneMillion, 0, RoundingMode.FLOOR).longValue();
        long points = 100 + (millions * 100);
        return (int) Math.min(points, Integer.MAX_VALUE);
    }

    /**
     * Xác định Hạng VIP tương ứng với số điểm tích lũy.
     */
    public VIPTier getVIPTier(int points) {
        if (points >= VIPTier.KIM_CUONG.minPoints) {
            return VIPTier.KIM_CUONG;
        } else if (points >= VIPTier.VANG.minPoints) {
            return VIPTier.VANG;
        } else if (points >= VIPTier.TITAN.minPoints) {
            return VIPTier.TITAN;
        } else if (points >= VIPTier.BAC.minPoints) {
            return VIPTier.BAC;
        } else {
            return VIPTier.DONG;
        }
    }

    /**
     * Đồng bộ điểm loyalty của khách hàng từ tổng chi tiêu các đơn hàng "Hoàn thành".
     * Hoàn toàn Idempotent: Ghi đè chính xác số điểm mới, tránh cộng dồn trùng lặp.
     *
     * @param userId Mã người dùng
     * @return Số điểm mới sau khi đồng bộ
     */
    public int syncCustomerLoyalty(int userId) {
        if (userId <= 0) return 0;
        try {
            BigDecimal totalSpending = orderDAO.getTotalCompletedSpending(userId);
            int newPoints = calculatePoints(totalSpending);
            userDAO.setUserPoints(userId, newPoints);
            LOGGER.log(Level.INFO, "Đã đồng bộ Loyalty Points cho User #{0}: Doanh số {1} đ -> {2} điểm ({3})",
                    new Object[]{userId, totalSpending, newPoints, getVIPTier(newPoints).getDisplayName()});
            return newPoints;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi đồng bộ Loyalty Points cho User #" + userId + ": " + e.getMessage(), e);
            return 0;
        }
    }
}
