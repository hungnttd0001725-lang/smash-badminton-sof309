<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Sản Phẩm Yêu Thích - Admin Badminton Shop</title>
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
                    <i class="bi bi-heart-fill hero-ambient-icon position-absolute end-0 bottom-0 opacity-10" style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>
                    <div class="position-relative z-1">
                        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                            <div>
                                <div class="d-flex align-items-center gap-2 mb-2">
                                    <span class="vip-hologram-tag"><i class="bi bi-bookmark-heart-fill me-1"></i>CUSTOMER INTENT</span>
                                    <span class="live-beacon-pulse"><span class="pulse-dot bg-success"></span>WISHLIST ANALYTICS</span>
                                </div>
                                <h2 class="hero-title fw-black tracking-tight mb-2">
                                    Quản Lý <span class="vip-shimmer-text-gold">Sản Phẩm Yêu Thích</span>
                                </h2>
                                <p class="hero-subtitle mb-0 text-white-50 max-w-700">
                                    Theo dõi mức độ quan tâm của khách hàng đối với các dòng vợt, giày và phụ kiện để tối ưu chiến dịch tồn kho.
                                </p>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <span class="badge bg-dark text-white border border-secondary border-opacity-25 bg-opacity-15 backdrop-blur-md text-white border border-white-20 px-3.5 py-2.5 rounded-pill font-mono shadow-sm">
                                    <i class="bi bi-heart-fill text-danger me-1.5"></i>Tổng: ${wishlists.size()} lượt quan tâm
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search Card -->
                <div class="card admin-glass-card border-0 rounded-4 shadow-sm p-4 mb-4">
                    <div class="input-group">
                        <span class="input-group-text  border-end-0 rounded-start-pill ps-3.5 text-muted border-secondary-subtle"><i class="bi bi-search"></i></span>
                        <input type="text" id="searchWishlist" class="form-control border-start-0 ps-0 rounded-end-pill shadow-none" placeholder="Tìm nhanh theo tên khách hàng, tên sản phẩm, mã SP...">
                    </div>
                </div>

                <c:if test="${param.message == 'deleted'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i> Đã xóa sản phẩm khỏi danh sách yêu thích thành công!
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4">
                    <div class="table-responsive">
                        <table class="table admin-table-luxury table-hover align-middle mb-0" id="wishlistTable" style="min-width: 850px;">
                            <thead>
                                <tr>
                                    <th class="ps-4 text-start font-mono" style="width: 220px;">Khách Hàng</th>
                                    <th class="text-start" style="min-width: 280px;">Sản Phẩm Quan Tâm</th>
                                    <th class="text-center font-mono text-nowrap" style="width: 170px; white-space: nowrap !important;">Ngày Thêm</th>
                                    <th class="pe-4 text-end text-nowrap" style="width: 90px; white-space: nowrap !important;">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty wishlists}">
                                        <tr><td colspan="4" class="text-center py-5 text-muted">Chưa có ai thêm sản phẩm vào mục yêu thích.</td></tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="item" items="${wishlists}">
                                            <tr>
                                                <td class="ps-4 text-start">
                                                    <div class="fw-bold text-dark">
                                                        <i class="bi bi-person-circle me-1.5 text-primary"></i>${fn:escapeXml(item.tenNguoiDung)}
                                                    </div>
                                                    <div class="small text-muted font-mono" style="font-size: 0.75rem;">User ID: #${item.maNguoiDung}</div>
                                                </td>
                                                <td class="text-start">
                                                    <div class="fw-bold text-dark">
                                                        <a href="${pageContext.request.contextPath}/product/detail?id=${item.maSanPham}" class="text-decoration-none text-dark">
                                                             ${fn:escapeXml(item.sanPham.tenSanPham)}
                                                        </a>
                                                    </div>
                                                    <div class="small text-muted font-mono" style="font-size: 0.75rem;">Mã SP: #${item.maSanPham}</div>
                                                </td>
                                                <td class="text-center text-muted font-mono small text-nowrap">
                                                    <fmt:formatDate value="${item.ngayThem}" pattern="dd/MM/yyyy HH:mm" />
                                                </td>
                                                <td class="pe-4 text-end text-nowrap">
                                                    <div class="d-flex justify-content-end text-nowrap">
                                                        <form method="POST" action="${pageContext.request.contextPath}/admin/wishlists" style="display:inline; margin:0;">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                            <input type="hidden" name="action" value="delete" />
                                                            <input type="hidden" name="userId" value="${item.maNguoiDung}" />
                                                            <input type="hidden" name="productId" value="${item.maSanPham}" />
                                                            <button type="submit" class="action-icon-btn btn-outline-danger shadow-sm" title="Xóa khỏi yêu thích" data-confirm="Xóa sản phẩm này khỏi mục yêu thích của người dùng?">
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
                        <span class="text-muted small fw-medium"><i class="bi bi-heart text-danger me-1"></i>Hệ thống phân tích mức độ quan tâm của khách hàng</span>
                        <span class="badge  text-secondary border px-3 py-1.5 rounded-pill font-mono">
                            Tổng: ${wishlists.size()} lượt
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
            const searchInput = document.getElementById("searchWishlist");
            const rows = document.querySelectorAll("#wishlistTable tbody tr");

            if (searchInput) {
                searchInput.addEventListener("input", function() {
                    const kw = searchInput.value.toLowerCase().trim();
                    rows.forEach(row => {
                        if (row.children.length === 1) return;
                        const text = row.textContent.toLowerCase();
                        row.style.display = (!kw || text.includes(kw)) ? "" : "none";
                    });
                });
            }
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
