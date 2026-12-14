<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - Lỗi Máy Chủ Nội Bộ | Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        .error-page-wrapper {
            min-height: 60vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 4rem 1.5rem;
            background: #060911;
        }
        [data-theme="dark"] .error-page-wrapper {
            background: #0b1120;
        }
        .error-card {
            max-width: 580px;
            width: 100%;
            background: rgba(15, 23, 42, 0.95);
            border-radius: 24px;
            padding: 3rem 2.5rem;
            text-align: center;
            box-shadow: 0 20px 40px -15px rgba(0,0,0,0.08);
            border: 1px solid #e2e8f0;
        }
        [data-theme="dark"] .error-card {
            background: #1e293b;
            border-color: rgba(255, 255, 255, 0.08);
            box-shadow: 0 20px 40px -15px rgba(0,0,0,0.4);
        }
        .error-icon-badge {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: rgba(239, 68, 68, 0.15);
            color: #ef4444;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin-bottom: 1.5rem;
        }
        .error-code {
            font-size: 5rem;
            font-weight: 900;
            line-height: 1;
            letter-spacing: -2px;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body d-flex flex-column min-vh-100">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <main class="error-page-wrapper flex-grow-1">
        <div class="error-card">
            <div class="error-icon-badge">
                <i class="bi bi-exclamation-triangle-fill"></i>
            </div>
            <div class="error-code">500</div>
            <h1 class="h3 fw-bold mb-2">Lỗi Máy Chủ Nội Bộ</h1>
            <p class="text-muted mb-4 fs-6">Hệ thống đang gặp sự cố gián đoạn tạm thời. Đội ngũ kỹ thuật đã được thông báo và đang xử lý.</p>
            <div class="d-flex justify-content-center gap-3 flex-wrap">
                <a href="${pageContext.request.contextPath}/home" class="btn btn-success px-4 py-2.5 rounded-pill fw-semibold shadow-sm">
                    <i class="bi bi-house-door-fill me-1"></i> Về Trang Chủ
                </a>
                <a href="javascript:location.reload()" class="btn btn-outline-secondary px-4 py-2.5 rounded-pill fw-semibold">
                    <i class="bi bi-arrow-clockwise me-1"></i> Thử Lại
                </a>
            </div>
        </div>
    </main>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
