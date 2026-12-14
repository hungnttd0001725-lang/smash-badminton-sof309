package com.javaweb.constant;

/**
 * Chuẩn hóa toàn bộ trạng thái đơn hàng trong hệ thống.
 * Đảm bảo tính nhất quán trên toàn bộ DAO, Servlet và JSP.
 */
public enum OrderStatus {
    PENDING("Chờ xác nhận"),
    PROCESSING("Đang xử lý"),
    SHIPPING("Đang giao hàng"),
    COMPLETED("Hoàn thành"),
    CANCELLED("Đã hủy");

    private final String value;

    OrderStatus(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }

    public static boolean isValid(String status) {
        if (status == null) return false;
        String s = java.text.Normalizer.normalize(status.trim(), java.text.Normalizer.Form.NFC);
        for (OrderStatus os : values()) {
            String valNorm = java.text.Normalizer.normalize(os.value, java.text.Normalizer.Form.NFC);
            if (valNorm.equalsIgnoreCase(s) || os.name().equalsIgnoreCase(s)) {
                return true;
            }
        }
        return false;
    }

    public static OrderStatus fromString(String status) {
        if (status == null) return PENDING;
        String s = java.text.Normalizer.normalize(status.trim(), java.text.Normalizer.Form.NFC);
        for (OrderStatus os : values()) {
            String valNorm = java.text.Normalizer.normalize(os.value, java.text.Normalizer.Form.NFC);
            if (valNorm.equalsIgnoreCase(s) || os.name().equalsIgnoreCase(s)) {
                return os;
            }
        }
        // Khắc phục các biến thể nhập liệu hoặc tiếng Anh / không dấu
        String sLower = s.toLowerCase();
        if (sLower.contains("xac nhan") || sLower.contains("xác nhận") || sLower.contains("pending")) return PENDING;
        if (sLower.contains("xu ly") || sLower.contains("xử lý") || sLower.contains("processing")) return PROCESSING;
        if (sLower.contains("giao") || sLower.contains("shipping")) return SHIPPING;
        if (sLower.contains("hoan thanh") || sLower.contains("hoàn thành") || sLower.contains("completed")) return COMPLETED;
        if (sLower.contains("huy") || sLower.contains("hủy") || sLower.contains("cancel")) return CANCELLED;
        return PENDING;
    }

    /**
     * Kiểm tra chuyển trạng thái hợp lệ theo State Machine của đơn hàng.
     */
    public static boolean canTransition(String currentStatus, String targetStatus) {
        if (currentStatus == null || targetStatus == null) return false;
        OrderStatus current = fromString(currentStatus);
        OrderStatus target = fromString(targetStatus);

        if (current == target) return true;

        return switch (current) {
            case PENDING -> target == PROCESSING || target == CANCELLED;
            case PROCESSING -> target == SHIPPING || target == COMPLETED || target == CANCELLED;
            case SHIPPING -> target == COMPLETED || target == CANCELLED;
            case COMPLETED, CANCELLED -> false; // Trạng thái kết thúc, không thể đổi
        };
    }
}
