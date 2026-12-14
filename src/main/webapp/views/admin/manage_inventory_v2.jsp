<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Quản Lý Kho & Cảnh Báo Tồn Kho - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" crossorigin="anonymous">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
            --primary-gradient: linear-gradient(135deg, #059669 0%, #10b981 100%);
            --bg-body: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --border-card: #cbd5e1;
        }

        body {
            background: var(--bg-body);
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            color: var(--text-main);
            -webkit-font-smoothing: antialiased;
        }

        /* Modern Card đồng bộ với Quản lý Sản phẩm */
        .modern-card {
            border: 1px solid var(--border-card);
            border-radius: 20px;
            box-shadow: 0 10px 25px -5px rgba(15, 23, 42, 0.05), 0 8px 10px -6px rgba(15, 23, 42, 0.03);
            background: var(--card-bg);
            transition: all 0.3s ease;
            overflow: hidden;
        }
        .modern-card:hover {
            box-shadow: 0 20px 35px -10px rgba(5, 150, 105, 0.08), 0 10px 15px -5px rgba(15, 23, 42, 0.04);
            border-color: #94a3b8;
        }

        /* Mini Stat Card đồng bộ */
        .mini-stat-card {
            border: 1px solid var(--border-card);
            border-radius: 20px;
            background: var(--card-bg);
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.03);
            transition: all 0.3s ease;
        }
        .mini-stat-card:hover {
            transform: translateY(-4px);
            border-color: #10b981;
            box-shadow: 0 12px 24px -6px rgba(5, 150, 105, 0.12);
        }

        /* Form bộ lọc */
        .filter-container .form-control, .filter-container .form-select {
            border-radius: 12px;
            border: 1.5px solid var(--border-color);
            padding: 0.75rem 1rem;
            font-size: 0.9rem;
            background-color: #060911;
            color: var(--text-main);
            transition: all 0.2s ease;
        }
        .filter-container .form-control:focus, .filter-container .form-select:focus {
            box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.12);
            border-color: var(--bs-primary);
            background-color: rgba(15, 23, 42, 0.9);
        }

        .filter-tab-btn {
            border-radius: 9999px;
            padding: 0.45rem 1rem;
            font-size: 0.82rem;
            font-weight: 600;
            transition: all 0.2s ease;
            text-decoration: none;
            color: #475569;
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid #e2e8f0;
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
        }
        .filter-tab-btn:hover {
            color: #059669;
            border-color: #059669;
            background: rgba(5, 150, 105, 0.05);
        }
        .filter-tab-btn.active {
            background: #059669;
            color: #ffffff;
            border-color: #059669;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.25);
        }

        /* Bảng dữ liệu đồng bộ */
        .product-table th {
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: #475569;
            background: #060911;
            border-bottom: 2px solid var(--border-color);
            padding: 1rem 1.25rem;
        }
        .product-table td {
            padding: 1.1rem 1.25rem;
            vertical-align: middle;
            border-bottom: 1px solid #f1f5f9;
            font-size: 0.9rem;
        }
        .product-table tbody tr {
            transition: background-color 0.2s ease;
        }
        .product-table tbody tr:hover {
            background-color: #060911;
        }

        .product-img {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            object-fit: contain;
            border: 1px solid var(--border-color);
            background: rgba(15, 23, 42, 0.9);
            box-shadow: 0 2px 6px rgba(15, 23, 42, 0.05);
            transition: transform 0.2s ease;
        }
        .product-table tbody tr:hover .product-img {
            transform: scale(1.05);
        }

        .badge-custom-success {
            background-color: #d1fae5;
            color: #059669;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 0.4em 0.8em;
            border-radius: 8px;
        }
        .badge-custom-warning {
            background-color: #fee2e2;
            color: #dc2626;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 0.4em 0.8em;
            border-radius: 8px;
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

        <!-- Main Content Wrapper (Header on top, Content middle, Footer bottom) -->
        <div class="admin-main-wrap">
            <!-- Admin Top Header Info Bar -->
            <jsp:include page="/views/layout/admin_header_v2.jsp" />

            <!-- Content Area -->
            <main class="admin-main-content">
                <!-- Apex 2026 VIP PRO Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                    <div class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block pointer-events-none">
                        <i class="bi bi-boxes" style="font-size: 8rem; color: #10b981; line-height: 0;"></i>
                    </div>
                    <div class="position-relative" style="z-index: 2;">
                        <div class="d-flex align-items-center gap-2 mb-2">
                            <span class="vip-hologram-tag">
                                <i class="bi bi-box-seam-fill me-1"></i>Kho &amp; Logistics
                            </span>
                            <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1" style="background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.3);">
                                <span class="live-beacon-pulse me-1"></span>
                                Kiểm Soát &amp; Cảnh Báo Realtime
                            </span>
                        </div>
                        <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                            Quản Lý Kho &amp; <span class="vip-shimmer-text-gold">Cảnh Báo Tồn Kho</span>
                        </h2>
                        <p class="admin-hero-sub text-white-50 mb-0">
                            Hệ thống kiểm soát kho hàng &bull; Cảnh báo tồn kho thời gian thực &bull; Nhập hàng nhanh
                        </p>
                    </div>
                    <div class="d-flex align-items-center gap-2 position-relative" style="z-index: 2;">
                        <a href="${pageContext.request.contextPath}/admin/export?type=products" class="btn btn-outline-light rounded-pill px-3.5 py-2 shadow-sm fw-semibold text-white" style="border-color: rgba(255,255,255,0.25); backdrop-filter: blur(10px);">
                            <i class="bi bi-file-earmark-excel me-1 text-success"></i> Xuất Báo Cáo Kho (CSV)
                        </a>
                    </div>
                </div>

                <!-- Flash messages -->
                <c:if test="${not empty sessionScope.successMessage}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 py-2.5 px-3.5 small shadow-sm border-0 mb-4" role="alert" style="background:#ecfdf5;color:#065f46;border-left:5px solid #059669 !important;">
                        <i class="bi bi-check-circle-fill me-1.5 fs-6 text-success"></i> ${sessionScope.successMessage}
                        <button type="button" class="btn-close py-2.5 shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="successMessage" scope="session" />
                </c:if>

                <!-- 4 Mini Stat Cards Vivid VIP PRO -->
                <div class="row g-3 mb-4">
                    <div class="col-xl-3 col-md-6">
                        <div class="mini-stat-card mini-stat-emerald card p-4 h-100 border-0">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <span class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Tổng Cây Vợt Trong Kho</span>
                                    <h3 class="fw-black mb-0 mt-1 counter-val" data-count="${totalItemsInWarehouse}" style="font-size: 2.2rem;"><fmt:formatNumber value="${totalItemsInWarehouse}" /></h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Tổng sản phẩm tồn kho</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-boxes fs-3"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="mini-stat-card mini-stat-cyan card p-4 h-100 border-0">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <span class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Giá Trị Tồn Kho</span>
                                    <h4 class="fw-black mb-0 mt-1" style="font-size: 1.4rem;"><fmt:formatNumber value="${totalInventoryValue}" type="currency" currencySymbol=" đồng" maxFractionDigits="0" /></h4>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Tổng giá trị tài sản</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-cash-stack fs-3"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="mini-stat-card mini-stat-gold card p-4 h-100 border-0">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <span class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Sắp Hết Hàng (&le; ${threshold})</span>
                                    <h3 class="fw-black mb-0 mt-1 counter-val" data-count="${lowStockCount}" style="font-size: 2.2rem;">${lowStockCount}</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Cần đặt nhập hàng sớm</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-exclamation-triangle fs-3"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="mini-stat-card mini-stat-crimson card p-4 h-100 border-0">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <span class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Đã Hết Hàng (0)</span>
                                    <h3 class="fw-black mb-0 mt-1 counter-val" data-count="${outOfStockCount}" style="font-size: 2.2rem;">${outOfStockCount}</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Cần nhập ngươnǵ khẩn cấp</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-x-octagon fs-3"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Modern Card Filter & Live Search Toolbar -->
                <div class="modern-card card mb-4 filter-container border-0 admin-glass-card">
                    <div class="card-body p-4">
                        <div class="row g-3 align-items-center">
                            <!-- Live Search Input -->
                            <div class="col-lg-4 col-md-6">
                                <div class="input-group">
                                    <span class="input-group-text  border-end-0 rounded-start-pill ps-3.5 text-muted border-color"><i class="bi bi-search"></i></span>
                                    <input type="text" id="searchInventoryKeyword" class="form-control border-start-0 ps-0" placeholder="Tìm nhanh theo Tên vợt, Mã ID, Thương hiệu...">
                                </div>
                            </div>

                            <!-- Filter Pills -->
                            <div class="col-lg-5 col-md-6 d-flex flex-wrap align-items-center gap-2">
                                <a href="${pageContext.request.contextPath}/admin/inventory?filter=ALL&amp;threshold=${threshold}" class="filter-tab-btn ${currentFilter == 'ALL' ? 'active' : ''}">
                                    Tất cả (${totalProducts})
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/inventory?filter=LOW_STOCK&amp;threshold=${threshold}" class="filter-tab-btn ${currentFilter == 'LOW_STOCK' ? 'active' : ''}">
                                    <i class="bi bi-exclamation-triangle me-1"></i>Sắp hết (${lowStockCount})
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/inventory?filter=OUT_OF_STOCK&amp;threshold=${threshold}" class="filter-tab-btn ${currentFilter == 'OUT_OF_STOCK' ? 'active' : ''}">
                                    <i class="bi bi-x-circle me-1"></i>Hết (${outOfStockCount})
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/inventory?filter=IN_STOCK&amp;threshold=${threshold}" class="filter-tab-btn ${currentFilter == 'IN_STOCK' ? 'active' : ''}">
                                    <i class="bi bi-check-circle me-1"></i>Tồn tốt (${normalStockCount})
                                </a>
                            </div>

                            <!-- Threshold Form -->
                            <div class="col-lg-3 col-md-12 d-flex justify-content-lg-end">
                                <form action="${pageContext.request.contextPath}/admin/inventory" method="GET" class="d-flex align-items-center gap-2 m-0">
                                    <input type="hidden" name="filter" value="${fn:escapeXml(currentFilter)}" />
                                    <label class="small text-muted fw-semibold mb-0 text-nowrap">Ngưỡng:</label>
                                    <input type="number" name="threshold" class="form-control form-control-sm text-center rounded-pill" style="width: 65px;" value="${threshold}" min="1" max="100" />
                                    <button type="submit" class="btn btn-sm btn-outline-success rounded-pill px-3 fw-bold">Cập nhật</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Modern Card Table Đồng Bộ Với Quản Lý Sản Phẩm -->
                <div class="modern-card card mb-4 border-0 admin-glass-card overflow-hidden">
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0 product-table admin-table-luxury" id="inventoryTable" style="min-width: 1060px;">
                                <thead>
                                    <tr>
                                        <th style="width: 80px; white-space: nowrap !important;" class="ps-4 text-nowrap">ID</th>
                                        <th style="min-width: 280px;">Sản Phẩm</th>
                                        <th style="width: 170px; min-width: 160px; white-space: nowrap !important;" class="text-nowrap">Thương Hiệu</th>
                                        <th style="width: 170px; min-width: 160px; white-space: nowrap !important;" class="text-end text-nowrap">Đơn Giá</th>
                                        <th style="width: 150px; min-width: 140px; white-space: nowrap !important;" class="text-center text-nowrap">Tồn Kho Hiện Tại</th>
                                        <th class="text-center pe-4 text-nowrap" style="width: 250px; min-width: 240px; white-space: nowrap !important;">Cập Nhật Nhanh Kho</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr id="searchNoResultRow" style="display: none;">
                                        <td colspan="6" class="text-center py-5 text-muted">
                                            <i class="bi bi-inbox fs-2 d-block mb-2 text-secondary opacity-50"></i>
                                            Không tìm thấy sản phẩm nào phù hợp với từ khóa tìm kiếm.
                                        </td>
                                    </tr>
                                    <c:choose>
                                        <c:when test="${empty products}">
                                            <tr id="emptyRowGlobal">
                                                <td colspan="6" class="text-center py-5 text-muted">
                                                    <i class="bi bi-inbox fs-2 d-block mb-2 text-secondary opacity-50"></i>
                                                    Không có sản phẩm nào trong tiêu chí lọc hiện tại.
                                                </td>
                                            </tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="p" items="${products}">
                                                <tr data-stock="${p.soLuongTon}">
                                                    <td class="fw-bold ps-4 text-nowrap" style="color: #475569; white-space: nowrap !important;">#${p.maSanPham}</td>
                                                    <td>
                                                        <div class="d-flex align-items-center">
                                                            <c:choose>
                                                                <c:when test="${empty p.anhChinh}">
                                                                    <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" class="product-img me-3" alt="No Image">
                                                                </c:when>
                                                                <c:when test="${fn:startsWith(p.anhChinh, 'http')}">
                                                                    <img src="${p.anhChinh}" class="product-img me-3" alt="${fn:escapeXml(p.tenSanPham)}" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <c:set var="invImg" value="${fn:startsWith(p.anhChinh, '/') ? p.anhChinh : ('/' += p.anhChinh)}" />
                                                                    <img src="${pageContext.request.contextPath}${invImg}" class="product-img me-3" alt="${fn:escapeXml(p.tenSanPham)}" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                                                </c:otherwise>
                                                            </c:choose>
                                                            <div>
                                                                <div class="fw-bold text-dark">${fn:escapeXml(p.tenSanPham)}</div>
                                                                <small class="text-muted">${fn:escapeXml(p.trongLuong)} | ${fn:escapeXml(p.doCung)}</small>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td class="text-nowrap" style="white-space: nowrap !important;"><span class=" border px-2.5 py-1 rounded-pill text-white">${fn:escapeXml(p.thuongHieu)}</span></td>
                                                    <td class="text-end fw-semibold text-danger text-nowrap" style="white-space: nowrap !important;">
                                                        <fmt:formatNumber value="${p.gia}" type="number" maxFractionDigits="0" />&nbsp;đồng
                                                    </td>
                                                    <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                        <c:choose>
                                                            <c:when test="${p.soLuongTon == 0}">
                                                                <span class="badge-custom-warning rounded-pill px-3 py-1.5 fw-bold d-inline-block">
                                                                    <i class="bi bi-x-octagon-fill me-1"></i>Hết hàng (0)
                                                                </span>
                                                            </c:when>
                                                            <c:when test="${p.soLuongTon <= threshold}">
                                                                <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-3 py-1.5 fw-bold d-inline-block">
                                                                    <i class="bi bi-exclamation-triangle-fill me-1"></i>Sắp hết (${p.soLuongTon})
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge-custom-success rounded-pill px-3 py-1.5 fw-bold d-inline-block">
                                                                    <i class="bi bi-check-circle-fill me-1"></i>Còn ${p.soLuongTon}
                                                                </span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-center pe-4 text-nowrap" style="white-space: nowrap !important;">
                                                        <form action="${pageContext.request.contextPath}/admin/inventory" method="POST" class="d-inline-flex gap-2 align-items-center justify-content-center m-0">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                            <input type="hidden" name="action" value="quick-update-stock" />
                                                            <input type="hidden" name="productId" value="${p.maSanPham}" />
                                                            <input type="hidden" name="filter" value="${fn:escapeXml(currentFilter)}" />
                                                            <input type="hidden" name="threshold" value="${threshold}" />
                                                            <input type="number" name="quantity" class="form-control form-control-sm text-center rounded-pill" style="width: 75px;" value="${p.soLuongTon}" min="0" max="9999" required />
                                                            <button type="submit" class="btn btn-sm btn-primary rounded-pill px-3 text-nowrap fw-semibold text-white shadow-sm" style="background: var(--primary-gradient); border: none;">
                                                                <i class="bi bi-check-lg"></i> Lưu
                                                            </button>
                                                        </form>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>

            <!-- Footer At Bottom Spanning Full Width -->
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const searchInput = document.getElementById("searchInventoryKeyword");
            const tableRows = document.querySelectorAll("#inventoryTable tbody tr:not(#emptyRowGlobal):not(#searchNoResultRow)");
            const noResultRow = document.getElementById("searchNoResultRow");

            if (searchInput) {
                let debounceTimer;
                searchInput.addEventListener("input", function() {
                    clearTimeout(debounceTimer);
                    debounceTimer = setTimeout(function() {
                        const keyword = searchInput.value.toLowerCase().trim();
                        let visibleCount = 0;
                        tableRows.forEach(row => {
                            const idCell = row.querySelector("td:nth-child(1)") ? row.querySelector("td:nth-child(1)").textContent.toLowerCase() : "";
                            const nameCell = row.querySelector("td:nth-child(2)") ? row.querySelector("td:nth-child(2)").textContent.toLowerCase() : "";
                            const brandCell = row.querySelector("td:nth-child(3)") ? row.querySelector("td:nth-child(3)").textContent.toLowerCase() : "";

                            if (idCell.includes(keyword) || nameCell.includes(keyword) || brandCell.includes(keyword)) {
                                row.style.display = "";
                                visibleCount++;
                            } else {
                                row.style.display = "none";
                            }
                        });

                        if (noResultRow) {
                            noResultRow.style.display = (visibleCount === 0 && tableRows.length > 0) ? "" : "none";
                        }
                    }, 150);
                });
            }
        });
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
