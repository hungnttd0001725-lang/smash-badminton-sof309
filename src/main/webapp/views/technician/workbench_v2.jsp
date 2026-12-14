<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bàn Làm Việc Kỹ Thuật Viên - Badminton Master Tech Workbench</title>
    <!-- Bootstrap 5.3.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <!-- Google Fonts Outfit & JetBrains Mono -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;600;700;800&family=Outfit:wght@500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    
    <style>
        :root {
            --bg-dark: #070d18;
            --bg-card: #0d1627;
            --bg-card-hover: #132038;
            --border-tech: rgba(56, 189, 248, 0.2);
            --border-tech-glow: rgba(16, 185, 129, 0.4);
            --neon-emerald: #10b981;
            --neon-cyan: #06b6d4;
            --neon-amber: #f59e0b;
            --neon-rose: #f43f5e;
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
        }

        body {
            background-color: var(--bg-dark);
            color: var(--text-main);
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            min-height: 100vh;
            background-image: 
                radial-gradient(circle at 10% 20%, rgba(16, 185, 129, 0.08) 0%, transparent 40%),
                radial-gradient(circle at 90% 80%, rgba(6, 182, 212, 0.08) 0%, transparent 40%);
        }

        .heading-font {
            font-family: 'Outfit', sans-serif;
        }

        .font-mono {
            font-family: 'JetBrains Mono', monospace;
        }

        /* Top Bar */
        .tech-navbar {
            background: rgba(13, 22, 39, 0.85);
            backdrop-filter: blur(16px);
            border-bottom: 1px solid var(--border-tech);
        }

        /* Stat Cards Cyber */
        .tech-stat-card {
            background: linear-gradient(145deg, #0d1627 0%, #111d33 100%);
            border: 1px solid var(--border-tech);
            border-radius: 18px;
            padding: 1.25rem 1.5rem;
            position: relative;
            overflow: hidden;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .tech-stat-card:hover {
            transform: translateY(-3px);
            border-color: var(--border-tech-glow);
            box-shadow: 0 12px 30px -10px rgba(16, 185, 129, 0.2);
        }

        .tech-stat-card::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(90deg, transparent, var(--neon-emerald), transparent);
            opacity: 0;
            transition: opacity 0.3s;
        }

        .tech-stat-card:hover::after {
            opacity: 1;
        }

        /* Card Container */
        .tech-card {
            background: var(--bg-card);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px -15px rgba(0, 0, 0, 0.5);
        }

        .tech-card-header {
            background: linear-gradient(90deg, #111e36 0%, #162645 100%);
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
            padding: 1.1rem 1.5rem;
        }

        /* Tech Tabs */
        .tech-nav-tabs {
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            gap: 0.5rem;
        }

        .tech-nav-tabs .nav-link {
            color: var(--text-muted);
            border: 1px solid transparent;
            border-radius: 12px 12px 0 0;
            padding: 0.75rem 1.25rem;
            font-weight: 600;
            font-size: 0.92rem;
            transition: all 0.2s ease;
        }

        .tech-nav-tabs .nav-link:hover {
            color: #ffffff;
            border-color: rgba(255, 255, 255, 0.15);
            background: rgba(255, 255, 255, 0.03);
        }

        .tech-nav-tabs .nav-link.active {
            color: #ffffff;
            background: #111e36;
            border-color: rgba(56, 189, 248, 0.3) rgba(56, 189, 248, 0.3) transparent;
            border-top: 3px solid var(--neon-cyan);
        }

        /* Table Cyber */
        .tech-table {
            --bs-table-bg: transparent !important;
            --bs-table-accent-bg: transparent !important;
            --bs-table-striped-bg: transparent !important;
            --bs-table-hover-bg: rgba(30, 41, 59, 0.75) !important;
            --bs-table-hover-color: #ffffff !important;
            --bs-table-color: #e2e8f0 !important;
            background-color: transparent !important;
            color: #e2e8f0 !important;
            margin-bottom: 0;
            border-collapse: separate !important;
            border-spacing: 0 10px !important;
        }

        .tech-table thead th {
            background: #091222 !important;
            color: #94a3b8 !important;
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            padding: 1.1rem 1.2rem !important;
            border-bottom: 2px solid rgba(56, 189, 248, 0.3) !important;
            border-top: none !important;
        }

        .tech-table tbody tr {
            background: rgba(15, 23, 42, 0.85) !important;
            border: 1px solid rgba(255, 255, 255, 0.08) !important;
            border-radius: 14px !important;
            transition: all 0.2s ease !important;
        }

        .tech-table tbody tr:hover {
            background: rgba(30, 41, 59, 0.95) !important;
            border-color: rgba(56, 189, 248, 0.35) !important;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.5) !important;
            transform: translateY(-1px);
        }

        .tech-table td {
            padding: 1.15rem 1.2rem !important;
            vertical-align: middle !important;
            background-color: transparent !important;
            color: #e2e8f0 !important;
            border: none !important;
        }

        /* Status Pills */
        .badge-cyber {
            font-family: 'JetBrains Mono', monospace;
            font-size: 0.76rem;
            font-weight: 600;
            padding: 0.35rem 0.75rem;
            border-radius: 30px;
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
        }

        .badge-cyber-waiting {
            background: rgba(56, 189, 248, 0.15);
            color: #38bdf8;
            border: 1px solid rgba(56, 189, 248, 0.3);
        }

        .badge-cyber-stringing {
            background: rgba(245, 158, 11, 0.15);
            color: #fbbf24;
            border: 1px solid rgba(245, 158, 11, 0.3);
        }

        .badge-cyber-completed {
            background: rgba(16, 185, 129, 0.15);
            color: #34d399;
            border: 1px solid rgba(16, 185, 129, 0.3);
        }

        .badge-cyber-delivered {
            background: rgba(148, 163, 184, 0.15);
            color: #cbd5e1;
            border: 1px solid rgba(148, 163, 184, 0.3);
        }

        /* Glowing Pulse */
        .pulse-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            display: inline-block;
        }

        .pulse-warning {
            background: #f59e0b;
            box-shadow: 0 0 8px #f59e0b;
            animation: pulse-glow 1.5s infinite;
        }

        .pulse-success {
            background: #10b981;
            box-shadow: 0 0 8px #10b981;
            animation: pulse-glow 1.5s infinite;
        }

        @keyframes pulse-glow {
            0% { transform: scale(0.9); opacity: 0.7; }
            50% { transform: scale(1.2); opacity: 1; }
            100% { transform: scale(0.9); opacity: 0.7; }
        }

        /* Action Buttons */
        .btn-tech-action {
            background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%);
            border: none;
            color: #ffffff;
            font-weight: 600;
            font-size: 0.82rem;
            border-radius: 8px;
            padding: 0.45rem 0.9rem;
            transition: all 0.2s;
        }

        .btn-tech-action:hover {
            background: linear-gradient(135deg, #0ea5e9 0%, #0284c7 100%);
            color: #ffffff;
            box-shadow: 0 0 15px rgba(2, 132, 199, 0.4);
            transform: translateY(-1px);
        }

        .btn-tech-complete {
            background: linear-gradient(135deg, #059669 0%, #047857 100%);
            border: none;
            color: #ffffff;
            font-weight: 600;
            font-size: 0.82rem;
            border-radius: 8px;
            padding: 0.45rem 0.9rem;
            transition: all 0.2s;
        }

        .btn-tech-complete:hover {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            box-shadow: 0 0 15px rgba(16, 185, 129, 0.4);
            transform: translateY(-1px);
        }

        /* Modal Cyber */
        .modal-cyber .modal-content {
            background: #0d1627;
            border: 1px solid var(--border-tech);
            border-radius: 20px;
            color: #f8fafc;
            box-shadow: 0 25px 60px -15px rgba(0, 0, 0, 0.8);
        }

        .modal-cyber .modal-header {
            background: #111e36;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .modal-cyber .modal-footer {
            background: #091222;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .modal-cyber .form-control, .modal-cyber .form-select {
            background: #080d17;
            border: 1px solid rgba(255, 255, 255, 0.15);
            color: #ffffff;
            border-radius: 10px;
        }

        .modal-cyber .form-control:focus, .modal-cyber .form-select:focus {
            background: #080d17;
            border-color: var(--neon-cyan);
            color: #ffffff;
            box-shadow: 0 0 10px rgba(6, 182, 212, 0.3);
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">

    <!-- Top Navigation Bar -->
    <header class="tech-navbar sticky-top py-2.5 px-4 mb-4">
        <div class="d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-3">
                <div class="rounded-3 p-2 d-flex align-items-center justify-content-center" style="background: linear-gradient(135deg, #059669, #0284c7); width: 44px; height: 44px;">
                    <i class="bi bi-tools fs-4 text-white"></i>
                </div>
                <div>
                    <h5 class="heading-font fw-bold mb-0 text-white d-flex align-items-center gap-2">
                        BÀN LÀM VIỆC KỸ THUẬT VIÊN
                        <span class="badge rounded-pill bg-info bg-opacity-25 text-info border border-info border-opacity-50 font-mono" style="font-size: 0.68rem; font-weight: 700;">
                            MASTER STRINGING BAY 2026
                        </span>
                    </h5>
                    <div class="small text-muted">Hệ Thống Quản Lý Căng Cước Đan Vợt &amp; Thẩm Định Bảo Hành Khung Vợt</div>
                </div>
            </div>

            <!-- Technician Profile & Actions -->
            <div class="d-flex align-items-center gap-3">
                <div class="d-none d-md-flex align-items-center gap-2 px-3 py-1.5 rounded-pill" style="background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.1);">
                    <img src="https://ui-avatars.com/api/?name=${fn:escapeXml(currentTech.hoTen)}&background=0284c7&color=fff&bold=true&size=64" class="rounded-circle" width="30" height="30" alt="Avatar">
                    <div class="text-start">
                        <div class="fw-bold small text-white text-truncate" style="max-width: 140px;">${fn:escapeXml(currentTech.hoTen)}</div>
                        <div class="font-mono text-info" style="font-size: 0.68rem;">⚙️ ${currentTech.vaiTro}</div>
                    </div>
                </div>

                <c:if test="${currentTech.admin || currentTech.vaiTro == 'Admin'}">
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-sm btn-outline-info rounded-pill px-3">
                        <i class="bi bi-speedometer2 me-1"></i> Trang Quản Trị
                    </a>
                </c:if>

                <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-secondary rounded-pill px-3 text-light">
                    <i class="bi bi-shop me-1"></i> Về Cửa Hàng
                </a>

                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-outline-danger rounded-pill px-3">
                    <i class="bi bi-box-arrow-right me-1"></i> Đăng Xuất
                </a>
            </div>
        </div>
    </header>

    <div class="container-fluid px-4 pb-5">

        <!-- Flash Alert Messages -->
        <c:if test="${not empty sessionScope.successMessage}">
            <div class="alert alert-success border-0 rounded-4 shadow-lg mb-4 text-white d-flex align-items-center justify-content-between p-3" style="background: linear-gradient(135deg, #059669 0%, #047857 100%);">
                <div class="d-flex align-items-center gap-2">
                    <i class="bi bi-check-circle-fill fs-5"></i>
                    <div>${sessionScope.successMessage}</div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="successMessage" scope="session" />
        </c:if>
        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="alert alert-danger border-0 rounded-4 shadow-lg mb-4 text-white d-flex align-items-center justify-content-between p-3" style="background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);">
                <div class="d-flex align-items-center gap-2">
                    <i class="bi bi-exclamation-triangle-fill fs-5"></i>
                    <div>${sessionScope.errorMessage}</div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="errorMessage" scope="session" />
        </c:if>

        <!-- KPI Metric Cards -->
        <div class="row g-3 mb-4">
            <div class="col-6 col-lg-3">
                <div class="tech-stat-card">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <div class="text-muted small fw-medium">Chờ Lên Máy Đan</div>
                            <div class="fs-2 fw-bold text-white heading-font mt-1 font-mono">${countWaiting}</div>
                            <div class="small text-info mt-1"><i class="bi bi-hourglass-split me-1"></i>Chờ KTV nhận đan</div>
                        </div>
                        <div class="p-3 rounded-4" style="background: rgba(56, 189, 248, 0.15); color: #38bdf8;">
                            <i class="bi bi-inbox fs-4"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-6 col-lg-3">
                <div class="tech-stat-card">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <div class="text-muted small fw-medium">Đang Căng Trên Máy</div>
                            <div class="fs-2 fw-bold text-warning heading-font mt-1 font-mono">${countStringing}</div>
                            <div class="small text-warning mt-1"><span class="pulse-dot pulse-warning me-1"></span>Máy Victor C-7032</div>
                        </div>
                        <div class="p-3 rounded-4" style="background: rgba(245, 158, 11, 0.15); color: #f59e0b;">
                            <i class="bi bi-gear-wide-connected fs-4"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-6 col-lg-3">
                <div class="tech-stat-card">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <div class="text-muted small fw-medium">Đan Xong (Sẵn Sàng)</div>
                            <div class="fs-2 fw-bold text-success heading-font mt-1 font-mono">${countCompleted}</div>
                            <div class="small text-success mt-1"><span class="pulse-dot pulse-success me-1"></span>Đã test âm nổ cước</div>
                        </div>
                        <div class="p-3 rounded-4" style="background: rgba(16, 185, 129, 0.15); color: #10b981;">
                            <i class="bi bi-check2-circle fs-4"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-6 col-lg-3">
                <div class="tech-stat-card">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <div class="text-muted small fw-medium">Thẩm Định Bảo Hành</div>
                            <div class="fs-2 fw-bold text-cyan heading-font mt-1 font-mono">${countWarrantyProcessing}</div>
                            <div class="small text-muted mt-1"><i class="bi bi-shield-check me-1"></i>${countWarrantyActive} bảo hành hiệu lực</div>
                        </div>
                        <div class="p-3 rounded-4" style="background: rgba(6, 182, 212, 0.15); color: #06b6d4;">
                            <i class="bi bi-shield-exclamation fs-4"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Main Tech Bay Container -->
        <div class="tech-card">
            <!-- Navigation Tabs -->
            <div class="tech-card-header pb-0 pt-3">
                <ul class="nav tech-nav-tabs" id="techBayTab" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="stringing-tab" data-bs-toggle="tab" data-bs-target="#stringing-bay" type="button" role="tab">
                            <i class="bi bi-lightning-charge-fill me-2 text-warning"></i>Xưởng Căng Cước Vợt (${fn:length(tickets)})
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="warranty-tab" data-bs-toggle="tab" data-bs-target="#warranty-bay" type="button" role="tab">
                            <i class="bi bi-shield-check me-2 text-info"></i>Trạm Thẩm Định Bảo Hành Laser (${fn:length(warranties)})
                        </button>
                    </li>
                </ul>
            </div>

            <div class="tab-content" id="techBayTabContent">
                
                <!-- TAB 1: STRINGING BAY -->
                <div class="tab-pane fade show active" id="stringing-bay" role="tabpanel">
                    <div class="p-3 bg-dark bg-opacity-50 border-bottom border-secondary border-opacity-25 d-flex justify-content-between align-items-center flex-wrap gap-2">
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge bg-secondary font-mono">Quy trình 4 nút Yonex &amp; Haribito</span>
                            <span class="text-muted small">| Tự động gửi thông báo trực tiếp đến Customer &amp; Admin ngay khi hoàn tất</span>
                        </div>
                        <div class="d-flex gap-2">
                            <button class="btn btn-sm btn-outline-info rounded-pill px-3" onclick="location.reload();">
                                <i class="bi bi-arrow-clockwise me-1"></i> Làm Mới Dữ Liệu
                            </button>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-dark tech-table align-middle">
                            <thead>
                                <tr>
                                    <th class="ps-4">Mã Phiếu</th>
                                    <th>Khách Hàng Gửi Vợt</th>
                                    <th>Thông Số Vợt &amp; Dây Cước</th>
                                    <th>Sức Căng (Kg/Lbs)</th>
                                    <th>Kỹ Thuật Viên Phụ Trách</th>
                                    <th>Trạng Thái</th>
                                    <th>Ghi Chú Kỹ Thuật</th>
                                    <th class="text-end pe-4">Thao Tác KTV</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty tickets}">
                                        <c:forEach var="t" items="${tickets}">
                                            <tr>
                                                <td class="ps-4">
                                                    <span class="badge font-mono px-2.5 py-1.5 rounded-pill text-cyan fw-bold" style="background: rgba(6, 182, 212, 0.15); border: 1px solid rgba(6, 182, 212, 0.35); font-size: 0.85rem;">
                                                        #DV-${t.maPhieuDan}
                                                    </span>
                                                    <div class="small text-muted font-mono mt-1" style="font-size: 0.72rem;">
                                                        <i class="bi bi-clock me-1"></i><fmt:formatDate value="${t.ngayTiepNhan}" pattern="dd/MM HH:mm" />
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="fw-bold text-white fs-6 mb-1 d-flex align-items-center gap-1.5">
                                                        <i class="bi bi-person-fill text-info"></i>
                                                        <span>${not empty t.tenKhachHang ? fn:escapeXml(t.tenKhachHang) : 'Khách vãng lai'}</span>
                                                    </div>
                                                    <div class="d-flex align-items-center gap-2 flex-wrap">
                                                        <a href="tel:${fn:escapeXml(t.soDienThoai)}" class="text-decoration-none small font-mono text-cyan fw-semibold d-inline-flex align-items-center gap-1">
                                                            <i class="bi bi-telephone-fill" style="font-size: 0.72rem;"></i>${fn:escapeXml(t.soDienThoai)}
                                                        </a>
                                                        <c:if test="${t.maKhachHang > 0}">
                                                            <span class="badge rounded-pill bg-primary bg-opacity-25 text-info border border-primary border-opacity-30 font-mono" style="font-size:0.68rem;">KH #${t.maKhachHang}</span>
                                                        </c:if>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="fw-bold text-warning mb-1 fs-6 d-flex align-items-center gap-1.5">
                                                        <i class="bi bi-badge-ad text-warning"></i>
                                                        <span>${not empty t.tenVot ? fn:escapeXml(t.tenVot) : 'Vợt Cầu Lông'}</span>
                                                    </div>
                                                    <div class="small text-cyan font-mono mb-0.5">
                                                        <i class="bi bi-activity text-info me-1"></i>Dây: <strong class="text-white">${fn:escapeXml(t.loaiCuoc)}</strong>
                                                    </div>
                                                    <div class="small text-muted font-mono mb-0.5">
                                                        <i class="bi bi-diagram-3 me-1"></i>Kiểu đan: <span class="text-light">${fn:escapeXml(t.kieuDan)}</span>
                                                    </div>
                                                    <div class="small text-success font-mono">
                                                        <i class="bi bi-cash-coin me-1"></i>Phí: <fmt:formatNumber value="${t.tongChiPhi}" type="number" groupingUsed="true" />&nbsp;đồng
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="font-mono fs-5 fw-bold text-warning">
                                                        ${t.soKyCangKg} <span class="fs-7 fw-normal text-muted">kg</span>
                                                    </div>
                                                    <div class="font-mono small text-info mt-0.5">
                                                        ≈ ${t.soKyCangLbs} lbs
                                                    </div>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${empty t.kyThuatVien || t.kyThuatVien == 'Chờ Admin phân công' || t.kyThuatVien == 'Chờ KTV nhận'}">
                                                            <div class="d-flex flex-column gap-1.5">
                                                                <span class="badge rounded-pill bg-warning bg-opacity-20 text-warning border border-warning border-opacity-30 font-mono py-1 px-2.5">
                                                                    <i class="bi bi-hourglass-split me-1"></i>Chờ KTV nhận
                                                                </span>
                                                                <form action="${pageContext.request.contextPath}/technician" method="POST" class="d-inline">
                                                                    <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                    <input type="hidden" name="action" value="assignSelf" />
                                                                    <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                    <button type="submit" class="btn btn-sm btn-outline-info rounded-pill py-0.5 px-2.5 font-mono w-100" style="font-size:0.75rem;">
                                                                        <i class="bi bi-hand-index-thumb me-1"></i>Nhận đan ngay
                                                                    </button>
                                                                </form>
                                                            </div>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div class="d-inline-flex align-items-center gap-1.5 px-3 py-1.5 rounded-pill text-white" style="background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.35);">
                                                                <i class="bi bi-person-check-fill text-success"></i>
                                                                <span class="fw-bold font-mono small text-success">${fn:escapeXml(t.kyThuatVien)}</span>
                                                            </div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${t.trangThai == 'TIEP_NHAN'}">
                                                            <span class="badge-cyber badge-cyber-waiting">
                                                                <i class="bi bi-inbox"></i> Chờ Đan
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'DANG_DAN'}">
                                                            <span class="badge-cyber badge-cyber-stringing">
                                                                <span class="pulse-dot pulse-warning"></span> Đang Đan
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'HOAN_THANH'}">
                                                            <span class="badge-cyber badge-cyber-completed">
                                                                <span class="pulse-dot pulse-success"></span> Đã Xong
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-cyber badge-cyber-delivered">
                                                                <i class="bi bi-check-all text-success"></i> Đã Trả Khách
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <div class="small" style="max-width: 200px; line-height: 1.4;" title="${fn:escapeXml(t.ghiChu)}">
                                                        <c:choose>
                                                            <c:when test="${fn:contains(t.ghiChu, 'ĐÃ THANH TOÁN')}">
                                                                <span class="badge bg-success bg-opacity-20 text-success border border-success border-opacity-30 font-mono d-inline-block mb-1 px-2 py-0.5" style="font-size:0.68rem;">
                                                                    <i class="bi bi-patch-check-fill me-1"></i>ĐÃ THANH TOÁN
                                                                </span>
                                                                <div class="text-white-50 text-truncate">${fn:escapeXml(fn:replace(t.ghiChu, '[ĐÃ THANH TOÁN - DUYỆT BỞI ADMIN]', ''))}</div>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div class="text-white-50 text-truncate">${not empty t.ghiChu ? fn:escapeXml(t.ghiChu) : 'Không có ghi chú'}</div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </td>
                                                <td class="text-end pe-4">
                                                    <div class="d-flex align-items-center justify-content-end gap-1.5 flex-wrap">
                                                        <c:choose>
                                                            <c:when test="${t.trangThai == 'TIEP_NHAN'}">
                                                                <!-- Thao tác: KTV nhận đan & chuyển sang ĐANG_DAN -->
                                                                <form action="${pageContext.request.contextPath}/technician" method="POST" class="d-inline">
                                                                    <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                    <input type="hidden" name="action" value="updateStringing" />
                                                                    <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                    <input type="hidden" name="trangThai" value="DANG_DAN" />
                                                                    <input type="hidden" name="ghiChu" value="KTV ${fn:escapeXml(currentTech.hoTen)} đã tiếp nhận và đang căng trên máy điện tử" />
                                                                    <button type="submit" class="btn btn-tech-action">
                                                                        <i class="bi bi-play-fill me-1"></i> Lên Máy Đan
                                                                    </button>
                                                                </form>
                                                            </c:when>
                                                            <c:when test="${t.trangThai == 'DANG_DAN'}">
                                                                <!-- Thao tác: KTV mở modal báo cáo hoàn thành -->
                                                                <button type="button" class="btn btn-tech-complete" data-bs-toggle="modal" data-bs-target="#modalCompleteStringing_${t.maPhieuDan}">
                                                                    <i class="bi bi-check2-circle me-1"></i> Báo Cáo Đan Xong
                                                                </button>
                                                            </c:when>
                                                            <c:when test="${t.trangThai == 'HOAN_THANH'}">
                                                                <!-- Thao tác: Bàn giao vợt cho khách -->
                                                                <form action="${pageContext.request.contextPath}/technician" method="POST" class="d-inline">
                                                                    <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                    <input type="hidden" name="action" value="updateStringing" />
                                                                    <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                    <input type="hidden" name="trangThai" value="DA_TRA_KHACH" />
                                                                    <input type="hidden" name="ghiChu" value="Đã bàn giao vợt cho khách hàng" />
                                                                    <button type="submit" class="btn btn-sm btn-outline-success rounded-pill px-3">
                                                                        <i class="bi bi-box-arrow-up-right me-1"></i> Bàn Giao Khách
                                                                    </button>
                                                                </form>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="text-success small font-mono d-inline-flex align-items-center gap-1">
                                                                    <i class="bi bi-check2-all text-success"></i> Hoàn tất
                                                                </span>
                                                            </c:otherwise>
                                                        </c:choose>

                                                        <!-- Quick Edit Specs / Notes Modal Button -->
                                                        <button type="button" class="btn btn-sm btn-outline-secondary rounded-pill px-2.5 py-1 text-light border-secondary" data-bs-toggle="modal" data-bs-target="#modalEditSpecs_${t.maPhieuDan}" title="Chỉnh sửa thông số / ghi chú kỹ thuật">
                                                            <i class="bi bi-pencil-square"></i>
                                                        </button>
                                                    </div>
                                                </td>
                                            </tr>

                                            <!-- Modal Báo Cáo Đan Xong & Gửi Thông Báo Khách + Admin -->
                                            <div class="modal fade modal-cyber" id="modalCompleteStringing_${t.maPhieuDan}" tabindex="-1" aria-hidden="true">
                                                <div class="modal-dialog modal-dialog-centered">
                                                    <div class="modal-content">
                                                        <form action="${pageContext.request.contextPath}/technician" method="POST">
                                                            <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                            <input type="hidden" name="action" value="updateStringing" />
                                                            <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                            <input type="hidden" name="trangThai" value="HOAN_THANH" />
                                                            <div class="modal-header">
                                                                <h6 class="modal-title heading-font fw-bold text-white d-flex align-items-center gap-2">
                                                                    <i class="bi bi-check-circle-fill text-success"></i>
                                                                    Nghiệm Thu &amp; Báo Cáo Đan Vợt #${t.maPhieuDan}
                                                                </h6>
                                                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                                            </div>
                                                            <div class="modal-body p-4">
                                                                <div class="p-3 rounded-3 mb-3" style="background: rgba(255,255,255,0.03); border: 1px solid rgba(255,255,255,0.08);">
                                                                    <div class="fw-bold text-white">${fn:escapeXml(t.tenVot)}</div>
                                                                    <div class="small text-muted">Khách: ${fn:escapeXml(t.tenKhachHang)} (${fn:escapeXml(t.soDienThoai)})</div>
                                                                    <div class="small text-info font-mono mt-1">Dây cước: ${fn:escapeXml(t.loaiCuoc)}</div>
                                                                </div>

                                                                <div class="row g-3 mb-3">
                                                                    <div class="col-6">
                                                                        <label class="form-label small text-muted">Mức căng thực tế (Kg) <span class="text-danger">*</span></label>
                                                                        <input type="number" step="0.1" name="soKyCangKg" class="form-control font-mono" value="${t.soKyCangKg}" required>
                                                                    </div>
                                                                    <div class="col-6">
                                                                        <label class="form-label small text-muted">Kiểu nút thắt</label>
                                                                        <select name="kieuDan" class="form-select">
                                                                            <option value="4 Nút Yonex" ${t.kieuDan == '4 Nút Yonex' ? 'selected' : ''}>4 Nút Yonex Chuẩn</option>
                                                                            <option value="2 Nút Cổ Điển" ${t.kieuDan == '2 Nút Cổ Điển' ? 'selected' : ''}>2 Nút Cổ Điển</option>
                                                                            <option value="Haribito Nhật Bản" ${t.kieuDan == 'Haribito Nhật Bản' ? 'selected' : ''}>Haribito Nhật Bản</option>
                                                                        </select>
                                                                    </div>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label small text-muted">Ghi chú chất lượng mặt vợt &amp; âm nổ</label>
                                                                    <textarea name="ghiChu" class="form-control" rows="3" placeholder="Ví dụ: Đã test âm nổ đanh giòn, kiểm tra gen bảo vệ khung hoàn hảo, không có vết cọ xát. Vợt đã sẵn sàng nhận tại shop.">Mặt cước đanh giòn, gen vợt bảo vệ hoàn hảo. Đã test âm nổ chuẩn.</textarea>
                                                                </div>

                                                                <div class="p-2.5 rounded-3" style="background: rgba(16, 185, 129, 0.1); border: 1px dashed rgba(16, 185, 129, 0.4);">
                                                                    <div class="small text-success d-flex align-items-center gap-1.5">
                                                                        <i class="bi bi-broadcast"></i>
                                                                        <span>Hệ thống tự động phát thông báo đến <strong>Khách Hàng</strong> và <strong>Admin</strong> ngay khi bạn xác nhận.</span>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer">
                                                                <button type="button" class="btn btn-sm btn-light border-0" data-bs-dismiss="modal">Hủy</button>
                                                                <button type="submit" class="btn btn-sm btn-success fw-bold px-4">
                                                                    <i class="bi bi-send-fill me-1"></i> Hoàn Tất &amp; Gửi Báo Cáo
                                                                </button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Modal Chỉnh Sửa Thông Số Kỹ Thuật & Ghi Chú (Tất cả trạng thái) -->
                                            <div class="modal fade modal-cyber" id="modalEditSpecs_${t.maPhieuDan}" tabindex="-1" aria-hidden="true">
                                                <div class="modal-dialog modal-dialog-centered">
                                                    <div class="modal-content">
                                                        <form action="${pageContext.request.contextPath}/technician" method="POST">
                                                            <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                            <input type="hidden" name="action" value="updateStringing" />
                                                            <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                            <div class="modal-header">
                                                                <h6 class="modal-title heading-font fw-bold text-white d-flex align-items-center gap-2">
                                                                    <i class="bi bi-sliders text-info"></i>
                                                                    Chỉnh Sửa Thông Số Phiếu #${t.maPhieuDan}
                                                                </h6>
                                                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                                            </div>
                                                            <div class="modal-body p-4">
                                                                <div class="p-3 rounded-3 mb-3" style="background: rgba(255,255,255,0.03); border: 1px solid rgba(255,255,255,0.08);">
                                                                    <div class="fw-bold text-warning fs-6">${fn:escapeXml(t.tenVot)}</div>
                                                                    <div class="small text-light">Khách: <strong>${fn:escapeXml(t.tenKhachHang)}</strong> (${fn:escapeXml(t.soDienThoai)})</div>
                                                                    <div class="small text-info font-mono mt-1">Dây cước: ${fn:escapeXml(t.loaiCuoc)}</div>
                                                                </div>

                                                                <div class="row g-3 mb-3">
                                                                    <div class="col-6">
                                                                        <label class="form-label small text-muted">Trạng Thái Tiến Độ</label>
                                                                        <select name="trangThai" class="form-select font-mono">
                                                                            <option value="TIEP_NHAN" ${t.trangThai == 'TIEP_NHAN' ? 'selected' : ''}>Chờ Lên Máy (TIEP_NHAN)</option>
                                                                            <option value="DANG_DAN" ${t.trangThai == 'DANG_DAN' ? 'selected' : ''}>Đang Đan (DANG_DAN)</option>
                                                                            <option value="HOAN_THANH" ${t.trangThai == 'HOAN_THANH' ? 'selected' : ''}>Đã Xong (HOAN_THANH)</option>
                                                                            <option value="DA_TRA_KHACH" ${t.trangThai == 'DA_TRA_KHACH' ? 'selected' : ''}>Đã Trả Khách (DA_TRA_KHACH)</option>
                                                                        </select>
                                                                    </div>
                                                                    <div class="col-6">
                                                                        <label class="form-label small text-muted">Kỹ Thuật Viên Phụ Trách</label>
                                                                        <input type="text" name="kyThuatVien" class="form-control" value="${not empty t.kyThuatVien ? fn:escapeXml(t.kyThuatVien) : fn:escapeXml(currentTech.hoTen)}">
                                                                    </div>
                                                                </div>

                                                                <div class="row g-3 mb-3">
                                                                    <div class="col-6">
                                                                        <label class="form-label small text-muted">Mức Căng (Kg)</label>
                                                                        <input type="number" step="0.1" name="soKyCangKg" class="form-control font-mono" value="${t.soKyCangKg}" required>
                                                                    </div>
                                                                    <div class="col-6">
                                                                        <label class="form-label small text-muted">Kiểu Nút Đan</label>
                                                                        <select name="kieuDan" class="form-select">
                                                                            <option value="4 Nút Yonex" ${t.kieuDan == '4 Nút Yonex' ? 'selected' : ''}>4 Nút Yonex Chuẩn</option>
                                                                            <option value="2 Nút Cổ Điển" ${t.kieuDan == '2 Nút Cổ Điển' ? 'selected' : ''}>2 Nút Cổ Điển</option>
                                                                            <option value="Haribito Nhật Bản" ${t.kieuDan == 'Haribito Nhật Bản' ? 'selected' : ''}>Haribito Nhật Bản</option>
                                                                        </select>
                                                                    </div>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label small text-muted">Ghi Chú Kỹ Thuật / Khách Hàng</label>
                                                                    <textarea name="ghiChu" class="form-control" rows="3">${fn:escapeXml(t.ghiChu)}</textarea>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer">
                                                                <button type="button" class="btn btn-sm btn-light border-0" data-bs-dismiss="modal">Đóng</button>
                                                                <button type="submit" class="btn btn-sm btn-info fw-bold px-4 text-dark">
                                                                    <i class="bi bi-save-fill me-1"></i> Lưu Thay Đổi
                                                                </button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="8" class="text-center py-5 text-muted">
                                                <i class="bi bi-check2-circle fs-1 d-block mb-2 text-secondary"></i>
                                                Hiện tại không có phiếu đan vợt nào cần xử lý.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- TAB 2: WARRANTY BAY -->
                <div class="tab-pane fade" id="warranty-bay" role="tabpanel">
                    <div class="p-3 bg-dark bg-opacity-50 border-bottom border-secondary border-opacity-25 d-flex justify-content-between align-items-center flex-wrap gap-2">
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge bg-info bg-opacity-25 text-info font-mono">Tra cứu &amp; Thẩm định vết nứt / gãy khung Laser Serial</span>
                            <span class="text-muted small">| Kết luận giám định kỹ thuật gửi trực tiếp về Khách Hàng &amp; Quản trị viên</span>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-dark tech-table align-middle">
                            <thead>
                                <tr>
                                    <th class="ps-4">Mã BH</th>
                                    <th>Mã Serial Laser</th>
                                    <th>Cây Vợt Khung Cầu Lông</th>
                                    <th>Thời Hạn &amp; Hiệu Lực</th>
                                    <th>Lý Do Yêu Cầu Bảo Hành</th>
                                    <th>Trạng Thái</th>
                                    <th>Kết Luận Thẩm Định</th>
                                    <th class="text-end pe-4">Thao Tác Thẩm Định</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty warranties}">
                                        <c:forEach var="w" items="${warranties}">
                                            <tr>
                                                <td class="ps-4 font-mono fw-bold text-success">${w.maPhieuBaoHanh}</td>
                                                <td>
                                                    <span class="badge bg-dark border border-secondary font-mono text-warning px-2.5 py-1">
                                                        <i class="bi bi-upc-scan me-1"></i>${fn:escapeXml(w.serialVot)}
                                                    </span>
                                                </td>
                                                <td>
                                                    <div class="fw-bold text-white">${fn:escapeXml(w.tenSanPham)}</div>
                                                    <div class="small text-muted font-mono">Đơn hàng: #DH${w.maDonHang} | Khách: KH-${w.maKhachHang}</div>
                                                </td>
                                                <td>
                                                    <div class="mb-1">
                                                        <span class="badge ${w.soNgayConLai > 0 ? 'bg-success text-white' : 'bg-danger text-white'} px-2 py-0.5 rounded-pill font-mono" style="font-size: 0.72rem;">
                                                            <i class="bi bi-clock-history me-1"></i>${w.thoiHanConLaiText}
                                                        </span>
                                                    </div>
                                                    <div class="small text-muted">Thời hạn: ${w.thoiHanThang} Tháng (Đến <fmt:formatDate value="${w.ngayHetHan}" pattern="dd/MM/yyyy" />)</div>
                                                </td>
                                                <td>
                                                    <div class="small text-muted text-break" style="max-width: 200px;">
                                                        <c:out value="${not empty w.lyDoBaoHanh ? w.lyDoBaoHanh : 'Kích hoạt bảo hành điện tử chính hãng'}" />
                                                    </div>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${w.trangThai == 'HIEU_LUC' || w.trangThai == 'DUOC_BAO_HANH'}">
                                                            <span class="badge-cyber badge-cyber-completed">
                                                                <i class="bi bi-shield-check"></i> Có Hiệu Lực
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${w.trangThai == 'DANG_XU_LY'}">
                                                            <span class="badge-cyber badge-cyber-stringing">
                                                                <span class="pulse-dot pulse-warning"></span> Chờ Thẩm Định
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-cyber badge-cyber-delivered">
                                                                <i class="bi bi-x-circle text-danger"></i> Từ Chối / Hết Hạn
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <div class="small text-white text-break" style="max-width: 220px;">
                                                        <c:out value="${not empty w.ketQuaThamDinh ? w.ketQuaThamDinh : 'Chưa có biên bản thẩm định'}" />
                                                    </div>
                                                </td>
                                                <td class="text-end pe-4">
                                                    <button type="button" class="btn btn-sm btn-outline-info rounded-pill px-3" data-bs-toggle="modal" data-bs-target="#modalAssessWarranty_${w.maBaoHanh}">
                                                        <i class="bi bi-search me-1"></i> Giám Định Vợt
                                                    </button>
                                                </td>
                                            </tr>

                                            <!-- Modal Giám Định Vết Gãy / Lỗi Sơn / Sụp Gen Khung Vợt -->
                                            <div class="modal fade modal-cyber" id="modalAssessWarranty_${w.maBaoHanh}" tabindex="-1" aria-hidden="true">
                                                <div class="modal-dialog modal-dialog-centered">
                                                    <div class="modal-content">
                                                        <form action="${pageContext.request.contextPath}/technician" method="POST">
                                                            <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                            <input type="hidden" name="action" value="updateWarranty" />
                                                            <input type="hidden" name="id" value="${w.maBaoHanh}" />
                                                            <div class="modal-header">
                                                                <h6 class="modal-title heading-font fw-bold text-white d-flex align-items-center gap-2">
                                                                    <i class="bi bi-shield-shaded text-info"></i>
                                                                    Biên Bản Giám Định Khung Vợt #${w.maBaoHanh}
                                                                </h6>
                                                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                                            </div>
                                                            <div class="modal-body p-4">
                                                                <div class="p-3 rounded-3 mb-3" style="background: rgba(255,255,255,0.03); border: 1px solid rgba(255,255,255,0.08);">
                                                                    <div class="fw-bold text-white">${fn:escapeXml(w.tenSanPham)}</div>
                                                                    <div class="d-flex align-items-center gap-2 mt-1">
                                                                        <span class="badge bg-success-subtle text-success border font-mono small">${w.maPhieuBaoHanh}</span>
                                                                        <span class="small font-mono text-warning">Serial Laser: ${fn:escapeXml(w.serialVot)}</span>
                                                                    </div>
                                                                    <div class="mt-1 small text-info"><i class="bi bi-clock-history me-1"></i>${w.thoiHanConLaiText}</div>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label small text-muted">Kết luận thẩm định bảo hành <span class="text-danger">*</span></label>
                                                                    <select name="trangThai" class="form-select font-mono" required>
                                                                        <option value="HIEU_LUC" ${w.trangThai == 'HIEU_LUC' ? 'selected' : ''}>HIEU_LUC - Chấp nhận bảo hành đổi vợt mới</option>
                                                                        <option value="DANG_XU_LY" ${w.trangThai == 'DANG_XU_LY' ? 'selected' : ''}>DANG_XU_LY - Đang gửi hãng giám định vết nứt</option>
                                                                        <option value="TU_CHOI_DO_VA_CHAM" ${w.trangThai == 'TU_CHOI_DO_VA_CHAM' ? 'selected' : ''}>TU_CHOI_DO_VA_CHAM - Từ chối bảo hành do đấu kiếm/va chạm ngoài sân</option>
                                                                    </select>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label small text-muted">Chi tiết kỹ thuật giám định (Dưới kính lúp / máy soi carbon)</label>
                                                                    <textarea name="ketQuaThamDinh" class="form-control" rows="3" required placeholder="Ghi rõ: Phát hiện nứt góc 12h do lỗi bọt khí kết cấu carbon nhà sản xuất HOẶC vết trầy sâu do va đập ngoại lực...">${not empty w.ketQuaThamDinh ? fn:escapeXml(w.ketQuaThamDinh) : 'Khung vợt nứt góc 12h tự nhiên do lỗi kết cấu carbon của nhà sản xuất, gen không bị biến dạng. Đủ điều kiện bảo hành 1 đổi 1 theo chính sách hãng.'}</textarea>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label small text-muted">Hẹn ngày trả sản phẩm cho khách hàng</label>
                                                                    <input type="date" name="ngayHenTra" class="form-control font-mono" value="${w.ngayHenTraFormatted != '' ? fn:substring(w.ngayHenTraFormatted,6,10).concat('-').concat(fn:substring(w.ngayHenTraFormatted,3,5)).concat('-').concat(fn:substring(w.ngayHenTraFormatted,0,2)) : ''}">
                                                                    <span class="text-muted" style="font-size: 0.72rem;">Hệ thống sẽ gửi thông báo trực tiếp cho Khách Hàng kèm ngày hẹn trả.</span>
                                                                </div>

                                                                <div class="p-2.5 rounded-3" style="background: rgba(6, 182, 212, 0.1); border: 1px dashed rgba(6, 182, 212, 0.4);">
                                                                    <div class="small text-info d-flex align-items-center gap-1.5">
                                                                        <i class="bi bi-bell-fill"></i>
                                                                        <span>Thông báo kết quả thẩm định sẽ được gửi tức thì cho <strong>Khách Hàng</strong> và <strong>Admin</strong>.</span>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer">
                                                                <button type="button" class="btn btn-sm btn-light border-0" data-bs-dismiss="modal">Đóng</button>
                                                                <button type="submit" class="btn btn-sm btn-info text-white fw-bold px-4">
                                                                    <i class="bi bi-save me-1"></i> Lưu Kết Quả &amp; Thông Báo
                                                                </button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="8" class="text-center py-5 text-muted">
                                                <i class="bi bi-shield-check fs-1 d-block mb-2 text-secondary"></i>
                                                Chưa có hồ sơ bảo hành nào cần thẩm định.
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

    <jsp:include page="/views/layout/footer_v2.jsp" />

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
