<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dịch Vụ Đan Cước | Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <jsp:include page="/views/layout/header_v1.jsp" />

    <main class="container py-5 flex-grow-1">
        <div class="row justify-content-center">
            <div class="col-lg-8 text-center">
                <div class="card p-5 border-0 shadow-sm rounded-4">
                    <div class="mb-3 text-success">
                        <i class="bi bi-tools fs-1"></i>
                    </div>
                    <h2 class="fw-bold mb-3">Thông Báo Dịch Vụ Đan Cước</h2>
                    <p class="text-muted fs-5 mb-4">
                        Dịch vụ đan cước vợt trực tuyến hiện đã được tích hợp trực tiếp tại quầy kỹ thuật của các chi nhánh và kênh Chăm sóc khách hàng chính thức.
                    </p>
                    <div class="d-flex justify-content-center gap-3">
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-success px-4 py-2 rounded-pill">
                            <i class="bi bi-house-door me-1"></i> Về Trang Chủ
                        </a>
                        <a href="${pageContext.request.contextPath}/customer/dashboard" class="btn btn-outline-secondary px-4 py-2 rounded-pill">
                            <i class="bi bi-person-circle me-1"></i> Trung Tâm Khách Hàng
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="/views/layout/footer_v1.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

