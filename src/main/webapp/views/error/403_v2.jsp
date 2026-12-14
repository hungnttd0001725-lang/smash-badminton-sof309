<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>403 - Giới Hạn Quyền Quản Trị | Badminton Shop 2026</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F6E1;&#xFE0F;</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        .error-page-wrapper {
            min-height: calc(100vh - 160px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 3rem 1.25rem;
            background: radial-gradient(circle at 50% 20%, rgba(245, 158, 11, 0.08) 0%, rgba(248, 250, 252, 1) 70%);
            position: relative;
            overflow: hidden;
        }
        [data-theme="dark"] .error-page-wrapper {
            background: radial-gradient(circle at 50% 20%, rgba(245, 158, 11, 0.12) 0%, rgba(11, 17, 32, 1) 70%);
        }
        .error-card-container {
            max-width: 680px;
            width: 100%;
            position: relative;
            z-index: 2;
        }
        .error-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(16px);
            border-radius: 28px;
            padding: 3rem 2.5rem;
            text-align: center;
            box-shadow: 0 25px 60px -15px rgba(245, 158, 11, 0.15), 0 0 0 1px rgba(245, 158, 11, 0.2);
            position: relative;
            overflow: hidden;
        }
        [data-theme="dark"] .error-card {
            background: rgba(30, 41, 59, 0.92);
            box-shadow: 0 25px 60px -15px rgba(0, 0, 0, 0.6), 0 0 0 1px rgba(245, 158, 11, 0.3);
            border-color: rgba(255, 255, 255, 0.08);
        }
        .error-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #f59e0b, #ef4444, #10b981);
        }
        .shield-radar-box {
            position: relative;
            width: 110px;
            height: 110px;
            margin: 0 auto 1.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .shield-radar-ring {
            position: absolute;
            inset: 0;
            border-radius: 50%;
            border: 2px solid rgba(245, 158, 11, 0.3);
            animation: radarPulse 2.5s cubic-bezier(0.215, 0.61, 0.355, 1) infinite;
        }
        .shield-radar-ring:nth-child(2) {
            animation-delay: 0.8s;
        }
        @keyframes radarPulse {
            0% { transform: scale(0.8); opacity: 0.8; }
            100% { transform: scale(1.6); opacity: 0; }
        }
        .error-icon-badge {
            width: 84px;
            height: 84px;
            border-radius: 50%;
            background: linear-gradient(135deg, rgba(245, 158, 11, 0.2), rgba(239, 68, 68, 0.15));
            color: #f59e0b;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 2.75rem;
            box-shadow: 0 10px 25px rgba(245, 158, 11, 0.25);
            position: relative;
            z-index: 2;
        }
        .error-code-badge {
            display: inline-block;
            font-family: 'SF Mono', Monaco, monospace;
            font-size: 0.85rem;
            font-weight: 800;
            letter-spacing: 1.5px;
            padding: 0.35rem 1rem;
            border-radius: 50px;
            background: rgba(239, 68, 68, 0.12);
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.3);
            margin-bottom: 0.75rem;
            text-transform: uppercase;
        }
        .error-title {
            font-size: 1.85rem;
            font-weight: 800;
            letter-spacing: -0.5px;
            color: #0f172a;
            margin-bottom: 0.75rem;
        }
        [data-theme="dark"] .error-title {
            color: #f8fafc;
        }
        .user-permission-pill {
            background: rgba(241, 245, 249, 0.85);
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 1.15rem 1.25rem;
            margin: 1.5rem 0;
            text-align: left;
            font-size: 0.9rem;
        }
        [data-theme="dark"] .user-permission-pill {
            background: rgba(15, 23, 42, 0.6);
            border-color: rgba(255, 255, 255, 0.08);
        }
        .btn-glow-primary {
            background: linear-gradient(135deg, #059669 0%, #047857 100%);
            color: white !important;
            box-shadow: 0 4px 15px rgba(5, 150, 105, 0.35);
            border: none;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .btn-glow-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(5, 150, 105, 0.5);
        }
        .auto-back-counter {
            font-size: 0.82rem;
            color: #64748b;
            margin-top: 1.5rem;
        }
        [data-theme="dark"] .auto-back-counter {
            color: #94a3b8;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body d-flex flex-column min-vh-100">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <main class="error-page-wrapper flex-grow-1">
        <div class="error-card-container">
            <div class="error-card animate-fade-in">
                <!-- Radar Animated Shield -->
                <div class="shield-radar-box">
                    <div class="shield-radar-ring"></div>
                    <div class="shield-radar-ring"></div>
                    <div class="error-icon-badge">
                        <i class="bi bi-shield-lock-fill"></i>
                    </div>
                </div>

                <div class="error-code-badge">
                    <i class="bi bi-shield-slash-fill me-1"></i> HTTP 403 &bull; ACCESS FORBIDDEN
                </div>

                <h1 class="error-title">Khu Vực Quản Trị Được Bảo Vệ</h1>
                
                <p class="text-muted mb-0 fs-6" style="line-height: 1.6;">
                    Bạn đang đăng nhập bằng tài khoản <strong>Khách Hàng</strong>. Trang này thuộc phân hệ <strong>Quản Trị Viên (Admin)</strong> và yêu cầu đặc quyền quản lý hệ thống.
                </p>

                <!-- Detailed User Identity & Denied Path Box -->
                <div class="user-permission-pill">
                    <div class="row g-2 align-items-center">
                        <div class="col-sm-6">
                            <span class="text-muted small d-block mb-1">Tài khoản hiện tại:</span>
                            <div class="d-flex align-items-center gap-2">
                                <i class="bi bi-person-circle fs-5 text-warning"></i>
                                <div>
                                    <strong class="d-block text-dark fw-bold">
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.user.hoTen}">${fn:escapeXml(sessionScope.user.hoTen)}</c:when>
                                            <c:when test="${not empty requestScope.userName}">${fn:escapeXml(requestScope.userName)}</c:when>
                                            <c:otherwise>Quý Khách Hàng</c:otherwise>
                                        </c:choose>
                                    </strong>
                                    <small class="text-muted" style="font-size: 0.75rem;">
                                        <c:out value="${sessionScope.user.email != null ? sessionScope.user.email : 'Tài khoản khách'}"/>
                                    </small>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 text-sm-end">
                            <span class="text-muted small d-block mb-1">Vai trò trong hệ thống:</span>
                            <span class="badge bg-warning-subtle text-warning border border-warning px-3 py-1.5 rounded-pill fw-bold" style="font-size: 0.78rem;">
                                <i class="bi bi-person-fill me-1"></i> Khách Hàng (Customer)
                            </span>
                        </div>
                    </div>

                    <div class="mt-3 pt-2.5 border-top border-secondary-subtle">
                        <span class="text-muted small d-block mb-1">Đường dẫn bị giới hạn truy cập:</span>
                        <div class="p-2 rounded-3 bg-dark text-danger font-monospace small d-flex align-items-center justify-content-between">
                            <div class="text-truncate me-2">
                                <i class="bi bi-lock-fill text-danger me-1"></i>
                                <span>${not empty requestScope.deniedPath ? requestScope.deniedPath : pageContext.request.requestURI}</span>
                            </div>
                            <span class="badge bg-danger text-white rounded-pill px-2 py-0.5" style="font-size: 0.65rem;">CẦN QUYỀN ADMIN</span>
                        </div>
                    </div>
                </div>

                <!-- Navigation CTAs -->
                <div class="d-flex justify-content-center gap-2.5 flex-wrap">
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-glow-primary px-4 py-2.5 rounded-pill fw-semibold shadow-sm">
                        <i class="bi bi-house-door-fill me-1.5"></i> Về Trang Chủ Mua Sắm
                    </a>
                    <a href="${pageContext.request.contextPath}/cart" class="btn btn-outline-success px-4 py-2.5 rounded-pill fw-semibold shadow-sm">
                        <i class="bi bi-bag-check-fill me-1.5"></i> Xem Giỏ Hàng
                    </a>
                    <a href="${pageContext.request.contextPath}/orders" class="btn btn-outline-primary px-4 py-2.5 rounded-pill fw-semibold shadow-sm">
                        <i class="bi bi-receipt-cutoff me-1.5"></i> Đơn Hàng Của Tôi
                    </a>
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-secondary px-4 py-2.5 rounded-pill fw-semibold">
                        <i class="bi bi-box-arrow-in-right me-1.5"></i> Đăng Nhập Quản Trị
                    </a>
                </div>

                <div class="auto-back-counter">
                    <i class="bi bi-clock-history me-1"></i> Tự động quay lại Trang chủ sau <span id="autoBackTimer" class="fw-bold text-success font-monospace">15</span> giây
                    &bull; <a href="javascript:void(0)" onclick="cancelAutoBack()" class="text-decoration-none text-muted">Dừng đếm ngược</a>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        (function() {
            var timeLeft = 15;
            var timerEl = document.getElementById('autoBackTimer');
            var timerInterval = setInterval(function() {
                timeLeft--;
                if (timerEl) timerEl.innerText = timeLeft;
                if (timeLeft <= 0) {
                    clearInterval(timerInterval);
                    window.location.href = '${pageContext.request.contextPath}/home';
                }
            }, 1000);

            window.cancelAutoBack = function() {
                clearInterval(timerInterval);
                var counterEl = document.querySelector('.auto-back-counter');
                if (counterEl) {
                    counterEl.innerHTML = '<span class="text-muted"><i class="bi bi-pause-circle me-1"></i>Đã tạm dừng tự động chuyển trang</span>';
                }
            };
        })();
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
