<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quy Định Chung & Điều Kiện Độ Tuổi (18+) - BADMINTON SHOP</title>
    <meta name="description" content="Điều khoản dịch vụ, quy định giao dịch thương mại điện tử và điều kiện độ tuổi thành viên (18+) tại hệ thống BADMINTON SHOP.">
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
            font-size: clamp(1.8rem, 4vw, 3.2rem);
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
                    <i class="bi bi-shield-check text-warning me-1"></i> GIAO DỊCH MINH BẠCH &amp; ĐIỀU KIỆN THÀNH VIÊN CHUẨN MỰC
                </span>
                <h1 class="hero-title">Quy Định Chung &amp; Điều Kiện Độ Tuổi (18+)</h1>
                <p class="fs-5 opacity-90 max-w-700 mx-auto text-light">
                    Các điều khoản và quy định điều chỉnh việc đăng ký tài khoản thành viên, mua sắm và sử dụng dịch vụ tại BADMINTON SHOP.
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
                            <button class="nav-link active" data-bs-toggle="pill" data-bs-target="#tab-age18" type="button" role="tab">
                                <i class="bi bi-shield-exclamation text-warning"></i>
                                <span>1. Điều Kiện Độ Tuổi (18+ Rule)</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-taikhoan" type="button" role="tab">
                                <i class="bi bi-person-badge text-primary"></i>
                                <span>2. Quy Định Tài Khoản &amp; Phân Quyền</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-muaban" type="button" role="tab">
                                <i class="bi bi-cart-check text-success"></i>
                                <span>3. Giao Dịch Mua Bán &amp; Hóa Đơn VAT</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-trachnhiem" type="button" role="tab">
                                <i class="bi bi-hand-thumbs-up-fill text-info"></i>
                                <span>4. Quyền Hạn &amp; Trách Nhiệm Các Bên</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-tranhchap" type="button" role="tab">
                                <i class="bi bi-bank text-danger"></i>
                                <span>5. Pháp Nhân &amp; Giải Quyết Tranh Chấp</span>
                            </button>
                        </div>

                        <!-- 18+ Requirement Highlight Card -->
                        <div class="p-4 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border border-warning shadow-sm">
                            <div class="d-flex align-items-center gap-3 mb-3">
                                <span class="badge bg-warning text-dark fs-5 rounded-circle p-2" style="width: 44px; height: 44px; display: flex; align-items: center; justify-content: center; font-weight: 900;">18+</span>
                                <div>
                                    <h6 class="fw-bold mb-0 text-dark">Tiêu Chuẩn Độ Tuổi Giao Dịch</h6>
                                    <small class="text-muted">Tự động xác thực năm sinh</small>
                                </div>
                            </div>
                            <p class="small text-muted mb-0 leading-relaxed">
                                Hệ thống tự động đối chiếu năm sinh của khách hàng tại biểu mẫu đăng ký thành viên. Khách hàng phải từ đủ 18 tuổi trở lên để có thể tự xác lập giao dịch thanh toán trực tuyến độc lập.
                            </p>
                        </div>
                    </div>

                    <!-- Right Content (Tabs Body) -->
                    <div class="col-lg-8">
                        <div class="tab-content policy-body-card" id="v-pills-tabContent">
                            
                            <!-- Tab 1: 18+ Rule -->
                            <div class="tab-pane fade show active" id="tab-age18" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-shield-exclamation text-warning"></i> Quy Định Bắt Buộc Về Độ Tuổi (18+ Mandatory)
                                </h3>
                                
                                <div class="alert alert-warning border-0 bg-warning bg-opacity-10 text-dark p-3.5 rounded-3 mb-4 d-flex align-items-start gap-3">
                                    <i class="bi bi-exclamation-triangle-fill fs-3 text-warning flex-shrink-0"></i>
                                    <div>
                                        <strong class="d-block mb-1">Chính sách tuân thủ pháp luật thương mại điện tử:</strong>
                                        Khách hàng đăng ký tài khoản thành viên trên hệ thống BADMINTON SHOP phải từ <strong>đủ 18 tuổi trở lên</strong> (Hệ thống tính toán tự động: Năm hiện tại - Năm sinh $\ge$ 18 tuổi).
                                    </div>
                                </div>

                                <p class="text-secondary leading-relaxed mb-3">
                                    Người chưa đủ 18 tuổi (vị thành niên) khi có nhu cầu mua sắm thiết bị cầu lông có giá trị cao phải được sự đồng ý, giám sát của phụ huynh hoặc người giám hộ hợp pháp.
                                </p>
                                <p class="text-secondary leading-relaxed mb-0">
                                    BADMINTON SHOP có quyền từ chối cung cấp dịch vụ hoặc tạm khóa tài khoản nếu phát hiện thông tin khai báo ngày tháng năm sinh không trung thực.
                                </p>
                            </div>

                            <!-- Tab 2: Tài khoản & Phân quyền -->
                            <div class="tab-pane fade" id="tab-taikhoan" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-person-badge text-primary"></i> Quy Định Về Tài Khoản &amp; 5 Phân Quyền Vận Hành
                                </h3>
                                <p class="text-secondary leading-relaxed mb-3">
                                    Hệ thống phân định rạch ròi 5 vai trò chức năng trong cơ sở dữ liệu (`NGUOI_DUNG`):
                                </p>

                                <ul class="text-muted small ps-3 d-flex flex-column gap-2 mb-4">
                                    <li><strong>Admin (Quản trị viên):</strong> Nắm toàn quyền thiết lập hệ thống, phân quyền người dùng, đối soát tài chính và quản lý hoạt động toàn diện.</li>
                                    <li><strong>Customer (Khách hàng):</strong> Mua sắm, đặt lịch căng cước, tra cứu hóa đơn điện tử, quản lý hồ sơ và tích lũy điểm thưởng.</li>
                                    <li><strong>Technician (Kỹ thuật viên):</strong> Thợ đan vợt chuyên môn, thao tác máy căng điện tử BWF và thực hiện thẩm định bảo hành vợt.</li>
                                    <li><strong>Staff (Nhân viên bán hàng):</strong> Vận hành thu ngân quầy POS, quản trị ca làm việc (`CA_LAM_VIEC`), tư vấn bán lẻ trực tiếp.</li>
                                    <li><strong>Warehouse (Thủ kho):</strong> Quản lý tồn kho hàng hóa, kiểm tra nhập hàng từ nhà cung cấp (`PHIEU_NHAP_KHO`).</li>
                                </ul>

                                <p class="text-secondary small mb-0">
                                    Người dùng có trách nhiệm tự bảo mật thông tin đăng nhập và chịu hoàn toàn trách nhiệm với mọi hoạt động phát sinh từ tài khoản của mình.
                                </p>
                            </div>

                            <!-- Tab 3: Mua bán & Hóa đơn VAT -->
                            <div class="tab-pane fade" id="tab-muaban" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-cart-check text-success"></i> Giao Dịch Mua Bán &amp; Hóa Đơn Điện Tử VAT
                                </h3>
                                <p class="text-secondary leading-relaxed mb-3">
                                    Toàn bộ giá sản phẩm niêm yết trên website BADMINTON SHOP là <strong>giá bán lẻ đã bao gồm thuế Giá trị gia tăng (VAT)</strong>:
                                </p>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 mb-3">
                                    <h6 class="fw-bold text-dark mb-1"><i class="bi bi-receipt text-success me-1"></i> Xuất Hóa Đơn Điện Tử VAT Hợp Pháp:</h6>
                                    <p class="text-muted small mb-0">
                                        Doanh nghiệp phát hành hóa đơn điện tử khởi tạo từ máy tính tiền có mã của cơ quan thuế theo Nghị định 123/2020/NĐ-CP và Thông tư 78/2021/TT-BTC. Khách hàng cá nhân hoặc doanh nghiệp dễ dàng tra cứu và tải hóa đơn tại mục <a href="${pageContext.request.contextPath}/invoice/lookup" class="text-success fw-bold">Tra cứu HĐ &amp; MST</a>.
                                    </p>
                                </div>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                    <h6 class="fw-bold text-dark mb-1"><i class="bi bi-truck text-primary me-1"></i> Chính Sách Giao Nhận &amp; Kiểm Hàng:</h6>
                                    <p class="text-muted small mb-0">
                                        Khách hàng được quyền đồng kiểm ngoại quan gói hàng cùng nhân viên chuyển phát (hộp carton còn nguyên niêm phong, vợt còn nguyên tem nhãn) trước khi thanh toán tiền mặt (COD).
                                    </p>
                                </div>
                            </div>

                            <!-- Tab 4: Quyền hạn & Trách nhiệm -->
                            <div class="tab-pane fade" id="tab-trachnhiem" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-hand-thumbs-up-fill text-info"></i> Trách Nhiệm Của Các Bên
                                </h3>
                                
                                <div class="d-flex flex-column gap-3">
                                    <div class="p-3 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                        <strong class="text-dark d-block mb-1">Cam kết của BADMINTON SHOP:</strong>
                                        <ul class="text-muted small ps-3 mb-0">
                                            <li>Cam kết 100% sản phẩm có nguồn gốc xuất xứ chính hãng từ Yonex, Victor, Li-Ning, Mizuno, Apacs. Đền bù gấp 10 lần nếu phát hiện hàng giả mạo.</li>
                                            <li>Thực hiện căng cước máy điện tử chuẩn BWF, bảo hành tension 3 ngày.</li>
                                            <li>Bảo mật tuyệt đối thông tin khách hàng theo Nghị định 13/2023/NĐ-CP.</li>
                                        </ul>
                                    </div>

                                    <div class="p-3 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                        <strong class="text-dark d-block mb-1">Trách nhiệm của khách hàng:</strong>
                                        <ul class="text-muted small ps-3 mb-0">
                                            <li>Cung cấp chính xác thông tin giao nhận hàng và số điện thoại liên lạc.</li>
                                            <li>Không sử dụng mã độc, công cụ can thiệp hoặc tấn công xâm nhập hệ thống website.</li>
                                            <li>Thanh toán đầy đủ và đúng hẹn giá trị đơn hàng đã xác nhận.</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                            <!-- Tab 5: Pháp nhân & Tranh chấp -->
                            <div class="tab-pane fade" id="tab-tranhchap" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-bank text-danger"></i> Pháp Nhân Chủ Quản &amp; Thẩm Quyền Giải Quyết Tranh Chấp
                                </h3>
                                
                                <div class="p-4 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border mb-4">
                                    <ul class="list-unstyled mb-0 d-flex flex-column gap-2" style="font-size: 0.95rem;">
                                        <li><strong>Chủ quản website:</strong> CÔNG TY TNHH THƯƠNG MẠI &amp; THỂ THAO BADMINTON SHOP PRO</li>
                                        <li><strong>Mã số doanh nghiệp (MST):</strong> <span class="badge bg-success-subtle text-success fs-6 fw-bold">048209002281</span></li>
                                        <li><strong>Đại diện pháp luật:</strong> Ông Nguyễn Tiến Đạt — Giám Đốc Điều Hành (Founder &amp; CEO)</li>
                                        <li><strong>Địa chỉ:</strong> 498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành Phố Đà Nẵng</li>
                                        <li><strong>Hotline:</strong> 0914 340 309 | <strong>Email:</strong> datnguyen632009@gmail.com</li>
                                    </ul>
                                </div>

                                <p class="text-secondary small leading-relaxed mb-0">
                                    Mọi tranh chấp phát sinh giữa hai bên trước hết được ưu tiên giải quyết trên tinh thần thương lượng và hòa giải nhằm bảo vệ tối đa quyền lợi người tiêu dùng. Trường hợp không đạt được thỏa thuận, tranh chấp sẽ được đưa ra giải quyết tại <strong>Tòa án nhân dân có thẩm quyền tại Thành phố Đà Nẵng</strong> theo quy định của pháp luật Việt Nam.
                                </p>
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
