<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link
                href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Roboto:wght@300;400;500;700;900&display=swap&subset=vietnamese,latin-ext"
                rel="stylesheet">
            <link rel="stylesheet"
                href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20261003_vivid_cards_vip9&nocache=20261013_smooth_motion">
            <link rel="stylesheet"
                href="${pageContext.request.contextPath}/assets/css/modern-experience.css?v=20261013_smooth_motion">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
            <link rel="stylesheet"
                href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css?v=20261016_switcher_v2">
            <link rel="stylesheet"
                href="${pageContext.request.contextPath}/assets/css/responsive.css?v=20261023_countdown_y16">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
            <style id="hotline-pro-bulletproof">
                /* ── BULLETPROOF HOTLINE CAPSULE (PREVENTS WHITE-ON-WHITE OVERLAY) ── */
                .header-hotline-capsule {
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 12px !important;
                    padding: 6px 18px 6px 8px !important;
                    background: linear-gradient(135deg, #fff7ed 0%, #ffedd5 100%) !important;
                    border: 1.5px solid #fed7aa !important;
                    border-radius: 9999px !important;
                    text-decoration: none !important;
                    box-shadow: 0 4px 14px rgba(234, 88, 12, 0.12), inset 0 1px 0 rgba(255, 255, 255, 0.8) !important;
                    transition: all 0.28s cubic-bezier(0.16, 1, 0.3, 1) !important;
                    cursor: pointer !important;
                    position: relative !important;
                    z-index: 10 !important;
                }

                .header-hotline-capsule:hover {
                    background: linear-gradient(135deg, #ffedd5 0%, #fed7aa 100%) !important;
                    border-color: #ea580c !important;
                    transform: translateY(-2px) scale(1.02) !important;
                    box-shadow: 0 8px 24px rgba(234, 88, 12, 0.25) !important;
                }

                .header-hotline-icon {
                    width: 38px !important;
                    height: 38px !important;
                    min-width: 38px !important;
                    border-radius: 50% !important;
                    background: linear-gradient(135deg, #f97316 0%, #ea580c 100%) !important;
                    color: #ffffff !important;
                    display: flex !important;
                    align-items: center !important;
                    justify-content: center !important;
                    font-size: 1.1rem !important;
                    box-shadow: 0 4px 12px rgba(234, 88, 12, 0.45) !important;
                    animation: subtlePhoneRing 3.5s infinite ease-in-out !important;
                }

                @keyframes subtlePhoneRing {

                    0%,
                    100% {
                        transform: scale(1) rotate(0deg);
                    }

                    8%,
                    24% {
                        transform: scale(1.08) rotate(-12deg);
                    }

                    16%,
                    32% {
                        transform: scale(1.08) rotate(12deg);
                    }

                    40% {
                        transform: scale(1) rotate(0deg);
                    }
                }

                .header-hotline-content {
                    display: flex !important;
                    flex-direction: column !important;
                    text-align: left !important;
                    line-height: 1.15 !important;
                }

                .header-hotline-title {
                    font-size: 0.7rem !important;
                    color: #475569 !important;
                    font-weight: 800 !important;
                    text-transform: uppercase !important;
                    letter-spacing: 0.6px !important;
                    line-height: 1.2 !important;
                    margin-bottom: 2px !important;
                    display: block !important;
                }

                .header-hotline-number {
                    font-size: 1.15rem !important;
                    color: #ea580c !important;
                    font-weight: 900 !important;
                    letter-spacing: -0.3px !important;
                    line-height: 1.15 !important;
                    display: block !important;
                    text-decoration: none !important;
                    font-family: 'Roboto', 'Montserrat', sans-serif !important;
                }

                /* Dark Theme / Cyber V2 Overrides */
                [data-theme="dark"] .header-hotline-capsule,
                .cyber-body .header-hotline-capsule {
                    background: linear-gradient(135deg, rgba(30, 41, 59, 0.95) 0%, rgba(15, 23, 42, 0.98) 100%) !important;
                    border-color: rgba(249, 115, 22, 0.55) !important;
                    box-shadow: 0 4px 18px rgba(0, 0, 0, 0.45), 0 0 14px rgba(234, 88, 12, 0.25) !important;
                }

                [data-theme="dark"] .header-hotline-title,
                .cyber-body .header-hotline-title {
                    color: #cbd5e1 !important;
                }

                [data-theme="dark"] .header-hotline-number,
                .cyber-body .header-hotline-number {
                    color: #fb923c !important;
                    text-shadow: 0 0 12px rgba(251, 146, 60, 0.6) !important;
                }
            </style>
            <style id="smash-global-typography">
                :root {
                    --bs-body-font-family: 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                    --font-sans: 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                    --font-heading: 'Montserrat', sans-serif;
                }

                body,
                button,
                input,
                select,
                textarea,
                .form-control,
                .form-select,
                .btn,
                .nav-link,
                .dropdown-item,
                .card,
                .modal,
                table,
                p,
                span,
                a {
                    font-family: 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                }

                h1,
                h2,
                h3,
                h4,
                h5,
                h6,
                .h1,
                .h2,
                .h3,
                .h4,
                .h5,
                .h6,
                .brand-logo-text,
                .section-title,
                .heading-font {
                    font-family: 'Montserrat', sans-serif !important;
                }

                .bi,
                [class^="bi-"],
                [class*=" bi-"],
                .fa,
                .fas,
                .far,
                .fab,
                .material-icons {
                    font-family: "bootstrap-icons" !important;
                }

                /* ── MASTER 100% FULLSCREEN FLUID ENGINE (ALL PAGES 100% WIDTH ON ZOOM OUT) ── */
                html,
                body,
                #root,
                .app-root,
                .main-layout,
                .page-wrapper,
                .main-wrapper,
                .site-wrapper,
                main,
                section,
                header,
                footer,
                .premium-header,
                .topbar,
                .middle-header,
                .nav-main,
                .bs-footer,
                .footer-trust-bar,
                .footer-body,
                .footer-meta-bar,
                .footer-bottom,
                .container,
                .container-fluid,
                .container-sm,
                .container-md,
                .container-lg,
                .container-xl,
                .container-xxl,
                .container-fluid-px,
                [class*="container"]:not(.modal-dialog):not(.modal-content):not(.dropdown-menu):not(.tooltip):not(.popover) {
                    width: 100% !important;
                    max-width: 100% !important;
                    min-width: 100% !important;
                    box-sizing: border-box !important;
                }

                html,
                body {
                    margin: 0 !important;
                    padding: 0 !important;
                    overflow-x: hidden !important;
                }

                .container,
                .container-fluid,
                .container-fluid-px,
                [class*="container"]:not(.modal-dialog):not(.modal-content):not(.dropdown-menu):not(.tooltip):not(.popover) {
                    padding-left: clamp(1rem, 2.5vw, 3rem) !important;
                    padding-right: clamp(1rem, 2.5vw, 3rem) !important;
                    margin-left: 0 !important;
                    margin-right: 0 !important;
                }

                @media (min-width: 0px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 576px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 768px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 992px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 1200px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 1400px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 1600px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 1920px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 2560px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }

                @media (min-width: 3840px) {

                    .container,
                    .container-sm,
                    .container-md,
                    .container-lg,
                    .container-xl,
                    .container-xxl,
                    [class*="container"] {
                        width: 100% !important;
                        max-width: 100% !important;
                        min-width: 100% !important;
                    }
                }
            </style>

            <script>
                /* ── Bulletproof Theme Boot (runs before first paint) ── */
                (function () {
                    var isV2 = document.documentElement.getAttribute('data-version') === 'v2' ||
                        document.documentElement.getAttribute('data-theme') === 'dark' ||
                        (document.body && (document.body.classList.contains('cyber-body') || document.body.classList.contains('cyber-admin-body')));
                    var saved = localStorage.getItem('smash_theme');
                    var sysDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
                    var theme = isV2 ? 'dark' : (saved || (sysDark ? 'dark' : 'light'));
                    document.documentElement.setAttribute('data-theme', theme);
                    if (document.body) {
                        document.body.setAttribute('data-theme', theme);
                    }
                })();

                /* ── Global toggle function called by onclick="toggleThemeMode()" ── */
                function toggleThemeMode() {
                    var isV2 = document.documentElement.getAttribute('data-version') === 'v2' ||
                        (document.body && (document.body.classList.contains('cyber-body') || document.body.classList.contains('cyber-admin-body')));
                    if (isV2) {
                        document.documentElement.setAttribute('data-theme', 'dark');
                        if (document.body) document.body.setAttribute('data-theme', 'dark');
                        return;
                    }
                    var cur = document.documentElement.getAttribute('data-theme') || 'light';
                    var next = cur === 'dark' ? 'light' : 'dark';
                    document.documentElement.setAttribute('data-theme', next);
                    if (document.body) {
                        document.body.setAttribute('data-theme', next);
                    }
                    localStorage.setItem('smash_theme', next);
                    _refreshThemeBtn(next);
                    var btns = document.querySelectorAll('#themeToggleBtn, .theme-toggle-btn');
                    btns.forEach(function (b) {
                        b.style.transition = 'transform 0.35s cubic-bezier(0.16,1,0.3,1)';
                        b.style.transform = 'scale(0.8) rotate(180deg)';
                        setTimeout(function () { b.style.transform = ''; }, 350);
                    });
                    window.dispatchEvent(new CustomEvent('themeChanged', { detail: { theme: next } }));
                }

                function _refreshThemeBtn(theme) {
                    var isV2 = document.documentElement.getAttribute('data-version') === 'v2' ||
                        (document.body && (document.body.classList.contains('cyber-body') || document.body.classList.contains('cyber-admin-body')));
                    if (isV2) theme = 'dark';
                    var desktopBtn = document.getElementById('themeToggleBtn');
                    if (desktopBtn) {
                        if (theme === 'dark') {
                            desktopBtn.innerHTML = '<i class="bi bi-moon-stars-fill text-warning"></i> <span class="d-none d-xl-inline">Tối V2</span>';
                            desktopBtn.setAttribute('title', 'Giao diện Cyber Dark V2 Tối Thượng');
                        } else {
                            desktopBtn.innerHTML = '<i class="bi bi-sun-fill text-warning"></i> <span class="d-none d-xl-inline">Sáng</span>';
                            desktopBtn.setAttribute('title', 'Chuyển sang giao diện Sáng');
                        }
                    }
                    var mobileBtns = document.querySelectorAll('.theme-toggle-btn');
                    mobileBtns.forEach(function (btn) {
                        if (theme === 'dark') {
                            btn.innerHTML = '<i class="bi bi-moon-stars-fill"></i> Tối V2';
                            btn.setAttribute('title', 'Cyber Dark V2');
                        } else {
                            btn.innerHTML = '<i class="bi bi-sun-fill"></i> Sáng';
                            btn.setAttribute('title', 'Chuyển sang giao diện Sáng');
                        }
                    });
                }

                /* also used by animations.js compatibility */
                function updateThemeUI(theme) { _refreshThemeBtn(theme); }
                window.toggleThemeMode = toggleThemeMode;
                window.updateThemeUI = updateThemeUI;

                document.addEventListener('DOMContentLoaded', function () {
                    var isV2 = document.documentElement.getAttribute('data-version') === 'v2' ||
                        (document.body && (document.body.classList.contains('cyber-body') || document.body.classList.contains('cyber-admin-body')));
                    var currentTheme = isV2 ? 'dark' : (document.documentElement.getAttribute('data-theme') || 'light');
                    document.documentElement.setAttribute('data-theme', currentTheme);
                    if (document.body) {
                        document.body.setAttribute('data-theme', currentTheme);
                    }
                    _refreshThemeBtn(currentTheme);
                });
            </script>

            <style>
                /* ============================================================
       PREMIUM HEADER & NAVIGATION (REDESIGNED)
       ============================================================ */
                :root {
                    --bs-primary: #059669;
                    --bs-primary-dark: #047857;
                    --bs-surface: #ffffff;
                    --bs-text: #0f172a;
                    --bs-gray-100: #f1f5f9;
                    --bs-gray-200: #e2e8f0;
                    --bs-gray-300: #cbd5e1;
                    --bs-gray-500: #64748b;
                    --bs-gray-600: #475569;
                    --bs-gray-700: #334155;
                    --bs-gray-900: #0f172a;
                    --bs-danger: #ef4444;
                    --bs-border: #e2e8f0;
                }

                /* ============================================================
       TOP ANNOUNCEMENT BAR (THU GỌN ~34px, THANH LỊCH)
       ============================================================ */
                .top-announcement-bar {
                    background: linear-gradient(90deg, #047857 0%, #059669 50%, #10b981 100%) !important;
                    background-size: 200% auto;
                    color: #ffffff !important;
                    text-align: center;
                    padding: 0 !important;
                    font-size: 0.82rem !important;
                    font-weight: 600;
                    letter-spacing: 0.3px;
                    min-height: unset !important;
                    height: 34px !important;
                    max-height: 34px !important;
                    line-height: 34px !important;
                    animation: gradientShift 5s ease infinite;
                    display: flex !important;
                    align-items: center !important;
                    justify-content: center !important;
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
                    border: none !important;
                    border-radius: 0 !important;
                    overflow: hidden !important;
                    position: relative;
                    z-index: 1040;
                }

                .top-announcement-bar span {
                    color: #fde047 !important;
                    font-weight: 800;
                    margin-left: 6px;
                    text-transform: uppercase;
                }

                @keyframes gradientShift {
                    0% {
                        background-position: 0% 50%;
                    }

                    50% {
                        background-position: 100% 50%;
                    }

                    100% {
                        background-position: 0% 50%;
                    }
                }

                .premium-header {
                    position: relative;
                    z-index: 1040;
                    background: var(--bs-surface);
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
                    transition: background-color 0.3s ease, border-color 0.3s ease;
                }

                /* Topbar Apex Titanium Glass 2026 */
                .topbar {
                    background: linear-gradient(90deg, #0b1328 0%, #111e38 50%, #0b1328 100%) !important;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
                    color: #f1f5f9 !important;
                    font-size: 0.77rem !important;
                    padding: 5px 0 !important;
                    font-weight: 500 !important;
                    letter-spacing: 0.2px !important;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.25) !important;
                    backdrop-filter: blur(16px) !important;
                    -webkit-backdrop-filter: blur(16px) !important;
                }

                .topbar a {
                    color: #e2e8f0 !important;
                    text-decoration: none !important;
                    transition: all 0.2s ease !important;
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 5px !important;
                    white-space: nowrap !important;
                    padding: 3px 8px !important;
                    border-radius: 8px !important;
                }

                .topbar a:hover {
                    color: #34d399 !important;
                    background: rgba(255, 255, 255, 0.08) !important;
                }

                .topbar-divider {
                    margin: 0 5px !important;
                    color: rgba(255, 255, 255, 0.18) !important;
                    font-weight: 300 !important;
                }

                .topbar .badge-address {
                    background: rgba(255, 255, 255, 0.05) !important;
                    border: 1px solid rgba(255, 255, 255, 0.12) !important;
                    color: #f1f5f9 !important;
                    padding: 3px 12px !important;
                    border-radius: 9999px !important;
                    font-size: 0.75rem !important;
                    white-space: nowrap !important;
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 6px !important;
                    transition: all 0.25s ease !important;
                }

                .topbar .badge-address:hover {
                    border-color: rgba(239, 68, 68, 0.4) !important;
                    background: rgba(239, 68, 68, 0.1) !important;
                    color: #ffffff !important;
                }

                .topbar .badge-phone {
                    background: linear-gradient(135deg, rgba(16, 185, 129, 0.18) 0%, rgba(5, 150, 105, 0.28) 100%) !important;
                    border: 1px solid rgba(52, 211, 153, 0.4) !important;
                    color: #34d399 !important;
                    padding: 3px 12px !important;
                    border-radius: 9999px !important;
                    font-size: 0.75rem !important;
                    font-weight: 700 !important;
                    white-space: nowrap !important;
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 6px !important;
                    transition: all 0.25s ease !important;
                }

                .topbar .badge-phone:hover {
                    background: linear-gradient(135deg, rgba(16, 185, 129, 0.3) 0%, rgba(5, 150, 105, 0.4) 100%) !important;
                    border-color: #34d399 !important;
                    box-shadow: 0 0 12px rgba(16, 185, 129, 0.35) !important;
                    color: #ffffff !important;
                }

                .topbar .badge-email {
                    background: rgba(56, 189, 248, 0.08) !important;
                    border: 1px solid rgba(56, 189, 248, 0.25) !important;
                    color: #7dd3fc !important;
                    padding: 3px 12px !important;
                    border-radius: 9999px !important;
                    font-size: 0.75rem !important;
                    white-space: nowrap !important;
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 6px !important;
                    transition: all 0.25s ease !important;
                }

                .topbar .badge-email:hover {
                    background: rgba(56, 189, 248, 0.18) !important;
                    border-color: #38bdf8 !important;
                    box-shadow: 0 0 12px rgba(56, 189, 248, 0.3) !important;
                    color: #ffffff !important;
                }

                /* Middle Header */
                .middle-header {
                    padding: 1.5rem 0;
                    border-bottom: 1px solid var(--bs-border);
                    transition: background-color 0.3s ease, border-color 0.3s ease;
                }

                .brand-logo-text {
                    font-family: 'Inter', 'Roboto', 'Open Sans', sans-serif;
                    font-weight: 900;
                    font-size: 1.85rem;
                    background: linear-gradient(135deg, #10b981 0%, #059669 60%, #047857 100%);
                    -webkit-background-clip: text;
                    background-clip: text;
                    -webkit-text-fill-color: transparent;
                    letter-spacing: -0.5px;
                    line-height: 1;
                }

                .brand-tagline {
                    font-size: 0.7rem;
                    color: var(--bs-gray-500);
                    text-transform: uppercase;
                    letter-spacing: 2px;
                    font-weight: 600;
                    margin-top: 2px;
                }

                /* Search - Centered Pill Shape */
                .search-wrapper {
                    position: relative;
                    width: 100%;
                    max-width: 750px;
                    margin: 0 auto;
                }

                .search-input-group {
                    display: flex;
                    background: var(--bs-surface);
                    border-radius: 50px;
                    /* Pill shape */
                    border: 2px solid #bfdbfe;
                    transition: all 0.3s;
                    overflow: hidden;
                    box-shadow: 0 4px 12px rgba(37, 99, 235, 0.08);
                }

                .search-input-group:focus-within {
                    border-color: var(--bs-primary);
                    box-shadow: 0 4px 16px rgba(37, 99, 235, 0.15);
                    transform: translateY(-1px);
                }

                .search-category {
                    background: transparent;
                    border: none;
                    padding: 0 16px 0 24px;
                    color: var(--bs-gray-700);
                    font-weight: 600;
                    font-size: 0.95rem;
                    border-right: 1px solid var(--bs-gray-200);
                    outline: none;
                    cursor: pointer;
                }

                .search-input {
                    flex: 1;
                    border: none;
                    background: transparent;
                    padding: 14px 20px;
                    font-size: 1rem;
                    color: var(--bs-text);
                    outline: none;
                }

                .search-input::placeholder {
                    color: var(--bs-gray-500);
                    font-weight: 400;
                }

                .search-btn {
                    background: var(--bs-primary);
                    color: white;
                    border: none;
                    padding: 0 32px;
                    font-weight: 600;
                    font-size: 1.1rem;
                    cursor: pointer;
                    transition: all 0.3s;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .search-btn:hover {
                    background: var(--bs-primary-dark);
                }

                /* Action Icons (Placed in Middle Header) */
                .header-actions {
                    display: flex;
                    align-items: center;
                    gap: 0.45rem;
                    flex-shrink: 0 !important;
                    flex-wrap: nowrap;
                    margin-left: auto;
                }

                .action-item {
                    display: flex;
                    align-items: center;
                    gap: 6px;
                    color: #1e293b !important;
                    background: #060911;
                    border: 1.5px solid #e2e8f0;
                    text-decoration: none;
                    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
                    position: relative;
                    padding: 6px 12px;
                    border-radius: 10px;
                    white-space: nowrap;
                    flex-shrink: 0;
                    font-weight: 700;
                    font-size: 0.85rem;
                }

                .action-icon-btn {
                    width: 38px;
                    height: 38px;
                    padding: 0 !important;
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    border-radius: 10px;
                }

                .action-item .action-text,
                .action-item .action-icon,
                .action-item i {
                    color: #334155;
                    transition: color 0.2s ease;
                }

                .action-item:hover {
                    color: #059669 !important;
                    background: #ecfdf5 !important;
                    border-color: #a7f3d0 !important;
                    box-shadow: 0 4px 14px rgba(16, 185, 129, 0.18) !important;
                    transform: translateY(-2px) !important;
                }

                .action-item:hover .action-text,
                .action-item:hover .action-icon,
                .action-item:hover i {
                    color: #059669 !important;
                }

                .action-item:hover .avatar-circle {
                    background: #059669 !important;
                    color: #ffffff !important;
                    box-shadow: 0 2px 6px rgba(5, 150, 105, 0.3);
                }

                .action-icon {
                    font-size: 1.15rem;
                    position: relative;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .action-badge {
                    position: absolute;
                    top: -6px;
                    right: -8px;
                    background: #ef4444;
                    color: white;
                    font-size: 0.62rem;
                    font-weight: 800;
                    height: 18px;
                    min-width: 18px;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    padding: 0 4px;
                    border: 2px solid white;
                    box-shadow: 0 2px 5px rgba(239, 68, 68, 0.35);
                }

                .action-text {
                    font-size: 0.78rem;
                    font-weight: 700;
                    letter-spacing: 0.2px;
                    white-space: nowrap;
                }

                /* Prominent Luxury Emerald Cart Button */
                .action-item-cart {
                    background: linear-gradient(135deg, #059669 0%, #10b981 100%) !important;
                    color: #ffffff !important;
                    padding: 7px 16px !important;
                    border-radius: 50px !important;
                    box-shadow: 0 4px 14px rgba(5, 150, 105, 0.32) !important;
                    border: 1px solid rgba(255, 255, 255, 0.35) !important;
                    margin-left: 6px !important;
                    flex-shrink: 0 !important;
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 8px !important;
                    text-decoration: none !important;
                    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1) !important;
                    cursor: pointer;
                }

                .action-item-cart .action-icon,
                .action-item-cart .action-icon i,
                .action-item-cart .cart-text {
                    color: #ffffff !important;
                    font-weight: 800 !important;
                }

                .action-item-cart .cart-text {
                    font-size: 0.82rem !important;
                    letter-spacing: 0.3px;
                    text-transform: uppercase;
                }

                .action-item-cart .action-badge {
                    background: #ef4444 !important;
                    color: #ffffff !important;
                    border: 2px solid #ffffff !important;
                    font-weight: 800;
                    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
                }

                .action-item-cart:hover {
                    transform: translateY(-2px) scale(1.03) !important;
                    box-shadow: 0 8px 22px rgba(5, 150, 105, 0.5) !important;
                    color: #ffffff !important;
                }

                /* Login Avatar */
                .avatar-circle {
                    width: 28px;
                    height: 28px;
                    border-radius: 50%;
                    background: #ecfdf5;
                    color: #059669;
                    border: 1.5px solid #10b981;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 800;
                    font-size: 0.85rem;
                    transition: all 0.25s ease;
                }

                /* ============================================================
       STICKY NAVBAR — SIGNATURE VIBRANT BADMINTON ORANGE (#ea580c)
       ============================================================ */
                .nav-main {
                    background: #ea580c !important;
                    background: linear-gradient(90deg, #ea580c 0%, #f97316 50%, #ea580c 100%) !important;
                    border-bottom: 2px solid #c2410c !important;
                    transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                    width: 100%;
                    max-width: 100%;
                    position: -webkit-sticky !important;
                    position: sticky !important;
                    top: 0 !important;
                    z-index: 1030 !important;
                    box-shadow: 0 4px 14px rgba(234, 88, 12, 0.25);
                    overflow: visible !important;
                    padding-top: 0 !important;
                    padding-bottom: 0 !important;
                    min-height: 48px;
                }

                .nav-main .container,
                .nav-main .container-fluid,
                .nav-main .container-fluid-px {
                    width: 100%;
                    max-width: 100% !important;
                    padding-left: clamp(0.5rem, 1.2vw, 1.5rem) !important;
                    padding-right: clamp(0.5rem, 1.2vw, 1.5rem) !important;
                    padding-top: 0 !important;
                    padding-bottom: 0 !important;
                    margin-top: 0 !important;
                    margin-bottom: 0 !important;
                    box-sizing: border-box;
                    min-height: 48px;
                }

                .premium-header .container-fluid,
                .premium-header .container-fluid-px,
                .topbar .container-fluid,
                .topbar .container-fluid-px,
                .middle-header .container-fluid,
                .middle-header .container-fluid-px {
                    padding-bottom: 0 !important;
                }

                .nav-main,
                .nav-main.scrolled,
                #mainNav,
                #mainNav.scrolled {
                    background: #ea580c !important;
                    background: linear-gradient(90deg, #ea580c 0%, #f97316 50%, #ea580c 100%) !important;
                    border-bottom: 2px solid #c2410c !important;
                    box-shadow: 0 4px 18px rgba(194, 65, 12, 0.35) !important;
                }

                .nav-main.scrolled {
                    box-shadow: 0 8px 24px rgba(194, 65, 12, 0.45) !important;
                }

                .nav-main .navbar,
                .nav-main.scrolled .navbar,
                .nav-main .navbar.scrolled,
                #mainNav .navbar,
                #mainNav.scrolled .navbar,
                #mainNav .navbar.scrolled {
                    background: transparent !important;
                    background-color: transparent !important;
                    backdrop-filter: none !important;
                    -webkit-backdrop-filter: none !important;
                    box-shadow: none !important;
                    border: none !important;
                }

                .nav-main .nav-link,
                .nav-main.scrolled .nav-link,
                #mainNav .nav-link,
                #mainNav.scrolled .nav-link,
                .nav-main.scrolled .btn-category-menu,
                .nav-main.scrolled .action-item-nav {
                    color: #ffffff !important;
                }

                .badge-effects-topbar {
                    display: inline-flex;
                    align-items: center;
                    background: linear-gradient(135deg, rgba(16, 185, 129, 0.25) 0%, rgba(5, 150, 105, 0.4) 100%);
                    border: 1px solid rgba(52, 211, 153, 0.5);
                    border-radius: 9999px;
                    padding: 3px 12px;
                    font-size: 0.8rem;
                    color: #ffffff !important;
                    box-shadow: 0 0 12px rgba(16, 185, 129, 0.35);
                    transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .badge-effects-topbar:hover {
                    background: linear-gradient(135deg, rgba(16, 185, 129, 0.45) 0%, rgba(5, 150, 105, 0.65) 100%);
                    box-shadow: 0 0 18px rgba(52, 211, 153, 0.6);
                    transform: translateY(-1px) scale(1.02);
                    color: #ffffff !important;
                }

                .nav-main .navbar {
                    background: transparent !important;
                    backdrop-filter: none !important;
                    -webkit-backdrop-filter: none !important;
                    border: none !important;
                    box-shadow: none !important;
                    padding: 0 !important;
                    position: static !important;
                }

                .nav-main .navbar-collapse {
                    background: transparent !important;
                }

                /* Category Dropdown Button (Xanh Đại Dương #0284c7 Sang Trọng) */
                .btn-category-menu {
                    background: #0284c7 !important;
                    background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%) !important;
                    color: #ffffff !important;
                    border: 1px solid rgba(255, 255, 255, 0.25) !important;
                    padding: 0 14px;
                    height: 38px;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                    font-size: 0.82rem;
                    font-weight: 800;
                    letter-spacing: 0.3px;
                    cursor: pointer;
                    transition: all 0.22s ease;
                    border-radius: 8px;
                    white-space: nowrap;
                    flex-shrink: 0;
                    box-shadow: 0 2px 8px rgba(2, 132, 199, 0.35);
                }

                .btn-category-menu:hover {
                    background: linear-gradient(135deg, #0369a1 0%, #075985 100%) !important;
                    color: #ffffff !important;
                    transform: translateY(-1px);
                    box-shadow: 0 4px 12px rgba(2, 132, 199, 0.45);
                }

                /* Nav Links in Orange Nav */
                .nav-main .navbar-nav {
                    gap: 0.15rem;
                    flex-shrink: 0;
                }

                .nav-main .nav-link {
                    color: #ffffff !important;
                    font-weight: 700;
                    font-size: 0.82rem;
                    padding: 0.45rem 0.6rem !important;
                    text-transform: uppercase;
                    letter-spacing: 0.15px;
                    position: relative;
                    white-space: nowrap;
                    border-radius: 6px;
                    transition: all 0.2s ease;
                    border: 1px solid transparent;
                    display: inline-flex;
                    align-items: center;
                    gap: 5px;
                }

                .nav-main .nav-link:hover,
                .nav-main .nav-item.dropdown:hover>.nav-link {
                    color: #ffffff !important;
                    background: rgba(255, 255, 255, 0.2) !important;
                    border-color: rgba(255, 255, 255, 0.3) !important;
                    transform: translateY(-1px);
                }

                .nav-main .nav-link i {
                    color: #ffffff !important;
                }

                /* Hide messy ambient blobs for a crisp, high-contrast modern aesthetic */
                .ambient-blobs-container {
                    display: none !important;
                }

                /* Navbar Right Actions (Bell, Wishlist, User, White Pill Cart) */
                .header-actions {
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 5px !important;
                    margin-left: auto !important;
                    flex-shrink: 0 !important;
                    padding-right: 6px !important;
                }

                .nav-main .action-item-nav {
                    color: #ffffff !important;
                    padding: 4px 6px;
                    border-radius: 8px;
                    display: inline-flex;
                    align-items: center;
                    gap: 4px;
                    text-decoration: none;
                    position: relative;
                    transition: all 0.2s;
                }

                .nav-main .action-item-nav:hover {
                    background: rgba(255, 255, 255, 0.2);
                }

                .nav-main .action-item-nav i {
                    color: #ffffff !important;
                    font-size: 1.15rem;
                }

                .nav-main .avatar-circle {
                    width: 26px;
                    height: 26px;
                    border-radius: 50%;
                    background: #0284c7 !important;
                    color: #ffffff !important;
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 800;
                    font-size: 0.78rem;
                    border: 1.5px solid #ffffff;
                }

                .nav-main .user-nav-name {
                    max-width: 140px;
                    overflow: hidden;
                    text-overflow: ellipsis;
                    white-space: nowrap;
                    display: inline-block;
                    vertical-align: middle;
                }

                .nav-main .action-item-cart {
                    background: rgba(15, 23, 42, 0.95) !important;
                    color: #dc2626 !important;
                    border-radius: 50px !important;
                    padding: 6px 16px !important;
                    font-weight: 800 !important;
                    font-size: 0.82rem !important;
                    display: inline-flex !important;
                    align-items: center !important;
                    gap: 6px !important;
                    text-decoration: none !important;
                    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.22) !important;
                    border: 1.5px solid #ffffff !important;
                    transition: all 0.22s ease !important;
                    white-space: nowrap !important;
                    margin-left: 6px !important;
                    flex-shrink: 0 !important;
                }

                .nav-main .action-item-cart:hover {
                    transform: translateY(-1px) scale(1.03) !important;
                    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.3) !important;
                    color: #b91c1c !important;
                    background: rgba(15, 23, 42, 0.95) !important;
                }

                .nav-main .action-item-cart .cart-text {
                    color: #dc2626 !important;
                    font-weight: 800 !important;
                    letter-spacing: 0.4px;
                    text-transform: uppercase;
                    font-size: 0.8rem !important;
                }

                .nav-main .action-item-cart .action-badge {
                    background: #dc2626 !important;
                    color: #ffffff !important;
                    border: 1.5px solid #ffffff;
                    font-weight: 800;
                    font-size: 0.62rem;
                    height: 16px;
                    min-width: 16px;
                    border-radius: 50%;
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    padding: 0 3px;
                    position: absolute;
                    top: -6px;
                    right: -8px;
                }

                @media (min-width: 1400px) {
                    .btn-category-menu {
                        padding: 0 16px;
                        height: 40px;
                        font-size: 0.84rem;
                        gap: 8px;
                    }
                }

                .btn-category-menu:hover {
                    background: linear-gradient(135deg, #0369a1 0%, #075985 100%) !important;
                    color: #ffffff !important;
                    border-color: rgba(255, 255, 255, 0.4) !important;
                    box-shadow: 0 4px 14px rgba(2, 132, 199, 0.45);
                    transform: translateY(-1px);
                }

                /* Nav Links (Gọn gàng, chữ trắng sắc nét trên nền cam thể thao) */
                .nav-main .navbar-nav {
                    gap: 0.15rem;
                    flex-shrink: 1;
                }

                @media (min-width: 1400px) {
                    .nav-main .navbar-nav {
                        gap: 0.35rem;
                    }
                }

                .nav-main .nav-link {
                    color: #ffffff !important;
                    font-weight: 700;
                    font-size: 0.78rem !important;
                    padding: 0.38rem 0.5rem !important;
                    text-transform: uppercase;
                    letter-spacing: 0.1px;
                    position: relative;
                    white-space: nowrap;
                    border-radius: 6px;
                    transition: all 0.2s ease;
                    border: 1px solid transparent;
                    display: inline-flex;
                    align-items: center;
                    gap: 4px;
                }

                @media (min-width: 1400px) {
                    .nav-main .nav-link {
                        font-size: 0.82rem !important;
                        padding: 0.45rem 0.7rem !important;
                        letter-spacing: 0.15px;
                    }
                }

                .user-nav-name {
                    display: inline-block;
                    max-width: 130px;
                    overflow: hidden;
                    text-overflow: ellipsis;
                    white-space: nowrap;
                    vertical-align: middle;
                    font-size: 0.78rem;
                    letter-spacing: 0.2px;
                    color: inherit !important;
                }

                @media (min-width: 1400px) {
                    .user-nav-name {
                        max-width: 180px;
                    }
                }

                @media (min-width: 1600px) {
                    .user-nav-name {
                        max-width: 240px;
                    }
                }

                .nav-main .nav-link i {
                    color: #ffffff !important;
                    transition: color 0.2s ease;
                }

                .nav-main .nav-link:hover,
                .nav-main .nav-item.dropdown:hover>.nav-link {
                    color: #ffffff !important;
                    background: rgba(255, 255, 255, 0.2) !important;
                    border: 1px solid rgba(255, 255, 255, 0.35) !important;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15) !important;
                    transform: translateY(-1px) !important;
                }

                .nav-main .nav-link:hover i {
                    color: #ffffff !important;
                }

                .badge-hot {
                    background: linear-gradient(135deg, #ef4444 0%, #f59e0b 100%);
                    color: white;
                    font-size: 0.58rem;
                    font-weight: 900;
                    padding: 2px 5px;
                    border-radius: 4px;
                    margin-left: 4px;
                    animation: pulse 2s infinite;
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
                }

                @keyframes pulse {
                    0% {
                        transform: scale(1);
                    }

                    50% {
                        transform: scale(1.1);
                    }

                    100% {
                        transform: scale(1);
                    }
                }

                /* ============================================================
       DARK MODE OVERRIDES FOR HEADER
       ============================================================ */
                [data-theme="dark"] .premium-header {
                    background: #0f172a !important;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.5);
                }

                [data-theme="dark"] .topbar {
                    background: #080c15 !important;
                    color: #94a3b8 !important;
                }

                [data-theme="dark"] .middle-header {
                    background: #0f172a !important;
                    border-color: #1e293b !important;
                }

                [data-theme="dark"] .nav-main {
                    background: #091222 !important;
                    border-color: #10b981 !important;
                }

                [data-theme="dark"] .nav-main.scrolled {
                    background: rgba(9, 18, 34, 0.98) !important;
                }

                [data-theme="dark"] .nav-main .nav-link {
                    color: #f8fafc !important;
                }

                [data-theme="dark"] .nav-main .nav-link:hover,
                [data-theme="dark"] .nav-main .nav-item.dropdown:hover>.nav-link {
                    color: #34d399 !important;
                    background: rgba(16, 185, 129, 0.2) !important;
                    box-shadow: 0 4px 14px rgba(16, 185, 129, 0.25) !important;
                    border: 1px solid rgba(52, 211, 153, 0.45) !important;
                }

                [data-theme="dark"] .search-input-group {
                    background: #1e293b !important;
                    border-color: #334155 !important;
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3) !important;
                }

                [data-theme="dark"] .search-category {
                    color: #cbd5e1 !important;
                    border-color: #334155 !important;
                }

                [data-theme="dark"] .search-input {
                    color: #f8fafc !important;
                }

                [data-theme="dark"] .search-input::placeholder {
                    color: #64748b !important;
                }

                [data-theme="dark"] .action-item {
                    background: #1e293b !important;
                    border-color: #334155 !important;
                    color: #f8fafc !important;
                }

                [data-theme="dark"] .action-item .action-text,
                [data-theme="dark"] .action-item .action-icon,
                [data-theme="dark"] .action-item i {
                    color: #cbd5e1 !important;
                }

                [data-theme="dark"] .action-item:hover {
                    background: #064e3b !important;
                    border-color: #10b981 !important;
                    color: #34d399 !important;
                }

                [data-theme="dark"] .action-item:hover i {
                    color: #34d399 !important;
                }

                /* ============================================================
       PREMIUM ULTRA-CLEAR DROPDOWN MENU SYSTEM (ZERO COLOR BLEED)
       ============================================================ */
                .dropdown-menu {
                    margin-top: 10px !important;
                    background: rgba(15, 23, 42, 0.95) !important;
                    border: 1px solid rgba(226, 232, 240, 0.95) !important;
                    border-radius: 14px !important;
                    box-shadow: 0 20px 45px -10px rgba(15, 23, 42, 0.18), 0 0 0 1px rgba(0, 0, 0, 0.04) !important;
                    backdrop-filter: blur(16px) !important;
                    -webkit-backdrop-filter: blur(16px) !important;
                    padding: 8px !important;
                    z-index: 9999 !important;
                    animation: dropInSmooth 0.22s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                }

                @keyframes dropInSmooth {
                    from {
                        opacity: 0;
                        transform: translateY(-8px) scale(0.97);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0) scale(1);
                    }
                }

                .dropdown-item {
                    font-size: 0.88rem !important;
                    font-weight: 600 !important;
                    color: #1e293b !important;
                    padding: 9px 14px !important;
                    border-radius: 10px !important;
                    display: flex !important;
                    align-items: center !important;
                    gap: 8px !important;
                    background: transparent !important;
                    transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1) !important;
                }

                .dropdown-item:hover,
                .dropdown-item:focus {
                    background: rgba(16, 185, 129, 0.08) !important;
                    color: #047857 !important;
                    transform: translateX(4px) !important;
                    box-shadow: none !important;
                }

                .dropdown-item:hover i,
                .dropdown-item:focus i {
                    color: #059669 !important;
                    transform: scale(1.12);
                    transition: transform 0.2s;
                }

                .dropdown-item:active,
                .dropdown-item.active {
                    background: rgba(16, 185, 129, 0.14) !important;
                    color: #047857 !important;
                    font-weight: 700 !important;
                }

                .dropdown-divider {
                    border-top: 1px solid #f1f5f9 !important;
                    margin: 6px 0 !important;
                    opacity: 1 !important;
                }

                [data-theme="dark"] .dropdown-menu {
                    background: rgba(15, 23, 42, 0.98) !important;
                    border: 1px solid rgba(51, 65, 85, 0.85) !important;
                    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.75), 0 0 0 1px rgba(255, 255, 255, 0.06) !important;
                }

                [data-theme="dark"] .dropdown-item {
                    color: #f1f5f9 !important;
                }

                [data-theme="dark"] .dropdown-item:hover,
                [data-theme="dark"] .dropdown-item:focus {
                    background: rgba(16, 185, 129, 0.18) !important;
                    color: #34d399 !important;
                    transform: translateX(4px) !important;
                }

                [data-theme="dark"] .dropdown-item:hover i,
                [data-theme="dark"] .dropdown-item:focus i {
                    color: #34d399 !important;
                }

                [data-theme="dark"] .dropdown-item:active,
                [data-theme="dark"] .dropdown-item.active {
                    background: rgba(16, 185, 129, 0.25) !important;
                    color: #6ee7b7 !important;
                }

                [data-theme="dark"] .dropdown-divider {
                    border-top-color: #334155 !important;
                }

                /* ── STYLING NÚT CHỌN GIAO DIỆN HIỆN ĐẠI (V1 & V2 PRO) ── */
                .theme-version-hub {
                    position: relative;
                    display: inline-block;
                }

                .theme-version-toggle-btn {
                    background: rgba(255, 255, 255, 0.16) !important;
                    border: 1px solid rgba(255, 255, 255, 0.38) !important;
                    color: #ffffff !important;
                    border-radius: 999px !important;
                    padding: 5px 13px !important;
                    font-size: 0.84rem !important;
                    backdrop-filter: blur(8px);
                    transition: all 0.22s ease-in-out;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
                    cursor: pointer;
                }

                .theme-version-toggle-btn:hover,
                .theme-version-toggle-btn:focus,
                .theme-version-toggle-btn[aria-expanded="true"] {
                    background: rgba(255, 255, 255, 0.28) !important;
                    border-color: #ffffff !important;
                    color: #ffffff !important;
                    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.22);
                    transform: translateY(-1px);
                }

                .bg-gradient-v1-badge {
                    background: linear-gradient(135deg, #10b981 0%, #059669 100%) !important;
                    color: #ffffff !important;
                    border-radius: 999px;
                    padding: 2px 7px;
                    font-weight: 700;
                    font-size: 0.72rem;
                }

                .bg-gradient-v2-badge {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 50%, #ec4899 100%) !important;
                    color: #ffffff !important;
                    border-radius: 999px;
                    padding: 2px 7px;
                    font-weight: 700;
                    font-size: 0.72rem;
                    box-shadow: 0 0 10px rgba(139, 92, 246, 0.4);
                }

                .theme-version-menu {
                    min-width: 310px;
                    border-radius: 16px !important;
                    background: rgba(15, 23, 42, 0.95) !important;
                    box-shadow: 0 16px 40px rgba(0, 0, 0, 0.18), 0 2px 6px rgba(0, 0, 0, 0.08) !important;
                    animation: themeMenuSlideDown 0.2s cubic-bezier(0.16, 1, 0.3, 1);
                    z-index: 1060;
                }

                @keyframes themeMenuSlideDown {
                    from {
                        opacity: 0;
                        transform: translateY(-8px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .theme-version-option {
                    transition: all 0.2s ease;
                    border: 1px solid transparent;
                    display: flex;
                    align-items: center;
                    gap: 12px;
                    padding: 8px 10px;
                    border-radius: 12px;
                    text-decoration: none;
                }

                .theme-version-option:hover {
                    background: #060911;
                    border-color: #e2e8f0;
                    transform: translateX(2px);
                }

                .theme-version-option.is-active {
                    background: #f0fdf4;
                    border-color: #bbf7d0;
                }

                .theme-version-option.is-active .theme-option-title {
                    color: #166534;
                }

                .v1-icon-box {
                    width: 36px;
                    height: 36px;
                    border-radius: 10px;
                    background: linear-gradient(135deg, #10b981 0%, #047857 100%);
                    color: #ffffff;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.1rem;
                    flex-shrink: 0;
                }

                .v2-icon-box {
                    width: 36px;
                    height: 36px;
                    border-radius: 10px;
                    background: linear-gradient(135deg, #6366f1 0%, #a855f7 100%);
                    color: #ffffff;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.1rem;
                    flex-shrink: 0;
                    box-shadow: 0 4px 12px rgba(168, 85, 247, 0.35);
                }

                .theme-option-title {
                    font-size: 0.90rem;
                    color: #1e293b;
                }

                .theme-option-desc {
                    font-size: 0.74rem;
                    line-height: 1.25;
                    color: #64748b;
                }
            </style>

            <!-- Ambient Floating Blobs Background -->
            <div class="ambient-blobs-container">
                <div class="ambient-blob blob-1"></div>
                <div class="ambient-blob blob-2"></div>
                <div class="ambient-blob blob-3"></div>
            </div>

            <div class="premium-header">
                <!-- Top Announcement Bar (Flash Sale - Ban đầu ẩn, chỉ hiển thị khi Admin kích hoạt) -->
                <div class="top-announcement-bar d-none" style="display: none;">
                    🔥 Siêu sale hè 2026 - Giảm giá lên đến 50% cho tất cả các dòng vợt cao cấp! <span>MUA NGAY <i
                            class="bi bi-arrow-right"></i></span>
                </div>

                <!-- Topbar Tối giản -->
                <!-- Topbar Thiết Kế Mới Dễ Xem (Apex Titanium Glass 2026) -->
                <div class="topbar d-none d-lg-block">
                    <div
                        class="container-fluid container-fluid-px d-flex justify-content-between align-items-center flex-nowrap">
                        <!-- Left Info Chips (Titanium Glass Capsules) -->
                        <span class="d-none"
                            data-official-address="498/6 Nguyễn Tri Phương, Hải Châu, Đà Nẵng">Showroom: 498/6 Nguyễn
                            Tri Phương, Hải Châu, Đà Nẵng</span>
                        <div class="d-flex align-items-center flex-nowrap gap-2">
                            <a href="${pageContext.request.contextPath}/effects"
                                class="badge-effects-topbar eff-btn-shimmer text-decoration-none"
                                title="Khám phá Kho Hiệu Ứng UI/UX &amp; Animation 2026">
                                <i class="bi bi-stars text-warning me-1"></i>
                                <span class="fw-bold text-white">Hiệu Ứng 2026</span>
                                <span class="badge bg-danger rounded-pill ms-1"
                                    style="font-size: 0.62rem; padding: 2px 6px;">HOT</span>
                            </a>
                            <a href="tel:0914340309" class="badge-phone text-decoration-none"
                                title="Hotline tư vấn kỹ thuật & căng vợt BWF">
                                <i class="bi bi-telephone-fill"></i>
                                <span>0914 340 309</span>
                            </a>
                            <a href="mailto:datnguyen632009@gmail.com"
                                class="badge-email text-decoration-none d-none d-xxl-inline-flex"
                                title="Email liên hệ hỗ trợ khách hàng">
                                <i class="bi bi-envelope-at-fill"></i>
                                <span>datnguyen632009@gmail.com</span>
                            </a>
                        </div>

                        <!-- Right Quick Navigation & Version Switcher -->
                        <div class="d-flex align-items-center flex-nowrap gap-1">
                            <!-- Nút Bấm Mặt Trời Vàng (Chuyển sang V1 Buổi Sáng) - Khớp 100% Ảnh 4 -->
                            <a href="${pageContext.request.contextPath}/switch-version?v=v1"
                                class="sun-moon-toggle-circle me-2 text-decoration-none" id="quickSunMoonToggleTopbarV2"
                                title="Bấm vào để chuyển sang Phiên bản V1: Nền trắng buổi sáng"
                                onclick="localStorage.setItem('smash_theme', 'light'); document.documentElement.setAttribute('data-theme', 'light'); if(document.body) document.body.setAttribute('data-theme', 'light');">
                                <span class="sun-icon-inner" role="img" aria-label="Mặt trời">☀️</span>
                            </a>
                            <!-- Compact Version Switcher Dropdown (Click hiển thị 2 phiên bản giao diện V1 và V2) -->
                            <div class="dropdown version-switcher-capsule me-2">
                                <button
                                    class="capsule-btn dropdown-toggle text-decoration-none border-0 d-inline-flex align-items-center"
                                    type="button" id="versionMenuButtonV2" data-bs-toggle="dropdown"
                                    aria-expanded="false" title="Nhấp để chọn phiên bản giao diện">
                                    <i class="bi bi-palette2 text-info me-1"></i>
                                    <span>Giao diện</span>
                                </button>
                                <ul class="dropdown-menu dropdown-menu-end version-select-dropdown shadow-lg"
                                    aria-labelledby="versionMenuButtonV2">
                                    <li class="dropdown-header text-uppercase fw-bold"><i
                                            class="bi bi-layers-half me-1"></i> Chọn phiên bản giao diện</li>
                                    <li>
                                        <a class="dropdown-item d-flex align-items-center justify-content-between py-2 px-3 ${sessionScope.SITE_VERSION != 'v2' ? 'active-ver' : ''}"
                                            href="${pageContext.request.contextPath}/switch-version?v=v1">
                                            <div class="d-flex align-items-center gap-2">
                                                <i class="bi bi-sun-fill text-warning fs-5"></i>
                                                <div>
                                                    <div class="fw-bold">Phiên bản giao diện V1</div>
                                                    <small class="ver-subtitle">Nền trắng sáng hiện đại</small>
                                                </div>
                                            </div>
                                            <c:if test="${sessionScope.SITE_VERSION != 'v2'}">
                                                <i class="bi bi-check2-circle text-success fs-5 ms-2"></i>
                                            </c:if>
                                        </a>
                                    </li>
                                    <li>
                                        <hr class="dropdown-divider my-1">
                                    </li>
                                    <li>
                                        <a class="dropdown-item d-flex align-items-center justify-content-between py-2 px-3 ${sessionScope.SITE_VERSION == 'v2' ? 'active-ver' : ''}"
                                            href="${pageContext.request.contextPath}/switch-version?v=v2">
                                            <div class="d-flex align-items-center gap-2">
                                                <i class="bi bi-moon-stars-fill text-info fs-5"></i>
                                                <div>
                                                    <div class="fw-bold">Phiên bản giao diện V2</div>
                                                    <small class="ver-subtitle">Nền đen Cyberpunk neon</small>
                                                </div>
                                            </div>
                                            <c:if test="${sessionScope.SITE_VERSION == 'v2'}">
                                                <i class="bi bi-check2-circle text-success fs-5 ms-2"></i>
                                            </c:if>
                                        </a>
                                    </li>
                                </ul>
                            </div>
                            <span class="topbar-divider">|</span>
                            <a href="${pageContext.request.contextPath}/contact"><i class="bi bi-shop text-warning"></i>
                                Showroom ĐN</a>
                            <span class="topbar-divider">|</span>
                            <a href="${pageContext.request.contextPath}/order-history"><i
                                    class="bi bi-truck text-info"></i> Tra cứu đơn</a>
                            <span class="topbar-divider">|</span>
                            <a href="${pageContext.request.contextPath}/invoice/lookup"><i
                                    class="bi bi-receipt text-success"></i> Hóa đơn</a>
                            <span class="topbar-divider">|</span>
                            <a href="${pageContext.request.contextPath}/warranty/claim"><i
                                    class="bi bi-shield-check text-primary"></i> Bảo hành</a>
                            <span class="topbar-divider">|</span>

                            <div class="dropdown">
                                <a class="dropdown-toggle text-decoration-none" data-bs-toggle="dropdown"
                                    style="gap:4px; cursor: pointer;">
                                    <i class="bi bi-cash-stack text-warning"></i> VN (đồng)
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end dropdown-menu-dark text-small shadow">
                                    <li><span class="dropdown-item active">VN (đồng)</span></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Middle Header -->
                <div class="middle-header py-3">
                    <div class="container-fluid container-fluid-px">
                        <div class="row align-items-center">
                            <!-- Logo -->
                            <div class="col-lg-3 col-md-4 mb-2 mb-md-0">
                                <a href="${pageContext.request.contextPath}/home"
                                    class="text-decoration-none d-flex align-items-center gap-3">
                                    <div class="brand-logo-square-badge">
                                        <i class="bi bi-lightning-charge-fill"></i>
                                    </div>
                                    <div>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="brand-logo-text">SMASH</span>
                                            <span class="vip-navbar-brand-badge"><i
                                                    class="bi bi-patch-check-fill me-1"></i>VIP 2026</span>
                                        </div>
                                        <div class="brand-tagline">Badminton Store</div>
                                    </div>
                                </a>
                            </div>

                            <!-- Search Box - Centered & Wide -->
                            <div class="col-lg-6 col-md-8 mx-auto mb-2 mb-lg-0">
                                <form action="${pageContext.request.contextPath}/search" method="GET"
                                    class="search-wrapper">
                                    <div class="search-input-group position-relative">
                                        <select class="search-category d-none d-sm-block">
                                            <option value="all">Tất cả</option>
                                            <option value="vot">Vợt cầu lông</option>
                                        </select>
                                        <input type="text" name="q" id="headerSearchInput" class="search-input"
                                            placeholder="Bạn đang tìm vợt Yonex, Lining, Victor...?"
                                            value="${fn:escapeXml(param.q)}" autocomplete="off">
                                        <button type="submit" class="search-btn"><i class="bi bi-search"></i></button>
                                    </div>
                                </form>
                            </div>

                            <!-- Right Hotline Consultation Hub (Anti-Overlay & Luxury Glass Capsule) -->
                            <div class="col-lg-3 d-none d-lg-flex align-items-center justify-content-end">
                                <a href="tel:0914340309" class="header-hotline-capsule"
                                    title="Hotline tư vấn kỹ thuật chọn vợt & bảo hành: 0914.340.309"
                                    style="text-decoration: none !important;">
                                    <div class="header-hotline-icon"
                                        style="background: linear-gradient(135deg, #f97316 0%, #ea580c 100%) !important; color: #ffffff !important;">
                                        <i class="bi bi-telephone-fill"></i>
                                    </div>
                                    <div class="header-hotline-content">
                                        <span class="header-hotline-title"
                                            style="color: #475569 !important; font-size: 0.7rem !important; font-weight: 800 !important; text-transform: uppercase !important; letter-spacing: 0.6px !important; line-height: 1.2 !important; display: block !important;">Hotline
                                            Tư Vấn</span>
                                        <span class="header-hotline-number"
                                            style="color: #ea580c !important; font-size: 1.15rem !important; font-weight: 900 !important; letter-spacing: -0.3px !important; line-height: 1.15 !important; display: block !important; text-decoration: none !important;">0914.340.309</span>
                                    </div>
                                </a>
                            </div>

                            <!-- Mobile Actions (Cart, Account, Theme) -->
                            <div
                                class="col-12 text-end d-lg-none d-flex align-items-center justify-content-end gap-2 mt-2">
                                <a href="${pageContext.request.contextPath}/cart"
                                    class="btn btn-outline-primary btn-sm rounded-pill px-2.5 py-1 position-relative text-decoration-none"
                                    title="Giỏ hàng">
                                    <i class="bi bi-bag"></i>
                                    <c:if test="${not empty sessionScope.cart && fn:length(sessionScope.cart) > 0}">
                                        <span
                                            class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger"
                                            style="font-size: 0.65rem;">
                                            ${fn:length(sessionScope.cart)}
                                        </span>
                                    </c:if>
                                </a>
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user}">
                                        <a href="${pageContext.request.contextPath}/profile/${not empty sessionScope.user.username ? sessionScope.user.username : sessionScope.user.maNguoiDung}"
                                            class="btn btn-outline-secondary btn-sm rounded-pill px-2.5 py-1 text-decoration-none"
                                            title="Tài khoản">
                                            <i class="bi bi-person"></i>
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/login"
                                            class="btn btn-outline-secondary btn-sm rounded-pill px-2.5 py-1 text-decoration-none"
                                            title="Tài khoản">
                                            <i class="bi bi-person"></i>
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                                <button type="button" onclick="toggleThemeMode()"
                                    class="btn btn-outline-primary btn-sm rounded-pill px-3 py-1 theme-toggle-btn">
                                    <i class="bi bi-moon-stars-fill"></i> Tối
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Navigation -->
                <div class="nav-main sticky-top" id="mainNav">
                    <div
                        class="container-fluid container-fluid-px d-flex align-items-center justify-content-between flex-nowrap">
                        <div class="d-flex align-items-center flex-grow-1">
                            <!-- Category Button -->
                            <div class="dropdown d-none d-lg-block me-3 flex-shrink-0">
                                <button class="btn-category-menu" type="button" data-bs-toggle="dropdown">
                                    <i class="bi bi-grid-3x3-gap-fill fs-5"></i>
                                    <span>DANH MỤC SẢN PHẨM</span>
                                    <i class="bi bi-chevron-down ms-1" style="font-size: 0.75rem;"></i>
                                </button>
                                <ul class="dropdown-menu shadow-lg border-0 rounded-bottom p-3"
                                    style="width: 280px; margin-top: 0;">
                                    <li><a class="dropdown-item py-2 fw-medium"
                                            href="${pageContext.request.contextPath}/products?brand=Yonex"><i
                                                class="bi bi-caret-right-fill text-success me-2"></i>Vợt Yonex</a></li>
                                    <li><a class="dropdown-item py-2 fw-medium"
                                            href="${pageContext.request.contextPath}/products?brand=Victor"><i
                                                class="bi bi-caret-right-fill text-success me-2"></i>Vợt Victor</a></li>
                                    <li><a class="dropdown-item py-2 fw-medium"
                                            href="${pageContext.request.contextPath}/products?brand=Li-Ning"><i
                                                class="bi bi-caret-right-fill text-success me-2"></i>Vợt Li-Ning</a>
                                    </li>
                                </ul>
                            </div>

                            <nav class="navbar navbar-expand-lg navbar-dark p-0 flex-grow-1">
                                <button class="navbar-toggler border-0 shadow-none ms-3 my-2" type="button"
                                    data-bs-toggle="collapse" data-bs-target="#navbarMain">
                                    <i class="bi bi-list fs-1 text-light"></i>
                                </button>
                                <div class="collapse navbar-collapse" id="navbarMain">
                                    <ul class="navbar-nav align-items-center">
                                        <li class="nav-item"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/home"><i
                                                    class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/products"><i
                                                    class="bi bi-grid me-1"></i>Sản phẩm</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/products?sort=discount"><i
                                                    class="bi bi-fire me-1 text-warning"></i>Sale 50% <span
                                                    class="badge-hot">HOT</span></a></li>
                                        <li class="nav-item">
                                            <a class="nav-link" href="${pageContext.request.contextPath}/compare">
                                                <i class="bi bi-arrow-left-right me-1"></i>So sánh
                                                <c:if
                                                    test="${not empty sessionScope.compareCount && sessionScope.compareCount > 0}">
                                                    <span class="badge rounded-pill bg-danger ms-1"
                                                        style="font-size: 0.65rem; padding: 2px 6px;">${sessionScope.compareCount}</span>
                                                </c:if>
                                            </a>
                                        </li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/invoice/lookup"><i
                                                    class="bi bi-receipt-cutoff me-1"></i>Tra cứu HĐ</a></li>


                                        <li class="nav-item dropdown">
                                            <a class="nav-link dropdown-toggle" href="javascript:void(0)"
                                                id="infoDropdown" role="button" data-bs-toggle="dropdown"
                                                aria-expanded="false">
                                                <i class="bi bi-compass me-1"></i>Khám phá
                                            </a>
                                            <ul class="dropdown-menu border-0 shadow-sm mt-2"
                                                aria-labelledby="infoDropdown">
                                                <li><a class="dropdown-item py-2 fw-semibold text-success"
                                                        href="${pageContext.request.contextPath}/stringing/booking"><i
                                                            class="bi bi-tools me-2"></i>Đặt Lịch Căng Cước Đan Vợt</a>
                                                </li>
                                                <li><a class="dropdown-item py-2 fw-semibold text-primary"
                                                        href="${pageContext.request.contextPath}/warranty/claim"><i
                                                            class="bi bi-shield-check me-2"></i>Tra Cứu &amp; Bảo Hành
                                                        Laser</a></li>
                                                <li><a class="dropdown-item py-2 fw-semibold text-warning"
                                                        href="${pageContext.request.contextPath}/effects"><i
                                                            class="bi bi-magic me-2"></i>Kho Hiệu Ứng UI/UX &amp;
                                                        Animation</a></li>
                                                <li>
                                                    <hr class="dropdown-divider">
                                                </li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/news"><i
                                                            class="bi bi-newspaper me-2 text-primary"></i>Tin tức &amp;
                                                        Cẩm nang</a></li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/about"><i
                                                            class="bi bi-info-circle me-2 text-primary"></i>Giới thiệu
                                                        BADMINTON SHOP</a></li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/contact"><i
                                                            class="bi bi-telephone me-2 text-primary"></i>Liên hệ &amp;
                                                        Showroom</a></li>
                                                <li>
                                                    <hr class="dropdown-divider">
                                                </li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/support"><i
                                                            class="bi bi-headset me-2 text-primary"></i>Trung Tâm Hỗ Trợ
                                                        Khách Hàng</a></li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/warranty"><i
                                                            class="bi bi-shield-check me-2 text-primary"></i>Chính Sách
                                                        Bảo Hành Tiêu Chuẩn</a></li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/privacy"><i
                                                            class="bi bi-lock me-2 text-primary"></i>Chính Sách Bảo Mật
                                                        Thông Tin</a></li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/terms"><i
                                                            class="bi bi-file-text me-2 text-primary"></i>Quy Định Chung
                                                        &amp; Tuổi (18+)</a></li>
                                            </ul>
                                        </li>

                                        <!-- Mobile-Only Navigation Links -->
                                        <li
                                            class="nav-item dropdown d-lg-none mt-2 pt-2 border-top border-light border-opacity-25">
                                            <a class="nav-link dropdown-toggle" href="javascript:void(0)"
                                                id="mobileCategoryDropdown" role="button" data-bs-toggle="dropdown"
                                                aria-expanded="false">
                                                <i class="bi bi-grid-fill me-1"></i> Danh mục vợt
                                            </a>
                                            <ul class="dropdown-menu border-0 shadow-sm"
                                                aria-labelledby="mobileCategoryDropdown">
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/products?brand=Yonex"><i
                                                            class="bi bi-caret-right-fill text-success me-2"></i>Vợt
                                                        Yonex</a></li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/products?brand=Victor"><i
                                                            class="bi bi-caret-right-fill text-success me-2"></i>Vợt
                                                        Victor</a></li>
                                                <li><a class="dropdown-item py-2"
                                                        href="${pageContext.request.contextPath}/products?brand=Li-Ning"><i
                                                            class="bi bi-caret-right-fill text-success me-2"></i>Vợt
                                                        Li-Ning</a></li>
                                            </ul>
                                        </li>
                                        <li class="nav-item d-lg-none"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/wishlist"><i
                                                    class="bi bi-heart me-1"></i> Yêu thích</a></li>
                                        <li class="nav-item d-lg-none"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/compare"><i
                                                    class="bi bi-arrow-left-right me-1"></i> So sánh vợt</a></li>
                                        <c:if test="${not empty sessionScope.user}">
                                            <li class="nav-item d-lg-none"><a class="nav-link text-warning fw-bold"
                                                    href="${pageContext.request.contextPath}/customer/dashboard"><i
                                                        class="bi bi-grid-1x2-fill me-1 text-primary"></i> Tổng Quan Tài
                                                    Khoản</a></li>
                                            <li class="nav-item d-lg-none"><a class="nav-link"
                                                    href="${pageContext.request.contextPath}/stringing/booking"><i
                                                        class="bi bi-tools me-1 text-warning"></i> Đặt lịch căng cước
                                                    đan vợt</a></li>
                                            <li class="nav-item d-lg-none"><a class="nav-link"
                                                    href="${pageContext.request.contextPath}/warranty/claim"><i
                                                        class="bi bi-shield-check me-1 text-info"></i> Tra cứu &amp; Bảo
                                                    hành Laser</a></li>
                                            <li class="nav-item d-lg-none"><a class="nav-link text-warning fw-bold"
                                                    href="${pageContext.request.contextPath}/effects"><i
                                                        class="bi bi-magic me-1"></i> Kho Hiệu Ứng UI/UX</a></li>
                                            <li class="nav-item d-lg-none"><a class="nav-link"
                                                    href="${pageContext.request.contextPath}/order-history"><i
                                                        class="bi bi-box-seam me-1"></i> Lịch sử đơn hàng</a></li>
                                            <li class="nav-item d-lg-none"><a class="nav-link"
                                                    href="${pageContext.request.contextPath}/customer/debt"><i
                                                        class="bi bi-cash-coin me-1 text-danger"></i> Quản lý công
                                                    nợ</a></li>
                                            <li class="nav-item d-lg-none"><a class="nav-link text-danger fw-bold"
                                                    href="${pageContext.request.contextPath}/logout"><i
                                                        class="bi bi-box-arrow-right me-1"></i> Đăng xuất</a></li>
                                        </c:if>
                                    </ul>
                                </div>
                            </nav>
                        </div>

                        <!-- Navbar Actions Hub (Right Side of Orange Nav - Exact Screenshot Match) -->
                        <div class="d-none d-lg-flex align-items-center gap-2 flex-shrink-0 ms-auto header-actions">

                            <!-- Notifications -->
                            <c:choose>
                                <c:when test="${not empty sessionScope.user}">
                                    <a href="${pageContext.request.contextPath}/notifications" class="action-item-nav"
                                        title="Thông báo của bạn">
                                        <i class="bi bi-bell"></i>
                                        <c:if
                                            test="${not empty sessionScope.unreadNotificationCount && sessionScope.unreadNotificationCount > 0}">
                                            <span
                                                class="action-badge bg-danger">${sessionScope.unreadNotificationCount}</span>
                                        </c:if>
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <a href="${pageContext.request.contextPath}/news" class="action-item-nav"
                                        title="Bản tin & Khuyến mãi">
                                        <i class="bi bi-bell"></i>
                                    </a>
                                </c:otherwise>
                            </c:choose>

                            <!-- Wishlist -->
                            <a href="${pageContext.request.contextPath}/wishlist" class="action-item-nav"
                                title="Sản phẩm yêu thích">
                                <i class="bi bi-heart"></i>
                                <c:if test="${not empty sessionScope.wishlistCount && sessionScope.wishlistCount > 0}">
                                    <span class="action-badge bg-danger">${sessionScope.wishlistCount}</span>
                                </c:if>
                            </a>

                            <!-- User Account Dropdown -->
                            <div class="dropdown">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user}">
                                        <a href="javascript:void(0)"
                                            class="action-item-nav text-decoration-none d-flex align-items-center gap-1.5"
                                            data-bs-toggle="dropdown"
                                            title="Tài khoản: ${fn:escapeXml(sessionScope.user.hoTen)}">
                                            <c:choose>
                                                <c:when test="${not empty sessionScope.user.avatarUrl}">
                                                    <c:choose>
                                                        <c:when
                                                            test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                                            <c:set var="headerAvatar"
                                                                value="${sessionScope.user.avatarUrl}" />
                                                        </c:when>
                                                        <c:otherwise>
                                                            <c:set var="headerAvatar"
                                                                value="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" />
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:when>
                                                <c:otherwise>
                                                    <c:set var="headerAvatar"
                                                        value="${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg" />
                                                </c:otherwise>
                                            </c:choose>
                                            <img src="${headerAvatar}" alt="${sessionScope.user.username}"
                                                class="rounded-circle"
                                                style="width: 28px; height: 28px; object-fit: cover; border: 1.5px solid #10b981;"
                                                onerror="this.src='${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg'">
                                            <span class="user-nav-name fw-bold text-white text-uppercase">${not empty
                                                sessionScope.user.hoTenDisplay ?
                                                fn:escapeXml(sessionScope.user.hoTenDisplay) :
                                                fn:escapeXml(sessionScope.user.hoTen)}</span>
                                            <i class="bi bi-chevron-down text-white small"
                                                style="font-size: 0.65rem;"></i>
                                        </a>
                                        <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2 rounded-3"
                                            style="min-width: 260px;">
                                            <li
                                                class="px-3 py-2 bg-dark text-white border border-secondary border-opacity-25 border-bottom">
                                                <div class="fw-bold">${fn:escapeXml(sessionScope.user.hoTen)}</div>
                                                <div class="text-muted small">${fn:escapeXml(sessionScope.user.email)}
                                                </div>
                                            </li>
                                            <li>
                                                <a class="dropdown-item py-2 mt-1 fw-bold text-dark d-flex align-items-center"
                                                    href="${pageContext.request.contextPath}/customer/dashboard">
                                                    <i class="bi bi-grid-1x2-fill text-primary me-2"></i>
                                                    <span>Tổng Quan Tài Khoản</span>
                                                </a>
                                            </li>
                                            <li>
                                                <hr class="dropdown-divider my-1">
                                            </li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/profile/${sessionScope.user.username}"><i
                                                        class="bi bi-person me-2"></i> Hồ sơ của tôi</a></li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/order-history"><i
                                                        class="bi bi-box-seam me-2"></i> Lịch sử đơn hàng</a></li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/warranty/claim"><i
                                                        class="bi bi-shield-check me-2 text-info"></i> Tra cứu &amp; Bảo
                                                    hành Laser</a></li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/customer/debt"><i
                                                        class="bi bi-cash-coin me-2 text-danger"></i> Quản lý công
                                                    nợ</a></li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/payment-history"><i
                                                        class="bi bi-credit-card-2-front me-2 text-info"></i> Lịch sử
                                                    thanh toán</a></li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/invoice/lookup?type=mst${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"><i
                                                        class="bi bi-receipt-cutoff me-2 text-primary"></i> Tra cứu hóa
                                                    đơn & MST</a></li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/change-password"><i
                                                        class="bi bi-shield-lock me-2"></i> Đổi mật khẩu</a></li>
                                            <c:if
                                                test="${sessionScope.user.admin || sessionScope.user.vaiTro == 'Admin'}">
                                                <li>
                                                    <hr class="dropdown-divider">
                                                </li>
                                                <li><a class="dropdown-item py-2 text-primary fw-bold"
                                                        href="${pageContext.request.contextPath}/admin/dashboard"><i
                                                            class="bi bi-speedometer2 me-2"></i> Quản trị Admin Toàn
                                                        Quyền</a></li>
                                                <li><a class="dropdown-item py-2 text-info fw-bold"
                                                        href="${pageContext.request.contextPath}/admin/orders"><i
                                                            class="bi bi-bag-check me-2"></i> Quản Lý Đơn Hàng</a></li>
                                            </c:if>
                                            <li>
                                                <hr class="dropdown-divider">
                                            </li>
                                            <li><a class="dropdown-item py-2 text-danger fw-bold"
                                                    href="${pageContext.request.contextPath}/logout"><i
                                                        class="bi bi-box-arrow-right me-2"></i> Đăng xuất</a></li>
                                        </ul>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="javascript:void(0)"
                                            class="action-item-nav text-decoration-none d-flex align-items-center gap-1"
                                            data-bs-toggle="dropdown" title="Tài khoản">
                                            <i class="bi bi-person-circle fs-5"></i>
                                            <span class="fw-bold text-white small">Tài khoản</span>
                                        </a>
                                        <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2 rounded-3"
                                            style="min-width: 220px;">
                                            <li><a class="dropdown-item py-2 mt-1"
                                                    href="${pageContext.request.contextPath}/login"><i
                                                        class="bi bi-box-arrow-in-right me-2 text-primary"></i> Đăng
                                                    nhập</a></li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/register"><i
                                                        class="bi bi-person-plus me-2 text-success"></i> Đăng ký tài
                                                    khoản</a></li>
                                            <li>
                                                <hr class="dropdown-divider">
                                            </li>
                                            <li><a class="dropdown-item py-2"
                                                    href="${pageContext.request.contextPath}/forgot-password"><i
                                                        class="bi bi-question-circle me-2 text-warning"></i> Quên mật
                                                    khẩu</a></li>
                                        </ul>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <!-- Prominent White Cart Pill Button -->
                            <a href="${pageContext.request.contextPath}/cart"
                                class="action-item action-item-cart position-relative" title="Xem giỏ hàng">
                                <span class="position-relative d-inline-flex align-items-center me-1">
                                    <i class="bi bi-cart3 fs-6 text-danger"></i>
                                    <c:choose>
                                        <c:when
                                            test="${not empty sessionScope.cart && fn:length(sessionScope.cart) > 0}">
                                            <span class="action-badge">${fn:length(sessionScope.cart)}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="action-badge">0</span>
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                                <span class="cart-text">GIỎ HÀNG</span>
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <script>
                // Sticky Header Effect
                window.addEventListener('scroll', function () {
                    var mainNav = document.getElementById('mainNav');
                    if (mainNav) {
                        if (window.scrollY > 150) {
                            mainNav.classList.add('scrolled');
                        } else {
                            mainNav.classList.remove('scrolled');
                        }
                    }
                });

                // Version dropdown reliable toggle fallback
                document.addEventListener('DOMContentLoaded', function () {
                    var versionBtns = document.querySelectorAll('.theme-version-hub .theme-version-toggle-btn');
                    versionBtns.forEach(function (btn) {
                        btn.addEventListener('click', function (e) {
                            e.preventDefault();
                            e.stopPropagation();
                            var parent = this.closest('.dropdown');
                            if (parent) {
                                var menu = parent.querySelector('.theme-version-menu');
                                if (menu) {
                                    var isShown = menu.classList.contains('show');
                                    document.querySelectorAll('.theme-version-menu.show').forEach(function (m) {
                                        m.classList.remove('show');
                                    });
                                    if (!isShown) {
                                        menu.classList.add('show');
                                    }
                                }
                            }
                        });
                    });

                    document.addEventListener('click', function (e) {
                        if (!e.target.closest('.theme-version-hub')) {
                            document.querySelectorAll('.theme-version-menu.show').forEach(function (m) {
                                m.classList.remove('show');
                            });
                        }
                    });
                });
            </script>

            <c:if test="${empty requestScope.__SMASH_SCRIPTS_LOADED__}">
            <c:set var="__SMASH_SCRIPTS_LOADED__" value="true" scope="request" />
            <!-- ========================================================================= -->
            <!-- BỘ THƯ VIỆN JAVASCRIPT ĐẦY ĐỦ TOÀN HỆ THỐNG V2 (WEB1044 + NÂNG CAO + ADMIN) -->
            <!-- ========================================================================= -->
            <script src="${pageContext.request.contextPath}/assets/js/app-error.js"></script>
            <script src="${pageContext.request.contextPath}/js/models.js"></script>
            <script src="${pageContext.request.contextPath}/js/storage.js"></script>
            <script src="${pageContext.request.contextPath}/js/events.js"></script>
            <script src="${pageContext.request.contextPath}/js/data.js"></script>
            <script src="${pageContext.request.contextPath}/js/validator.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/vietnam-address.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/modern-experience.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
            <script src="${pageContext.request.contextPath}/js/render.js"></script>
            <script src="${pageContext.request.contextPath}/js/cart.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/cart-manager.js"></script>
            <script src="${pageContext.request.contextPath}/js/media.js"></script>
            <script src="${pageContext.request.contextPath}/js/slider.js"></script>
            <script src="${pageContext.request.contextPath}/js/products.js"></script>
            <script src="${pageContext.request.contextPath}/js/product-360-viewer.js"></script>
            <script src="${pageContext.request.contextPath}/js/countdown.js"></script>
            <script src="${pageContext.request.contextPath}/js/geolocation.js"></script>
            <script src="${pageContext.request.contextPath}/js/auth.js"></script>
            <script src="${pageContext.request.contextPath}/js/checkout.js"></script>
            <script src="${pageContext.request.contextPath}/js/detail.js"></script>
            <script src="${pageContext.request.contextPath}/js/compare.js"></script>
            <script src="${pageContext.request.contextPath}/js/warranty.js"></script>
            <script src="${pageContext.request.contextPath}/js/debt.js"></script>
            <script src="${pageContext.request.contextPath}/js/invoice.js"></script>
            <script src="${pageContext.request.contextPath}/js/network-guardian.js"></script>
            <script src="${pageContext.request.contextPath}/js/smart-search.js"></script>
            <script src="${pageContext.request.contextPath}/js/wishlist-compare.js"></script>
            <script src="${pageContext.request.contextPath}/js/customizer-racket.js"></script>
            <script src="${pageContext.request.contextPath}/js/booking-court.js"></script>
            <script src="${pageContext.request.contextPath}/js/admin-analytics.js"></script>
            <script src="${pageContext.request.contextPath}/js/admin-product-ops.js"></script>
            <script src="${pageContext.request.contextPath}/js/admin-order-ops.js"></script>
            <script src="${pageContext.request.contextPath}/js/admin.js"></script>
            <script src="${pageContext.request.contextPath}/js/main.js"></script>
            </c:if>

            <!-- SMASH AI COPILOT FLOATING COMPONENT (PERSISTENT FIXED BOTTOM-RIGHT) -->
            <jsp:include page="/views/layout/ai_copilot_v2.jsp" />