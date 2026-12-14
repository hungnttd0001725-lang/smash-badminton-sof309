package com.javaweb.constant;

/**
 * Chuẩn hóa các trạng thái thanh toán trong hệ thống.
 * Hỗ trợ chuyển đổi mượt mà giữa chuẩn tiếng Việt có dấu và legacy không dấu.
 */
public enum PaymentStatus {
    UNPAID("Chưa thanh toán"),
    PAID("Đã thanh toán"),
    PENDING_CONFIRMATION("Chờ xác nhận"),
    COD("COD"),
    REJECTED("Từ chối");

    private final String value;

    PaymentStatus(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }

    /**
     * Kiểm tra trạng thái có hợp lệ (hỗ trợ cả alias legacy 'Cho xac nhan')
     */
    public static boolean isValid(String status) {
        if (status == null) return false;
        String s = status.trim();
        if ("Cho xac nhan".equalsIgnoreCase(s)) return true;
        for (PaymentStatus ps : values()) {
            if (ps.value.equalsIgnoreCase(s)) {
                return true;
            }
        }
        return false;
    }

    /**
     * Chuyển chuỗi sang enum (tương thích cả 'Chờ xác nhận' và 'Cho xac nhan')
     */
    public static PaymentStatus fromString(String status) {
        if (status == null) return UNPAID;
        String s = status.trim();
        if ("Cho xac nhan".equalsIgnoreCase(s)) {
            return PENDING_CONFIRMATION;
        }
        for (PaymentStatus ps : values()) {
            if (ps.value.equalsIgnoreCase(s)) {
                return ps;
            }
        }
        return UNPAID;
    }

    public static PaymentStatus fromValue(String status) {
        return fromString(status);
    }

    /**
     * Kiểm tra xem trạng thái có phải là đang chờ xác nhận thanh toán
     */
    public static boolean isPending(String status) {
        if (status == null) return false;
        String s = status.trim();
        return "Chờ xác nhận".equalsIgnoreCase(s) || "Cho xac nhan".equalsIgnoreCase(s) || "Pending".equalsIgnoreCase(s);
    }

    /**
     * Kiểm tra xem trạng thái có phải là đã thanh toán
     */
    public static boolean isPaid(String status) {
        if (status == null) return false;
        String s = status.trim();
        return "Đã thanh toán".equalsIgnoreCase(s) || "Da thanh toan".equalsIgnoreCase(s) || "Paid".equalsIgnoreCase(s);
    }
}
