<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giới thiệu - BADMINTON SHOP | Thế Giới Vợt Cầu Lông Chính Hãng</title>
    <meta name="description" content="Hệ thống phân phối vợt cầu lông chính hãng Yonex, Victor, Li-Ning, Mizuno và xưởng căng cước điện tử chuẩn BWF hàng đầu tại Việt Nam.">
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
            --brand-surface: #1e293b;
            --brand-accent: #f59e0b;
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

        /* 100% Full Width Hero Section */
        .hero-banner-full {
            background: linear-gradient(135deg, #064e3b 0%, #065f46 35%, #047857 70%, #0f172a 100%);
            position: relative;
            padding: 5.5rem 0 4.5rem;
            color: white;
            overflow: hidden;
            width: 100%;
            box-shadow: 0 10px 40px rgba(5, 150, 105, 0.25);
        }

        .hero-banner-full::before {
            content: '';
            position: absolute;
            inset: 0;
            background: radial-gradient(circle at 15% 40%, rgba(16, 185, 129, 0.25) 0%, transparent 60%),
                        radial-gradient(circle at 85% 60%, rgba(245, 158, 11, 0.15) 0%, transparent 55%);
            pointer-events: none;
        }

        .hero-badge {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            padding: 0.5rem 1.25rem;
            border-radius: 50rem;
            font-weight: 700;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            color: #a7f3d0;
        }

        .hero-title {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: clamp(2rem, 4.5vw, 3.4rem);
            line-height: 1.15;
            letter-spacing: -0.5px;
            margin-top: 1rem;
            margin-bottom: 1rem;
        }

        .hero-lead {
            font-size: 1.15rem;
            opacity: 0.92;
            line-height: 1.75;
            max-width: 820px;
            margin: 0 auto;
        }

        /* Metric Counters Row */
        .metric-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 1.25rem;
            padding: 1.5rem 1rem;
            text-align: center;
            transition: all 0.3s ease;
        }
        .metric-card:hover {
            transform: translateY(-4px);
            background: rgba(255, 255, 255, 0.15);
            border-color: rgba(16, 185, 129, 0.5);
        }
        .metric-val {
            font-family: 'Montserrat', sans-serif;
            font-size: clamp(1.8rem, 3vw, 2.4rem);
            font-weight: 900;
            color: #34d399;
            line-height: 1;
            margin-bottom: 0.4rem;
        }
        .metric-lbl {
            font-size: 0.85rem;
            color: #e2e8f0;
            font-weight: 600;
            letter-spacing: 0.2px;
        }

        /* Content Blocks */
        .content-section {
            padding: 5rem 0;
            width: 100%;
        }

        .section-tag {
            font-size: 0.8rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--brand-primary);
            background: rgba(5, 150, 105, 0.1);
            padding: 0.4rem 1rem;
            border-radius: 50rem;
            display: inline-block;
            margin-bottom: 0.75rem;
        }

        .section-heading {
            font-family: 'Montserrat', sans-serif;
            font-weight: 800;
            font-size: clamp(1.75rem, 3vw, 2.4rem);
            color: #0f172a;
            letter-spacing: -0.5px;
            margin-bottom: 1.25rem;
        }

        .pro-card {
            background: rgba(15, 23, 42, 0.95);
            border-radius: 1.5rem;
            border: 1px solid #e2e8f0;
            box-shadow: 0 10px 30px -10px rgba(15, 23, 42, 0.06);
            padding: 2.25rem;
            height: 100%;
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .pro-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 20px 40px -15px rgba(5, 150, 105, 0.18);
            border-color: rgba(5, 150, 105, 0.3);
        }

        .icon-circle-lg {
            width: 68px;
            height: 68px;
            border-radius: 1.25rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.75rem;
            margin-bottom: 1.5rem;
            background: var(--brand-gradient);
            color: #ffffff;
            box-shadow: 0 8px 20px rgba(5, 150, 105, 0.3);
        }

        /* Role Architecture Grid */
        .role-badge {
            font-size: 0.75rem;
            font-weight: 800;
            letter-spacing: 0.5px;
            padding: 0.3rem 0.75rem;
            border-radius: 50rem;
        }

        .timeline-step {
            position: relative;
            padding-left: 2rem;
            border-left: 2px solid #e2e8f0;
            margin-bottom: 2rem;
        }
        .timeline-step::before {
            content: '';
            position: absolute;
            left: -9px;
            top: 4px;
            width: 16px;
            height: 16px;
            border-radius: 50%;
            background: #10b981;
            border: 3px solid #ffffff;
            box-shadow: 0 0 0 2px #059669;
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
            <div class="container-fluid container-fluid-px text-center position-relative">
                <div class="hero-badge mb-3">
                    <i class="bi bi-patch-check-fill text-warning"></i>
                    <span>HỆ THỐNG VỢT CẦU LÔNG CHÍNH HÃNG &amp; XƯỞNG CĂNG CƯỚC BWF CHUYÊN NGHIỆP</span>
                </div>
                <h1 class="hero-title">BADMINTON SHOP</h1>
                <p class="hero-lead">
                    Đồng hành cùng cộng đồng lông thủ Việt Nam với 100% thiết bị cầu lông đỉnh cao từ <strong>Yonex, Victor, Li-Ning, Mizuno, Apacs</strong>. Dịch vụ đan cước máy điện tử chuẩn BWF, bảo hành điện tử FRS 2026 và cam kết đền bù gấp 10 lần nếu phát hiện hàng không chính hãng.
                </p>

                <!-- 4 Metrics Key Stats -->
                <div class="row g-3 g-md-4 mt-4 pt-2 justify-content-center">
                    <div class="col-6 col-md-3">
                        <div class="metric-card">
                            <div class="metric-val">100%</div>
                            <div class="metric-lbl">Chính Hãng Ủy Quyền</div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="metric-card">
                            <div class="metric-val">25.000+</div>
                            <div class="metric-lbl">Vợt Đan Cước Chuẩn BWF</div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="metric-card">
                            <div class="metric-val">50.000+</div>
                            <div class="metric-lbl">Lông Thủ Toàn Quốc</div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="metric-card">
                            <div class="metric-val">12 Th.</div>
                            <div class="metric-lbl">Bảo Hành Điện Tử FRS</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Brand Story & Mission (Full Width) -->
        <section class="content-section bg-dark text-white border border-secondary border-opacity-25">
            <div class="container-fluid container-fluid-px">
                <div class="row g-5 align-items-center">
                    <div class="col-lg-6">
                        <span class="section-tag">KHỞI NGUỒN ĐAM MÊ</span>
                        <h2 class="section-heading">Từ sân cầu phong trào đến chuỗi phân phối thể thao chuyên nghiệp</h2>
                        <p class="text-secondary fs-6 leading-relaxed mb-3">
                            <strong>BADMINTON SHOP PRO &amp; ACADEMY</strong> được thành lập bởi những người yêu thích và gắn bó bền bỉ với bộ môn cầu lông. Chúng tôi hiểu rằng, mỗi cú đập cầu (Smash), cú ve cầu (Backhand) hay những pha thủ lưới phản tạt đều cần một cây vợt có điểm cân bằng, độ dẻo thân vợt và lực căng cước chuẩn xác đến từng milimet.
                        </p>
                        <p class="text-secondary fs-6 leading-relaxed mb-4">
                            Tại BADMINTON SHOP, chúng tôi không chỉ bán lẻ dụng cụ thể thao, chúng tôi là <strong>người đồng hành kỹ thuật</strong> cùng bạn. Từ việc đo đạc lực cổ tay, tư vấn mã vợt 3U/4U/5U phù hợp với lối đánh công thủ, đến xưởng căng cước bằng máy điện tử cảm biến lực đạt tiêu chuẩn Liên đoàn Cầu lông Thế giới (BWF).
                        </p>
                        <div class="row g-3 pt-2">
                            <div class="col-sm-6">
                                <div class="d-flex align-items-center gap-3 p-3 rounded-3 bg-dark text-white border border-secondary border-opacity-25 border">
                                    <i class="bi bi-shield-fill-check fs-2 text-success"></i>
                                    <div>
                                        <div class="fw-bold text-dark">Cam kết chính hãng</div>
                                        <small class="text-muted">Đền 10 lần nếu hàng giả</small>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="d-flex align-items-center gap-3 p-3 rounded-3 bg-dark text-white border border-secondary border-opacity-25 border">
                                    <i class="bi bi-lightning-charge-fill fs-2 text-warning"></i>
                                    <div>
                                        <div class="fw-bold text-dark">Căng cước hỏa tốc</div>
                                        <small class="text-muted">Lấy liền sau 30-45 phút</small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="position-relative">
                            <div class="p-3 bg-dark text-white border border-secondary border-opacity-25 rounded-4 shadow-sm border border-2 border-white">
                                <img src="https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?q=80&w=2070&auto=format&fit=crop" 
                                     alt="Showroom Badminton Shop Pro" 
                                     class="img-fluid rounded-4 shadow" style="width: 100%; height: 420px; object-fit: cover;">
                            </div>
                            <div class="position-absolute bottom-0 start-0 m-4 p-3 bg-dark text-white rounded-3 shadow-lg d-none d-sm-flex align-items-center gap-3 border border-secondary" style="max-width: 320px;">
                                <i class="bi bi-geo-alt-fill text-danger fs-3"></i>
                                <div>
                                    <div class="fw-bold text-white small">Showroom &amp; Xưởng Căng Cước</div>
                                    <small class="text-light opacity-75">498/6 Nguyễn Tri Phương, Đà Nẵng</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- BWF Stringing Workshop (Full Width Highlight) -->
        <section class="content-section" style="background: linear-gradient(180deg, #f1f5f9 0%, #e2e8f0 100%);">
            <div class="container-fluid container-fluid-px">
                <div class="text-center max-w-700 mx-auto mb-5">
                    <span class="section-tag">CÔNG NGHỆ &amp; TAY NGHỀ</span>
                    <h2 class="section-heading">Xưởng Căng Cước Máy Điện Tử Đạt Chuẩn BWF</h2>
                    <p class="text-secondary fs-6">
                        Quy trình đan vợt khép kín được thực hiện bởi đội ngũ Kỹ thuật viên (Technician) có chứng chỉ tay nghề, kiểm soát lực căng chính xác tuyệt đối.
                    </p>
                </div>

                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="pro-card">
                            <div class="icon-circle-lg">
                                <i class="bi bi-cpu-fill"></i>
                            </div>
                            <h4 class="fw-bold mb-2">Máy Căng Điện Tử Constant Pull</h4>
                            <p class="text-secondary small leading-relaxed mb-0">
                                Trang bị máy căng cước điện tử công nghệ Constant-Pull hiện đại nhất (Victor C-7032 Pro / Yonex Precision 9.0), tự động bù lực kéo khi dây chùng, giúp giữ cân lâu hơn 40% so với máy cơ truyền thống.
                            </p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="pro-card">
                            <div class="icon-circle-lg">
                                <i class="bi bi-layers-fill"></i>
                            </div>
                            <h4 class="fw-bold mb-2">Chuẩn Đan 4 Nút Yonex &amp; 2 Nút</h4>
                            <p class="text-secondary small leading-relaxed mb-0">
                                Áp dụng chuẩn đan 4 nút chuyên nghiệp theo tiêu chuẩn các giải đấu Thế giới (Yonex International Standard), chia đều lực căng dọc - ngang, chống méo đầu vợt và bảo vệ khung Carbon nguyên bản.
                            </p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="pro-card">
                            <div class="icon-circle-lg">
                                <i class="bi bi-shield-check"></i>
                            </div>
                            <h4 class="fw-bold mb-2">Bảo Hành Lực Căng 3 Ngày</h4>
                            <p class="text-secondary small leading-relaxed mb-0">
                                Duy nhất tại BADMINTON SHOP: Cam kết bảo hành cước trong vòng 3 ngày kể từ khi hoàn thiện. Đứt dây do lỗi thi công hoặc tuột nút sẽ được căng lại dây mới 100% hoàn toàn miễn phí.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- 5-Role Architectural Excellence -->
        <section class="content-section bg-dark text-white border border-secondary border-opacity-25">
            <div class="container-fluid container-fluid-px">
                <div class="text-center max-w-700 mx-auto mb-5">
                    <span class="section-tag">KIẾN TRÚC VẬN HÀNH 5 CẤP</span>
                    <h2 class="section-heading">Hệ Thống Phân Quyền Chuyên Nghiệp &amp; Chuẩn Hóa</h2>
                    <p class="text-secondary fs-6">
                        Hệ thống BADMINTON SHOP được xây dựng trên mô hình 5 phân quyền chuẩn chỉ, đảm bảo mọi luồng nghiệp vụ từ kho bãi đến tay khách hàng diễn ra chuẩn xác.
                    </p>
                </div>

                <div class="row g-4">
                    <!-- Role 1: Admin -->
                    <div class="col-lg-4 col-md-6">
                        <div class="pro-card">
                            <div class="d-flex align-items-center justify-content-between mb-3">
                                <div class="icon-circle-lg mb-0" style="background: linear-gradient(135deg, #dc2626, #b91c1c);">
                                    <i class="bi bi-shield-lock-fill"></i>
                                </div>
                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle role-badge">QUẢN TRỊ VIÊN</span>
                            </div>
                            <h5 class="fw-bold text-dark">Admin — Điều Hành Tối Cao</h5>
                            <p class="text-secondary small mb-3">
                                Nắm toàn quyền quản trị hệ thống: phân quyền người dùng, cấu hình chính sách, theo dõi doanh thu lãi/lỗ P&amp;L, duyệt chiết khấu và giám sát chất lượng toàn diện.
                            </p>
                            <ul class="list-unstyled small text-muted mb-0 d-flex flex-column gap-1">
                                <li><i class="bi bi-check2 text-danger me-1"></i> Phân quyền 5 vai trò trong NguoiDung</li>
                                <li><i class="bi bi-check2 text-danger me-1"></i> Báo cáo tài chính &amp; Radar thời gian thực</li>
                            </ul>
                        </div>
                    </div>

                    <!-- Role 2: Customer -->
                    <div class="col-lg-4 col-md-6">
                        <div class="pro-card">
                            <div class="d-flex align-items-center justify-content-between mb-3">
                                <div class="icon-circle-lg mb-0" style="background: linear-gradient(135deg, #2563eb, #1d4ed8);">
                                    <i class="bi bi-person-heart"></i>
                                </div>
                                <span class="badge bg-primary-subtle text-primary border border-primary-subtle role-badge">KHÁCH HÀNG</span>
                            </div>
                            <h5 class="fw-bold text-dark">Customer — Khách Hàng Thành Viên</h5>
                            <p class="text-secondary small mb-3">
                                Trải nghiệm mua sắm mượt mà: duyệt danh mục, đặt lịch đan cước online, theo dõi hành trình đơn hàng, tra cứu hóa đơn điện tử &amp; kích hoạt bảo hành laser.
                            </p>
                            <ul class="list-unstyled small text-muted mb-0 d-flex flex-column gap-1">
                                <li><i class="bi bi-check2 text-primary me-1"></i> Tích lũy điểm thưởng &amp; Ưu đãi sinh nhật</li>
                                <li><i class="bi bi-check2 text-primary me-1"></i> Tra cứu hóa đơn &amp; MST trực tuyến</li>
                            </ul>
                        </div>
                    </div>

                    <!-- Role 3: Technician -->
                    <div class="col-lg-4 col-md-6">
                        <div class="pro-card">
                            <div class="d-flex align-items-center justify-content-between mb-3">
                                <div class="icon-circle-lg mb-0" style="background: linear-gradient(135deg, #d97706, #b45309);">
                                    <i class="bi bi-tools"></i>
                                </div>
                                <span class="badge bg-warning-subtle text-warning border border-warning-subtle role-badge">KỸ THUẬT VIÊN</span>
                            </div>
                            <h5 class="fw-bold text-dark">Technician — Bàn Làm Việc Thợ Đan</h5>
                            <p class="text-secondary small mb-3">
                                Kỹ thuật viên thao tác trực tiếp tại bàn làm việc (`/technician`): tiếp nhận phiếu đan vợt, ghi nhận số lbs/kg thực tế, kiểm định lỗi khung vợt bảo hành.
                            </p>
                            <ul class="list-unstyled small text-muted mb-0 d-flex flex-column gap-1">
                                <li><i class="bi bi-check2 text-warning me-1"></i> Xử lý phiếu đan vợt chuẩn 2/4 nút BWF</li>
                                <li><i class="bi bi-check2 text-warning me-1"></i> Giám định cấu trúc Carbon bảo hành</li>
                            </ul>
                        </div>
                    </div>

                    <!-- Role 4: Staff -->
                    <div class="col-lg-4 col-md-6">
                        <div class="pro-card">
                            <div class="d-flex align-items-center justify-content-between mb-3">
                                <div class="icon-circle-lg mb-0" style="background: linear-gradient(135deg, #059669, #047857);">
                                    <i class="bi bi-shop"></i>
                                </div>
                                <span class="badge bg-success-subtle text-success border border-success-subtle role-badge">NHÂN VIÊN BÁN HÀNG</span>
                            </div>
                            <h5 class="fw-bold text-dark">Staff — Thu Ngân POS &amp; Ca Làm Việc</h5>
                            <p class="text-secondary small mb-3">
                                Vận hành quầy bán hàng trực tiếp: thanh toán tiền mặt/chuyển khoản VietQR, quản lý ca làm việc (`CA_LAM_VIEC`), tư vấn sản phẩm và xác nhận đơn giao hàng.
                            </p>
                            <ul class="list-unstyled small text-muted mb-0 d-flex flex-column gap-1">
                                <li><i class="bi bi-check2 text-success me-1"></i> Chốt ca làm việc &amp; Bàn giao doanh thu</li>
                                <li><i class="bi bi-check2 text-success me-1"></i> Xử lý đơn hàng đa kênh trực tiếp</li>
                            </ul>
                        </div>
                    </div>

                    <!-- Role 5: Warehouse -->
                    <div class="col-lg-4 col-md-6">
                        <div class="pro-card">
                            <div class="d-flex align-items-center justify-content-between mb-3">
                                <div class="icon-circle-lg mb-0" style="background: linear-gradient(135deg, #7c3aed, #6d28d9);">
                                    <i class="bi bi-boxes"></i>
                                </div>
                                <span class="badge bg-purple-subtle text-purple border border-purple-subtle role-badge" style="background: rgba(124,58,237,0.1); color: #7c3aed;">THỦ KHO</span>
                            </div>
                            <h5 class="fw-bold text-dark">Warehouse — Quản Lý Kho &amp; Nhà Cung Cấp</h5>
                            <p class="text-secondary small mb-3">
                                Kiểm soát nhập xuất tồn kho hàng hóa: lập phiếu nhập kho (`PHIEU_NHAP_KHO`) theo phương pháp FIFO, quản lý danh mục nhà cung cấp (`NHA_CUNG_CAP`) chính hãng.
                            </p>
                            <ul class="list-unstyled small text-muted mb-0 d-flex flex-column gap-1">
                                <li><i class="bi bi-check2 text-purple me-1" style="color: #7c3aed;"></i> Nhập kho theo giá lô hàng thực tế</li>
                                <li><i class="bi bi-check2 text-purple me-1" style="color: #7c3aed;"></i> Cảnh báo tồn kho tối thiểu an toàn</li>
                            </ul>
                        </div>
                    </div>

                    <!-- Quality Promise Card -->
                    <div class="col-lg-4 col-md-6">
                        <div class="pro-card bg-dark text-white border-0 shadow-lg position-relative overflow-hidden">
                            <div class="icon-circle-lg mb-3" style="background: linear-gradient(135deg, #10b981, #059669);">
                                <i class="bi bi-award-fill"></i>
                            </div>
                            <h5 class="fw-bold text-white">Chất Lượng Vàng 2026</h5>
                            <p class="text-light opacity-75 small mb-3">
                                Mỗi quy trình tại BADMINTON SHOP được thiết lập chặt chẽ nhằm đem lại sự yên tâm tuyệt đối cho khách hàng và đối tác trên cả nước.
                            </p>
                            <a href="${pageContext.request.contextPath}/products" class="btn btn-emerald text-white rounded-pill px-4 py-2 small fw-bold">
                                Khám Phá Sản Phẩm <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Legal Corporate Profile Section (Pháp Lý Doanh Nghiệp) -->
        <section class="content-section" style="background: #060911; border-top: 1px solid #e2e8f0;">
            <div class="container-fluid container-fluid-px">
                <div class="text-center max-w-700 mx-auto mb-5">
                    <span class="section-tag">HỒ SƠ PHÁP LÝ MINH BẠCH</span>
                    <h2 class="section-heading">Thông Tin Đăng Ký Kinh Doanh Chính Thức</h2>
                    <p class="text-secondary fs-6">
                        BADMINTON SHOP tuân thủ 100% quy định pháp luật thương mại điện tử Việt Nam, công khai minh bạch toàn bộ thông tin đăng ký doanh nghiệp và xuất hóa đơn VAT theo quy chuẩn.
                    </p>
                </div>

                <div class="p-4 p-md-5 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border shadow-sm">
                    <div class="row g-4 align-items-center">
                        <div class="col-lg-6 border-end-lg">
                            <h5 class="fw-bold text-success mb-3 d-flex align-items-center gap-2">
                                <i class="bi bi-patch-check-fill text-success"></i> Giấy Phép Đăng Ký Doanh Nghiệp
                            </h5>
                            <ul class="list-unstyled d-flex flex-column gap-3 mb-0" style="font-size: 0.95rem; line-height: 1.7;">
                                <li><strong>Tên doanh nghiệp:</strong> CÔNG TY TNHH THƯƠNG MẠI &amp; THỂ THAO BADMINTON SHOP PRO</li>
                                <li><strong>Tên tiếng Anh:</strong> BADMINTON SHOP PRO &amp; ACADEMY CO., LTD</li>
                                <li><strong>Mã số thuế (MST):</strong> <span class="badge bg-success-subtle text-success fs-6 px-2.5 py-1 fw-bold">048209002281</span> (Sở KH&amp;ĐT TP. Đà Nẵng cấp)</li>
                                <li><strong>Người đại diện pháp luật:</strong> Ông Nguyễn Tiến Đạt — Giám Đốc Điều Hành (Founder &amp; CEO)</li>
                                <li><strong>Ngành nghề chính:</strong> Bán lẻ dụng cụ thể dục thể thao, vợt và phụ kiện cầu lông chính hãng; Dịch vụ căng cước máy điện tử chuẩn BWF.</li>
                            </ul>
                        </div>
                        <div class="col-lg-6 ps-lg-4">
                            <h5 class="fw-bold text-success mb-3 d-flex align-items-center gap-2">
                                <i class="bi bi-geo-alt-fill text-success"></i> Trụ Sở &amp; Kênh Liên Hệ Chính Thức
                            </h5>
                            <ul class="list-unstyled d-flex flex-column gap-3 mb-0" style="font-size: 0.95rem; line-height: 1.7;">
                                <li><strong>Trụ sở &amp; Showroom:</strong> 498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành phố Đà Nẵng</li>
                                <li><strong>Hotline CSKH / Đặt hàng:</strong> <a href="tel:0914340309" class="text-decoration-none fw-bold text-dark">0914 340 309</a></li>
                                <li><strong>Hòm thư điện tử:</strong> <a href="mailto:datnguyen632009@gmail.com" class="text-decoration-none text-secondary">datnguyen632009@gmail.com</a></li>
                                <li><strong>Thời gian mở cửa:</strong> 8:00 – 22:00 (Thứ 2 – Chủ Nhật, mở cửa xuyên suốt Lễ, Tết)</li>
                                <li><strong>Tra cứu hóa đơn &amp; MST:</strong> <a href="${pageContext.request.contextPath}/invoice/lookup" class="text-decoration-none text-success fw-bold">Tra cứu HĐĐT trực tuyến &rarr;</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- CTA Section -->
        <section class="py-5 text-white" style="background: linear-gradient(135deg, #064e3b 0%, #0f172a 100%);">
            <div class="container-fluid container-fluid-px text-center py-3">
                <h3 class="fw-black display-6 mb-3">Sẵn Sàng Nâng Tầm Trận Cầu Của Bạn?</h3>
                <p class="text-light opacity-75 fs-5 max-w-700 mx-auto mb-4">
                    Ghé thăm Showroom BADMINTON SHOP tại Đà Nẵng hoặc trải nghiệm đặt hàng trực tuyến với dịch vụ giao hàng nhanh và bảo hành chính hãng toàn diện.
                </p>
                <div class="d-flex justify-content-center gap-3 flex-wrap">
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-emerald text-white rounded-pill px-4 py-2.5 fw-bold shadow-lg">
                        <i class="bi bi-cart3 me-1"></i> Mua Sắm Vợt Ngay
                    </a>
                    <a href="${pageContext.request.contextPath}/stringing/booking" class="btn btn-outline-light rounded-pill px-4 py-2.5 fw-bold">
                        <i class="bi bi-tools me-1"></i> Đặt Lịch Căng Cước BWF
                    </a>
                    <a href="${pageContext.request.contextPath}/contact" class="btn btn-outline-warning rounded-pill px-4 py-2.5 fw-bold">
                        <i class="bi bi-chat-dots-fill me-1"></i> Liên Hệ Tư Vấn
                    </a>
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