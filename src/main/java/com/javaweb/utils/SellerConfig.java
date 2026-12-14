package com.javaweb.utils;

/**
 * Cấu hình thông tin Người Bán (Doanh nghiệp) tập trung.
 * Sử dụng cho Hóa đơn bán hàng điện tử, email, footer và liên hệ.
 * TUYỆT ĐỐI không hardcode rải rác.
 */
public final class SellerConfig {

    public static final String SELLER_NAME = "CÔNG TY CỔ PHẦN THỂ THAO SMASH BADMINTON";
    public static final String SELLER_TAX_CODE = "0316899988";
    public static final String SELLER_ADDRESS = "498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành Phố Đà Nẵng";
    public static final String SELLER_PHONE = "0914 340 309";
    public static final String SELLER_EMAIL = "datnguyen632009@gmail.com";
    public static final String SELLER_WEBSITE = "www.badmintonshop.vn";
    
    // Mẫu số & Ký hiệu hóa đơn điện tử nội bộ
    public static final String INVOICE_TEMPLATE_CODE = "01GTKT0/001";
    public static final String INVOICE_SERIES = "SM/26E";

    // Pháp lý / Disclaimer chuẩn mực
    public static final String INVOICE_LEGAL_DISCLAIMER = 
        "Hóa đơn được phát hành bởi hệ thống website SMASH Badminton để xác nhận giao dịch. " +
        "Đây không mặc nhiên là hóa đơn điện tử được cơ quan thuế xác thực.";

    private SellerConfig() {
        // Chống khởi tạo instance
    }
}
