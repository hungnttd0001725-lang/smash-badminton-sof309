<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty newsItem ? 'Thêm' : 'Sửa'} Bài Viết - Admin Badminton Shop</title>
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
        .card-apex { 
            background: rgba(15, 23, 42, 0.9); 
            border: 1px solid #e2e8f0; 
            border-radius: 20px; 
            box-shadow: 0 10px 25px -5px rgba(15, 23, 42, 0.04); 
            overflow: hidden;
        }
        .form-label { font-weight: 600; color: #334155; font-size: 0.9rem; }
        .form-control, .form-select { border-radius: 12px; padding: 0.65rem 1rem; border-color: #cbd5e1; }
        .form-control:focus, .form-select:focus { border-color: #059669; box-shadow: 0 0 0 0.25rem rgba(5, 150, 105, 0.15); }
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
                <!-- Hero VIP PRO 2026 -->
                <div class="admin-page-hero d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <a href="${pageContext.request.contextPath}/admin/news" class="text-decoration-none text-muted mb-2 d-inline-flex align-items-center gap-1.5 fw-semibold small">
                            <i class="bi bi-arrow-left"></i> Quay lại danh sách tin tức
                        </a>
                        <h2 class="hero-title mb-1 d-flex align-items-center gap-2">
                            <span class="hero-icon-ambient"><i class="bi bi-newspaper text-info"></i></span>
                            ${empty newsItem ? 'Thêm Bài Viết Mới' : 'Cập Nhật Bài Viết'}
                        </h2>
                        <p class="hero-desc mb-0">Soạn thảo và xuất bản nội dung bài viết lên website Badminton Shop</p>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <span class="system-status-beacon">
                            <span class="system-status-dot"></span>
                            EDITORIAL SYSTEM
                        </span>
                        <span class="badge-hologram-vip">
                            <i class="bi bi-shield-check me-1"></i> VIP PRO 2026
                        </span>
                    </div>
                </div>

                <div class="card-apex admin-glass-card admin-form-card border-beam-pro">
                    <div class="card-body p-4 p-md-5">
                        <form action="${pageContext.request.contextPath}/admin/news" method="post">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="maTinTuc" value="${newsItem != null ? newsItem.maTinTuc : ''}">
                            
                            <div class="row g-4">
                                <div class="col-lg-8">
                                    <div class="mb-4">
                                        <label class="form-label">Tiêu đề bài viết <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" name="tieuDe" value="${newsItem != null ? fn:escapeXml(newsItem.tieuDe) : ''}" placeholder="Nhập tiêu đề hấp dẫn..." required>
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label">URL Hình ảnh bài viết</label>
                                        <input type="text" class="form-control font-mono" name="hinhAnh" value="${newsItem != null ? fn:escapeXml(newsItem.hinhAnh) : ''}" placeholder="https://... hoặc /assets/images/...">
                                        <div class="form-text small text-muted">Đường dẫn ảnh cover đại diện bài viết</div>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Nội dung chi tiết bài viết <span class="text-danger">*</span></label>
                                        <textarea class="form-control" name="noiDung" rows="12" placeholder="Soạn nội dung bài viết chi tiết tại đây..." required>${newsItem != null ? fn:escapeXml(newsItem.noiDung) : ''}</textarea>
                                    </div>
                                </div>
                                <div class="col-lg-4">
                                    <div class="card-apex p-4 -subtle border">
                                        <h5 class="fw-bold heading-font mb-3 text-white">Cài Đặt Xuất Bản</h5>
                                        <div class="form-check form-switch mb-4">
                                            <input class="form-check-input" type="checkbox" id="trangThai" name="trangThai" value="1" 
                                                   ${empty newsItem || newsItem.trangThai ? 'checked' : ''}>
                                            <label class="form-check-label fw-semibold text-dark" for="trangThai">Hiển thị công khai</label>
                                            <div class="small text-muted">Bật để khách hàng có thể đọc bài viết trên trang tin tức</div>
                                        </div>
                                        
                                        <c:if test="${not empty newsItem}">
                                            <div class="p-3  rounded-3 border mb-4 font-mono small">
                                                <div class="text-muted mb-1">Mã bài viết: <strong>#${newsItem.maTinTuc}</strong></div>
                                                <div class="text-muted">Lượt xem: <strong>${newsItem.luotXem}</strong></div>
                                            </div>
                                        </c:if>

                                        <div class="d-grid gap-2">
                                            <button type="submit" class="btn btn-primary rounded-pill py-2.5 shadow-sm fw-semibold text-white">
                                                <i class="bi bi-save me-1.5"></i> Lưu bài viết
                                            </button>
                                            <a href="${pageContext.request.contextPath}/admin/news" class="btn btn-outline-secondary rounded-pill py-2.5 fw-semibold">Hủy bỏ</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </main>
            
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js?v=20260924_v1"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
