<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.javaweb.utils.SellerConfig" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Hóa Đơn Điện Tử - BADMINTONSHOP Admin VIP Pro</title>
    <!-- Bootstrap 5.3.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <!-- Google Fonts Plus Jakarta Sans & Outfit & JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Admin Premium CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">

    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
            --primary-gradient: linear-gradient(135deg, #059669 0%, #10b981 50%, #047857 100%);
            --success-gradient: linear-gradient(135deg, #059669 0%, #10b981 100%);
            --info-gradient: linear-gradient(135deg, #0284c7 0%, #06b6d4 100%);
            --danger-gradient: linear-gradient(135deg, #dc2626 0%, #f43f5e 100%);
            --warning-gradient: linear-gradient(135deg, #d97706 0%, #f59e0b 100%);
            --card-glass: rgba(255, 255, 255, 0.98);
            --border-glow: rgba(5, 150, 105, 0.18);
            --bg-body: #f1f5f9;
        }

        body {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            background: #060911;
            color: #f8fafc;
            letter-spacing: -0.01em;
            -webkit-font-smoothing: antialiased;
            min-height: 100vh;
        }

        .heading-font {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
        }

        .font-mono {
            font-family: 'JetBrains Mono', monospace;
        }

        /* Thẻ Card Glass Premier */
        .card-apex {
            border: 1px solid rgba(226, 232, 240, 0.8);
            border-radius: 24px;
            box-shadow: 0 10px 30px -5px rgba(15, 23, 42, 0.04), 0 0 0 1px rgba(255, 255, 255, 0.8) inset;
            background: var(--card-glass);
            backdrop-filter: blur(20px);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
        }

        .card-apex:hover {
            box-shadow: 0 20px 40px -10px rgba(5, 150, 105, 0.12);
            border-color: rgba(5, 150, 105, 0.3);
        }

        /* Thẻ Thống Kê KPI Pro Glow */
        .stat-apex {
            position: relative;
            overflow: hidden;
            border-radius: 20px;
            border: 1px solid rgba(226, 232, 240, 0.8);
            background: rgba(15, 23, 42, 0.9);
            box-shadow: 0 8px 25px -6px rgba(15, 23, 42, 0.05);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .stat-apex:hover {
            transform: translateY(-5px);
            box-shadow: 0 18px 38px -8px rgba(5, 150, 105, 0.18);
            border-color: #059669;
        }

        .stat-icon-wrapper {
            width: 52px;
            height: 52px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: transform 0.3s ease;
        }

        .stat-apex:hover .stat-icon-wrapper {
            transform: scale(1.1) rotate(4deg);
        }

        /* Form Controls Glow VIP */
        .form-control, .form-select {
            border: 1.5px solid #e2e8f0;
            padding: 0.75rem 1.15rem;
            font-size: 0.92rem;
            color: #f8fafc;
            background-color: rgba(15, 23, 42, 0.9);
            border-radius: 14px;
            transition: all 0.25s ease;
            font-weight: 600;
        }

        .form-control:focus, .form-select:focus {
            border-color: #059669;
            box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.14);
            background-color: rgba(15, 23, 42, 0.9);
        }

        .input-group-text {
            border: 1.5px solid #e2e8f0;
            border-right: none;
            background-color: rgba(15, 23, 42, 0.9);
            border-radius: 14px 0 0 14px;
        }

        /* Bảng Dữ Liệu VIP Apex */
        .table-apex th { 
            font-size: 0.75rem; 
            text-transform: uppercase; 
            letter-spacing: 0.08em; 
            font-weight: 800;
            color: #475569;
            background: #060911;
            border-bottom: 2px solid #e2e8f0;
            padding: 1.1rem 1rem;
        }

        .table-apex td {
            font-size: 0.9rem;
            vertical-align: middle;
            padding: 1.1rem 1rem;
            border-bottom: 1px solid #f1f5f9;
            color: #1e293b;
            font-weight: 500;
        }

        .table-hover > tbody > tr {
            transition: background-color 0.2s ease, transform 0.2s ease;
        }

        .table-hover > tbody > tr:hover {
            background-color: rgba(5, 150, 105, 0.03) !important;
        }

        /* Nút Action Icon Cao Cấp */
        .action-icon-btn {
            width: 38px;
            height: 38px;
            border-radius: 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #e2e8f0;
            background: rgba(15, 23, 42, 0.9);
            transition: all 0.2s ease;
            cursor: pointer;
            text-decoration: none;
        }

        .action-icon-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
        }

        .action-icon-btn.text-primary:hover { background: #0284c7; color: #ffffff !important; border-color: #0284c7; }
        .action-icon-btn.text-success:hover { background: #059669; color: #ffffff !important; border-color: #059669; }
        .action-icon-btn.text-warning:hover { background: #d97706; color: #ffffff !important; border-color: #d97706; }
        .action-icon-btn.text-danger:hover { background: #dc2626; color: #ffffff !important; border-color: #dc2626; }

        .badge-apex {
            font-size: 0.75rem;
            font-weight: 800;
            padding: 0.45rem 0.9rem;
            border-radius: 10px;
            letter-spacing: 0.03em;
        }

        /* Custom Modal Theme */
        .modal-content {
            border-radius: 28px !important;
            border: 1px solid rgba(226, 232, 240, 0.9);
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.25);
        }

        .card-seller {
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid rgba(5, 150, 105, 0.25) !important;
            border-left: 4px solid #059669 !important;
            border-radius: 16px;
            box-shadow: 0 6px 16px -4px rgba(5, 150, 105, 0.06);
        }

        .card-buyer {
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid rgba(2, 132, 199, 0.25) !important;
            border-left: 4px solid #0284c7 !important;
            border-radius: 16px;
            box-shadow: 0 6px 16px -4px rgba(2, 132, 199, 0.06);
        }

        .card-summary-box {
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid #e2e8f0 !important;
            border-radius: 16px;
            box-shadow: 0 6px 16px -4px rgba(0, 0, 0, 0.04);
        }

        .stamp-preview {
            border: 2px dashed #059669;
            background: #ecfdf5;
            color: #065f46;
            border-radius: 14px;
            padding: 8px 16px;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-size: 0.8rem;
            font-weight: 700;
        }

        .nav-pills .nav-link {
            color: #64748b;
            font-weight: 700;
            border-radius: 12px;
            padding: 10px 18px;
            transition: all 0.25s ease;
        }
        .nav-pills .nav-link.active {
            background: var(--primary-gradient) !important;
            color: #ffffff !important;
            box-shadow: 0 4px 14px rgba(5, 150, 105, 0.28) !important;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <div class="admin-shell">
        <!-- Sidebar Admin -->
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

        <!-- Main Content Wrapper -->
        <div class="admin-main-wrap">
            <!-- Admin Top Header Info Bar -->
            <jsp:include page="/views/layout/admin_header_v2.jsp" />

            <!-- Main Content Container (Full Width) -->
            <main class="admin-main-content">

                <!-- Apex 2026 VIP PRO Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                    <div class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block pointer-events-none">
                        <i class="bi bi-receipt-cutoff" style="font-size: 8rem; color: #10b981; line-height: 0;"></i>
                    </div>
                    <div class="position-relative" style="z-index: 2;">
                        <div class="d-flex align-items-center gap-2 mb-2">
                            <span class="vip-hologram-tag">
                                <i class="bi bi-receipt-cutoff me-1"></i>Hóa Đơn &amp; Chứng Từ
                            </span>
                            <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1" style="background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.3);">
                                <span class="live-beacon-pulse me-1"></span>
                                Chuẩn Snapshot Bất Biến
                            </span>
                        </div>
                        <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                            Quản Lý <span class="vip-shimmer-text-gold">Hóa Đơn Điện Tử</span>
                        </h2>
                        <p class="admin-hero-sub text-white-50 mb-0">
                            Cấp mã tra cứu bảo mật, mã QR xác thực và hỗ trợ xuất bản in A4 tiêu chuẩn doanh nghiệp.
                        </p>
                    </div>
                    <div class="d-flex align-items-center gap-2 flex-wrap position-relative" style="z-index: 2;">
                        <a href="${pageContext.request.contextPath}/invoice/lookup" class="btn btn-outline-light rounded-pill px-3 py-2 fw-bold text-white shadow-sm" style="border-color: rgba(255,255,255,0.25); backdrop-filter: blur(10px);">
                            <i class="bi bi-search text-success me-1"></i> Cổng Tra Cứu Portal
                        </a>
                        <button type="button" class="btn btn-emerald-glow rounded-pill px-4 py-2.5 fw-bold shadow-lg text-white" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);" data-bs-toggle="modal" data-bs-target="#createInvoiceModal">
                            <i class="bi bi-plus-circle-fill me-1"></i> Xuất Hóa Đơn Mới
                        </button>
                    </div>
                </div>

                <!-- Toast Alerts -->
                <c:if test="${param.msg == 'created'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: #ecfdf5; color: #065f46; border-left: 5px solid #059669 !important;">
                        <i class="bi bi-check-circle-fill fs-5 me-3 text-success"></i>
                        <div class="fw-semibold">Đã <strong>Khởi Tạo &amp; Phát Hành Hóa Đơn Điện Tử Mới</strong> thành công.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${param.msg == 'updated'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: #ecfdf5; color: #065f46; border-left: 5px solid #059669 !important;">
                        <i class="bi bi-check-circle-fill fs-5 me-3 text-success"></i>
                        <div class="fw-semibold">Đã <strong>Cập Nhật Thông Tin Hóa Đơn</strong> thành công.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${param.msg == 'deleted'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: #ecfdf5; color: #065f46; border-left: 5px solid #059669 !important;">
                        <i class="bi bi-check-circle-fill fs-5 me-3 text-success"></i>
                        <div class="fw-semibold">Đã <strong>Xóa Hóa Đơn Điện Tử</strong> thành công khỏi hệ thống.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${param.error == 'create_failed'}">
                    <div class="alert alert-danger alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: #fef2f2; color: #991b1b; border-left: 5px solid #ef4444 !important;">
                        <i class="bi bi-exclamation-triangle-fill fs-5 me-3 text-danger"></i>
                        <div class="fw-semibold">Lỗi: Không thể xuất hóa đơn. Vui lòng kiểm tra lại dữ liệu hoặc trạng thái đơn hàng.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${param.msg == 'approved'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: #ecfdf5; color: #065f46; border-left: 5px solid #059669 !important;">
                        <i class="bi bi-check-circle-fill fs-5 me-3 text-success"></i>
                        <div class="fw-semibold">Đã <strong>Duyệt &amp; Đóng Dấu Điện Tử Thành Công</strong> cho hóa đơn. Con dấu mộc đỏ và chứng thư số đã được kích hoạt.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${param.msg == 'cancelled'}">
                    <div class="alert alert-warning alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: rgba(245, 158, 11, 0.12); color: #92400e; border-left: 5px solid #d97706 !important;">
                        <i class="bi bi-exclamation-triangle-fill fs-5 me-3 text-warning"></i>
                        <div class="fw-semibold">Đã cập nhật trạng thái hóa đơn thành <strong>Đã hủy</strong> thành công.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${param.msg == 'restored'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: #ecfdf5; color: #065f46; border-left: 5px solid #059669 !important;">
                        <i class="bi bi-check-circle-fill fs-5 me-3 text-success"></i>
                        <div class="fw-semibold">Đã khôi phục trạng thái hóa đơn thành <strong>Hợp lệ</strong> thành công.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <!-- KPI Metric Cards Ultra VIP -->
                <div class="row g-3 mb-4">
                    <div class="col-xl-3 col-sm-6">
                        <div class="stat-apex stat-card-vip vip-pro-card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="text-muted fw-bold" style="font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.05em;">Tổng Số Hóa Đơn</span>
                                    <h3 class="fw-extrabold mb-0 text-white mt-1 heading-font counter-val" data-count="${totalCount}" style="font-weight: 800;">${totalCount}</h3>
                                </div>
                                <div class="stat-icon-wrapper shadow-sm rounded-4 d-flex align-items-center justify-content-center" style="background: rgba(16, 185, 129, 0.15); color: #059669; width: 52px; height: 52px;">
                                    <i class="bi bi-receipt fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-sm-6">
                        <div class="stat-apex stat-card-vip vip-pro-card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="text-muted fw-bold" style="font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.05em;">Tổng Doanh Thu HĐ</span>
                                    <h3 class="fw-extrabold mb-0 mt-1 font-mono text-success" style="font-weight: 800; font-size: 1.3rem; white-space: nowrap;">
                                        <fmt:formatNumber value="${totalRevenue}" type="number" groupingUsed="true" /> đồng
                                    </h3>
                                </div>
                                <div class="stat-icon-wrapper shadow-sm rounded-4 d-flex align-items-center justify-content-center" style="background: rgba(16, 185, 129, 0.2); color: #059669; width: 52px; height: 52px;">
                                    <i class="bi bi-cash-stack fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-sm-6">
                        <div class="stat-apex stat-card-vip vip-pro-card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="text-muted fw-bold" style="font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.05em;">HĐ Hợp Lệ</span>
                                    <h3 class="fw-extrabold mb-0 mt-1 heading-font text-info counter-val" data-count="${validCount}" style="font-weight: 800;">${validCount}</h3>
                                </div>
                                <div class="stat-icon-wrapper shadow-sm rounded-4 d-flex align-items-center justify-content-center" style="background: rgba(6, 182, 212, 0.15); color: #0891b2; width: 52px; height: 52px;">
                                    <i class="bi bi-patch-check-fill fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-sm-6">
                        <div class="stat-apex stat-card-vip vip-pro-card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="text-muted fw-bold" style="font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.05em;">HĐ Đã Hủy</span>
                                    <h3 class="fw-extrabold mb-0 mt-1 heading-font text-danger counter-val" data-count="${cancelledCount}" style="font-weight: 800;">${cancelledCount}</h3>
                                </div>
                                <div class="stat-icon-wrapper shadow-sm rounded-4 d-flex align-items-center justify-content-center" style="background: rgba(239, 68, 68, 0.15); color: #dc2626; width: 52px; height: 52px;">
                                    <i class="bi bi-x-circle-fill fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search & Filter Bar Ultra -->
                <div class="card-apex mb-4 p-3.5 px-4 w-100 admin-glass-card">
                    <form action="${pageContext.request.contextPath}/admin/invoices" method="GET" class="row g-3 align-items-center">
                        <div class="col-lg-7">
                            <div class="input-group shadow-sm" style="border-radius: 14px; overflow: hidden;">
                                <span class="input-group-text  border-end-0 ps-3.5 text-success"><i class="bi bi-search fs-5"></i></span>
                                <input type="text" name="keyword" class="form-control border-start-0 ps-0 shadow-none" 
                                       placeholder="Tìm kiếm theo Số HĐ, Mã tra cứu, Tên khách hàng, SĐT hoặc Mã đơn hàng..." 
                                       value="${fn:escapeXml(keyword)}">
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <select name="status" class="form-select shadow-sm" onchange="this.form.submit()">
                                <option value="all" ${statusFilter == 'all' || empty statusFilter ? 'selected' : ''}>-- Tất cả trạng thái --</option>
                                <option value="Hợp lệ" ${statusFilter == 'Hợp lệ' ? 'selected' : ''}>Hợp lệ</option>
                                <option value="Đã hủy" ${statusFilter == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                            </select>
                        </div>
                        <div class="col-lg-2">
                            <a href="${pageContext.request.contextPath}/admin/invoices" class="btn btn-light border w-100 fw-bold py-2.5 text-secondary  d-flex align-items-center justify-content-center gap-1.5 shadow-sm" style="border-radius: 14px;">
                                <i class="bi bi-arrow-counterclockwise fs-5"></i> Xóa Lọc
                            </a>
                        </div>
                    </form>
                </div>

                <!-- Invoices Table Container Ultra (Full Width) -->
                <div class="card-apex overflow-hidden mb-4 w-100 admin-glass-card">
                    <div class="table-responsive w-100">
                        <table class="table table-hover align-middle mb-0 table-apex admin-table-luxury w-100" style="min-width: 1100px;">
                            <thead>
                                <tr>
                                    <th class="ps-4 text-start text-nowrap" style="width: 140px; min-width: 130px; white-space: nowrap !important;">Số Hóa Đơn</th>
                                    <th class="text-nowrap" style="width: 130px; min-width: 120px; white-space: nowrap !important;">Mã Tra Cứu</th>
                                    <th class="text-start" style="min-width: 200px;">Khách Hàng</th>
                                    <th class="text-center text-nowrap" style="width: 95px; min-width: 90px; white-space: nowrap !important;">Mã Đơn</th>
                                    <th class="text-end text-nowrap" style="width: 165px; min-width: 155px; white-space: nowrap !important;">Tổng Tiền</th>
                                    <th class="text-center text-nowrap" style="width: 130px; min-width: 125px; white-space: nowrap !important;">Trạng Thái</th>
                                    <th class="text-nowrap" style="width: 150px; min-width: 145px; white-space: nowrap !important;">Ngày Lập</th>
                                    <th class="text-end pe-4 text-nowrap" style="width: 200px; min-width: 190px; white-space: nowrap !important;">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="hd" items="${invoices}">
                                    <tr>
                                        <td class="ps-4 text-start text-nowrap" style="white-space: nowrap !important;">
                                            <div class="fw-bold text-success heading-font fs-6">${fn:escapeXml(hd.soHoaDon)}</div>
                                            <small class="text-muted font-mono" style="font-size: 0.78rem;">${fn:escapeXml(hd.kyHieu)} | ${fn:escapeXml(hd.mauSo)}</small>
                                        </td>
                                        <td class="text-nowrap" style="white-space: nowrap !important;">
                                            <span class="badge bg-danger-subtle text-danger border border-danger border-opacity-25 font-mono px-2.5 py-1 rounded-3 fw-bold">
                                                ${fn:escapeXml(hd.maTraCuu)}
                                            </span>
                                        </td>
                                        <td class="text-start">
                                            <div class="d-flex align-items-center gap-2.5">
                                                <c:set var="invRowCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/${hd.maNguoiDung != null ? hd.maNguoiDung : 2}_datnguyen.jpg" />
                                                <c:set var="invRowFallback" value="https://ui-avatars.com/api/?name=${fn:escapeXml(hd.tenKhachHang)}&background=059669&color=fff&bold=true" />
                                                <img src="${invRowCustAvatar}" width="36" height="36" class="rounded-circle shadow-xs flex-shrink-0" style="width: 36px !important; height: 36px !important; object-fit: cover !important;" alt="${fn:escapeXml(hd.tenKhachHang)}" onerror="this.onerror=null;this.src='${invRowFallback}';">
                                                <div style="min-width: 0;">
                                                    <div class="fw-bold text-dark fs-6 text-truncate" style="white-space: nowrap;">${fn:escapeXml(hd.tenKhachHang)}</div>
                                                    <small class="text-muted d-block mt-0.5 fw-semibold text-truncate" style="white-space: nowrap;">
                                                        <i class="bi bi-telephone-fill me-1 text-success"></i>${fn:escapeXml(hd.soDienThoaiKhachHang)}
                                                        <c:if test="${not empty hd.cccd}">
                                                            <span class="text-muted ms-1">| CCCD: ${fn:escapeXml(hd.cccd)}</span>
                                                        </c:if>
                                                    </small>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                            <span class="badge bg-primary bg-opacity-10 text-primary border border-primary border-opacity-25 rounded-pill px-3 py-1.5 fw-bold font-mono">
                                                #${hd.maDonHang}
                                            </span>
                                        </td>
                                        <td class="text-end fw-bold text-danger font-mono text-nowrap" style="font-size: 1.05rem; white-space: nowrap !important;">
                                            <fmt:formatNumber value="${hd.tongThanhToan}" type="number" groupingUsed="true" />&nbsp;đồng
                                        </td>
                                        <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                            <c:choose>
                                                <c:when test="${hd.trangThai == 'Đã duyệt' or hd.trangThai == 'Đã phát hành'}">
                                                    <span class="badge badge-apex bg-success bg-opacity-10 text-success border border-success border-opacity-30 shadow-sm">
                                                        <i class="bi bi-patch-check-fill me-1"></i>Đã duyệt
                                                    </span>
                                                </c:when>
                                                <c:when test="${hd.trangThai == 'Đã hủy'}">
                                                    <span class="badge badge-apex bg-danger bg-opacity-10 text-danger border border-danger border-opacity-30 shadow-sm">
                                                        <i class="bi bi-x-circle-fill me-1"></i>Đã hủy
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-apex bg-info bg-opacity-10 text-info border border-info border-opacity-30 shadow-sm">
                                                        <i class="bi bi-check-circle-fill me-1"></i>Hợp lệ
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="small text-muted font-mono text-nowrap" style="font-size: 0.84rem; white-space: nowrap !important;">
                                            <fmt:formatDate value="${hd.ngayLap}" pattern="dd/MM/yyyy HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                        </td>
                                        <td class="text-end pe-4 text-nowrap" style="white-space: nowrap !important;">
                                            <div class="d-flex justify-content-end gap-1.5">
                                                <!-- Xem modal chi tiết snapshot -->
                                                <button type="button" class="action-icon-btn text-primary" title="Xem chi tiết snapshot" data-bs-toggle="modal" data-bs-target="#invoiceModal${hd.maHoaDon}">
                                                    <i class="bi bi-eye-fill"></i>
                                                </button>

                                                <!-- Chỉnh sửa thông tin hóa đơn -->
                                                <button type="button" class="action-icon-btn text-warning" title="Chỉnh sửa hóa đơn" data-bs-toggle="modal" data-bs-target="#editInvoiceModal${hd.maHoaDon}">
                                                    <i class="bi bi-pencil-square"></i>
                                                </button>

                                                <!-- Tải File Word (.DOCX) -->
                                                <a href="${pageContext.request.contextPath}/order/invoice/docx?id=${hd.maDonHang}" class="action-icon-btn text-primary" title="Tải File Word (.DOCX)">
                                                    <i class="bi bi-file-earmark-word-fill"></i>
                                                </a>

                                                <!-- In / Xem trang HĐ -->
                                                <a href="${pageContext.request.contextPath}/order/invoice?id=${hd.maDonHang}" class="action-icon-btn text-success" title="In Hóa Đơn / Xuất PDF">
                                                    <i class="bi bi-printer-fill"></i>
                                                </a>

                                                <!-- Duyệt & Đóng Dấu Thành Công nếu chưa duyệt -->
                                                <c:if test="${hd.trangThai != 'Đã duyệt' and hd.trangThai != 'Đã phát hành' and hd.trangThai != 'Đã hủy'}">
                                                    <form method="POST" action="${pageContext.request.contextPath}/admin/invoices" class="d-inline m-0">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                        <input type="hidden" name="action" value="approve" />
                                                        <input type="hidden" name="id" value="${hd.maHoaDon}" />
                                                        <button type="submit" class="action-icon-btn text-warning" title="Duyệt &amp; Đóng Dấu Hóa Đơn" onclick="return confirm('Xác nhận Duyệt &amp; Đóng Dấu điện tử thành công cho hóa đơn #${hd.soHoaDon}?');">
                                                            <i class="bi bi-award-fill"></i>
                                                        </button>
                                                    </form>
                                                </c:if>

                                                <!-- Hủy hoặc Phục hồi -->
                                                <c:choose>
                                                    <c:when test="${hd.trangThai == 'Đã hủy'}">
                                                        <form method="POST" action="${pageContext.request.contextPath}/admin/invoices" class="d-inline m-0">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                            <input type="hidden" name="action" value="restore" />
                                                            <input type="hidden" name="id" value="${hd.maHoaDon}" />
                                                            <button type="submit" class="action-icon-btn text-success" title="Khôi phục hợp lệ" onclick="return confirm('Khôi phục hóa đơn này về trạng thái Hợp lệ?');">
                                                                <i class="bi bi-arrow-repeat"></i>
                                                            </button>
                                                        </form>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <form method="POST" action="${pageContext.request.contextPath}/admin/invoices" class="d-inline m-0">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                            <input type="hidden" name="action" value="cancel" />
                                                            <input type="hidden" name="id" value="${hd.maHoaDon}" />
                                                            <button type="submit" class="action-icon-btn text-danger" title="Hủy hóa đơn" onclick="return confirm('Bạn chắc chắn muốn hủy hóa đơn này?');">
                                                                <i class="bi bi-slash-circle-fill"></i>
                                                            </button>
                                                        </form>
                                                    </c:otherwise>
                                                </c:choose>

                                                <!-- Xóa Vĩnh Viễn Hóa Đơn -->
                                                <form method="POST" action="${pageContext.request.contextPath}/admin/invoices" class="d-inline m-0" onsubmit="return confirm('CẢNH BÁO XÓA: Bạn có chắc chắn muốn xóa vĩnh viễn hóa đơn #${hd.soHoaDon}? Toàn bộ chứng từ và snapshot chi tiết sẽ bị xóa!');">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                    <input type="hidden" name="action" value="delete" />
                                                    <input type="hidden" name="id" value="${hd.maHoaDon}" />
                                                    <button type="submit" class="action-icon-btn text-danger" title="Xóa vĩnh viễn hóa đơn">
                                                        <i class="bi bi-trash3-fill"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty invoices}">
                                    <tr>
                                        <td colspan="8" class="text-center text-muted p-5">
                                            <div class="py-5">
                                                <i class="bi bi-receipt-cutoff fs-1 d-block mb-3 text-secondary opacity-50"></i>
                                                <span class="fw-bold fs-5 text-secondary">Không tìm thấy hóa đơn nào phù hợp với điều kiện tìm kiếm.</span>
                                            </div>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Modals Detail Invoice Ultra -->
                <c:forEach var="hd" items="${invoices}">
                    <div class="modal fade" id="invoiceModal${hd.maHoaDon}" tabindex="-1" aria-labelledby="invLabel${hd.maHoaDon}" aria-hidden="true">
                        <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
                            <div class="modal-content shadow-lg">
                                <div class="modal-header border-bottom px-4 py-3 ">
                                    <div>
                                        <h5 class="modal-title fw-black text-white heading-font d-flex align-items-center gap-2 fs-5" id="invLabel${hd.maHoaDon}">
                                            <i class="bi bi-receipt-cutoff text-success"></i> Chi Tiết Hóa Đơn #${hd.soHoaDon}
                                        </h5>
                                        <small class="text-muted font-mono mt-0.5 d-block">Mã tra cứu: <strong class="text-danger">${hd.maTraCuu}</strong> | Đơn hàng gốc #${hd.maDonHang}</small>
                                    </div>
                                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>
                                <div class="modal-body p-4 ">
                                    <!-- Parties Info -->
                                    <div class="row g-3 mb-3">
                                        <div class="col-md-6">
                                            <div class="card-seller p-3.5 h-100 small">
                                                <h6 class="fw-bold text-success text-uppercase mb-2.5 border-bottom pb-2 d-flex align-items-center gap-2" style="font-size: 0.85rem;">
                                                    <i class="bi bi-shop"></i> Đơn Vị Bán Hàng
                                                </h6>
                                                <div class="mb-1.5"><strong>Đơn vị:</strong> <span class=" fw-bold text-white">${fn:escapeXml(hd.tenNguoiBan != null and not empty hd.tenNguoiBan ? hd.tenNguoiBan : SellerConfig.SELLER_NAME)}</span></div>
                                                <div class="mb-1.5"><strong>MST Người bán:</strong> <span class="  px-2 py-0.5 rounded border fw-bold text-white">${fn:escapeXml(hd.maSoThueNguoiBan != null and not empty hd.maSoThueNguoiBan ? hd.maSoThueNguoiBan : SellerConfig.SELLER_TAX_CODE)}</span></div>
                                                <div class="mb-1.5"><strong>Địa chỉ:</strong> ${fn:escapeXml(hd.diaChiNguoiBan != null and not empty hd.diaChiNguoiBan ? hd.diaChiNguoiBan : SellerConfig.SELLER_ADDRESS)}</div>
                                                <div><strong>Hotline:</strong> <span class="text-danger fw-bold">${fn:escapeXml(hd.soDienThoaiNguoiBan != null and not empty hd.soDienThoaiNguoiBan ? hd.soDienThoaiNguoiBan : SellerConfig.SELLER_PHONE)}</span></div>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="card-buyer p-3.5 h-100 small">
                                                <h6 class="fw-bold text-primary text-uppercase mb-2.5 border-bottom pb-2 d-flex align-items-center gap-2" style="font-size: 0.85rem;">
                                                    <i class="bi bi-person-fill-check"></i> Khách Hàng (Người Mua)
                                                </h6>
                                                <div class="mb-1.5"><strong>Họ tên:</strong> <span class="text-white">${fn:escapeXml(hd.tenKhachHang)}</span></div>
                                                <div class="mb-1.5"><strong>SĐT:</strong> <span class="text-danger fw-bold">${fn:escapeXml(hd.soDienThoaiKhachHang)}</span></div>
                                                <div class="mb-1.5"><strong>Email:</strong> ${fn:escapeXml(hd.emailKhachHang)}</div>
                                                <div class="mb-1.5"><strong>Địa chỉ:</strong> ${fn:escapeXml(hd.diaChiKhachHang)}</div>
                                                <div class="mb-1.5">
                                                    <strong>MST Người mua:</strong> 
                                                    <c:choose>
                                                        <c:when test="${not empty hd.maSoThueKhachHang}">
                                                            <span class="font-mono  px-2 py-0.5 rounded border border-primary-subtle fw-bold text-primary">${fn:escapeXml(hd.maSoThueKhachHang)}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted font-italic small">Chưa đăng ký MST cá nhân</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <c:if test="${not empty hd.cccd}">
                                                    <div class="mb-1.5"><strong>CCCD:</strong> <span class="font-mono  px-2 py-0.5 rounded border fw-bold">${fn:escapeXml(hd.cccd)}</span></div>
                                                </c:if>
                                                <div><strong>Thanh toán:</strong> <span class="badge  text-primary border px-2 py-0.5 fw-semibold">${fn:escapeXml(hd.phuongThucThanhToan != null and not empty hd.phuongThucThanhToan ? hd.phuongThucThanhToan : 'Chuyển khoản')}</span></div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Product snapshot list -->
                                    <div class="d-flex align-items-center justify-content-between mb-2">
                                        <h6 class="fw-bold text-white mb-0 heading-font d-flex align-items-center gap-2 fs-6">
                                            <i class="bi bi-box-seam-fill text-success"></i> Danh Sách Mặt Hàng (Snapshot Bất Biến):
                                        </h6>
                                    </div>
                                    <div class="table-responsive mb-3 rounded-4 border  shadow-sm overflow-hidden">
                                        <table class="table align-middle small mb-0">
                                            <thead style="background-color: #f8fafc; color: #475569;">
                                                <tr>
                                                    <th class="py-2.5 px-3 text-uppercase font-mono text-center" style="font-size: 0.72rem; width: 45px;">STT</th>
                                                    <th class="py-2.5 text-uppercase font-mono text-center" style="font-size: 0.72rem; width: 60px;">Hình Ảnh</th>
                                                    <th class="py-2.5 text-uppercase font-mono" style="font-size: 0.72rem;">Tên Sản Phẩm</th>
                                                    <th class="text-center py-2.5 text-uppercase font-mono" style="font-size: 0.72rem; width: 95px;">Mã SP</th>
                                                    <th class="text-center py-2.5 text-uppercase font-mono" style="font-size: 0.72rem; width: 75px;">Số Lượng</th>
                                                    <th class="text-end py-2.5 text-uppercase font-mono" style="font-size: 0.72rem; width: 120px;">Đơn Giá Gốc</th>
                                                    <th class="text-end py-2.5 text-uppercase font-mono" style="font-size: 0.72rem; width: 145px;">Sau Giảm (-15%)</th>
                                                    <th class="text-end py-2.5 pe-3 text-uppercase font-mono" style="font-size: 0.72rem; width: 130px;">Thành Tiền</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="item" items="${hd.chiTietList}" varStatus="st">
                                                    <c:set var="itemDiscountPct" value="15" />
                                                    <c:if test="${hd.tienGiam != null && hd.tongTienHang != null && hd.tongTienHang > 0 && hd.tienGiam > 0}">
                                                        <c:set var="itemDiscountPct" value="${Math.round((hd.tienGiam * 100) / hd.tongTienHang)}" />
                                                    </c:if>
                                                    <c:set var="discountedPrice" value="${item.donGia * (1 - (itemDiscountPct / 100.0))}" />
                                                    <tr>
                                                        <td class="text-center text-muted px-3 fw-bold">${st.index + 1}</td>
                                                        <td class="text-center">
                                                            <img src="${pageContext.request.contextPath}/${item.hinhAnh}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="40" height="40" class="rounded-3 border shadow-xs" style="width: 40px; height: 40px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                        </td>
                                                        <td class="fw-bold text-dark">${fn:escapeXml(item.tenSanPhamSnapshot)}</td>
                                                        <td class="text-center font-mono">
                                                            <span class="badge bg-light text-primary border px-2 py-0.5" style="font-size: 0.76rem;">
                                                                ${fn:escapeXml(item.maSanPhamSnapshot)}
                                                            </span>
                                                        </td>
                                                        <td class="text-center">
                                                            <span class="badge bg-secondary-subtle text-dark border px-2 py-0.5 fw-bold">${item.soLuong}</span>
                                                        </td>
                                                        <td class="text-end text-muted font-mono text-decoration-line-through">
                                                            <fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng
                                                        </td>
                                                        <td class="text-end font-mono">
                                                            <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                            <small class="d-block text-muted" style="font-size: 0.7rem;">(-${itemDiscountPct}%)</small>
                                                        </td>
                                                        <td class="text-end pe-3 fw-bold text-danger font-mono">
                                                            <fmt:formatNumber value="${item.thanhTien}" type="number" groupingUsed="true" /> đồng
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>

                                    <!-- Summary Financials -->
                                    <div class="card-summary-box p-3.5 small">
                                        <div class="d-flex justify-content-between mb-1.5">
                                            <span class="text-muted fw-semibold">Tổng tiền hàng:</span>
                                            <span class=" font-mono text-white"><fmt:formatNumber value="${hd.tongTienHang}" type="number" groupingUsed="true" /> đồng</span>
                                        </div>
                                        <div class="d-flex justify-content-between mb-1.5">
                                            <span class="text-muted fw-semibold">Giảm giá / Voucher:</span>
                                            <span class="text-danger fw-bold font-mono">- <fmt:formatNumber value="${hd.tienGiam}" type="number" groupingUsed="true" /> đồng</span>
                                        </div>
                                        <div class="d-flex justify-content-between mb-1.5">
                                            <span class="text-muted fw-semibold">Phí vận chuyển:</span>
                                            <span class="text-success fw-bold font-mono">0 đồng (Miễn phí)</span>
                                        </div>
                                        <hr class="my-2 border-secondary border-opacity-25" />
                                        <div class="d-flex justify-content-between align-items-center">
                                            <span class=" fs-6 text-uppercase text-white">TỔNG THANH TOÁN:</span>
                                            <span class="fw-black fs-3 text-danger heading-font font-mono" style="white-space: nowrap;"><fmt:formatNumber value="${hd.tongThanhToan}" type="number" groupingUsed="true" /> đồng</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer border-top px-4 py-3  d-flex justify-content-between">
                                    <div class="stamp-preview">
                                        <i class="bi bi-shield-fill-check fs-5 text-success"></i>
                                        <span>CHỨNG TỪ ĐÃ ĐƯỢC XÁC THỰC SỐ BỞI BADMINTONSHOP</span>
                                    </div>
                                    <div class="d-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/order/invoice/docx?id=${hd.maDonHang}" class="btn btn-outline-primary rounded-pill px-3.5 py-2 fw-bold d-inline-flex align-items-center gap-1.5 shadow-sm" title="Tải văn bản Word .DOCX chuẩn OpenXML">
                                            <i class="bi bi-file-earmark-word-fill"></i> Tải File Word (.DOCX)
                                        </a>
                                        <a href="${pageContext.request.contextPath}/order/invoice?id=${hd.maDonHang}" class="btn btn-success rounded-pill px-4 py-2 fw-bold shadow-sm d-inline-flex align-items-center gap-1.5" style="background: var(--primary-gradient); border: none;">
                                            <i class="bi bi-printer-fill"></i> In / Xuất PDF Hóa Đơn
                                        </a>
                                        <button type="button" class="btn btn-light border rounded-pill px-4 py-2 text-secondary  fw-bold" data-bs-dismiss="modal">Đóng</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Modal Edit Invoice -->
                    <div class="modal fade" id="editInvoiceModal${hd.maHoaDon}" tabindex="-1" aria-labelledby="editInvLabel${hd.maHoaDon}" aria-hidden="true">
                        <div class="modal-dialog modal-lg modal-dialog-centered">
                            <div class="modal-content shadow-lg border-0 overflow-hidden">
                                <form method="POST" action="${pageContext.request.contextPath}/admin/invoices">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                    <input type="hidden" name="action" value="edit" />
                                    <input type="hidden" name="id" value="${hd.maHoaDon}" />

                                    <div class="modal-header border-bottom px-4 py-3 ">
                                        <div>
                                            <h5 class="modal-title fw-black text-white heading-font d-flex align-items-center gap-2 fs-5" id="editInvLabel${hd.maHoaDon}">
                                                <i class="bi bi-pencil-square text-warning"></i> Chỉnh Sửa Hóa Đơn #${hd.soHoaDon}
                                            </h5>
                                            <small class="text-muted font-mono mt-0.5 d-block">Mã tra cứu: <strong class="text-danger">${hd.maTraCuu}</strong> &bull; Đơn hàng #${hd.maDonHang}</small>
                                        </div>
                                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>

                                    <div class="modal-body p-4 ">
                                        <div class="card p-3.5 border-0 rounded-4 shadow-sm mb-3 ">
                                            <h6 class="fw-bold text-primary text-uppercase mb-3 d-flex align-items-center gap-2 border-bottom pb-2" style="font-size: 0.85rem;">
                                                <i class="bi bi-person-fill-gear"></i> Thông Tin Khách Hàng (Người Mua)
                                            </h6>
                                            <div class="row g-3">
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold small text-dark">Họ &amp; Tên Khách Hàng <span class="text-danger">*</span></label>
                                                    <input type="text" name="tenKhachHang" class="form-control" value="${fn:escapeXml(hd.tenKhachHang)}" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold small text-dark">Số Điện Thoại <span class="text-danger">*</span></label>
                                                    <input type="text" name="soDienThoaiKhachHang" class="form-control" value="${fn:escapeXml(hd.soDienThoaiKhachHang)}" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold small text-dark">Email Nhận Hóa Đơn</label>
                                                    <input type="email" name="emailKhachHang" class="form-control" value="${fn:escapeXml(hd.emailKhachHang)}" placeholder="example@email.com">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold small text-dark">Số CCCD / Định Danh</label>
                                                    <input type="text" name="cccd" class="form-control font-mono" value="${fn:escapeXml(hd.cccd)}" placeholder="12 chữ số CCCD">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold small text-dark">Mã Số Thuế (MST Doanh Nghiệp / Cá Nhân)</label>
                                                    <input type="text" name="maSoThueKhachHang" class="form-control font-mono" value="${fn:escapeXml(hd.maSoThueKhachHang)}" placeholder="Nhập MST (nếu có)">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold small text-dark">Phương Thức Thanh Toán</label>
                                                    <select name="phuongThucThanhToan" class="form-select">
                                                        <option value="Tiền mặt" ${hd.phuongThucThanhToan == 'Tiền mặt' ? 'selected' : ''}>Tiền mặt</option>
                                                        <option value="Chuyển khoản" ${hd.phuongThucThanhToan == 'Chuyển khoản' ? 'selected' : ''}>Chuyển khoản ngân hàng</option>
                                                        <option value="Thẻ tín dụng / Ghi nợ" ${hd.phuongThucThanhToan == 'Thẻ tín dụng / Ghi nợ' ? 'selected' : ''}>Thẻ tín dụng / Ghi nợ</option>
                                                        <option value="VNPay QR" ${hd.phuongThucThanhToan == 'VNPay QR' ? 'selected' : ''}>VNPay QR</option>
                                                        <option value="COD" ${hd.phuongThucThanhToan == 'COD' ? 'selected' : ''}>COD (Thanh toán khi nhận hàng)</option>
                                                        <option value="Khác" ${hd.phuongThucThanhToan == 'Khác' ? 'selected' : ''}>Khác</option>
                                                    </select>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label fw-bold small text-dark">Địa Chỉ Người Mua</label>
                                                    <input type="text" name="diaChiKhachHang" class="form-control" value="${fn:escapeXml(hd.diaChiKhachHang)}" placeholder="Số nhà, tên đường, phường/xã, quận/huyện, tỉnh/TP">
                                                </div>
                                            </div>
                                        </div>

                                        <div class="card p-3.5 border-0 rounded-4 shadow-sm ">
                                            <h6 class="fw-bold text-success text-uppercase mb-3 d-flex align-items-center gap-2 border-bottom pb-2" style="font-size: 0.85rem;">
                                                <i class="bi bi-shield-check"></i> Trạng Thái Hóa Đơn Điện Tử
                                            </h6>
                                            <div class="row g-3">
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold small text-dark">Trạng Thái Hồ Sơ</label>
                                                    <select name="trangThai" class="form-select">
                                                        <option value="Hợp lệ" ${hd.trangThai == 'Hợp lệ' ? 'selected' : ''}>Hợp lệ</option>
                                                        <option value="Đã duyệt" ${hd.trangThai == 'Đã duyệt' or hd.trangThai == 'Đã phát hành' ? 'selected' : ''}>Đã duyệt (Phát hành chính thức)</option>
                                                        <option value="Đã hủy" ${hd.trangThai == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                                                    </select>
                                                </div>
                                                <div class="col-md-6 d-flex align-items-end">
                                                    <div class="small text-muted p-2.5 rounded-3  w-100 border">
                                                        <i class="bi bi-info-circle text-primary me-1"></i> Giá trị thanh toán: <strong class="text-danger font-mono"><fmt:formatNumber value="${hd.tongThanhToan}" type="number" groupingUsed="true" /> đồng</strong>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="modal-footer border-top px-4 py-3  d-flex justify-content-between">
                                        <button type="button" class="btn btn-light border rounded-pill px-4 py-2 text-secondary  fw-bold" data-bs-dismiss="modal">Hủy Bỏ</button>
                                        <button type="submit" class="btn btn-success rounded-pill px-4 py-2 fw-bold shadow-sm d-inline-flex align-items-center gap-2" style="background: var(--primary-gradient); border: none;">
                                            <i class="bi bi-check-lg"></i> Cập Nhật Thông Tin Hóa Đơn
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>

                <!-- Modal Create Invoice -->
                <div class="modal fade" id="createInvoiceModal" tabindex="-1" aria-labelledby="createInvLabel" aria-hidden="true">
                    <div class="modal-dialog modal-lg modal-dialog-centered">
                        <div class="modal-content shadow-lg border-0 overflow-hidden">
                            <div class="modal-header border-bottom px-4 py-3 ">
                                <div>
                                    <h5 class="modal-title fw-black text-white heading-font d-flex align-items-center gap-2 fs-5" id="createInvLabel">
                                        <i class="bi bi-plus-circle-fill text-success"></i> Khởi Tạo &amp; Phát Hành Hóa Đơn Điện Tử Mới
                                    </h5>
                                    <small class="text-muted mt-0.5 d-block">Tạo chứng từ e-Invoice chuẩn Nghị định 123/2020/NĐ-CP &amp; Thông tư 78/2021/TT-BTC</small>
                                </div>
                                <button type="button" class="btn-close shadow-none" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>

                            <div class="modal-body p-4 ">
                                <!-- Nav tabs -->
                                <ul class="nav nav-pills nav-fill mb-3 p-1.5  rounded-4 border shadow-sm" id="createInvoiceTabs" role="tablist">
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link active rounded-4 fw-bold py-2.5" id="order-tab" data-bs-toggle="tab" data-bs-target="#tab-order" type="button" role="tab" aria-controls="tab-order" aria-selected="true">
                                            <i class="bi bi-cart-check-fill me-1.5"></i> 1. Xuất Từ Đơn Hàng Có Sẵn
                                        </button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link rounded-4 fw-bold py-2.5" id="manual-tab" data-bs-toggle="tab" data-bs-target="#tab-manual" type="button" role="tab" aria-controls="tab-manual" aria-selected="false">
                                            <i class="bi bi-pencil-square me-1.5"></i> 2. Tạo Hóa Đơn Bán Lẻ Trực Tiếp
                                        </button>
                                    </li>
                                </ul>

                                <div class="tab-content" id="createInvoiceTabContent">
                                    <!-- Tab 1: Xuất từ đơn hàng -->
                                    <div class="tab-pane fade show active" id="tab-order" role="tabpanel" aria-labelledby="order-tab">
                                        <form method="POST" action="${pageContext.request.contextPath}/admin/invoices">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                            <input type="hidden" name="action" value="createFromOrder" />

                                            <div class="card p-3.5 border-0 rounded-4 shadow-sm  mb-3">
                                                <c:choose>
                                                    <c:when test="${not empty eligibleOrders}">
                                                        <div class="mb-3">
                                                            <label class="form-label fw-bold small text-dark">Chọn Đơn Hàng Cần Xuất Hóa Đơn <span class="text-danger">*</span></label>
                                                            <select name="orderId" class="form-select shadow-sm py-2.5" required>
                                                                <option value="" disabled selected>-- Chọn đơn hàng chưa có hóa đơn --</option>
                                                                <c:forEach var="ord" items="${eligibleOrders}">
                                                                    <option value="${ord.maDonHang}">
                                                                        #${ord.maDonHang} - ${fn:escapeXml(ord.hoTenNguoiNhan)} (${fn:escapeXml(ord.soDienThoai)}) - <fmt:formatNumber value="${ord.tongTien}" type="number"/> đồng [${ord.trangThaiDonHang}]
                                                                    </option>
                                                                </c:forEach>
                                                            </select>
                                                            <div class="form-text mt-2 text-muted small">
                                                                <i class="bi bi-info-circle text-primary me-1"></i>Hệ thống sẽ snapshot bất biến toàn bộ sản phẩm giỏ hàng, thông tin khách hàng, số điện thoại và phát hành e-Invoice ngay lập tức.
                                                            </div>
                                                        </div>

                                                        <div class="alert alert-success bg-opacity-10 border border-success border-opacity-25 rounded-3 p-3 small mb-0">
                                                            <div class="fw-bold text-success mb-1 d-flex align-items-center gap-1.5">
                                                                <i class="bi bi-shield-check fs-5"></i> Đồng Bộ Bất Biến &amp; Cấp Mã Tra Cứu:
                                                            </div>
                                                            <div class="text-muted">Hệ thống sẽ tạo số hóa đơn quy chuẩn tự tăng, gắn chữ ký số chứng thực của BadmintonShop và sinh mã tra cứu bảo mật 8 ký tự.</div>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div class="py-4 text-center">
                                                            <i class="bi bi-check-circle-fill fs-1 text-success d-block mb-2"></i>
                                                            <h6 class="fw-bold text-white">Tất cả đơn hàng hiện tại đều đã được xuất hóa đơn!</h6>
                                                            <p class="text-muted small mb-0">Khi có đơn hàng mới phát sinh chưa lập hóa đơn, danh sách sẽ hiển thị tại đây để bạn phát hành chỉ với 1 click.</p>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>

                                            <div class="d-flex justify-content-end gap-2">
                                                <button type="button" class="btn btn-light border rounded-pill px-4 py-2 text-secondary  fw-bold" data-bs-dismiss="modal">Đóng</button>
                                                <c:if test="${not empty eligibleOrders}">
                                                    <button type="submit" class="btn btn-success rounded-pill px-4 py-2 fw-bold shadow-sm d-inline-flex align-items-center gap-2" style="background: var(--primary-gradient); border: none;">
                                                        <i class="bi bi-lightning-charge-fill"></i> Phát Hành Hóa Đơn Từ Đơn Hàng
                                                    </button>
                                                </c:if>
                                            </div>
                                        </form>
                                    </div>

                                    <!-- Tab 2: Tạo hóa đơn thủ công / Bán lẻ -->
                                    <div class="tab-pane fade" id="tab-manual" role="tabpanel" aria-labelledby="manual-tab">
                                        <form method="POST" action="${pageContext.request.contextPath}/admin/invoices">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                            <input type="hidden" name="action" value="createManual" />

                                            <div class="card p-3.5 border-0 rounded-4 shadow-sm  mb-3">
                                                <h6 class="fw-bold text-primary text-uppercase mb-3 d-flex align-items-center gap-2 border-bottom pb-2" style="font-size: 0.85rem;">
                                                    <i class="bi bi-person-badge"></i> Thông Tin Khách Hàng / Đơn Vị Mua
                                                </h6>
                                                <div class="row g-3">
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold small text-dark">Tên Khách Hàng / Đơn Vị <span class="text-danger">*</span></label>
                                                        <input type="text" name="tenKhachHang" class="form-control" required placeholder="VD: Nguyễn Văn A hoặc Cty TNHH Thể Thao ABC">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold small text-dark">Số Điện Thoại <span class="text-danger">*</span></label>
                                                        <input type="text" name="soDienThoaiKhachHang" class="form-control" required placeholder="VD: 0912345678">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold small text-dark">Email Nhận Hóa Đơn</label>
                                                        <input type="email" name="emailKhachHang" class="form-control" placeholder="khachhang@gmail.com">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold small text-dark">Mã Số Thuế (MST)</label>
                                                        <input type="text" name="maSoThueKhachHang" class="form-control font-mono" placeholder="Nhập MST (nếu xuất hóa đơn VAT)">
                                                    </div>
                                                    <div class="col-12">
                                                        <label class="form-label fw-bold small text-dark">Địa Chỉ</label>
                                                        <input type="text" name="diaChiKhachHang" class="form-control" placeholder="Địa chỉ giao hàng hoặc trụ sở đăng ký kinh doanh">
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="card p-3.5 border-0 rounded-4 shadow-sm  mb-3">
                                                <h6 class="fw-bold text-success text-uppercase mb-3 d-flex align-items-center gap-2 border-bottom pb-2" style="font-size: 0.85rem;">
                                                    <i class="bi bi-box-seam"></i> Thông Tin Mặt Hàng / Dịch Vụ
                                                </h6>
                                                <div class="row g-3">
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold small text-dark">Tên Mặt Hàng / Dịch Vụ <span class="text-danger">*</span></label>
                                                        <input type="text" name="tenSanPham" class="form-control" required placeholder="VD: Vợt cầu lông Yonex Astrox 100ZZ Kurenai">
                                                    </div>
                                                    <div class="col-md-3">
                                                        <label class="form-label fw-bold small text-dark">Số Lượng <span class="text-danger">*</span></label>
                                                        <input type="number" name="soLuong" class="form-control" min="1" value="1" required>
                                                    </div>
                                                    <div class="col-md-3">
                                                        <label class="form-label fw-bold small text-dark">Đơn Giá (đồng) <span class="text-danger">*</span></label>
                                                        <input type="number" name="donGia" class="form-control font-mono" min="0" step="1000" placeholder="VD: 3500000" required>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold small text-dark">Hình Thức Thanh Toán</label>
                                                        <select name="phuongThucThanhToan" class="form-select">
                                                            <option value="Tiền mặt">Tiền mặt</option>
                                                            <option value="Chuyển khoản">Chuyển khoản</option>
                                                            <option value="Thẻ tín dụng / Ghi nợ">Thẻ tín dụng / Ghi nợ</option>
                                                            <option value="VNPay QR">VNPay QR</option>
                                                        </select>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="d-flex justify-content-end gap-2">
                                                <button type="button" class="btn btn-light border rounded-pill px-4 py-2 text-secondary  fw-bold" data-bs-dismiss="modal">Hủy Bỏ</button>
                                                <button type="submit" class="btn btn-success rounded-pill px-4 py-2 fw-bold shadow-sm d-inline-flex align-items-center gap-2" style="background: var(--primary-gradient); border: none;">
                                                    <i class="bi bi-file-earmark-plus-fill"></i> Tạo Hóa Đơn Trực Tiếp
                                                </button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </main>
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>