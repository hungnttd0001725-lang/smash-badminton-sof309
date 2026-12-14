<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quên Mật Khẩu - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <!-- Google Fonts Plus Jakarta Sans -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --primary-color: #059669;
            --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 50%, #10b981 100%);
            --primary-hover: #047857;
            --bg-gradient: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border-color: #cbd5e1;
            --card-bg: rgba(255, 255, 255, 0.85);
        }

        /* Đảm bảo HTML và Body chiếm trọn không gian màn hình */
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            background: var(--bg-gradient);
            color: var(--text-main);
            display: flex;
            flex-direction: column;
            -webkit-font-smoothing: antialiased;
            position: relative;
        }

        /* Container chính tự động giãn cách đẩy footer xuống đáy */
        .main-auth-container {
            flex: 1 0 auto;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 3rem 1.25rem;
            position: relative;
            overflow: hidden;
        }

        /* Nền chuyển động trang trí lung linh cố định khung nhìn */
        .main-auth-container::before, .main-auth-container::after {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            border-radius: 50%;
            filter: blur(90px);
            z-index: 0;
            opacity: 0.45;
            animation: floatBubble 12s infinite alternate ease-in-out;
            pointer-events: none;
        }
        .main-auth-container::before {
            background: rgba(5, 150, 105, 0.12);
            top: -15%;
            left: -10%;
        }
        .main-auth-container::after {
            background: rgba(16, 185, 129, 0.08);
            bottom: -15%;
            right: -10%;
            animation-delay: -6s;
        }

        @keyframes floatBubble {
            0% { transform: translateY(0) scale(1); }
            100% { transform: translateY(40px) scale(1.12); }
        }

        .auth-card {
            background: var(--card-bg);
            backdrop-filter: blur(25px);
            -webkit-backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.9);
            border-radius: 2rem;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.1), 0 0 0 1px rgba(255, 255, 255, 0.8) inset;
            max-width: 480px;
            width: 100%;
            position: relative;
            z-index: 1;
            transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
            animation: cardEntrance 0.7s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }

        @keyframes cardEntrance {
            from {
                opacity: 0;
                transform: translateY(30px) scale(0.96);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        .auth-card:hover {
            box-shadow: 0 35px 70px -15px rgba(5, 150, 105, 0.18), 0 0 0 1px rgba(255, 255, 255, 1) inset;
            transform: translateY(-4px);
        }

        .icon-box {
            width: 88px;
            height: 88px;
            background: var(--primary-gradient);
            color: #ffffff;
            border-radius: 1.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.3rem;
            margin: 0 auto 1.75rem;
            box-shadow: 0 12px 25px rgba(5, 150, 105, 0.35);
            transform: rotate(-6deg);
            transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .auth-card:hover .icon-box {
            transform: rotate(0deg) scale(1.1);
        }

        .form-label {
            font-size: 0.78rem;
            letter-spacing: 0.9px;
            font-weight: 700;
            color: var(--text-muted);
            margin-bottom: 0.5rem;
        }

        .form-control {
            background-color: transparent;
            padding: 0.9rem 1.1rem;
            font-size: 0.95rem;
            border: none;
            box-shadow: none;
            color: var(--text-main);
            font-weight: 500;
        }

        .form-control::placeholder {
            color: #94a3b8;
            font-weight: 400;
        }

        .form-control:focus {
            background-color: transparent;
            box-shadow: none;
            color: var(--text-main);
        }

        .input-group {
            border-radius: 1rem;
            overflow: hidden;
            border: 1.5px solid var(--border-color);
            background-color: rgba(248, 250, 252, 0.8);
            transition: all 0.3s ease;
        }

        .input-group:focus-within {
            box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.15);
            border-color: var(--primary-color);
            background-color: rgba(15, 23, 42, 0.95);
        }

        .input-group-text {
            background-color: transparent;
            border: none;
            color: var(--text-muted);
            padding-left: 1.2rem;
            padding-right: 1.2rem;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }

        .input-group:focus-within .input-group-text {
            color: var(--primary-color);
        }

        .btn-primary-custom {
            background: var(--primary-gradient);
            border: none;
            padding: 1rem 1.5rem;
            font-weight: 700;
            font-size: 1rem;
            letter-spacing: 0.4px;
            border-radius: 1rem;
            box-shadow: 0 10px 22px rgba(5, 150, 105, 0.35);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
            overflow: hidden;
        }

        .btn-primary-custom::after {
            content: '';
            position: absolute;
            top: 0; left: -100%; width: 100%; height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.35), transparent);
            transition: 0.6s;
        }

        .btn-primary-custom:hover::after {
            left: 100%;
        }

        .btn-primary-custom:hover {
            box-shadow: 0 15px 30px rgba(5, 150, 105, 0.45);
            transform: translateY(-2px);
            filter: brightness(1.05);
        }

        .btn-primary-custom:active {
            transform: translateY(0);
        }

        .back-link {
            color: var(--text-muted);
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.25s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }

        .back-link:hover {
            color: var(--primary-color);
            transform: translateX(-4px);
        }

        .alert {
            border-radius: 1rem;
            font-size: 0.9rem;
            border: none;
            animation: fadeIn 0.4s ease-out forwards;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-6px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Đảm bảo Footer luôn nằm gọn dưới cùng và không bị co ép */
        footer, .footer-container {
            flex-shrink: 0;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <!-- Header hệ thống -->
    <jsp:include page="/views/layout/header_v2.jsp" />

    <!-- Nội dung chính -->
    <div class="main-auth-container">
        <div class="auth-card p-4 p-md-5">
            <div class="text-center mb-4">
                <div class="icon-box">
                    <i class="bi bi-key-fill"></i>
                </div>
                <h3 class="fw-extrabold mb-2 text-dark" style="letter-spacing: -0.5px; font-weight: 800;">Quên Mật Khẩu?</h3>
                <p class="text-muted mb-0" style="font-size: 0.92rem; line-height: 1.6;">
                    Đừng lo lắng! Nhập địa chỉ email của bạn và chúng tôi sẽ gửi cho bạn liên kết để đặt lại mật khẩu.
                </p>
            </div>

            <!-- Thông báo thành công -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success d-flex align-items-center mb-3 shadow-sm" style="background-color: #ecfdf5; color: #065f46; border-left: 4px solid #10b981;">
                    <i class="bi bi-check-circle-fill fs-5 me-2 flex-shrink-0"></i>
                    <div><c:out value="${successMessage}" escapeXml="false"/></div>
                </div>
            </c:if>

            <c:if test="${not empty devResetUrl}">
                <div class="p-3 mb-4 rounded-4 border border-success-subtle bg-dark text-white border border-secondary border-opacity-25 text-center shadow-xs">
                    <div class="small text-muted mb-2"><i class="bi bi-shield-check text-success me-1"></i><strong>Liên kết kiểm thử cục bộ (Development Testing):</strong></div>
                    <a href="${devResetUrl}" class="btn btn-success btn-sm rounded-pill px-3 py-1.5 fw-bold text-white shadow-sm d-inline-flex align-items-center gap-1.5">
                        <i class="bi bi-arrow-right-circle"></i> Đặt Lại Mật Khẩu Ngay
                    </a>
                </div>
            </c:if>

            <!-- Thông báo lỗi -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger d-flex align-items-center mb-4 shadow-sm" style="background-color: #fef2f2; color: #991b1b; border-left: 4px solid #ef4444;">
                    <i class="bi bi-exclamation-triangle-fill fs-5 me-2 flex-shrink-0"></i>
                    <div><c:out value="${errorMessage}"/></div>
                </div>
            </c:if>

            <!-- Form quên mật khẩu -->
            <c:if test="${empty successMessage}">
                <form action="${pageContext.request.contextPath}/forgot-password" method="POST" id="forgotPasswordForm">
    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <div class="mb-4">
                        <label for="email" class="form-label text-uppercase">
                            Địa chỉ Email <span class="text-danger">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                            <input type="email" class="form-control" id="email" name="email" 
                                   value="<c:out value='${email}'/>" required placeholder="nhapemail@gmail.com" autocomplete="email">
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary-custom w-100 text-white mb-4" id="submitBtn">
                        <span id="btnText"><i class="bi bi-send-fill me-2"></i> Gửi Liên Kết Khôi Phục</span>
                        <span id="btnSpinner" class="d-none">
                            <span class="spinner-border spinner-border-sm me-2" role="status" aria-hidden="true"></span>
                            Đang xử lý...
                        </span>
                    </button>
                </form>
            </c:if>

            <!-- Điều hướng quay lại -->
            <div class="text-center pt-2">
                <a href="${pageContext.request.contextPath}/login" class="back-link">
                    <i class="bi bi-arrow-left me-1"></i> Quay lại trang Đăng Nhập
                </a>
            </div>
        </div>
    </div>

    <!-- Footer hệ thống -->
    <jsp:include page="/views/layout/footer_v2.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Hiệu ứng UX: Trạng thái Loading và chống spam click khi submit form
        document.addEventListener("DOMContentLoaded", function () {
            const form = document.getElementById("forgotPasswordForm");
            if (form) {
                let isSubmitted = false;
                form.addEventListener("submit", function (e) {
                    const emailInput = document.getElementById("email");
                    if (!emailInput || !emailInput.value.trim()) {
                        return;
                    }

                    if (isSubmitted) {
                        e.preventDefault();
                        return;
                    }
                    isSubmitted = true;

                    const submitBtn = document.getElementById("submitBtn");
                    const btnText = document.getElementById("btnText");
                    const btnSpinner = document.getElementById("btnSpinner");
                    
                    submitBtn.setAttribute("disabled", "true");
                    btnText.classList.add("d-none");
                    btnSpinner.classList.remove("d-none");
                });
            }
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>