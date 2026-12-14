<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Admin Dashboard & Báo Cáo Doanh Thu - Badminton Shop">
    <title>Dashboard Quản Trị & Báo Cáo - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <!-- Bootstrap 5.3.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" crossorigin="anonymous">
    <!-- Google Fonts Outfit & Plus Jakarta Sans & JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Admin Premium CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/animations.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/components.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1">
    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
        }
        body { 
            background: #f8fafc; 
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; 
            color: #0f172a; 
        }
        h1, h2, h3, h4, h5, h6, .heading-font {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            letter-spacing: -0.02em;
        }
        .font-mono {
            font-family: 'JetBrains Mono', monospace;
        }

        /* Stat Cards Upgrade Apex 4.0 */
        .stat-card { border: none !important; border-radius: 20px; overflow: hidden; position: relative; transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1); box-shadow: 0 8px 25px -4px rgba(0,0,0,0.15) !important; color: #ffffff !important; }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 20px 35px -8px rgba(0,0,0,0.25) !important; }
        .stat-card .orb { position: absolute; top:-30px; right:-30px; width:140px; height:140px; background:rgba(255,255,255,0.15); border-radius:50%; pointer-events: none; }
        .stat-card .orb-2 { position: absolute; bottom:-40px; left:-20px; width:110px; height:110px; background:rgba(255,255,255,0.1); border-radius:50%; pointer-events: none; }
        .stat-label { font-size:0.8rem !important; letter-spacing:0.8px; font-weight:700 !important; text-transform:uppercase; color: rgba(255,255,255,0.95) !important; text-shadow: 0 1px 3px rgba(0,0,0,0.4) !important; }
        .stat-value { font-family: 'JetBrains Mono', monospace !important; font-size:1.85rem !important; font-weight:800 !important; line-height:1.2; margin:6px 0; letter-spacing: -0.5px; color: #ffffff !important; text-shadow: 0 2px 10px rgba(0,0,0,0.5) !important; }
        .stat-value .counter-val { color: #ffffff !important; font-weight: 800 !important; text-shadow: 0 2px 10px rgba(0,0,0,0.5) !important; }
        .stat-sub { font-size:0.82rem !important; color: rgba(255,255,255,0.92) !important; font-weight: 600 !important; text-shadow: 0 1px 3px rgba(0,0,0,0.35) !important; }

        /* Chart & Content Cards */
        .chart-card { border:none; border-radius:20px; box-shadow: 0 4px 20px -2px rgba(0,0,0,0.04); overflow:hidden; background: #ffffff; transition: all 0.3s ease; }
        .chart-card:hover { box-shadow: 0 10px 30px -4px rgba(0,0,0,0.08); }
        .chart-card .card-header { background: #ffffff; border-bottom: 1px solid #f1f5f9; padding: 1.25rem 1.5rem; }

        /* Filter Pills */
        .filter-btn {
            border-radius: 9999px;
            padding: 0.4rem 1rem;
            font-size: 0.82rem;
            font-weight: 600;
            transition: all 0.2s ease;
            text-decoration: none;
            color: #475569;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
        }
        .filter-btn:hover {
            color: #059669;
            border-color: #059669;
            background: rgba(5, 150, 105, 0.05);
        }
        .filter-btn.active {
            background: #059669;
            color: #ffffff;
            border-color: #059669;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.25);
        }

        /* Top Table */
        .top-table th { font-size:0.75rem; font-weight:700; text-transform:uppercase; letter-spacing:0.8px; color:#64748b; background:#f8fafc; border-bottom:2px solid #f1f5f9; padding:1rem 1.25rem; }
        .top-table td { padding:1rem 1.25rem; vertical-align:middle; border-bottom: 1px solid #f8fafc; }
        .top-table tbody tr { transition: background-color 0.2s ease; }
        .top-table tbody tr:hover { background-color: #f8fafc; }
        .rank-badge { font-family: 'JetBrains Mono', monospace; width:28px; height:28px; border-radius:8px; display:inline-flex; align-items:center; justify-content:center; font-weight:800; font-size:0.8rem; }
    </style>
</head>
<body>
<div class="admin-shell">
    <jsp:include page="/views/layout/sidebar_admin_v1.jsp" />
    <div class="admin-main-wrap">
        <jsp:include page="/views/layout/admin_header_v1.jsp" />
        <main class="admin-main-content">

            <!-- Apex 4.0 Hero Banner VIP PRO 2026 -->
            <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4 p-3.5 p-md-4">
                <div class="ambient-glow-orb-emerald" style="top: -120px; right: -60px;"></div>
                <div class="ambient-glow-orb-gold" style="bottom: -100px; left: 10%;"></div>
                <div class="position-relative" style="z-index: 2;">
                    <div class="d-flex align-items-center gap-2 mb-1.5 flex-wrap">
                        <span class="vip-hologram-tag">
                            <span class="live-beacon-pulse"></span>
                            <span>APEX ENTERPRISE 4.0 VIP PRO</span>
                        </span>
                        <span class="badge-pulse badge-pulse-success">
                            <span class="pulse-dot"></span>
                            <span>Trực Tuyến Thời Gian Thực 100% DB</span>
                        </span>
                    </div>
                    <h2 class="admin-hero-title mb-1 text-white fw-bold">
                        Dashboard Quản Trị &amp; Báo Cáo <span class="vip-shimmer-text-gold">(Executive Cockpit)</span>
                    </h2>
                    <p class="admin-hero-sub text-white-50 mb-0">
                        <i class="bi bi-database-check text-success me-1"></i>Hệ thống đồng bộ 100% dữ liệu thực từ CSDL &bull; Không dữ liệu giả lập &bull; Phân tích đa chiều thời gian thực.
                    </p>
                </div>
                <div class="d-flex align-items-center gap-2 flex-wrap position-relative" style="z-index: 2;">
                    <a href="${pageContext.request.contextPath}/admin/orders" class="btn-vip-gold rounded-pill px-3.5 py-2 fw-bold d-inline-flex align-items-center gap-2 shadow-sm text-decoration-none">
                        <i class="bi bi-bag-check-fill"></i> Quản Lý Đơn Hàng
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/export?type=revenue" class="btn-vip-pro rounded-pill px-3.5 py-2 fw-semibold d-inline-flex align-items-center gap-2 text-decoration-none">
                        <i class="bi bi-file-earmark-spreadsheet"></i> Xuất Báo Cáo
                    </a>
                </div>
            </div>

            <!-- Date Filter Bar Apex -->
            <div class="card border-0 shadow-sm rounded-4 p-3 mb-4 bg-white admin-glass-card" style="border: 1px solid rgba(226, 232, 240, 0.85) !important;">
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                    <div class="d-flex flex-wrap align-items-center gap-2">
                        <span class="text-muted small fw-bold text-uppercase me-1"><i class="bi bi-funnel me-1 text-success"></i>Kỳ báo cáo:</span>
                        <a href="${pageContext.request.contextPath}/admin/dashboard?filter=today" class="filter-btn ${filter == 'today' ? 'active' : ''}">
                            Hôm nay
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard?filter=yesterday" class="filter-btn ${filter == 'yesterday' ? 'active' : ''}">
                            Hôm qua
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard?filter=7days" class="filter-btn ${filter == '7days' ? 'active' : ''}">
                            7 ngày qua
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard?filter=30days" class="filter-btn ${filter == '30days' ? 'active' : ''}">
                            30 ngày qua
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard?filter=thismonth" class="filter-btn ${filter == 'thismonth' ? 'active' : ''}">
                            Tháng này
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard?filter=all" class="filter-btn ${filter == 'all' ? 'active' : ''}">
                            Tất cả
                        </a>
                    </div>

                    <!-- Custom Date Range Form -->
                    <form action="${pageContext.request.contextPath}/admin/dashboard" method="GET" class="d-flex align-items-center gap-2 m-0">
                        <input type="hidden" name="filter" value="custom"/>
                        <div class="input-group input-group-sm">
                            <span class="input-group-text bg-light border-end-0"><i class="bi bi-calendar3 text-muted"></i></span>
                            <input type="date" name="startDate" value="${fn:escapeXml(startDate)}" class="form-control form-control-sm border-start-0" required style="max-width:135px; border-radius: 0 8px 8px 0;" title="Từ ngày"/>
                        </div>
                        <span class="text-muted small">đến</span>
                        <div class="input-group input-group-sm">
                            <input type="date" name="endDate" value="${fn:escapeXml(endDate)}" class="form-control form-control-sm rounded-3" required style="max-width:135px;" title="Đến ngày"/>
                        </div>
                        <button type="submit" class="btn btn-sm btn-success rounded-3 px-3 fw-semibold">
                            <i class="bi bi-search me-1"></i>Lọc
                        </button>
                    </form>
                </div>
            </div>

            <!-- KPI Metric Cards Apex 4.0 (VIP PRO 3D TILT & ULTRA HIGH-CONTRAST COUNTERS) -->
            <div class="row g-4 mb-4">
                <!-- Card 1: Doanh Thu -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card stat-card-emerald card h-100 border-0 shadow-lg text-white" style="background: linear-gradient(135deg, #059669 0%, #047857 50%, #064e3b 100%) !important; color: #ffffff !important;">
                        <div class="orb"></div><div class="orb-2"></div>
                        <div class="card-body p-4 position-relative" style="z-index: 2;">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <p class="stat-label mb-2">Doanh Thu Thuần</p>
                                    <div class="stat-value">
                                        <span class="counter-val" data-count="${empty stats.TongDoanhThu ? 0 : stats.TongDoanhThu}" data-suffix=" đồng"><fmt:formatNumber value="${empty stats.TongDoanhThu ? 0 : stats.TongDoanhThu}" type="number" maxFractionDigits="0"/> đồng</span>
                                    </div>
                                    <small class="stat-sub"><i class="bi bi-arrow-up-right me-1"></i>Đơn hàng Hoàn thành</small>
                                </div>
                                <div style="font-size:2.5rem;opacity:0.35;color:#ffffff;"><i class="bi bi-cash-stack"></i></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Card 2: Đơn Hoàn Thành -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card stat-card-sapphire card h-100 border-0 shadow-lg text-white" style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 50%, #075985 100%) !important; color: #ffffff !important;">
                        <div class="orb"></div><div class="orb-2"></div>
                        <div class="card-body p-4 position-relative" style="z-index: 2;">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <p class="stat-label mb-2">Đơn Hoàn Thành</p>
                                    <div class="stat-value">
                                        <span class="counter-val" data-count="${empty stats.DonHoanThanh ? 0 : stats.DonHoanThanh}">${empty stats.DonHoanThanh ? 0 : stats.DonHoanThanh}</span> <span style="font-size:1.05rem;font-weight:600;opacity:0.95;color:#ffffff;">/ ${empty stats.TongDonHang ? 0 : stats.TongDonHang} đơn</span>
                                    </div>
                                    <small class="stat-sub"><i class="bi bi-check-circle-fill me-1"></i>Tỷ lệ thành công</small>
                                </div>
                                <div style="font-size:2.5rem;opacity:0.35;color:#ffffff;"><i class="bi bi-bag-check"></i></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Card 3: Giá Trị Đơn Trung Bình (AOV) -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card stat-card-amber card h-100 border-0 shadow-lg text-white" style="background: linear-gradient(135deg, #d97706 0%, #b45309 50%, #78350f 100%) !important; color: #ffffff !important;">
                        <div class="orb"></div><div class="orb-2"></div>
                        <div class="card-body p-4 position-relative" style="z-index: 2;">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <p class="stat-label mb-2">Giá Trị TB / Đơn (AOV)</p>
                                    <div class="stat-value">
                                        <span class="counter-val" data-count="${empty stats.GiaTriDonTrungBinh ? 0 : stats.GiaTriDonTrungBinh}" data-suffix=" đồng"><fmt:formatNumber value="${empty stats.GiaTriDonTrungBinh ? 0 : stats.GiaTriDonTrungBinh}" type="number" maxFractionDigits="0"/> đồng</span>
                                    </div>
                                    <small class="stat-sub"><i class="bi bi-receipt me-1"></i>Average Order Value</small>
                                </div>
                                <div style="font-size:2.5rem;opacity:0.35;color:#ffffff;"><i class="bi bi-bar-chart-line"></i></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Card 4: Khách Hàng Mới & Tồn Kho Thấp -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card stat-card-slate card h-100 border-0 shadow-lg text-white" style="background: linear-gradient(135deg, #1e293b 0%, #0f172a 50%, #020617 100%) !important; color: #ffffff !important;">
                        <div class="orb"></div><div class="orb-2"></div>
                        <div class="card-body p-4 position-relative" style="z-index: 2;">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <p class="stat-label mb-2">Khách Mới &amp; Tồn Kho</p>
                                    <div class="stat-value" style="font-size:1.65rem;">
                                        +<span class="counter-val" data-count="${empty stats.TongKhachHangMoi ? 0 : stats.TongKhachHangMoi}">${empty stats.TongKhachHangMoi ? 0 : stats.TongKhachHangMoi}</span> <span style="font-size:0.95rem;font-weight:600;opacity:0.95;color:#ffffff;">khách mới</span>
                                    </div>
                                    <small class="stat-sub">
                                        <c:choose>
                                            <c:when test="${stats.SoLuongTonThap > 0}">
                                                <span class="badge bg-warning text-dark fw-bold px-2.5 py-1 rounded-pill" style="background: linear-gradient(135deg, #fef08a, #fde047) !important; color: #854d0e !important; text-shadow: none !important;"><i class="bi bi-exclamation-triangle-fill me-1"></i>${stats.SoLuongTonThap} SP sắp hết</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: #6ee7b7;"><i class="bi bi-shield-check me-1"></i>Tồn kho an toàn</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </small>
                                </div>
                                <div style="font-size:2.5rem;opacity:0.35;color:#ffffff;"><i class="bi bi-people"></i></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>


            <!-- Order Status Breakdown Cards -->
            <div class="row g-4 mb-4">
                <div class="col-12">
                    <div class="chart-card card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h6 class="mb-0 fw-bold"><i class="bi bi-list-check text-success me-2"></i>Chi Tiết Đơn Hàng Theo Trạng Thái Trong Kỳ</h6>
                            <span class="badge bg-light text-dark border px-3 py-1.5 rounded-pill small">Tổng: ${empty stats.TongDonHang ? 0 : stats.TongDonHang} đơn</span>
                        </div>
                        <div class="card-body p-4">
                            <div class="row g-3">
                                <div class="col-6 col-md col-xl">
                                    <div class="order-status-metric-tile text-center p-3 rounded-4 shadow-sm" style="background:rgba(245,158,11,0.08); border: 1px solid rgba(245,158,11,0.2);">
                                        <div class="fw-bold mb-1 font-mono" style="font-size:1.65rem;color:#d97706;">${empty stats.DonChoXacNhan ? 0 : stats.DonChoXacNhan}</div>
                                        <div class="text-muted fw-semibold" style="font-size:0.8rem;"><i class="bi bi-clock-history me-1 text-warning"></i>Chờ xác nhận</div>
                                    </div>
                                </div>
                                <div class="col-6 col-md col-xl">
                                    <div class="order-status-metric-tile text-center p-3 rounded-4 shadow-sm" style="background:rgba(6,182,212,0.08); border: 1px solid rgba(6,182,212,0.2);">
                                        <div class="fw-bold mb-1 font-mono" style="font-size:1.65rem;color:#0891b2;">${empty stats.DonDangXuLy ? 0 : stats.DonDangXuLy}</div>
                                        <div class="text-muted fw-semibold" style="font-size:0.8rem;"><i class="bi bi-gear-fill me-1 text-info"></i>Đang xử lý</div>
                                    </div>
                                </div>
                                <div class="col-6 col-md col-xl">
                                    <div class="order-status-metric-tile text-center p-3 rounded-4 shadow-sm" style="background:rgba(79,70,229,0.08); border: 1px solid rgba(79,70,229,0.2);">
                                        <div class="fw-bold mb-1 font-mono" style="font-size:1.65rem;color:#4f46e5;">${empty stats.DonDangGiao ? 0 : stats.DonDangGiao}</div>
                                        <div class="text-muted fw-semibold" style="font-size:0.8rem;"><i class="bi bi-truck me-1 text-primary"></i>Đang giao hàng</div>
                                    </div>
                                </div>
                                <div class="col-6 col-md col-xl">
                                    <div class="order-status-metric-tile text-center p-3 rounded-4 shadow-sm" style="background:rgba(5,150,105,0.08); border: 1px solid rgba(5,150,105,0.2);">
                                        <div class="fw-bold mb-1 font-mono" style="font-size:1.65rem;color:#059669;">${empty stats.DonHoanThanh ? 0 : stats.DonHoanThanh}</div>
                                        <div class="text-muted fw-semibold" style="font-size:0.8rem;"><i class="bi bi-check2-circle me-1 text-success"></i>Hoàn thành</div>
                                    </div>
                                </div>
                                <div class="col-6 col-md col-xl">
                                    <div class="order-status-metric-tile text-center p-3 rounded-4 shadow-sm" style="background:rgba(225,29,72,0.08); border: 1px solid rgba(225,29,72,0.2);">
                                        <div class="fw-bold mb-1 font-mono" style="font-size:1.65rem;color:#e11d48;">${empty stats.DonDaHuy ? 0 : stats.DonDaHuy}</div>
                                        <div class="text-muted fw-semibold" style="font-size:0.8rem;"><i class="bi bi-x-circle me-1 text-danger"></i>Đã hủy</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Charts Row -->
            <div class="row g-4 mb-4">
                <!-- Line/Bar: Revenue Over Time -->
                <div class="col-xl-8 col-md-12">
                    <div class="chart-card card h-100">
                        <div class="card-header d-flex align-items-center justify-content-between">
                            <h6 class="mb-0 fw-bold"><i class="bi bi-graph-up text-success me-2"></i>Diễn Biến Doanh Thu Theo Thời Gian</h6>
                            <span class="badge bg-success-subtle text-success rounded-pill px-3 py-1" style="font-size:0.75rem; font-weight:600;">
                                <c:choose>
                                    <c:when test="${byDay}">Theo ngày</c:when>
                                    <c:otherwise>Theo tháng</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="card-body p-4" style="position:relative;min-height:320px;">
                            <c:choose>
                                <c:when test="${empty revenueOverTime}">
                                    <div class="d-flex flex-column align-items-center justify-content-center h-100 text-muted py-5">
                                        <i class="bi bi-bar-chart fs-1 mb-2 text-secondary opacity-50"></i>
                                        <span>Không có doanh thu phát sinh trong kỳ lọc này.</span>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <canvas id="revenueChart" style="max-height:300px;"></canvas>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>

                <!-- Doughnut: Order Status Ratio -->
                <div class="col-xl-4 col-md-12">
                    <div class="chart-card card h-100">
                        <div class="card-header d-flex align-items-center justify-content-between">
                            <h6 class="mb-0 fw-bold"><i class="bi bi-pie-chart-fill text-success me-2"></i>Tỷ Trọng Đơn Hàng</h6>
                        </div>
                        <div class="card-body d-flex justify-content-center align-items-center p-4" style="position:relative;min-height:320px;">
                            <c:choose>
                                <c:when test="${(stats.TongDonHang == null || stats.TongDonHang == 0)}">
                                    <div class="text-center text-muted py-5">
                                        <i class="bi bi-inbox fs-1 mb-2 text-secondary opacity-50"></i>
                                        <div>Chưa có đơn hàng trong kỳ này</div>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <canvas id="orderStatusChart" style="max-height:280px;"></canvas>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Two Columns: Top Selling & Low Stock Alerts -->
            <div class="row g-4 mb-4">
                <!-- Top Products -->
                <div class="col-xl-7 col-md-12">
                    <div class="chart-card card h-100">
                        <div class="card-header d-flex align-items-center justify-content-between">
                            <h6 class="mb-0 fw-bold"><i class="bi bi-trophy-fill text-warning me-2"></i>Top Sản Phẩm Bán Chạy Trong Kỳ</h6>
                            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-sm btn-outline-secondary rounded-pill px-3" style="font-size:0.8rem; font-weight: 600;">Xem tất cả</a>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table align-middle mb-0 top-table" style="min-width: 480px;">
                                    <thead>
                                        <tr>
                                            <th style="width:60px;" class="text-nowrap">#</th>
                                            <th>Tên Sản Phẩm</th>
                                            <th class="text-center text-nowrap" style="width: 110px;">Đã Bán</th>
                                            <th class="text-end text-nowrap" style="width: 150px;">Doanh Thu</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:choose>
                                            <c:when test="${not empty topProducts}">
                                                <c:forEach var="p" items="${topProducts}" varStatus="loop">
                                                    <tr>
                                                        <td class="text-nowrap" style="white-space: nowrap !important;">
                                                            <c:choose>
                                                                <c:when test="${loop.index == 0}"><span class="rank-badge rank-badge-1st" title="Hạng 1 Doanh Thu">1</span></c:when>
                                                                <c:when test="${loop.index == 1}"><span class="rank-badge rank-badge-2nd" title="Hạng 2 Doanh Thu">2</span></c:when>
                                                                <c:when test="${loop.index == 2}"><span class="rank-badge rank-badge-3rd" title="Hạng 3 Doanh Thu">3</span></c:when>
                                                                <c:otherwise><span class="rank-badge rank-badge-other">${loop.index + 1}</span></c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <td>
                                                            <div class="fw-semibold text-dark mb-0" style="max-width:320px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;" title="${fn:escapeXml(p.TenSanPham)}"><c:out value="${p.TenSanPham}"/></div>
                                                            <small class="text-muted font-mono">Mã: #${p.MaSanPham}</small>
                                                        </td>
                                                        <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                            <span class="badge rounded-pill px-3 py-1.5 font-mono" style="background:rgba(5,150,105,0.1);color:#047857;font-size:0.8rem;font-weight:700;">${p.TongBan} SP</span>
                                                        </td>
                                                        <td class="text-end fw-bold font-mono text-nowrap" style="color:#059669; font-size: 0.92rem; white-space: nowrap !important;">
                                                            <fmt:formatNumber value="${p.DoanhThu}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>
                                                <tr>
                                                    <td colspan="4" class="text-center text-muted py-5">
                                                        <i class="bi bi-inbox fs-2 d-block mb-2 text-secondary opacity-50"></i>Chưa có sản phẩm nào hoàn thành đơn trong kỳ này.
                                                    </td>
                                                </tr>
                                            </c:otherwise>
                                        </c:choose>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Low Stock Products -->
                <div class="col-xl-5 col-md-12">
                    <div class="chart-card card h-100">
                        <div class="card-header d-flex align-items-center justify-content-between">
                            <h6 class="mb-0 fw-bold"><i class="bi bi-exclamation-octagon-fill text-danger me-2"></i>Cảnh Báo Tồn Kho Thấp (≤ 10)</h6>
                            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-sm btn-outline-danger rounded-pill px-3" style="font-size:0.8rem; font-weight: 600;">Nhập hàng</a>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table align-middle mb-0 top-table" style="min-width: 380px;">
                                    <thead>
                                        <tr>
                                            <th>Sản Phẩm</th>
                                            <th class="text-center text-nowrap" style="width: 120px;">Tồn Kho</th>
                                            <th class="text-end text-nowrap" style="width: 130px;">Đơn Giá</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:choose>
                                            <c:when test="${not empty lowStockProducts}">
                                                <c:forEach var="lp" items="${lowStockProducts}">
                                                    <tr>
                                                        <td>
                                                            <div class="fw-semibold text-dark mb-0" style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;" title="${fn:escapeXml(lp.TenSanPham)}"><c:out value="${lp.TenSanPham}"/></div>
                                                            <small class="text-muted">${lp.ThuongHieu}</small>
                                                        </td>
                                                        <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                            <c:choose>
                                                                <c:when test="${lp.SoLuongTon == 0}">
                                                                    <span class="badge bg-danger rounded-pill px-2.5 py-1 font-mono">Hết hàng (0)</span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="badge bg-warning text-dark rounded-pill px-2.5 py-1 font-mono">Còn ${lp.SoLuongTon}</span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <td class="text-end text-muted small fw-semibold font-mono text-nowrap" style="white-space: nowrap !important;">
                                                            <fmt:formatNumber value="${lp.Gia}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>
                                                <tr>
                                                    <td colspan="3" class="text-center text-muted py-5">
                                                        <i class="bi bi-check2-all fs-2 d-block mb-2 text-success"></i>Tất cả sản phẩm đều đủ tồn kho an toàn!
                                                    </td>
                                                </tr>
                                            </c:otherwise>
                                        </c:choose>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Bottom Row: Payment Methods, Coupons & Invoices -->
            <div class="row g-4 mb-4">
                <!-- Payment Methods -->
                <div class="col-xl-6 col-md-12">
                    <div class="chart-card card h-100">
                        <div class="card-header">
                            <h6 class="mb-0 fw-bold"><i class="bi bi-credit-card-2-front-fill text-primary me-2"></i>Thống Kê Phương Thức Thanh Toán</h6>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table align-middle mb-0 top-table" style="min-width: 450px;">
                                    <thead>
                                        <tr>
                                            <th>Phương Thức</th>
                                            <th class="text-center text-nowrap" style="width: 90px;">Số Đơn</th>
                                            <th class="text-center text-nowrap" style="width: 90px;">Đã Thu</th>
                                            <th class="text-end text-nowrap" style="width: 140px;">Tổng Giá Trị</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:choose>
                                            <c:when test="${not empty paymentStats}">
                                                <c:forEach var="pay" items="${paymentStats}">
                                                    <tr>
                                                        <td class="fw-semibold text-dark text-nowrap" style="white-space: nowrap !important;">
                                                            <i class="bi bi-wallet2 me-2 text-muted"></i><c:out value="${pay.PhuongThuc}"/>
                                                        </td>
                                                        <td class="text-center font-mono text-nowrap" style="white-space: nowrap !important;">${pay.SoDon}</td>
                                                        <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                            <span class="badge bg-success-subtle text-success rounded-pill px-2 font-mono">${pay.SoDonDaThanhToan}</span>
                                                        </td>
                                                        <td class="text-end fw-bold text-dark font-mono text-nowrap" style="white-space: nowrap !important;">
                                                            <fmt:formatNumber value="${pay.TongGiaTri}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>
                                                <tr>
                                                    <td colspan="4" class="text-center text-muted py-4">Chưa có dữ liệu thanh toán trong kỳ</td>
                                                </tr>
                                            </c:otherwise>
                                        </c:choose>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Coupon & Invoice Summary -->
                <div class="col-xl-6 col-md-12">
                    <div class="chart-card card h-100">
                        <div class="card-header">
                            <h6 class="mb-0 fw-bold"><i class="bi bi-receipt-cutoff text-info me-2"></i>Thống Kê Khuyến Mãi & Hóa Đơn Điện Tử</h6>
                        </div>
                        <div class="card-body p-4">
                            <div class="row g-3">
                                <!-- Coupon stat -->
                                <div class="col-md-6">
                                    <div class="p-3 rounded-4 bg-light border h-100">
                                        <div class="d-flex align-items-center gap-2 mb-2">
                                            <i class="bi bi-ticket-perforated-fill text-warning fs-5"></i>
                                            <span class="fw-bold text-dark small text-uppercase">Mã Giảm Giá</span>
                                        </div>
                                        <div class="h5 fw-bold text-dark mb-1">${couponStats.SoDonCoCoupon} đơn áp dụng</div>
                                        <div class="text-muted small mb-2">${couponStats.SoMaDaDung} mã khác nhau</div>
                                        <div class="text-danger small fw-bold">
                                            Tiết kiệm cho KH: <fmt:formatNumber value="${couponStats.TongTienGiam}" type="number" maxFractionDigits="0"/> đồng
                                        </div>
                                    </div>
                                </div>

                                <!-- Invoice stat -->
                                <div class="col-md-6">
                                    <div class="p-3 rounded-4 bg-light border h-100">
                                        <div class="d-flex align-items-center gap-2 mb-2">
                                            <i class="bi bi-file-earmark-text-fill text-primary fs-5"></i>
                                            <span class="fw-bold text-dark small text-uppercase">Hóa Đơn Bán Hàng</span>
                                        </div>
                                        <div class="h5 fw-bold text-dark mb-1">${invoiceStats.TongHoaDon} hóa đơn</div>
                                        <div class="text-muted small mb-2">Đã phát hành: ${invoiceStats.DaPhatHanh} | Đã hủy: ${invoiceStats.DaHuy}</div>
                                        <div class="text-success small fw-bold">
                                            Tổng tiền HĐ: <fmt:formatNumber value="${invoiceStats.TongGiaTriHoaDon}" type="number" maxFractionDigits="0"/> đồng
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        <jsp:include page="/views/layout/footer_v1.jsp" />
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js" crossorigin="anonymous"></script>

<script>
(function() {
    'use strict';

    // ── Safe Data Extraction from Server ──
    var _statChoXacNhan = parseInt('<c:out value="${empty stats.DonChoXacNhan ? 0 : stats.DonChoXacNhan}"/>') || 0;
    var _statDangXuLy   = parseInt('<c:out value="${empty stats.DonDangXuLy ? 0 : stats.DonDangXuLy}"/>') || 0;
    var _statDangGiao   = parseInt('<c:out value="${empty stats.DonDangGiao ? 0 : stats.DonDangGiao}"/>') || 0;
    var _statHoanThanh  = parseInt('<c:out value="${empty stats.DonHoanThanh ? 0 : stats.DonHoanThanh}"/>') || 0;
    var _statDaHuy      = parseInt('<c:out value="${empty stats.DonDaHuy ? 0 : stats.DonDaHuy}"/>') || 0;

    var _revenueLabels = [];
    var _revenueValues = [];

    <c:forEach var="row" items="${revenueOverTime}">
        _revenueLabels.push('<c:out value="${row.ThoiGian}"/>');
        _revenueValues.push(parseFloat('<c:out value="${row.DoanhThu}"/>') || 0);
    </c:forEach>

    // ── 1. Revenue Chart ──
    var ctxR = document.getElementById('revenueChart');
    if (ctxR && _revenueLabels.length > 0) {
        new Chart(ctxR.getContext('2d'), {
            type: 'bar',
            data: {
                labels: _revenueLabels,
                datasets: [{
                    label: 'Doanh thu',
                    data: _revenueValues,
                    backgroundColor: 'rgba(5, 150, 105, 0.75)',
                    hoverBackgroundColor: '#059669',
                    borderRadius: 8,
                    borderSkipped: false
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    x: { grid: { display: false }, ticks: { color: '#64748b', font: { size: 11, weight: 500 } } },
                    y: {
                        beginAtZero: true,
                        grid: { color: 'rgba(0,0,0,0.04)' },
                        ticks: {
                            color: '#64748b',
                            font: { size: 11, weight: 500 },
                            callback: function(v) {
                                return v >= 1e6 ? (v/1e6).toFixed(1)+'M' : v >= 1e3 ? (v/1e3).toFixed(0)+'K' : v;
                            }
                        }
                    }
                },
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        callbacks: {
                            label: function(c) {
                                return ' Doanh thu: ' + Number(c.parsed.y).toLocaleString('vi-VN') + ' đồng';
                            }
                        }
                    }
                }
            }
        });
    }

    // ── 2. Order Status Doughnut Chart ──
    var ctxD = document.getElementById('orderStatusChart');
    if (ctxD && (_statChoXacNhan + _statDangXuLy + _statDangGiao + _statHoanThanh + _statDaHuy) > 0) {
        new Chart(ctxD.getContext('2d'), {
            type: 'doughnut',
            data: {
                labels: ['Chờ xác nhận', 'Đang xử lý', 'Đang giao', 'Hoàn thành', 'Đã hủy'],
                datasets: [{
                    data: [_statChoXacNhan, _statDangXuLy, _statDangGiao, _statHoanThanh, _statDaHuy],
                    backgroundColor: ['#d97706', '#0891b2', '#4f46e5', '#059669', '#e11d48'],
                    borderWidth: 0,
                    hoverOffset: 6
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '70%',
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            padding: 14,
                            usePointStyle: true,
                            pointStyle: 'circle',
                            font: { size: 12, weight: 500 }
                        }
                    }
                }
            }
        });
    }
})();
</script>
<script src="${pageContext.request.contextPath}/assets/js/animations.js?v=20260924_v1"></script>
</body>
</html>