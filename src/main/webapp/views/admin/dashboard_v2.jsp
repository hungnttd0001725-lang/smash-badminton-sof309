<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Cyber V2 Executive Dashboard & Báo Cáo Doanh Thu - Badminton Shop Pro">
    <title>Cyber V2 Dashboard Quản Trị & Báo Cáo - Badminton Shop Pro</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    
    <!-- Bootstrap 5.3.3 CSS & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" crossorigin="anonymous">
    
    <!-- Google Fonts: Inter, Plus Jakarta Sans, Outfit & JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=JetBrains+Mono:wght@400;500;600;700;800&family=Outfit:wght@600;700;800;900&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Enterprise Style System -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/animations.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/components.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
    
    <style>
        :root {
            --cyber-space: #060911;
            --cyber-surface: rgba(15, 23, 42, 0.75);
            --cyber-border: rgba(255, 255, 255, 0.08);
            --neon-green: #22c55e;
            --neon-cyan: #06b6d4;
            --neon-amber: #f59e0b;
            --neon-rose: #f43f5e;
            --neon-indigo: #6366f1;
        }

        body.cyber-v2-body {
            background-color: #060911 !important;
            color: #f8fafc !important;
            font-family: 'Plus Jakarta Sans', 'Inter', system-ui, sans-serif;
            overflow-x: hidden;
            width: 100% !important;
            max-width: 100% !important;
        }

        .admin-shell {
            display: flex;
            width: 100% !important;
            max-width: 100vw !important;
            min-height: 100vh;
            background: #060911;
            position: relative;
            box-sizing: border-box;
            overflow-x: hidden;
        }

        @media (min-width: 992px) {
            .admin-sidebar {
                position: fixed !important;
                top: 0 !important;
                bottom: 0 !important;
                left: 0 !important;
                width: 260px !important;
                min-width: 260px !important;
                max-width: 260px !important;
                height: 100vh !important;
                max-height: 100vh !important;
                overflow-y: auto !important;
                overflow-x: hidden !important;
                z-index: 1030 !important;
                box-shadow: 4px 0 25px rgba(0, 0, 0, 0.4) !important;
            }

            .admin-main-wrap {
                margin-left: 260px !important;
                width: calc(100% - 260px) !important;
                max-width: calc(100% - 260px) !important;
                min-width: 0 !important;
                min-height: 100vh !important;
                display: flex !important;
                flex-direction: column !important;
                box-sizing: border-box !important;
                flex: 1 1 auto !important;
            }
        }

        .navbar-admin-vip {
            position: sticky !important;
            top: 0 !important;
            z-index: 1025 !important;
            width: 100% !important;
            background: rgba(11, 18, 33, 0.96) !important;
            backdrop-filter: blur(20px) !important;
            -webkit-backdrop-filter: blur(20px) !important;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4) !important;
        }

        .admin-main-content {
            flex: 1 0 auto;
            width: 100% !important;
            max-width: 100% !important;
            padding: clamp(1rem, 2.5vw, 2.5rem) !important;
            box-sizing: border-box;
        }

        /* Cyber Glass Cards */
        .cyber-card {
            background: rgba(15, 23, 42, 0.8) !important;
            backdrop-filter: blur(20px) !important;
            -webkit-backdrop-filter: blur(20px) !important;
            border: 1px solid rgba(255, 255, 255, 0.08) !important;
            border-radius: 20px !important;
            overflow: hidden;
            transition: all 0.28s cubic-bezier(0.16, 1, 0.3, 1);
            box-shadow: 0 10px 30px -10px rgba(0, 0, 0, 0.6) !important;
        }
        .cyber-card:hover {
            border-color: rgba(34, 197, 94, 0.35) !important;
            box-shadow: 0 15px 35px -8px rgba(0, 0, 0, 0.7), 0 0 20px rgba(34, 197, 94, 0.15) !important;
            transform: translateY(-3px);
        }

        /* Stat KPI Cards V2 */
        .stat-card-v2 {
            border-radius: 20px;
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(16px);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            box-shadow: 0 12px 30px -8px rgba(0,0,0,0.5);
        }
        .stat-card-v2:hover {
            transform: translateY(-5px);
            box-shadow: 0 18px 40px -10px rgba(0,0,0,0.7);
        }
        .stat-card-v2.bg-emerald {
            background: linear-gradient(135deg, rgba(6, 78, 59, 0.85) 0%, rgba(15, 23, 42, 0.95) 100%);
            border-color: rgba(34, 197, 94, 0.35);
        }
        .stat-card-v2.bg-cyan {
            background: linear-gradient(135deg, rgba(14, 116, 144, 0.85) 0%, rgba(15, 23, 42, 0.95) 100%);
            border-color: rgba(6, 182, 212, 0.35);
        }
        .stat-card-v2.bg-indigo {
            background: linear-gradient(135deg, rgba(67, 56, 202, 0.85) 0%, rgba(15, 23, 42, 0.95) 100%);
            border-color: rgba(99, 102, 241, 0.35);
        }
        .stat-card-v2.bg-amber {
            background: linear-gradient(135deg, rgba(180, 83, 9, 0.85) 0%, rgba(15, 23, 42, 0.95) 100%);
            border-color: rgba(245, 158, 11, 0.35);
        }
        .stat-card-v2 .stat-icon-badge {
            width: 48px;
            height: 48px;
            border-radius: 14px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.4rem;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.15);
        }

        /* Filter Pills V2 */
        .filter-btn-v2 {
            border-radius: 9999px;
            padding: 0.45rem 1.15rem;
            font-size: 0.82rem;
            font-weight: 700;
            text-decoration: none !important;
            color: #94a3b8;
            background: rgba(15, 23, 42, 0.85);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.22s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .filter-btn-v2:hover {
            color: #ffffff;
            border-color: #22c55e;
            background: rgba(34, 197, 94, 0.12);
        }
        .filter-btn-v2.active {
            background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
            color: #042f1a !important;
            border-color: #22c55e;
            box-shadow: 0 4px 16px rgba(34, 197, 94, 0.4);
        }

        /* Cyber Table */
        .cyber-table {
            color: #f1f5f9 !important;
            margin-bottom: 0;
            background: transparent !important;
        }
        .cyber-table th {
            font-size: 0.74rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: #94a3b8;
            background: rgba(15, 23, 42, 0.95) !important;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
            padding: 1rem 1.25rem;
            white-space: nowrap !important;
        }
        .cyber-table td {
            padding: 1rem 1.25rem;
            vertical-align: middle;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            background: transparent !important;
            color: #f1f5f9;
        }
        .cyber-table tbody tr {
            transition: background 0.2s ease;
        }
        .cyber-table tbody tr:hover {
            background: rgba(255, 255, 255, 0.04) !important;
        }

        .font-mono {
            font-family: 'JetBrains Mono', monospace !important;
        }
    </style>
</head>
<body class="cyber-body cyber-v2-body">
<div class="admin-shell w-100">
    <!-- Admin Sidebar V2 -->
    <%@ include file="/views/layout/sidebar_admin_v2.jsp" %>
    
    <div class="admin-main-wrap">
        <!-- Admin Header V2 -->
        <%@ include file="/views/layout/admin_header_v2.jsp" %>
        
        <main class="admin-main-content">
            <!-- Cyber V2 Hero Cockpit Banner -->
            <div class="cyber-card p-4 mb-4 position-relative overflow-hidden" style="border: 1px solid rgba(34, 197, 94, 0.3) !important; background: linear-gradient(135deg, rgba(6, 78, 59, 0.4) 0%, rgba(15, 23, 42, 0.9) 100%) !important;">
                <div style="position: absolute; top: -50px; right: -50px; width: 220px; height: 220px; background: radial-gradient(circle, rgba(34, 197, 94, 0.2) 0%, transparent 70%); border-radius: 50%; pointer-events: none;"></div>
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 position-relative" style="z-index: 2;">
                    <div>
                        <div class="d-flex align-items-center gap-2 mb-2 flex-wrap">
                            <span class="badge rounded-pill px-3 py-1 font-mono fw-bold" style="background: rgba(34, 197, 94, 0.2); color: #22c55e; border: 1px solid rgba(34, 197, 94, 0.4); font-size: 0.76rem;">
                                <span class="d-inline-block rounded-circle bg-success me-1.5" style="width: 8px; height: 8px; box-shadow: 0 0 8px #22c55e;"></span>
                                CYBER V2 APEX COCKPIT &bull; REALTIME
                            </span>
                            <span class="badge rounded-pill px-3 py-1 text-white-50" style="background: rgba(255, 255, 255, 0.06); font-size: 0.76rem;">
                                <i class="bi bi-clock-history me-1 text-info"></i>Dữ liệu trực tiếp từ CSDL SQL Server
                            </span>
                        </div>
                        <h2 class="fw-black text-white mb-1" style="font-family: 'Outfit', sans-serif; letter-spacing: -0.5px; font-size: clamp(1.6rem, 2.8vw, 2.3rem);">
                            Executive Intelligence Dashboard <span style="background: linear-gradient(135deg, #22c55e, #06b6d4); -webkit-background-clip: text; background-clip: text; -webkit-text-fill-color: transparent;">(Phiên Bản V2)</span>
                        </h2>
                        <p class="text-white-50 mb-0 small">
                            Hệ thống báo cáo tài chính doanh thu, đo lường tốc độ bán lẻ và giám sát chuỗi tồn kho đa kênh theo chuẩn Quốc tế.
                        </p>
                    </div>

                    <!-- 2 Nút Hành Động Lớn Đồng Bộ Chuẩn V1 -->
                    <div class="d-flex align-items-center gap-2 flex-wrap position-relative" style="z-index: 2;">
                        <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-warning rounded-pill px-3.5 py-2 fw-bold text-dark d-inline-flex align-items-center gap-2 shadow-sm text-decoration-none" style="background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%); border: none;">
                            <i class="bi bi-bag-check-fill"></i> Quản Lý Đơn Hàng
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/export?type=revenue" class="btn btn-success rounded-pill px-3.5 py-2 fw-semibold text-white d-inline-flex align-items-center gap-2 shadow-sm text-decoration-none" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%); border: none;">
                            <i class="bi bi-file-earmark-spreadsheet-fill"></i> Xuất Báo Cáo
                        </a>
                    </div>
                </div>
            </div>

            <!-- Date Filter Bar Cyber V2 (Đồng bộ đầy đủ nút lọc & form khoảng ngày tùy chỉnh) -->
            <div class="cyber-card p-3 mb-4">
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                    <div class="d-flex flex-wrap align-items-center gap-2">
                        <span class="text-white-50 small fw-bold text-uppercase me-1"><i class="bi bi-funnel me-1 text-success"></i>Kỳ báo cáo:</span>
                        <c:set var="curF" value="${not empty currentFilter ? currentFilter : '30days'}" />
                        <a href="${pageContext.request.contextPath}/admin/dashboard/V2?filter=today" class="filter-btn-v2 ${curF == 'today' ? 'active' : ''}">
                            <i class="bi bi-calendar-day"></i>Hôm nay
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard/V2?filter=yesterday" class="filter-btn-v2 ${curF == 'yesterday' ? 'active' : ''}">
                            <i class="bi bi-calendar-minus"></i>Hôm qua
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard/V2?filter=7days" class="filter-btn-v2 ${curF == '7days' ? 'active' : ''}">
                            <i class="bi bi-calendar-week"></i>7 ngày qua
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard/V2?filter=30days" class="filter-btn-v2 ${curF == '30days' ? 'active' : ''}">
                            <i class="bi bi-calendar-month"></i>30 ngày qua
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard/V2?filter=thismonth" class="filter-btn-v2 ${curF == 'thismonth' ? 'active' : ''}">
                            <i class="bi bi-calendar3"></i>Tháng này
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/dashboard/V2?filter=all" class="filter-btn-v2 ${curF == 'all' ? 'active' : ''}">
                            <i class="bi bi-infinity"></i>Tất cả
                        </a>
                    </div>

                    <!-- Custom Date Range Form Cyber Dark -->
                    <form action="${pageContext.request.contextPath}/admin/dashboard/V2" method="GET" class="d-flex align-items-center gap-2 m-0 flex-wrap">
                        <input type="hidden" name="filter" value="custom"/>
                        <div class="input-group input-group-sm" style="max-width: 170px;">
                            <span class="input-group-text border-0" style="background: rgba(255, 255, 255, 0.08); color: #94a3b8;"><i class="bi bi-calendar3"></i></span>
                            <input type="date" name="startDate" value="${fn:escapeXml(startDate)}" class="form-control form-control-sm border-0 font-mono" required style="background: rgba(255, 255, 255, 0.06); color: #ffffff;" title="Từ ngày"/>
                        </div>
                        <span class="text-white-50 small">đến</span>
                        <div class="input-group input-group-sm" style="max-width: 150px;">
                            <input type="date" name="endDate" value="${fn:escapeXml(endDate)}" class="form-control form-control-sm border-0 font-mono rounded-3" required style="background: rgba(255, 255, 255, 0.06); color: #ffffff;" title="Đến ngày"/>
                        </div>
                        <button type="submit" class="btn btn-sm btn-success rounded-3 px-3 fw-bold d-inline-flex align-items-center gap-1 shadow-sm">
                            <i class="bi bi-search"></i> Lọc
                        </button>
                    </form>
                </div>
            </div>

            <!-- 4 Metric KPI Cards V2 (Đồng bộ số liệu 100% với V1 theo phong cách Cyber Glassmorphism) -->
            <div class="row g-3 mb-4">
                <!-- 1. DOANH THU THUẦN -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card-v2 bg-emerald h-100">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <span class="text-white-50 text-uppercase fw-bold font-mono" style="font-size: 0.76rem; letter-spacing: 1px;">Tổng Doanh Thu (Thuần)</span>
                            <div class="stat-icon-badge text-success"><i class="bi bi-cash-stack"></i></div>
                        </div>
                        <div class="h3 fw-bold text-white mb-1 font-mono">
                            <fmt:formatNumber value="${empty stats.TongDoanhThu ? 0 : stats.TongDoanhThu}" type="number" maxFractionDigits="0"/>&nbsp;<span class="fs-6 fw-normal text-white-50">đồng</span>
                        </div>
                        <div class="d-flex align-items-center gap-1.5 text-success small fw-semibold">
                            <i class="bi bi-arrow-up-right-circle-fill"></i>
                            <span>Đơn hàng Hoàn thành</span>
                        </div>
                    </div>
                </div>

                <!-- 2. ĐƠN HOÀN THÀNH -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card-v2 bg-cyan h-100">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <span class="text-white-50 text-uppercase fw-bold font-mono" style="font-size: 0.76rem; letter-spacing: 1px;">Tổng Đơn Hàng (Hoàn Thành)</span>
                            <div class="stat-icon-badge text-info"><i class="bi bi-bag-check-fill"></i></div>
                        </div>
                        <div class="h3 fw-bold text-white mb-1 font-mono">
                            <fmt:formatNumber value="${empty stats.DonHoanThanh ? 0 : stats.DonHoanThanh}" type="number"/>&nbsp;<span class="fs-6 fw-normal text-white-50">/ ${empty stats.TongDonHang ? 0 : stats.TongDonHang} đơn</span>
                        </div>
                        <div class="d-flex align-items-center gap-1.5 text-info small fw-semibold">
                            <i class="bi bi-check2-circle"></i>
                            <span>Tỷ lệ thành công</span>
                        </div>
                    </div>
                </div>

                <!-- 3. GIÁ TRỊ TB / ĐƠN (AOV) -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card-v2 bg-amber h-100">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <span class="text-white-50 text-uppercase fw-bold font-mono" style="font-size: 0.76rem; letter-spacing: 1px;">Giá Trị TB / Đơn (AOV)</span>
                            <div class="stat-icon-badge text-warning"><i class="bi bi-bar-chart-line-fill"></i></div>
                        </div>
                        <div class="h3 fw-bold text-white mb-1 font-mono">
                            <fmt:formatNumber value="${empty stats.GiaTriDonTrungBinh ? 0 : stats.GiaTriDonTrungBinh}" type="number" maxFractionDigits="0"/>&nbsp;<span class="fs-6 fw-normal text-white-50">đồng</span>
                        </div>
                        <div class="d-flex align-items-center gap-1.5 text-warning small fw-semibold">
                            <i class="bi bi-receipt"></i>
                            <span>Average Order Value</span>
                        </div>
                    </div>
                </div>

                <!-- 4. KHÁCH MỚI & TỒN KHO -->
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card-v2 bg-indigo h-100">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <span class="text-white-50 text-uppercase fw-bold font-mono" style="font-size: 0.76rem; letter-spacing: 1px;">Khách Hàng &amp; Mặt Hàng Tồn Kho</span>
                            <div class="stat-icon-badge" style="color: #a5b4fc;"><i class="bi bi-people-fill"></i></div>
                        </div>
                        <div class="h3 fw-bold text-white mb-1 font-mono">
                            +<fmt:formatNumber value="${empty stats.TongKhachHangMoi ? 0 : stats.TongKhachHangMoi}" type="number"/>&nbsp;<span class="fs-6 fw-normal text-white-50">khách mới (${empty stats.TongKhachHang ? 0 : stats.TongKhachHang} KH &bull; ${empty stats.TongSanPham ? 0 : stats.TongSanPham} SP)</span>
                        </div>
                        <div class="d-flex align-items-center gap-1.5 small fw-semibold">
                            <c:choose>
                                <c:when test="${stats.SoLuongTonThap > 0}">
                                    <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(245, 158, 11, 0.25); color: #f59e0b; border: 1px solid rgba(245, 158, 11, 0.4);"><i class="bi bi-exclamation-triangle-fill me-1"></i>${stats.SoLuongTonThap} SP sắp hết</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="text-success"><i class="bi bi-shield-check me-1"></i>Tồn kho an toàn</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Khối Chi Tiết Đơn Hàng Theo 5 Trạng Thái Trong Kỳ (Cyber V2) -->
            <div class="cyber-card p-4 mb-4">
                <div class="d-flex justify-content-between align-items-center mb-3 pb-2 border-bottom border-white-subtle">
                    <h6 class="mb-0 fw-bold text-white"><i class="bi bi-list-check text-success me-2"></i>Chi Tiết Đơn Hàng Theo Trạng Thái Trong Kỳ</h6>
                    <span class="badge rounded-pill px-3 py-1.5 font-mono" style="background: rgba(255,255,255,0.08); color: #cbd5e1; border: 1px solid rgba(255,255,255,0.1);">Tổng: ${empty stats.TongDonHang ? 0 : stats.TongDonHang} đơn</span>
                </div>
                <div class="row g-3">
                    <div class="col-6 col-md col-xl">
                        <div class="text-center p-3 rounded-4" style="background: rgba(245, 158, 11, 0.1); border: 1px solid rgba(245, 158, 11, 0.3);">
                            <div class="fw-bold mb-1 font-mono" style="font-size: 1.65rem; color: #f59e0b;">${empty stats.DonChoXacNhan ? 0 : stats.DonChoXacNhan}</div>
                            <div class="text-white-50 fw-semibold" style="font-size: 0.8rem;"><i class="bi bi-clock-history me-1 text-warning"></i>Chờ xác nhận</div>
                        </div>
                    </div>
                    <div class="col-6 col-md col-xl">
                        <div class="text-center p-3 rounded-4" style="background: rgba(6, 182, 212, 0.1); border: 1px solid rgba(6, 182, 212, 0.3);">
                            <div class="fw-bold mb-1 font-mono" style="font-size: 1.65rem; color: #06b6d4;">${empty stats.DonDangXuLy ? 0 : stats.DonDangXuLy}</div>
                            <div class="text-white-50 fw-semibold" style="font-size: 0.8rem;"><i class="bi bi-gear-fill me-1 text-info"></i>Đang xử lý</div>
                        </div>
                    </div>
                    <div class="col-6 col-md col-xl">
                        <div class="text-center p-3 rounded-4" style="background: rgba(99, 102, 241, 0.1); border: 1px solid rgba(99, 102, 241, 0.3);">
                            <div class="fw-bold mb-1 font-mono" style="font-size: 1.65rem; color: #818cf8;">${empty stats.DonDangGiao ? 0 : stats.DonDangGiao}</div>
                            <div class="text-white-50 fw-semibold" style="font-size: 0.8rem;"><i class="bi bi-truck me-1" style="color: #a5b4fc;"></i>Đang giao hàng</div>
                        </div>
                    </div>
                    <div class="col-6 col-md col-xl">
                        <div class="text-center p-3 rounded-4" style="background: rgba(34, 197, 94, 0.1); border: 1px solid rgba(34, 197, 94, 0.3);">
                            <div class="fw-bold mb-1 font-mono" style="font-size: 1.65rem; color: #22c55e;">${empty stats.DonHoanThanh ? 0 : stats.DonHoanThanh}</div>
                            <div class="text-white-50 fw-semibold" style="font-size: 0.8rem;"><i class="bi bi-check2-circle me-1 text-success"></i>Hoàn thành</div>
                        </div>
                    </div>
                    <div class="col-6 col-md col-xl">
                        <div class="text-center p-3 rounded-4" style="background: rgba(244, 63, 94, 0.1); border: 1px solid rgba(244, 63, 94, 0.3);">
                            <div class="fw-bold mb-1 font-mono" style="font-size: 1.65rem; color: #f43f5e;">${empty stats.DonDaHuy ? 0 : stats.DonDaHuy}</div>
                            <div class="text-white-50 fw-semibold" style="font-size: 0.8rem;"><i class="bi bi-x-circle me-1" style="color: #fb7185;"></i>Đã hủy</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Charts Row (Revenue Line & Doughnut Status) -->
            <div class="row g-3 mb-4">
                <!-- Line Chart: Doanh thu -->
                <div class="col-xl-8 col-lg-12">
                    <div class="cyber-card p-4 h-100">
                        <div class="d-flex justify-content-between align-items-center mb-3 pb-3 border-bottom border-white-subtle">
                            <div>
                                <h5 class="fw-bold text-white mb-0">
                                    <i class="bi bi-graph-up-arrow text-success me-2"></i>Biểu Đồ Xu Hướng Doanh Thu (VNĐ)
                                </h5>
                                <small class="text-white-50">Tuyến dữ liệu bán hàng thời gian thực</small>
                            </div>
                            <span class="badge rounded-pill bg-success-subtle text-success px-3 py-1 font-mono">LIVE CHART</span>
                        </div>
                        <div style="position: relative; height: 320px; width: 100%;">
                            <canvas id="revenueTrendChart"></canvas>
                        </div>
                    </div>
                </div>

                <!-- Doughnut Chart: Trạng thái đơn -->
                <div class="col-xl-4 col-lg-12">
                    <div class="cyber-card p-4 h-100">
                        <div class="d-flex justify-content-between align-items-center mb-3 pb-3 border-bottom border-white-subtle">
                            <div>
                                <h5 class="fw-bold text-white mb-0">
                                    <i class="bi bi-pie-chart-fill text-info me-2"></i>Cơ Cấu Trạng Thái Đơn
                                </h5>
                                <small class="text-white-50">Tỷ trọng các nhóm đơn hàng</small>
                            </div>
                        </div>
                        <div style="position: relative; height: 320px; width: 100%;">
                            <canvas id="orderStatusChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tables Row: Top Best Sellers & Low Stock Alerts -->
            <div class="row g-3 mb-4">
                <!-- Top 5 Best-Selling Products -->
                <div class="col-xl-6 col-lg-12">
                    <div class="cyber-card p-0 h-100">
                        <div class="p-3.5 px-4 d-flex justify-content-between align-items-center border-bottom border-white-subtle" style="background: rgba(15, 23, 42, 0.95);">
                            <h6 class="fw-bold text-white mb-0">
                                <i class="bi bi-trophy-fill text-warning me-2"></i>Top 5 Sản Phẩm Bán Chạy Nhất
                            </h6>
                            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-sm btn-outline-success rounded-pill px-3 py-1 text-nowrap" style="font-size: 0.78rem;">
                                Xem tất cả <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                        <div class="table-responsive">
                            <table class="table cyber-table align-middle">
                                <thead>
                                    <tr>
                                        <th class="ps-4">Hạng</th>
                                        <th>Sản Phẩm</th>
                                        <th class="text-center">Đã Bán</th>
                                        <th class="text-end pe-4">Tổng Thu</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty topProducts}">
                                            <c:forEach var="tp" items="${topProducts}" varStatus="loop">
                                                <tr>
                                                    <td class="ps-4">
                                                        <span class="badge rounded-circle ${loop.index == 0 ? 'bg-warning text-dark' : (loop.index == 1 ? 'bg-info text-dark' : (loop.index == 2 ? 'bg-secondary text-white' : 'bg-dark text-white-50'))}" style="width: 28px; height: 28px; display: inline-flex; align-items: center; justify-content: center; font-weight: 800;">
                                                            #${loop.index + 1}
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-white text-truncate" style="max-width: 240px;" title="${fn:escapeXml(tp.TenSanPham)}">
                                                            ${fn:escapeXml(tp.TenSanPham)}
                                                        </div>
                                                        <small class="text-white-50">Mã: #${tp.MaSanPham}</small>
                                                    </td>
                                                    <td class="text-center font-mono fw-bold text-info">
                                                        ${tp.SoLuongBan}
                                                    </td>
                                                    <td class="text-end pe-4 font-mono fw-bold text-success text-nowrap">
                                                        <fmt:formatNumber value="${tp.DoanhThu}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="4" class="text-center text-white-50 py-4">Chưa có dữ liệu thống kê sản phẩm</td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Low Stock Alert -->
                <div class="col-xl-6 col-lg-12">
                    <div class="cyber-card p-0 h-100">
                        <div class="p-3.5 px-4 d-flex justify-content-between align-items-center border-bottom border-white-subtle" style="background: rgba(15, 23, 42, 0.95);">
                            <h6 class="fw-bold text-white mb-0">
                                <i class="bi bi-shield-exclamation text-danger me-2"></i>Cảnh Báo Tồn Kho Thấp (&lt; 10 SP)
                            </h6>
                            <a href="${pageContext.request.contextPath}/admin/inventory" class="btn btn-sm btn-outline-warning rounded-pill px-3 py-1 text-nowrap" style="font-size: 0.78rem;">
                                Nhập kho ngay <i class="bi bi-box-arrow-in-down ms-1"></i>
                            </a>
                        </div>
                        <div class="table-responsive">
                            <table class="table cyber-table align-middle">
                                <thead>
                                    <tr>
                                        <th class="ps-4">Mã</th>
                                        <th>Tên Sản Phẩm</th>
                                        <th class="text-center">Tồn Kho</th>
                                        <th class="text-end pe-4">Thao Tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty lowStockProducts}">
                                            <c:forEach var="ls" items="${lowStockProducts}">
                                                <tr>
                                                    <td class="ps-4 font-mono text-white-50">#${ls.MaSanPham}</td>
                                                    <td>
                                                        <div class="fw-semibold text-white text-truncate" style="max-width: 220px;" title="${fn:escapeXml(ls.TenSanPham)}">
                                                            ${fn:escapeXml(ls.TenSanPham)}
                                                        </div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span class="badge rounded-pill bg-danger-subtle text-danger font-mono fw-bold px-2.5 py-1">
                                                            ${ls.SoLuongTon} còn lại
                                                        </span>
                                                    </td>
                                                    <td class="text-end pe-4">
                                                        <a href="${pageContext.request.contextPath}/admin/inventory" class="btn btn-sm btn-outline-light rounded-pill px-3 py-1 text-nowrap" style="font-size: 0.75rem;">
                                                            <i class="bi bi-boxes me-1"></i>Kiểm Tra Kho
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="4" class="text-center text-success py-4">
                                                    <i class="bi bi-check-circle me-1"></i>Tất cả mặt hàng đều đảm bảo mức tồn an toàn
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

            <!-- Recent Orders Table Full Width -->
            <div class="cyber-card p-0 mb-4">
                <div class="p-3.5 px-4 d-flex justify-content-between align-items-center border-bottom border-white-subtle" style="background: rgba(15, 23, 42, 0.95);">
                    <h6 class="fw-bold text-white mb-0">
                        <i class="bi bi-clock-history text-info me-2"></i>Đơn Hàng Gần Đây Cần Xử Lý
                    </h6>
                    <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-sm btn-outline-info rounded-pill px-3 py-1 text-nowrap" style="font-size: 0.78rem;">
                        Quản lý toàn bộ đơn <i class="bi bi-arrow-right ms-1"></i>
                    </a>
                </div>
                <div class="table-responsive">
                    <table class="table cyber-table align-middle">
                        <thead>
                            <tr>
                                <th class="ps-4">Mã Đơn</th>
                                <th>Khách Hàng</th>
                                <th>Ngày Đặt</th>
                                <th class="text-end">Tổng Tiền</th>
                                <th class="text-center">Trạng Thái</th>
                                <th class="text-end pe-4">Chi Tiết</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty recentOrders}">
                                    <c:forEach var="ro" items="${recentOrders}">
                                        <tr>
                                            <td class="ps-4 font-mono fw-bold text-info">#${ro.MaDonHang}</td>
                                            <td>
                                                <div class="fw-bold text-white">${fn:escapeXml(ro.HoTen)}</div>
                                                <small class="text-white-50">${fn:escapeXml(ro.SoDienThoai)}</small>
                                            </td>
                                            <td>
                                                <span class="small font-mono text-white-50">
                                                    <fmt:formatDate value="${ro.NgayDat}" pattern="dd/MM/yyyy HH:mm"/>
                                                </span>
                                            </td>
                                            <td class="text-end font-mono fw-bold text-success text-nowrap">
                                                <fmt:formatNumber value="${ro.TongTien}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                            </td>
                                            <td class="text-center">
                                                <span class="badge rounded-pill ${ro.TrangThai == 'Đã giao' || ro.TrangThai == 'Hoàn thành' ? 'bg-success text-white' : (ro.TrangThai == 'Đã hủy' ? 'bg-danger text-white' : 'bg-warning text-dark')} px-2.5 py-1">
                                                    ${ro.TrangThai}
                                                </span>
                                            </td>
                                            <td class="text-end pe-4">
                                                <a href="${pageContext.request.contextPath}/admin/orders?action=detail&id=${ro.MaDonHang}" class="btn btn-sm btn-outline-light rounded-pill px-3 py-1" style="font-size: 0.75rem;">
                                                    Xem <i class="bi bi-eye ms-1"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="6" class="text-center text-white-50 py-4">Chưa có đơn hàng nào trong danh sách gần đây</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Payment & Invoice Summary Row -->
            <div class="row g-3 mb-4">
                <!-- Payment methods -->
                <div class="col-xl-6 col-md-12">
                    <div class="cyber-card p-4 h-100">
                        <div class="d-flex align-items-center gap-2 mb-3 pb-2 border-bottom border-white-subtle">
                            <i class="bi bi-wallet2 text-success fs-5"></i>
                            <h6 class="fw-bold text-white mb-0">Thanh Toán Theo Cổng Giao Dịch</h6>
                        </div>
                        <div class="table-responsive">
                            <table class="table cyber-table align-middle">
                                <thead>
                                    <tr>
                                        <th>Phương Thức</th>
                                        <th class="text-center">Tổng Đơn</th>
                                        <th class="text-center">Đã Thu</th>
                                        <th class="text-end pe-3">Tổng Tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="pay" items="${paymentStats}">
                                        <tr>
                                            <td class="fw-semibold text-white">${pay.PhuongThuc}</td>
                                            <td class="text-center font-mono text-white-50">${pay.SoDon}</td>
                                            <td class="text-center"><span class="badge rounded-pill bg-success-subtle text-success font-mono">${pay.SoDonDaThanhToan}</span></td>
                                            <td class="text-end pe-3 font-mono fw-bold text-success"><fmt:formatNumber value="${pay.TongGiaTri}" type="number"/> đồng</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Coupon & Invoices -->
                <div class="col-xl-6 col-md-12">
                    <div class="cyber-card p-4 h-100">
                        <div class="d-flex align-items-center gap-2 mb-3 pb-2 border-bottom border-white-subtle">
                            <i class="bi bi-receipt-cutoff text-info fs-5"></i>
                            <h6 class="fw-bold text-white mb-0">Khuyến Mãi &amp; Hóa Đơn Điện Tử</h6>
                        </div>
                        <div class="row g-3">
                            <div class="col-sm-6">
                                <div class="p-3 rounded-4" style="background: rgba(245, 158, 11, 0.08); border: 1px solid rgba(245, 158, 11, 0.2);">
                                    <div class="small fw-bold text-warning text-uppercase mb-1"><i class="bi bi-ticket-perforated me-1"></i>Coupon Áp Dụng</div>
                                    <div class="h5 fw-bold text-white font-mono mb-1">${couponStats.SoDonCoCoupon} đơn hàng</div>
                                    <div class="small text-white-50">Tiết kiệm KH: <span class="text-warning font-mono fw-bold"><fmt:formatNumber value="${couponStats.TongTienGiam}" type="number"/> đồng</span></div>
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="p-3 rounded-4" style="background: rgba(6, 182, 212, 0.08); border: 1px solid rgba(6, 182, 212, 0.2);">
                                    <div class="small fw-bold text-info text-uppercase mb-1"><i class="bi bi-file-earmark-text me-1"></i>Hóa Đơn Thuế</div>
                                    <div class="h5 fw-bold text-white font-mono mb-1">${invoiceStats.TongHoaDon} hóa đơn</div>
                                    <div class="small text-white-50">Tổng giá trị: <span class="text-info font-mono fw-bold"><fmt:formatNumber value="${invoiceStats.TongGiaTriHoaDon}" type="number"/> đồng</span></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        
        <!-- Footer V2 at bottom -->
        <jsp:include page="/views/layout/footer_v2.jsp" />
    </div>
</div>

<!-- Bootstrap 5 JS & Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js" crossorigin="anonymous"></script>

<!-- Live Chart Scripts -->
<script>
(function() {
    'use strict';

    var _statChoXacNhan = parseInt('<c:out value="${empty stats.DonChoXacNhan ? 0 : stats.DonChoXacNhan}"/>') || 0;
    var _statDangXuLy   = parseInt('<c:out value="${empty stats.DonDangXuLy ? 0 : stats.DonDangXuLy}"/>') || 0;
    var _statDangGiao   = parseInt('<c:out value="${empty stats.DonDangGiao ? 0 : stats.DonDangGiao}"/>') || 0;
    var _statHoanThanh  = parseInt('<c:out value="${empty stats.DonHoanThanh ? 0 : stats.DonHoanThanh}"/>') || 0;
    var _statDaHuy      = parseInt('<c:out value="${empty stats.DonDaHuy ? 0 : stats.DonDaHuy}"/>') || 0;

    var _revLabels = [];
    var _revValues = [];

    <c:forEach var="row" items="${revenueOverTime}">
        _revLabels.push('<c:out value="${row.ThoiGian}"/>');
        _revValues.push(parseFloat('<c:out value="${row.DoanhThu}"/>') || 0);
    </c:forEach>

    // 1. Revenue Line Chart (Cyber Theme)
    var ctxLine = document.getElementById('revenueTrendChart');
    if (ctxLine) {
        var grad = ctxLine.getContext('2d').createLinearGradient(0, 0, 0, 300);
        grad.addColorStop(0, 'rgba(34, 197, 94, 0.45)');
        grad.addColorStop(1, 'rgba(34, 197, 94, 0.0)');

        new Chart(ctxLine.getContext('2d'), {
            type: 'line',
            data: {
                labels: _revLabels.length > 0 ? _revLabels : ['Kỳ trước', 'Hiện tại'],
                datasets: [{
                    label: 'Doanh thu',
                    data: _revValues.length > 0 ? _revValues : [0, 0],
                    borderColor: '#22c55e',
                    backgroundColor: grad,
                    borderWidth: 3,
                    fill: true,
                    tension: 0.38,
                    pointBackgroundColor: '#22c55e',
                    pointBorderColor: '#060911',
                    pointBorderWidth: 2,
                    pointRadius: 4,
                    pointHoverRadius: 7
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    x: {
                        grid: { color: 'rgba(255, 255, 255, 0.05)' },
                        ticks: { color: '#94a3b8', font: { family: 'JetBrains Mono', size: 11 } }
                    },
                    y: {
                        beginAtZero: true,
                        grid: { color: 'rgba(255, 255, 255, 0.05)' },
                        ticks: {
                            color: '#94a3b8',
                            font: { family: 'JetBrains Mono', size: 11 },
                            callback: function(v) {
                                return v >= 1e6 ? (v/1e6).toFixed(1)+'M' : v >= 1e3 ? (v/1e3).toFixed(0)+'K' : v;
                            }
                        }
                    }
                },
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        backgroundColor: 'rgba(15, 23, 42, 0.95)',
                        borderColor: 'rgba(34, 197, 94, 0.4)',
                        borderWidth: 1,
                        titleColor: '#ffffff',
                        bodyColor: '#22c55e',
                        callbacks: {
                            label: function(c) {
                                return ' Doanh thu: ' + Number(c.parsed.y).toLocaleString('vi-VN') + ' ₫';
                            }
                        }
                    }
                }
            }
        });
    }

    // 2. Order Status Doughnut Chart (Cyber Theme)
    var ctxPie = document.getElementById('orderStatusChart');
    if (ctxPie) {
        new Chart(ctxPie.getContext('2d'), {
            type: 'doughnut',
            data: {
                labels: ['Chờ xác nhận', 'Đang xử lý', 'Đang giao', 'Hoàn thành', 'Đã hủy'],
                datasets: [{
                    data: [_statChoXacNhan, _statDangXuLy, _statDangGiao, _statHoanThanh, _statDaHuy],
                    backgroundColor: ['#f59e0b', '#06b6d4', '#6366f1', '#22c55e', '#f43f5e'],
                    borderColor: '#060911',
                    borderWidth: 3,
                    hoverOffset: 6
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '72%',
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            color: '#94a3b8',
                            font: { family: 'Plus Jakarta Sans', size: 11 },
                            padding: 12,
                            usePointStyle: true
                        }
                    }
                }
            }
        });
    }
})();
</script>

<!-- Floating AI Copilot Trigger VIP (Cyber V2) -->
<button class="btn btn-success rounded-pill px-3.5 py-2 fw-bold d-inline-flex align-items-center gap-2 shadow-lg"
        style="position: fixed; bottom: 25px; right: 25px; z-index: 1045; background: linear-gradient(135deg, #10b981 0%, #059669 100%); border: 2px solid rgba(255,255,255,0.25); box-shadow: 0 8px 30px rgba(16, 185, 129, 0.5) !important;"
        onclick="alert('Trợ lý AI Copilot đang trực tuyến sẵn sàng hỗ trợ phân tích dữ liệu bán hàng!');"
        title="Trợ lý AI Copilot">
    <i class="bi bi-robot fs-5"></i>
    <span>Hỏi AI Copilot</span>
</button>

<div class="vibe-floating-dock shadow-lg d-none" role="navigation" aria-label="Quick Action Dock"></div>
</body>
</html>
