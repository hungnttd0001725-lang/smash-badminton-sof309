<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Đánh Giá - Admin Badminton Shop</title>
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
                <i class="bi bi-star-fill hero-ambient-icon position-absolute end-0 bottom-0 opacity-10" style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>
                <div class="position-relative z-1">
                    <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                        <div>
                            <div class="d-flex align-items-center gap-2 mb-2">
                                <span class="vip-hologram-tag"><i class="bi bi-stars me-1"></i>REPUTATION &amp; QA</span>
                                <span class="live-beacon-pulse"><span class="pulse-dot bg-success"></span>VERIFIED FEEDBACK</span>
                            </div>
                            <h2 class="hero-title fw-black tracking-tight mb-2">
                                Quản Lý <span class="vip-shimmer-text-gold">Đánh Giá Khách Hàng</span>
                            </h2>
                            <p class="hero-subtitle mb-0 text-white-50 max-w-700">
                                Kiểm duyệt phản hồi thực tế, điểm xếp hạng sao và bảo đảm trải nghiệm mua sắm vợt cầu lông tin cậy.
                            </p>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge bg-dark text-white border border-secondary border-opacity-25 bg-opacity-15 backdrop-blur-md text-white border border-white-20 px-3.5 py-2.5 rounded-pill font-mono shadow-sm">
                                <i class="bi bi-star-fill text-warning me-1.5"></i>Tổng: ${reviews.size()} đánh giá
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Search & Filter Card -->
            <div class="card admin-glass-card border-0 rounded-4 shadow-sm p-4 mb-4">
                <div class="row g-3 align-items-center">
                    <div class="col-md-8">
                        <div class="input-group">
                            <span class="input-group-text  border-end-0 rounded-start-pill ps-3.5 text-muted border-secondary-subtle"><i class="bi bi-search"></i></span>
                            <input type="text" id="searchReview" class="form-control border-start-0 ps-0 rounded-end-pill shadow-none" placeholder="Tìm kiếm theo tên khách hàng, mã SP, nội dung bình luận...">
                        </div>
                    </div>
                    <div class="col-md-4">
                        <select id="filterRating" class="form-select rounded-pill shadow-none">
                            <option value="">-- Tất cả số sao --</option>
                            <option value="5">⭐⭐⭐⭐⭐ (5 sao)</option>
                            <option value="4">⭐⭐⭐⭐ (4 sao)</option>
                            <option value="3">⭐⭐⭐ (3 sao)</option>
                            <option value="2">⭐⭐ (2 sao)</option>
                            <option value="1">⭐ (1 sao)</option>
                        </select>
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

            <!-- Table -->
            <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4">
                <div class="table-responsive">
                    <table class="table admin-table-luxury table-hover align-middle mb-0" id="reviewTable" style="min-width: 1050px;">
                        <thead>
                            <tr>
                                <th class="ps-4 text-start font-mono text-nowrap" style="width: 80px;">ID</th>
                                <th class="text-start" style="min-width: 170px;">Khách Hàng</th>
                                <th class="text-start font-mono text-nowrap" style="width: 130px;">Sản Phẩm</th>
                                <th class="text-center text-nowrap" style="width: 150px;">Xếp Hạng</th>
                                <th class="text-start" style="min-width: 250px;">Nội Dung Đánh Giá</th>
                                <th class="text-center font-mono text-nowrap" style="width: 160px;">Ngày Gửi</th>
                                <th class="pe-4 text-end text-nowrap" style="width: 90px;">Thao Tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="review" items="${reviews}">
                                <tr data-rating="${review.soDiemDanhGia}">
                                    <td class="ps-4 text-start font-mono fw-bold text-primary text-nowrap">#${review.maDanhGia}</td>
                                    <td class="text-start">
                                        <div class="fw-bold text-dark">${review.tenNguoiDung}</div>
                                        <span class="text-muted small font-mono" style="font-size: 0.75rem;">User ID: #${review.maNguoiDung}</span>
                                    </td>
                                    <td class="text-start font-mono text-nowrap">
                                        <a href="${pageContext.request.contextPath}/product/detail?id=${review.maSanPham}" class="fw-bold text-decoration-none" style="color: #059669;">
                                            <i class="bi bi-box-arrow-up-right me-1"></i>SP #${review.maSanPham}
                                        </a>
                                    </td>
                                    <td class="text-center text-nowrap">
                                        <span class="d-inline-flex align-items-center gap-0.5">
                                            <c:forEach begin="1" end="${review.soDiemDanhGia}">
                                                <i class="bi bi-star-fill text-warning"></i>
                                            </c:forEach>
                                            <c:forEach begin="${review.soDiemDanhGia + 1}" end="5">
                                                <i class="bi bi-star text-secondary opacity-25"></i>
                                            </c:forEach>
                                        </span>
                                        <span class="small font-mono fw-bold ms-1 text-muted">(${review.soDiemDanhGia}/5)</span>
                                    </td>
                                    <td class="text-start" style="max-width: 320px;">
                                        <span class="text-secondary" title="${fn:escapeXml(review.binhLuan)}">
                                            <c:out value="${review.binhLuan}"/>
                                        </span>
                                    </td>
                                    <td class="text-center text-muted font-mono small text-nowrap">
                                        <fmt:formatDate value="${review.ngayGuiDanhGia}" pattern="dd/MM/yyyy HH:mm"/>
                                    </td>
                                    <td class="pe-4 text-end text-nowrap">
                                        <div class="d-flex justify-content-end text-nowrap">
                                            <form method="POST" action="${pageContext.request.contextPath}/admin/reviews" style="display:inline; margin:0;">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                <input type="hidden" name="action" value="delete" />
                                                <input type="hidden" name="id" value="${review.maDanhGia}" />
                                                <button type="submit" class="action-icon-btn btn-outline-danger shadow-sm"
                                                        data-confirm="Bạn có chắc chắn muốn xóa đánh giá này?" title="Xóa đánh giá">
                                                    <i class="bi bi-trash3-fill"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty reviews}">
                                <tr>
                                    <td colspan="7" class="text-center py-5 text-muted">
                                        <i class="bi bi-star fs-1 d-block mb-2 opacity-25"></i>
                                        Chưa có đánh giá nào từ khách hàng.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                
                <div class="px-4 py-3 -subtle border-top d-flex justify-content-between align-items-center">
                    <span class="text-muted small fw-medium"><i class="bi bi-shield-check text-success me-1"></i>Hệ thống kiểm duyệt đánh giá công khai</span>
                    <span class="text-muted small font-mono">Hiển thị đánh giá khách hàng</span>
                </div>
            </div>
        </main>
 
        <jsp:include page="/views/layout/footer_v2.jsp" />
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener("DOMContentLoaded", function() {
        const searchInput = document.getElementById("searchReview");
        const filterRating = document.getElementById("filterRating");
        const rows = document.querySelectorAll("#reviewTable tbody tr");

        function filterRows() {
            const kw = searchInput ? searchInput.value.toLowerCase().trim() : "";
            const rating = filterRating ? filterRating.value : "";

            rows.forEach(row => {
                if (row.children.length === 1) return;
                const text = row.textContent.toLowerCase();
                const rowRating = row.getAttribute("data-rating");

                const matchKw = !kw || text.includes(kw);
                const matchRating = !rating || rowRating === rating;

                row.style.display = (matchKw && matchRating) ? "" : "none";
            });
        }

        if (searchInput) searchInput.addEventListener("input", filterRows);
        if (filterRating) filterRating.addEventListener("change", filterRows);
    });
</script>
<script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
