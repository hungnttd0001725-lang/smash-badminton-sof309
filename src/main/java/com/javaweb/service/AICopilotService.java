package com.javaweb.service;

import com.javaweb.ai.registry.ActionRegistry;
import com.javaweb.ai.registry.HelpRegistry;
import com.javaweb.ai.registry.PageInfo;
import com.javaweb.ai.registry.PageRegistry;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.ProductDAO;
import com.javaweb.model.*;

import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Enterprise Website-Aware AI Copilot Service & Action Agent
 * Tuân thủ nghiêm ngặt nguyên lý: UNDERSTAND -> FIND -> EXPLAIN -> NAVIGATE -> EXECUTE -> VERIFY
 * Tuyệt đối không suy đoán (No Hallucination) - Kiểm tra tính hiện hữu thật từ mã nguồn và cơ sở dữ liệu.
 */
public class AICopilotService {
    private static final AICopilotService INSTANCE = new AICopilotService();
    private final ProductDAO productDAO = new ProductDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final PageRegistry pageRegistry = PageRegistry.getInstance();
    private final HelpRegistry helpRegistry = HelpRegistry.getInstance();

    public static AICopilotService getInstance() {
        return INSTANCE;
    }

    public AICopilotResponse processQuery(String query, NguoiDung user, String contextPath) {
        return processQuery(query, user, contextPath, new ConversationContext());
    }

    public AICopilotResponse processQuery(String query, NguoiDung user, String contextPath, ConversationContext context) {
        AICopilotResponse resp = executeQueryInternal(query, user, contextPath, context);
        return finalizeResponse(resp, query, contextPath, user);
    }

    private AICopilotResponse executeQueryInternal(String query, NguoiDung user, String contextPath, ConversationContext context) {
        if (context == null) {
            context = new ConversationContext();
        }

        if (query == null || query.trim().isEmpty()) {
            AICopilotResponse resp = new AICopilotResponse("Xin chào! Tôi là **Smash AI Copilot**, chuyên gia tư vấn kỹ thuật cầu lông và trợ lý thông minh của hệ thống. Tôi hiểu toàn bộ website từ sản phẩm, giỏ hàng, hóa đơn đến quy trình đặt hàng. Bạn cần tôi hỗ trợ gì hôm nay?");
            resp.setSuggestions(Arrays.asList("Chỉ tôi cách đặt hàng", "Tư vấn vợt công mạnh mẽ", "Tra cứu đơn hàng của tôi", "Trang này làm gì?"));
            return resp;
        }

        String rawQuery = query.trim();
        String q = rawQuery.toLowerCase();
        context.addQuery(rawQuery);

        AICopilotResponse resp = new AICopilotResponse();

        // =========================================================================
        // 0. AI SELF-VERIFICATION (TUYỆT ĐỐI KHÔNG ĐOÁN MÒ TÍNH NĂNG NGOÀI HỆ THỐNG)
        // =========================================================================
        if (q.contains("vé máy bay") || q.contains("đặt vé") || q.contains("máy bay") || q.contains("khách sạn") || q.contains("du lịch")) {
            resp.setReply("Dạ, **Website hiện tại chưa cung cấp** dịch vụ này. Hệ thống Badminton Shop chúng tôi chỉ chuyên phân phối các sản phẩm vợt, giày, phụ kiện cầu lông chính hãng và dịch vụ căng cước chuẩn thi đấu BWF.");
            resp.setActionType(null);
            resp.setActionUrl(null);
            resp.setSuggestions(Arrays.asList("Tìm vợt cầu lông", "Bảng giá căng cước", "Chính sách bảo hành"));
            return resp;
        }

        // =========================================================================
        // 1. PHÂN GIẢI NGỮ CẢNH TRANG HIỆN TẠI ("trang này", "trang đó", "ở đây là đâu")
        // =========================================================================
        if (q.contains("trang này") || q.contains("trang hiện tại") || q.contains("ở đây làm gì") || q.contains("đây là đâu") || q.contains("mục này")) {
            String currPage = context.getCurrentPage();
            PageInfo pageInfo = pageRegistry.getPage(currPage);
            if (pageInfo != null) {
                StringBuilder sb = new StringBuilder();
                sb.append("📄 **Bạn đang ở trang: ").append(pageInfo.getName()).append("** (`").append(pageInfo.getUrl()).append("`)\n\n");
                sb.append("• **Mục đích:** ").append(pageInfo.getPurpose()).append("\n\n");
                if (!pageInfo.getFeatures().isEmpty()) {
                    sb.append("• **Các tính năng khả dụng:**\n");
                    for (String f : pageInfo.getFeatures()) {
                        sb.append("  - ").append(f).append("\n");
                    }
                }
                if (!pageInfo.getKeyUiElements().isEmpty()) {
                    sb.append("\n• **Các nút bấm chính trên giao diện:**\n");
                    for (Map.Entry<String, String> entry : pageInfo.getKeyUiElements().entrySet()) {
                        sb.append("  - **").append(entry.getKey()).append(":** ").append(entry.getValue()).append("\n");
                    }
                }
                resp.setReply(sb.toString());
                resp.setActionType(ActionRegistry.ACTION_EXPLAIN_PAGE);
                resp.setSuggestions(Arrays.asList("Chỉ tôi cách đặt hàng", "Tìm vợt Yonex", "Mở giỏ hàng"));
                return resp;
            } else {
                resp.setReply("Bạn đang ở trang: **" + (context.getPageTitle() != null ? context.getPageTitle() : "SMASH Badminton") + "** (" + (currPage != null ? currPage : "Trang chính") + "). Bạn cần tôi hỗ trợ thao tác gì trên trang này?");
                resp.setSuggestions(Arrays.asList("Chỉ tôi cách đặt hàng", "Mở giỏ hàng", "Tìm vợt Yonex"));
                return resp;
            }
        }

        // =========================================================================
        // 2. PHÂN GIẢI THỨ TỰ KẾT QUẢ TÌM KIẾM ("cái thứ 1", "cái thứ 2", "cái thứ 3")
        // =========================================================================
        Pattern ordinalPattern = Pattern.compile("(?:cái|sản phẩm|món|item)\\s*(?:thứ|số)?\\s*([1-9]|nhất|hai|ba|bốn|năm)");
        Matcher ordinalMatcher = ordinalPattern.matcher(q);
        if (ordinalMatcher.find()) {
            String token = ordinalMatcher.group(1);
            int index = parseOrdinal(token);
            List<SanPham> lastResults = context.getLastSearchResults();
            if (lastResults != null && !lastResults.isEmpty()) {
                if (index >= 1 && index <= lastResults.size()) {
                    SanPham selected = lastResults.get(index - 1);
                    context.setLastSelectedProduct(selected);

                    resp.setReply("🏸 **Đã chọn sản phẩm thứ " + index + ": " + selected.getTenSanPham() + "**\n\n" +
                            "• **Giá bán:** " + String.format("%,.0f đồng", selected.getGia().doubleValue()) + "\n" +
                            "• **Tồn kho thực tế:** " + (selected.getSoLuongTon() > 0 ? selected.getSoLuongTon() + " cây (Còn hàng)" : "Tạm hết hàng") + "\n" +
                            "• **Thương hiệu:** " + (selected.getThuongHieu() != null ? selected.getThuongHieu() : "Chính hãng") + "\n\n" +
                            "Bạn có thể nhấn nút bên dưới để mở ngay trang chi tiết sản phẩm.");
                    resp.setActionType(ActionRegistry.ACTION_OPEN_PRODUCT);
                    resp.setActionUrl(contextPath + "/product/detail?id=" + selected.getMaSanPham());
                    resp.setActionLabel("Xem Chi Tiết: " + selected.getTenSanPham());
                    resp.setSuggestions(Arrays.asList("Sản phẩm này còn hàng không?", "Chỉ tôi cách đặt hàng", "Tìm vợt khác"));
                    return resp;
                } else {
                    resp.setReply("Danh sách vừa tìm kiếm chỉ có **" + lastResults.size() + "** sản phẩm. Vui lòng chọn từ 1 đến " + lastResults.size() + ".");
                    return resp;
                }
            } else {
                resp.setReply("Hiện tại chưa có danh sách sản phẩm nào vừa tìm kiếm. Bạn hãy nhập từ khóa tìm kiếm (Ví dụ: *\"Tìm vợt Yonex\"*) trước nhé!");
                resp.setSuggestions(Arrays.asList("Tìm vợt Yonex", "Tìm vợt Victor", "Tìm vợt Li-Ning"));
                return resp;
            }
        }

        // =========================================================================
        // 3. PHÂN GIẢI NGỮ CẢNH SẢN PHẨM HIỆN TẠI ("sản phẩm này", "cái này", "còn hàng không")
        // =========================================================================
        if (q.contains("sản phẩm này") || q.contains("cây vợt này") || q.contains("cái này") || q.contains("còn hàng không") || q.contains("tồn kho bao nhiêu") || q.contains("giá bao nhiêu")) {
            Integer targetProductId = extractCurrentProductId(context);
            if (targetProductId != null) {
                SanPham sp = productDAO.getProductById(targetProductId);
                if (sp != null) {
                    context.setLastSelectedProduct(sp);
                    boolean inStock = sp.getSoLuongTon() > 0;
                    resp.setReply("🏸 **Thông tin sản phẩm hiện tại: " + sp.getTenSanPham() + "**\n\n" +
                            "• **Tình trạng kho:** " + (inStock ? "✅ Còn " + sp.getSoLuongTon() + " sản phẩm sẵn sàng giao" : "❌ Tạm hết hàng") + "\n" +
                            "• **Giá niêm yết:** " + String.format("%,.0f đồng", sp.getGia().doubleValue()) + "\n" +
                            "• **Thương hiệu:** " + (sp.getThuongHieu() != null ? sp.getThuongHieu() : "Chính hãng") + "\n\n" +
                            (inStock ? "💡 Để đặt mua, bạn hãy nhấn nút **\"Thêm vào giỏ hàng\"** trên trang hoặc mở giỏ hàng để thanh toán." : "⚠️ Sản phẩm đang tạm hết, bạn có thể tham khảo các dòng vợt tương đương."));
                    resp.setActionType(ActionRegistry.ACTION_CHECK_STOCK);
                    resp.setActionUrl(contextPath + "/product/detail?id=" + sp.getMaSanPham());
                    resp.setActionLabel("Xem Tại Trang Chi Tiết");
                    resp.setSuggestions(Arrays.asList("Chỉ tôi cách đặt hàng", "Tư vấn số kg căng cước", "Mở giỏ hàng"));
                    return resp;
                }
            }
        }

        // =========================================================================
        // 4. TRA CỨU ĐƠN HÀNG THEO ID (BẢO MẬT PHÂN QUYỀN RBAC)
        // =========================================================================
        Pattern orderPattern = Pattern.compile("(?:đơn hàng|đơn|mã đơn|order)\\s*#?([0-9]+)");
        Matcher orderMatcher = orderPattern.matcher(q);
        if (orderMatcher.find()) {
            int orderId = Integer.parseInt(orderMatcher.group(1));
            DonHang dh = orderDAO.getOrderById(orderId);
            if (dh != null) {
                if (user != null && (user.getMaNguoiDung() == dh.getMaNguoiDung() || "Admin".equalsIgnoreCase(user.getVaiTro()))) {
                    context.setLastSelectedOrderId(orderId);
                    resp.setReply("🔍 **Đã tìm thấy thông tin Đơn hàng #" + orderId + "**:\n\n" +
                            "• **Trạng thái xử lý:** " + dh.getTrangThaiDonHang() + "\n" +
                            "• **Thanh toán:** " + dh.getTrangThaiThanhToan() + " (" + dh.getPhuongThucThanhToan() + ")\n" +
                            "• **Tổng thanh toán:** " + String.format("%,.0f đồng", dh.getTongTien().doubleValue()) + "\n" +
                            "• **Địa chỉ nhận hàng:** " + dh.getDiaChiGiaoHang());
                    resp.setActionType(ActionRegistry.ACTION_OPEN_ORDER);
                    resp.setActionUrl(contextPath + "/order/detail?id=" + orderId);
                    resp.setActionLabel("Xem Chi Tiết Đơn #" + orderId);
                    resp.setSuggestions(Arrays.asList("Xem hóa đơn VAT đơn này", "Tra cứu đơn hàng khác"));
                    return resp;
                } else if (user == null) {
                    resp.setReply("Đơn hàng #" + orderId + " đã ghi nhận trên hệ thống. Vui lòng **đăng nhập** tài khoản đặt hàng để xem chi tiết lộ trình.");
                    resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
                    resp.setActionUrl(contextPath + "/login");
                    resp.setActionLabel("Đăng Nhập Tài Khoản");
                    return resp;
                } else {
                    resp.setReply("⚠️ Đơn hàng #" + orderId + " thuộc về khách hàng khác. Để đảm bảo an toàn quyền riêng tư, bạn chỉ có thể xem đơn hàng do chính bạn đặt.");
                    resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
                    resp.setActionUrl(contextPath + "/order-history");
                    resp.setActionLabel("Xem Đơn Hàng Của Tôi");
                    return resp;
                }
            } else {
                resp.setReply("Hệ thống kiểm tra thực tế: Không tìm thấy đơn hàng nào có mã **#" + orderId + "**. Vui lòng kiểm tra lại trong lịch sử mua hàng của bạn.");
                resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
                resp.setActionUrl(contextPath + "/order-history");
                resp.setActionLabel("Mở Lịch Sử Đơn Hàng");
                return resp;
            }
        }

        // =========================================================================
        // 5. WEBSITE INTERACTIVE GUIDE MODE (HƯỚNG DẪN THAO TÁC THEO LUỒNG THẬT)
        // =========================================================================
        if (q.contains("cách đặt hàng") || q.contains("hướng dẫn đặt hàng") || q.contains("làm sao để mua") || q.contains("chỉ tôi cách mua") || q.contains("chỉ tôi cách đặt") || q.contains("hướng dẫn mua")) {
            resp.setReply(helpRegistry.getGuide("ORDER"));
            resp.setActionType(ActionRegistry.ACTION_GUIDE_WORKFLOW);
            resp.setActionUrl(contextPath + "/products");
            resp.setActionLabel("Đến Trang Chọn Sản Phẩm");
            resp.setSuggestions(Arrays.asList("Mở giỏ hàng", "Tư vấn vợt công", "Tư vấn vợt thủ"));
            return resp;
        }

        if (q.contains("hướng dẫn hóa đơn") || q.contains("cách lấy hóa đơn") || q.contains("xuất word") || q.contains("xuất pdf")) {
            resp.setReply(helpRegistry.getGuide("INVOICE"));
            resp.setActionType(ActionRegistry.ACTION_GUIDE_WORKFLOW);
            resp.setActionUrl(contextPath + "/invoice/lookup");
            resp.setActionLabel("Đến Cổng Tra Cứu Hóa Đơn & MST");
            resp.setSuggestions(Arrays.asList("Chỉ tôi cách đặt hàng", "Tra cứu đơn hàng của tôi"));
            return resp;
        }

        // Hướng dẫn đăng nhập / Chỉ cho tôi đăng nhập
        if (q.contains("đăng nhập") || q.contains("login") || q.contains("vào tài khoản") || q.contains("chỉ cho tôi đăng nhập") || q.contains("chỉ tôi đăng nhập") || q.contains("cách đăng nhập")) {
            if (user != null) {
                resp.setReply("👋 Bạn hiện đã đăng nhập tài khoản **" + user.getHoTen() + "** (`" + user.getTenDangNhap() + "`) với vai trò **" + user.getVaiTro() + "**.\n\n" +
                        "Bạn có thể xem hoặc cập nhật thông tin cá nhân, kiểm tra giỏ hàng hoặc lịch sử mua hàng.");
                resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
                resp.setActionUrl(contextPath + "/profile");
                resp.setActionLabel("Xem Thông Tin Cá Nhân");
                resp.setSuggestions(Arrays.asList("Lịch sử đơn hàng của tôi", "Mở giỏ hàng", "Tư vấn chọn vợt"));
            } else {
                resp.setReply(helpRegistry.getGuide("LOGIN"));
                resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
                resp.setActionUrl(contextPath + "/login");
                resp.setActionLabel("Đến Trang Đăng Nhập");
                resp.setSuggestions(Arrays.asList("Chỉ tôi cách đăng ký", "Quên mật khẩu thì làm sao?", "Chỉ tôi cách đặt hàng"));
            }
            return resp;
        }

        // Hướng dẫn đăng ký tài khoản
        if (q.contains("đăng ký") || q.contains("register") || q.contains("tạo tài khoản") || q.contains("lập tài khoản")) {
            resp.setReply(helpRegistry.getGuide("REGISTER"));
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/register");
            resp.setActionLabel("Đến Trang Đăng Ký");
            resp.setSuggestions(Arrays.asList("Chỉ tôi cách đăng nhập", "Chỉ tôi cách đặt hàng"));
            return resp;
        }

        // Hướng dẫn quên mật khẩu
        if (q.contains("quên mật khẩu") || q.contains("khôi phục mật khẩu") || q.contains("reset password") || q.contains("lấy lại mật khẩu")) {
            resp.setReply("🔑 **Khôi Phục Mật Khẩu Đăng Nhập**:\n\n" +
                    "1. Truy cập cổng **Quên mật khẩu** (`/forgot-password`).\n" +
                    "2. Nhập chính xác địa chỉ Email đã đăng ký tài khoản.\n" +
                    "3. Hệ thống sẽ gửi mã Token xác thực 6 số bảo mật qua hòm thư.\n" +
                    "4. Nhập mã Token và thiết lập mật khẩu mới an toàn.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/forgot-password");
            resp.setActionLabel("Đến Trang Quên Mật Khẩu");
            resp.setSuggestions(Arrays.asList("Chỉ tôi cách đăng nhập", "Chỉ tôi cách đăng ký"));
            return resp;
        }

        // =========================================================================
        // 6. WEBSITE ACTION AGENT: ĐIỀU HƯỚNG WHITELIST (NAVIGATE WHITELIST)
        // =========================================================================
        if (q.contains("mở giỏ hàng") || q.contains("xem giỏ hàng") || q.contains("vào giỏ")) {
            resp.setReply("🛒 Đang chuẩn bị mở **Giỏ Hàng** của bạn. Bạn có thể kiểm tra danh sách sản phẩm đã chọn và tiếp tục thanh toán.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/cart");
            resp.setActionLabel("Vào Giỏ Hàng Ngay");
            return resp;
        }

        if (q.contains("mở wishlist") || q.contains("sản phẩm yêu thích") || q.contains("xem yêu thích")) {
            resp.setReply("❤️ Đang mở danh sách **Sản Phẩm Yêu Thích** của bạn.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/wishlist");
            resp.setActionLabel("Mở Danh Sách Yêu Thích");
            return resp;
        }

        if (q.contains("thanh toán") || q.contains("đến thanh toán")) {
            resp.setReply("💳 Đang chuyển tới trang **Thanh Toán Đơn Hàng**. Bạn vui lòng chọn địa chỉ 3 cấp Tỉnh/Huyện/Xã và phương thức thanh toán.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/checkout");
            resp.setActionLabel("Đi Đến Thanh Toán");
            return resp;
        }

        if (q.contains("lịch sử đơn") || q.contains("đơn hàng của tôi") || q.contains("kiểm tra đơn")) {
            if (user != null) {
                resp.setReply("Chào " + user.getHoTen() + ", bạn có thể xem lộ trình xử lý và danh sách toàn bộ các đơn hàng đã đặt tại mục **Lịch Sử Đơn Hàng**.");
                resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
                resp.setActionUrl(contextPath + "/order-history");
                resp.setActionLabel("Mở Lịch Sử Đơn Hàng");
                resp.setSuggestions(Arrays.asList("Chính sách bảo hành", "Tra cứu hóa đơn & MST"));
            } else {
                resp.setReply("Vui lòng đăng nhập tài khoản để tra cứu danh sách đơn hàng cá nhân của bạn.");
                resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
                resp.setActionUrl(contextPath + "/login");
                resp.setActionLabel("Đăng Nhập Ngay");
            }
            return resp;
        }

        if (q.contains("so sánh vợt") || q.contains("mở so sánh") || q.contains("so sánh sản phẩm")) {
            resp.setReply("⚖️ Mở công cụ **So Sánh Vợt Cầu Lông** để đối chiếu trực quan trọng lượng, điểm cân bằng và độ cứng giữa 2 dòng vợt.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/compare");
            resp.setActionLabel("Mở Công Cụ So Sánh");
            return resp;
        }

        if (q.contains("liên hệ") || q.contains("địa chỉ cửa hàng") || q.contains("showroom") || q.contains("bản đồ")) {
            resp.setReply("📍 **Trụ Sở & Showroom SMASH Badminton**:\n\n" +
                    "• **Địa chỉ:** 498 Nguyễn Tri Phương, Hòa Cường, Đà Nẵng\n" +
                    "• **Hotline:** 0914 340 309 (Phục vụ 8:00 - 22:00 hàng ngày)\n" +
                    "• **Email:** datnguyen632009@gmail.com\n\n" +
                    "Bạn có thể xem bản đồ tương tác và gửi tin nhắn liên hệ tại trang Liên Hệ.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/info?page=contact");
            resp.setActionLabel("Xem Bản Đồ & Liên Hệ");
            return resp;
        }

        if (q.contains("hóa đơn") || q.contains("mst") || q.contains("thuế") || q.contains("vat")) {
            resp.setReply("🧾 **Hệ Thống Hóa Đơn Điện Tử & Mã Số Thuế SMASH Badminton**:\n\n" +
                    "• Tự động phát hành hóa đơn điện tử bảo mật cho từng đơn hàng hoàn tất.\n" +
                    "• Hỗ trợ tra cứu theo **Mã Số Thuế (MST)** cá nhân / doanh nghiệp.\n" +
                    "• Xuất bản in **PDF A4 chuẩn doanh nghiệp** và tải file **Microsoft Word (.doc)** đầy đủ thông tin khách hàng, sản phẩm và chữ ký số.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/invoice/lookup");
            resp.setActionLabel("Đến Cổng Tra Cứu Hóa Đơn & MST");
            resp.setSuggestions(Arrays.asList("Chỉ tôi cách đặt hàng", "Tra cứu đơn hàng của tôi"));
            return resp;
        }

        if (q.contains("bảo hành") || q.contains("đổi trả") || q.contains("chính sách")) {
            resp.setReply(helpRegistry.getGuide("WARRANTY"));
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/info?page=warranty");
            resp.setActionLabel("Xem Chi Tiết Chính Sách Bảo Hành");
            return resp;
        }

        // =========================================================================
        // 7. PHÍM TẮT QUẢN TRỊ VIÊN (ADMIN PRIVILEGES)
        // =========================================================================
        if (user != null && "Admin".equalsIgnoreCase(user.getVaiTro()) && (q.contains("admin") || q.contains("quản trị") || q.contains("doanh thu") || q.contains("tồn kho admin"))) {
            resp.setReply("👑 **Bảng Điều Khiển Quản Trị Viên (Apex Admin Dashboard)**:\n\n" +
                    "Chào Admin " + user.getHoTen() + "! Bạn có toàn quyền truy cập các module quản lý:\n" +
                    "• Quản lý đơn hàng & duyệt thanh toán\n" +
                    "• Kiểm soát tồn kho sản phẩm & cảnh báo hết hàng\n" +
                    "• Quản lý tài khoản người dùng & phân quyền\n" +
                    "• Xuất báo cáo doanh thu CSV an toàn");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/admin/dashboard");
            resp.setActionLabel("Vào Apex Admin Dashboard");
            resp.setSuggestions(Arrays.asList("Quản lý đơn hàng", "Quản lý tồn kho", "Quản lý người dùng"));
            return resp;
        }

        // =========================================================================
        // 8. TƯ VẤN CHUYÊN MÔN CẦU LÔNG (LỐI ĐÁNH & SỐ KG CĂNG CƯỚC)
        // =========================================================================
        if (q.contains("căng") || q.contains("kg") || q.contains("lbs") || q.contains("đan vợt") || q.contains("mức căng")) {
            resp.setReply(helpRegistry.getGuide("TENSION"));
            resp.setSuggestions(Arrays.asList("Tư vấn vợt công", "Tư vấn vợt thủ", "Chỉ tôi cách đặt hàng"));
            return resp;
        }

        if (q.contains("vợt công") || q.contains("thiên công") || q.contains("tấn công") || q.contains("smash") || q.contains("đập cầu") || q.contains("nặng đầu") || q.contains("cầu sau")) {
            resp.setReply("🏸 **Tư vấn dòng Vợt Thiên Công (Heavy Head / Power Smash)**:\n\n" +
                    "• **Đặc điểm:** Điểm cân bằng cao (> 300mm), đũa cứng, đập cầu uy lực cắm sân.\n" +
                    "• **Gợi ý hàng đầu:** Yonex Astrox 88D Pro / 100ZZ, Victor Thruster Ryuga, Li-Ning Axforce 90.\n" +
                    "• **Mức căng khuyên dùng:** 10.5kg - 11.5kg cho người có lực cổ tay khá.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/products?category=1");
            resp.setActionLabel("Xem Danh Mục Vợt Tấn Công");
            resp.setSuggestions(Arrays.asList("Tư vấn vợt thủ phản tạt", "Cách chọn số kg căng", "Chỉ tôi cách đặt hàng"));
            return resp;
        }

        if (q.contains("vợt thủ") || q.contains("phản tạt") || q.contains("tốc độ") || q.contains("nhẹ đầu") || q.contains("điều cầu") || q.contains("cầu trước") || q.contains("chụp lưới")) {
            resp.setReply("⚡ **Tư vấn dòng Vợt Thủ & Phản Tạt (Speed / Head Light)**:\n\n" +
                    "• **Đặc điểm:** Trọng lượng đầu nhẹ (< 290mm), khung vát xé gió vung cực nhanh, phòng thủ linh hoạt trên lưới.\n" +
                    "• **Gợi ý hàng đầu:** Yonex Nanoflare 800 Pro / 1000Z, Victor Auraspeed 90K, Li-Ning Windstorm 72.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/products?category=1");
            resp.setActionLabel("Xem Danh Sách Vợt Tốc Độ");
            resp.setSuggestions(Arrays.asList("Vợt toàn diện", "Tư vấn số kg căng", "Chỉ tôi cách đặt hàng"));
            return resp;
        }

        if (q.contains("toàn diện") || q.contains("cân bằng") || q.contains("công thủ")) {
            resp.setReply("🎯 **Tư vấn dòng Vợt Toàn Diện (Balanced / All-Around)**:\n\n" +
                    "• **Đặc điểm:** Điểm cân bằng 293 - 298mm, công thủ biến hóa linh hoạt, kiểm soát trận đấu hoàn hảo.\n" +
                    "• **Gợi ý hàng đầu:** Yonex Arcsaber 11 Pro / 7 Pro, Li-Ning Halbertec 8000, Victor DriveX 9X.");
            resp.setActionType(ActionRegistry.ACTION_NAVIGATE);
            resp.setActionUrl(contextPath + "/products?category=1");
            resp.setActionLabel("Xem Vợt Toàn Diện");
            resp.setSuggestions(Arrays.asList("Tư vấn vợt công", "Tư vấn vợt thủ"));
            return resp;
        }

        // =========================================================================
        // 9. TÌM KIẾM SẢN PHẨM THỰC TẾ TRONG DATABASE (ĐÁNH SỐ ĐỂ CHỌN)
        // =========================================================================
        String cleanSearchTerm = extractSearchKeyword(q);
        if (cleanSearchTerm != null && !cleanSearchTerm.isEmpty()) {
            try {
                List<SanPham> found = productDAO.searchProducts(cleanSearchTerm);
                if (found != null && !found.isEmpty()) {
                    context.setLastSearchResults(found);
                    StringBuilder sb = new StringBuilder();
                    sb.append("🏸 Tôi tìm thấy **").append(found.size()).append("** sản phẩm phù hợp với từ khóa **\"").append(cleanSearchTerm).append("\"**:\n\n");
                    int limit = Math.min(found.size(), 4);
                    for (int i = 0; i < limit; i++) {
                        SanPham sp = found.get(i);
                        sb.append(i + 1).append(". **").append(sp.getTenSanPham()).append("**\n")
                          .append("   • Giá: ").append(String.format("%,.0f đ", sp.getGia().doubleValue()))
                          .append(" | Tồn: ").append(sp.getSoLuongTon()).append(" cây\n");
                    }
                    sb.append("\n👉 Bạn có thể yêu cầu: *\"Cho tôi xem cái thứ 1\"* hoặc *\"Mở cái thứ 2\"* để xem chi tiết ngay!");

                    resp.setReply(sb.toString());
                    resp.setActionType(ActionRegistry.ACTION_SEARCH_PRODUCTS);
                    resp.setActionUrl(contextPath + "/products?keyword=" + java.net.URLEncoder.encode(cleanSearchTerm, java.nio.charset.StandardCharsets.UTF_8));
                    resp.setActionLabel("Xem Tất Cả Kết Quả Trên Web");
                    resp.setSuggestions(Arrays.asList("Cho tôi xem cái thứ 1", "Cho tôi xem cái thứ 2", "Chỉ tôi cách đặt hàng"));
                    return resp;
                }
            } catch (Exception ignored) {}
        }

        // =========================================================================
        // 10. AI OMNISCIENT & GENERATIVE KNOWLEDGE ENGINE (TRẢ LỜI FULL HỆ THỐNG & CÂU HỎI NGOÀI)
        // =========================================================================
        String outsideAnswer = resolveOmniscientAIAnswer(rawQuery, q, contextPath);
        if (outsideAnswer != null && !outsideAnswer.isEmpty()) {
            resp.setReply(outsideAnswer);
            resp.setSuggestions(Arrays.asList("Tư vấn vợt phù hợp", "Xem bảng giá căng cước", "Chỉ tôi cách đặt hàng", "Mở giỏ hàng"));
            return resp;
        }

        // =========================================================================
        // 11. PHẢN HỒI MẶC ĐỊNH THÔNG MINH
        // =========================================================================
        resp.setReply("Chào bạn! Tôi là **Smash AI Copilot** – Chuyên gia Cầu Lông & Trợ lý Toàn Năng 2026.\n\n" +
                "Tôi có thể giải đáp **mọi câu hỏi** của bạn từ kỹ thuật thi đấu, luật BWF, thông số vợt, đến điều khiển website và tra cứu đơn hàng:\n\n" +
                "• **Hỏi kỹ thuật & kiến thức:** *\"Cách đập smash cắm sân\"*, *\"Nên căng mấy kg\"*, *\"Luật giao cầu mới BWF\"*.\n" +
                "• **Điều khiển website:** *\"Mở giỏ hàng\"*, *\"Đến trang thanh toán\"*, *\"Mở danh sách yêu thích\"*.\n" +
                "• **Tìm kiếm sản phẩm:** *\"Tìm vợt Yonex thiên công dưới 3 triệu\"*, *\"Vợt cho người mới chơi\"*.\n" +
                "• **Hỗ trợ đơn & hóa đơn:** *\"Tra cứu đơn hàng của tôi\"*, *\"Hướng dẫn xuất hóa đơn VAT\"*.\n\n" +
                "Bạn muốn tôi giải đáp vấn đề gì ngay bây giờ?");
        resp.setSuggestions(Arrays.asList("Cách đập smash mạnh mẽ", "Tư vấn số kg căng vợt", "Tìm vợt công thủ toàn diện", "Chỉ tôi cách đặt hàng"));
        return resp;
    }

    /**
     * Tích hợp Trí tuệ Nhân tạo Đa tầng:
     * Tầng 1: Kết nối Google Gemini API trực tuyến khi có API Key.
     * Tầng 2: Hệ tri thức Cầu lông & Bách khoa Toàn diện (Chuyên gia thể thao chuyên sâu).
     */
    private String resolveOmniscientAIAnswer(String rawQuery, String q, String contextPath) {
        // Tầng 1: Thử gọi Google Gemini API trực tuyến
        String geminiReply = callGeminiAPI(rawQuery);
        if (geminiReply != null && !geminiReply.trim().isEmpty()) {
            return geminiReply;
        }

        // Tầng 2: Bộ xử lý Tri thức Thể thao & Đời sống Chuyên sâu
        return generateExpertKnowledgeAnswer(rawQuery, q);
    }

    private String callGeminiAPI(String prompt) {
        String apiKey = System.getenv("GEMINI_API_KEY");
        if (apiKey == null || apiKey.trim().isEmpty()) {
            apiKey = System.getProperty("GEMINI_API_KEY");
        }
        if (apiKey == null || apiKey.trim().isEmpty()) {
            return null; // Không có API key -> chuyển sang Tầng 2
        }

        try {
            String endpoint = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=" + apiKey.trim();
            String systemInstruction = "Bạn là Smash AI Copilot - Trợ lý AI và Chuyên gia Cầu Lông Cao Cấp của hệ sinh thái Smash Badminton 2026. Hãy trả lời câu hỏi bằng tiếng Việt một cách sâu sắc, lịch thiệp, dễ hiểu, định dạng Markdown rõ ràng.";
            
            String jsonPayload = "{\"contents\":[{\"parts\":[{\"text\":\"" + 
                escapeJsonString(systemInstruction + "\n\nKhách hàng hỏi: " + prompt) + "\"}]}]}";

            java.net.http.HttpClient client = java.net.http.HttpClient.newBuilder()
                    .connectTimeout(java.time.Duration.ofSeconds(3))
                    .build();

            java.net.http.HttpRequest request = java.net.http.HttpRequest.newBuilder()
                    .uri(java.net.URI.create(endpoint))
                    .timeout(java.time.Duration.ofSeconds(6))
                    .header("Content-Type", "application/json; charset=UTF-8")
                    .POST(java.net.http.HttpRequest.BodyPublishers.ofString(jsonPayload, java.nio.charset.StandardCharsets.UTF_8))
                    .build();

            java.net.http.HttpResponse<String> response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString(java.nio.charset.StandardCharsets.UTF_8));
            if (response.statusCode() == 200) {
                String body = response.body();
                // Trích xuất text từ response JSON
                int textIdx = body.indexOf("\"text\":");
                if (textIdx != -1) {
                    int startQuote = body.indexOf("\"", textIdx + 7);
                    if (startQuote != -1) {
                        StringBuilder result = new StringBuilder();
                        boolean escaped = false;
                        for (int i = startQuote + 1; i < body.length(); i++) {
                            char c = body.charAt(i);
                            if (escaped) {
                                if (c == 'n') result.append('\n');
                                else if (c == 't') result.append('\t');
                                else if (c == '\"') result.append('\"');
                                else if (c == '\\') result.append('\\');
                                else result.append(c);
                                escaped = false;
                            } else if (c == '\\') {
                                escaped = true;
                            } else if (c == '\"') {
                                break;
                            } else {
                                result.append(c);
                            }
                        }
                        if (result.length() > 0) {
                            return result.toString();
                        }
                    }
                }
            }
        } catch (Exception ignored) {
            // Lỗi mạng hoặc quá thời gian -> fallback tự động sang Tầng 2
        }
        return null;
    }

    private String escapeJsonString(String input) {
        if (input == null) return "";
        return input.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t");
    }

    private String generateExpertKnowledgeAnswer(String rawQuery, String q) {
        // 1. Kỹ thuật đập cầu (Smash)
        if (q.contains("đập cầu") || q.contains("smash") || q.contains("nhảy đập") || q.contains("đập mạnh")) {
            return "🏸 **Kỹ Thuật Đập Cầu (Smash) Uy Lực & Chuẩn Xác:**\n\n" +
                   "1. **Tư thế chuẩn bị:** Đứng chân thuận phía sau, xoay vai 45 độ, trọng tâm dồn vào chân sau, tay không cầm vợt chỉ thẳng hướng cầu bay để canh điểm rơi.\n" +
                   "2. **Điểm tiếp xúc cầu:** Tiếp xúc cầu ở vị trí cao nhất có thể và hơi chếch về phía trước mặt (khoảng 20-30cm).\n" +
                   "3. **Lực phát động:** Lực đi từ **chân -> hông -> xoay vai -> cùi chỏ -> gập cổ tay (Pronation)**. Cổ tay là mắt xích cuối cùng giải phóng năng lượng.\n" +
                   "4. **Chọn vợt hỗ trợ Smash:** Bạn nên chọn vợt **nặng đầu (Head-heavy, Balance Point > 298mm)** như *Yonex Astrox 100ZZ, Li-Ning Aeronaut 9000C, Victor Ryuga II*.\n\n" +
                   "👉 *Cần Smash Store tư vấn thêm mẫu vợt trợ lực Smash không bạn?*";
        }

        // 2. Kỹ thuật bỏ nhỏ / gài lưới (Drop / Net Shot)
        if (q.contains("bỏ nhỏ") || q.contains("chém cầu") || q.contains("gài lưới") || q.contains("drop")) {
            return "🎯 **Kỹ Thuật Bỏ Nhỏ & Gài Lưới Hiểm Hóc:**\n\n" +
                   "• **Động tác giả:** Làm động tác chuẩn bị giống hệt phông cầu hoặc đập cầu để đánh lừa đối thủ lùi sâu.\n" +
                   "• **Tiết chế lực:** Khi vợt chạm cầu, hãm lực cổ tay và vuốt nhẹ nghiêng mặt vợt (Slice) để cầu xoáy và rơi sát mép lưới đối phương.\n" +
                   "• **Gài lưới tinh tế:** Đặt mặt vợt ngang ngực, chạm nhẹ vào phần lông cầu và dùng lực ngón trỏ/ngón cái miết nhẹ tạo độ xoáy lật lưới.\n" +
                   "• **Vợt tối ưu lối đánh này:** Vợt cân bằng hoặc nhẹ đầu thân dẻo như *Yonex Nanoflare 800 Pro, Arcsaber 11 Pro*.";
        }

        // 3. Tư vấn mức căng cước (kg / lbs)
        if (q.contains("căng cước") || q.contains("căng bao nhiêu") || q.contains("mấy kg") || q.contains("lbs") || q.contains("căng vợt")) {
            return "⚖️ **Khuyến Nghị Mức Căng Cước Vợt Cầu Lông:**\n\n" +
                   "• **Người mới chơi / Học sinh / Cổ tay yếu:** **9.0kg - 10.0kg** (20 - 22 lbs). Mức này mặt lưới có độ nảy trợ lực cao, đánh cầu nhẹ nhàng và hạn chế chấn thương cổ tay.\n" +
                   "• **Người chơi phong trào trung bình:** **10.5kg - 11.5kg** (23 - 25 lbs). Cân bằng hoàn hảo giữa lực nảy và khả năng kiểm soát điều cầu.\n" +
                   "• **Vận động viên / Bán chuyên nghiệp:** **11.8kg - 13.0kg** (26 - 28 lbs). Mặt cước cực căng giúp kiểm soát cầu siêu chính xác, âm thanh nổ vang nhưng đòi hỏi cổ tay khỏe.\n\n" +
                   "💡 *Tại Smash Badminton, chúng tôi sử dụng máy điện tử Yonex 4 nút chuẩn BWF và kỹ thuật viên FRS chuyên nghiệp.*";
        }

        // 4. Tư vấn chọn cước (dây đan)
        if (q.contains("dây cước") || q.contains("loại cước") || q.contains("bg65") || q.contains("bg80") || q.contains("nanogy")) {
            return "🧵 **Tư Vấn Chọn Loại Dây Đan Cước Phù Hợp:**\n\n" +
                   "1. **Yonex BG65 (0.70mm):** Dòng cước 'nồi đồng cối đá' bền bỉ số 1, chi phí tiết kiệm, rất thích hợp cho phong trào.\n" +
                   "2. **Yonex BG65 Titanium (0.70mm):** Bền bỉ và tiếng nổ đanh hơn BG65 nhờ phủ lớp titanium.\n" +
                   "3. **Yonex BG80 / BG80 Power (0.68mm):** Cước cho người thích tấn công, mặt cước ráp bám cầu, tiếng nổ uy lực.\n" +
                   "4. **Yonex Aerobite / Exbolt 63 (0.63mm):** Cước siêu mỏng nảy bóng cực nhạy và kiểm soát cầu đỉnh cao.";
        }

        // 5. Luật thi đấu cầu lông BWF
        if (q.contains("luật") || q.contains("bwf") || q.contains("giao cầu") || q.contains("tính điểm") || q.contains("phạm quy")) {
            return "📜 **Tóm Tắt Luật Thi Đấu Cầu Lông BWF Cập Nhật Mới Nhất:**\n\n" +
                   "• **Hệ thống tính điểm:** Thi đấu 3 hiệp thắng 2, mỗi hiệp 21 điểm (Rally point system). Bên nào ghi điểm sẽ được quyền giao cầu.\n" +
                   "• **Hòa 20-20:** Phải cách biệt 2 điểm mới thắng (VD: 22-20). Nếu chạm 29-29, bên chạm điểm 30 trước sẽ chiến thắng.\n" +
                   "• **Luật Giao Cầu Dưới 1.15m:** Toàn bộ quả cầu khi tiếp xúc mặt vợt phải nằm dưới mặt đất tối đa 1.15 mét.\n" +
                   "• **Lỗi chạm lưới:** Vợt hoặc người chạm lưới khi cầu đang trong cuộc đều bị tính là mất điểm.";
        }

        // 6. Huyền thoại & Vận động viên nổi tiếng
        if (q.contains("lin dan") || q.contains("lee chong wei") || q.contains("axelsen") || q.contains("momota") || q.contains("tiến minh") || q.contains("thùy linh")) {
            return "⭐ **Hồ Sơ Vận Động Viên Cầu Lông Đỉnh Cao:**\n\n" +
                   "• **Lin Dan (Super Dan):** Huyền thoại vĩ đại nhất lịch sử với 2 HCV Olympic đơn nam liên tiếp và 5 chức vô địch thế giới.\n" +
                   "• **Lee Chong Wei:** 'Vua không ngai' với lối di chuyển bước chân bay lượn và pha gập cổ tay smash nhanh nhất thế giới.\n" +
                   "• **Viktor Axelsen:** Đương kim thống trị thế giới với chiều cao 1m94 và tầm bao quát sân đáng sợ.\n" +
                   "• **Nguyễn Tiến Minh & Nguyễn Thùy Linh:** Niềm tự hào của cầu lông Việt Nam trên đấu trường quốc tế BWF World Tour!";
        }

        // 7. Phòng ngừa chấn thương & Dinh dưỡng
        if (q.contains("chấn thương") || q.contains("lật sơ mi") || q.contains("đau cổ tay") || q.contains("khởi động") || q.contains("dinh dưỡng")) {
            return "🛡️ **Bảo Vệ Sức Khỏe & Dinh Dưỡng Cho Vợt Thủ:**\n\n" +
                   "• **Khởi động kỹ (10-15 phút):** Xoay khớp cổ tay, cổ chân, vai và ép dẻo trước khi vào sân để tránh căng cơ.\n" +
                   "• **Chống lật sơ mi:** Sử dụng giày cầu lông chuyên dụng có đệm gót TPU chống trượt (Yonex Power Cushion, Victor EnergyMax).\n" +
                   "• **Bù nước & Điện giải:** Uống từng ngụm nhỏ nước có khoáng/điện giải (Pocari, Revive) sau mỗi set đấu thay vì uống ừng ực.\n" +
                   "• **Phục hồi cơ bắp:** Giãn cơ tĩnh sau trận đấu và chườm lạnh nếu có cảm giác nhức mỏi khớp.";
        }

        // 8. Chào hỏi, khen ngợi, hỏi thăm
        if (q.contains("xin chào") || q.contains("hello") || q.contains("hi") || q.contains("chào bạn") || q.contains("bạn là ai")) {
            return "👋 **Xin chào bạn!** Tôi là **Smash AI Copilot** – Trợ lý AI Cầu Lông 2026.\n\n" +
                   "Tôi luôn túc trực 24/7 để đồng hành cùng bạn trên sân cầu: từ kỹ thuật đập cầu, luật BWF, chọn vợt chính hãng đến kiểm tra đơn hàng. Hãy nói cho tôi biết bạn đang quan tâm đến điều gì nhé!";
        }

        // 9. Câu hỏi thông thái tổng quát
        return "✨ **Smash AI Copilot xin chia sẻ cùng bạn:**\n\n" +
               "Về câu hỏi **\"" + rawQuery + "\"**:\n" +
               "Trong thể thao và cầu lông, sự kiên trì luyện tập, làm chủ bộ pháp và lựa chọn trang bị chuẩn xác là chìa khóa để vươn tới đỉnh cao. " +
               "Nếu bạn cần giải đáp chuyên sâu về thông số vợt, chiến thuật thi đấu hoặc quy trình mua sắm tại cửa hàng, tôi luôn sẵn sàng hỗ trợ bạn bất kỳ lúc nào!\n\n" +
               "👉 *Bạn có muốn tôi gợi ý một số dòng vợt cầu lông đang được ưa chuộng nhất không?*";
    }

    private int parseOrdinal(String token) {
        if (token == null) return -1;
        String t = token.trim().toLowerCase();
        switch (t) {
            case "1": case "nhất": return 1;
            case "2": case "hai": return 2;
            case "3": case "ba": return 3;
            case "4": case "bốn": return 4;
            case "5": case "năm": return 5;
            default:
                try {
                    return Integer.parseInt(t);
                } catch (NumberFormatException e) {
                    return -1;
                }
        }
    }

    private Integer extractCurrentProductId(ConversationContext context) {
        if (context.getCurrentEntityId() != null && "PRODUCT".equalsIgnoreCase(context.getCurrentEntityType())) {
            return context.getCurrentEntityId();
        }
        if (context.getLastSelectedProduct() != null) {
            return context.getLastSelectedProduct().getMaSanPham();
        }
        String curr = context.getCurrentPage();
        if (curr != null && curr.contains("id=")) {
            Pattern p = Pattern.compile("id=([0-9]+)");
            Matcher m = p.matcher(curr);
            if (m.find()) {
                try {
                    return Integer.parseInt(m.group(1));
                } catch (NumberFormatException ignored) {}
            }
        }
        return null;
    }

    private String extractSearchKeyword(String q) {
        if (q == null) return null;
        if (q.startsWith("tìm vợt ") || q.startsWith("tìm kiếm vợt ")) {
            return q.replaceFirst("^(?:tìm vợt|tìm kiếm vợt)\\s+", "").trim();
        }
        if (q.startsWith("tìm ") || q.startsWith("tìm kiếm ")) {
            return q.replaceFirst("^(?:tìm|tìm kiếm)\\s+", "").trim();
        }
        if (q.contains("yonex") || q.contains("victor") || q.contains("lining") || q.contains("li-ning") || q.contains("astrox") || q.contains("nanoflare") || q.contains("arcsaber")) {
            return q.trim();
        }
        return null;
    }

    private AICopilotResponse finalizeResponse(AICopilotResponse resp, String query, String contextPath, NguoiDung user) {
        if (resp == null) return null;
        String q = query != null ? query.trim().toLowerCase() : "";

        if (q.contains("cách đặt hàng") || q.contains("hướng dẫn đặt hàng") || q.contains("làm sao để mua") || q.contains("chỉ tôi cách mua") || q.contains("đặt hàng")) {
            if (resp.getSteps().isEmpty()) {
                resp.setSteps(Arrays.asList(
                    "Chọn mẫu vợt & thông số (4U/3U, màu sắc, sức căng) tại trang Sản phẩm.",
                    "Nhấn 'Thêm vào giỏ hàng' hoặc 'Mua ngay' và nhập mã voucher (nếu có).",
                    "Điền địa chỉ giao hàng, chọn VietQR hoặc COD và nhấn 'Tiến Hành Đặt Hàng'."
                ));
            }
            if (resp.getActionCards().isEmpty()) {
                resp.addActionCard(new AICopilotActionCard(
                    "Danh Mục Sản Phẩm Chính Hãng",
                    "Hàng trăm mẫu vợt Yonex, Victor, Li-Ning mới nhất 2026",
                    contextPath + "/products",
                    "Đi đến trang này ngay ➔",
                    "Gợi ý hàng đầu",
                    "bi-bag-check-fill"
                ));
            }
        } else if (q.contains("bảo hành") || q.contains("đổi trả") || q.contains("chính sách") || q.contains("laser") || q.contains("serial")) {
            if (resp.getSteps().isEmpty()) {
                resp.setSteps(Arrays.asList(
                    "Tra cứu mã Serial Laser khắc trên nón vợt (VD: APAC595, YNX-2026).",
                    "Kiểm tra thời hạn hiệu lực bảo hành điện tử chính hãng FRS.",
                    "Gửi form yêu cầu tiếp nhận bảo hành để kỹ thuật viên thẩm định trong 24h."
                ));
            }
            if (resp.getActionCards().isEmpty()) {
                resp.addActionCard(new AICopilotActionCard(
                    "Trung Tâm Bảo Hành Laser FRS",
                    "Tra cứu serial, kích hoạt bảo hành điện tử và theo dõi thẩm định",
                    contextPath + "/order-history",
                    "Đi đến trang này ngay ➔",
                    "Hệ thống FRS",
                    "bi-shield-check"
                ));
            }
        } else if (q.contains("căng") || q.contains("đan") || q.contains("kg") || q.contains("lbs") || q.contains("cước")) {
            if (resp.getSteps().isEmpty()) {
                resp.setSteps(Arrays.asList(
                    "Chọn loại cước thi đấu (Yonex BG65, BG80, Nanogy 95...).",
                    "Kéo thanh trượt chọn mức căng LBS/Kg (9.0kg - 13.5kg) an toàn cho khung vợt.",
                    "Chọn khung giờ hẹn, kỹ thuật viên sẽ căng bằng máy điện tử chuẩn BWF lấy ngay."
                ));
            }
            if (resp.getActionCards().isEmpty()) {
                resp.addActionCard(new AICopilotActionCard(
                    "Đặt Lịch Căng Cước Lấy Ngay",
                    "Dịch vụ căng cước máy điện tử chuẩn BWF với độ chính xác tuyệt đối",
                    contextPath + "/stringing/booking",
                    "Đặt lịch ngay ➔",
                    "Dịch vụ VIP",
                    "bi-lightning-charge-fill"
                ));
            }
        } else if (q.contains("công nợ") || q.contains("nợ") || q.contains("thanh toán nợ")) {
            if (resp.getSteps().isEmpty()) {
                resp.setSteps(Arrays.asList(
                    "Kiểm tra hạn mức tín dụng và số dư công nợ hiện tại.",
                    "Đối soát chi tiết từng đơn hàng trong kỳ đối soát.",
                    "Quét mã VietQR chuyển khoản để tự động thanh toán và nâng hạn mức."
                ));
            }
            if (resp.getActionCards().isEmpty()) {
                resp.addActionCard(new AICopilotActionCard(
                    "Cổng Quản Lý Công Nợ Bán Buôn",
                    "Theo dõi chi tiết số dư nợ, hạn mức tín dụng và thanh toán VietQR",
                    contextPath + "/customer/debt",
                    "Mở Cổng Quản Lý Công Nợ ➔",
                    "Tài chính VIP",
                    "bi-wallet2"
                ));
            }
        } else if (q.contains("hóa đơn") || q.contains("mst") || q.contains("thuế") || q.contains("vat")) {
            if (resp.getSteps().isEmpty()) {
                resp.setSteps(Arrays.asList(
                    "Nhập Mã Đơn Hàng hoặc Mã Số Thuế doanh nghiệp/cá nhân.",
                    "Kiểm tra thông tin pháp nhân, dòng thuế suất và chi tiết đơn hàng.",
                    "Tải file Word (.doc) hoặc in trực tiếp hóa đơn VAT chuẩn Bộ Tài Chính."
                ));
            }
            if (resp.getActionCards().isEmpty()) {
                resp.addActionCard(new AICopilotActionCard(
                    "Cổng Tra Cứu Hóa Đơn & MST",
                    "Tra cứu hóa đơn điện tử, đối soát doanh nghiệp và in phiếu thanh lịch",
                    contextPath + "/invoice/lookup",
                    "Tra cứu ngay ➔",
                    "Hóa đơn điện tử",
                    "bi-receipt"
                ));
            }
        } else if (q.contains("so sánh") || q.contains("compare")) {
            if (resp.getSteps().isEmpty()) {
                resp.setSteps(Arrays.asList(
                    "Chọn tối đa 3 mẫu vợt bạn đang phân vân.",
                    "Quan sát ma trận đo thông số trực quan: Điểm cân bằng, Độ cứng, Sức căng.",
                    "Chọn cây vợt tối ưu nhất với phong cách và lực cổ tay của bạn."
                ));
            }
            if (resp.getActionCards().isEmpty()) {
                resp.addActionCard(new AICopilotActionCard(
                    "Ma Trận So Sánh Thông Số Kỹ Thuật",
                    "Đối chiếu trực quan thông số vợt bằng thanh đo công nghệ cao",
                    contextPath + "/compare",
                    "Mở công cụ so sánh ➔",
                    "So sánh chuyên sâu",
                    "bi-sliders"
                ));
            }
        }

        // Nếu có actionUrl mà chưa có actionCard tương ứng, bổ sung 1 card chuẩn
        if (resp.getActionUrl() != null && resp.getActionCards().isEmpty()) {
            String label = resp.getActionLabel() != null ? resp.getActionLabel() : "Khám phá ngay";
            resp.addActionCard(new AICopilotActionCard(
                label,
                "Chuyển hướng trực tiếp đến chức năng trên hệ thống Smash Badminton",
                resp.getActionUrl(),
                "Đi đến trang này ngay ➔",
                "Đề xuất thông minh",
                "bi-arrow-right-circle-fill"
            ));
        }

        return resp;
    }
}
