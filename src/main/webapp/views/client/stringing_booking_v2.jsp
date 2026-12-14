<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dịch Vụ Đan Cước V2 | Badminton Shop 2026</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="d-flex flex-column min-vh-100 cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <main class="container py-5 flex-grow-1">
        <div class="row justify-content-center">
            <div class="col-lg-8 text-center">
                <div class="cyber-glass-panel p-5 rounded-4 border-0">
                    <div class="mb-3 text-info">
                        <i class="bi bi-tools fs-1"></i>
                    </div>
                    <h2 class="fw-bold mb-3 text-white">Dịch Vụ Đan Cước 2026</h2>
                    <p class="text-secondary fs-5 mb-4">
                        Dịch vụ đan cước vợt công nghệ cao được phục vụ trực tiếp tại quầy kỹ thuật hệ thống showroom và kênh CSKH chính thức.
                    </p>
                    <div class="d-flex justify-content-center gap-3">
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-cyber-primary px-4 py-2 rounded-pill">
                            <i class="bi bi-house-door me-1"></i> Về Trang Chủ
                        </a>
                        <a href="${pageContext.request.contextPath}/customer/dashboard" class="btn btn-outline-light px-4 py-2 rounded-pill">
                            <i class="bi bi-person-circle me-1"></i> Trung Tâm Khách Hàng
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

