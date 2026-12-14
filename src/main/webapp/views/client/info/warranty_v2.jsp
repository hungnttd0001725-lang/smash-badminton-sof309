<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chính Sách Bảo Hành Tiêu Chuẩn - BADMINTON SHOP</title>
    <meta name="description" content="Chính sách bảo hành tiêu chuẩn FRS 2026 chính hãng Yonex, Victor, Li-Ning, Mizuno tại BADMINTON SHOP. Kích hoạt bảo hành điện tử theo mã laser seri.">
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

        .brand-badge-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 0.35rem 0.85rem;
            border-radius: 50rem;
            font-weight: 700;
            font-size: 0.8rem;
            background: #0b1329;
            border: 1px solid #cbd5e1;
            color: #334155;
            margin-right: 0.5rem;
            margin-bottom: 0.5rem;
        }
    </style>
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
                    <i class="bi bi-shield-check text-warning me-1"></i> BẢO HÀNH ĐIỆN TỬ FRS 2026 THEO SỐ SERI LASER
                </span>
                <h1 class="hero-title">Chính Sách Bảo Hành Tiêu Chuẩn</h1>
                <p class="fs-5 opacity-90 max-w-700 mx-auto text-light">
                    Cam kết chất lượng 100% chính hãng từ Yonex, Victor, Li-Ning, Mizuno, Apacs. Đổi mới 100% khi phát hiện lỗi cấu trúc vật liệu Carbon nhà sản xuất.
                </p>

                <div class="d-flex justify-content-center gap-3 mt-4 flex-wrap">
                    <a href="${pageContext.request.contextPath}/warranty/claim" class="btn btn-emerald text-white rounded-pill px-4 py-2.5 fw-bold shadow-lg">
                        <i class="bi bi-search me-1"></i> Tra Cứu Bảo Hành Laser Online
                    </a>
                    <a href="tel:0914340309" class="btn btn-outline-light rounded-pill px-4 py-2.5 fw-bold">
                        <i class="bi bi-telephone-fill me-1"></i> Hotline: 0914 340 309
                    </a>
                </div>
            </div>
        </section>

        <!-- Brand Warranty Period Strip -->
        <section class="py-3 bg-dark text-white border border-secondary border-opacity-25 border-bottom">
            <div class="container-fluid container-fluid-px text-center">
                <span class="small text-muted me-3 fw-semibold">Thời Hạn Bảo Hành Chính Hãng:</span>
                <span class="brand-badge-pill"><strong class="text-primary">Yonex:</strong> 90 Ngày (3 Tháng)</span>
                <span class="brand-badge-pill"><strong class="text-danger">Li-Ning:</strong> 90 Ngày (3 Tháng)</span>
                <span class="brand-badge-pill"><strong class="text-info">Mizuno:</strong> 90 Ngày (3 Tháng)</span>
                <span class="brand-badge-pill"><strong class="text-warning">Victor:</strong> 60 Ngày (2 Tháng)</span>
                <span class="brand-badge-pill"><strong class="text-success">Apacs:</strong> 60 Ngày (2 Tháng)</span>
            </div>
        </section>

        <!-- Main Content & Tabs (100% Full Width) -->
        <section class="py-5">
            <div class="container-fluid container-fluid-px">
                <div class="row g-4">
                    <!-- Left Sidebar Nav -->
                    <div class="col-lg-4">
                        <div class="nav flex-column policy-nav mb-4" id="v-pills-tab" role="tablist">
                            <button class="nav-link active" data-bs-toggle="pill" data-bs-target="#tab-vot" type="button" role="tab">
                                <i class="bi bi-shield-check text-success"></i>
                                <span>Bảo Hành Vợt Cầu Lông</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-giay" type="button" role="tab">
                                <i class="bi bi-bootstrap-fill text-primary"></i>
                                <span>Bảo Hành Giày Thể Thao</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-dancuoc" type="button" role="tab">
                                <i class="bi bi-activity text-warning"></i>
                                <span>Bảo Hành Căng Cước 3 Ngày</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-tuchoi" type="button" role="tab">
                                <i class="bi bi-exclamation-octagon-fill text-danger"></i>
                                <span>Trường Hợp Từ Chối Bảo Hành</span>
                            </button>
                            <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-quytrinh" type="button" role="tab">
                                <i class="bi bi-arrow-repeat text-info"></i>
                                <span>Quy Trình Giám Định &amp; Đổi Mới</span>
                            </button>
                        </div>

                        <!-- Service Center Card -->
                        <div class="p-4 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border shadow-sm">
                            <h6 class="fw-bold text-dark mb-3 d-flex align-items-center gap-2">
                                <i class="bi bi-building text-success"></i> Trung Tâm Tiếp Nhận Bảo Hành
                            </h6>
                            <ul class="list-unstyled small text-muted d-flex flex-column gap-2 mb-3">
                                <li><strong>Đơn vị:</strong> CÔNG TY TNHH THƯƠNG MẠI &amp; THỂ THAO BADMINTON SHOP PRO</li>
                                <li><strong>MST:</strong> <span class="badge bg-success-subtle text-success fw-bold">048209002281</span></li>
                                <li><strong>Địa chỉ:</strong> 498/6 Nguyễn Tri Phương, P. Hòa Cường, Q. Hải Châu, TP. Đà Nẵng</li>
                                <li><strong>Hotline KTV:</strong> <a href="tel:0914340309" class="text-dark fw-bold text-decoration-none">0914 340 309</a></li>
                                <li><strong>Email:</strong> datnguyen632009@gmail.com</li>
                                <li><strong>Giờ tiếp nhận:</strong> 8:00 – 22:00 (Hàng ngày)</li>
                            </ul>
                            <div class="alert alert-light border small mb-0">
                                <i class="bi bi-box-seam text-primary me-1"></i> Khách hàng ở xa đóng hộp carton cứng và gửi về địa chỉ trên kèm ghi chú SĐT.
                            </div>
                        </div>
                    </div>

                    <!-- Right Content (Tabs Body) -->
                    <div class="col-lg-8">
                        <div class="tab-content policy-body-card" id="v-pills-tabContent">
                            
                            <!-- Tab: Vợt -->
                            <div class="tab-pane fade show active" id="tab-vot" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-shield-check text-success"></i> Bảo Hành Vợt Cầu Lông Chính Hãng
                                </h3>
                                <p class="text-secondary leading-relaxed mb-4">
                                    BADMINTON SHOP là đại lý phân phối chính thức của <strong>Yonex, Victor, Li-Ning, Mizuno, Apacs</strong>. Chính sách bảo hành áp dụng nghiêm ngặt theo tiêu chuẩn của hãng:
                                </p>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 mb-3">
                                    <h6 class="fw-bold text-dark mb-2"><i class="bi bi-check-circle-fill text-success me-2"></i> Điều Kiện Hợp Lệ Được Bảo Hành:</h6>
                                    <ul class="mb-0 text-muted small ps-3 d-flex flex-column gap-1">
                                        <li>Vợt bị nứt, gãy khung hoặc sụp lún gen tự nhiên do lỗi cấu trúc vật liệu Carbon trong quá trình thi đấu bình thường.</li>
                                        <li>Vợt được đan cước trong phạm vi lực căng (tension lbs) do nhà sản xuất quy định in trên đũa vợt.</li>
                                        <li>Số seri laser trên nắp cán (Cone) và thân vợt trùng khớp với số seri lưu trên hệ thống hóa đơn điện tử BADMINTON SHOP.</li>
                                    </ul>
                                </div>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                    <h6 class="fw-bold text-dark mb-2"><i class="bi bi-gift-fill text-primary me-2"></i> Quyền Lợi Khách Hàng:</h6>
                                    <p class="text-muted small mb-0">
                                        Khi Hãng xác nhận sản phẩm bị lỗi do nhà sản xuất, khách hàng được <strong>đổi mới 100% một cây vợt cùng mã nguyên tem mác</strong>. Nếu dòng vợt đó đã ngừng sản xuất, khách hàng được đổi sang dòng vợt tương đương hoặc có giá trị cao hơn (bù chênh lệch).
                                    </p>
                                </div>
                            </div>

                            <!-- Tab: Giày -->
                            <div class="tab-pane fade" id="tab-giay" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-bootstrap-fill text-primary"></i> Bảo Hành Giày Cầu Lông Chuyên Dụng
                                </h3>
                                <p class="text-secondary leading-relaxed mb-4">
                                    Giày cầu lông chuyên dụng yêu cầu độ bám sân và khả năng giảm chấn cao khi tiếp đất:
                                </p>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25 mb-3">
                                    <h6 class="fw-bold text-dark mb-2"><i class="bi bi-calendar-check text-primary me-2"></i> Thời Hạn &amp; Phạm Vi:</h6>
                                    <ul class="mb-0 text-muted small ps-3 d-flex flex-column gap-1">
                                        <li>Bảo hành <strong>30 ngày</strong> đối với lỗi kỹ thuật: bung chỉ may viền, tróc keo dán đế Power Cushion / Bounce do lỗi ép nhiệt của nhà máy.</li>
                                        <li><strong>Đặc quyền trọn đời:</strong> Hỗ trợ dán keo nhiệt chuyên dụng và may đế gia cố hoàn toàn miễn phí tại Showroom Đà Nẵng trong suốt vòng đời sử dụng giày.</li>
                                    </ul>
                                </div>
                            </div>

                            <!-- Tab: Căng Cước -->
                            <div class="tab-pane fade" id="tab-dancuoc" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-activity text-warning"></i> Bảo Hành Lực Căng Cước 3 Ngày
                                </h3>
                                <p class="text-secondary leading-relaxed mb-4">
                                    Chính sách độc quyền duy nhất chỉ có tại xưởng đan BADMINTON SHOP:
                                </p>

                                <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                    <h6 class="fw-bold text-dark mb-2"><i class="bi bi-patch-check-fill text-warning me-2"></i> Cam Kết Giữ Cân &amp; Đan Lại Miễn Phí:</h6>
                                    <p class="text-muted small mb-2">
                                        Toàn bộ vợt căng tại xưởng đan điện tử chuẩn BWF của chúng tôi được bảo hành <strong>3 ngày (72 giờ)</strong>. Nếu xảy ra tình trạng đứt dây do cọ sát nút thắt thợ, tụt chốt khóa nút, hoặc giảm cân đột ngột không rõ nguyên nhân:
                                    </p>
                                    <span class="badge bg-warning text-dark px-3 py-1.5 fw-bold">ĐƯỢC CĂNG LẠI DÂY MỚI 100% HOÀN TOÀN MIỄN PHÍ</span>
                                </div>
                            </div>

                            <!-- Tab: Từ Chối -->
                            <div class="tab-pane fade" id="tab-tuchoi" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-danger">
                                    <i class="bi bi-exclamation-octagon-fill text-danger"></i> Các Trường Hợp TỪ CHỐI Bảo Hành
                                </h3>
                                <p class="text-secondary leading-relaxed mb-4">
                                    Các trường hợp sau sẽ không thuộc phạm vi bảo hành của hãng và hệ thống:
                                </p>

                                <div class="p-3.5 border border-danger-subtle rounded-3 bg-danger-subtle text-danger mb-3">
                                    <ul class="mb-0 small ps-3 d-flex flex-column gap-2">
                                        <li><strong>Va chạm ngoại lực rõ ràng:</strong> Cạch vợt trong đánh đôi, đập vào cột lưới, va đập mạnh xuống mặt sân cứng làm móp méo Carbon.</li>
                                        <li><strong>Căng cước vượt mức tension tối đa:</strong> Thân vợt ghi Max 28 lbs nhưng khách hàng yêu cầu căng 30-31 lbs dẫn đến sập khung.</li>
                                        <li><strong>Bảo quản nhiệt độ sai cách:</strong> Để vợt trong cốp xe máy, cốp xe ô tô đóng kín dưới trời nắng gắt làm biến dạng kết cấu keo Carbon.</li>
                                        <li><strong>Mã laser bị cạo xóa:</strong> Số seri trên cone/shaft bị mài mòn, cạo sửa hoặc tem chống giả bị bóc rách không đối chiếu được.</li>
                                    </ul>
                                </div>
                                <p class="text-muted small">
                                    * Với các trường hợp từ chối bảo hành, BADMINTON SHOP hỗ trợ <strong>chính sách trợ giá 10% – 20%</strong> khi mua cây vợt mới thay thế.
                                </p>
                            </div>

                            <!-- Tab: Quy Trình -->
                            <div class="tab-pane fade" id="tab-quytrinh" role="tabpanel">
                                <h3 class="fw-bold mb-3 d-flex align-items-center gap-2 text-dark">
                                    <i class="bi bi-arrow-repeat text-info"></i> Quy Trình Xử Lý Minh Bạch 3 Bước
                                </h3>
                                <p class="text-secondary leading-relaxed mb-4">
                                    Quy trình xử lý bảo hành điện tử nhanh gọn, minh bạch từng giai đoạn:
                                </p>

                                <div class="d-flex flex-column gap-3">
                                    <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                        <div class="fw-bold text-dark mb-1"><span class="badge bg-primary me-2">Bước 1</span> Tiếp nhận &amp; Cấp mã biên nhận điện tử</div>
                                        <p class="text-muted small mb-0">Kỹ thuật viên kiểm tra sơ bộ hiện trạng, đối chiếu mã seri laser và phát hành mã phiếu bảo hành điện tử để khách hàng theo dõi trực tiếp trên website.</p>
                                    </div>
                                    <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                        <div class="fw-bold text-dark mb-1"><span class="badge bg-warning text-dark me-2">Bước 2</span> Giám định kỹ thuật cùng Hãng</div>
                                        <p class="text-muted small mb-0">Cây vợt được chuyển về Trung tâm giám định của hãng (Yonex / Victor / Li-Ning). Chuyên gia dùng máy quét kết cấu sợi Carbon để xác định nguyên nhân gãy nứt.</p>
                                    </div>
                                    <div class="p-3.5 border rounded-3 bg-dark text-white border border-secondary border-opacity-25">
                                        <div class="fw-bold text-dark mb-1"><span class="badge bg-success me-2">Bước 3</span> Thông báo kết quả &amp; Bàn giao vợt mới</div>
                                        <p class="text-muted small mb-0">Trong vòng 7 – 14 ngày làm việc, hệ thống gửi SMS/Email kết luận của Hãng. Khách hàng nhận ngay cây vợt mới 100% tại Showroom hoặc nhận qua bưu điện tận nhà.</p>
                                    </div>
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
