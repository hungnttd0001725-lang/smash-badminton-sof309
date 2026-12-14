<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Danh Mục - Badminton Shop VIP Admin</title>
    <!-- Bootstrap 5.3.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <!-- Google Fonts Outfit & Plus Jakarta Sans & JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Canonical Admin Modern CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
<div class="admin-shell">
    <!-- Left Sidebar -->
    <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

    <!-- Right Main Wrapper (100% Viewport, Zero Horizontal Scroll) -->
    <div class="admin-main-wrap">
        <!-- Topbar -->
        <jsp:include page="/views/layout/admin_header_v2.jsp" />

        <!-- Main Content Area -->
        <main class="admin-main-content">
            <!-- Apex 2026 VIP PRO Hero Banner -->
            <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                <div class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block pointer-events-none">
                    <i class="bi bi-folder-fill" style="font-size: 8rem; color: #10b981; line-height: 0;"></i>
                </div>
                <div class="position-relative" style="z-index: 2;">
                    <div class="d-flex align-items-center gap-2 mb-2">
                        <span class="vip-hologram-tag">
                            <i class="bi bi-folder-fill me-1"></i>Ngành Hàng &amp; Phân Loại
                        </span>
                        <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1" style="background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.3);">
                            <span class="live-beacon-pulse me-1"></span>
                            Chuẩn Phân Cấp Sản Phẩm Quốc Tế
                        </span>
                    </div>
                    <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                        Quản Lý <span class="vip-shimmer-text-gold">Danh Mục</span>
                    </h2>
                    <p class="admin-hero-sub text-white-50 mb-0">
                        Phân loại ngành hàng vợt, giày, phụ kiện &amp; thiết bị thể thao cầu lông chuyên nghiệp.
                    </p>
                </div>
                <div class="d-flex align-items-center gap-2 flex-wrap position-relative" style="z-index: 2;">
                    <span class="badge rounded-pill fw-bold text-white px-3 py-2 shadow-sm" style="background: rgba(255,255,255,0.15); backdrop-filter: blur(10px); border: 1px solid rgba(255,255,255,0.25);">
                        <i class="bi bi-collection me-1 text-warning"></i>${fn:length(categories)} Danh Mục
                    </span>
                    <a href="${pageContext.request.contextPath}/admin/categories?action=add"
                       class="btn btn-emerald-glow rounded-pill px-4 py-2.5 fw-bold shadow-lg text-white"
                       style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);">
                        <i class="bi bi-plus-circle-fill me-1"></i> Thêm Danh Mục Mới
                    </a>
                </div>
            </div>

            <!-- Alerts -->
            <c:if test="${param.message == 'added'}">
                <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: rgba(16, 185, 129, 0.15); color: #34d399; border-left: 5px solid #059669 !important;">
                    <i class="bi bi-check-circle-fill fs-5 me-3 text-success"></i>
                    <div class="fw-semibold">Đã <strong>thêm mới danh mục</strong> thành công vào hệ thống.</div>
                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.message == 'updated'}">
                <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: rgba(16, 185, 129, 0.15); color: #34d399; border-left: 5px solid #059669 !important;">
                    <i class="bi bi-check-circle-fill fs-5 me-3 text-success"></i>
                    <div class="fw-semibold">Đã <strong>cập nhật thông tin danh mục</strong> thành công.</div>
                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.message == 'deleted'}">
                <div class="alert alert-warning alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center" role="alert" style="background: rgba(245, 158, 11, 0.12); color: #92400e; border-left: 5px solid #d97706 !important;">
                    <i class="bi bi-trash3-fill fs-5 me-3 text-warning"></i>
                    <div class="fw-semibold">Đã <strong>xóa danh mục</strong> khỏi hệ thống thành công.</div>
                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Search & Filter Bar -->
            <div class="card-apex p-3 mb-4 admin-glass-card">
                <div class="row g-3 align-items-center">
                    <div class="col-md-6 col-lg-5">
                        <div class="position-relative">
                            <i class="bi bi-search position-absolute top-50 start-0 translate-middle-y ms-3 text-muted"></i>
                            <input type="text" id="searchInput" class="form-control search-input-apex" 
                                   placeholder="Tìm kiếm danh mục theo tên hoặc mô tả..." onkeyup="filterTable()">
                        </div>
                    </div>
                    <div class="col-md-6 col-lg-7 text-md-end">
                        <span class="text-muted small">
                            Đang hiển thị <strong class="text-dark" id="rowCount">${fn:length(categories)}</strong> nhóm ngành hàng hoạt động
                        </span>
                    </div>
                </div>
            </div>

            <!-- Table Container (Data Table Pro) -->
            <div class="card-apex overflow-hidden mb-4 admin-glass-card">
                <div class="table-responsive">
                    <table class="table table-apex align-middle mb-0 admin-table-luxury" id="categoryTable" style="min-width: 900px;">
                        <thead>
                            <tr>
                                <th class="ps-4 text-nowrap" style="width: 120px; min-width: 110px; white-space: nowrap !important;">Mã DM</th>
                                <th style="min-width: 260px;">Tên Danh Mục Ngành Hàng</th>
                                <th style="min-width: 250px;">Mô Tả Giới Thiệu</th>
                                <th class="text-center text-nowrap" style="width: 150px; min-width: 140px; white-space: nowrap !important;">Trạng Thái</th>
                                <th class="text-end pe-4 text-nowrap" style="width: 140px; min-width: 130px; white-space: nowrap !important;">Thao Tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="cat" items="${categories}">
                                <tr>
                                    <td class="ps-4 text-nowrap" style="white-space: nowrap !important;">
                                        <span class="badge  text-success border border-success-subtle font-mono px-2.5 py-1.5 fw-bold">
                                            DM${cat.maDanhMuc}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="rounded-3 d-flex align-items-center justify-content-center flex-shrink-0 shadow-sm"
                                                 style="width: 40px; height: 40px; background: linear-gradient(135deg, rgba(5,150,105,0.12), rgba(16,185,129,0.22)); color: #059669;">
                                                <i class="bi bi-folder-fill fs-5"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold text-white fs-6">${fn:escapeXml(cat.tenDanhMuc)}</div>
                                                <small class="text-muted">Nhóm phân loại sản phẩm</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="text-secondary small">
                                        <c:choose>
                                            <c:when test="${not empty cat.moTa}">
                                                ${fn:escapeXml(cat.moTa)}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted fst-italic">Chưa có mô tả chi tiết</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                        <span class="badge badge-apex bg-success bg-opacity-10 text-success border border-success border-opacity-30">
                                            <i class="bi bi-check-circle-fill"></i> Hoạt động
                                        </span>
                                    </td>
                                    <td class="text-end pe-4 text-nowrap" style="white-space: nowrap !important;">
                                        <div class="d-flex justify-content-end gap-1.5">
                                            <a href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${cat.maDanhMuc}"
                                               class="action-icon-btn text-warning"
                                               title="Chỉnh sửa danh mục">
                                                <i class="bi bi-pencil-square fs-5"></i>
                                            </a>
                                            <form method="POST" action="${pageContext.request.contextPath}/admin/categories" class="d-inline m-0"
                                                  onsubmit="return confirm('Bạn có chắc chắn muốn xóa danh mục &quot;${fn:escapeXml(cat.tenDanhMuc)}&quot;? Thao tác này không thể hoàn tác!');">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                <input type="hidden" name="action" value="delete" />
                                                <input type="hidden" name="id" value="${cat.maDanhMuc}" />
                                                <button type="submit" class="action-icon-btn text-danger" title="Xóa danh mục">
                                                    <i class="bi bi-trash3-fill fs-5"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty categories}">
                                <tr>
                                    <td colspan="5" class="text-center py-5 text-muted">
                                        <div class="py-4">
                                            <i class="bi bi-folder-x fs-1 d-block mb-3 text-secondary opacity-50"></i>
                                            <span class="fw-bold fs-6 text-secondary d-block">Chưa có danh mục nào trong hệ thống</span>
                                            <a href="${pageContext.request.contextPath}/admin/categories?action=add" class="btn btn-sm btn-primary rounded-pill mt-3 px-4 py-2">
                                                <i class="bi bi-plus-circle me-1"></i> Tạo danh mục đầu tiên
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>

                <!-- Footer Summary Bar -->
                <c:if test="${not empty categories}">
                    <div class="px-4 py-3 border-top bg-dark text-white border border-secondary border-opacity-25 bg-opacity-50 small text-muted d-flex justify-content-between align-items-center">
                        <span>Hiển thị tất cả <strong>${fn:length(categories)}</strong> danh mục</span>
                        <span class="font-mono">Chuẩn ISO 9001:2026 Admin Pro</span>
                    </div>
                </c:if>
            </div>
        </main>

        <!-- Footer at the bottom of the right panel -->
        <jsp:include page="/views/layout/footer_v2.jsp" />
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
<script>
function filterTable() {
    const input = document.getElementById("searchInput").value.toLowerCase();
    const rows = document.querySelectorAll("#categoryTable tbody tr");
    let visibleCount = 0;
    rows.forEach(row => {
        const text = row.textContent.toLowerCase();
        const matches = text.includes(input);
        row.style.display = matches ? "" : "none";
        if (matches) visibleCount++;
    });
    const countEl = document.getElementById("rowCount");
    if (countEl) countEl.textContent = visibleCount;
}
</script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
