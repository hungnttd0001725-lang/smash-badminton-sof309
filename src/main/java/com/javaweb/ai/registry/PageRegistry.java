package com.javaweb.ai.registry;

import java.util.*;

/**
 * PageRegistry - Lập chỉ mục toàn bộ các trang thực tế của website
 * Tuyệt đối không suy đoán - Chỉ chứa các trang có mã nguồn thật
 */
public class PageRegistry {
    private static final PageRegistry INSTANCE = new PageRegistry();
    private final Map<String, PageInfo> pagesByPath = new LinkedHashMap<>();

    private PageRegistry() {
        initPages();
    }

    public static PageRegistry getInstance() {
        return INSTANCE;
    }

    private void initPages() {
        // 1. Trang Chủ
        PageInfo home = new PageInfo("/home", "Trang Chủ", "Cửa ngõ chính của website, hiển thị banner ưu đãi, vợt cầu lông hot, sản phẩm bán chạy và tin tức mới nhất.");
        home.setAllowedRoles(Arrays.asList("All"));
        home.setFeatures(Arrays.asList("Xem banner ưu đãi", "Xem vợt bán chạy", "Lối tắt danh mục", "Truy cập tin tức"));
        home.setRelatedEntities(Arrays.asList("SanPham", "DanhMuc", "TinTuc"));
        home.setAllowedActions(Arrays.asList("NAVIGATE", "SEARCH"));
        home.setNavigablePages(Arrays.asList("/products", "/cart", "/login", "/register", "/news", "/info?page=contact"));
        register(home);
        pagesByPath.put("/", home);

        // 2. Danh Sách Sản Phẩm
        PageInfo products = new PageInfo("/products", "Danh Sách Sản Phẩm", "Duyệt tìm và lọc tất cả vợt cầu lông, giày, phụ kiện theo thương hiệu, giá bán, danh mục.");
        products.setAllowedRoles(Arrays.asList("All"));
        products.setFeatures(Arrays.asList("Tìm kiếm theo từ khóa", "Lọc theo thương hiệu (Yonex, Victor, Li-Ning)", "Lọc theo mức giá", "Phân trang"));
        products.setRelatedEntities(Arrays.asList("SanPham", "DanhMuc"));
        products.setAllowedActions(Arrays.asList("NAVIGATE", "SEARCH", "FILTER"));
        products.setNavigablePages(Arrays.asList("/product/detail", "/cart", "/compare"));
        register(products);

        // 3. Chi Tiết Sản Phẩm
        PageInfo productDetail = new PageInfo("/product/detail", "Chi Tiết Sản Phẩm", "Xem đầy đủ thông số kỹ thuật (trọng lượng, điểm cân bằng, độ căng), giá niêm yết, tồn kho, đánh giá review.");
        productDetail.setAllowedRoles(Arrays.asList("All"));
        productDetail.setFeatures(Arrays.asList("Xem hình ảnh sản phẩm", "Kiểm tra số lượng tồn kho", "Chọn số lượng mua", "Thêm vào giỏ hàng", "Thêm vào yêu thích", "Viết đánh giá"));
        productDetail.setRelatedEntities(Arrays.asList("SanPham", "DanhGia", "GioHang", "SanPhamYeuThich"));
        productDetail.setAllowedActions(Arrays.asList("ADD_TO_CART", "ADD_TO_WISHLIST", "CHECK_STOCK", "SUBMIT_REVIEW"));
        productDetail.setNavigablePages(Arrays.asList("/cart", "/checkout", "/products"));
        Map<String, String> pdUi = new HashMap<>();
        pdUi.put("Nút Thêm Giỏ", "Nút 'Thêm vào giỏ hàng' màu xanh lục đậm");
        pdUi.put("Nút Mua Ngay", "Nút 'Mua ngay' chuyển thẳng tới thanh toán");
        pdUi.put("Bộ chọn số lượng", "Khung nhập số lượng sản phẩm cần mua");
        productDetail.setKeyUiElements(pdUi);
        register(productDetail);

        // 4. Giỏ Hàng
        PageInfo cart = new PageInfo("/cart", "Giỏ Hàng", "Xem lại các sản phẩm đã chọn, điều chỉnh số lượng mua, nhập mã giảm giá coupon và chuyển sang thanh toán.");
        cart.setAllowedRoles(Arrays.asList("All"));
        cart.setFeatures(Arrays.asList("Xem danh sách món hàng", "Tăng/giảm số lượng", "Xóa sản phẩm khỏi giỏ", "Nhập mã khuyến mãi Voucher", "Tính tổng tiền giỏ hàng"));
        cart.setRelatedEntities(Arrays.asList("GioHang", "SanPham", "MaGiamGia"));
        cart.setAllowedActions(Arrays.asList("UPDATE_CART", "REMOVE_FROM_CART", "APPLY_COUPON", "NAVIGATE_CHECKOUT"));
        cart.setNavigablePages(Arrays.asList("/checkout", "/products", "/home"));
        Map<String, String> cartUi = new HashMap<>();
        cartUi.put("Nút Thanh Toán", "Nút 'Tiến hành thanh toán' ở góc dưới bên phải bảng tính tiền");
        cartUi.put("Ô Nhập Voucher", "Khung 'Nhập mã giảm giá' kèm nút Áp dụng");
        cart.setKeyUiElements(cartUi);
        register(cart);

        // 5. Thanh Toán Đơn Hàng
        PageInfo checkout = new PageInfo("/checkout", "Thanh Toán Đơn Hàng", "Điền thông tin người nhận hàng với bộ chọn địa giới hành chính 3 cấp Tỉnh/Huyện/Xã, chọn phương thức thanh toán và hoàn tất đặt hàng.");
        checkout.setAllowedRoles(Arrays.asList("All"));
        checkout.setFeatures(Arrays.asList("Chọn Tỉnh/Thành phố", "Chọn Quận/Huyện", "Chọn Phường/Xã", "Chọn phương thức COD hoặc Chuyển khoản QR", "Đặt hàng với Idempotency Token"));
        checkout.setRelatedEntities(Arrays.asList("DonHang", "ChiTietDonHang", "ThanhToan"));
        checkout.setAllowedActions(Arrays.asList("SUBMIT_ORDER", "CALCULATE_SHIPPING"));
        checkout.setNavigablePages(Arrays.asList("/order-history", "/cart", "/home"));
        Map<String, String> checkoutUi = new HashMap<>();
        checkoutUi.put("Nút Đặt Hàng", "Nút 'Xác nhận đặt hàng' lớn nổi bật ở cuối trang");
        checkoutUi.put("Bộ chọn địa chỉ", "3 menu thả xuống Tỉnh/Thành phố -> Quận/Huyện -> Phường/Xã");
        checkout.setKeyUiElements(checkoutUi);
        register(checkout);

        // 6. Lịch Sử Đơn Hàng
        PageInfo orderHistory = new PageInfo("/order-history", "Lịch Sử Đơn Hàng", "Xem toàn bộ danh sách đơn hàng đã đặt của tài khoản, trạng thái xử lý đơn, ngày đặt và tổng thanh toán.");
        orderHistory.setAllowedRoles(Arrays.asList("Customer", "Admin"));
        orderHistory.setFeatures(Arrays.asList("Liệt kê đơn hàng", "Lọc theo trạng thái đơn", "Xem mã vận đơn", "Chuyển tới trang chi tiết đơn"));
        orderHistory.setRelatedEntities(Arrays.asList("DonHang", "NguoiDung"));
        orderHistory.setAllowedActions(Arrays.asList("VIEW_ORDER_DETAIL", "FILTER_ORDERS"));
        orderHistory.setNavigablePages(Arrays.asList("/order/detail", "/home"));
        register(orderHistory);

        // 7. Chi Tiết Đơn Hàng
        PageInfo orderDetail = new PageInfo("/order/detail", "Chi Tiết Đơn Hàng", "Xem thông tin chi tiết từng sản phẩm trong đơn, địa chỉ giao hàng, phương thức thanh toán, nút mua lại đơn hàng và đánh giá sản phẩm.");
        orderDetail.setAllowedRoles(Arrays.asList("Customer", "Admin"));
        orderDetail.setFeatures(Arrays.asList("Xem lộ trình vận chuyển", "Nút Mua lại đơn hàng (/cart/reorder)", "Xem hóa đơn điện tử", "Đánh giá sản phẩm sau khi giao"));
        orderDetail.setRelatedEntities(Arrays.asList("DonHang", "ChiTietDonHang", "ThanhToan"));
        orderDetail.setAllowedActions(Arrays.asList("REORDER", "VIEW_INVOICE", "WRITE_REVIEW"));
        orderDetail.setNavigablePages(Arrays.asList("/order/invoice", "/order-history", "/cart"));
        register(orderDetail);

        // 8. Hóa Đơn Điện Tử
        PageInfo orderInvoice = new PageInfo("/order/invoice", "Hóa Đơn Điện Tử", "Xem và xuất hóa đơn bán hàng điện tử có mã tra cứu, dấu ký điện tử, hỗ trợ In/Xuất PDF chuẩn A4 và tải file Microsoft Word (.doc).");
        orderInvoice.setAllowedRoles(Arrays.asList("Customer", "Admin"));
        orderInvoice.setFeatures(Arrays.asList("In hóa đơn PDF A4", "Tải file Word (.doc)", "Xem mã số thuế người mua và người bán", "Xem tổng tiền bằng chữ"));
        orderInvoice.setRelatedEntities(Arrays.asList("DonHang", "HoaDon"));
        orderInvoice.setAllowedActions(Arrays.asList("PRINT_PDF", "DOWNLOAD_WORD"));
        orderInvoice.setNavigablePages(Arrays.asList("/order/detail", "/invoice/lookup"));
        register(orderInvoice);

        // 9. Cổng Tra Cứu Hóa Đơn & Mã Số Thuế (MST)
        PageInfo invoiceLookup = new PageInfo("/invoice/lookup", "Tra Cứu Hóa Đơn & MST", "Cổng tra cứu công khai cho khách hàng và doanh nghiệp tra cứu lịch sử mua hàng, hóa đơn điện tử theo Mã Đơn hoặc Mã Số Thuế cá nhân/doanh nghiệp.");
        invoiceLookup.setAllowedRoles(Arrays.asList("All"));
        invoiceLookup.setFeatures(Arrays.asList("Tra cứu theo Mã đơn", "Tra cứu theo Mã Số Thuế (MST)", "Mở hóa đơn điện tử chi tiết", "Tải file Word hóa đơn"));
        invoiceLookup.setRelatedEntities(Arrays.asList("DonHang", "HoaDon"));
        invoiceLookup.setAllowedActions(Arrays.asList("SEARCH_INVOICE", "DOWNLOAD_WORD"));
        invoiceLookup.setNavigablePages(Arrays.asList("/order/invoice", "/home"));
        register(invoiceLookup);

        // 10. Danh Sách Yêu Thích (Wishlist)
        PageInfo wishlist = new PageInfo("/wishlist", "Sản Phẩm Yêu Thích", "Bộ sưu tập các cây vợt và phụ kiện cầu lông mà người dùng đã lưu lại để theo dõi giá và đặt mua sau.");
        wishlist.setAllowedRoles(Arrays.asList("Customer", "Admin"));
        wishlist.setFeatures(Arrays.asList("Xem danh sách yêu thích", "Xóa khỏi yêu thích", "Chuyển nhanh sản phẩm vào giỏ hàng"));
        wishlist.setRelatedEntities(Arrays.asList("SanPhamYeuThich", "SanPham"));
        wishlist.setAllowedActions(Arrays.asList("REMOVE_WISHLIST", "MOVE_TO_CART"));
        wishlist.setNavigablePages(Arrays.asList("/product/detail", "/cart", "/home"));
        register(wishlist);

        // 11. So Sánh Vợt (Compare)
        PageInfo compare = new PageInfo("/compare", "So Sánh Vợt Cầu Lông", "So sánh trực quan 2 sản phẩm theo từng thông số kỹ thuật: trọng lượng (3U/4U/5U), điểm cân bằng (Head Heavy/Head Light), độ cứng đũa, mức căng tối đa và giá niêm yết.");
        compare.setAllowedRoles(Arrays.asList("All"));
        compare.setFeatures(Arrays.asList("So sánh song song 2 sản phẩm", "Đối chiếu thông số kỹ thuật", "Thêm nhanh vào giỏ hàng"));
        compare.setRelatedEntities(Arrays.asList("SanPham"));
        compare.setAllowedActions(Arrays.asList("COMPARE_PRODUCTS", "ADD_TO_CART"));
        compare.setNavigablePages(Arrays.asList("/products", "/product/detail", "/cart"));
        register(compare);

        // 12. Tin Tức & Kiến Thức Cầu Lông
        PageInfo news = new PageInfo("/news", "Tin Tức & Kiến Thức", "Bài viết chuyên sâu về kỹ thuật cầu lông, mẹo chọn vợt, hướng dẫn số kg căng cước và tin tức giải đấu quốc tế.");
        news.setAllowedRoles(Arrays.asList("All"));
        news.setFeatures(Arrays.asList("Đọc bài viết kiến thức", "Bộ đếm lượt xem tự động", "Xem các bài viết liên quan"));
        news.setRelatedEntities(Arrays.asList("TinTuc"));
        news.setAllowedActions(Arrays.asList("READ_ARTICLE"));
        news.setNavigablePages(Arrays.asList("/home", "/products"));
        register(news);

        // 13. Hồ Sơ Cá Nhân (Profile)
        PageInfo profile = new PageInfo("/profile", "Hồ Sơ Cá Nhân", "Quản lý thông tin tài khoản, cập nhật họ tên, số điện thoại, chọn địa chỉ cư trú chuẩn 3 cấp và đổi mật khẩu an toàn.");
        profile.setAllowedRoles(Arrays.asList("Customer", "Admin"));
        profile.setFeatures(Arrays.asList("Cập nhật thông tin cá nhân", "Chọn địa chỉ Tỉnh/Huyện/Xã", "Đổi mật khẩu tài khoản"));
        profile.setRelatedEntities(Arrays.asList("NguoiDung"));
        profile.setAllowedActions(Arrays.asList("UPDATE_PROFILE", "CHANGE_PASSWORD"));
        profile.setNavigablePages(Arrays.asList("/order-history", "/home"));
        register(profile);

        // 14. Các trang Thông Tin (Info Pages)
        PageInfo contact = new PageInfo("/info?page=contact", "Liên Hệ & Hệ Thống Showroom", "Thông tin liên hệ trụ sở Đà Nẵng, số hotline hỗ trợ, email tiếp nhận, bản đồ Google Maps và form gửi tin nhắn.");
        contact.setAllowedRoles(Arrays.asList("All"));
        contact.setFeatures(Arrays.asList("Xem địa chỉ Showroom", "Gọi hotline 0914 340 309", "Xem bản đồ tương tác", "Gửi tin nhắn liên hệ"));
        contact.setAllowedActions(Arrays.asList("SEND_CONTACT_MESSAGE", "OPEN_MAP"));
        contact.setNavigablePages(Arrays.asList("/home", "/products"));
        register(contact);
        pagesByPath.put("/contact", contact);

        PageInfo warranty = new PageInfo("/info?page=warranty", "Chính Sách Bảo Hành", "Chi tiết cam kết bảo hành vợt 90 ngày chính hãng Yonex, Victor, Li-Ning, đổi mới 7 ngày nếu có lỗi nhà sản xuất.");
        warranty.setAllowedRoles(Arrays.asList("All"));
        register(warranty);

        PageInfo support = new PageInfo("/info?page=support", "Trung Tâm Hỗ Trợ", "Hướng dẫn đặt hàng, quy trình đổi trả, phương thức thanh toán và các câu hỏi thường gặp.");
        support.setAllowedRoles(Arrays.asList("All"));
        register(support);

        // 15. Quản Trị Viên (Admin Pages)
        PageInfo adminDashboard = new PageInfo("/admin/dashboard", "Bảng Điều Khiển Apex Admin", "Trung tâm quản trị tổng thể hệ thống: doanh thu thực tế, số lượng đơn hàng, tồn kho sản phẩm và thành viên.");
        adminDashboard.setAllowedRoles(Arrays.asList("Admin"));
        adminDashboard.setFeatures(Arrays.asList("Thống kê doanh thu theo thời gian", "Cảnh báo hết hàng trong kho", "Thống kê đơn hàng mới", "Biểu đồ trực quan"));
        adminDashboard.setRelatedEntities(Arrays.asList("DonHang", "SanPham", "NguoiDung", "DoanhThu"));
        adminDashboard.setAllowedActions(Arrays.asList("VIEW_ANALYTICS", "EXPORT_REPORT"));
        adminDashboard.setNavigablePages(Arrays.asList("/admin/orders", "/admin/inventory", "/admin/users", "/admin/products"));
        register(adminDashboard);

        PageInfo adminOrders = new PageInfo("/admin/orders", "Quản Lý Đơn Hàng Admin", "Duyệt đơn hàng, kiểm tra chi tiết thanh toán, cập nhật trạng thái đơn (Chờ xác nhận -> Đang xử lý -> Đang giao hàng -> Hoàn thành) và hủy đơn.");
        adminOrders.setAllowedRoles(Arrays.asList("Admin"));
        adminOrders.setFeatures(Arrays.asList("Lọc đơn theo trạng thái", "Cập nhật trạng thái đơn theo State Machine", "Xem chi tiết người nhận"));
        adminOrders.setRelatedEntities(Arrays.asList("DonHang", "ThanhToan"));
        adminOrders.setAllowedActions(Arrays.asList("UPDATE_ORDER_STATUS", "CANCEL_ORDER"));
        adminOrders.setNavigablePages(Arrays.asList("/admin/dashboard", "/admin/inventory"));
        register(adminOrders);

        PageInfo adminInventory = new PageInfo("/admin/inventory", "Quản Lý Tồn Kho Admin", "Kiểm soát số lượng tồn kho từng cây vợt và phụ kiện, cập nhật nhanh số lượng tồn, cảnh báo sản phẩm sắp hết hàng.");
        adminInventory.setAllowedRoles(Arrays.asList("Admin"));
        adminInventory.setFeatures(Arrays.asList("Xem tồn kho thực tế", "Cập nhật nhanh số lượng tồn", "Lọc sản phẩm dưới ngưỡng an toàn"));
        adminInventory.setRelatedEntities(Arrays.asList("SanPham"));
        adminInventory.setAllowedActions(Arrays.asList("QUICK_UPDATE_STOCK"));
        adminInventory.setNavigablePages(Arrays.asList("/admin/dashboard", "/admin/products"));
        register(adminInventory);

        PageInfo adminUsers = new PageInfo("/admin/users", "Quản Lý Người Dùng Admin", "Danh sách toàn bộ tài khoản thành viên, phân quyền vai trò Admin/Customer, cập nhật thông tin và khóa tài khoản.");
        adminUsers.setAllowedRoles(Arrays.asList("Admin"));
        adminUsers.setFeatures(Arrays.asList("Tìm kiếm thành viên", "Phân quyền quản trị", "Cập nhật địa chỉ 3 cấp của user"));
        adminUsers.setRelatedEntities(Arrays.asList("NguoiDung"));
        adminUsers.setAllowedActions(Arrays.asList("UPDATE_USER_ROLE", "LOCK_USER"));
        adminUsers.setNavigablePages(Arrays.asList("/admin/dashboard"));
        register(adminUsers);
    }

    public void register(PageInfo page) {
        if (page != null && page.getUrl() != null) {
            pagesByPath.put(page.getUrl(), page);
        }
    }

    public PageInfo getPage(String path) {
        if (path == null) return null;
        String cleanPath = path.trim();
        // Xóa context path nếu có
        if (cleanPath.startsWith("/shop")) {
            cleanPath = cleanPath.substring(5);
        }
        // Chuẩn hóa query string cho info pages
        if (cleanPath.startsWith("/info")) {
            if (cleanPath.contains("page=contact")) return pagesByPath.get("/info?page=contact");
            if (cleanPath.contains("page=warranty")) return pagesByPath.get("/info?page=warranty");
            if (cleanPath.contains("page=support")) return pagesByPath.get("/info?page=support");
        }
        int queryIdx = cleanPath.indexOf('?');
        String basePath = queryIdx > 0 ? cleanPath.substring(0, queryIdx) : cleanPath;
        return pagesByPath.get(basePath);
    }

    public Collection<PageInfo> getAllPages() {
        return Collections.unmodifiableCollection(pagesByPath.values());
    }

    public boolean pageExists(String path) {
        return getPage(path) != null;
    }
}
