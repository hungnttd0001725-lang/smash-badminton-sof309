<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trung Tâm Hỗ Trợ Khách Hàng - BADMINTON SHOP</title>
    <meta name="description" content="Trung tâm hỗ trợ khách hàng BADMINTON SHOP. Hướng dẫn mua hàng, thanh toán VietQR, quy trình đan cước BWF và giải đáp thắc mắc 24/7.">
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@500;600;700;800;900&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --brand-primary: #059669;
            --brand-gradient: linear-gradient(135deg, #059669 0%, #10b981 50%, #047857 100%);
            --brand-dark: #0f172a;
        }

        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            width: 100%;
        }

        body {
            font-family: 'Inter', 'Roboto', system-ui, -apple-system, sans-serif;
            background: #060911;
            color: #1e293b;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        .main-wrapper {
            flex: 1 0 auto;
            width: 100% !important;
            max-width: 100% !important;
        }

        .hero-banner-full {
            background: linear-gradient(135deg, #064e3b 0%, #065f46 40%, #0f172a 100%);
            padding: 5rem 0 4rem;
            color: white;
            text-align: center;
            position: relative;
            box-shadow: 0 10px 40px rgba(5, 150, 105, 0.25);
            width: 100%;
        }

        .hero-banner-full::before {
            content: '';
            position: absolute;
            inset: 0;
            background: radial-gradient(circle at 50% 30%, rgba(16, 185, 129, 0.2) 0%, transparent 70%);
            pointer-events: none;
        }

        .hero-title {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: clamp(2rem, 4vw, 3.2rem);
            margin-bottom: 0.75rem;
        }

        .search-box-pill {
            max-width: 650px;
            margin: 1.5rem auto 0;
            background: rgba(15, 23, 42, 0.95);
            border-radius: 50rem;
            padding: 0.35rem;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            display: flex;
            align-items: center;
        }
        .search-box-pill input {
            border: none;
            outline: none;
            padding: 0.75rem 1.25rem;
            font-size: 0.95rem;
            color: #1e293b;
            flex-grow: 1;
            border-radius: 50rem;
        }
        .search-box-pill button {
            background: var(--brand-gradient);
            border: none;
            color: white;
            padding: 0.75rem 1.75rem;
            font-weight: 700;
            border-radius: 50rem;
            cursor: pointer;
            transition: all 0.3s;
        }
        .search-box-pill button:hover {
            opacity: 0.92;
            transform: scale(1.02);
        }

        /* 4 Quick Action Cards (100% Full Width Row) */
        .action-hub-card {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #e2e8f0;
            border-radius: 1.25rem;
            padding: 1.5rem;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 1.25rem;
            height: 100%;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.04);
        }
        .action-hub-card:hover {
            transform: translateY(-4px);
            border-color: #10b981;
            box-shadow: 0 12px 30px rgba(5, 150, 105, 0.15);
        }
        .action-hub-icon {
            width: 54px;
            height: 54px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            flex-shrink: 0;
            color: white;
        }

        /* Side Navigation & Content */
        .support-nav .nav-link {
            padding: 1rem 1.25rem;
            border-radius: 0.85rem;
            color: #475569;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #e2e8f0;
            margin-bottom: 0.65rem;
            transition: all 0.25s ease;
        }
        .support-nav .nav-link:hover {
            border-color: #10b981;
            color: #059669;
            transform: translateX(4px);
        }
        .support-nav .nav-link.active {
            background: var(--brand-gradient);
            color: #ffffff;
            border-color: transparent;
            box-shadow: 0 8px 20px rgba(5, 150, 105, 0.25);
            transform: translateX(4px);
        }

        .support-body-card {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #e2e8f0;
            border-radius: 1.5rem;
            padding: 2.5rem;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.04);
        }

        .step-item {
            display: flex;
            gap: 1.25rem;
            padding: 1.25rem;
            background: #060911;
            border: 1px solid #e2e8f0;
            border-radius: 1rem;
            margin-bottom: 1rem;
            transition: all 0.25s;
        }
        .step-item:hover {
            border-color: #10b981;
            background: rgba(15, 23, 42, 0.95);
            box-shadow: 0 4px 15px rgba(5, 150, 105, 0.08);
        }
        .step-badge {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: var(--brand-gradient);
            color: white;
            font-weight: 800;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .faq-accordion .accordion-item {
            border: 1px solid #e2e8f0;
            border-radius: 0.85rem !important;
            margin-bottom: 0.75rem;
            overflow: hidden;
        }
        .faq-accordion .accordion-button {
            font-weight: 700;
            color: #0f172a;
            padding: 1.15rem 1.25rem;
            background: rgba(15, 23, 42, 0.95);
        }
        .faq-accordion .accordion-button:not(.collapsed) {
            background: rgba(5, 150, 105, 0.06);
            color: #059669;
            box-shadow: none;
        }
        .faq-accordion .accordion-body {
            padding: 1.25rem;
            color: #475569;
            line-height: 1.7;
            font-size: 0.95rem;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="main-wrapper">
        <!-- 100% Full-Width Hero Section -->
        <section class="hero-banner-full hero-fullscreen-sports">
            <div class="container-fluid container-fluid-px position-relative">
                <span class="badge rounded-pill px-3 py-1.5 fw-bold mb-3" style="background: rgba(255,255,255,0.15); border: 1px solid rgba(255,255,255,0.3); color: #a7f3d0;">
                    <i class="bi bi-headset text-warning me-1"></i> HỖ TRỢ TRỰC TUYẾN 24/7 &amp; TỰ PHỤC VỤ TỰ ĐỘNG
                </span>
                <h1 class="hero-title">Trung Tâm Hỗ Trợ Khách Hàng</h1>
                <p class="fs-5 opacity-90 max-w-700 mx-auto text-light">
                    Hệ thống tra cứu tự động đơn hàng, hóa đơn điện tử, thông tin căng cước điện tử chuẩn BWF và chính sách đổi trả minh bạch 100%.
                </p>

                <!-- Search Input Pill -->
                <div class="search-box-pill">
                    <i class="bi bi-search text-muted ms-3 fs-5"></i>
                    <input type="text" id="supportSearchInput" placeholder="Bạn cần hỗ trợ điều gì? (VD: bảo hành vợt, căng cước lbs, đổi trả...)">
                    <button type="button" id="searchBtn">Tìm Kiếm</button>
                </div>
            </div>
        </section>

        <!-- Quick Action Hub (4 Cards across full width) -->
        <section class="py-4" style="background: rgba(15, 23, 42, 0.95); border-bottom: 1px solid #e2e8f0;">
            <div class="container-fluid container-fluid-px">
                <div class="row g-3">
                    <div class="col-md-3 col-6">
                        <a href="${pageContext.request.contextPath}/order-history" class="action-hub-card">
                            <div class="action-hub-icon" style="background: linear-gradient(135deg, #2563eb, #1d4ed8);">
                                <i class="bi bi-truck"></i>
                            </div>
                            <div>
                                <div class="fw-bold text-dark">Tra Cứu Đơn Hàng</div>
                                <small class="text-muted">Theo dõi vận chuyển 24/7</small>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-3 col-6">
                        <a href="${pageContext.request.contextPath}/invoice/lookup" class="action-hub-card">
                            <div class="action-hub-icon" style="background: linear-gradient(135deg, #059669, #047857);">
                                <i class="bi bi-receipt-cutoff"></i>
                            </div>
                            <div>
                                <div class="fw-bold text-dark">Tra Cứu Hóa Đơn &amp; MST</div>
                                <small class="text-muted">Xuất HĐĐT chuẩn NĐ 123</small>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-3 col-6">
                        <a href="${pageContext.request.contextPath}/stringing/booking" class="action-hub-card">
                            <div class="action-hub-icon" style="background: linear-gradient(135deg, #d97706, #b45309);">
                                <i class="bi bi-tools"></i>
                            </div>
                            <div>
                                <div class="fw-bold text-dark">Tiến Độ Căng Cước</div>
                                <small class="text-muted">Xem số lbs &amp; thợ đan</small>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-3 col-6">
                        <a href="${pageContext.request.contextPath}/warranty/claim" class="action-hub-card">
                            <div class="action-hub-icon" style="background: linear-gradient(135deg, #dc2626, #b91c1c);">
                                <i class="bi bi-shield-check"></i>
                            </div>
                            <div>
                                <div class="fw-bold text-dark">Bảo Hành Laser FRS</div>
                                <small class="text-muted">Kích hoạt &amp; gửi yêu cầu</small>
                            </div>
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <!-- Main Content & Tabs (100% Full Width) -->
        <section class="py-5">
            <div class="container-fluid container-fluid-px">
                <div class="row g-4">
                    <!-- Left Sidebar (Tabs + Direct Support Box) -->
                    <div class="col-lg-4">
                        <div class="nav flex-column support-nav mb-4" id="v-pills-tab" role="tablist">
                            <button class="nav-link active" id="tab-faq-btn" data-bs-toggle="pill" data-bs-target="#tab-faq" type="button" role="tab">
                                <i class="bi bi-question-circle-fill text-warning"></i>
                                <span>Câu Hỏi Thường Gặp (FAQ)</span>
                            </button>
                            <button class="nav-link" id="tab-muahang-btn" data-bs-toggle="pill" data-bs-target="#tab-muahang" type="button" role="tab">
                                <i class="bi bi-cart-check text-primary"></i>
                                <span>Hướng Dẫn Mua Hàng &amp; Chọn Vợt</span>
                            </button>
                            <button class="nav-link" id="tab-thanhtoan-btn" data-bs-toggle="pill" data-bs-target="#tab-thanhtoan" type="button" role="tab">
                                <i class="bi bi-credit-card-2-front text-success"></i>
                                <span>Hướng Dẫn Thanh Toán &amp; VietQR</span>
                            </button>
                            <button class="nav-link" id="tab-dancuoc-btn" data-bs-toggle="pill" data-bs-target="#tab-dancuoc" type="button" role="tab">
                                <i class="bi bi-activity text-danger"></i>
                                <span>Dịch Vụ Căng Cước Chuẩn BWF</span>
                            </button>
                            <button class="nav-link" id="tab-doitra-btn" data-bs-toggle="pill" data-bs-target="#tab-doitra" type="button" role="tab">
                                <i class="bi bi-arrow-repeat text-info"></i>
                                <span>Chính Sách Đổi Trả Trong 7 Ngày</span>
                            </button>
                        </div>

                        <!-- Hotline Direct Box -->
                        <div class="p-4 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border shadow-sm text-center">
                            <div class="bg-success bg-opacity-10 text-success d-inline-flex p-3 rounded-circle mb-3">
                                <i class="bi bi-headset fs-2"></i>
                            </div>
                            <h5 class="fw-bold mb-1">Cần Tư Vấn Trực Tiếp?</h5>
                            <p class="text-muted small mb-3">Chuyên viên tư vấn và Kỹ thuật viên BADMINTON SHOP luôn túc trực hỗ trợ bạn.</p>
                            
                            <a href="tel:0914340309" class="btn btn-emerald text-white w-100 rounded-pill fw-bold py-2.5 mb-2 shadow-sm">
                                <i class="bi bi-telephone-fill me-1"></i> Hotline: 0914 340 309
                            </a>
                            <a href="https://zalo.me/0914340309" target="_blank" rel="noopener noreferrer" class="btn btn-light border w-100 rounded-pill text-dark fw-semibold py-2 small mb-3">
                                <i class="bi bi-chat-dots-fill text-primary me-1"></i> Chat Zalo Hỗ Trợ 24/7
                            </a>

                            <div class="pt-3 border-top text-start small text-muted">
                                <div class="mb-1"><i class="bi bi-geo-alt-fill text-success me-1"></i> 498/6 Nguyễn Tri Phương, Đà Nẵng</div>
                                <div><i class="bi bi-envelope-fill text-success me-1"></i> datnguyen632009@gmail.com</div>
                            </div>
                        </div>
                    </div>

                    <!-- Right Content (Tabs Body) -->
                    <div class="col-lg-8">
                        <div class="tab-content support-body-card" id="v-pills-tabContent">
                            
                            <!-- Tab: FAQ (Câu hỏi thường gặp) -->
                            <div class="tab-pane fade show active" id="tab-faq" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-patch-question-fill text-warning"></i> Câu Hỏi Thường Gặp Nhất
                                </h3>
                                <p class="text-secondary mb-4">Các câu hỏi được lông thủ quan tâm nhiều nhất khi mua vợt và sử dụng dịch vụ tại BADMINTON SHOP:</p>

                                <div class="accordion faq-accordion" id="faqAccordion">
                                    <!-- FAQ 1 -->
                                    <div class="accordion-item">
                                        <h2 class="accordion-header">
                                            <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">
                                                1. Người mới chơi hoặc cổ tay yếu nên chọn dòng vợt cầu lông nào?
                                            </button>
                                        </h2>
                                        <div id="faq1" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                                            <div class="accordion-body">
                                                Người mới chơi hoặc lực cổ tay trung bình nên chọn các dòng vợt có trọng lượng <strong>4U (80-84g)</strong> hoặc <strong>5U (75-79g)</strong>, thân vợt có độ dẻo vừa phải (Medium hoặc Flexible) để trợ lực tốt nhất trong các cú phông cầu cuối sân. Điểm cân bằng nên nằm ở mức cân bằng (Even Balance 290-295mm) hoặc nhẹ đầu. Các dòng vợt tiêu biểu khuyên dùng: Yonex Nanoflare 001/1000 Play, Victor DriveX 09, Li-Ning Windstorm 72.
                                            </div>
                                        </div>
                                    </div>

                                    <!-- FAQ 2 -->
                                    <div class="accordion-item">
                                        <h2 class="accordion-header">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">
                                                2. Nên căng cước bao nhiêu kg (lbs) là an toàn cho khung vợt và tay đánh?
                                            </button>
                                        </h2>
                                        <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                            <div class="accordion-body">
                                                Mức căng cước phù hợp tùy thuộc vào trình độ và thể lực:
                                                <ul class="mb-0 mt-2">
                                                    <li><strong>Người mới chơi, học sinh, nữ:</strong> 9.0kg – 10.0kg (20 – 22 lbs). Giúp cước nảy tốt, không gây đau cổ tay/khuỷu tay.</li>
                                                    <li><strong>Phong trào trung bình (1 - 2 năm):</strong> 10.2kg – 11.0kg (22.5 – 24 lbs). Cân bằng hoàn hảo giữa lực nảy và kiểm soát cầu.</li>
                                                    <li><strong>Bán chuyên / Chuyên nghiệp:</strong> 11.5kg – 12.5kg (25 – 27.5 lbs). Mặt lưới đanh, tiếng nổ vang, yêu cầu lực cổ tay phát lực tốt.</li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- FAQ 3 -->
                                    <div class="accordion-item">
                                        <h2 class="accordion-header">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">
                                                3. Làm sao phân biệt vợt Yonex / Victor chính hãng với hàng nhái trên thị trường?
                                            </button>
                                        </h2>
                                        <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                            <div class="accordion-body">
                                                100% vợt phân phối tại BADMINTON SHOP có đầy đủ:
                                                <ul class="mb-0 mt-2">
                                                    <li>Mã laser khắc chìm sắc nét trên nắp cán vợt (Cone) và thân đũa (Shaft), trùng khớp với hóa đơn điện tử hệ thống.</li>
                                                    <li>Tem 3D Hologram phản quang chống giả của hãng (như tem vàng óng của Sunrise cho dòng Yonex phân phối tại Việt Nam).</li>
                                                    <li>Nắp chụp cán vợt (Butt cap) có logo sắc nét, màu sắc chuẩn xác và mã vạch check serial trực tuyến.</li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- FAQ 4 -->
                                    <div class="accordion-item">
                                        <h2 class="accordion-header">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4">
                                                4. Tôi có thể yêu cầu xuất hóa đơn điện tử VAT cho cơ quan, doanh nghiệp không?
                                            </button>
                                        </h2>
                                        <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                            <div class="accordion-body">
                                                <strong>Có 100%!</strong> CÔNG TY TNHH THƯƠNG MẠI &amp; THỂ THAO BADMINTON SHOP PRO (MST: 048209002281) hỗ trợ xuất hóa đơn Giá trị gia tăng (VAT) hợp lệ theo Nghị định 123/2020/NĐ-CP và Thông tư 78/2021/TT-BTC. Quý khách chỉ cần tích chọn "Xuất hóa đơn công ty" khi thanh toán hoặc sử dụng trang <a href="${pageContext.request.contextPath}/invoice/lookup" class="text-success fw-bold">Tra cứu HĐĐT</a> để tải file XML/PDF có chữ ký số.
                                            </div>
                                        </div>
                                    </div>

                                    <!-- FAQ 5 -->
                                    <div class="accordion-item">
                                        <h2 class="accordion-header">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq5">
                                                5. Nếu cạch vợt với bạn đánh đôi dẫn đến nứt gãy thì có được bảo hành không?
                                            </button>
                                        </h2>
                                        <div id="faq5" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                            <div class="accordion-body">
                                                Theo quy định của các hãng vợt thế giới (Yonex, Victor, Li-Ning), bảo hành chỉ áp dụng cho lỗi cấu trúc vật liệu Carbon do nhà sản xuất (nứt tự nhiên, lún gen khi căng đúng mức lbs). Các trường hợp va chạm ngoại lực (cạch vợt đánh đôi, đập vợt vào cột lưới, đan vượt mức kg quy định) sẽ bị từ chối bảo hành. Tuy nhiên, BADMINTON SHOP hỗ trợ <strong>chính sách trợ giá 10% - 20%</strong> khi mua cây vợt mới thay thế.
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Tab: Hướng dẫn mua hàng -->
                            <div class="tab-pane fade" id="tab-muahang" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-cart-check text-primary"></i> Hướng Dẫn Mua Hàng Chuẩn BWF
                                </h3>
                                <p class="text-secondary mb-4">Các bước đặt mua thiết bị cầu lông chính hãng trên website BADMINTON SHOP:</p>

                                <div class="step-item">
                                    <div class="step-badge">1</div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Chọn Sản Phẩm &amp; Thông Số Phù Hợp</h6>
                                        <p class="text-muted small mb-0">Duyệt theo thương hiệu (Yonex, Victor, Li-Ning) hoặc dùng bộ lọc thông minh theo trọng lượng (3U/4U/5U), chu vi cán (G5/G6) và lối chơi (Công/Thủ).</p>
                                    </div>
                                </div>

                                <div class="step-item">
                                    <div class="step-badge">2</div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Tùy Chọn Căng Cước Đan Vợt</h6>
                                        <p class="text-muted small mb-0">Nếu có nhu cầu căng cước sẵn, nhập mức tension mong muốn (ví dụ 10.5 kg hoặc 23 lbs) cùng loại cước (Yonex BG65, BG65Ti, Exbolt 63, Nanogy 95).</p>
                                    </div>
                                </div>

                                <div class="step-item">
                                    <div class="step-badge">3</div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Xác Nhận Giỏ Hàng &amp; Nhập Mã Giảm Giá</h6>
                                        <p class="text-muted small mb-0">Kiểm tra số lượng, áp dụng voucher ưu đãi giảm giá và điền chính xác địa chỉ giao hàng, số điện thoại người nhận.</p>
                                    </div>
                                </div>

                                <div class="step-item">
                                    <div class="step-badge">4</div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Lựa Chọn Phương Thức Thanh Toán &amp; Đặt Hàng</h6>
                                        <p class="text-muted small mb-0">Chọn thanh toán khi nhận hàng (COD) hoặc quét mã VietQR tự động. Sau khi đặt hàng, bạn sẽ nhận được mã đơn để tra cứu tiến độ ngay lập tức.</p>
                                    </div>
                                </div>
                            </div>

                            <!-- Tab: Hướng dẫn thanh toán -->
                            <div class="tab-pane fade" id="tab-thanhtoan" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-credit-card-2-front text-success"></i> Phương Thức Thanh Toán Linh Hoạt
                                </h3>
                                <p class="text-secondary mb-4">BADMINTON SHOP hỗ trợ các cổng thanh toán an toàn, bảo mật cao cấp:</p>

                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 h-100">
                                            <h6 class="fw-bold text-success mb-2"><i class="bi bi-qr-code-scan me-2"></i> Chuyển Khoản VietQR NAPAS 24/7</h6>
                                            <p class="text-muted small mb-0">Hệ thống tạo mã VietQR động có sẵn số tiền và nội dung đơn hàng. Tiền vào tài khoản được xác nhận tự động chỉ trong vài giây.</p>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 h-100">
                                            <h6 class="fw-bold text-primary mb-2"><i class="bi bi-cash-stack me-2"></i> Thanh Toán Khi Nhận Hàng (COD)</h6>
                                            <p class="text-muted small mb-0">Khách hàng được quyền kiểm tra ngoại quan gói bưu kiện, đúng sản phẩm vợt nguyên hộp mới thanh toán tiền cho nhân viên giao hàng.</p>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 h-100">
                                            <h6 class="fw-bold text-danger mb-2"><i class="bi bi-wallet2 me-2"></i> Ví Điện Tử MoMo &amp; VNPay</h6>
                                            <p class="text-muted small mb-0">Quét mã tiện lợi qua ứng dụng ví điện tử với nhiều chương trình hoàn tiền và voucher giảm giá định kỳ.</p>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 h-100">
                                            <h6 class="fw-bold text-warning mb-2"><i class="bi bi-credit-card me-2"></i> Thẻ Quốc Tế Visa / Mastercard</h6>
                                            <p class="text-muted small mb-0">Thanh toán bảo mật chuẩn 3D-Secure qua cổng thẻ quốc tế, an tâm tuyệt đối không lưu dữ liệu thẻ của khách hàng.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Tab: Dịch vụ đan cước -->
                            <div class="tab-pane fade" id="tab-dancuoc" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-activity text-danger"></i> Dịch Vụ Căng Cước BWF Chuyên Nghiệp
                                </h3>
                                <p class="text-secondary mb-4">Quy trình căng cước máy điện tử chuẩn BWF độc quyền tại BADMINTON SHOP:</p>

                                <div class="step-item">
                                    <div class="step-badge" style="background: linear-gradient(135deg, #d97706, #b45309);">A</div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Kiểm Tra Khung &amp; Thay Gen Miễn Phí</h6>
                                        <p class="text-muted small mb-0">Kỹ thuật viên kiểm tra độ đồng đều của khung vợt trước khi lên máy. Các lỗ gen bị xoay méo hoặc nứt vỡ sẽ được thay thế gen mới 100% miễn phí để chống sập dây.</p>
                                    </div>
                                </div>

                                <div class="step-item">
                                    <div class="step-badge" style="background: linear-gradient(135deg, #d97706, #b45309);">B</div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Lên Máy Căng Điện Tử Cảm Ứng Constant-Pull</h6>
                                        <p class="text-muted small mb-0">Sử dụng máy điện tử chuẩn thi đấu thế giới, cài đặt đúng mức lbs/kg theo yêu cầu khách hàng. Hệ thống kẹp 6 điểm chống biến dạng khung vợt.</p>
                                    </div>
                                </div>

                                <div class="step-item">
                                    <div class="step-badge" style="background: linear-gradient(135deg, #d97706, #b45309);">C</div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Khóa Nút Chuẩn Yonex Tour &amp; Kiểm Định Độ Căng</h6>
                                        <p class="text-muted small mb-0">Kỹ thuật viên thực hiện chuẩn 4 nút hoặc 2 nút chuyên dụng, thắt nút thợ tinh tế không cọ xát khung, đo tần số âm thanh (sound pitch) xác nhận độ nảy trước khi bàn giao.</p>
                                    </div>
                                </div>
                            </div>

                            <!-- Tab: Đổi trả 7 ngày -->
                            <div class="tab-pane fade" id="tab-doitra" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-arrow-repeat text-info"></i> Chính Sách Đổi Trả Linh Hoạt Trong 7 Ngày
                                </h3>
                                <p class="text-secondary mb-4">BADMINTON SHOP áp dụng chính sách đổi trả minh bạch nhằm mang lại sự an tâm cao nhất:</p>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 mb-3">
                                    <h6 class="fw-bold text-dark mb-1"><i class="bi bi-check-circle-fill text-success me-2"></i> Điều Kiện Áp Dụng:</h6>
                                    <ul class="mb-0 text-muted small ps-3">
                                        <li>Trong vòng <strong>7 ngày</strong> kể từ khi nhận sản phẩm.</li>
                                        <li>Sản phẩm còn nguyên tem mác, hộp bao bì gốc của nhà sản xuất, chưa qua thi đấu trên sân.</li>
                                        <li>Vợt chưa căng cước (đối với vợt nguyên khung), giày nguyên đế chưa bám bụi sân cầu.</li>
                                    </ul>
                                </div>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                    <h6 class="fw-bold text-dark mb-1"><i class="bi bi-geo-alt-fill text-danger me-2"></i> Địa Chỉ Tiếp Nhận Đổi Trả:</h6>
                                    <p class="text-muted small mb-0">
                                        Quý khách mang trực tiếp hoặc gửi chuyển phát nhanh về: <strong>498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, TP. Đà Nẵng</strong> (Người nhận: Bộ phận CSKH - ĐT: 0914 340 309).
                                    </p>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Interactive Support Search
        const searchInput = document.getElementById('supportSearchInput');
        const searchBtn = document.getElementById('searchBtn');

        function doSearch() {
            const q = searchInput.value.toLowerCase().trim();
            if (!q) return;

            // Search in FAQ
            const faqItems = document.querySelectorAll('.faq-accordion .accordion-item');
            let foundInFaq = false;
            faqItems.forEach(item => {
                const text = item.textContent.toLowerCase();
                if (text.includes(q)) {
                    foundInFaq = true;
                    const collapseEl = item.querySelector('.accordion-collapse');
                    const bsCollapse = bootstrap.Collapse.getOrCreateInstance(collapseEl);
                    bsCollapse.show();
                    item.scrollIntoView({ behavior: 'smooth', block: 'center' });
                }
            });

            if (foundInFaq) {
                const faqTabBtn = document.getElementById('tab-faq-btn');
                bootstrap.Tab.getOrCreateInstance(faqTabBtn).show();
            } else if (q.includes('mua') || q.includes('chọn') || q.includes('vợt')) {
                bootstrap.Tab.getOrCreateInstance(document.getElementById('tab-muahang-btn')).show();
            } else if (q.includes('toán') || q.includes('vietqr') || q.includes('momo') || q.includes('cod')) {
                bootstrap.Tab.getOrCreateInstance(document.getElementById('tab-thanhtoan-btn')).show();
            } else if (q.includes('cước') || q.includes('đan') || q.includes('căng') || q.includes('lbs') || q.includes('kg')) {
                bootstrap.Tab.getOrCreateInstance(document.getElementById('tab-dancuoc-btn')).show();
            } else if (q.includes('đổi') || q.includes('trả') || q.includes('size')) {
                bootstrap.Tab.getOrCreateInstance(document.getElementById('tab-doitra-btn')).show();
            }
        }

        searchBtn.addEventListener('click', doSearch);
        searchInput.addEventListener('keyup', (e) => { if (e.key === 'Enter') doSearch(); });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>