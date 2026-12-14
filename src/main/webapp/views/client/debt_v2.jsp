<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Cổng Thanh Toán Công Nợ Khách Hàng — BadmintonShop Enterprise Fintech">
    <title>Cổng Thanh Toán Công Nợ & Quyết Toán — BadmintonShop Fintech</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    
    <!-- Bootstrap 5.3.3 & Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=JetBrains+Mono:wght@400;500;600;700&family=Montserrat:wght@500;600;700;800&family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    
    <style>
        :root {
            --ft-primary: #059669;
            --ft-primary-rgb: 5, 150, 105;
            --ft-primary-dark: #064e3b;
            --ft-primary-light: #10b981;
            --ft-surface: #ffffff;
            --ft-bg: #f8fafc;
            --ft-border: #e2e8f0;
            --ft-dark: #0f172a;
            --ft-navy: #1e293b;
            --font-sans: 'Inter', 'Roboto', system-ui, -apple-system, sans-serif;
            --font-mono: 'JetBrains Mono', monospace;
            --font-heading: 'Montserrat', 'Inter', sans-serif;
        }

        body {
            font-family: var(--font-sans);
            background-color: var(--ft-bg);
            color: #1e293b;
            min-height: 100vh;
        }

        .font-mono { font-family: var(--font-mono) !important; }
        .font-heading { font-family: var(--font-heading) !important; }

        /* ═══ FINTECH HERO HEADER ═══ */
        .fintech-hero {
            background: linear-gradient(135deg, #091222 0%, #064e3b 55%, #047857 100%);
            border-radius: 24px;
            padding: 2.5rem 2rem;
            color: #ffffff;
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 20px 45px -15px rgba(5, 150, 105, 0.35);
            border: 1px solid rgba(255, 255, 255, 0.12);
        }
        .fintech-hero::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 380px;
            height: 380px;
            background: radial-gradient(circle, rgba(16, 185, 129, 0.25) 0%, transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }
        .fintech-hero::after {
            content: '';
            position: absolute;
            bottom: -50%;
            left: 20%;
            width: 320px;
            height: 320px;
            background: radial-gradient(circle, rgba(56, 189, 248, 0.15) 0%, transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }

        /* ═══ 4 KPI CARDS FINTECH ═══ */
        .kpi-card {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid var(--ft-border);
            border-radius: 20px;
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 24px -6px rgba(0, 0, 0, 0.04);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            height: 100%;
        }
        .kpi-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 16px 32px -8px rgba(0, 0, 0, 0.08);
            border-color: #cbd5e1;
        }
        .kpi-card.kpi-featured {
            background: linear-gradient(145deg, #2a1215 0%, #0f172a 100%) !important;
            border: 1.5px solid rgba(244, 63, 94, 0.4) !important;
            box-shadow: 0 12px 28px -6px rgba(225, 29, 72, 0.25);
        }
        .kpi-card.kpi-featured:hover {
            border-color: #fda4af;
            box-shadow: 0 18px 36px -8px rgba(225, 29, 72, 0.2);
        }
        .kpi-icon-wrap {
            width: 48px;
            height: 48px;
            border-radius: 14px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.35rem;
        }
        .kpi-title {
            font-size: 0.8rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #64748b;
        }
        .kpi-value {
            font-family: var(--font-mono);
            font-size: 1.65rem;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin: 0.35rem 0;
            line-height: 1.2;
        }
        .kpi-sub {
            font-size: 0.78rem;
            color: #94a3b8;
            font-weight: 500;
        }

        /* ═══ CORPORATE BANKING BANNER ═══ */
        .corp-banking-banner {
            background: linear-gradient(135deg, #f0fdf4 0%, #e6fcf5 50%, #f8fafc 100%);
            border: 1.5px solid #a7f3d0;
            border-radius: 20px;
            padding: 1.25rem 1.5rem;
            box-shadow: 0 4px 15px rgba(5, 150, 105, 0.05);
        }
        .bank-badge-avatar {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            background: linear-gradient(135deg, #059669 0%, #10b981 100%);
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.4rem;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.25);
        }
        .copy-pill {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            padding: 6px 12px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 0.85rem;
            transition: all 0.2s ease;
        }
        .copy-pill:hover {
            border-color: #059669;
            background: #f0fdf4;
            cursor: pointer;
        }

        /* ═══ FINTECH TABS & FILTER ═══ */
        .fintech-tabs-wrap {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid var(--ft-border);
            border-radius: 18px;
            padding: 6px;
            display: inline-flex;
            gap: 6px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
            flex-wrap: wrap;
        }
        .fintech-tab-btn {
            border: none;
            background: transparent;
            padding: 8px 18px;
            border-radius: 12px;
            font-size: 0.86rem;
            font-weight: 600;
            color: #64748b;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            text-decoration: none;
        }
        .fintech-tab-btn:hover {
            color: #0f172a;
            background: #0b1329;
        }
        .fintech-tab-btn.active {
            background: #0f172a;
            color: #ffffff !important;
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.2);
        }
        .fintech-tab-btn .badge-pill {
            font-size: 0.72rem;
            padding: 2px 8px;
            border-radius: 50px;
            font-family: var(--font-mono);
        }

        /* ═══ FINTECH TABLE ═══ */
        .fintech-card {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid rgba(16, 185, 129, 0.25);
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 16px 40px -12px rgba(15, 23, 42, 0.08), 0 0 0 1px rgba(0, 0, 0, 0.02);
        }
        .table-fintech {
            margin-bottom: 0;
            vertical-align: middle;
        }
        .table-fintech thead th {
            background: linear-gradient(135deg, #091222 0%, #111e38 50%, #1e293b 100%) !important;
            color: #ffffff !important;
            font-size: 0.82rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 1.15rem 1.25rem;
            border-bottom: 2.5px solid #10b981 !important;
            box-shadow: none !important;
            white-space: nowrap;
        }
        .table-fintech tbody td {
            padding: 1.15rem 1.25rem;
            border-bottom: 1px solid #f1f5f9;
            font-size: 0.92rem;
            background: rgba(15, 23, 42, 0.95);
            transition: all 0.2s ease;
        }
        .table-fintech tbody tr {
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .table-fintech tbody tr:hover td {
            background-color: #060911 !important;
        }
        .table-fintech tbody tr:hover {
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.04);
            transform: translateY(-1px);
        }
        .table-fintech tbody tr:last-child td {
            border-bottom: none;
        }

        /* ═══ BADGES ═══ */
        .badge-status-unpaid {
            background: #fff1f2;
            color: #e11d48;
            border: 1.5px solid #fecdd3;
            padding: 7px 16px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 0.82rem;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 2px 6px rgba(225, 29, 72, 0.08);
            white-space: nowrap;
        }
        .badge-status-pending {
            background: rgba(245, 158, 11, 0.12);
            color: #b45309;
            border: 1.5px solid #fde68a;
            padding: 7px 16px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 0.82rem;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 2px 6px rgba(245, 158, 11, 0.1);
            white-space: nowrap;
        }
        .badge-status-paid {
            background: #ecfdf5;
            color: #047857;
            border: 1.5px solid #a7f3d0;
            padding: 7px 16px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 0.82rem;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 2px 6px rgba(16, 185, 129, 0.1);
            white-space: nowrap;
        }

        /* ═══ ACTION BUTTONS ═══ */
        .btn-pay-now {
            background: linear-gradient(135deg, #059669 0%, #0d9488 45%, #0284c7 100%);
            color: #ffffff !important;
            border: none;
            border-radius: 50px;
            padding: 9px 22px;
            font-weight: 800;
            font-size: 0.88rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 6px 18px rgba(5, 150, 105, 0.4);
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            text-decoration: none;
            white-space: nowrap;
            letter-spacing: 0.2px;
        }
        .btn-pay-now:hover {
            transform: translateY(-2px) scale(1.02);
            box-shadow: 0 10px 25px rgba(5, 150, 105, 0.55), 0 0 15px rgba(2, 132, 199, 0.3);
            color: #ffffff;
        }
        .btn-pay-now:active {
            transform: translateY(0);
        }

        /* ═══ QR LASER SCANNER ANIMATION ═══ */
        .qr-scanner-frame {
            position: relative;
            overflow: hidden;
            display: inline-block;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(5, 150, 105, 0.15);
        }
        .qr-laser-line {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(90deg, transparent, #10b981 30%, #38bdf8 70%, transparent);
            box-shadow: 0 0 14px #10b981, 0 0 6px #38bdf8;
            animation: qrLaserScan 2.6s ease-in-out infinite;
            pointer-events: none;
        }
        @keyframes qrLaserScan {
            0% { top: 2%; opacity: 0; }
            15% { opacity: 1; }
            85% { opacity: 1; }
            100% { top: 98%; opacity: 0; }
        }
        .btn-icon-soft {
            width: 38px;
            height: 38px;
            border-radius: 12px;
            border: 1px solid #cbd5e1;
            background: rgba(15, 23, 42, 0.95);
            color: #475569;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
            transition: all 0.2s ease;
            text-decoration: none;
        }
        .btn-icon-soft:hover {
            background: #0f172a;
            color: #ffffff;
            border-color: #0f172a;
            transform: translateY(-2px);
        }

        /* ═══ QR MODAL FINTECH ═══ */
        .qr-card-box {
            background: rgba(15, 23, 42, 0.95);
            border: 2px dashed #93c5fd;
            border-radius: 20px;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 8px 24px rgba(59, 130, 246, 0.08);
        }
        .qr-card-box img {
            max-width: 260px;
            width: 100%;
            height: auto;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
            border: 1px solid #e2e8f0;
        }

        .pay-detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px dashed #e2e8f0;
            font-size: 0.9rem;
        }
        .pay-detail-row:last-child { border-bottom: none; }

        /* ═══ EMPTY STATE ═══ */
        .empty-debt-state {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid var(--ft-border);
            border-radius: 24px;
            padding: 4rem 2rem;
            text-align: center;
            box-shadow: 0 10px 30px -10px rgba(0,0,0,0.05);
        }
        .empty-icon-ring {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: rgba(16, 185, 129, 0.12);
            color: #10b981;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
        }

        /* ═══ ACCESSIBILITY & PREFERS-REDUCED-MOTION ═══ */
        @media (prefers-reduced-motion: reduce) {
            * {
                animation: none !important;
                transition: none !important;
            }
        }

        /* ═══ RESPONSIVE ADJUSTMENTS ═══ */
        @media (max-width: 991px) {
            .fintech-hero { padding: 2rem 1.5rem; }
            .kpi-value { font-size: 1.4rem; }
        }
        @media (max-width: 767px) {
            .table-fintech thead { display: none; }
            .table-fintech, .table-fintech tbody, .table-fintech tr, .table-fintech td {
                display: block;
                width: 100%;
            }
            .table-fintech tr {
                background: rgba(15, 23, 42, 0.95);
                border: 1px solid var(--ft-border);
                border-radius: 16px;
                padding: 1rem;
                margin-bottom: 1rem;
                box-shadow: 0 4px 12px rgba(0,0,0,0.03);
            }
            .table-fintech tbody td {
                padding: 0.5rem 0;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-bottom: 1px dashed #f1f5f9;
            }
            .table-fintech tbody td::before {
                content: attr(data-label);
                font-weight: 700;
                color: #64748b;
                font-size: 0.8rem;
                text-transform: uppercase;
            }
            .table-fintech tbody td:last-child {
                border-bottom: none;
                margin-top: 0.5rem;
                justify-content: flex-end;
            }
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>

<body class="cyber-body">
    <!-- Unified Header -->
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px py-4 my-2">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb small">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profile" class="text-decoration-none text-muted">Khách hàng</a></li>
                <li class="breadcrumb-item active text-success fw-bold" aria-current="page">Cổng Quản Lý Công Nợ</li>
            </ol>
        </nav>

        <div class="row g-4">
            <!-- ACCOUNT SIDEBAR -->
            <div class="col-lg-4 col-xl-3 col-xxl-3">
                <jsp:include page="/views/layout/account_sidebar_v2.jsp" />
            </div>

            <!-- MAIN FINTECH GATEWAY CONTENT -->
            <div class="col-lg-8 col-xl-9 col-xxl-9">
                <!-- HERO FINTECH BANNER -->
                <div class="fintech-hero">
                    <div class="row align-items-center position-relative" style="z-index: 2;">
                        <div class="col-lg-8">
                            <div class="d-flex align-items-center gap-2 mb-3 flex-wrap">
                                <span class="badge rounded-pill px-3 py-1.5 font-mono fw-bold d-inline-flex align-items-center gap-2" style="background: rgba(255, 255, 255, 0.15); color: #ffffff; border: 1.5px solid rgba(255, 255, 255, 0.3); font-size: 0.78rem; letter-spacing: 0.5px;">
                                    <i class="bi bi-shield-fill-check text-warning flex-shrink-0" style="font-size: 0.9rem;"></i>
                                    <span class="d-inline-block text-white" style="margin-left: 2px;">FINTECH GATEWAY 2026</span>
                                </span>
                                <span class="badge rounded-pill px-3 py-1.5 font-mono fw-bold d-inline-flex align-items-center gap-1.5" style="background: rgba(16, 185, 129, 0.25); color: #34d399; border: 1.5px solid rgba(16, 185, 129, 0.45); font-size: 0.78rem;">
                                    <i class="bi bi-person-badge text-emerald-400"></i>
                                    <span>Mã KH: KH${String.format("%05d", sessionScope.user.maNguoiDung)}</span>
                                </span>
                            </div>
                            <h1 class="fw-bold font-heading mb-2" style="font-size: 2.1rem; letter-spacing: -0.5px;">
                                Cổng Thanh Toán Công Nợ
                            </h1>
                            <p class="text-white-50 mb-0" style="max-width: 620px; font-size: 0.92rem; line-height: 1.6;">
                                Xin chào <strong class="text-white">${fn:escapeXml(sessionScope.user.hoTen)}</strong>. 
                                Quý khách có thể theo dõi biến động công nợ, quét mã VietQR đối soát tức thì và tra cứu Hóa đơn điện tử VAT được phát hành tự động ngay sau khi đối soát thành công.
                            </p>
                        </div>
                        <div class="col-lg-4 text-lg-end mt-4 mt-lg-0">
                            <div class="fintech-hero-stat-card shadow-lg">
                                <div class="stat-label d-flex align-items-center gap-1.5">
                                    <i class="bi bi-shield-lock-fill text-warning"></i> CÒN LẠI CẦN THANH TOÁN
                                </div>
                                <div class="stat-amount">
                                    <fmt:formatNumber value="${totalDebt}" type="number" groupingUsed="true" />&nbsp;đồng
                                </div>
                                <div class="stat-sub d-flex align-items-center gap-1">
                                    <i class="bi bi-clock-history text-warning"></i> ${debtCount} đơn hàng chưa quyết toán
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 4 KPI DASHBOARD CARDS -->
                <div class="row g-3 mb-4">
                    <!-- KPI 1: Tổng Nợ Phát Sinh -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card">
                            <div class="d-flex align-items-center justify-content-between mb-2">
                                <span class="kpi-title">Tổng Phát Sinh</span>
                                <div class="kpi-icon-wrap" style="background: rgba(15, 23, 42, 0.08); color: #0f172a;">
                                    <i class="bi bi-receipt-cutoff"></i>
                                </div>
                            </div>
                            <div class="kpi-value text-dark">
                                <fmt:formatNumber value="${totalAll}" type="number" groupingUsed="true" /> <span style="font-size: 1rem;">đồng</span>
                            </div>
                            <div class="kpi-sub"><i class="bi bi-layers me-1"></i> Toàn bộ các đơn hàng</div>
                        </div>
                    </div>

                    <!-- KPI 2: Đã Thanh Toán -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card">
                            <div class="d-flex align-items-center justify-content-between mb-2">
                                <span class="kpi-title text-success">Đã Quyết Toán</span>
                                <div class="kpi-icon-wrap" style="background: rgba(16, 185, 129, 0.12); color: #059669;">
                                    <i class="bi bi-patch-check-fill"></i>
                                </div>
                            </div>
                            <div class="kpi-value text-success">
                                <fmt:formatNumber value="${totalPaid}" type="number" groupingUsed="true" /> <span style="font-size: 1rem;">đồng</span>
                            </div>
                            <div class="kpi-sub"><i class="bi bi-check2-circle me-1"></i> Đã xuất hóa đơn VAT</div>
                        </div>
                    </div>

                    <!-- KPI 3: Đang Chờ Duyệt (High Contrast Amber) -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card" style="background: linear-gradient(145deg, #1c1917 0%, #0f172a 100%) !important; border: 1.5px solid rgba(245, 158, 11, 0.4);">
                            <div class="d-flex align-items-center justify-content-between mb-2">
                                <span class="kpi-title kpi-title-amber">Đang Đối Soát</span>
                                <div class="kpi-icon-wrap" style="background: rgba(245, 158, 11, 0.15); color: #b45309;">
                                    <i class="bi bi-hourglass-split"></i>
                                </div>
                            </div>
                            <div class="kpi-value kpi-value-amber">
                                <fmt:formatNumber value="${pendingDebt}" type="number" groupingUsed="true" /> <span style="font-size: 1rem;">đồng</span>
                            </div>
                            <div class="kpi-sub" style="color: #92400e; font-weight: 600;"><i class="bi bi-clock me-1"></i> ${pendingCount} đơn chờ Admin duyệt</div>
                        </div>
                    </div>

                    <!-- KPI 4: Còn Phải Thanh Toán (NỔI BẬT NHẤT) -->
                    <div class="col-sm-6 col-xl-3">
                        <div class="kpi-card kpi-featured">
                            <div class="d-flex align-items-center justify-content-between mb-2">
                                <span class="kpi-title text-danger">Còn Phải Trả</span>
                                <div class="kpi-icon-wrap" style="background: rgba(225, 29, 72, 0.12); color: #e11d48;">
                                    <i class="bi bi-wallet2"></i>
                                </div>
                            </div>
                            <div class="kpi-value text-danger">
                                <fmt:formatNumber value="${totalDebt}" type="number" groupingUsed="true" /> <span style="font-size: 1rem;">đồng</span>
                            </div>
                            <div class="kpi-sub text-danger"><i class="bi bi-exclamation-circle me-1"></i> ${debtCount} đơn cần thanh toán</div>
                        </div>
                    </div>
                </div>

                <!-- CORPORATE BENEFICIARY BANNER -->
                <div class="corp-banking-banner mb-4">
                    <div class="row align-items-center g-3">
                        <div class="col-lg-auto d-flex align-items-center gap-3">
                            <div class="bank-badge-avatar">
                                <i class="bi bi-bank2"></i>
                            </div>
                            <div>
                                <span class="bank-verified-badge mb-1">
                                    <i class="bi bi-patch-check-fill text-success me-1"></i>Tài Khoản Thụ Hưởng Doanh Nghiệp 24/7
                                </span>
                                <h6 class="fw-bold text-dark mb-0 font-heading">MB Bank — Ngân Hàng TMCP Quân Đội</h6>
                            </div>
                        </div>
                        <div class="col-lg d-flex flex-wrap align-items-center justify-content-lg-start gap-2.5 ms-lg-2 pe-lg-5" style="max-width: calc(100% - 100px);">
                            <div class="copy-pill" onclick="copyQuickText('0914340309', 'Số tài khoản')" title="Bấm để sao chép số tài khoản">
                                <span class="text-muted fw-bold">STK:</span>
                                <strong class="text-primary font-mono fs-6 fw-bold">0914 340 309</strong>
                                <i class="bi bi-copy text-primary"></i>
                            </div>
                            <div class="copy-pill" onclick="copyQuickText('NGUYEN TIEN DAT', 'Chủ tài khoản')" title="Bấm để sao chép chủ tài khoản">
                                <span class="text-muted fw-bold">Chủ TK:</span>
                                <strong class="text-dark text-uppercase font-heading fw-bold">NGUYEN TIEN DAT</strong>
                                <i class="bi bi-copy text-secondary"></i>
                            </div>
                            <div class="syntax-pill" title="Cú pháp chuyển khoản">
                                <span class="text-muted small fw-bold">Cú pháp:</span>
                                <span class="badge bg-warning text-dark font-mono fw-bold px-2 py-1 shadow-xs">DH[Mã Đơn]</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- TOAST NOTIFICATION ON SCREEN -->
                <c:if test="${not empty sessionScope.toastMessage}">
                    <div class="alert alert-success border-0 bg-success-subtle text-success py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm" role="alert">
                        <i class="bi bi-check-circle-fill fs-5 me-2 flex-shrink-0"></i>
                        <div>${fn:escapeXml(sessionScope.toastMessage)}</div>
                        <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="toastMessage" scope="session"/>
                </c:if>

                <c:if test="${debtCount > 0}">
                <!-- TAB NAVIGATION -->
                <div class="d-flex align-items-center justify-content-between flex-wrap gap-3 mb-3">
                    <div class="fintech-tabs-wrap">
                        <button type="button" class="fintech-tab-btn active" id="tabBtnAll" onclick="switchDebtTab('all')">
                            <i class="bi bi-grid-fill"></i> Tất cả các khoản
                            <span class="badge-pill bg-secondary text-white">${debtCount + fn:length(paidOrders)}</span>
                        </button>
                        <button type="button" class="fintech-tab-btn" id="tabBtnUnpaid" onclick="switchDebtTab('unpaid')">
                            <i class="bi bi-exclamation-circle-fill text-danger"></i> Chưa thanh toán
                            <span class="badge-pill bg-danger text-white">${unpaidCount}</span>
                        </button>
                        <button type="button" class="fintech-tab-btn" id="tabBtnPending" onclick="switchDebtTab('pending')">
                            <i class="bi bi-hourglass-split text-warning"></i> Chờ duyệt đối soát
                            <span class="badge-pill bg-warning text-dark">${pendingCount}</span>
                        </button>
                        <button type="button" class="fintech-tab-btn" id="tabBtnPaid" onclick="switchDebtTab('paid')">
                            <i class="bi bi-patch-check-fill text-success"></i> Đã quyết toán
                            <span class="badge-pill bg-success text-white">${fn:length(paidOrders)}</span>
                        </button>
                    </div>

                    <c:if test="${debtCount > 0}">
                        <div class="text-muted small">
                            <i class="bi bi-shield-check text-success me-1"></i> Khử nợ tự động ngay sau khi đối soát
                        </div>
                    </c:if>
                </div>
                </c:if>

                <!-- DEBT LIST SECTION -->
                <c:choose>
                    <c:when test="${not empty debtOrders}">
                        <div class="fintech-card mb-4">
                            <div class="table-responsive">
                                <table class="table table-fintech" id="debtMainTable">
                                    <thead>
                                        <tr>
                                            <th style="width: 120px;" class="text-center">Mã Đơn</th>
                                            <th style="width: 130px;" class="text-center">Ngày Đặt</th>
                                            <th style="min-width: 240px;">Chi Tiết Sản Phẩm</th>
                                            <th style="width: 160px;" class="text-end">Số Tiền Nợ</th>
                                            <th style="width: 160px;" class="text-center">Trạng Thái</th>
                                            <th style="width: 190px;" class="text-center">Thao Tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <!-- UNPAID & PENDING ORDERS -->
                                        <c:forEach var="dh" items="${debtOrders}">
                                            <c:set var="pt" value="${paymentMap[dh.maDonHang]}" />
                                            <c:set var="isPending" value="${pt != null && (pt.trangThai == 'Cho xac nhan' || pt.trangThai == 'Chờ xác nhận')}" />
                                            <tr class="debt-row ${isPending ? 'row-pending' : 'row-unpaid'}">
                                                <!-- Mã Đơn -->
                                                <td class="text-center" data-label="Mã Đơn">
                                                    <a href="${pageContext.request.contextPath}/order-detail?id=${dh.maDonHang}" 
                                                       class="badge font-mono px-3 py-1.5 rounded-pill text-decoration-none shadow-xs d-inline-flex align-items-center gap-1.5" 
                                                       style="background: #eff6ff; color: #1d4ed8; border: 1.5px solid #bfdbfe; font-size: 0.85rem; font-weight: 700;"
                                                       title="Xem chi tiết đơn #${dh.maDonHang}">
                                                        <i class="bi bi-receipt text-primary"></i>#DH${dh.maDonHang}
                                                    </a>
                                                </td>

                                                <!-- Ngày Đặt -->
                                                <td class="text-center" data-label="Ngày Đặt">
                                                    <div class="d-flex flex-column align-items-center justify-content-center">
                                                        <span class="text-dark fw-bold font-mono small d-flex align-items-center gap-1">
                                                            <i class="bi bi-calendar3 text-primary" style="font-size: 0.78rem;"></i>
                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="dd/MM/yyyy" timeZone="Asia/Ho_Chi_Minh" />
                                                        </span>
                                                        <span class="text-muted font-mono" style="font-size: 0.74rem;">
                                                            <i class="bi bi-clock text-muted" style="font-size: 0.72rem;"></i>
                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                                        </span>
                                                    </div>
                                                </td>

                                                <!-- Sản phẩm -->
                                                <td data-label="Sản Phẩm">
                                                    <div class="d-flex flex-column gap-1.5">
                                                        <c:choose>
                                                            <c:when test="${fn:contains(dh.ghiChu, 'Phiếu căng cước') or fn:contains(dh.ghiChu, 'Dịch vụ căng cước') or fn:contains(dh.ghiChu, '#DV-')}">
                                                                <div class="d-flex align-items-center gap-2.5">
                                                                    <div class="flex-shrink-0" style="width:42px;height:42px;border-radius:10px;border:1.5px solid #a7f3d0;background:linear-gradient(135deg, #059669, #0284c7);display:flex;align-items:center;justify-content:center;box-shadow:0 2px 6px rgba(5,150,105,0.15);color:#fff;font-size:1.2rem;">
                                                                        <i class="bi bi-tools"></i>
                                                                    </div>
                                                                    <div class="lh-sm">
                                                                        <span class="text-dark fw-bold small d-block" style="max-width: 240px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="${fn:escapeXml(dh.ghiChu)}">
                                                                            ${fn:escapeXml(dh.ghiChu)}
                                                                        </span>
                                                                        <span class="badge bg-success bg-opacity-20 text-success font-mono" style="font-size:0.75rem;">
                                                                            <i class="bi bi-lightning-charge me-1"></i>Dịch Vụ Căng Cước Đan Vợt
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                            </c:when>
                                                            <c:when test="${not empty orderDetailsMap[dh.maDonHang]}">
                                                                <c:forEach var="item" items="${orderDetailsMap[dh.maDonHang]}">
                                                                    <div class="d-flex align-items-center gap-2.5">
                                                                        <div class="flex-shrink-0" style="width:42px;height:42px;border-radius:10px;border:1.5px solid #e2e8f0;overflow:hidden;background: rgba(15, 23, 42, 0.95);display:flex;align-items:center;justify-content:center;box-shadow:0 2px 6px rgba(0,0,0,0.04);">
                                                                            <c:choose>
                                                                                <c:when test="${not empty item.anhSanPham}">
                                                                                    <c:choose>
                                                                                        <c:when test="${fn:startsWith(item.anhSanPham, 'http://') || fn:startsWith(item.anhSanPham, 'https://')}">
                                                                                            <img src="${fn:escapeXml(item.anhSanPham)}" style="width:100%;height:100%;object-fit:cover;" alt="Vợt" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                                        </c:when>
                                                                                        <c:when test="${fn:startsWith(item.anhSanPham, '/')}">
                                                                                            <img src="${pageContext.request.contextPath}${fn:escapeXml(item.anhSanPham)}" style="width:100%;height:100%;object-fit:cover;" alt="Vợt" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                                        </c:when>
                                                                                        <c:otherwise>
                                                                                            <img src="${pageContext.request.contextPath}/${fn:escapeXml(item.anhSanPham)}" style="width:100%;height:100%;object-fit:cover;" alt="Vợt" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                                        </c:otherwise>
                                                                                    </c:choose>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" style="width:100%;height:100%;object-fit:cover;" alt="Vợt">
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </div>
                                                                        <div class="lh-sm">
                                                                            <span class="text-dark fw-bold small d-block" style="max-width: 240px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="${fn:escapeXml(item.tenSanPham)}">
                                                                                ${fn:escapeXml(item.tenSanPham)}
                                                                            </span>
                                                                            <span class="text-muted font-mono" style="font-size: 0.75rem;">
                                                                                x${item.soLuong} &bull; <span class="text-success fw-semibold"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true"/>&nbsp;đồng</span>
                                                                            </span>
                                                                        </div>
                                                                    </div>
                                                                </c:forEach>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div class="d-flex align-items-center gap-2.5">
                                                                    <div class="flex-shrink-0" style="width:42px;height:42px;border-radius:10px;border:1.5px solid #e2e8f0;overflow:hidden;background: #060911;display:flex;align-items:center;justify-content:center;color:#64748b;font-size:1.2rem;">
                                                                        <i class="bi bi-receipt"></i>
                                                                    </div>
                                                                    <div class="lh-sm">
                                                                        <span class="text-dark fw-bold small d-block" style="max-width: 240px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="${fn:escapeXml(dh.ghiChu)}">
                                                                            ${not empty dh.ghiChu ? fn:escapeXml(dh.ghiChu) : 'Dịch vụ cầu lông'}
                                                                        </span>
                                                                        <span class="badge bg-secondary bg-opacity-20 text-secondary font-mono" style="font-size:0.75rem;">Dịch vụ</span>
                                                                    </div>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </td>

                                                <!-- Số Tiền Nợ -->
                                                <td class="text-end" data-label="Số Tiền Nợ">
                                                    <div class="d-flex flex-column align-items-end">
                                                        <span class="font-mono fw-bold text-danger fs-5 d-block" style="letter-spacing: -0.3px;">
                                                            <fmt:formatNumber value="${dh.tongTien}" type="number" groupingUsed="true" /> <span style="font-size: 0.82rem; font-weight: 600;">đồng</span>
                                                        </span>
                                                        <span class="badge rounded-pill font-mono px-2.5 py-1 mt-1 d-inline-flex align-items-center gap-1" style="font-size: 0.72rem; background: #fff1f2; color: #e11d48; border: 1px solid #fecdd3;">
                                                            <span class="pulse-live" style="width: 6px; height: 6px; background: #e11d48;"></span> Chưa quyết toán
                                                        </span>
                                                    </div>
                                                </td>

                                                <!-- Trạng Thái -->
                                                <td class="text-center" data-label="Trạng Thái">
                                                    <c:choose>
                                                        <c:when test="${isPending}">
                                                            <span class="badge-status-pending" title="Đã gửi xác nhận chuyển khoản, đang chờ Admin duyệt">
                                                                <i class="bi bi-arrow-repeat spinner-border spinner-border-sm" style="animation-duration: 1.5s; width: 0.8rem; height: 0.8rem;"></i> Chờ duyệt đối soát
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-status-unpaid">
                                                                <i class="bi bi-exclamation-circle-fill"></i> Chưa thanh toán
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>

                                                <!-- Thao Tác -->
                                                <td class="text-center" data-label="Thao Tác">
                                                    <c:set var="fintechKhCode" value="${not empty sessionScope.user ? sessionScope.user.maKhachHang : 'KH00000'}" />
                                                    <c:set var="fintechUserAcc" value="${not empty sessionScope.user ? sessionScope.user.username : 'user'}" />
                                                    <div class="d-flex align-items-center justify-content-center gap-2">
                                                        <button type="button" class="btn-pay-now" onclick="openFintechModal('${dh.maDonHang}', '${dh.tongTien}', '${fn:escapeXml(dh.soDienThoaiNhan)}', '${fintechKhCode}', '${fintechUserAcc}')">
                                                            <i class="bi bi-qr-code-scan"></i> Thanh Toán
                                                        </button>
                                                        <a href="${pageContext.request.contextPath}/order-detail?id=${dh.maDonHang}" class="btn-icon-soft" title="Xem chi tiết đơn hàng">
                                                            <i class="bi bi-eye-fill"></i>
                                                        </a>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>

                                        <!-- PAID ORDERS (LỊCH SỬ ĐÃ QUYẾT TOÁN) -->
                                        <c:forEach var="dh" items="${paidOrders}">
                                            <c:set var="pt" value="${paymentMap[dh.maDonHang]}" />
                                            <tr class="debt-row row-paid">
                                                <!-- Mã Đơn -->
                                                <td class="text-center" data-label="Mã Đơn">
                                                    <a href="${pageContext.request.contextPath}/order-detail?id=${dh.maDonHang}" 
                                                       class="badge font-mono px-3 py-1.5 rounded-pill text-decoration-none shadow-xs d-inline-flex align-items-center gap-1.5" 
                                                       style="background: #ecfdf5; color: #047857; border: 1.5px solid #a7f3d0; font-size: 0.85rem; font-weight: 700;" 
                                                       title="Đã thanh toán">
                                                        <i class="bi bi-check-circle-fill"></i>#DH${dh.maDonHang}
                                                    </a>
                                                </td>

                                                <!-- Ngày Đặt -->
                                                <td class="text-center" data-label="Ngày Đặt">
                                                    <div class="d-flex flex-column align-items-center justify-content-center">
                                                        <span class="text-dark fw-bold font-mono small d-flex align-items-center gap-1">
                                                            <i class="bi bi-calendar3 text-success" style="font-size: 0.78rem;"></i>
                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="dd/MM/yyyy" timeZone="Asia/Ho_Chi_Minh" />
                                                        </span>
                                                        <span class="text-muted font-mono" style="font-size: 0.74rem;">
                                                            <i class="bi bi-clock text-muted" style="font-size: 0.72rem;"></i>
                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                                        </span>
                                                    </div>
                                                </td>

                                                <!-- Sản phẩm -->
                                                <td data-label="Sản Phẩm">
                                                    <div class="d-flex flex-column gap-1.5">
                                                        <c:choose>
                                                            <c:when test="${fn:contains(dh.ghiChu, 'Phiếu căng cước') or fn:contains(dh.ghiChu, 'Dịch vụ căng cước') or fn:contains(dh.ghiChu, '#DV-')}">
                                                                <div class="d-flex align-items-center gap-2.5">
                                                                    <div class="flex-shrink-0" style="width:42px;height:42px;border-radius:10px;border:1.5px solid #a7f3d0;background:linear-gradient(135deg, #059669, #0284c7);display:flex;align-items:center;justify-content:center;box-shadow:0 2px 6px rgba(5,150,105,0.15);color:#fff;font-size:1.2rem;">
                                                                        <i class="bi bi-tools"></i>
                                                                    </div>
                                                                    <div class="lh-sm">
                                                                        <span class="text-dark fw-bold small d-block" style="max-width: 240px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="${fn:escapeXml(dh.ghiChu)}">
                                                                            ${fn:escapeXml(dh.ghiChu)}
                                                                        </span>
                                                                        <span class="badge bg-success bg-opacity-20 text-success font-mono" style="font-size:0.75rem;">
                                                                            <i class="bi bi-patch-check-fill me-1"></i>Dịch Vụ Căng Cước Đan Vợt
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                            </c:when>
                                                            <c:when test="${not empty orderDetailsMap[dh.maDonHang]}">
                                                                <c:forEach var="item" items="${orderDetailsMap[dh.maDonHang]}">
                                                                    <div class="d-flex align-items-center gap-2.5">
                                                                        <div class="flex-shrink-0" style="width:42px;height:42px;border-radius:10px;border:1.5px solid #e2e8f0;overflow:hidden;background: rgba(15, 23, 42, 0.95);display:flex;align-items:center;justify-content:center;box-shadow:0 2px 6px rgba(0,0,0,0.04);">
                                                                            <c:choose>
                                                                                <c:when test="${not empty item.anhSanPham}">
                                                                                    <c:choose>
                                                                                        <c:when test="${fn:startsWith(item.anhSanPham, 'http://') || fn:startsWith(item.anhSanPham, 'https://')}">
                                                                                            <img src="${fn:escapeXml(item.anhSanPham)}" style="width:100%;height:100%;object-fit:cover;" alt="Vợt" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                                        </c:when>
                                                                                        <c:when test="${fn:startsWith(item.anhSanPham, '/')}">
                                                                                            <img src="${pageContext.request.contextPath}${fn:escapeXml(item.anhSanPham)}" style="width:100%;height:100%;object-fit:cover;" alt="Vợt" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                                        </c:when>
                                                                                        <c:otherwise>
                                                                                            <img src="${pageContext.request.contextPath}/${fn:escapeXml(item.anhSanPham)}" style="width:100%;height:100%;object-fit:cover;" alt="Vợt" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                                        </c:otherwise>
                                                                                    </c:choose>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" style="width:100%;height:100%;object-fit:cover;" alt="Vợt">
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </div>
                                                                        <div class="lh-sm">
                                                                            <span class="text-dark fw-bold small d-block" style="max-width: 240px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="${fn:escapeXml(item.tenSanPham)}">
                                                                                ${fn:escapeXml(item.tenSanPham)}
                                                                            </span>
                                                                            <span class="text-muted font-mono" style="font-size: 0.75rem;">
                                                                                x${item.soLuong} &bull; <span class="text-success fw-semibold"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true"/>&nbsp;đồng</span>
                                                                            </span>
                                                                        </div>
                                                                    </div>
                                                                </c:forEach>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div class="d-flex align-items-center gap-2.5">
                                                                    <div class="flex-shrink-0" style="width:42px;height:42px;border-radius:10px;border:1.5px solid #e2e8f0;overflow:hidden;background: #060911;display:flex;align-items:center;justify-content:center;color:#64748b;font-size:1.2rem;">
                                                                        <i class="bi bi-receipt"></i>
                                                                    </div>
                                                                    <div class="lh-sm">
                                                                        <span class="text-dark fw-bold small d-block" style="max-width: 240px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="${fn:escapeXml(dh.ghiChu)}">
                                                                            ${not empty dh.ghiChu ? fn:escapeXml(dh.ghiChu) : 'Dịch vụ cầu lông'}
                                                                        </span>
                                                                        <span class="badge bg-secondary bg-opacity-20 text-secondary font-mono" style="font-size:0.75rem;">Dịch vụ</span>
                                                                    </div>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </td>

                                                <!-- Số Tiền Nợ (Đã thanh toán) -->
                                                <td class="text-end" data-label="Số Tiền Nợ">
                                                    <div class="d-flex flex-column align-items-end">
                                                        <span class="font-mono fw-bold text-success fs-5 d-block" style="letter-spacing: -0.3px;">
                                                            <fmt:formatNumber value="${dh.tongTien}" type="number" groupingUsed="true" /> <span style="font-size: 0.82rem; font-weight: 600;">đồng</span>
                                                        </span>
                                                        <span class="badge rounded-pill font-mono px-2.5 py-1 mt-1 d-inline-flex align-items-center gap-1" style="font-size: 0.72rem; background: #ecfdf5; color: #059669; border: 1px solid #a7f3d0;">
                                                            <i class="bi bi-shield-check"></i> Đã quyết toán
                                                        </span>
                                                    </div>
                                                </td>

                                                <!-- Trạng Thái -->
                                                <td class="text-center" data-label="Trạng Thái">
                                                    <span class="badge-status-paid">
                                                        <i class="bi bi-shield-check"></i> Đã thanh toán
                                                    </span>
                                                </td>

                                                <!-- Thao Tác -->
                                                <td class="text-center" data-label="Thao Tác">
                                                    <div class="d-flex align-items-center justify-content-center gap-2">
                                                        <a href="${pageContext.request.contextPath}/order/invoice?id=${dh.maDonHang}" 
                                                           class="btn btn-sm rounded-pill px-3 py-1.5 font-mono fw-bold d-inline-flex align-items-center gap-1.5 shadow-xs" 
                                                           style="background: #f5f3ff; color: #7c3aed; border: 1.5px solid #ddd6fe;" title="Xem Hóa đơn điện tử VAT">
                                                            <i class="bi bi-file-earmark-text-fill"></i> Hóa Đơn
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/order-detail?id=${dh.maDonHang}" class="btn-icon-soft" title="Xem chi tiết đơn hàng">
                                                            <i class="bi bi-eye-fill"></i>
                                                        </a>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <!-- ZERO DEBT CONGRATULATION CARD -->
                        <div class="empty-debt-state">
                            <div class="empty-icon-ring">
                                <i class="bi bi-patch-check-fill"></i>
                            </div>
                            <h2 class="text-slate-800 font-bold text-xl fw-bold font-heading mb-2" style="color: #1e293b; font-size: 1.25rem;">Đã Hoàn Tất Quyết Toán Công Nợ</h2>
                            <div class="badge bg-emerald-50 text-emerald-700 border border-emerald-200 font-semibold px-3 py-1 rounded-full text-sm inline-flex items-center gap-1.5 mb-3" style="background-color: #ecfdf5; color: #047857; border: 1px solid #a7f3d0; font-size: 0.875rem; border-radius: 9999px;">
                                <i class="bi bi-shield-fill-check"></i> Dư nợ hiện tại: 0 đồng
                            </div>
                            <p class="text-muted mb-4 fs-6" style="max-width: 540px; margin: 0 auto; line-height: 1.6;">
                                Tất cả đơn hàng đã được đối soát và quyết toán thành công. Quý khách hiện không còn khoản dư nợ nào cần thanh toán.
                            </p>
                            <div class="d-flex justify-content-center gap-3 flex-wrap">
                                <a href="${pageContext.request.contextPath}/order-history" class="btn btn-outline-primary rounded-pill px-4 py-2.5 fw-semibold shadow-xs">
                                    <i class="bi bi-clock-history me-1.5"></i> Lịch Sử Đơn Hàng
                                </a>
                                <a href="${pageContext.request.contextPath}/products" class="btn btn-success rounded-pill px-4 py-2.5 fw-semibold shadow-sm" style="background: var(--ft-primary); border: none;">
                                    <i class="bi bi-bag-plus me-1.5"></i> Tiếp Tục Mua Sắm
                                </a>
                            </div>

                            <c:if test="${not empty paidOrders}">
                                <div class="mt-4 pt-3 border-top w-100">
                                    <button class="btn btn-outline-success rounded-pill px-4 py-2 font-mono fw-semibold shadow-xs" type="button" data-bs-toggle="collapse" data-bs-target="#zeroDebtPaidHistoryCollapse" aria-expanded="false">
                                        <i class="bi bi-clock-history me-1.5"></i> Xem Lịch Sử ${fn:length(paidOrders)} Đơn Hàng Đã Quyết Toán &amp; Hóa Đơn VAT
                                    </button>
                                    <div class="collapse mt-3 text-start" id="zeroDebtPaidHistoryCollapse">
                                        <div class="card border shadow-xs rounded-4 overflow-hidden">
                                            <div class="table-responsive">
                                                <table class="table table-fintech mb-0">
                                                    <thead>
                                                        <tr>
                                                            <th style="width: 120px;" class="text-center">Mã Đơn</th>
                                                            <th style="width: 130px;" class="text-center">Ngày Đặt</th>
                                                            <th style="min-width: 240px;">Chi Tiết Sản Phẩm</th>
                                                            <th style="width: 160px;" class="text-end">Đã Quyết Toán</th>
                                                            <th style="width: 160px;" class="text-center">Trạng Thái</th>
                                                            <th style="width: 190px;" class="text-center">Thao Tác</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach var="dh" items="${paidOrders}">
                                                            <tr class="debt-row row-paid">
                                                                <td class="text-center" data-label="Mã Đơn">
                                                                    <a href="${pageContext.request.contextPath}/order-detail?id=${dh.maDonHang}" 
                                                                       class="badge font-mono px-3 py-1.5 rounded-pill text-decoration-none shadow-xs d-inline-flex align-items-center gap-1.5" 
                                                                       style="background: #ecfdf5; color: #047857; border: 1.5px solid #a7f3d0; font-size: 0.85rem; font-weight: 700;">
                                                                        <i class="bi bi-check-circle-fill"></i>#DH${dh.maDonHang}
                                                                    </a>
                                                                </td>
                                                                <td class="text-center" data-label="Ngày Đặt">
                                                                    <div class="d-flex flex-column align-items-center justify-content-center">
                                                                        <span class="text-dark fw-bold font-mono small d-flex align-items-center gap-1">
                                                                            <i class="bi bi-calendar3 text-success" style="font-size: 0.78rem;"></i>
                                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="dd/MM/yyyy" timeZone="Asia/Ho_Chi_Minh" />
                                                                        </span>
                                                                        <span class="text-muted font-mono" style="font-size: 0.74rem;">
                                                                            <i class="bi bi-clock text-muted" style="font-size: 0.72rem;"></i>
                                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                                                        </span>
                                                                    </div>
                                                                </td>
                                                                <td data-label="Sản Phẩm">
                                                                    <c:choose>
                                                                        <c:when test="${not empty orderDetailsMap[dh.maDonHang]}">
                                                                            <c:forEach var="item" items="${orderDetailsMap[dh.maDonHang]}">
                                                                                <div class="d-flex align-items-center gap-2">
                                                                                    <span class="fw-semibold text-dark small">${fn:escapeXml(item.tenSanPham)}</span>
                                                                                    <span class="text-muted font-mono small">x${item.soLuong}</span>
                                                                                </div>
                                                                            </c:forEach>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <span class="text-dark small">${not empty dh.ghiChu ? fn:escapeXml(dh.ghiChu) : 'Sản phẩm cầu lông'}</span>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>
                                                                <td class="text-end" data-label="Đã Quyết Toán">
                                                                    <span class="font-mono fw-bold text-success fs-6">
                                                                        <fmt:formatNumber value="${dh.tongTien}" type="number" groupingUsed="true" /> đồng
                                                                    </span>
                                                                </td>
                                                                <td class="text-center" data-label="Trạng Thái">
                                                                    <span class="badge-status-paid">
                                                                        <i class="bi bi-shield-check"></i> Đã thanh toán
                                                                    </span>
                                                                </td>
                                                                <td class="text-center" data-label="Thao Tác">
                                                                    <div class="d-flex align-items-center justify-content-center gap-2">
                                                                        <a href="${pageContext.request.contextPath}/order/invoice?id=${dh.maDonHang}" 
                                                                           class="btn btn-sm rounded-pill px-3 py-1 font-mono fw-bold d-inline-flex align-items-center gap-1" 
                                                                           style="background: #f5f3ff; color: #7c3aed; border: 1px solid #ddd6fe;" title="Xem Hóa đơn điện tử VAT">
                                                                            <i class="bi bi-file-earmark-text-fill"></i> Hóa Đơn
                                                                        </a>
                                                                    </div>
                                                                </td>
                                                            </tr>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>

                        </div>
                    </c:otherwise>
                </c:choose>

                <!-- PROCESS STEP GUIDE -->
                <div class="card border-0 rounded-4 p-4 mb-4 bg-dark text-white border border-secondary border-opacity-25 shadow-xs">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <i class="bi bi-shield-check text-success fs-4"></i>
                        <h6 class="fw-bold font-heading text-dark mb-0">Quy Trình Đối Soát & Khử Nợ Tự Động</h6>
                    </div>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <div class="p-3 bg-dark text-white border border-secondary border-opacity-25 rounded-3 h-100 border">
                                <div class="badge bg-success rounded-pill px-2.5 py-1 mb-2 font-mono">BƯỚC 1</div>
                                <h6 class="fw-bold text-dark mb-1">Quét Mã VietQR</h6>
                                <p class="text-muted small mb-0">Bấm "Thanh Toán" để quét mã QR có sẵn STK, số tiền chính xác và cú pháp tự động.</p>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="p-3 bg-dark text-white border border-secondary border-opacity-25 rounded-3 h-100 border">
                                <div class="badge bg-primary rounded-pill px-2.5 py-1 mb-2 font-mono">BƯỚC 2</div>
                                <h6 class="fw-bold text-dark mb-1">Xác Nhận Đã Chuyển</h6>
                                <p class="text-muted small mb-0">Bấm "Tôi đã chuyển khoản xong". Hệ thống gửi thông báo tức thời tới Ban Quản Trị để duyệt đối soát.</p>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="p-3 bg-dark text-white border border-secondary border-opacity-25 rounded-3 h-100 border">
                                <div class="badge bg-dark rounded-pill px-2.5 py-1 mb-2 font-mono">BƯỚC 3</div>
                                <h6 class="fw-bold text-dark mb-1">Khử Nợ & Xuất Hóa Đơn</h6>
                                <p class="text-muted small mb-0">Admin đối soát giao dịch, khoản nợ lập tức chuyển sang trạng thái <em>Đã quyết toán</em> và phát hành Hóa đơn VAT.</p>
                            </div>
                        </div>
                    </div>
                </div>

            </div> <!-- /.col-lg-9 -->
        </div> <!-- /.row -->
    </div> <!-- /.container -->

    <!-- FINTECH VIP PAYMENT MODAL — APEX 2026 GLASSMORPHISM -->
    <div class="modal fade" id="fintechPaymentModal" tabindex="-1" aria-labelledby="fintechModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content rounded-4 border-0 shadow-2xl overflow-hidden" style="background: rgba(15, 23, 42, 0.95); border: 1px solid rgba(5, 150, 105, 0.2) !important;">
                <!-- Header -->
                <div class="modal-header border-bottom px-4 py-3 text-white position-relative" style="background: linear-gradient(135deg, #090e17 0%, #062b1b 50%, #047857 100%);">
                    <div class="d-flex align-items-center gap-3">
                        <div class="rounded-circle d-flex align-items-center justify-content-center shadow-sm" style="width: 44px; height: 44px; background: rgba(16, 185, 129, 0.2); border: 1px solid rgba(16, 185, 129, 0.4); color: #34d399;">
                            <i class="bi bi-qr-code-scan fs-4"></i>
                        </div>
                        <div>
                            <div class="d-flex align-items-center gap-2">
                                <h5 class="modal-title fw-bold font-heading mb-0 text-white" id="fintechModalLabel">
                                    Cổng Thanh Toán &amp; Quyết Toán Công Nợ
                                </h5>
                                <span class="badge rounded-pill bg-success bg-opacity-25 text-success border border-success border-opacity-50 small font-mono" style="font-size: 0.68rem;">VIETQR 2.0 NAPAS 24/7</span>
                            </div>
                            <small class="text-white-50 font-mono">Quyết toán đơn hàng <strong class="text-warning">#DH<span id="modalOrderIdText"></span></strong> &bull; Tự động gạch nợ sau 30 giây</small>
                        </div>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                
                <div class="modal-body p-4" style="background: #060911;">
                    <div class="row g-4 align-items-stretch">
                        <!-- Left Column: Dynamic VietQR Card -->
                        <div class="col-lg-5 col-md-6 d-flex flex-column">
                            <div class="p-3 rounded-4 text-center h-100 d-flex flex-column align-items-center justify-content-between shadow-sm position-relative overflow-hidden" style="background: rgba(15, 23, 42, 0.95); border: 1px solid #e2e8f0;">
                                <div class="w-100">
                                    <div class="d-flex align-items-center justify-content-between mb-2 pb-2 border-bottom">
                                        <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill px-2.5 py-1 small font-mono">
                                            <i class="bi bi-shield-check me-1"></i>Mã VietQR Động
                                        </span>
                                        <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2.5 py-1 small">
                                            <span class="spinner-grow spinner-grow-sm me-1" style="width: 6px; height: 6px;"></span>Sẵn sàng quét
                                        </span>
                                    </div>
                                    <div class="p-2 bg-dark text-white border border-secondary border-opacity-25 rounded-4 border d-inline-block position-relative shadow-sm my-1 qr-scanner-frame" style="border: 2px solid #059669 !important;">
                                        <div class="qr-laser-line"></div>
                                        <img id="fintechQrImg" src="" alt="Mã VietQR Thanh Toán" class="img-fluid rounded-3" style="width: 220px; height: 220px; object-fit: contain;" />
                                    </div>
                                </div>
                                <div class="w-100 mt-2">
                                    <div class="alert alert-light border py-1.5 px-2 mb-2 rounded-3 text-muted small" style="font-size: 0.76rem; line-height: 1.4;">
                                        <i class="bi bi-phone-vibrate text-primary me-1"></i>Mở bất kỳ App Ngân hàng (MB, VCB, Techcombank...) hoặc MoMo quét mã là xong!
                                    </div>
                                    <a id="btnDownloadQr" href="#" target="_blank" download="vietqr_payment.png" class="btn btn-sm btn-outline-secondary w-100 rounded-pill py-1.5" style="font-size: 0.78rem;">
                                        <i class="bi bi-download me-1"></i>Tải ảnh mã QR về máy
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Right Column: Executive Bank Details & Submit Form -->
                        <div class="col-lg-7 col-md-6 d-flex flex-column">
                            <!-- Bank Card Display -->
                            <div class="p-3.5 rounded-4 shadow-sm mb-3 position-relative overflow-hidden" style="background: rgba(15, 23, 42, 0.95); border: 1px solid #e2e8f0;">
                                <div class="d-flex align-items-center justify-content-between mb-3 pb-2 border-bottom">
                                    <div class="d-flex align-items-center gap-2">
                                        <span class="badge bg-primary text-white font-heading px-2 py-1 rounded-2 fw-bold" style="font-size: 0.82rem; letter-spacing: 0.5px;">MB BANK</span>
                                        <span class="small fw-semibold text-dark">Ngân Hàng TMCP Quân Đội</span>
                                    </div>
                                    <span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 rounded-pill px-2.5 py-1 small">
                                        <i class="bi bi-lightning-charge-fill me-1 text-warning"></i>24/7 Miễn Phí
                                    </span>
                                </div>

                                <div class="row g-2 mb-2">
                                    <div class="col-sm-6">
                                        <div class="p-2.5 bg-dark text-white border border-secondary border-opacity-25 rounded-3 border">
                                            <span class="text-muted d-block small mb-0.5" style="font-size: 0.74rem;">Số tài khoản thụ hưởng:</span>
                                            <div class="d-flex align-items-center justify-content-between">
                                                <strong class="text-primary font-mono fs-6" id="modalStkText">0914 340 309</strong>
                                                <button type="button" class="btn btn-sm btn-light border-0 p-1 rounded-circle" onclick="copyQuickText('0914340309', 'Số tài khoản MB Bank')" title="Sao chép số tài khoản">
                                                    <i class="bi bi-copy text-primary"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div class="p-2.5 bg-dark text-white border border-secondary border-opacity-25 rounded-3 border">
                                            <span class="text-muted d-block small mb-0.5" style="font-size: 0.74rem;">Chủ tài khoản thụ hưởng:</span>
                                            <strong class="text-dark font-heading text-uppercase small d-block pt-1">NGUYEN TIEN DAT</strong>
                                        </div>
                                    </div>
                                </div>

                                <div class="p-2.5 rounded-3 border mb-2" style="background: #fef2f2; border-color: #fecaca !important;">
                                    <div class="d-flex align-items-center justify-content-between">
                                        <div>
                                            <span class="text-danger small fw-semibold d-block" style="font-size: 0.75rem;">Số tiền cần thanh toán:</span>
                                            <strong class="text-danger font-mono fs-5" id="modalAmountDisplay">0 đồng</strong>
                                        </div>
                                        <button type="button" class="btn btn-sm btn-danger rounded-pill px-2.5 py-1 small fw-semibold" onclick="copyModalAmount()" title="Sao chép số tiền">
                                            <i class="bi bi-copy me-1"></i>Sao chép
                                        </button>
                                    </div>
                                </div>

                                <!-- Cú Pháp Nội Dung Chuyển Khoản Chuẩn: { Mã ĐH_Mã KH_ Tên Tài Khoản } -->
                                <div class="p-3 rounded-3 border position-relative" style="background: linear-gradient(135deg, #fffbeb 0%, #fef3c7 100%); border-color: #f59e0b !important;">
                                    <div class="d-flex align-items-center justify-content-between mb-1">
                                        <span class="text-dark fw-bold small d-flex align-items-center gap-1.5" style="font-size: 0.8rem;">
                                            <i class="bi bi-star-fill text-warning"></i>NỘI DUNG CHUYỂN KHOẢN (BẮT BUỘC):
                                        </span>
                                        <button type="button" class="btn btn-sm btn-warning text-dark font-heading fw-bold rounded-pill px-3 py-1 shadow-xs" onclick="copyModalSyntax()" title="Sao chép cú pháp chuẩn">
                                            <i class="bi bi-copy me-1"></i>SAO CHÉP
                                        </button>
                                    </div>
                                    <div class="p-2 bg-dark text-white border border-secondary border-opacity-25 rounded-2 border text-center my-1" style="border-color: #fde68a !important;">
                                        <strong class="font-mono text-dark fs-6 tracking-wide d-block" id="modalSyntaxDisplay">DH1014_KH00010_datnguyen632009</strong>
                                    </div>
                                    <div class="d-flex align-items-center justify-content-between text-muted" style="font-size: 0.72rem;">
                                        <span id="modalSyntaxSubText">{ Mã ĐH _ Mã KH _ Tên Tài Khoản }</span>
                                        <span class="text-success fw-semibold"><i class="bi bi-check2-circle me-1"></i>Chuẩn cú pháp tự động</span>
                                    </div>
                                </div>
                            </div>

                            <!-- CONFIRMATION FORM -->
                            <form id="fintechPaymentForm" action="${pageContext.request.contextPath}/customer/debt" method="POST" onsubmit="return handlePaymentSubmit(event)" class="mt-auto">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                <input type="hidden" name="action" value="confirmTransfer" />
                                <input type="hidden" name="orderId" id="formOrderIdInput" value="" />
                                <input type="hidden" name="bankCode" value="MBBank" />
                                <input type="hidden" id="formAmountRawInput" value="" />

                                <div class="mb-2.5">
                                    <div class="input-group input-group-sm">
                                        <span class="input-group-text bg-dark text-white border border-secondary border-opacity-25 text-muted"><i class="bi bi-chat-left-text"></i></span>
                                        <input type="text" name="note" class="form-control" placeholder="Ghi chú giao dịch (Vd: Đã CK từ App MB / Vietcombank...)">
                                    </div>
                                </div>

                                <div class="d-flex gap-2">
                                    <button type="submit" id="btnSubmitPayment" class="btn btn-success flex-grow-1 rounded-pill py-2.5 fw-bold font-heading shadow-sm d-flex align-items-center justify-content-center gap-2" style="background: linear-gradient(135deg, #059669 0%, #047857 100%); border: none;">
                                        <span class="spinner-border spinner-border-sm d-none" id="paymentSpinner" role="status" aria-hidden="true"></span>
                                        <i class="bi bi-check2-circle fs-5" id="paymentCheckIcon"></i>
                                        <span>TÔI ĐÃ CHUYỂN KHOẢN XONG</span>
                                    </button>
                                    <button type="button" class="btn btn-light border rounded-pill px-3.5" data-bs-dismiss="modal">Đóng</button>
                                </div>

                                <div class="d-flex align-items-center justify-content-center gap-3 mt-2.5 pt-1 text-muted small" style="font-size: 0.72rem;">
                                    <span><i class="bi bi-shield-lock-fill text-success me-1"></i>SSL 256-bit</span>
                                    <span>&bull;</span>
                                    <span><i class="bi bi-arrow-repeat text-primary me-1"></i>Đối soát 30s</span>
                                    <span>&bull;</span>
                                    <span><i class="bi bi-headset text-warning me-1"></i>Hotline 0914 340 309</span>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Unified Footer -->
    <jsp:include page="/views/layout/footer_v2.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Copy text utility with floating toast
        function copyQuickText(text, label) {
            if (navigator.clipboard && window.isSecureContext) {
                navigator.clipboard.writeText(text).then(() => {
                    showFintechToast('Đã sao chép ' + label + ': ' + text);
                }).catch(() => fallbackCopy(text, label));
            } else {
                fallbackCopy(text, label);
            }
        }

        function fallbackCopy(text, label) {
            const input = document.createElement('textarea');
            input.value = text;
            document.body.appendChild(input);
            input.select();
            document.execCommand('copy');
            document.body.removeChild(input);
            showFintechToast('Đã sao chép ' + label + ': ' + text);
        }

        function showFintechToast(message) {
            let toast = document.getElementById('fintechToast');
            if (!toast) {
                toast = document.createElement('div');
                toast.id = 'fintechToast';
                toast.style.cssText = 'position:fixed;bottom:25px;right:25px;z-index:99999;background:#0f172a;color:#ffffff;padding:12px 22px;border-radius:50px;box-shadow:0 12px 30px rgba(0,0,0,0.3);font-size:0.88rem;font-weight:600;display:flex;align-items:center;gap:8px;border:1px solid rgba(255,255,255,0.15);transition:opacity .3s ease;';
                document.body.appendChild(toast);
            }
            toast.innerHTML = '<i class="bi bi-check-circle-fill text-success fs-5"></i> ' + message;
            toast.style.display = 'flex';
            toast.style.opacity = '1';
            clearTimeout(window._ftToastTimer);
            window._ftToastTimer = setTimeout(() => {
                toast.style.opacity = '0';
                setTimeout(() => { toast.style.display = 'none'; }, 300);
            }, 2500);
        }

        function copyModalAmount() {
            const raw = document.getElementById('formAmountRawInput').value;
            if (raw) {
                copyQuickText(Math.round(Number(raw)).toString(), 'Số tiền');
            }
        }

        function copyModalSyntax() {
            const syn = document.getElementById('modalSyntaxDisplay').innerText;
            if (syn) {
                copyQuickText(syn, 'Cú pháp chuyển khoản');
            }
        }

        // Open payment modal with dynamic VietQR & exact syntax: { Mã ĐH_Mã KH_ Tên Tài Khoản }
        function openFintechModal(orderId, amount, phone, customerCode, username) {
            document.getElementById('modalOrderIdText').innerText = orderId;
            document.getElementById('formOrderIdInput').value = orderId;
            document.getElementById('formAmountRawInput').value = amount;

            const formattedAmount = Number(amount).toLocaleString('vi-VN') + ' đồng';
            document.getElementById('modalAmountDisplay').innerText = formattedAmount;

            // Cú pháp chuyển khoản: { Mã ĐH_Mã KH_ Tên Tài Khoản }
            const custCode = customerCode || '${not empty sessionScope.user ? sessionScope.user.maKhachHang : "KH00000"}';
            const accName = username || '${not empty sessionScope.user ? sessionScope.user.username : "user"}';
            const syntax = 'DH' + orderId + '_' + custCode + '_' + accName;
            
            document.getElementById('modalSyntaxDisplay').innerText = syntax;
            const syntaxSub = document.getElementById('modalSyntaxSubText');
            if (syntaxSub) {
                syntaxSub.innerText = '{ Mã ĐH: DH' + orderId + ' _ Mã KH: ' + custCode + ' _ Tài Khoản: ' + accName + ' }';
            }

            // Generate VietQR image dynamically for MB Bank với đúng cú pháp
            const vietQrUrl = 'https://img.vietqr.io/image/MB-0914340309-compact2.png'
                + '?amount=' + Math.round(Number(amount))
                + '&addInfo=' + encodeURIComponent(syntax)
                + '&accountName=' + encodeURIComponent('BADMINTON SHOP PRO');

            document.getElementById('fintechQrImg').src = vietQrUrl;
            const downloadBtn = document.getElementById('btnDownloadQr');
            if (downloadBtn) {
                downloadBtn.href = vietQrUrl;
            }

            // Reset submit button state
            const btn = document.getElementById('btnSubmitPayment');
            const spinner = document.getElementById('paymentSpinner');
            const icon = document.getElementById('paymentCheckIcon');
            btn.disabled = false;
            spinner.classList.add('d-none');
            icon.classList.remove('d-none');

            const modal = new bootstrap.Modal(document.getElementById('fintechPaymentModal'));
            modal.show();
        }

        // Chống Double-Submit
        function handlePaymentSubmit(e) {
            const btn = document.getElementById('btnSubmitPayment');
            const spinner = document.getElementById('paymentSpinner');
            const icon = document.getElementById('paymentCheckIcon');

            if (btn.disabled) {
                e.preventDefault();
                return false;
            }

            btn.disabled = true;
            spinner.classList.remove('d-none');
            icon.classList.add('d-none');
            btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2" role="status"></span> Đang gửi xác nhận đối soát...';
            return true;
        }

        // Quick Tabs filter
        function switchDebtTab(type) {
            const btnAll = document.getElementById('tabBtnAll');
            const btnUnpaid = document.getElementById('tabBtnUnpaid');
            const btnPending = document.getElementById('tabBtnPending');
            const btnPaid = document.getElementById('tabBtnPaid');

            [btnAll, btnUnpaid, btnPending, btnPaid].forEach(b => {
                if (b) b.classList.remove('active');
            });

            const rows = document.querySelectorAll('.debt-row');

            if (type === 'all') {
                if (btnAll) btnAll.classList.add('active');
                rows.forEach(r => r.style.display = '');
            } else if (type === 'unpaid') {
                if (btnUnpaid) btnUnpaid.classList.add('active');
                rows.forEach(r => {
                    r.style.display = r.classList.contains('row-unpaid') ? '' : 'none';
                });
            } else if (type === 'pending') {
                if (btnPending) btnPending.classList.add('active');
                rows.forEach(r => {
                    r.style.display = r.classList.contains('row-pending') ? '' : 'none';
                });
            } else if (type === 'paid') {
                if (btnPaid) btnPaid.classList.add('active');
                rows.forEach(r => {
                    r.style.display = r.classList.contains('row-paid') ? '' : 'none';
                });
            }
        }

        // Auto-open modal if redirected from checkout
        document.addEventListener('DOMContentLoaded', () => {
            const urlParams = new URLSearchParams(window.location.search);
            const targetOrderId = urlParams.get('orderId');
            const autoOpen = urlParams.get('autoOpen');
            if (targetOrderId && autoOpen === 'true') {
                const btn = document.querySelector(`button[onclick*="openFintechModal('\${targetOrderId}'"]`);
                if (btn) {
                    setTimeout(() => btn.click(), 300);
                }
            }
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>

</html>