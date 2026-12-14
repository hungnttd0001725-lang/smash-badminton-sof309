<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-version="v2">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Đăng nhập Badminton Shop Cyber V2 - Đỉnh cao công nghệ trải nghiệm mua sắm vợt cầu lông">
    <title>Đăng Nhập Cyber V2 | Badminton Shop Pro Đà Nẵng</title>
    
    <!-- Bootstrap 5.3.3 CSS & Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800;900&family=JetBrains+Mono:wght@400;500;600;700&family=Outfit:wght@600;700;800;900&display=swap" rel="stylesheet">
    
    <!-- Enterprise Style System -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
    
    <style>
        :root {
            --bg-cyber: #0b1328;
            --surface-cyber: rgba(22, 34, 58, 0.88);
            --border-cyber: rgba(255, 255, 255, 0.16);
            --neon-green: #10b981;
            --neon-cyan: #06b6d4;
            --neon-glow: rgba(16, 185, 129, 0.45);
        }

        body.cyber-login-body {
            background: radial-gradient(ellipse 90% 60% at 50% -15%, rgba(16, 185, 129, 0.2), transparent 75%),
                        radial-gradient(ellipse 70% 50% at 90% 15%, rgba(6, 182, 212, 0.16), transparent 65%),
                        radial-gradient(ellipse 60% 45% at 10% 40%, rgba(99, 102, 241, 0.14), transparent 55%),
                        linear-gradient(180deg, #0e172a 0%, #0b1328 45%, #080d1a 100%) !important;
            background-color: var(--bg-cyber) !important;
            background-attachment: fixed !important;
            color: #ffffff !important;
            font-family: 'Plus Jakarta Sans', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            width: 100% !important;
            max-width: 100% !important;
        }

        .main-auth-container-v2 {
            flex: 1 0 auto;
            width: 100% !important;
            max-width: 100% !important;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: clamp(2rem, 4vw, 4.5rem) clamp(1rem, 3vw, 4rem);
            position: relative;
            box-sizing: border-box;
        }

        /* 2-Column Split Master Card V2: Titanium Glass 2026 */
        .cyber-login-card-split {
            width: 100% !important;
            max-width: 1320px;
            background: linear-gradient(145deg, rgba(22, 34, 58, 0.92) 0%, rgba(15, 23, 42, 0.92) 100%);
            backdrop-filter: blur(28px);
            -webkit-backdrop-filter: blur(28px);
            border: 1.5px solid rgba(255, 255, 255, 0.16);
            border-radius: 28px;
            overflow: hidden;
            box-shadow: 0 25px 60px -15px rgba(0, 0, 0, 0.5), 0 0 35px rgba(16, 185, 129, 0.15);
            display: flex;
            flex-direction: row;
            position: relative;
            z-index: 2;
        }

        /* Left Showcase Column */
        .cyber-showcase-col {
            flex: 1 1 50%;
            background: linear-gradient(135deg, rgba(6, 78, 59, 0.6) 0%, rgba(15, 23, 42, 0.95) 100%);
            border-right: 1px solid rgba(255, 255, 255, 0.08);
            padding: clamp(2.5rem, 4vw, 4.5rem);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
        }
        .cyber-showcase-col::before {
            content: '';
            position: absolute;
            top: -60px;
            left: -60px;
            width: 320px;
            height: 320px;
            background: radial-gradient(circle, rgba(34, 197, 94, 0.25) 0%, transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }

        /* Right Form Column */
        .cyber-form-col {
            flex: 1 1 50%;
            padding: clamp(2.5rem, 4vw, 4.5rem);
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: rgba(15, 23, 42, 0.9);
        }

        /* Form Inputs */
        .cyber-input-wrap {
            position: relative;
            margin-bottom: 1.25rem;
        }
        .cyber-input-wrap input {
            width: 100%;
            background: rgba(30, 41, 59, 0.6);
            border: 1.5px solid rgba(255, 255, 255, 0.12);
            border-radius: 14px;
            padding: 1rem 1rem 1rem 3.2rem;
            color: #ffffff;
            font-size: 0.95rem;
            font-weight: 500;
            outline: none;
            transition: all 0.25s ease;
        }
        .cyber-input-wrap input:focus {
            border-color: #22c55e;
            background: rgba(30, 41, 59, 0.9);
            box-shadow: 0 0 0 4px rgba(34, 197, 94, 0.2);
        }
        .cyber-input-wrap i.input-icon {
            position: absolute;
            left: 1.15rem;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 1.15rem;
            pointer-events: none;
            transition: color 0.25s ease;
        }
        .cyber-input-wrap input:focus ~ i.input-icon {
            color: #22c55e;
        }
        .cyber-input-wrap i.toggle-pwd {
            position: absolute;
            right: 1.15rem;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 1.15rem;
            cursor: pointer;
            transition: color 0.25s ease;
        }
        .cyber-input-wrap i.toggle-pwd:hover {
            color: #ffffff;
        }

        /* Quick Demo Account Pills */
        .demo-chip {
            border-radius: 9999px;
            padding: 5px 12px;
            font-size: 0.76rem;
            font-weight: 700;
            background: rgba(255, 255, 255, 0.06);
            border: 1px solid rgba(255, 255, 255, 0.12);
            color: #cbd5e1;
            cursor: pointer;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }
        .demo-chip:hover {
            background: rgba(34, 197, 94, 0.2);
            border-color: #22c55e;
            color: #ffffff;
            transform: translateY(-2px);
        }

        /* Responsive Breakpoint */
        @media (max-width: 991px) {
            .cyber-login-card-split {
                flex-direction: column;
            }
            .cyber-showcase-col {
                border-right: none;
                border-bottom: 1px solid rgba(255, 255, 255, 0.08);
            }
        }
    </style>
</head>
<body class="cyber-body cyber-login-body">
    <!-- Header V2 Navigation Included -->
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="main-auth-container-v2 w-100">
        <div class="cyber-login-card-split">
            <!-- Left Showcase Column: Đầy đủ tính năng giới thiệu như V1 nhưng phong cách Cyber V2 đồngỉnh cao -->
            <div class="cyber-showcase-col">
                <div>
                    <div class="d-flex align-items-center gap-2 mb-4">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-3 text-success fs-3" style="width: 48px; height: 48px; background: rgba(34, 197, 94, 0.15); border: 1px solid rgba(34, 197, 94, 0.3);">
                            <i class="bi bi-activity"></i>
                        </div>
                        <div>
                            <h4 class="fw-black text-white mb-0" style="font-family: 'Outfit', sans-serif; letter-spacing: -0.5px;">BADMINTON PRO</h4>
                            <span class="text-uppercase font-mono fw-bold" style="font-size: 0.7rem; color: #06b6d4; letter-spacing: 2px;">CYBER EDITION 2026</span>
                        </div>
                    </div>

                    <h1 class="text-white fw-black mb-3" style="font-family: 'Outfit', sans-serif; font-size: clamp(2rem, 3.2vw, 3rem); line-height: 1.15; letter-spacing: -1px;">
                        Chào Mừng Trở Lại <br>
                        <span style="background: linear-gradient(135deg, #22c55e, #06b6d4); -webkit-background-clip: text; background-clip: text; -webkit-text-fill-color: transparent;">Thế Giới Cầu Lông</span>
                    </h1>
                    <p class="text-white-50 mb-4" style="line-height: 1.8; font-size: 0.98rem;">
                        Trải nghiệm hệ sinh thái mua sắm cầu lông chính hãng, tra cứu hóa đơn bảo mật PBKDF2 và dịch vụ VIP bảo hành số 1 Đà Nẵng.
                    </p>

                    <!-- Feature 3-Grid -->
                    <div class="row g-2.5 mb-4">
                        <div class="col-4">
                            <div class="p-3 rounded-4 h-100 text-center" style="background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.1);">
                                <i class="bi bi-patch-check-fill text-success fs-4 d-block mb-1"></i>
                                <span class="fw-bold text-white small d-block">100% Chính Hãng</span>
                                <small class="text-white-50" style="font-size: 0.68rem;">Yonex &bull; Victor &bull; Lining</small>
                            </div>
                        </div>
                        <div class="col-4">
                            <div class="p-3 rounded-4 h-100 text-center" style="background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.1);">
                                <i class="bi bi-truck text-warning fs-4 d-block mb-1"></i>
                                <span class="fw-bold text-white small d-block">Giao Hàng Hỏa Tốc</span>
                                <small class="text-white-50" style="font-size: 0.68rem;">Nội thành 2H &bull; Toàn quốc</small>
                            </div>
                        </div>
                        <div class="col-4">
                            <div class="p-3 rounded-4 h-100 text-center" style="background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.1);">
                                <i class="bi bi-shield-lock-fill text-info fs-4 d-block mb-1"></i>
                                <span class="fw-bold text-white small d-block">Bảo Mật PBKDF2</span>
                                <small class="text-white-50" style="font-size: 0.68rem;">Salted Hash an toàn</small>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="pt-3 border-top border-white-subtle text-white-50 small">
                    <i class="bi bi-geo-alt-fill text-danger me-1"></i>Showroom: <strong>498/6 Nguyễn Tri Phương, Đà Nẵng</strong> &bull; Hotline: <strong>0914.340.309</strong>
                </div>
            </div>

            <!-- Right Form Column -->
            <div class="cyber-form-col">
                <div class="mb-4">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <h2 class="fw-black text-white mb-0" style="font-family: 'Outfit', sans-serif;">Đăng Nhập</h2>
                        <span class="badge rounded-pill bg-success-subtle text-success font-mono px-3 py-1">V2 SECURE</span>
                    </div>
                    <p class="text-white-50 small mb-0">Nhập email hoặc tên định danh để truy cập tài khoản của bạn</p>
                </div>

                <!-- Alert Messages (Bao phủ cả errorMessage, error và param) -->
                <c:if test="${not empty errorMessage or not empty error or not empty param.error}">
                    <div class="alert alert-danger rounded-4 py-2.5 px-3.5 small d-flex align-items-center gap-2.5 mb-3" style="background: rgba(239, 68, 68, 0.2); border: 1.5px solid rgba(239, 68, 68, 0.5); color: #fecaca; box-shadow: 0 4px 16px rgba(239, 68, 68, 0.2);">
                        <i class="bi bi-exclamation-octagon-fill fs-5 text-danger"></i>
                        <span class="fw-medium">${not empty errorMessage ? fn:escapeXml(errorMessage) : (not empty error ? fn:escapeXml(error) : 'Đăng nhập không thành công. Vui lòng kiểm tra lại thông tin.')}</span>
                    </div>
                </c:if>
                <c:if test="${not empty message or param.message == 'success'}">
                    <div class="alert alert-success rounded-4 py-2.5 px-3.5 small d-flex align-items-center gap-2.5 mb-3" style="background: rgba(34, 197, 94, 0.2); border: 1.5px solid rgba(34, 197, 94, 0.5); color: #bbf7d0; box-shadow: 0 4px 16px rgba(34, 197, 94, 0.2);">
                        <i class="bi bi-check-circle-fill fs-5 text-success"></i>
                        <span class="fw-medium">${not empty message ? fn:escapeXml(message) : 'Đăng ký tài khoản thành công! Vui lòng đăng nhập.'}</span>
                    </div>
                </c:if>
                <c:if test="${param.message == 'login_to_add_cart' or not empty sessionScope.infoMessage}">
                    <div class="alert alert-info rounded-4 py-2.5 px-3.5 small d-flex align-items-center gap-2.5 mb-3" style="background: rgba(6, 182, 212, 0.2); border: 1.5px solid rgba(6, 182, 212, 0.5); color: #a5f3fc; box-shadow: 0 4px 16px rgba(6, 182, 212, 0.2);">
                        <i class="bi bi-cart-check-fill fs-5 text-info"></i>
                        <div>
                            <span class="fw-bold d-block">${not empty sessionScope.infoMessage ? fn:escapeXml(sessionScope.infoMessage) : 'Sản phẩm đã được lưu sẵn vào giỏ hàng!'}</span>
                            <small class="text-white-50">Đăng nhập tài khoản Khách hàng để tiếp tục và tiến hành thanh toán ngay.</small>
                        </div>
                    </div>
                </c:if>

                <!-- Form đăng nhập -->
                <form action="${pageContext.request.contextPath}/login" method="post" id="cyberLoginForm">
                    <c:if test="${not empty csrfToken}">
                        <input type="hidden" name="csrfToken" value="${csrfToken}"/>
                    </c:if>
                    <c:if test="${empty csrfToken and not empty sessionScope.csrfToken}">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    </c:if>
                    <c:if test="${not empty returnUrl}">
                        <input type="hidden" name="returnUrl" value="${fn:escapeXml(returnUrl)}"/>
                    </c:if>
                    <c:if test="${empty returnUrl and not empty param.returnUrl}">
                        <input type="hidden" name="returnUrl" value="${fn:escapeXml(param.returnUrl)}"/>
                    </c:if>
                    <c:if test="${empty returnUrl and empty param.returnUrl and not empty param.redirect}">
                        <input type="hidden" name="returnUrl" value="${fn:escapeXml(param.redirect)}"/>
                    </c:if>

                    <!-- Email / Username (Chuẩn hóa name="email" và hỗ trợ identifier) -->
                    <div class="cyber-input-wrap">
                        <input type="text" id="email" name="email" 
                               value="${fn:escapeXml(not empty param.email ? param.email : param.identifier)}" 
                               placeholder="Email hoặc Tên đăng nhập" required autocomplete="username">
                        <i class="bi bi-envelope-at-fill input-icon"></i>
                    </div>

                    <!-- Password (Chuẩn hóa name="password") -->
                    <div class="cyber-input-wrap">
                        <input type="password" id="password" name="password" 
                               placeholder="Mật khẩu bảo mật" required autocomplete="current-password">
                        <i class="bi bi-lock-fill input-icon"></i>
                        <i class="bi bi-eye-slash-fill toggle-pwd" id="togglePwd" title="Ẩn/Hiện mật khẩu"></i>
                    </div>

                    <!-- Remember & Forgot -->
                    <div class="d-flex align-items-center justify-content-between mb-3 text-nowrap">
                        <label class="d-flex align-items-center gap-2 text-white-50 small cursor-pointer" style="font-size: 0.84rem; cursor: pointer;">
                            <input type="checkbox" name="rememberMe" id="rememberMe" class="form-check-input mt-0" style="background-color: rgba(30, 41, 59, 0.8); border-color: rgba(255, 255, 255, 0.2);">
                            <span>Ghi nhớ đăng nhập</span>
                        </label>
                        <a href="${pageContext.request.contextPath}/forgot-password" class="text-decoration-none small fw-semibold" style="color: #06b6d4; font-size: 0.84rem;">
                            Quên mật khẩu?
                        </a>
                    </div>

                    <!-- Submit Button -->
                    <button type="submit" class="btn btn-cyber-primary w-100 py-3 mb-3 fs-6 d-flex align-items-center justify-content-center gap-2" id="submitLoginBtn">
                        <i class="bi bi-box-arrow-in-right fs-5"></i>
                        <span>Đăng Nhập Ngay</span>
                    </button>
                </form>

                <div class="text-center text-white-50 small mt-2">
                    Chưa có tài khoản thành viên? 
                    <a href="${pageContext.request.contextPath}/register" class="fw-bold text-decoration-none" style="color: #22c55e;">
                        Đăng ký miễn phí ngay <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer V2 Navigation Included -->
    <jsp:include page="/views/layout/footer_v2.jsp" />

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Toggle Password Eye
        const togglePwd = document.getElementById('togglePwd');
        const pwdInput = document.getElementById('password') || document.getElementById('matKhau');
        if (togglePwd && pwdInput) {
            togglePwd.addEventListener('click', function() {
                const isPwd = pwdInput.type === 'password';
                pwdInput.type = isPwd ? 'text' : 'password';
                this.classList.toggle('bi-eye-slash-fill', !isPwd);
                this.classList.toggle('bi-eye-fill', isPwd);
            });
        }
    </script>
</body>
</html>