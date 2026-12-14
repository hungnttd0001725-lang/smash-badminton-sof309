<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Tin Tức - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3.3 & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <!-- Custom Admin CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1">
    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
        }
        body { 
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; 
            background-color: #060911; 
            color: #f8fafc; 
        }
        .heading-font { font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; }
        .font-mono { font-family: 'JetBrains Mono', monospace; }
        .img-news-thumb { 
            width: 70px; 
            height: 48px; 
            border-radius: 8px; 
            object-fit: cover; 
            border: 1px solid #e2e8f0; 
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <div class="admin-shell">
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />
        
        <div class="admin-main-wrap">
            <jsp:include page="/views/layout/admin_header_v2.jsp" />
            
            <main class="admin-main-content">
                <!-- VIP PRO 2026 Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden mb-4 p-4 p-lg-5 text-white">
                    <i class="bi bi-newspaper hero-ambient-icon position-absolute end-0 bottom-0 opacity-10" style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>
                    <div class="position-relative z-1">
                        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                            <div>
                                <div class="d-flex align-items-center gap-2 mb-2">
                                    <span class="vip-hologram-tag"><i class="bi bi-pen-fill me-1"></i>CONTENT ENGINE CMS</span>
                                    <span class="live-beacon-pulse"><span class="pulse-dot bg-success"></span>PUBLISHING</span>
                                </div>
                                <h2 class="hero-title fw-black tracking-tight mb-2">
                                    Quản Lý <span class="vip-shimmer-text-gold">Tin Tức &amp; Bài Viết</span>
                                </h2>
                                <p class="hero-subtitle mb-0 text-white-50 max-w-700">
                                    Biên tập nội dung kiến thức cầu lông đỉnh cao, cẩm nang chọn vợt và bản tin sự kiện giải đấu toàn quốc.
                                </p>
                            </div>
                            <div class="d-flex align-items-center gap-3">
                                <a href="${pageContext.request.contextPath}/admin/news?action=add" class="btn btn-warning rounded-pill px-4 py-2.5 shadow-lg fw-bold text-dark d-flex align-items-center gap-2">
                                    <i class="bi bi-plus-lg fs-5"></i>Thêm bài viết mới
                                </a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search Card -->
                <div class="card admin-glass-card border-0 rounded-4 shadow-sm p-3.5 mb-4">
                    <div class="row g-3 align-items-center">
                        <div class="col-md-8">
                            <div class="input-group">
                                <span class="input-group-text  border-end-0 rounded-start-pill ps-3.5 text-muted border-secondary-subtle"><i class="bi bi-search"></i></span>
                                <input type="text" id="searchNews" class="form-control border-start-0 ps-0 rounded-end-pill shadow-none" placeholder="Tìm kiếm nhanh bài viết theo tiêu đề, mã ID...">
                            </div>
                        </div>
                        <div class="col-md-4">
                            <select id="filterStatus" class="form-select rounded-pill shadow-none">
                                <option value="">-- Tất cả trạng thái hiển thị --</option>
                                <option value="Hiện">Hiển thị công khai</option>
                                <option value="Ẩn">Tạm ẩn</option>
                            </select>
                        </div>
                    </div>
                </div>

                <c:if test="${not empty param.message}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i> Thao tác cập nhật bài viết thành công!
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4">
                    <div class="table-responsive">
                        <table class="table admin-table-luxury table-hover align-middle mb-0" id="newsTable" style="min-width: 950px;">
                            <thead>
                                <tr>
                                    <th class="ps-4 text-start font-mono text-nowrap" style="width: 80px;">ID</th>
                                    <th class="text-center text-nowrap" style="width: 100px;">Hình Ảnh</th>
                                    <th class="text-start" style="min-width: 240px;">Tiêu Đề</th>
                                    <th class="text-center font-mono text-nowrap" style="width: 160px;">Ngày Đăng</th>
                                    <th class="text-center font-mono text-nowrap" style="width: 110px;">Lượt Xem</th>
                                    <th class="text-center text-nowrap" style="width: 120px;">Trạng Thái</th>
                                    <th class="pe-4 text-end text-nowrap" style="width: 110px;">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty newsList}">
                                        <tr><td colspan="7" class="text-center py-5 text-muted">Chưa có bài viết nào trong hệ thống.</td></tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="item" items="${newsList}">
                                            <tr data-status="${item.trangThai ? 'Hiện' : 'Ẩn'}">
                                                <td class="ps-4 text-start font-mono fw-bold text-primary text-nowrap">#${item.maTinTuc}</td>
                                                <td class="text-center text-nowrap">
                                                    <img src="${not empty item.hinhAnh ? item.hinhAnh : pageContext.request.contextPath += '/assets/img/hero_banner.png'}" alt="Image" class="img-news-thumb shadow-sm" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/hero_banner.png';">
                                                </td>
                                                <td class="text-start">
                                                    <span class=" d-block text-white">${fn:escapeXml(item.tieuDe)}</span>
                                                </td>
                                                <td class="text-center text-muted font-mono small text-nowrap">
                                                    <fmt:formatDate value="${item.ngayDang}" pattern="dd/MM/yyyy HH:mm" />
                                                </td>
                                                <td class="text-center font-mono fw-bold text-secondary text-nowrap">${item.luotXem}</td>
                                                <td class="text-center text-nowrap">
                                                    <c:if test="${item.trangThai}">
                                                        <span class="badge bg-success-subtle text-success px-3 py-1.5 rounded-pill fw-bold text-nowrap">Hiện</span>
                                                    </c:if>
                                                    <c:if test="${!item.trangThai}">
                                                        <span class="badge bg-secondary-subtle text-secondary px-3 py-1.5 rounded-pill fw-bold text-nowrap">Ẩn</span>
                                                    </c:if>
                                                </td>
                                                <td class="pe-4 text-end text-nowrap">
                                                    <div class="d-flex align-items-center justify-content-end gap-1.5 text-nowrap">
                                                        <a href="${pageContext.request.contextPath}/admin/news?action=edit&id=${item.maTinTuc}" class="action-icon-btn btn-outline-warning shadow-sm" title="Sửa bài viết">
                                                            <i class="bi bi-pencil-square"></i>
                                                        </a>
                                                        <form method="POST" action="${pageContext.request.contextPath}/admin/news" style="display:inline; margin:0;">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                            <input type="hidden" name="action" value="delete" />
                                                            <input type="hidden" name="id" value="${item.maTinTuc}" />
                                                            <button type="submit" class="action-icon-btn btn-outline-danger shadow-sm" title="Xóa bài viết" data-confirm="Bạn có chắc chắn muốn xóa bài viết này?">
                                                                <i class="bi bi-trash3-fill"></i>
                                                            </button>
                                                        </form>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                    
                    <div class="px-4 py-3 -subtle border-top d-flex justify-content-between align-items-center">
                        <span class="text-muted small fw-medium"><i class="bi bi-newspaper text-primary me-1"></i>Hệ thống quản lý nội dung CMS</span>
                        <span class="badge  text-secondary border px-3 py-1.5 rounded-pill font-mono">
                            Tổng: ${newsList.size()} bài viết
                        </span>
                    </div>
                </div>
            </main>
            
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const searchInput = document.getElementById("searchNews");
            const filterStatus = document.getElementById("filterStatus");
            const rows = document.querySelectorAll("#newsTable tbody tr");

            function filterNews() {
                const kw = searchInput ? searchInput.value.toLowerCase().trim() : "";
                const st = filterStatus ? filterStatus.value : "";

                rows.forEach(row => {
                    if (row.children.length === 1) return;
                    const text = row.textContent.toLowerCase();
                    const status = row.getAttribute("data-status");

                    const matchKw = !kw || text.includes(kw);
                    const matchSt = !st || status === st;

                    row.style.display = (matchKw && matchSt) ? "" : "none";
                });
            }

            if (searchInput) searchInput.addEventListener("input", filterNews);
            if (filterStatus) filterStatus.addEventListener("change", filterNews);
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
