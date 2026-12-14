<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Banner - Admin Badminton Shop</title>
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
        .banner-img-preview { 
            width: 140px; 
            height: 65px; 
            object-fit: cover; 
            border-radius: 12px; 
            border: 1px solid rgba(226, 232, 240, 0.8); 
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);
            transition: transform 0.25s ease;
        }
        .banner-img-preview:hover {
            transform: scale(1.08);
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
                <i class="bi bi-images hero-ambient-icon position-absolute end-0 bottom-0 opacity-10" style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>
                <div class="position-relative z-1">
                    <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                        <div>
                            <div class="d-flex align-items-center gap-2 mb-2">
                                <span class="vip-hologram-tag"><i class="bi bi-broadcast-pin me-1"></i>MEDIA &amp; PROMO</span>
                                <span class="live-beacon-pulse"><span class="pulse-dot bg-success"></span>HERO SLIDER</span>
                            </div>
                            <h2 class="hero-title fw-black tracking-tight mb-2">
                                Quản Lý <span class="vip-shimmer-text-gold">Banner Trang Chủ</span>
                            </h2>
                            <p class="hero-subtitle mb-0 text-white-50 max-w-700">
                                Điều phối các chiến dịch banner quảng cáo, sự kiện giải đấu cầu lông và slide tương tác trang chủ.
                            </p>
                        </div>
                        <div class="d-flex align-items-center gap-3">
                            <a href="${pageContext.request.contextPath}/admin/banners/add"
                               class="btn btn-warning rounded-pill px-4 py-2.5 shadow-lg fw-bold text-dark d-flex align-items-center gap-2">
                                <i class="bi bi-plus-lg fs-5"></i> Thêm banner mới
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Alerts -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4">
                    <i class="bi bi-check-circle-fill me-2"></i><c:out value="${successMessage}"/>
                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                </div>
                <c:remove var="successMessage" scope="session"/>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${errorMessage}"/>
                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                </div>
                <c:remove var="errorMessage" scope="session"/>
            </c:if>

            <!-- Table Card -->
            <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4">
                <div class="table-responsive">
                    <table class="table admin-table-luxury table-hover align-middle mb-0" style="min-width: 900px;">
                        <thead style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.12); color: #cbd5e1;">
                            <tr>
                                <th class="ps-4 text-start font-mono text-nowrap" style="width: 80px;">ID</th>
                                <th class="text-center text-nowrap" style="width: 170px;">Hình Ảnh</th>
                                <th class="text-start" style="min-width: 200px;">Tiêu Đề Banner</th>
                                <th class="text-start font-mono" style="min-width: 200px;">Liên Kết Điều Hướng</th>
                                <th class="text-center text-nowrap" style="width: 140px;">Trạng Thái</th>
                                <th class="pe-4 text-end text-nowrap" style="width: 120px;">Thao Tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="banner" items="${banners}">
                                <tr>
                                    <td class="ps-4 text-start font-mono fw-bold text-primary text-nowrap">#${banner.id}</td>
                                    <td class="text-center text-nowrap">
                                        <img src="${fn:startsWith(banner.imageUrl, 'http') ? banner.imageUrl : pageContext.request.contextPath += '/' += banner.imageUrl}"
                                             alt="Banner" class="banner-img-preview shadow-sm"
                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/hero_banner.png';">
                                    </td>
                                    <td class="text-start fw-bold text-dark"><c:out value="${banner.title}"/></td>
                                    <td class="text-start font-mono small text-muted" style="max-width: 250px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">
                                        <c:out value="${banner.link}"/>
                                    </td>
                                    <td class="text-center text-nowrap">
                                        <c:choose>
                                            <c:when test="${banner.active}">
                                                <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-1 rounded-pill fw-bold text-nowrap"><i class="bi bi-check-circle-fill me-1"></i> Hiển thị</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-secondary-subtle text-secondary border border-secondary-subtle px-3 py-1 rounded-pill fw-bold text-nowrap"><i class="bi bi-eye-slash-fill me-1"></i> Tạm ẩn</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="pe-4 text-end text-nowrap">
                                        <div class="d-flex justify-content-end gap-1.5 text-nowrap">
                                            <a href="${pageContext.request.contextPath}/admin/banners/edit?id=${banner.id}"
                                               class="action-icon-btn btn-outline-warning shadow-sm" title="Chỉnh sửa banner">
                                                <i class="bi bi-pencil-fill"></i>
                                            </a>
                                            <form method="POST" action="${pageContext.request.contextPath}/admin/banners" style="display:inline; margin:0;">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                <input type="hidden" name="action" value="delete" />
                                                <input type="hidden" name="id" value="${banner.id}" />
                                                <button type="submit" class="action-icon-btn btn-outline-danger shadow-sm"
                                                        data-confirm="Bạn có chắc chắn muốn xóa banner này?" title="Xóa banner">
                                                    <i class="bi bi-trash3-fill"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty banners}">
                                <tr>
                                    <td colspan="6" class="text-center py-5 text-muted">
                                        <i class="bi bi-image fs-1 d-block mb-2 opacity-25"></i>
                                        Chưa có banner nào trong hệ thống.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                
                <div class="px-4 py-3 -subtle border-top d-flex justify-content-between align-items-center">
                    <span class="text-muted small fw-medium"><i class="bi bi-images text-success me-1"></i>Hệ thống quản lý phương tiện truyền thông</span>
                    <span class="badge  text-secondary border px-3 py-1.5 rounded-pill font-mono">
                        Tổng: ${banners.size()} banners
                    </span>
                </div>
            </div>
        </main>

        <jsp:include page="/views/layout/footer_v2.jsp" />
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
