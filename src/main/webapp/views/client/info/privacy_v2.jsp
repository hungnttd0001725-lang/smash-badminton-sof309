<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chính Sách Bảo Mật Thông Tin - BADMINTON SHOP</title>
    <meta name="description" content="Chính sách bảo mật thông tin khách hàng tại BADMINTON SHOP, tuân thủ Nghị định 13/2023/NĐ-CP và tiêu chuẩn an ninh mã hóa dữ liệu PBKDF2/SSL.">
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

        .policy-nav .nav-link {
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
        .policy-nav .nav-link:hover {
            border-color: #10b981;
            color: #059669;
            transform: translateX(4px);
        }
        .policy-nav .nav-link.active {
            background: var(--brand-gradient);
            color: #ffffff;
            border-color: transparent;
            box-shadow: 0 8px 20px rgba(5, 150, 105, 0.25);
            transform: translateX(4px);
        }

        .policy-body-card {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #e2e8f0;
            border-radius: 1.5rem;
            padding: 2.5rem;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.04);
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
                    <i class="bi bi-shield-lock-fill text-warning me-1"></i> TUÂN THỦ NGHỊ ĐỊNH 13/2023/NĐ-CP &amp; CHUẨN AN TOÀN DỮ LIỆU
                </span>
                <h1 class="hero-title">Chính Sách Bảo Mật Thông Tin</h1>
                <p class="fs-5 opacity-90 max-w-700 mx-auto text-light">
                    Cam kết bảo vệ tuyệt đối thông tin định danh cá nhân, dữ liệu đặt hàng, số điện thoại, mật khẩu và dữ liệu thanh toán số của khách hàng.
                </p>
            </div>
        </section>

        <!-- Main Content & Tabs (100% Full Width) -->
        <section class="py-5">
            <div class="container-fluid container-fluid-px">
                <div class="row g-4">
                    <!-- Left Sidebar Nav -->
                    <div class="col-lg-4">
                        <div class="nav flex-column policy-nav mb-4" id="v-pills-tab" role="tablist">
                            <button class="nav-link active" data-bs-toggle="pill" data-bs-target="#tab-thuthap" type="button" role="tab">
                                <i class="bi bi-box-arrow-in-down text-primary"></i>
                                <span>1. Mục Đích &amp; Dữ Liệu Thu Thập</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-phamvi" type="button" role="tab">
                                <i class="bi bi-share text-success"></i>
                                <span>2. Phạm Vi Sử Dụng Thông Tin</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-congnghe" type="button" role="tab">
                                <i class="bi bi-cpu text-warning"></i>
                                <span>3. Công Nghệ &amp; An Toàn Dữ Liệu</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-quyenloi" type="button" role="tab">
                                <i class="bi bi-person-check-fill text-info"></i>
                                <span>4. Quyền Của Chủ Thể Dữ Liệu</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-phaply" type="button" role="tab">
                                <i class="bi bi-building text-danger"></i>
                                <span>5. Đơn Vị Quản Lý &amp; Tiếp Nhận</span>
                            </button>
                        </div>

                        <!-- Data Protection Seal Card -->
                        <div class="p-4 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border shadow-sm">
                            <div class="d-flex align-items-center gap-3 mb-3">
                                <i class="bi bi-patch-check-fill text-success fs-2"></i>
                                <div>
                                    <div class="fw-bold text-dark">Bảo Mật Tiêu Chuẩn 2026</div>
                                    <small class="text-muted">Mã hóa PBKDF2 &amp; SSL 256-bit</small>
                                </div>
                            </div>
                            <p class="small text-muted mb-0 leading-relaxed">
                                Dữ liệu mật khẩu tài khoản được mã hóa bằng thuật toán băm an toàn, đảm bảo ngay cả quản trị viên hệ thống cũng không thể đọc được mật khẩu gốc của người dùng.
                            </p>
                        </div>
                    </div>

                    <!-- Right Content (Tabs Body) -->
                    <div class="col-lg-8">
                        <div class="tab-content policy-body-card" id="v-pills-tabContent">
                            
                            <!-- Tab 1: Mục đích & Dữ liệu thu thập -->
                            <div class="tab-pane fade show active" id="tab-thuthap" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-box-arrow-in-down text-primary"></i> Mục Đích &amp; Dữ Liệu Thu Thập
                                </h3>
                                <p class="text-secondary leading-relaxed mb-4">
                                    Khi Quý khách đăng ký tài khoản hoặc đặt mua hàng tại website BADMINTON SHOP, hệ thống thu thập các thông tin tối thiểu cần thiết để phục vụ giao dịch:
                                </p>
                                
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <div class="p-3 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                            <strong class="text-dark d-block mb-1"><i class="bi bi-person-badge text-primary me-1"></i> Thông Tin Định Danh:</strong>
                                            <p class="text-muted small mb-0">Họ và tên, số điện thoại, địa chỉ nhận hàng, địa chỉ email, ngày tháng năm sinh (nhằm xác thực đủ điều kiện 18+ theo quy định pháp luật).</p>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="p-3 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                            <strong class="text-dark d-block mb-1"><i class="bi bi-receipt text-success me-1"></i> Thông Tin Giao Dịch:</strong>
                                            <p class="text-muted small mb-0">Mã đơn hàng, chủng loại vợt/giày, thông số căng cước lbs/kg mong muốn, mã số thuế doanh nghiệp (nếu có nhu cầu xuất HĐĐT).</p>
                                        </div>
                                    </div>
                                </div>

                                <div class="alert alert-light border mt-4 small mb-0">
                                    <i class="bi bi-info-circle-fill text-primary me-1"></i> Quý khách có trách nhiệm cung cấp thông tin chính xác và tự bảo mật tên đăng nhập, mật khẩu của tài khoản cá nhân.
                                </div>
                            </div>

                            <!-- Tab 2: Phạm vi sử dụng -->
                            <div class="tab-pane fade" id="tab-phamvi" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-share text-success"></i> Phạm Vi Sử Dụng Thông Tin
                                </h3>
                                <p class="text-secondary leading-relaxed mb-3">
                                    Dữ liệu của Quý khách chỉ được BADMINTON SHOP sử dụng trong các hoạt động phục vụ trực tiếp cho quyền lợi khách hàng:
                                </p>
                                
                                <ul class="text-muted small ps-3 d-flex flex-column gap-2 mb-4">
                                    <li>Xác nhận đơn hàng, điều phối bưu tá đóng gói và bàn giao cho đơn vị vận chuyển uy tín (GHTK, Viettel Post, GHN).</li>
                                    <li>Kỹ thuật viên đối chiếu số điện thoại và tên để xử lý phiếu căng cước đan vợt BWF chính xác theo yêu cầu.</li>
                                    <li>Phát hành hóa đơn điện tử hợp pháp và kích hoạt mã bảo hành laser FRS trên hệ thống điện toán đám mây.</li>
                                    <li>Gửi thông báo cập nhật trạng thái đơn hàng, xác nhận chuyển khoản và các chương trình ưu đãi tri ân thành viên.</li>
                                    <li><strong>Tuyệt đối không bán, cho thuê hay tiết lộ</strong> dữ liệu cá nhân khách hàng cho bất kỳ bên thứ ba nào vì mục đích thương mại.</li>
                                </ul>
                            </div>

                            <!-- Tab 3: Công nghệ an toàn dữ liệu -->
                            <div class="tab-pane fade" id="tab-congnghe" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-cpu text-warning"></i> Công Nghệ &amp; An Toàn Dữ Liệu
                                </h3>
                                <p class="text-secondary leading-relaxed mb-4">
                                    BADMINTON SHOP áp dụng các tiêu chuẩn an ninh mạng hàng đầu bảo vệ dữ liệu người dùng:
                                </p>

                                <div class="d-flex flex-column gap-3">
                                    <div class="p-3 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-start gap-3">
                                        <i class="bi bi-shield-lock-fill text-success fs-3 flex-shrink-0"></i>
                                        <div>
                                            <strong class="text-dark d-block">Mã hóa mật khẩu chuẩn PBKDF2 / BCrypt</strong>
                                            <small class="text-muted">Mật khẩu được băm một chiều với Salt ngẫu nhiên, ngăn chặn hoàn toàn nguy cơ rò rỉ kể cả khi cơ sở dữ liệu bị truy cập trái phép.</small>
                                        </div>
                                    </div>

                                    <div class="p-3 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-start gap-3">
                                        <i class="bi bi-lock-fill text-primary fs-3 flex-shrink-0"></i>
                                        <div>
                                            <strong class="text-dark d-block">Bảo vệ phiên đăng nhập &amp; Chống tấn công CSRF</strong>
                                            <small class="text-muted">Tất cả các biểu mẫu gửi liên hệ, đặt hàng, cập nhật hồ sơ đều được bảo vệ bởi bộ lọc CSRFFilter và RateLimitFilter ngăn chặn spam và mã độc.</small>
                                        </div>
                                    </div>

                                    <div class="p-3 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-start gap-3">
                                        <i class="bi bi-shield-shaded text-danger fs-3 flex-shrink-0"></i>
                                        <div>
                                            <strong class="text-dark d-block">Mã hóa đường truyền SSL/TLS 256-Bit</strong>
                                            <small class="text-muted">Toàn bộ thông tin trao đổi giữa trình duyệt web và máy chủ được mã hóa toàn vẹn, bảo vệ an toàn trên mọi kết nối công cộng.</small>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Tab 4: Quyền của chủ thể dữ liệu -->
                            <div class="tab-pane fade" id="tab-quyenloi" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-person-check-fill text-info"></i> Quyền Của Khách Hàng (Nghị định 13/2023/NĐ-CP)
                                </h3>
                                <p class="text-secondary leading-relaxed mb-3">
                                    Tuân thủ Nghị định 13/2023/NĐ-CP về bảo vệ dữ liệu cá nhân, Quý khách có toàn quyền:
                                </p>

                                <ul class="text-muted small ps-3 d-flex flex-column gap-2 mb-4">
                                    <li><strong>Quyền xem &amp; Chỉnh sửa:</strong> Tự do đăng nhập vào trang Hồ sơ cá nhân (`/profile`) để cập nhật họ tên, địa chỉ, số điện thoại hoặc đổi mật khẩu.</li>
                                    <li><strong>Quyền yêu cầu xóa dữ liệu:</strong> Yêu cầu hệ thống đóng băng hoặc xóa toàn bộ dữ liệu tài khoản khi không còn nhu cầu giao dịch qua hotline hoặc email hỗ trợ.</li>
                                    <li><strong>Quyền khiếu nại:</strong> Gửi khiếu nại nếu phát hiện thông tin cá nhân bị sử dụng sai mục đích hoặc vượt quá phạm vi đã thỏa thuận.</li>
                                </ul>
                            </div>

                            <!-- Tab 5: Pháp nhân quản lý -->
                            <div class="tab-pane fade" id="tab-phaply" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-building text-danger"></i> Đơn Vị Thu Thập &amp; Chịu Trách Nhiệm Pháp Lý
                                </h3>
                                <div class="p-4 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border">
                                    <ul class="list-unstyled mb-0 d-flex flex-column gap-2" style="font-size: 0.95rem;">
                                        <li><strong>Tên doanh nghiệp:</strong> CÔNG TY TNHH THƯƠNG MẠI &amp; THỂ THAO BADMINTON SHOP PRO</li>
                                        <li><strong>Mã số thuế (MST):</strong> <span class="badge bg-success-subtle text-success fs-6 fw-bold">048209002281</span></li>
                                        <li><strong>Người đại diện pháp luật:</strong> Ông Nguyễn Tiến Đạt — Giám Đốc Điều Hành (Founder &amp; CEO)</li>
                                        <li><strong>Trụ sở chính:</strong> 498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành Phố Đà Nẵng</li>
                                        <li><strong>Hotline tiếp nhận khiếu nại bảo mật:</strong> <a href="tel:0914340309" class="text-dark fw-bold text-decoration-none">0914 340 309</a></li>
                                        <li><strong>Email chuyên trách bảo mật:</strong> <a href="mailto:datnguyen632009@gmail.com" class="text-secondary text-decoration-none">datnguyen632009@gmail.com</a></li>
                                    </ul>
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
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
