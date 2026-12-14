<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Không Tìm Thấy Trang | Badminton Shop 2026</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
    <style>
        .error-page-wrapper {
            min-height: 65vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 4rem 1.5rem;
            background: #0b1328;
        }
        .error-card {
            max-width: 580px;
            width: 100%;
            background: rgba(15, 23, 42, 0.95);
            border-radius: 24px;
            padding: 3rem 2.5rem;
            text-align: center;
            box-shadow: 0 20px 40px -15px rgba(0,0,0,0.5);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .error-icon-badge {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: rgba(13, 148, 136, 0.2);
            color: #14b8a6;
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
            background: linear-gradient(135deg, #14b8a6 0%, #06b6d4 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100 cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <main class="error-page-wrapper flex-grow-1">
        <div class="error-card cyber-glass-panel">
            <div class="error-icon-badge">
                <i class="bi bi-compass"></i>
            </div>
            <div class="error-code">404</div>
            <h1 class="h3 fw-bold mb-2 text-white">Không Tìm Thấy Trang</h1>
            <p class="text-secondary mb-4 fs-6">Đường dẫn bạn yêu cầu không tồn tại hoặc đã được di chuyển trên nền tảng Badminton Shop.</p>
            <div class="d-flex justify-content-center gap-3 flex-wrap">
                <a href="${pageContext.request.contextPath}/home" class="btn btn-cyber-primary px-4 py-2.5 rounded-pill fw-semibold shadow-sm">
                    <i class="bi bi-house-door-fill me-1"></i> Về Trang Chủ
                </a>
                <a href="javascript:history.back()" class="btn btn-outline-light px-4 py-2.5 rounded-pill fw-semibold">
                    <i class="bi bi-arrow-left me-1"></i> Quay Lại
                </a>
            </div>
        </div>
    </main>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

