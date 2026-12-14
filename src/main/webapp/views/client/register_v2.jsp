<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
            <!DOCTYPE html>
            <html lang="vi" data-theme="dark" data-version="v2">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <meta name="description"
                    content="Đăng ký tài khoản BADMINTON SHOP - Trải nghiệm mua sắm và dịch vụ căng cước BWF chuyên nghiệp">
                <title>Đăng Ký Tài Khoản - BADMINTON SHOP</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
                <link rel="preconnect" href="https://fonts.googleapis.com">
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                <link
                    href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
                <style>
                    /* ============================================================
                       QUANTUM CYBER-LUXURY VVIP ULTIMATE REGISTER INTERFACE v2.0
                       FULL DARK CYBERPUNK NEON EDITION - 100% CRYSTAL CONTRAST
                       ============================================================ */
                    :root {
                        --vvip-primary: #10b981;
                        --vvip-secondary: #059669;
                        --vvip-accent: #34d399;
                        --vvip-cyan: #06b6d4;
                        --vvip-gradient: linear-gradient(135deg, #10b981 0%, #059669 50%, #047857 100%);
                        --vvip-gradient-hover: linear-gradient(135deg, #34d399 0%, #10b981 50%, #059669 100%);
                        --vvip-dark-bg: #070b14;
                        --vvip-card-bg: #0d1527;
                        --vvip-radius-xl: 32px;
                        --vvip-radius-md: 16px;
                        --vvip-shadow: 0 30px 80px -15px rgba(0, 0, 0, 0.9), 0 0 40px rgba(16, 185, 129, 0.25);
                    }

                    body {
                        font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                        background-color: #070b14 !important;
                        color: #f8fafc !important;
                        min-height: 100vh;
                        display: flex;
                        flex-direction: column;
                        background-image:
                            radial-gradient(circle at 10% 20%, rgba(16, 185, 129, 0.15) 0%, transparent 45%),
                            radial-gradient(circle at 90% 80%, rgba(6, 182, 212, 0.14) 0%, transparent 45%),
                            radial-gradient(circle at 50% 50%, rgba(99, 102, 241, 0.1) 0%, transparent 60%) !important;
                        font-style: normal !important;
                    }

                    /* CHỐNG TOÀN BỘ CHỮ IN NGHIÊNG MẶC ĐỊNH */
                    em, i.bi, .perk-desc, .hero-subtext, .form-sub-title,
                    .preview-content-text, .form-footer-nav, label, span, p, div, a {
                        font-style: normal !important;
                    }

                    .heading-font {
                        font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                        font-style: normal !important;
                    }

                    .main-register-section {
                        flex-grow: 1;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        padding: 2.5rem clamp(1rem, 2.5vw, 3rem);
                        width: 100% !important;
                        max-width: 100% !important;
                    }

                    .register-container {
                        width: 100% !important;
                        max-width: 100% !important;
                        background: linear-gradient(145deg, rgba(17, 26, 46, 0.96) 0%, rgba(10, 16, 30, 0.98) 100%) !important;
                        border-radius: var(--vvip-radius-xl) !important;
                        box-shadow: var(--vvip-shadow) !important;
                        border: 1.5px solid rgba(16, 185, 129, 0.35) !important;
                        overflow: hidden !important;
                        display: flex !important;
                        backdrop-filter: blur(20px) !important;
                        -webkit-backdrop-filter: blur(20px) !important;
                        animation: containerEntrance 0.8s cubic-bezier(0.16, 1, 0.3, 1);
                    }

                    @keyframes containerEntrance {
                        from { opacity: 0; transform: translateY(30px) scale(0.97); }
                        to { opacity: 1; transform: translateY(0) scale(1); }
                    }

                    /* Hero Left Column (VVIP Quantum Cyber Theme) */
                    .register-hero-side {
                        flex: 0 0 42%;
                        background: linear-gradient(145deg, #050d1a 0%, #0a1728 50%, #0f1c30 100%) !important;
                        color: #ffffff !important;
                        padding: 4.5rem 3.5rem !important;
                        position: relative !important;
                        display: flex !important;
                        flex-direction: column !important;
                        justify-content: space-between !important;
                        overflow: hidden !important;
                        border-right: 1.5px solid rgba(16, 185, 129, 0.3) !important;
                    }

                    .register-hero-side::before {
                        content: '';
                        position: absolute;
                        top: 0; left: 0; right: 0; bottom: 0;
                        background: url('https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?q=80&w=2070&auto=format&fit=crop') center/cover no-repeat;
                        opacity: 0.12;
                        mix-blend-mode: luminosity;
                    }

                    .hero-mesh-glow {
                        position: absolute;
                        width: 550px;
                        height: 550px;
                        background: radial-gradient(circle, rgba(16, 185, 129, 0.35) 0%, rgba(6, 182, 212, 0.2) 50%, transparent 70%);
                        border-radius: 50%;
                        top: -180px;
                        left: -180px;
                        pointer-events: none;
                        animation: vvipPulse 6s ease-in-out infinite alternate;
                    }

                    @keyframes vvipPulse {
                        0% { transform: scale(1) translate(0, 0); opacity: 0.6; }
                        100% { transform: scale(1.25) translate(30px, 30px); opacity: 0.95; }
                    }

                    .hero-inner-content {
                        position: relative;
                        z-index: 2;
                    }

                    .hero-brand-badge {
                        display: inline-flex;
                        align-items: center;
                        gap: 12px;
                        background: rgba(16, 185, 129, 0.15) !important;
                        border: 1.5px solid #10b981 !important;
                        padding: 10px 24px;
                        border-radius: 9999px;
                        margin-bottom: 2.5rem;
                        box-shadow: 0 0 25px rgba(16, 185, 129, 0.35);
                    }

                    .hero-headline {
                        font-size: 3.2rem;
                        font-weight: 900;
                        line-height: 1.15;
                        letter-spacing: -0.02em;
                        margin-bottom: 1.5rem;
                        color: #ffffff !important;
                    }

                    .hero-headline span {
                        background: linear-gradient(135deg, #10b981 0%, #34d399 50%, #06b6d4 100%) !important;
                        -webkit-background-clip: text !important;
                        background-clip: text !important;
                        -webkit-text-fill-color: transparent !important;
                        filter: drop-shadow(0 2px 14px rgba(16, 185, 129, 0.5));
                    }

                    .hero-subtext {
                        color: #94a3b8 !important;
                        font-size: 1.1rem;
                        line-height: 1.8;
                        margin-bottom: 2.5rem;
                        font-weight: 500;
                    }

                    .perks-grid {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 1.25rem;
                        position: relative;
                        z-index: 2;
                    }

                    .perk-card {
                        background: rgba(15, 23, 42, 0.85) !important;
                        border: 1.5px solid rgba(16, 185, 129, 0.25) !important;
                        border-radius: var(--vvip-radius-md);
                        padding: 1.25rem;
                        transition: all 0.35s ease;
                        position: relative;
                        overflow: hidden;
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
                    }

                    .perk-card:hover {
                        background: rgba(22, 33, 56, 0.95) !important;
                        transform: translateY(-6px);
                        border-color: #10b981 !important;
                        box-shadow: 0 18px 45px rgba(16, 185, 129, 0.4);
                    }

                    .perk-icon {
                        font-size: 1.8rem;
                        background: linear-gradient(135deg, #10b981 0%, #06b6d4 100%);
                        -webkit-background-clip: text;
                        background-clip: text;
                        -webkit-text-fill-color: transparent;
                        margin-bottom: 0.5rem;
                        display: inline-block;
                    }

                    .perk-title {
                        font-size: 0.95rem;
                        font-weight: 800;
                        color: #ffffff !important;
                        margin-bottom: 0.3rem;
                    }

                    .perk-desc {
                        font-size: 0.82rem;
                        color: #94a3b8 !important;
                        line-height: 1.5;
                        font-weight: 500;
                    }

                    /* Form Right Column - Full Dark Cyberpunk */
                    .register-form-side {
                        flex: 1;
                        padding: 4.5rem 4rem;
                        background: linear-gradient(145deg, rgba(14, 23, 42, 0.98) 0%, rgba(9, 15, 28, 0.98) 100%) !important;
                        overflow: visible;
                    }

                    .form-header-badge {
                        display: inline-block;
                        font-size: 0.8rem;
                        font-weight: 900;
                        text-transform: uppercase;
                        letter-spacing: 2px;
                        color: #34d399 !important;
                        background: rgba(16, 185, 129, 0.12) !important;
                        padding: 8px 18px;
                        border-radius: 9999px;
                        margin-bottom: 0.75rem;
                        border: 1.5px solid rgba(16, 185, 129, 0.35) !important;
                        box-shadow: 0 0 15px rgba(16, 185, 129, 0.2);
                    }

                    .form-main-title {
                        font-size: 2.5rem;
                        font-weight: 900;
                        letter-spacing: -0.02em;
                        margin-bottom: 0.4rem;
                        color: #ffffff !important;
                        text-shadow: 0 2px 14px rgba(0, 0, 0, 0.6);
                    }

                    .form-sub-title {
                        font-size: 1rem;
                        color: #94a3b8 !important;
                        margin-bottom: 2.2rem;
                        font-weight: 500;
                    }

                    /* Input Controls */
                    .field-label {
                        font-size: 0.88rem;
                        font-weight: 700;
                        margin-bottom: 0.5rem;
                        display: flex;
                        align-items: center;
                        gap: 6px;
                        color: #f1f5f9 !important;
                    }

                    .field-label .req {
                        color: #f43f5e !important;
                        font-weight: 900;
                    }

                    .input-box {
                        position: relative;
                        margin-bottom: 0.5rem;
                    }

                    .input-box .icon-front {
                        position: absolute;
                        left: 1.25rem;
                        top: 50%;
                        transform: translateY(-50%);
                        color: #10b981 !important;
                        font-size: 1.2rem;
                        pointer-events: none;
                        transition: all 0.3s ease;
                        z-index: 4;
                    }

                    .input-box .form-control-enterprise,
                    .input-box .form-select-enterprise {
                        width: 100%;
                        background: rgba(22, 33, 56, 0.75) !important;
                        border: 1.5px solid rgba(255, 255, 255, 0.14) !important;
                        border-radius: var(--vvip-radius-md) !important;
                        padding: 0.95rem 1.15rem 0.95rem 3.4rem !important;
                        font-size: 0.95rem !important;
                        color: #ffffff !important;
                        font-family: inherit;
                        outline: none;
                        font-weight: 600;
                        transition: all 0.3s ease;
                    }

                    .input-box .form-control-enterprise::placeholder {
                        color: #64748b !important;
                        font-weight: 500;
                    }

                    .input-box .form-select-enterprise {
                        cursor: pointer;
                        padding-right: 2.75rem !important;
                        appearance: none;
                        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%2310b981' viewBox='0 0 16 16'%3E%3Cpath fill-rule='evenodd' d='M1.646 4.646a.5.5 0 0 1 .708 0L8 10.293l5.646-5.647a.5.5 0 0 1 .708.708l-6 6a.5.5 0 0 1-.708 0l-6-6a.5.5 0 0 1 0-.708z'/%3E%3C/svg%3E") !important;
                        background-repeat: no-repeat !important;
                        background-position: right 1.25rem center !important;
                        background-size: 14px !important;
                    }

                    .input-box .form-select-enterprise option {
                        background-color: #0f172a !important;
                        color: #ffffff !important;
                    }

                    .input-box .form-control-enterprise:focus,
                    .input-box .form-select-enterprise:focus {
                        background: rgba(28, 43, 73, 0.95) !important;
                        border-color: #10b981 !important;
                        box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.2), 0 0 20px rgba(16, 185, 129, 0.35) !important;
                        color: #ffffff !important;
                    }

                    /* Trạng thái xác nhận mật khẩu chuẩn / lỗi */
                    .input-box .form-control-enterprise.is-match {
                        border-color: #10b981 !important;
                        background-color: rgba(6, 78, 59, 0.35) !important;
                        box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.25) !important;
                    }

                    .input-box .form-control-enterprise.is-mismatch {
                        border-color: #ef4444 !important;
                        background-color: rgba(127, 29, 29, 0.35) !important;
                        box-shadow: 0 0 0 4px rgba(239, 68, 68, 0.25) !important;
                    }

                    .eye-toggle-btn {
                        position: absolute;
                        right: 1.25rem;
                        top: 50%;
                        transform: translateY(-50%);
                        color: #94a3b8;
                        cursor: pointer;
                        font-size: 1.25rem;
                        padding: 4px;
                        transition: all 0.25s ease;
                        user-select: none;
                        z-index: 5;
                    }

                    .eye-toggle-btn:hover {
                        color: #34d399 !important;
                        transform: translateY(-50%) scale(1.15);
                    }

                    /* Khối xác nhận tuổi đồng bộ Cyberpunk */
                    #ageBadgeContainer {
                        height: 48px;
                        background: rgba(22, 33, 56, 0.75) !important;
                        border: 1.5px solid rgba(255, 255, 255, 0.14) !important;
                        border-radius: var(--vvip-radius-md) !important;
                    }

                    #calculatedAgeNumber {
                        color: #10b981 !important;
                        font-weight: 800 !important;
                        font-family: monospace;
                    }

                    #ageIconFront {
                        color: #10b981 !important;
                    }

                    #calculatedAgeText {
                        background: rgba(16, 185, 129, 0.15) !important;
                        color: #34d399 !important;
                        border: 1px solid rgba(16, 185, 129, 0.35) !important;
                    }

                    /* Password Strength Meter Styles */
                    .password-strength-container {
                        margin-top: 0.5rem;
                        margin-bottom: 1.25rem;
                    }

                    .strength-bar-track {
                        height: 6px;
                        width: 100%;
                        background: rgba(255, 255, 255, 0.1) !important;
                        border-radius: 9999px;
                        overflow: hidden;
                        display: flex;
                        gap: 4px;
                        margin-bottom: 6px;
                    }

                    .strength-segment {
                        flex: 1;
                        height: 100%;
                        background: transparent;
                        transition: all 0.3s ease;
                        border-radius: 9999px;
                    }

                    .strength-info-text {
                        font-size: 0.8rem;
                        font-weight: 700;
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        color: #cbd5e1 !important;
                    }

                    .strength-rules {
                        display: flex;
                        flex-wrap: wrap;
                        gap: 8px;
                        margin-top: 6px;
                    }

                    .rule-badge {
                        font-size: 0.72rem;
                        font-weight: 600;
                        padding: 3px 10px;
                        border-radius: 6px;
                        background: rgba(30, 41, 59, 0.75) !important;
                        color: #94a3b8 !important;
                        border: 1px solid rgba(255, 255, 255, 0.08) !important;
                        transition: all 0.2s ease;
                        display: inline-flex;
                        align-items: center;
                        gap: 4px;
                    }

                    .rule-badge.passed {
                        background: rgba(16, 185, 129, 0.2) !important;
                        color: #34d399 !important;
                        border-color: rgba(16, 185, 129, 0.4) !important;
                    }

                    /* Notification Badge for Password Match status */
                    .password-match-feedback {
                        font-size: 0.8rem;
                        font-weight: 700;
                        margin-top: 6px;
                        display: flex;
                        align-items: center;
                        gap: 6px;
                        transition: all 0.3s ease;
                    }

                    .password-match-feedback.match {
                        color: #34d399 !important;
                    }

                    .password-match-feedback.mismatch {
                        color: #f43f5e !important;
                    }

                    @keyframes vvipShake {
                        0%, 100% { transform: translateX(0); }
                        20%, 60% { transform: translateX(-6px); }
                        40%, 80% { transform: translateX(6px); }
                    }

                    .shake {
                        animation: vvipShake 0.4s cubic-bezier(0.36, 0.07, 0.19, 0.97) both;
                        border-color: #ef4444 !important;
                        box-shadow: 0 0 15px rgba(239, 68, 68, 0.4) !important;
                    }

                    /* Live Address Preview Card */
                    .address-preview-card {
                        background: linear-gradient(135deg, rgba(16, 185, 129, 0.14) 0%, rgba(6, 182, 212, 0.1) 100%) !important;
                        border: 1.5px solid rgba(16, 185, 129, 0.4) !important;
                        border-radius: var(--vvip-radius-md) !important;
                        padding: 1.1rem 1.5rem;
                        margin-bottom: 1.75rem;
                        display: flex;
                        align-items: center;
                        gap: 16px;
                        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.5) !important;
                    }

                    .preview-icon-badge {
                        width: 46px;
                        height: 46px;
                        border-radius: 14px;
                        background: var(--vvip-gradient) !important;
                        color: #ffffff !important;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 1.3rem;
                        flex-shrink: 0;
                        box-shadow: 0 8px 20px rgba(16, 185, 129, 0.35) !important;
                    }

                    .preview-content-title {
                        font-size: 0.78rem;
                        font-weight: 900;
                        text-transform: uppercase;
                        letter-spacing: 1px;
                        color: #38bdf8 !important;
                        margin-bottom: 4px;
                    }

                    .preview-content-text {
                        font-size: 0.95rem;
                        font-weight: 700;
                        color: #f8fafc !important;
                        line-height: 1.4;
                    }

                    /* Submit Button */
                    .btn-register-submit {
                        width: 100%;
                        background: var(--vvip-gradient) !important;
                        color: #ffffff !important;
                        border: 1px solid rgba(52, 211, 153, 0.5) !important;
                        border-radius: 9999px;
                        padding: 1.15rem 2rem;
                        font-size: 1.1rem;
                        font-weight: 900;
                        letter-spacing: 1px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        gap: 14px;
                        cursor: pointer;
                        box-shadow: 0 15px 35px -4px rgba(16, 185, 129, 0.45) !important;
                        transition: all 0.35s ease;
                        position: relative;
                        overflow: hidden;
                    }

                    .btn-register-submit:hover {
                        background: var(--vvip-gradient-hover) !important;
                        transform: translateY(-3px) scale(1.01);
                        box-shadow: 0 22px 48px -4px rgba(16, 185, 129, 0.7), 0 0 25px rgba(16, 185, 129, 0.45) !important;
                        filter: brightness(1.05);
                    }

                    .btn-register-submit:active {
                        transform: translateY(-1px);
                    }

                    .form-footer-nav {
                        text-align: center;
                        margin-top: 1.75rem;
                        font-size: 0.95rem;
                        color: #94a3b8 !important;
                        font-weight: 600;
                    }

                    .form-footer-nav a {
                        color: #38bdf8 !important;
                        font-weight: 800;
                        text-decoration: none;
                        transition: all 0.2s ease;
                    }

                    .form-footer-nav a:hover {
                        text-decoration: underline;
                        color: #7dd3fc !important;
                    }

                    @media (max-width: 992px) {
                        .register-container {
                            flex-direction: column;
                            max-width: 720px;
                        }

                        .register-hero-side {
                            padding: 3rem 2rem !important;
                            border-right: none !important;
                            border-bottom: 2px solid rgba(16, 185, 129, 0.3) !important;
                        }

                        .register-form-side {
                            padding: 3rem 2rem !important;
                        }
                    }

                    @media (max-width: 576px) {
                        .main-register-section {
                            padding: 1.5rem 0.75rem;
                        }

                        .register-hero-side {
                            padding: 2rem 1.25rem !important;
                        }

                        .hero-headline {
                            font-size: 2.2rem;
                        }

                        .perks-grid {
                            grid-template-columns: 1fr;
                        }

                        .register-form-side {
                            padding: 2rem 1.25rem !important;
                        }

                        .form-main-title {
                            font-size: 1.8rem;
                        }
                    }
                </style>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>

            <body class="cyber-body">
                <jsp:include page="/views/layout/header_v2.jsp" />

                <main class="main-register-section">
                    <div class="register-container">

                        <!-- CỘT TRÁI: THƯƠNG HIỆU & ĐẶC QUYỀN VVIP QUANTUM -->
                        <div class="register-hero-side">
                            <div class="hero-mesh-glow"></div>
                            <div class="hero-inner-content">
                                <div class="hero-brand-badge">
                                    <i class="bi bi-award-fill text-info fs-5"></i>
                                    <span class="small fw-bold tracking-wider text-info">SMASH VVIP QUANTUM</span>
                                </div>

                                <div class="hero-headline heading-font">
                                    ĐỈNH CAO<br>
                                    <span>ĐẶC QUYỀN VÔ ĐỊCH</span><br>
                                    CẦU LÔNG
                                </div>

                                <div class="hero-subtext">
                                    Trở thành nhà vô địch thực thụ với tài khoản định danh VVIP. Trải nghiệm hệ thống
                                    chiết khấu tối đa, đặc quyền săn vợt phiên bản giới hạn và bảo hành điện tử toàn
                                    quốc.
                                </div>
                            </div>

                            <div class="perks-grid">
                                <div class="perk-card">
                                    <div class="perk-icon"><i class="bi bi-gem"></i></div>
                                    <div class="perk-title heading-font">Hạng VVIP Độc Quyền</div>
                                    <div class="perk-desc">Chiết khấu thành viên trọn đời.</div>
                                </div>
                                <div class="perk-card">
                                    <div class="perk-icon"><i class="bi bi-shield-check"></i></div>
                                    <div class="perk-title heading-font">Bảo Hành Điện Tử</div>
                                    <div class="perk-desc">Tra cứu nhanh chóng, chính hãng.</div>
                                </div>
                                <div class="perk-card">
                                    <div class="perk-icon"><i class="bi bi-lightning-charge-fill"></i></div>
                                    <div class="perk-title heading-font">Giao Hỏa Tốc 2H</div>
                                    <div class="perk-desc">Ưu tiên vận chuyển toàn quốc.</div>
                                </div>
                                <div class="perk-card">
                                    <div class="perk-icon"><i class="bi bi-patch-check-fill"></i></div>
                                    <div class="perk-title heading-font">100% Chính Hãng</div>
                                    <div class="perk-desc">Yonex, Victor, Li-Ning chuẩn hãng.</div>
                                </div>
                            </div>
                        </div>

                        <!-- CỘT PHẢI: FORM ĐĂNG KÝ -->
                        <div class="register-form-side">
                            <span class="form-header-badge heading-font">HỆ THỐNG ĐĂNG KÝ VVIP</span>
                            <h2 class="form-main-title heading-font">Khởi Tạo Tài Khoản</h2>
                            <p class="form-sub-title">Trở thành thành viên đặc quyền cao cấp nhất chỉ với vài bước định
                                danh.</p>

                            <c:if test="${not empty errorMessage}">
                                <div class="alert alert-danger d-flex align-items-center gap-3 rounded-4 py-3 px-4 mb-4 border-2 border-danger-subtle shadow-sm"
                                    role="alert" style="background: rgba(239, 68, 68, 0.1); color: #ef4444;">
                                    <i class="bi bi-exclamation-octagon-fill fs-4"></i>
                                    <span class="small fw-bold">${fn:escapeXml(errorMessage)}</span>
                                </div>
                            </c:if>

                            <form action="${pageContext.request.contextPath}/register" method="POST" id="registerForm"
                                novalidate>
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">

                                <!-- 1. HỌ TÊN & SỐ ĐIỆN THOẠI -->
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label class="field-label">Họ và tên <span class="req">*</span></label>
                                        <div class="input-box">
                                            <input type="text" name="fullName" class="form-control-enterprise"
                                                value="${fn:escapeXml(fullName)}" placeholder="Vui lòng nhập họ và tên"
                                                required autofocus>
                                            <i class="bi bi-person-badge-fill icon-front"></i>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="field-label">Số điện thoại <span class="req">*</span></label>
                                        <div class="input-box">
                                            <input type="tel" name="phone" class="form-control-enterprise"
                                                value="${fn:escapeXml(phone)}" placeholder="Vui lòng nhập số điện thoại"
                                                required pattern="^0\d{9,10}$">
                                            <i class="bi bi-phone-fill icon-front"></i>
                                        </div>
                                    </div>
                                </div>

                                <!-- 2. EMAIL & CCCD & MST -->
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label class="field-label">Địa chỉ Email <span class="req">*</span></label>
                                        <div class="input-box">
                                            <input type="email" name="email" class="form-control-enterprise"
                                                value="${fn:escapeXml(email)}" placeholder="name@example.com" required>
                                            <i class="bi bi-envelope-at-fill icon-front"></i>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="field-label">Số CCCD / CMND <span
                                                class="text-muted small fw-normal">(Tùy chọn)</span></label>
                                        <div class="input-box">
                                            <input type="text" name="cccd" id="cccdInput" class="form-control-enterprise font-mono"
                                                value="${fn:escapeXml(cccd)}" placeholder="12 chữ số căn cước" maxlength="12" autocomplete="off">
                                            <i class="bi bi-card-heading icon-front"></i>
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <div class="d-flex align-items-center justify-content-between mb-1">
                                            <label class="field-label mb-0" for="mstInput">Mã Số Thuế <span
                                                class="text-muted small fw-normal">(Tùy chọn)</span></label>
                                            <span id="mstLinkedBadge" class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-2 py-1 small" style="display: none;">
                                                <i class="bi bi-link-45deg me-1"></i>Đồng bộ tự động theo CCCD (Đề án 06)
                                            </span>
                                        </div>
                                        <div class="input-box position-relative">
                                            <input type="text" name="MST" id="mstInput" class="form-control-enterprise font-mono pe-5"
                                                value="${fn:escapeXml(MST)}"
                                                placeholder="Mã số thuế cá nhân (tự động gắn liên kết theo CCCD) / doanh nghiệp" maxlength="14" autocomplete="off">
                                            <i class="bi bi-receipt icon-front"></i>
                                            <button type="button" id="btnSyncMstWithCccd" class="btn btn-sm btn-outline-info position-absolute end-0 top-50 translate-middle-y me-2 rounded-pill px-2 py-1 shadow-sm" style="display: none; font-size: 0.75rem; z-index: 5;" title="Khôi phục liên kết đồng bộ theo số CCCD">
                                                <i class="bi bi-arrow-repeat me-1"></i>Đồng bộ theo CCCD
                                            </button>
                                        </div>
                                        <small class="form-text text-muted d-block mt-1" id="mstNoteText">
                                            <i class="bi bi-info-circle me-1"></i>Khi nhập số CCCD, Mã số thuế cá nhân sẽ tự động gắn liên kết theo số CCCD (theo Luật Quản lý thuế số 38/2019/QH14 &amp; Đề án 06).
                                        </small>
                                    </div>

                                    <!-- 2.5 NGÀY THÁNG NĂM SINH & TÍNH TUỔI TỰ ĐỘNG (QUY ĐỊNH: ĐỦ 18 TUỔI) -->
                                    <div class="col-md-7">
                                        <label class="field-label">Ngày, tháng, năm sinh <span class="req">*</span> <small class="text-muted fw-normal">(Yêu cầu &ge; 18 tuổi)</small></label>
                                        <div class="input-box">
                                            <input type="date" name="dob" id="dobInput" class="form-control-enterprise"
                                                value="${fn:escapeXml(dob)}" required max="2026-12-31" onchange="calculateCustomerAge()" oninput="calculateCustomerAge()">
                                            <i class="bi bi-calendar-event-fill icon-front"></i>
                                        </div>
                                    </div>

                                    <div class="col-md-5">
                                        <label class="field-label">Số tuổi xác nhận <span class="req">*</span></label>
                                        <div id="ageBadgeContainer" class="p-2 px-3 rounded-3 d-flex align-items-center justify-content-between border">
                                            <div class="d-flex align-items-center">
                                                <i class="bi bi-person-badge-fill me-2 fs-5" id="ageIconFront"></i>
                                                <span id="calculatedAgeNumber" class="fw-bold fs-6 font-mono">-- tuổi</span>
                                            </div>
                                            <span id="calculatedAgeText" class="badge px-2 py-1 fw-semibold">
                                                <i class="bi bi-calculator me-1"></i>Chờ tính
                                            </span>
                                        </div>
                                        <input type="hidden" name="tuoi" id="tuoiHidden" value="">
                                    </div>
                                </div>

                                <!-- 3. MẬT KHẨU & ĐO ĐỘ MẠNH YẾU + XÁC NHẬN CÓ THÔNG BÁO KHỚP & BẢO MẬT -->
                                <div class="row g-3">
                                    <!-- Mật khẩu chính -->
                                    <div class="col-md-6">
                                        <label class="field-label">Mật khẩu bảo mật <span class="req">*</span></label>
                                        <div class="input-box">
                                            <input type="password" id="password" name="password"
                                                class="form-control-enterprise" placeholder="Tối thiểu 8 ký tự" required
                                                minlength="8">
                                            <i class="bi bi-lock-fill icon-front"></i>
                                            <i class="bi bi-eye-slash-fill eye-toggle-btn" id="togglePw"></i>
                                        </div>
                                        <!-- Thanh đo độ mạnh mật khẩu -->
                                        <div class="password-strength-container">
                                            <div class="strength-bar-track">
                                                <div class="strength-segment" id="seg1"></div>
                                                <div class="strength-segment" id="seg2"></div>
                                                <div class="strength-segment" id="seg3"></div>
                                                <div class="strength-segment" id="seg4"></div>
                                            </div>
                                            <div class="strength-info-text">
                                                <span id="strengthText">Độ mạnh mật khẩu</span>
                                                <span id="strengthPercent">0%</span>
                                            </div>
                                            <div class="strength-rules">
                                                <span class="rule-badge" id="ruleLength"><i class="bi bi-circle"></i> ≥
                                                    8 ký tự</span>
                                                <span class="rule-badge" id="ruleUpper"><i class="bi bi-circle"></i> Chữ
                                                    hoa</span>
                                                <span class="rule-badge" id="ruleNumber"><i class="bi bi-circle"></i>
                                                    Số</span>
                                                <span class="rule-badge" id="ruleSpecial"><i class="bi bi-circle"></i>
                                                    Ký tự đặc biệt</span>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Xác nhận mật khẩu (có thông báo khớp realtime & bảo mật) -->
                                    <div class="col-md-6">
                                        <label class="field-label">Xác nhận mật khẩu <span class="req">*</span></label>
                                        <div class="input-box">
                                            <input type="password" id="confirmPassword" name="confirmPassword"
                                                class="form-control-enterprise" placeholder="Nhập lại mật khẩu" required
                                                minlength="8">
                                            <i class="bi bi-shield-lock-fill icon-front"></i>
                                            <i class="bi bi-eye-slash-fill eye-toggle-btn" id="toggleConfirmPw"></i>
                                        </div>
                                        <!-- Thông báo trạng thái khớp realtime -->
                                        <div id="confirmPasswordFeedback" class="password-match-feedback"
                                            style="display: none;">
                                            <i class="bi"></i> <span></span>
                                        </div>
                                    </div>
                                </div>

                                <!-- 4. ĐỊA CHỈ LIÊN HOÀN 3 CẤP (TỈNH/THÀNH PHỐ -> QUẬN/HUYỆN -> PHƯỜNG/XÃ) -->
                                <div class="row g-3 mb-1">
                                    <div class="col-md-4">
                                        <label class="field-label">Tỉnh / Thành phố <span class="req">*</span></label>
                                        <div class="input-box">
                                            <select name="province" id="provinceSelect" class="form-select-enterprise"
                                                required>
                                                <option value="" disabled selected>-- Chọn Tỉnh / Thành phố (34 mới nhất) --</option>
                                            </select>
                                            <i class="bi bi-map-fill icon-front"></i>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <label class="field-label">Quận / Huyện <span class="req">*</span></label>
                                        <div class="input-box">
                                            <select name="district" id="districtSelect" class="form-select-enterprise" required
                                                disabled>
                                                <option value="" disabled selected>-- Chọn Quận / Huyện --</option>
                                            </select>
                                            <i class="bi bi-geo-fill icon-front"></i>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <label class="field-label">Phường / Xã / Đặc khu <span class="req">*</span></label>
                                        <div class="input-box">
                                            <select name="ward" id="wardSelect" class="form-select-enterprise" required
                                                disabled>
                                                <option value="" disabled selected>-- Chọn Phường / Xã / Đặc khu --</option>
                                            </select>
                                            <i class="bi bi-signpost-2-fill icon-front"></i>
                                        </div>
                                    </div>
                                    <input type="hidden" name="fullAddress" id="fullAddress" value="">
                                </div>

                                <!-- 5. SỐ NHÀ, TÊN ĐƯỜNG -->
                                <div class="mb-3">
                                    <label class="field-label">Số nhà, tên đường, ngõ, xóm <span
                                            class="req">*</span></label>
                                    <div class="input-box">
                                        <input type="text" name="street" id="streetInput"
                                            class="form-control-enterprise" value="${fn:escapeXml(street)}"
                                            placeholder="Vui lòng nhập tên đường" required>
                                        <i class="bi bi-house-door-fill icon-front"></i>
                                    </div>
                                </div>

                                <!-- 6. LIVE ADDRESS PREVIEW -->
                                <div class="address-preview-card" id="addressPreviewCard">
                                    <div class="preview-icon-badge">
                                        <i class="bi bi-geo-alt-fill"></i>
                                    </div>
                                    <div class="flex-grow-1">
                                        <div class="preview-content-title">Địa chỉ chuẩn hóa hệ thống:</div>
                                        <div class="preview-content-text" id="addressPreviewText">
                                            Vui lòng lựa chọn đầy đủ thông tin địa chỉ ở trên.
                                        </div>
                                    </div>
                                </div>

                                <!-- SUBMIT BUTTON -->
                                <button type="submit" class="btn-register-submit heading-font" id="submitBtn">
                                    <span>HOÀN TẤT ĐĂNG KÝ TÀI KHOẢN NGAY</span>
                                    <i class="bi bi-arrow-right-circle-fill fs-5"></i>
                                </button>

                                <div class="form-footer-nav">
                                    Đã có tài khoản thành viên?
                                    <a href="${pageContext.request.contextPath}/login">Đăng nhập ngay tại đây</a>
                                </div>
                            </form>
                        </div>

                    </div>
                </main>

                <jsp:include page="/views/layout/footer_v2.jsp" />

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                <script src="${pageContext.request.contextPath}/assets/js/vietnam-address.js"></script>
                <script>
                    (function() {
                        function initRegAddress() {
                            if (window.VietnamAddress) {
                                VietnamAddress.init({
                                    provinceSelect: 'provinceSelect',
                                    districtSelect: 'districtSelect',
                                    wardSelect: 'wardSelect',
                                    detailInput: 'streetInput',
                                    previewElement: 'addressPreviewText',
                                    fullAddressInput: 'fullAddress'
                                });
                                // Nạp lại giá trị nếu trước đó có lỗi submit
                                const savedProvince = '${fn:escapeXml(province)}';
                                const savedDistrict = '${fn:escapeXml(district)}';
                                const savedWard = '${fn:escapeXml(ward)}';
                                if (savedProvince) {
                                    const pEl = document.getElementById('provinceSelect');
                                    if (pEl) {
                                        pEl.value = savedProvince;
                                        pEl.dispatchEvent(new Event('change'));
                                        if (savedDistrict) {
                                            const dEl = document.getElementById('districtSelect');
                                            if (dEl) {
                                                dEl.value = savedDistrict;
                                                dEl.dispatchEvent(new Event('change'));
                                                if (savedWard) {
                                                    const wEl = document.getElementById('wardSelect');
                                                    if (wEl) {
                                                        wEl.value = savedWard;
                                                        wEl.dispatchEvent(new Event('change'));
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        if (document.readyState === 'loading') {
                            document.addEventListener('DOMContentLoaded', initRegAddress);
                        } else {
                            initRegAddress();
                        }
                    })();

                    // Toggle ẩn/hiện mật khẩu
                    function setupToggle(toggleId, inputId) {
                        const toggle = document.getElementById(toggleId);
                        const input = document.getElementById(inputId);
                        if (toggle && input) {
                            toggle.addEventListener('click', function () {
                                const isPw = input.getAttribute('type') === 'password';
                                input.setAttribute('type', isPw ? 'text' : 'password');
                                this.classList.toggle('bi-eye-slash-fill');
                                this.classList.toggle('bi-eye-fill');
                            });
                        }
                    }
                    setupToggle('togglePw', 'password');
                    setupToggle('toggleConfirmPw', 'confirmPassword');

                    // Logic đo độ mạnh yếu mật khẩu realtime
                    const passwordInput = document.getElementById('password');
                    const confirmPasswordInput = document.getElementById('confirmPassword');
                    const confirmPasswordFeedback = document.getElementById('confirmPasswordFeedback');

                    const seg1 = document.getElementById('seg1');
                    const seg2 = document.getElementById('seg2');
                    const seg3 = document.getElementById('seg3');
                    const seg4 = document.getElementById('seg4');
                    const strengthText = document.getElementById('strengthText');
                    const strengthPercent = document.getElementById('strengthPercent');

                    const ruleLength = document.getElementById('ruleLength');
                    const ruleUpper = document.getElementById('ruleUpper');
                    const ruleNumber = document.getElementById('ruleNumber');
                    const ruleSpecial = document.getElementById('ruleSpecial');

                    passwordInput.addEventListener('input', function () {
                        const val = this.value;
                        let score = 0;

                        const hasLength = val.length >= 8;
                        const hasUpper = /[A-Z]/.test(val);
                        const hasNumber = /[0-9]/.test(val);
                        const hasSpecial = /[^A-Za-z0-9]/.test(val);

                        updateRuleBadge(ruleLength, hasLength);
                        updateRuleBadge(ruleUpper, hasUpper);
                        updateRuleBadge(ruleNumber, hasNumber);
                        updateRuleBadge(ruleSpecial, hasSpecial);

                        if (hasLength) score++;
                        if (hasUpper) score++;
                        if (hasNumber) score++;
                        if (hasSpecial) score++;

                        [seg1, seg2, seg3, seg4].forEach(seg => {
                            seg.style.background = '#e2e8f0';
                        });

                        let color = '#ef4444';
                        let text = 'Rất yếu';
                        let percent = '0%';

                        if (val.length === 0) {
                            text = 'Độ mạnh mật khẩu';
                            percent = '0%';
                        } else if (score === 1) {
                            color = '#ef4444';
                            text = 'Yếu';
                            percent = '25%';
                            seg1.style.background = color;
                        } else if (score === 2) {
                            color = '#f59e0b';
                            text = 'Trung bình';
                            percent = '50%';
                            seg1.style.background = color;
                            seg2.style.background = color;
                        } else if (score === 3) {
                            color = '#0ea5e9';
                            text = 'Mạnh';
                            percent = '75%';
                            seg1.style.background = color;
                            seg2.style.background = color;
                            seg3.style.background = color;
                        } else if (score >= 4) {
                            color = '#10b981';
                            text = 'Rất mạnh';
                            percent = '100%';
                            seg1.style.background = color;
                            seg2.style.background = color;
                            seg3.style.background = color;
                            seg4.style.background = color;
                        }

                        strengthText.textContent = text;
                        strengthText.style.color = color;
                        strengthPercent.textContent = percent;

                        // Revalidate Confirm Password ngay khi mật khẩu thay đổi
                        if (confirmPasswordInput.value.length > 0) {
                            checkPasswordMatch();
                        }
                    });

                    // Kiểm tra khớp mật khẩu realtime trực quan
                    confirmPasswordInput.addEventListener('input', checkPasswordMatch);

                    function checkPasswordMatch() {
                        const pw = passwordInput.value;
                        const cpw = confirmPasswordInput.value;

                        if (cpw.length === 0) {
                            confirmPasswordFeedback.style.display = 'none';
                            confirmPasswordInput.classList.remove('is-match', 'is-mismatch');
                            return;
                        }

                        confirmPasswordFeedback.style.display = 'flex';
                        const iconEl = confirmPasswordFeedback.querySelector('i');
                        const textEl = confirmPasswordFeedback.querySelector('span');

                        if (pw === cpw) {
                            confirmPasswordInput.classList.remove('is-mismatch');
                            confirmPasswordInput.classList.add('is-match');
                            confirmPasswordFeedback.className = 'password-match-feedback match';
                            if (iconEl) iconEl.className = 'bi bi-check-circle-fill';
                            if (textEl) textEl.textContent = 'Mật khẩu xác nhận hoàn toàn khớp.';
                        } else {
                            confirmPasswordInput.classList.remove('is-match');
                            confirmPasswordInput.classList.add('is-mismatch');
                            confirmPasswordFeedback.className = 'password-match-feedback mismatch';
                            if (iconEl) iconEl.className = 'bi bi-x-circle-fill';
                            if (textEl) textEl.textContent = 'Mật khẩu xác nhận không khớp.';
                        }
                    }

                    function updateRuleBadge(element, condition) {
                        const icon = element.querySelector('i');
                        if (condition) {
                            element.classList.add('passed');
                            icon.className = 'bi bi-check-circle-fill';
                        } else {
                            element.classList.remove('passed');
                            icon.className = 'bi bi-circle';
                        }
                    }

                    function calculateCustomerAge() {
                        const dobInput = document.getElementById('dobInput');
                        const badge = document.getElementById('ageBadgeContainer');
                        const ageNum = document.getElementById('calculatedAgeNumber');
                        const text = document.getElementById('calculatedAgeText');
                        const ageIcon = document.getElementById('ageIconFront');
                        const tuoiHidden = document.getElementById('tuoiHidden');

                        if (!dobInput || !dobInput.value) {
                            if (badge) {
                                badge.style.background = '#f8fafc';
                                badge.style.borderColor = '#cbd5e1';
                            }
                            if (ageNum) {
                                ageNum.innerText = '-- tuổi';
                                ageNum.style.color = '#64748b';
                            }
                            if (ageIcon) {
                                ageIcon.className = 'bi bi-person-badge-fill me-2 fs-5';
                                ageIcon.style.color = '#64748b';
                            }
                            if (text) {
                                text.className = 'badge bg-secondary-subtle text-secondary border px-2 py-1 fw-semibold';
                                text.innerHTML = '<i class="bi bi-calculator me-1"></i>Chờ tính';
                            }
                            if (tuoiHidden) tuoiHidden.value = '';
                            return null;
                        }

                        const birthDate = new Date(dobInput.value);
                        const birthYear = birthDate.getFullYear();
                        const currentYear = new Date().getFullYear();
                        const age = currentYear - birthYear;

                        if (isNaN(age) || birthYear <= 1900) {
                            if (badge) {
                                badge.style.background = '#fef2f2';
                                badge.style.borderColor = '#fca5a5';
                            }
                            if (ageNum) {
                                ageNum.innerText = 'Lỗi ngày sinh';
                                ageNum.style.color = '#dc2626';
                            }
                            if (ageIcon) {
                                ageIcon.className = 'bi bi-x-circle-fill me-2 fs-5 text-danger';
                                ageIcon.style.color = '#dc2626';
                            }
                            if (text) {
                                text.className = 'badge bg-danger-subtle text-danger border border-danger-subtle px-2 py-1 fw-bold';
                                text.innerHTML = '<i class="bi bi-x-circle-fill me-1"></i>Không hợp lệ';
                            }
                            if (tuoiHidden) tuoiHidden.value = '';
                            return null;
                        }

                        if (tuoiHidden) tuoiHidden.value = age;

                        if (age >= 18) {
                            if (badge) {
                                badge.style.background = '#ecfdf5';
                                badge.style.borderColor = '#6ee7b7';
                            }
                            if (ageNum) {
                                ageNum.innerText = age + ' tuổi';
                                ageNum.style.color = '#059669';
                            }
                            if (ageIcon) {
                                ageIcon.className = 'bi bi-patch-check-fill me-2 fs-5 text-success';
                                ageIcon.style.color = '#059669';
                            }
                            if (text) {
                                text.className = 'badge bg-success text-white border border-success px-2 py-1 fw-bold';
                                text.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i>Đủ 18+ hợp lệ';
                            }
                            return age;
                        } else {
                            if (badge) {
                                badge.style.background = '#fef2f2';
                                badge.style.borderColor = '#fca5a5';
                            }
                            if (ageNum) {
                                ageNum.innerText = (age >= 0 ? age : 0) + ' tuổi';
                                ageNum.style.color = '#dc2626';
                            }
                            if (ageIcon) {
                                ageIcon.className = 'bi bi-exclamation-triangle-fill me-2 fs-5 text-danger';
                                ageIcon.style.color = '#dc2626';
                            }
                            if (text) {
                                text.className = 'badge bg-danger text-white border border-danger px-2 py-1 fw-bold';
                                text.innerHTML = '<i class="bi bi-exclamation-triangle-fill me-1"></i>Chưa đủ 18 tuổi';
                            }
                            return age;
                        }
                    }

                    // =========================================================================
                    // TỰ ĐỘNG ĐỒNG BỘ & LIÊN KẾT MÃ SỐ THUẾ (MST) THEO SỐ CCCD REAL-TIME (ĐỀ ÁN 06)
                    // =========================================================================
                    const cccdInput = document.getElementById('cccdInput') || document.querySelector('input[name="cccd"]');
                    const mstInput = document.getElementById('mstInput') || document.querySelector('input[name="MST"]') || document.querySelector('input[name="maSoThue"]');
                    const mstLinkedBadge = document.getElementById('mstLinkedBadge');
                    const mstNoteText = document.getElementById('mstNoteText');
                    const btnSyncMstWithCccd = document.getElementById('btnSyncMstWithCccd');

                    let isMstManuallyOverridden = false;

                    function syncCccdToMst() {
                        if (!cccdInput || !mstInput) return;
                        const cccdVal = cccdInput.value.trim();

                        if (!isMstManuallyOverridden || mstInput.value.trim() === '' || mstInput.value.trim() === cccdVal) {
                            mstInput.value = cccdVal;
                            if (cccdVal.length > 0) {
                                if (mstLinkedBadge) {
                                    mstLinkedBadge.style.display = 'inline-flex';
                                    mstLinkedBadge.innerHTML = '<i class="bi bi-link-45deg me-1"></i>Đồng bộ tự động theo CCCD (' + cccdVal + ')';
                                }
                                if (btnSyncMstWithCccd) btnSyncMstWithCccd.style.display = 'none';
                                if (mstNoteText) {
                                    mstNoteText.innerHTML = '<i class="bi bi-check-circle-fill text-success me-1"></i><span class="text-success fw-medium">Mã số thuế cá nhân đã tự động gắn liên kết theo số CCCD (' + cccdVal + ') theo Luật Quản lý thuế &amp; Đề án 06.</span>';
                                }
                            } else {
                                if (mstLinkedBadge) mstLinkedBadge.style.display = 'none';
                                if (btnSyncMstWithCccd) btnSyncMstWithCccd.style.display = 'none';
                                if (mstNoteText) {
                                    mstNoteText.innerHTML = '<i class="bi bi-info-circle me-1"></i>Khi nhập số CCCD, Mã số thuế cá nhân sẽ tự động gắn liên kết theo số CCCD (theo Luật Quản lý thuế số 38/2019/QH14 &amp; Đề án 06).';
                                }
                            }
                        } else {
                            if (cccdVal.length > 0 && mstInput.value.trim() !== cccdVal) {
                                if (mstLinkedBadge) mstLinkedBadge.style.display = 'none';
                                if (btnSyncMstWithCccd) btnSyncMstWithCccd.style.display = 'inline-flex';
                                if (mstNoteText) {
                                    mstNoteText.innerHTML = '<i class="bi bi-pencil-square text-info me-1"></i>Đang sử dụng Mã số thuế riêng/doanh nghiệp (' + mstInput.value.trim() + '). Bấm <strong class="text-info">"Đồng bộ theo CCCD"</strong> nếu muốn liên kết lại.';
                                }
                            }
                        }
                    }

                    if (cccdInput) {
                        cccdInput.addEventListener('input', function () {
                            this.value = this.value.replace(/[^0-9]/g, '');
                            syncCccdToMst();
                        });
                        cccdInput.addEventListener('change', syncCccdToMst);
                        cccdInput.addEventListener('paste', function () {
                            setTimeout(syncCccdToMst, 50);
                        });
                    }

                    if (mstInput) {
                        mstInput.addEventListener('input', function () {
                            const cccdVal = cccdInput ? cccdInput.value.trim() : '';
                            if (this.value.trim() !== cccdVal && this.value.trim().length > 0) {
                                isMstManuallyOverridden = true;
                                if (mstLinkedBadge) mstLinkedBadge.style.display = 'none';
                                if (btnSyncMstWithCccd && cccdVal.length > 0) btnSyncMstWithCccd.style.display = 'inline-flex';
                                if (mstNoteText && cccdVal.length > 0) {
                                    mstNoteText.innerHTML = '<i class="bi bi-pencil-square text-info me-1"></i>Đang sử dụng Mã số thuế riêng/doanh nghiệp (' + this.value.trim() + '). Bấm <strong class="text-info">"Đồng bộ theo CCCD"</strong> nếu muốn liên kết lại.';
                                }
                            } else if (this.value.trim() === cccdVal && cccdVal.length > 0) {
                                isMstManuallyOverridden = false;
                                syncCccdToMst();
                            }
                        });
                    }

                    if (btnSyncMstWithCccd) {
                        btnSyncMstWithCccd.addEventListener('click', function (e) {
                            e.preventDefault();
                            isMstManuallyOverridden = false;
                            if (cccdInput && mstInput) {
                                mstInput.value = cccdInput.value.trim();
                            }
                            syncCccdToMst();
                        });
                    }

                    // Tự động tính tuổi khi tải trang nếu đã có giá trị dob từ trước
                    window.addEventListener('DOMContentLoaded', () => {
                        calculateCustomerAge();
                        // Tự động đồng bộ liên kết CCCD & MST khi tải trang (Đề án 06)
                        if (cccdInput && cccdInput.value.trim().length > 0) {
                            if (!mstInput || !mstInput.value || mstInput.value.trim() === '' || mstInput.value.trim() === cccdInput.value.trim()) {
                                isMstManuallyOverridden = false;
                            } else {
                                isMstManuallyOverridden = true;
                            }
                            syncCccdToMst();
                        }
                    });

                    function validateRegisterAge(e) {
                        const age = calculateCustomerAge();
                        const dobInput = document.getElementById('dobInput');
                        if (age === null || !dobInput.value) {
                            if (e) e.preventDefault();
                            dobInput.classList.add('shake');
                            setTimeout(() => dobInput.classList.remove('shake'), 400);
                            dobInput.focus();
                            alert("Vui lòng nhập ngày, tháng, năm sinh của bạn!");
                            return false;
                        }

                        if (age < 18) {
                            if (e) e.preventDefault();
                            dobInput.classList.add('shake');
                            setTimeout(() => dobInput.classList.remove('shake'), 400);
                            dobInput.focus();
                            alert("Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên mới được phép truy cập và đăng ký tài khoản (Hiện tại: " + age + " tuổi).");
                            return false;
                        }
                        return true;
                    }

                    // Form validation & rung lắc khi lỗi khớp mật khẩu khi submit
                    registerForm.addEventListener('submit', function (e) {
                        if (!validateRegisterAge(e)) {
                            return;
                        }

                        const pw = passwordInput.value;
                        const cpw = confirmPasswordInput.value;

                        if (!cpw || cpw.trim().length === 0) {
                            e.preventDefault();
                            confirmPasswordInput.classList.add('shake', 'is-mismatch');
                            confirmPasswordFeedback.style.display = 'flex';
                            confirmPasswordFeedback.className = 'password-match-feedback mismatch';
                            const iconEl = confirmPasswordFeedback.querySelector('i');
                            const textEl = confirmPasswordFeedback.querySelector('span');
                            if (iconEl) iconEl.className = 'bi bi-x-circle-fill';
                            if (textEl) textEl.textContent = 'Vui lòng xác nhận mật khẩu.';

                            setTimeout(() => confirmPasswordInput.classList.remove('shake'), 400);
                            confirmPasswordInput.focus();
                            return;
                        }

                        if (pw !== cpw) {
                            e.preventDefault();
                            confirmPasswordInput.classList.add('shake', 'is-mismatch');
                            confirmPasswordFeedback.style.display = 'flex';
                            confirmPasswordFeedback.className = 'password-match-feedback mismatch';
                            const iconEl = confirmPasswordFeedback.querySelector('i');
                            const textEl = confirmPasswordFeedback.querySelector('span');
                            if (iconEl) iconEl.className = 'bi bi-x-circle-fill';
                            if (textEl) textEl.textContent = 'Mật khẩu xác nhận không khớp.';

                            setTimeout(() => confirmPasswordInput.classList.remove('shake'), 400);
                            confirmPasswordInput.focus();
                            return;
                        }
                    });
                </script>
                <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>

            </html>