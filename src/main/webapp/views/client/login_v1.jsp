<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Đăng nhập Badminton Shop - Trải nghiệm mua sắm siêu cấp VIP Pro Max">
    <title>Đăng Nhập Supreme Pro - Badminton Shop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --primary: #059669;
            --primary-hover: #047857;
            --primary-light: #D1FAE5;
            --accent: #10B981;
            --accent-pink: #047857;
            --secondary: #0F172A;
            --surface: #FFFFFF;
            --bg-light: #F8FAFC;
            --gray-100: #F1F5F9;
            --gray-200: #E2E8F0;
            --gray-300: #CBD5E1;
            --gray-400: #94A3B8;
            --gray-500: #64748B;
            --gray-900: #0F172A;
            --radius-md: 20px;
            --radius-lg: 32px;
            --radius-xl: 42px;
            --duration: 0.4s;
            --ease-spring: cubic-bezier(0.175, 0.885, 0.32, 1.275);
            --ease-smooth: cubic-bezier(0.16, 1, 0.3, 1);
        }
        
        body {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #FFFFFF;
            background-image: 
                radial-gradient(at 10% 10%, rgba(5, 150, 105, 0.05) 0px, transparent 40%),
                radial-gradient(at 90% 90%, rgba(16, 185, 129, 0.05) 0px, transparent 40%),
                radial-gradient(at 50% 50%, rgba(15, 23, 42, 0.02) 0px, transparent 50%);
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: var(--secondary);
            -webkit-font-smoothing: antialiased;
        }

        .main-auth-container {
            flex-grow: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1.5rem clamp(1rem, 2.5vw, 3rem) 4rem;
            width: 100% !important;
            max-width: 100% !important;
            position: relative;
            overflow: hidden;
        }

        /* Hiệu ứng nền dịu êm theo thương hiệu */
        .main-auth-container::before {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(5, 150, 105, 0.08) 0%, transparent 70%);
            border-radius: 50%;
            top: 5%;
            left: 10%;
            z-index: 0;
            pointer-events: none;
        }

        .main-auth-container::after {
            content: '';
            position: absolute;
            width: 450px;
            height: 450px;
            background: radial-gradient(circle, rgba(16, 185, 129, 0.06) 0%, transparent 70%);
            border-radius: 50%;
            bottom: 5%;
            right: 10%;
            z-index: 0;
            pointer-events: none;
        }

        /* Khung Viền Sang Trọng Theo Design System */
        .login-wrapper-glow {
            position: relative;
            z-index: 1;
            padding: 1.5px;
            border-radius: calc(var(--radius-xl) + 1.5px);
            background: linear-gradient(135deg, rgba(5, 150, 105, 0.35), rgba(16, 185, 129, 0.2), rgba(5, 150, 105, 0.35));
            box-shadow: 0 25px 60px -15px rgba(15, 23, 42, 0.1), 0 0 25px rgba(5, 150, 105, 0.08);
            width: 100% !important;
            max-width: 100% !important;
        }

        .login-wrapper {
            display: flex;
            width: 100% !important;
            max-width: 100% !important;
            min-height: 560px;
            background: var(--surface);
            border-radius: var(--radius-xl);
            overflow: hidden;
            animation: wrapperIn 0.9s var(--ease-spring);
        }

        @keyframes wrapperIn {
            from { opacity: 0; transform: translateY(40px) scale(0.92); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        /* Left Banner VIP Thể Thao Tối Đỉnh Cao */
        .login-left {
            flex: 1.35;
            position: relative;
            background-color: var(--secondary);
            color: #ffffff;
            padding: 3rem;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            overflow: hidden;
        }
        
        .login-left::before {
            content: '';
            position: absolute;
            inset: 0;
            background: url('https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?q=80&w=2070&auto=format&fit=crop') center/cover no-repeat;
            opacity: 0.45;
            transform: scale(1);
            transition: transform 18s var(--ease-smooth);
        }

        .login-wrapper:hover .login-left::before {
            transform: scale(1.12);
        }

        .login-left::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.96) 0%, rgba(6, 78, 59, 0.85) 100%);
        }

        .left-content { position: relative; z-index: 2; }
        
        .brand-logo {
            display: inline-flex;
            align-items: center;
            gap: 18px;
            text-decoration: none;
            color: white;
            margin-bottom: 3.8rem;
            transition: transform var(--duration) var(--ease-smooth);
        }
        .brand-logo:hover { transform: translateX(8px); }
        
        .brand-icon {
            width: 65px;
            height: 65px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--accent) 100%);
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.1rem;
            box-shadow: 0 12px 25px rgba(5, 150, 105, 0.4);
            position: relative;
        }
        
        .brand-icon::after {
            content: '';
            position: absolute;
            inset: -3px;
            border-radius: inherit;
            background: linear-gradient(135deg, var(--accent), var(--accent-pink));
            z-index: -1;
            opacity: 0.6;
            filter: blur(6px);
        }
        
        .brand-text h2 { font-weight: 800; font-size: 2.1rem; margin: 0; letter-spacing: -0.5px; }
        .brand-text span { font-size: 0.82rem; color: #38BDF8; text-transform: uppercase; letter-spacing: 3.5px; font-weight: 700; }

        .hero-text h1 {
            font-weight: 800;
            font-size: 3.8rem;
            line-height: 1.08;
            margin-bottom: 1.6rem;
            letter-spacing: -1.5px;
            background: linear-gradient(to bottom right, #FFFFFF 25%, #E0E7FF 70%, #38BDF8 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .hero-text p {
            font-size: 1.15rem;
            color: rgba(255, 255, 255, 0.9);
            max-width: 92%;
            line-height: 1.85;
            margin: 0;
        }

        .features-grid {
            position: relative;
            z-index: 2;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.25rem;
            margin-top: 3.8rem;
        }
        
        .feature-item {
            display: flex;
            flex-direction: column;
            gap: 12px;
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(28px);
            -webkit-backdrop-filter: blur(28px);
            padding: 1.5rem 1.2rem;
            border-radius: var(--radius-md);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all var(--duration) var(--ease-smooth);
        }
        
        .feature-item:hover { 
            background: rgba(255, 255, 255, 0.18); 
            transform: translateY(-10px);
            border-color: rgba(255, 255, 255, 0.45);
            box-shadow: 0 25px 45px rgba(0,0,0,0.35);
        }
        
        .feature-item i { font-size: 1.8rem; color: #38BDF8; }
        .feature-item span { font-size: 0.86rem; font-weight: 600; line-height: 1.4; color: rgba(255, 255, 255, 0.99); }

        /* Right Form Container Nền Trắng Sạch Sẽ & Cực Sang */
        .login-right {
            flex: 0 0 600px;
            padding: 2.5rem 3.8rem;
            background: #FFFFFF;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        
        .login-title {
            font-weight: 800;
            font-size: 2.5rem;
            color: var(--gray-900);
            margin-bottom: 0.5rem;
            letter-spacing: -0.5px;
        }
        
        .login-subtitle {
            color: var(--gray-500);
            font-size: 1.05rem;
            margin-bottom: 3rem;
        }

        /* Form Controls Nền Trắng Hiệu Ứng Glassmorphism Nhẹ & Sâu */
        .form-floating-custom {
            position: relative;
            margin-bottom: 1.5rem;
        }
        
        .form-floating-custom input {
            width: 100%;
            padding: 1.25rem 1.25rem 1.25rem 3.9rem;
            font-size: 1.02rem;
            color: var(--gray-900);
            background: var(--gray-100);
            border: 2px solid var(--gray-200);
            border-radius: var(--radius-md);
            transition: all var(--duration) var(--ease-smooth);
            outline: none;
        }
        
        .form-floating-custom input:hover {
            border-color: var(--gray-300);
            background: #FFFFFF;
        }
        
        .form-floating-custom input:focus {
            background: #FFFFFF;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.15), 0 6px 15px rgba(5, 150, 105, 0.08);
        }
        
        .form-floating-custom i.icon-left {
            position: absolute;
            left: 1.4rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray-400);
            font-size: 1.35rem;
            transition: color var(--duration), transform var(--duration);
        }
        
        .form-floating-custom input:focus ~ i.icon-left { 
            color: var(--primary); 
            transform: translateY(-50%) scale(1.2);
        }
        
        .icon-eye {
            position: absolute;
            right: 1.4rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray-400);
            cursor: pointer;
            font-size: 1.35rem;
            padding: 4px;
            transition: color 0.2s;
        }
        
        .icon-eye:hover { color: var(--gray-900); }

        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2.4rem;
        }
        
        .form-check {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 0;
            padding: 0;
        }
        
        .form-check-input {
            width: 1.4rem;
            height: 1.4rem;
            margin-top: 0;
            cursor: pointer;
            border: 2px solid var(--gray-300);
            border-radius: 7px;
            transition: all 0.2s;
        }
        
        .form-check-input:checked {
            background-color: var(--primary);
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.22);
        }
        
        .form-check-label {
            font-size: 0.98rem;
            color: var(--gray-900);
            font-weight: 600;
            cursor: pointer;
            user-select: none;
        }

        .forgot-link {
            font-size: 0.98rem;
            color: var(--primary);
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s;
        }
        
        .forgot-link:hover {
            color: var(--primary-hover);
            text-decoration: underline;
        }

        /* Nút Đăng Nhập Thương Hiệu Cao Cấp */
        .btn-login {
            position: relative;
            width: 100%;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-hover) 100%);
            color: white;
            padding: 1.25rem;
            border-radius: var(--radius-md);
            border: none;
            font-size: 1.08rem;
            font-weight: 700;
            letter-spacing: 0.5px;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 12px;
            cursor: pointer;
            overflow: hidden;
            transition: all var(--duration) var(--ease-smooth);
            box-shadow: 0 10px 25px -4px rgba(5, 150, 105, 0.4);
        }
        
        .btn-login::after {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: linear-gradient(60deg, transparent, rgba(255,255,255,0.3), transparent);
            transform: rotate(30deg) translateX(-100%);
            transition: transform 0.75s ease-in-out;
        }
        
        .btn-login:hover::after {
            transform: rotate(30deg) translateX(100%);
        }

        .btn-login:hover {
            background: linear-gradient(135deg, var(--primary-hover) 0%, #064e3b 100%);
            transform: translateY(-2px);
            box-shadow: 0 15px 30px -4px rgba(5, 150, 105, 0.55);
        }
        
        .btn-login:active {
            transform: translateY(-1px);
        }

        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 2.4rem 0;
            color: var(--gray-400);
            font-size: 0.8rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 3px;
        }
        
        .divider::before, .divider::after { content: ''; flex: 1; border-bottom: 2px solid var(--gray-200); }
        .divider::before { margin-right: 1.5rem; }
        .divider::after { margin-left: 1.5rem; }

        .btn-register-outline {
            width: 100%;
            background: var(--gray-100);
            color: var(--gray-900);
            padding: 1.25rem;
            border-radius: var(--radius-md);
            border: 2px solid var(--gray-200);
            font-size: 1.08rem;
            font-weight: 700;
            text-decoration: none;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 12px;
            transition: all var(--duration) var(--ease-smooth);
        }
        
        .btn-register-outline:hover {
            background-color: #FFFFFF;
            border-color: var(--primary);
            color: var(--primary);
            transform: translateY(-3px);
            box-shadow: 0 16px 32px -4px rgba(15, 23, 42, 0.08);
        }

        /* Demo Account Chips V1 */
        .demo-chip-v1 {
            border-radius: 9999px;
            padding: 6px 14px;
            font-size: 0.82rem;
            font-weight: 700;
            background: #f8fafc;
            border: 1.5px solid #cbd5e1;
            color: #1e293b;
            cursor: pointer;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .demo-chip-v1:hover {
            background: #ffffff;
            border-color: var(--primary);
            color: var(--primary);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.15);
        }

        /* Alert Động Cao Cấp */
        .alert-custom {
            border-radius: var(--radius-md);
            font-size: 0.98rem;
            font-weight: 500;
            padding: 1.25rem 1.5rem;
            border: none;
            display: flex;
            align-items: center;
            gap: 15px;
            animation: bounceInAlert 0.6s var(--ease-spring);
        }
        
        @keyframes bounceInAlert { 
            0% { opacity: 0; transform: scale(0.95) translateY(-15px); } 
            60% { transform: scale(1.02) translateY(5px); }
            100% { opacity: 1; transform: scale(1) translateY(0); } 
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .login-left { display: none; }
            .login-right { flex: 1; padding: 3.5rem 2rem; }
            .login-wrapper-glow { margin: 1rem; }
            .login-wrapper { min-height: auto; }
        }
    </style>
</head>
<body>
    <jsp:include page="/views/layout/header_v1.jsp" />
    
    <div class="main-auth-container">
        <div class="login-wrapper-glow">
            <div class="login-wrapper">
                <!-- Left Banner Side VIP -->
                <div class="login-left">
                    <div class="left-content">
                        <a href="${pageContext.request.contextPath}/home" class="brand-logo">
                            <div class="brand-icon"><i class="bi bi-lightning-charge-fill"></i></div>
                            <div class="brand-text">
                                <h2>SMASH</h2>
                                <span>Badminton Store</span>
                            </div>
                        </a>
                        
                        <div class="hero-text">
                            <h1>ĐỈNH CAO<br>TỐC ĐỘ & SỨC MẠNH</h1>
                            <p>Làm chủ sân đấu với bộ sưu tập vợt và phụ kiện cầu lông chính hãng hàng đầu. Nâng tầm phong độ của bạn ngay hôm nay.</p>
                        </div>
                    </div>
                    
                    <div class="features-grid">
                        <div class="feature-item">
                            <i class="bi bi-patch-check-fill"></i>
                            <span>100% Chính hãng</span>
                        </div>
                        <div class="feature-item">
                            <i class="bi bi-award-fill"></i>
                            <span>Bảo hành uy tín</span>
                        </div>
                        <div class="feature-item">
                            <i class="bi bi-truck"></i>
                            <span>Giao hàng siêu tốc</span>
                        </div>
                    </div>
                </div>

                <!-- Right Form Side VIP (Nền trắng sang trọng) -->
                <div class="login-right">
                    <h2 class="login-title">Chào mừng trở lại!</h2>
                    <p class="login-subtitle">Nhập thông tin tài khoản để truy cập hệ thống.</p>
                    
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger alert-custom mb-4">
                            <i class="bi bi-exclamation-triangle-fill text-danger fs-4"></i>
                            <span>${fn:escapeXml(errorMessage)}</span>
                        </div>
                    </c:if>
                    <c:if test="${param.message == 'success'}">
                        <div class="alert alert-success alert-custom mb-4">
                            <i class="bi bi-check-circle-fill text-success fs-4"></i>
                            <span>Đăng ký thành công! Vui lòng đăng nhập.</span>
                        </div>
                    </c:if>
                    <c:if test="${param.message == 'reset_success'}">
                        <div class="alert alert-success alert-custom mb-4">
                            <i class="bi bi-shield-check text-success fs-4"></i>
                            <span>Đặt lại mật khẩu thành công! Vui lòng đăng nhập bằng mật khẩu mới của bạn.</span>
                        </div>
                    </c:if>
                    <c:if test="${param.message == 'login_required'}">
                        <div class="alert alert-info alert-custom mb-4" style="background-color: var(--primary-light); color: var(--primary-hover);">
                            <i class="bi bi-lock-fill fs-4"></i>
                            <span>Vui lòng đăng nhập tài khoản để tiếp tục thao tác.</span>
                        </div>
                    </c:if>
                    <c:if test="${param.message == 'checkout'}">
                        <div class="alert alert-info alert-custom mb-4" style="background-color: var(--primary-light); color: var(--primary-hover);">
                            <i class="bi bi-info-circle-fill fs-4"></i>
                            <span>Vui lòng đăng nhập để tiến hành thanh toán đơn hàng.</span>
                        </div>
                    </c:if>
                    <c:if test="${param.message == 'login_to_add_cart' or not empty sessionScope.infoMessage}">
                        <div class="alert alert-info alert-custom mb-4" style="background-color: var(--primary-light); color: var(--primary-hover); border: 1.5px solid rgba(5, 150, 105, 0.4);">
                            <i class="bi bi-cart-check-fill fs-4 text-success"></i>
                            <div>
                                <span class="fw-bold d-block">${not empty sessionScope.infoMessage ? fn:escapeXml(sessionScope.infoMessage) : 'Sản phẩm đã được lưu sẵn vào giỏ hàng!'}</span>
                                <small style="color: #065f46;">Đăng nhập để tự động liên kết giỏ hàng thành tài khoản Khách hàng và tiến hành thanh toán ngay.</small>
                            </div>
                        </div>
                    </c:if>
                    <c:if test="${param.message == 'login_required_order'}">
                        <div class="alert alert-info alert-custom mb-4" style="background-color: var(--primary-light); color: var(--primary-hover);">
                            <i class="bi bi-box-seam-fill fs-4"></i>
                            <div>
                                <span class="fw-bold d-block">Vui lòng đăng nhập để tra cứu lịch sử đơn hàng!</span>
                                <small style="color: #065f46;">Nếu bạn mua hàng với tư cách khách, bạn có thể <a href="${pageContext.request.contextPath}/invoice/lookup" class="text-decoration-underline fw-bold" style="color: #047857;">Tra cứu bằng Hóa Đơn &amp; MST</a> trực tiếp.</small>
                            </div>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/login" method="POST" id="loginForm">
                        <c:if test="${not empty csrfToken}">
                            <input type="hidden" name="csrfToken" value="${csrfToken}"/>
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

                        <div class="form-floating-custom">
                            <input type="text" name="email" id="email" placeholder="Nhập Email hoặc Tên đăng nhập" required autofocus autocomplete="username">
                            <i class="bi bi-person-fill icon-left"></i>
                        </div>
                        
                        <div class="form-floating-custom">
                            <input type="password" name="password" id="password" placeholder="Nhập mật khẩu" required autocomplete="current-password">
                            <i class="bi bi-lock-fill icon-left"></i>
                            <i class="bi bi-eye-slash-fill icon-eye" id="togglePassword" role="button" aria-label="Hiện/Ẩn mật khẩu"></i>
                        </div>

                        <div class="form-options">
                            <div class="form-check">
                                <input class="form-check-input shadow-none" type="checkbox" id="rememberMe" name="rememberMe">
                                <label class="form-check-label" for="rememberMe">Nhớ tài khoản</label>
                            </div>
                            <a href="${pageContext.request.contextPath}/forgot-password" class="forgot-link">Quên mật khẩu?</a>
                        </div>

                        <button type="submit" class="btn-login eff-btn-shimmer" id="submitBtn">
                            <span>Đăng Nhập Ngay</span> <i class="bi bi-arrow-right fs-5"></i>
                        </button>
                        
                        <div class="divider">HOẶC</div>
                        
                        <a href="${pageContext.request.contextPath}/register" class="btn-register-outline">
                            <i class="bi bi-person-plus fs-5"></i> Tạo Tài Khoản Mới
                        </a>
                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <jsp:include page="/views/layout/footer_v1.jsp" />

    <script>
        // Toggle Password Visibility
        const togglePassword = document.querySelector('#togglePassword');
        const password = document.querySelector('#password');

        if (togglePassword && password) {
            togglePassword.addEventListener('click', function () {
                const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
                password.setAttribute('type', type);
                this.classList.toggle('bi-eye-slash-fill');
                this.classList.toggle('bi-eye-fill');
            });
        }
    </script>
</body>
</html>