package com.javaweb.ai.registry;

import java.util.HashMap;
import java.util.Map;

/**
 * HelpRegistry - Kho tri thức hướng dẫn tương tác từng bước (Interactive Guide Mode)
 * Hoàn toàn dựa trên giao diện UI, route và chức năng THẬT của website.
 */
public class HelpRegistry {
    private static final HelpRegistry INSTANCE = new HelpRegistry();
    private final Map<String, String> guides = new HashMap<>();

    private HelpRegistry() {
        initGuides();
    }

    public static HelpRegistry getInstance() {
        return INSTANCE;
    }

    private void initGuides() {
        // 1. Hướng dẫn đặt hàng từng bước
        guides.put("ORDER", "🛒 **Quy Trình Đặt Hàng Chuẩn 8 Bước Tại SMASH Badminton**:\n\n" +
                "1. **Chọn sản phẩm:** Tìm kiếm hoặc bấm vào sản phẩm bạn ưng ý để mở trang **Chi tiết sản phẩm** (`/product/detail`).\n" +
                "2. **Chọn số lượng:** Điều chỉnh số lượng cần mua trong ô số lượng.\n" +
                "3. **Thêm vào giỏ:** Nhấn nút xanh lục **\"Thêm vào giỏ hàng\"** (hoặc bấm **\"Mua ngay\"** để chuyển thẳng tới giỏ).\n" +
                "4. **Mở Giỏ hàng:** Nhấn biểu tượng Giỏ hàng trên góc phải thanh điều hướng hoặc truy cập `/cart`.\n" +
                "5. **Xác nhận giỏ:** Kiểm tra các món hàng, nhập mã Voucher (nếu có), sau đó bấm nút **\"Tiến hành thanh toán\"**.\n" +
                "6. **Điền địa chỉ 3 cấp:** Tại trang `/checkout`, chọn lần lượt **Tỉnh/Thành phố** → **Quận/Huyện** → **Phường/Xã** từ danh mục tự động và nhập số nhà/tên đường.\n" +
                "7. **Chọn thanh toán:** Chọn **Thanh toán khi nhận hàng (COD)** hoặc **Chuyển khoản QR ngân hàng**.\n" +
                "8. **Hoàn tất:** Bấm nút **\"Xác nhận đặt hàng\"**. Hệ thống sẽ khóa phiên Idempotency Token chống trùng đơn và hiển thị thông báo thành công kèm hóa đơn điện tử!");

        // 2. Hướng dẫn tra cứu hóa đơn & MST
        guides.put("INVOICE", "🧾 **Hướng Dẫn Tra Cứu Hóa Đơn VAT & Xuất File Word/PDF**:\n\n" +
                "1. **Truy cập cổng tra cứu:** Vào mục **\"Tra Cứu Hóa Đơn & MST\"** (`/invoice/lookup`) trên menu chân trang.\n" +
                "2. **Chọn phương thức:** Nhập **Mã đơn hàng** (ví dụ: `15`) hoặc **Mã Số Thuế (MST)** cá nhân/doanh nghiệp.\n" +
                "3. **Bấm Tra cứu:** Nhấn nút **\"Tra Cứu Hóa Đơn\"**.\n" +
                "4. **Mở hóa đơn chi tiết:** Bấm vào liên kết xem hóa đơn điện tử.\n" +
                "5. **Tùy chọn xuất file:**\n" +
                "   • Nhấn **\"In Hóa Đơn / Xuất PDF\"** để in hoặc lưu file PDF khổ A4 chuẩn.\n" +
                "   • Nhấn **\"Tải File Word (.doc)\"** để tải tài liệu Microsoft Word có dấu ký số điện tử.");

        // 3. Hướng dẫn chọn vợt
        guides.put("RACKET_SELECTION", "🏸 **Bí Quyết Chọn Vợt Cầu Lông Phù Hợp Lối Chơi**:\n\n" +
                "• **Lối chơi Thiên Công (Power Smash):** Chọn vợt nặng đầu (Điểm cân bằng > 300mm), thân đũa từ trung bình đến cứng. *Gợi ý: Yonex Astrox 88D Pro / 100ZZ, Victor Thruster Ryuga*.\n" +
                "• **Lối chơi Thủ & Phản Tạt (Speed / Defense):** Chọn vợt nhẹ đầu (Điểm cân bằng < 290mm), khung khí động học xé gió. *Gợi ý: Yonex Nanoflare 800 Pro / 1000Z, Li-Ning Windstorm*.\n" +
                "• **Lối chơi Toàn Diện (Balanced):** Điểm cân bằng 293 - 298mm, công thủ biến hóa linh hoạt. *Gợi ý: Yonex Arcsaber 11 Pro / 7 Pro, Li-Ning Halbertec 8000*.");

        // 4. Hướng dẫn mức căng cước
        guides.put("TENSION", "⚖️ **Hướng Dẫn Mức Căng Cước Vợt Khoa Học (Kg / Lbs)**:\n\n" +
                "• **Người mới chơi (< 6 tháng):** **9.0kg - 10.0kg (20 - 22 lbs)** — Lưới đàn hồi cao, trợ lực tốt, giảm chấn bảo vệ cổ tay.\n" +
                "• **Phong trào khá (1 - 3 năm):** **10.5kg - 11.5kg (23 - 25 lbs)** — Kiểm soát điểm rơi chuẩn xác, lực cầu ổn định.\n" +
                "• **Bán chuyên / Chuyên nghiệp:** **12.0kg - 13.5kg (26 - 30 lbs)** — Mặt lưới rất đanh, cầu đi cực gắt, đòi hỏi phát lực cổ tay hoàn hảo.\n" +
                "⚠️ *Luôn chú ý mức căng tối đa (Max Tension) dập chìm trên cán vợt để tránh nứt vành.*");

        // 5. Chính sách bảo hành
        guides.put("WARRANTY", "🛡️ **Chính Sách Bảo Hành & Đổi Trả Cam Kết**:\n\n" +
                "• **Cam kết chính hãng:** Đền gấp 10 lần nếu phát hiện hàng giả, hàng kém chất lượng.\n" +
                "• **Bảo hành khung vợt:** 90 ngày theo tiêu chuẩn nhà sản xuất.\n" +
                "• **Đổi mới trong 7 ngày:** Nếu phát hiện lỗi vật liệu hoặc gia công từ xưởng.\n" +
                "• **Vận chuyển:** Đóng gói hộp xốp cứng chống sốc 3 lớp, giao hàng hỏa tốc toàn quốc.");

        // 6. Hướng dẫn đăng nhập tài khoản
        guides.put("LOGIN", "🔐 **Hướng Dẫn Đăng Nhập Tài Khoản SMASH Badminton**:\n\n" +
                "1. **Mở trang Đăng nhập:** Bấm vào nút **\"Đăng nhập\"** ở góc trên cùng bên phải thanh điều hướng hoặc truy cập `/login`.\n" +
                "2. **Nhập thông tin:** Điền **Tên đăng nhập (hoặc Email)** và **Mật khẩu** tài khoản của bạn.\n" +
                "3. **Quên mật khẩu:** Nếu không nhớ mật khẩu, bấm *\"Quên mật khẩu?\"* (`/forgot-password`) để nhận mã đặt lại qua email.\n" +
                "4. **Chưa có tài khoản:** Bấm *\"Đăng ký ngay\"* (`/register`) để tạo tài khoản mới nhanh chóng.\n\n" +
                "👉 Bạn có thể bấm nút bên dưới để chuyển thẳng đến trang Đăng nhập!");

        // 7. Hướng dẫn đăng ký tài khoản
        guides.put("REGISTER", "📝 **Hướng Dẫn Đăng Ký Tài Khoản Mới**:\n\n" +
                "1. **Mở trang Đăng ký:** Bấm nút **\"Đăng ký\"** ở góc trên thanh điều hướng hoặc truy cập `/register`.\n" +
                "2. **Điền thông tin cá nhân:** Nhập Họ tên, Tên đăng nhập, Email, Số điện thoại và Mật khẩu.\n" +
                "3. **Xác nhận:** Bấm nút **\"Đăng Ký Tài Khoản\"**. Sau khi hoàn tất, bạn có thể đăng nhập ngay để lưu lịch sử đơn hàng và nhận ưu đãi tích điểm!");
    }

    public String getGuide(String key) {
        return guides.get(key != null ? key.toUpperCase() : "");
    }
}
