<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tổng Quan Tài Khoản — BadmintonShop VIP 2026</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    
    <!-- Bootstrap 5.3.3 & Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=JetBrains+Mono:wght@400;500;600;700&family=Montserrat:wght@500;600;700;800&display=swap" rel="stylesheet">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    
    <style>
        :root {
            --ft-primary: #059669;
            --ft-primary-dark: #064e3b;
            --ft-primary-light: #10b981;
            --ft-bg: #f8fafc;
            --font-sans: 'Inter', system-ui, -apple-system, sans-serif;
            --font-mono: 'JetBrains Mono', monospace;
            --font-heading: 'Montserrat', sans-serif;
        }

        body {
            font-family: var(--font-sans);
            background-color: var(--ft-bg);
            color: #1e293b;
            min-height: 100vh;
        }

        .font-mono { font-family: var(--font-mono) !important; }
        .font-heading { font-family: var(--font-heading) !important; }

        .radar-hero {
            background: linear-gradient(135deg, #091222 0%, #064e3b 55%, #047857 100%);
            border-radius: 24px;
            padding: 2.25rem 2rem;
            color: #ffffff;
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 20px 40px -15px rgba(6, 78, 59, 0.4);
        }

        .radar-hero::after {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 350px;
            height: 350px;
            background: radial-gradient(circle, rgba(16, 185, 129, 0.25) 0%, transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }

        .radar-card-dark {
            background: linear-gradient(135deg, #0b1329 0%, #1e293b 100%);
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: #ffffff;
            border-radius: 20px;
        }

        .pulse-live {
            width: 10px;
            height: 10px;
            background: #ef4444;
            border-radius: 50%;
            display: inline-block;
            box-shadow: 0 0 0 rgba(239, 68, 68, 0.7);
            animation: pulse 1.6s infinite;
        }

        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(239, 68, 68, 0.7); }
            70% { box-shadow: 0 0 0 10px rgba(239, 68, 68, 0); }
            100% { box-shadow: 0 0 0 0 rgba(239, 68, 68, 0); }
        }

        .kpi-card {
            background: rgba(15, 23, 42, 0.95);
            border-radius: 20px;
            border: 1px solid #e2e8f0;
            padding: 1.5rem;
            transition: all 0.25s ease;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
        }

        .kpi-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 24px -6px rgba(0, 0, 0, 0.1);
            border-color: #cbd5e1;
        }

        .status-badge-step {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            border-radius: 9999px;
            font-size: 0.8rem;
            font-weight: 700;
        }

        /* High Contrast, Ultra-Legible Dark Cyber Stringing Table 2026 */
        .stringing-bright-table {
            --bs-table-bg: #0b1528 !important;
            --bs-table-color: #f8fafc !important;
            --bs-table-border-color: rgba(255, 255, 255, 0.12) !important;
            --bs-table-hover-bg: #1a2744 !important;
            --bs-table-hover-color: #ffffff !important;
            background-color: #0b1528 !important;
            color: #f8fafc !important;
            border-collapse: separate !important;
            border-spacing: 0 !important;
            width: 100% !important;
            margin-bottom: 0 !important;
        }

        .stringing-bright-table thead th {
            background-color: #162444 !important;
            color: #ffffff !important;
            font-weight: 700 !important;
            font-size: 0.82rem !important;
            letter-spacing: 0.8px !important;
            text-transform: uppercase !important;
            padding: 14px 16px !important;
            white-space: nowrap !important;
            border-bottom: 2px solid #38bdf8 !important;
            box-shadow: none !important;
        }

        .stringing-bright-table tbody td {
            background-color: #0b1528 !important;
            color: #f8fafc !important;
            padding: 14px 16px !important;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08) !important;
            box-shadow: none !important;
            vertical-align: middle !important;
            white-space: nowrap !important;
        }

        .stringing-bright-table tbody tr:hover td {
            background-color: #1a2744 !important;
            color: #ffffff !important;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px py-4">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-3">
            <ol class="breadcrumb bg-transparent p-0 align-items-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profile" class="text-decoration-none text-muted">Tài khoản</a></li>
                <li class="breadcrumb-item active text-primary fw-bold" aria-current="page">Tổng Quan Tài Khoản (Customer Dashboard)</li>
            </ol>
        </nav>

        <div class="row g-4">
            <!-- SIDEBAR ACCOUNTS -->
            <div class="col-lg-4 col-xl-3 col-xxl-3">
                <jsp:include page="/views/layout/account_sidebar_v2.jsp" />
            </div>

            <!-- MAIN COMMAND CENTER CONTENT -->
            <div class="col-lg-8 col-xl-9 col-xxl-9">
                <!-- HERO RADAR BANNER (VIP PRO TELEMETRY 2026) -->
                <div class="radar-hero vip-telemetry-hud vip-telemetry-grid border-beam-pro position-relative">
                    <div class="ambient-glow-orb-emerald" style="top: -120px; right: -60px;"></div>
                    <div class="ambient-glow-orb-gold" style="bottom: -100px; left: 5%;"></div>
                    <div class="row align-items-center position-relative" style="z-index: 2;">
                        <div class="col-lg-8">
                            <div class="d-flex align-items-center gap-2 mb-2">
                                <span class="vip-hologram-tag">
                                    <span class="live-beacon-pulse"></span>
                                    <span>BẢNG ĐIỀU KHIỂN KHÁCH HÀNG</span>
                                </span>
                                <span class="badge bg-warning text-dark rounded-pill px-3 py-1 font-monospace fw-bold" style="font-size: 0.75rem; letter-spacing: 0.5px;">
                                    <i class="bi bi-patch-check-fill me-1"></i>${vipTier}
                                </span>
                            </div>
                            <h3 class="fw-bold mb-2 font-heading text-white">
                                Tổng Quan Tài Khoản Khách Hàng <span class="vip-shimmer-text-gold">(Customer Dashboard)</span>
                            </h3>
                            <p class="text-white-50 mb-3 small" style="max-width: 640px;">
                                Quản lý toàn diện: Hàng đợi căng cước đan vợt, hồ sơ bảo hành Serial Laser, tiến độ đơn hàng và đối soát thanh toán trực tuyến thế hệ mới.
                            </p>
                            <div class="d-flex flex-wrap gap-2">
                                <a href="${pageContext.request.contextPath}/stringing/booking" class="btn-vip-gold rounded-pill px-3.5 py-2 fw-bold d-inline-flex align-items-center gap-2 shadow-sm">
                                    <i class="bi bi-activity"></i> Đặt Lịch Đan Vợt Ngay
                                </a>
                                <a href="${pageContext.request.contextPath}/warranty/claim" class="btn-vip-pro rounded-pill px-3.5 py-2 fw-semibold d-inline-flex align-items-center gap-2">
                                    <i class="bi bi-patch-check"></i> Tra Cứu Bảo Hành Laser
                                </a>
                                <c:if test="${totalDebt > 0}">
                                    <a href="${pageContext.request.contextPath}/customer/debt" class="btn btn-danger rounded-pill px-3.5 py-2 fw-bold d-inline-flex align-items-center gap-2 shadow-sm" style="box-shadow: 0 10px 25px -5px rgba(239, 68, 68, 0.5) !important;">
                                        <i class="bi bi-qr-code-scan"></i> Quyết Toán VietQR (<fmt:formatNumber value="${totalDebt}" pattern="#,##0" />&nbsp;đồng)
                                    </a>
                                </c:if>
                            </div>
                        </div>
                        <div class="col-lg-4 d-none d-lg-block text-end">
                            <div class="p-3 bg-black bg-opacity-35 rounded-4 border border-white border-opacity-15 text-center shadow-lg backdrop-blur">
                                <div class="text-white-50 small mb-1 tracking-wider text-uppercase" style="font-size: 0.72rem; letter-spacing: 1px;">Mã Khách Hàng VIP</div>
                                <div class="fs-3 fw-bold font-mono text-warning">KH<fmt:formatNumber value="${currentUser.maNguoiDung}" pattern="00000"/></div>
                                <div class="small text-white-50 mt-1 d-flex align-items-center justify-content-center gap-1">
                                    <i class="bi bi-star-fill text-warning"></i>
                                    <span class="text-white fw-bold counter-val" data-count="${points}">${points}</span>
                                    <span>Điểm Tích Lũy</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- TOP 4 RADAR KPI CARDS (VIP PRO 3D GLASS) -->
                <div class="row g-3 mb-4">
                    <!-- 1. Total Spending & Orders -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card vip-pro-card h-100 p-3.5">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <span class="text-muted small fw-semibold">Tổng Mua Hàng</span>
                                <div class="p-2 bg-success-subtle text-success rounded-3"><i class="bi bi-currency-dollar fs-5"></i></div>
                            </div>
                            <div class="fs-5 fw-bold font-mono text-dark mb-1">
                                <span class="counter-val" data-count="${totalSpent}"><fmt:formatNumber value="${totalSpent}" pattern="#,##0" /></span>đồng</div>
                            <div class="small text-muted d-flex justify-content-between align-items-center">
                                <span>Đơn xong: <strong>${completedOrders}</strong> / ${totalOrders}</span>
                                <a href="${pageContext.request.contextPath}/order-history" class="text-decoration-none small text-success fw-bold"><i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>

                    <!-- 2. Stringing Queue -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card vip-pro-card h-100 p-3.5">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <span class="text-muted small fw-semibold">Hàng Đợi Đan Vợt</span>
                                <div class="p-2 bg-warning-subtle text-warning rounded-3"><i class="bi bi-activity fs-5"></i></div>
                            </div>
                            <div class="fs-5 fw-bold font-mono text-warning mb-1">
                                <span class="counter-val" data-count="${totalStringing}">${totalStringing}</span> Cây Vợt
                            </div>
                            <div class="small text-muted d-flex justify-content-between align-items-center">
                                <span>Chờ: <strong>${stringingPending}</strong> | Căng: <strong>${stringingInProgress}</strong></span>
                                <a href="${pageContext.request.contextPath}/stringing/booking" class="text-decoration-none small text-warning fw-bold"><i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>

                    <!-- 3. Laser Warranty -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card vip-pro-card h-100 p-3.5">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <span class="text-muted small fw-semibold">Bảo Hành Serial Laser</span>
                                <div class="p-2 bg-info-subtle text-info rounded-3"><i class="bi bi-patch-check fs-5"></i></div>
                            </div>
                            <div class="fs-5 fw-bold font-mono text-info mb-1">
                                <span class="counter-val" data-count="${totalWarranties}">${totalWarranties}</span> Hồ Sơ
                            </div>
                            <div class="small text-muted d-flex justify-content-between align-items-center">
                                <span>Thẩm định: <strong>${warrantyProcessing}</strong> | Hiệu lực: <strong>${warrantyActive}</strong></span>
                                <a href="${pageContext.request.contextPath}/warranty/claim" class="text-decoration-none small text-info fw-bold"><i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>

                    <!-- 4. Debt & VietQR Settlement -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card vip-pro-card h-100 p-3.5">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <span class="text-muted small fw-semibold">Công Nợ Cần Trả</span>
                                <div class="p-2 bg-danger-subtle text-danger rounded-3"><i class="bi bi-cash-coin fs-5"></i></div>
                            </div>
                            <div class="fs-5 fw-bold font-mono text-danger mb-1">
                                <span class="counter-val" data-count="${totalDebt}"><fmt:formatNumber value="${totalDebt}" pattern="#,##0" /></span>đồng</div>
                            <div class="small text-muted d-flex justify-content-between align-items-center">
                                <span>Chưa thanh toán: <strong>${unpaidCount}</strong> đơn</span>
                                <a href="${pageContext.request.contextPath}/customer/debt" class="text-decoration-none small text-danger fw-bold"><i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- ECOSYSTEM STATUS & QUICK ACTIONS -->
                <div class="row g-4 mb-4">
                    <!-- Left: Ecosystem 2026 -->
                    <div class="col-lg-8">
                        <div class="card radar-card-dark p-4 h-100" style="background: linear-gradient(135deg, #091222 0%, #111e38 50%, #1e293b 100%) !important; border: 1px solid rgba(16, 185, 129, 0.35) !important; color: #ffffff !important; box-shadow: 0 20px 45px -12px rgba(15, 23, 42, 0.35) !important; border-radius: 24px !important;">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h5 class="fw-bold mb-0 text-white font-heading">
                                    <i class="bi bi-diagram-3-fill me-2 text-info"></i>Hệ Sinh Thái Vận Hành Khách Hàng 2026
                                </h5>
                                <span class="badge rounded-pill px-3 py-1.5 font-monospace fw-bold" style="background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.35);">
                                    <span class="live-beacon-pulse me-1"></span> 100% HEALTHY
                                </span>
                            </div>

                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <div class="p-3.5 rounded-4 h-100" style="background: rgba(255, 255, 255, 0.06); border: 1px solid rgba(255, 255, 255, 0.12); backdrop-filter: blur(8px);">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <span class="small fw-semibold" style="color: #f1f5f9; font-size: 0.88rem;">Căng Cước Máy Điện Tử</span>
                                            <span class="fw-bold font-monospace px-2.5 py-0.5 rounded-pill" style="background: rgba(245, 158, 11, 0.2); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.35); font-size: 0.85rem;">Victor C-7032 Pro</span>
                                        </div>
                                        <div class="small mt-1" style="color: #94a3b8; font-size: 0.82rem;">Độ chính xác lực căng ±0.1 lbs, kẹp cước diamond</div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="p-3.5 rounded-4 h-100" style="background: rgba(255, 255, 255, 0.06); border: 1px solid rgba(255, 255, 255, 0.12); backdrop-filter: blur(8px);">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <span class="small fw-semibold" style="color: #f1f5f9; font-size: 0.88rem;">Khắc Serial Laser Chống Giả</span>
                                            <span class="fw-bold font-monospace px-2.5 py-0.5 rounded-pill" style="background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.35); font-size: 0.85rem;">Hãng Yonex/Lining</span>
                                        </div>
                                        <div class="small mt-1" style="color: #94a3b8; font-size: 0.82rem;">Tra cứu nguồn gốc &amp; phân phối chính hãng 100%</div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="p-3.5 rounded-4 h-100" style="background: rgba(255, 255, 255, 0.06); border: 1px solid rgba(255, 255, 255, 0.12); backdrop-filter: blur(8px);">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <span class="small fw-semibold" style="color: #f1f5f9; font-size: 0.88rem;">Hóa Đơn Điện Tử VAT</span>
                                            <span class="fw-bold font-monospace px-2.5 py-0.5 rounded-pill" style="background: rgba(52, 211, 153, 0.2); color: #34d399; border: 1px solid rgba(52, 211, 153, 0.35); font-size: 0.85rem;">Thông tư 78/CQT</span>
                                        </div>
                                        <div class="small mt-1" style="color: #94a3b8; font-size: 0.82rem;">Tự động đồng bộ mã cơ quan thuế &amp; xuất file XML/PDF</div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="p-3.5 rounded-4 h-100" style="background: rgba(255, 255, 255, 0.06); border: 1px solid rgba(255, 255, 255, 0.12); backdrop-filter: blur(8px);">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <span class="small fw-semibold" style="color: #f1f5f9; font-size: 0.88rem;">Thanh Toán VietQR NAPAS</span>
                                            <span class="fw-bold font-monospace px-2.5 py-0.5 rounded-pill" style="background: rgba(14, 165, 233, 0.2); color: #38bdf8; border: 1px solid rgba(14, 165, 233, 0.35); font-size: 0.85rem;">Tức Thì 24/7</span>
                                        </div>
                                        <div class="small mt-1" style="color: #94a3b8; font-size: 0.82rem;">Tự động gạch nợ sau 2 giây khi chuyển khoản</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Live Progress Section for Stringing: SIÊU SÁNG & RỰC RỠ 2026 -->
                            <div class="radar-live-tracking-panel p-3.5 rounded-4 mt-3" style="background: rgba(15, 23, 42, 0.95); border: 1.5px solid rgba(56, 189, 248, 0.45); box-shadow: 0 10px 30px rgba(0,0,0,0.5);">
                                <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                                    <div class="d-flex align-items-center gap-2">
                                        <span class="pulse-live me-1"></span>
                                        <h5 class="text-white fw-bold mb-0" style="letter-spacing: -0.3px;">
                                            <i class="bi bi-stopwatch-fill text-warning me-1.5"></i>Tiến Độ Đan Vợt Của Bạn
                                        </h5>
                                        <span class="badge bg-warning text-dark fw-bold rounded-pill px-2.5 py-1 small" style="font-size: 0.72rem; box-shadow: 0 0 10px rgba(245, 158, 11, 0.4);">
                                            <i class="bi bi-broadcast me-1"></i>TRỰC TIẾP
                                        </span>
                                    </div>
                                    <a href="${pageContext.request.contextPath}/stringing/booking" class="btn btn-sm btn-warning text-dark fw-bold rounded-pill px-3 py-1.5 shadow-sm" style="font-size: 0.82rem;">
                                        <i class="bi bi-plus-circle-fill me-1"></i>+ Đặt lịch mới
                                    </a>
                                </div>

                                <c:choose>
                                    <c:when test="${not empty myTickets}">
                                        <div class="table-responsive rounded-3 overflow-hidden border border-white border-opacity-20" style="box-shadow: 0 4px 20px rgba(0,0,0,0.3);">
                                            <table class="table table-hover align-middle mb-0 stringing-bright-table">
                                                <thead>
                                                    <tr>
                                                        <th class="py-3 px-3">Mã Phiếu</th>
                                                        <th class="py-3 px-3">Tên Vợt</th>
                                                        <th class="py-3 px-3">Loại Cước</th>
                                                        <th class="py-3 px-3">Lực Căng</th>
                                                        <th class="py-3 px-3 text-end">Chi Phí (Báo Giá)</th>
                                                        <th class="py-3 px-3 text-center">Trạng Thái &amp; Thao Tác</th>
                                                        <th class="py-3 px-3">Ngày Hẹn Trả</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach var="t" items="${myTickets}" begin="0" end="4">
                                                        <tr>
                                                            <!-- Mã Phiếu: Vàng Gold Nổi Bật Chữ Đậm Rõ Nét -->
                                                            <td class="py-3 px-3">
                                                                <span class="badge bg-warning text-dark font-mono fw-bold px-2.5 py-1.5 rounded-pill shadow-sm" style="font-size: 0.88rem; letter-spacing: 0.5px;">
                                                                    #<c:out value="${t.maPhieuDan}"/>
                                                                </span>
                                                            </td>
                                                            <!-- Tên Vợt & Kỹ Thuật Viên Phụ Trách -->
                                                            <td class="py-3 px-3">
                                                                <div style="white-space: nowrap;">
                                                                    <div class="d-flex align-items-center gap-2">
                                                                        <span class="text-warning">🏸</span>
                                                                        <span class="fw-bold text-white fs-6">
                                                                            <c:out value="${t.tenVot}"/>
                                                                        </span>
                                                                    </div>
                                                                    <div class="small mt-1 d-flex align-items-center gap-1.5" style="font-size: 0.76rem; color: #94a3b8;">
                                                                        <i class="bi bi-person-gear text-info"></i>
                                                                        <span>Kỹ thuật viên: <strong class="text-light"><c:out value="${not empty t.kyThuatVien ? t.kyThuatVien : 'Kỹ thuật viên Shop'}"/></strong></span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                            <!-- Loại Cước: Sky Cyan Nổi Bật -->
                                                            <td class="py-3 px-3">
                                                                <span class="badge font-mono fw-semibold px-2.5 py-1.5 rounded" style="background: rgba(14, 165, 233, 0.25) !important; color: #38bdf8 !important; border: 1px solid rgba(56, 189, 248, 0.45) !important; font-size: 0.85rem; white-space: nowrap;">
                                                                    <c:out value="${t.loaiCuoc}"/>
                                                                </span>
                                                            </td>
                                                            <!-- Lực Căng: Neon Cyan Siêu Sáng -->
                                                            <td class="py-3 px-3">
                                                                <span class="badge rounded-pill font-mono fw-bold px-2.5 py-1.5" style="background: rgba(6, 182, 212, 0.25) !important; color: #67e8f9 !important; border: 1px solid rgba(6, 182, 212, 0.5) !important; font-size: 0.88rem; white-space: nowrap;">
                                                                    <c:out value="${t.soKyCangKg}"/> kg
                                                                </span>
                                                            </td>
                                                            <!-- Chi Phí / Báo Giá -->
                                                            <td class="py-3 px-3 text-end font-mono fw-bold" style="color: #34d399; white-space: nowrap;">
                                                                <c:choose>
                                                                    <c:when test="${t.trangThai == 'CHO_BAO_GIA'}">
                                                                        <span class="text-warning small fst-italic"><i class="bi bi-hourglass-split me-1"></i>Đang thẩm định</span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <fmt:formatNumber value="${t.tongChiPhi}" pattern="#,##0" />&nbsp;đồng
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <!-- Trạng Thái & Thao Tác -->
                                                            <td class="py-3 px-3 text-center">
                                                                <c:choose>
                                                                    <c:when test="${t.trangThai == 'CHO_BAO_GIA'}">
                                                                        <span class="badge rounded-pill px-3 py-1.5 fw-bold" style="background: rgba(245, 158, 11, 0.2); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.4); font-size: 0.82rem; white-space: nowrap;">
                                                                            <i class="bi bi-hourglass-split me-1"></i>Chờ Admin Báo Giá
                                                                        </span>
                                                                    </c:when>
                                                                    <c:when test="${t.trangThai == 'CHO_THANH_TOAN'}">
                                                                        <div class="d-flex flex-column align-items-center gap-1">
                                                                            <span class="badge rounded-pill px-2.5 py-1 fw-bold" style="background: rgba(239, 68, 68, 0.25); color: #fca5a5; border: 1px solid rgba(239, 68, 68, 0.5); font-size: 0.78rem;">
                                                                                <i class="bi bi-bell-fill text-warning me-1"></i>Đã có báo giá!
                                                                            </span>
                                                                            <button type="button" class="btn btn-sm btn-success rounded-pill px-3 py-1 fw-bold shadow-sm d-inline-flex align-items-center gap-1" style="background: linear-gradient(135deg, #10b981, #059669); border: none; font-size: 0.78rem;" onclick="openDirectPayModal('${t.maPhieuDan}', '${fn:escapeXml(t.tenVot)}', '${fn:escapeXml(t.loaiCuoc)}', '${t.tongChiPhi}')">
                                                                                <i class="bi bi-credit-card-2-front-fill"></i>Thanh Toán Trực Tiếp
                                                                            </button>
                                                                        </div>
                                                                    </c:when>
                                                                    <c:when test="${t.trangThai == 'DA_THANH_TOAN' or (t.daThanhToan and t.trangThai == 'TIEP_NHAN')}">
                                                                        <span class="badge rounded-pill px-3 py-1.5 fw-bold" style="background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.4); font-size: 0.82rem; white-space: nowrap;">
                                                                            <i class="bi bi-check2-circle me-1"></i>Đã TT (Chờ Lên Máy)
                                                                        </span>
                                                                    </c:when>
                                                                    <c:when test="${t.trangThai == 'TIEP_NHAN'}">
                                                                        <span class="badge rounded-pill px-3 py-1.5 fw-bold" style="background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4); font-size: 0.82rem; white-space: nowrap;">
                                                                            <i class="bi bi-clock-history me-1"></i>Tiếp Nhận
                                                                        </span>
                                                                    </c:when>
                                                                    <c:when test="${t.trangThai == 'DANG_DAN'}">
                                                                        <span class="badge bg-warning text-dark fw-bold rounded-pill px-3 py-1.5 shadow-sm" style="font-size: 0.82rem; box-shadow: 0 0 10px rgba(245, 158, 11, 0.5) !important; white-space: nowrap;">
                                                                            <i class="bi bi-arrow-repeat me-1 spinner-border spinner-border-sm" style="animation-duration: 1.5s;"></i>Đang Căng
                                                                        </span>
                                                                    </c:when>
                                                                    <c:when test="${t.trangThai == 'HOAN_THANH'}">
                                                                        <span class="badge bg-success text-white fw-bold rounded-pill px-3 py-1.5 shadow-sm" style="font-size: 0.82rem; box-shadow: 0 0 10px rgba(16, 185, 129, 0.5) !important; white-space: nowrap;">
                                                                            <i class="bi bi-check-circle-fill me-1"></i>Hoàn Tất (Chờ Nhận)
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="badge rounded-pill px-3 py-1.5 fw-bold" style="background: rgba(99, 102, 241, 0.2); color: #a5b4fc; border: 1px solid rgba(99, 102, 241, 0.4); font-size: 0.82rem; white-space: nowrap;">
                                                                            <c:out value="${t.trangThai}"/>
                                                                        </span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <!-- Ngày Hẹn Trả: Chữ Trắng Tinh Sáng Rõ -->
                                                            <td class="py-3 px-3">
                                                                <span class="fw-semibold text-light d-inline-flex align-items-center gap-1.5" style="font-size: 0.88rem; color: #f1f5f9 !important; white-space: nowrap;">
                                                                    <i class="bi bi-calendar2-check text-warning"></i>
                                                                    <c:choose>
                                                                        <c:when test="${not empty t.ngayHenTra}">
                                                                            <fmt:formatDate value="${t.ngayHenTra}" pattern="dd/MM/yyyy HH:mm" />
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            Hẹn trong ngày
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </span>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="text-center py-4 bg-dark text-white border border-secondary border-opacity-25 bg-opacity-10 rounded-3 border border-white border-opacity-15">
                                            <p class="text-light fw-medium mb-2" style="font-size: 0.95rem;">Quý khách chưa có phiếu đan vợt nào đang xử lý.</p>
                                            <a href="${pageContext.request.contextPath}/stringing/booking" class="btn btn-sm btn-warning text-dark fw-bold rounded-pill px-3.5 py-1.5 shadow-sm">
                                                <i class="bi bi-calendar-plus me-1"></i>Đặt lịch căng vợt chuyên nghiệp ngay
                                            </a>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>

                    <!-- Right: Quick Actions -->
                    <div class="col-lg-4">
                        <div class="card border-0 rounded-4 shadow-sm p-4 h-100 bg-dark text-white border border-secondary border-opacity-25">
                            <h5 class="fw-bold text-dark mb-3 font-heading">
                                <i class="bi bi-lightning-charge-fill text-warning me-2"></i>Thao Tác Nhanh (Quick Actions)
                            </h5>
                            <div class="d-grid gap-2">
                                <a href="${pageContext.request.contextPath}/stringing/booking" class="btn btn-light rounded-pill text-start py-2.5 px-3 border-0 bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-center">
                                    <i class="bi bi-activity text-warning me-3 fs-5"></i>
                                    <div>
                                        <div class="fw-bold text-dark">Đặt Lịch Căng Cước Đan Vợt</div>
                                        <div class="small text-muted">Chọn loại cước &amp; số kg mong muốn</div>
                                    </div>
                                </a>
                                <a href="${pageContext.request.contextPath}/warranty/claim" class="btn btn-light rounded-pill text-start py-2.5 px-3 border-0 bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-center">
                                    <i class="bi bi-patch-check text-info me-3 fs-5"></i>
                                    <div>
                                        <div class="fw-bold text-dark">Tra Cứu &amp; Bảo Hành Laser</div>
                                        <div class="small text-muted">Thẩm định kính hiển vi chính hãng</div>
                                    </div>
                                </a>
                                <a href="${pageContext.request.contextPath}/customer/debt" class="btn btn-light rounded-pill text-start py-2.5 px-3 border-0 bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-center">
                                    <i class="bi bi-qr-code-scan text-danger me-3 fs-5"></i>
                                    <div>
                                        <div class="fw-bold text-dark">Quyết Toán Công Nợ VietQR</div>
                                        <div class="small text-muted">Thanh toán tức thì 24/7 chuẩn NAPAS</div>
                                    </div>
                                </a>
                                <a href="${pageContext.request.contextPath}/order-history" class="btn rounded-pill text-start py-2.5 px-3 border-0 text-white d-flex align-items-center" style="background: rgba(30, 41, 59, 0.7); border: 1px solid rgba(255,255,255,0.1) !important;">
                                    <i class="bi bi-box-seam text-primary me-3 fs-5"></i>
                                    <div>
                                        <div class="fw-bold text-white">Theo Dõi Vận Đơn &amp; Đơn Hàng</div>
                                        <div class="small text-white-50">Tra cứu hành trình giao hàng</div>
                                    </div>
                                </a>
                                <a href="${pageContext.request.contextPath}/invoice/lookup" class="btn rounded-pill text-start py-2.5 px-3 border-0 text-white d-flex align-items-center" style="background: rgba(30, 41, 59, 0.7); border: 1px solid rgba(255,255,255,0.1) !important;">
                                    <i class="bi bi-receipt-cutoff text-success me-3 fs-5"></i>
                                    <div>
                                        <div class="fw-bold text-white">Tra Cứu Hóa Đơn VAT &amp; MST</div>
                                        <div class="small text-white-50">Tải hóa đơn điện tử hợp lệ</div>
                                    </div>
                                </a>
                                <a href="${pageContext.request.contextPath}/profile" class="btn rounded-pill text-start py-2.5 px-3 border-0 text-white d-flex align-items-center" style="background: rgba(30, 41, 59, 0.7); border: 1px solid rgba(255,255,255,0.1) !important;">
                                    <i class="bi bi-person-gear text-secondary me-3 fs-5"></i>
                                    <div>
                                        <div class="fw-bold text-white">Cập Nhật Hồ Sơ Thành Viên</div>
                                        <div class="small text-white-50">Đồng bộ CCCD, SĐT &amp; Địa chỉ</div>
                                    </div>
                                </a>
                            </div>

                            <!-- VIP Support Box Obsidian Dark -->
                            <div class="mt-4 p-3 rounded-4" style="background: rgba(16, 185, 129, 0.1); border: 1.5px solid rgba(16, 185, 129, 0.35);">
                                <div class="d-flex align-items-center gap-2 mb-1">
                                    <i class="bi bi-headset fs-5 text-success"></i>
                                    <span class="fw-bold text-white">Hỗ Trợ Kỹ Thuật VIP 24/7</span>
                                </div>
                                <div class="small text-white-50">Hotline chuyên viên đan vợt: <strong class="text-white">0914.340.309</strong></div>
                                <div class="small text-white-50">Tiếp nhận từ 08:00 - 21:30 tất cả các ngày trong tuần</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Thanh Toán Trực Tiếp Dịch Vụ Căng Cước Đan Vợt -->
    <div class="modal fade" id="directPayModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg" style="background: #0f172a; border: 1.5px solid rgba(56, 189, 248, 0.4) !important; color: #fff;">
                <form action="${pageContext.request.contextPath}/stringing/booking" method="POST">
                    <input type="hidden" name="csrfToken" value="${csrfToken}" />
                    <input type="hidden" name="action" value="payDirect" />
                    <input type="hidden" name="id" id="modalPayTicketIdInput" />
                    <div class="modal-header border-secondary border-opacity-50 p-3.5">
                        <h5 class="modal-title fw-bold text-white font-heading d-flex align-items-center gap-2">
                            <i class="bi bi-credit-card-2-front-fill text-warning"></i>
                            <span>Thanh Toán Trực Tiếp Dịch Vụ Đan Vợt</span>
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="p-3 rounded-3 mb-3" style="background: #1e293b; border: 1px solid rgba(255,255,255,0.08);">
                            <div class="d-flex justify-content-between mb-1.5 small">
                                <span class="text-white-50">Mã phiếu đan:</span>
                                <strong class="text-info font-mono fs-6" id="modalPayTicketId"></strong>
                            </div>
                            <div class="d-flex justify-content-between mb-1.5 small">
                                <span class="text-white-50">Cây vợt:</span>
                                <strong class="text-white" id="modalPayRacketName"></strong>
                            </div>
                            <div class="d-flex justify-content-between mb-2 small">
                                <span class="text-white-50">Loại cước:</span>
                                <strong class="text-warning" id="modalPayString"></strong>
                            </div>
                            <hr class="border-secondary border-opacity-50 my-2">
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="fw-bold text-white">Tổng tiền thanh toán:</span>
                                <span class="fw-black fs-5 font-mono text-emerald-glow" style="color: #34d399;" id="modalPayAmount"></span>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label text-white-50 small fw-semibold">Chọn phương thức thanh toán trực tiếp:</label>
                            <select name="phuongThucThanhToan" class="form-select text-white rounded-3 py-2" style="background: #1e293b; border-color: rgba(255,255,255,0.2);">
                                <option value="Chuyển khoản VietQR tức thì">⚡ Chuyển khoản VietQR NAPAS 24/7 (Khuyên dùng)</option>
                                <option value="Thanh toán tiền mặt trực tiếp tại shop">💵 Thanh toán tiền mặt trực tiếp tại quầy shop</option>
                                <option value="Ví điện tử MoMo / ZaloPay">📱 Ví điện tử MoMo / ZaloPay</option>
                                <option value="Thẻ tín dụng / ATM Nội địa">💳 Thẻ tín dụng / ATM Nội địa</option>
                            </select>
                        </div>

                        <div class="p-3 rounded-3" style="background: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.3);">
                            <div class="small text-white-50" style="font-size: 0.8rem; line-height: 1.5;">
                                <i class="bi bi-shield-check text-success me-1"></i>Sau khi xác nhận thanh toán thành công, hệ thống sẽ gửi thông báo đến Admin và Kỹ thuật viên sẽ tiến hành căng cước ngay lên máy điện tử Yonex.
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-secondary border-opacity-50 p-3">
                        <button type="button" class="btn btn-secondary rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
                        <button type="submit" class="btn btn-success fw-bold rounded-pill px-4 shadow-sm" style="background: linear-gradient(135deg, #10b981, #059669); border: none;">
                            <i class="bi bi-check2-circle me-1"></i>Xác Nhận Thanh Toán Ngay
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function openDirectPayModal(id, racket, strName, total) {
            document.getElementById('modalPayTicketId').innerText = '#DV-' + id;
            document.getElementById('modalPayTicketIdInput').value = id;
            document.getElementById('modalPayRacketName').innerText = racket;
            document.getElementById('modalPayString').innerText = strName;
            const parsed = parseInt(total);
            document.getElementById('modalPayAmount').innerText = (isNaN(parsed) ? total : parsed.toLocaleString('vi-VN')) + ' đồng';
            const modal = new bootstrap.Modal(document.getElementById('directPayModal'));
            modal.show();
        }
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
