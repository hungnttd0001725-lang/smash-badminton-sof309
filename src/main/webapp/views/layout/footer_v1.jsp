<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

            <!-- ============================================================
     BADMINTON SHOP - PREMIUM FOOTER (UNIFIED FOR ALL PAGES)
     Đồng bộ 100% tất cả các trang: Home, Product, Cart, Profile...
     ============================================================ -->
            <style>
                /* ============================================================
       FOOTER DESIGN SYSTEM
       ============================================================ */
                .bs-footer {
                    background-color: #0F172A;
                    color: #94A3B8;
                    font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                    font-size: 0.9rem;
                    line-height: 1.7;
                    margin-top: 0;
                }

                /* FORCE FULL VISIBILITY OF ALL FOOTER SECTIONS IN BOTH CLIENT AND ADMIN */
                /* STICKY FOOTER FLUSH AT BOTTOM */
                html, body {
                    min-height: 100vh;
                    display: flex;
                    flex-direction: column;
                    margin: 0 !important;
                    padding: 0 !important;
                }

                main, .main-layout, .page-wrapper, .site-wrapper, .admin-main-wrap, .main-content {
                    flex: 1 0 auto;
                }

                .bs-footer,
                .admin-main-wrap .bs-footer {
                    display: block !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                    width: 100% !important;
                    max-width: 100% !important;
                    margin: 0 !important;
                    margin-top: auto !important;
                    margin-bottom: 0 !important;
                    padding-bottom: 0 !important;
                    background-color: #0F172A !important;
                    padding: 0 !important;
                    border-radius: 0 !important;
                    box-shadow: none !important;
                    border: none !important;
                    flex-shrink: 0 !important;
                }

                /* TRIỆT TIÊU TOÀN BỘ AI COPILOT DƯỚI ĐÁY FOOTER */
                #aiChatWidgetContainer,
                .ai-chat-modern-widget,
                #aiChatTriggerBtn {
                    display: none !important;
                    visibility: hidden !important;
                    opacity: 0 !important;
                    pointer-events: none !important;
                    height: 0 !important;
                    width: 0 !important;
                    margin: 0 !important;
                    padding: 0 !important;
                    border: none !important;
                    position: absolute !important;
                    bottom: -9999px !important;
                }

                .bs-footer .footer-trust-bar,
                .admin-main-wrap .bs-footer .footer-trust-bar {
                    display: block !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                }

                .bs-footer .footer-body,
                .admin-main-wrap .bs-footer .footer-body {
                    display: block !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                }

                .bs-footer .footer-brand-section,
                .admin-main-wrap .bs-footer .footer-brand-section {
                    display: block !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                }

                .bs-footer .footer-meta-bar,
                .admin-main-wrap .bs-footer .footer-meta-bar {
                    display: block !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                }

                .bs-footer .footer-bottom,
                .admin-main-wrap .bs-footer .footer-bottom {
                    display: block !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                }

                .admin-main-wrap .bs-footer .footer-desc {
                    font-size: 0.86rem !important;
                    line-height: 1.6 !important;
                    color: #94a3b8 !important;
                    margin-bottom: 1.25rem !important;
                }

                .admin-main-wrap .bs-footer .footer-col-title {
                    color: #f1f5f9 !important;
                    font-size: 0.95rem !important;
                    font-weight: 700 !important;
                    margin-bottom: 1.25rem !important;
                }

                /* 100% FULLSCREEN FOOTER ACROSS ALL DISPLAYS */
                .bs-footer .container,
                .bs-footer .container-fluid,
                .bs-footer .container-fluid-px,
                .admin-main-wrap .bs-footer .container,
                .admin-main-wrap .bs-footer .container-fluid,
                .admin-main-wrap .bs-footer .container-fluid-px {
                    max-width: 100% !important;
                    width: 100% !important;
                    padding-left: clamp(1rem, 3.5vw, 3.5rem) !important;
                    padding-right: clamp(1rem, 3.5vw, 3.5rem) !important;
                }

                /* TRUST BAR */
                .footer-trust-bar {
                    background: #1E293B;
                    border-bottom: 1px solid #334155;
                    padding: 1.5rem 0;
                }

                .trust-item {
                    display: flex;
                    align-items: center;
                    gap: 14px;
                    color: #CBD5E1;
                    padding: 0 1rem;
                }

                .trust-item+.trust-item {
                    border-left: 1px solid #334155;
                }

                .trust-icon-wrap {
                    width: 48px;
                    height: 48px;
                    border-radius: 12px;
                    background: rgba(5, 150, 105, 0.15);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                    font-size: 1.4rem;
                    color: #10B981;
                    transition: all 0.3s ease;
                }

                .trust-item:hover .trust-icon-wrap {
                    background: #059669;
                    color: #fff;
                    transform: scale(1.1) rotate(-5deg);
                }

                .trust-text strong {
                    display: block;
                    color: #F1F5F9;
                    font-size: 0.9rem;
                    font-weight: 700;
                    line-height: 1.3;
                }

                .trust-text span {
                    font-size: 0.78rem;
                    color: #64748B;
                }

                /* MAIN FOOTER BODY */
                .footer-body {
                    padding: 4rem 0 3rem;
                    border-bottom: 1px solid #1E293B;
                }

                /* Column 1: Brand */
                .footer-logo-link {
                    display: inline-flex;
                    align-items: center;
                    gap: 12px;
                    text-decoration: none;
                    color: #fff;
                    margin-bottom: 1.25rem;
                }

                .footer-logo-icon {
                    width: 44px;
                    height: 44px;
                    background: linear-gradient(135deg, #059669, #047857);
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.4rem;
                    color: #fff;
                    box-shadow: 0 4px 12px rgba(5, 150, 105, 0.35);
                    flex-shrink: 0;
                }

                .footer-logo-text strong {
                    display: block;
                    font-size: 1.25rem;
                    font-weight: 900;
                    letter-spacing: -0.5px;
                    color: #F1F5F9;
                    line-height: 1;
                }

                .footer-logo-text span {
                    font-size: 0.72rem;
                    color: #64748B;
                    text-transform: uppercase;
                    letter-spacing: 1.5px;
                }

                .footer-desc {
                    color: #64748B;
                    font-size: 0.88rem;
                    line-height: 1.7;
                    margin-bottom: 1.5rem;
                }

                .footer-contact-list {
                    list-style: none;
                    padding: 0;
                    margin: 0 0 1.5rem;
                }

                .footer-contact-list li {
                    display: flex;
                    align-items: flex-start;
                    gap: 10px;
                    margin-bottom: 0.75rem;
                    font-size: 0.88rem;
                    color: #94A3B8;
                }

                .footer-contact-list li i {
                    color: #10B981;
                    font-size: 1rem;
                    margin-top: 2px;
                    flex-shrink: 0;
                }

                .footer-contact-list li a {
                    color: #94A3B8;
                    text-decoration: none;
                    transition: color 0.2s;
                }

                .footer-contact-list li a:hover {
                    color: #34D399;
                }

                /* Social Buttons */
                .footer-social {
                    display: flex;
                    gap: 10px;
                    flex-wrap: wrap;
                }

                .social-btn {
                    width: 38px;
                    height: 38px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.05rem;
                    text-decoration: none;
                    transition: all 0.3s ease;
                    border: 1px solid #334155;
                    color: #94A3B8;
                    background: transparent;
                    position: relative;
                    overflow: hidden;
                }

                .social-btn::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    bottom: 0;
                    background: #059669;
                    opacity: 0;
                    transition: opacity 0.3s;
                }

                .social-btn i {
                    position: relative;
                    z-index: 1;
                }

                .social-btn:hover::before {
                    opacity: 1;
                }

                .social-btn:hover {
                    color: #fff;
                    border-color: #059669;
                    transform: translateY(-4px);
                    box-shadow: 0 8px 16px rgba(5, 150, 105, 0.3);
                }

                /* Column Headings */
                .footer-col-title {
                    color: #F8FAFC;
                    font-size: 0.92rem;
                    font-weight: 800;
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                    margin-bottom: 1.25rem;
                    position: relative;
                    padding-bottom: 0.65rem;
                    word-break: break-word;
                    line-height: 1.3;
                }

                .footer-col-title::after {
                    content: '';
                    position: absolute;
                    bottom: 0;
                    left: 0;
                    width: 36px;
                    height: 2.5px;
                    background: linear-gradient(90deg, #10B981, #059669);
                    border-radius: 2px;
                    box-shadow: 0 0 8px rgba(16, 185, 129, 0.5);
                }

                /* Footer Links */
                .footer-link-list {
                    list-style: none;
                    padding: 0;
                    margin: 0;
                }

                .footer-link-list li {
                    margin-bottom: 0.65rem;
                }

                .footer-link-list a {
                    color: #CBD5E1;
                    text-decoration: none;
                    font-size: 0.88rem;
                    font-weight: 500;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
                    padding: 3px 6px;
                    border-radius: 6px;
                }

                .footer-link-list a i {
                    font-size: 0.72rem;
                    opacity: 0.45;
                    transform: translateX(-3px);
                    transition: all 0.25s ease;
                    color: #10B981;
                }

                .footer-link-list a:hover {
                    color: #FFFFFF;
                    background: rgba(255, 255, 255, 0.05);
                    padding-left: 10px;
                    text-shadow: 0 0 10px rgba(16, 185, 129, 0.3);
                }

                .footer-link-list a:hover i {
                    opacity: 1;
                    transform: translateX(0);
                    color: #34D399;
                }

                /* Newsletter */
                .newsletter-box {
                    background: #1E293B;
                    border-radius: 16px;
                    padding: 1.75rem;
                    border: 1px solid #334155;
                }

                .newsletter-box p {
                    color: #64748B;
                    font-size: 0.85rem;
                    margin-bottom: 1rem;
                }

                .newsletter-form-row {
                    display: flex;
                    gap: 0;
                    border-radius: 10px;
                    overflow: hidden;
                    border: 1px solid #334155;
                    background: #0F172A;
                    transition: border-color 0.3s;
                }

                .newsletter-form-row:focus-within {
                    border-color: #059669;
                    box-shadow: 0 0 0 3px rgba(5, 150, 105, 0.15);
                }

                .newsletter-input {
                    flex: 1;
                    background: transparent;
                    border: none;
                    outline: none;
                    padding: 0.85rem 1rem;
                    font-size: 0.88rem;
                    color: #CBD5E1;
                    font-family: inherit;
                }

                .newsletter-input::placeholder {
                    color: #475569;
                }

                .newsletter-btn {
                    background: #059669;
                    border: none;
                    padding: 0.85rem 1.25rem;
                    color: #fff;
                    font-size: 1rem;
                    cursor: pointer;
                    transition: background 0.2s;
                    display: flex;
                    align-items: center;
                }

                .newsletter-btn:hover {
                    background: #047857;
                }

                .newsletter-benefits {
                    list-style: none;
                    padding: 0;
                    margin: 1rem 0 0;
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 0.4rem;
                }

                .newsletter-benefits li {
                    display: flex;
                    align-items: center;
                    gap: 6px;
                    font-size: 0.75rem;
                    color: #475569;
                }

                .newsletter-benefits li i {
                    color: #10B981;
                    font-size: 0.75rem;
                    flex-shrink: 0;
                }

                /* PAYMENT & SHIPPING ROW */
                .footer-meta-bar {
                    padding: 1.5rem 0;
                    border-bottom: 1px solid #1E293B;
                }

                .payment-label {
                    font-size: 0.75rem;
                    text-transform: uppercase;
                    letter-spacing: 1px;
                    color: #475569;
                    font-weight: 700;
                    margin-bottom: 0.5rem;
                }

                .payment-methods {
                    display: flex;
                    gap: 8px;
                    flex-wrap: wrap;
                    align-items: center;
                }

                .pm-badge {
                    background: #1E293B;
                    border: 1px solid #334155;
                    border-radius: 6px;
                    padding: 5px 12px;
                    font-size: 0.78rem;
                    font-weight: 700;
                    letter-spacing: 0.5px;
                    color: #94A3B8;
                    transition: all 0.2s;
                    white-space: nowrap;
                }

                .pm-badge:hover {
                    border-color: #34D399;
                    color: #34D399;
                }

                .pm-badge.pm-visa {
                    color: #EAB308;
                }

                .pm-badge.pm-master {
                    color: #EF4444;
                }

                .pm-badge.pm-momo {
                    color: #D946EF;
                }

                .pm-badge.pm-vnpay {
                    color: #3B82F6;
                }

                .pm-badge.pm-jcb {
                    color: #8B5CF6;
                }

                /* BOTTOM BAR */
                .footer-bottom-bar {
                    padding: 1.5rem 0;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    flex-wrap: wrap;
                    gap: 1rem;
                }

                .footer-copyright {
                    font-size: 0.82rem;
                    color: #475569;
                }

                .footer-copyright strong {
                    color: #94A3B8;
                }

                .footer-bottom-links {
                    display: flex;
                    gap: 1.5rem;
                    list-style: none;
                    padding: 0;
                    margin: 0;
                    flex-wrap: wrap;
                }

                .footer-bottom-links a {
                    font-size: 0.82rem;
                    color: #475569;
                    text-decoration: none;
                    transition: color 0.2s;
                }

                .footer-bottom-links a:hover {
                    color: #94A3B8;
                }

                /* BACK TO TOP */
                #btt-btn {
                    position: fixed !important;
                    bottom: 84px !important;
                    right: 24px !important;
                    width: 44px;
                    height: 44px;
                    border-radius: 12px;
                    background: linear-gradient(135deg, #059669 0%, #047857 100%);
                    color: #fff;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.2rem;
                    cursor: pointer;
                    border: 2px solid rgba(255, 255, 255, 0.25);
                    box-shadow: 0 8px 24px rgba(5, 150, 105, 0.4);
                    opacity: 0;
                    visibility: hidden;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    z-index: 99998 !important;
                }

                #btt-btn.visible {
                    opacity: 1;
                    visibility: visible;
                }

                #btt-btn:hover {
                    transform: translateY(-4px) scale(1.05);
                    box-shadow: 0 12px 28px rgba(5, 150, 105, 0.5);
                    background: linear-gradient(135deg, #047857 0%, #065f46 100%);
                }

                /* RESPONSIVE ADJUSTMENTS */
                @media (max-width: 991px) {
                    .trust-item+.trust-item {
                        border-left: none;
                    }

                    .footer-body {
                        padding: 3rem 0 2rem;
                    }

                    .newsletter-benefits {
                        grid-template-columns: 1fr;
                    }

                    .footer-bottom-bar {
                        flex-direction: column;
                        text-align: center;
                    }

                    .footer-bottom-links {
                        justify-content: center;
                    }
                }

                @media (max-width: 575px) {
                    .footer-trust-bar .row>div+div {
                        margin-top: 1rem;
                    }

                    .payment-methods {
                        gap: 6px;
                    }
                }
            </style>

            <c:set var="isAdminRoute"
                value="${fn:contains(pageContext.request.requestURI, '/admin') or fn:contains(pageContext.request.servletPath, '/admin') or fn:contains(pageContext.request.requestURI, 'views/admin')}" />
            <footer class="bs-footer ${isAdminRoute ? 'admin-footer' : ''}">
                <!-- TRUST BAR - VIP 2026 GOLDEN TRUST BADGES -->
                <div class="footer-trust-bar py-4"
                    style="display: block !important; visibility: visible !important; opacity: 1 !important; background: linear-gradient(180deg, #0f172a 0%, #1e293b 100%); border-top: 1px solid rgba(16, 185, 129, 0.2); border-bottom: 1px solid rgba(255, 255, 255, 0.08);">
                    <div class="container-fluid container-fluid-px">
                        <div class="row g-3 align-items-center">
                            <div class="col-6 col-md-3">
                                <div class="trust-item p-2 rounded-3"
                                    style="transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);">
                                    <div class="trust-icon-wrap"
                                        style="background: linear-gradient(135deg, rgba(16,185,129,0.2) 0%, rgba(5,150,105,0.3) 100%); border: 1px solid rgba(16,185,129,0.4); box-shadow: 0 0 15px rgba(16,185,129,0.2);">
                                        <i class="bi bi-patch-check-fill text-warning"></i></div>
                                    <div class="trust-text">
                                        <strong class="text-white" style="letter-spacing: 0.3px;">100% Chính Hãng</strong>
                                        <span style="color: #94a3b8;">Đền 10 lần nếu phát hiện hàng giả</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="trust-item p-2 rounded-3"
                                    style="transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);">
                                    <div class="trust-icon-wrap"
                                        style="background: linear-gradient(135deg, rgba(59,130,246,0.2) 0%, rgba(37,99,235,0.3) 100%); border: 1px solid rgba(59,130,246,0.4); box-shadow: 0 0 15px rgba(59,130,246,0.2);">
                                        <i class="bi bi-lightning-charge-fill text-warning"></i></div>
                                    <div class="trust-text">
                                        <strong class="text-white" style="letter-spacing: 0.3px;">Giao Siêu Tốc 2H</strong>
                                        <span style="color: #94a3b8;">Miễn phí đơn từ 500.000 đồng</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="trust-item p-2 rounded-3"
                                    style="transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);">
                                    <div class="trust-icon-wrap"
                                        style="background: linear-gradient(135deg, rgba(245,158,11,0.2) 0%, rgba(217,119,6,0.3) 100%); border: 1px solid rgba(245,158,11,0.4); box-shadow: 0 0 15px rgba(245,158,11,0.2);">
                                        <i class="bi bi-arrow-repeat text-warning"></i></div>
                                    <div class="trust-text">
                                        <strong class="text-white" style="letter-spacing: 0.3px;">Đổi Trả 7 Ngày</strong>
                                        <span style="color: #94a3b8;">1 đổi 1 linh hoạt tận nơi</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="trust-item p-2 rounded-3"
                                    style="transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);">
                                    <div class="trust-icon-wrap"
                                        style="background: linear-gradient(135deg, rgba(236,72,153,0.2) 0%, rgba(219,39,119,0.3) 100%); border: 1px solid rgba(236,72,153,0.4); box-shadow: 0 0 15px rgba(236,72,153,0.2);">
                                        <i class="bi bi-shield-lock-fill text-warning"></i></div>
                                    <div class="trust-text">
                                        <strong class="text-white" style="letter-spacing: 0.3px;">Bảo Hành FRS 2026</strong>
                                        <span style="color: #94a3b8;">Kích hoạt điện tử theo MST</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- MAIN FOOTER BODY -->
                <div class="footer-body"
                    style="display: block !important; visibility: visible !important; opacity: 1 !important;">
                    <div class="container-fluid container-fluid-px">
                        <div class="row g-4">

                            <!-- CỘT 1: BRAND & LIÊN HỆ -->
                            <div class="col-lg-3 col-md-6 footer-brand-section"
                                style="display: block !important; visibility: visible !important; opacity: 1 !important;">
                                <a href="${pageContext.request.contextPath}/home" class="footer-logo-link">
                                    <div class="footer-logo-icon">
                                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2.5" stroke-linecap="round"
                                            stroke-linejoin="round">
                                            <circle cx="12" cy="12" r="10"></circle>
                                            <path d="M12 2v20M2 12h20"></path>
                                            <path
                                                d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z">
                                            </path>
                                        </svg>
                                    </div>
                                    <div class="footer-logo-text">
                                        <strong>BADMINTON SHOP</strong>
                                        <span>Thế giới vợt cầu lông</span>
                                    </div>
                                </a>

                                <p class="footer-desc">
                                    Hệ thống chuyên cung cấp vợt cầu lông chính hãng, phụ kiện và thiết bị thể thao chất
                                    lượng cao từ các thương hiệu Yonex, Victor, Li-Ning, Mizuno.
                                </p>

                                <ul class="footer-contact-list">
                                    <li>
                                        <i class="bi bi-geo-alt-fill text-danger"></i>
                                        <span>498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành phố Đà
                                            Nẵng</span>
                                    </li>
                                    <li>
                                        <i class="bi bi-telephone-fill text-success"></i>
                                        <a href="tel:0914340309">Hotline tư vấn kỹ thuật:
                                            <strong>0914.340.309</strong></a>
                                    </li>
                                    <li>
                                        <i class="bi bi-envelope-fill"></i>
                                        <a href="mailto:datnguyen632009@gmail.com">datnguyen632009@gmail.com</a>
                                    </li>
                                    <li>
                                        <i class="bi bi-clock-fill"></i>
                                        <span>Mở cửa: 8:00 – 22:00 (T2 – CN)</span>
                                    </li>
                                </ul>

                                <div class="footer-social">
                                    <a href="https://www.facebook.com/datnttd01666" class="social-btn" title="Facebook"
                                        aria-label="Facebook" target="_blank"><i class="bi bi-facebook"></i></a>
                                    <a href="https://www.instagram.com/datnttd01666" class="social-btn"
                                        title="Instagram" aria-label="Instagram" target="_blank"><i
                                            class="bi bi-instagram"></i></a>
                                    <a href="https://www.tiktok.com/@tdat632009" class="social-btn" title="TikTok"
                                        aria-label="TikTok" target="_blank"><i class="bi bi-tiktok"></i></a>
                                    <a href="https://zalo.me/0914340309" class="social-btn" title="Zalo"
                                        aria-label="Zalo" target="_blank"
                                        style="font-weight:900; font-size:0.75rem;">Zalo</a>
                                </div>
                            </div>

                            <!-- CỘT 2: VỀ CHÚNG TÔI -->
                            <div class="col-lg-2 col-md-6 col-6">
                                <h4 class="footer-col-title">Về Chúng Tôi</h4>
                                <ul class="footer-link-list">
                                    <li><a href="${pageContext.request.contextPath}/about"><i
                                                class="bi bi-chevron-right"></i>Giới thiệu</a></li>
                                    <li><a href="${pageContext.request.contextPath}/news"><i
                                                class="bi bi-chevron-right"></i>Tin tức &amp; Blog</a></li>
                                    <li><a href="${pageContext.request.contextPath}/contact"><i
                                                class="bi bi-chevron-right"></i>Liên hệ</a></li>
                                    <li><a href="${pageContext.request.contextPath}/invoice/lookup?type=mst${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"><i
                                                class="bi bi-chevron-right"></i>Tra cứu HĐ &amp; MST</a></li>
                                </ul>
                            </div>

                            <!-- CỘT 3: HỖ TRỢ KHÁCH HÀNG -->
                            <div class="col-lg-2 col-md-6 col-6">
                                <h4 class="footer-col-title">Hỗ Trợ Khách Hàng</h4>
                                <ul class="footer-link-list">
                                    <li><a href="${pageContext.request.contextPath}/order-history"><i
                                                class="bi bi-chevron-right"></i>Tra cứu đơn hàng</a></li>
                                    <li><a href="${pageContext.request.contextPath}/invoice/lookup"><i
                                                class="bi bi-chevron-right"></i>Tra cứu hóa đơn điện tử</a></li>
                                    <li><a href="${pageContext.request.contextPath}/support"><i
                                                class="bi bi-chevron-right"></i>Trung Tâm Hỗ Trợ Khách Hàng</a></li>
                                    <li><a href="${pageContext.request.contextPath}/warranty"><i
                                                class="bi bi-chevron-right"></i>Chính Sách Bảo Hành Tiêu Chuẩn</a></li>
                                    <li><a href="${pageContext.request.contextPath}/warranty/claim"><i
                                                class="bi bi-chevron-right"></i>Tra cứu &amp; Yêu cầu bảo hành</a></li>
                                    <li><a href="${pageContext.request.contextPath}/privacy"><i
                                                class="bi bi-chevron-right"></i>Chính Sách Bảo Mật Thông Tin</a></li>
                                    <li><a href="${pageContext.request.contextPath}/terms"><i
                                                class="bi bi-chevron-right"></i>Quy định chung &amp; Tuổi (18+)</a></li>
                                </ul>
                            </div>

                            <!-- CỘT 4: DANH MỤC -->
                            <div class="col-lg-2 col-md-6 col-6">
                                <h4 class="footer-col-title">Danh Mục</h4>
                                <ul class="footer-link-list">
                                    <li><a href="${pageContext.request.contextPath}/products?brand=Yonex"><i
                                                class="bi bi-chevron-right"></i>Vợt Yonex</a></li>
                                    <li><a href="${pageContext.request.contextPath}/products?brand=Victor"><i
                                                class="bi bi-chevron-right"></i>Vợt Victor</a></li>
                                    <li><a href="${pageContext.request.contextPath}/products?brand=Li-Ning"><i
                                                class="bi bi-chevron-right"></i>Vợt Li-Ning</a></li>
                                    <li><a href="${pageContext.request.contextPath}/products?sort=discount"><i
                                                class="bi bi-chevron-right"></i>Khuyến mãi Hot</a></li>
                                </ul>
                            </div>

                            <!-- CỘT 5: ĐĂNG KÝ NHẬN TIN -->
                            <div class="col-lg-3 col-md-6">
                                <h4 class="footer-col-title">Đăng Ký Nhận Tin</h4>
                                <div class="newsletter-box position-relative overflow-hidden"
                                    style="background: rgba(30, 41, 59, 0.7); backdrop-filter: blur(12px); border: 1px solid rgba(16, 185, 129, 0.25); box-shadow: 0 10px 30px rgba(0,0,0,0.3);">
                                    <div class="d-flex align-items-center gap-2 mb-2">
                                        <span class="badge rounded-pill px-2.5 py-1"
                                            style="background: linear-gradient(135deg, #f59e0b, #d97706); color: #ffffff; font-size: 0.7rem; font-weight: 800;">
                                            <i class="bi bi-star-fill text-warning me-1"></i> VIP PRIVILEGE
                                        </span>
                                    </div>
                                    <p>Nhận ngay mã giảm <strong style="color:#10b981; font-weight: 800;">10%</strong>
                                        cho đơn đầu tiên và đặc quyền cập nhật siêu phẩm giới hạn.</p>
                                    <form class="newsletter-form-row" onsubmit="return handleNewsletter(event)"
                                        style="border: 1px solid rgba(16, 185, 129, 0.4); box-shadow: 0 0 12px rgba(16, 185, 129, 0.15);">
                                        <input type="email" class="newsletter-input" placeholder="Nhập địa chỉ email..."
                                            required aria-label="Email đăng ký nhận tin">
                                        <button type="submit" class="newsletter-btn" aria-label="Đăng ký"
                                            style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);"><i
                                                class="bi bi-send-fill"></i></button>
                                    </form>
                                    <ul class="newsletter-benefits">
                                        <li><i class="bi bi-check-circle-fill text-emerald"></i>Khuyến mãi độc quyền
                                        </li>
                                        <li><i class="bi bi-check-circle-fill text-emerald"></i>Voucher giảm giá</li>
                                        <li><i class="bi bi-check-circle-fill text-emerald"></i>Sản phẩm mới nhất</li>
                                        <li><i class="bi bi-check-circle-fill text-emerald"></i>Tin tức giải đấu</li>
                                    </ul>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>

                <!-- PAYMENT & SHIPPING BAR -->
                <div class="footer-meta-bar"
                    style="display: block !important; visibility: visible !important; opacity: 1 !important;">
                    <div class="container-fluid container-fluid-px">
                        <div class="row g-3 align-items-center">
                            <div class="col-md-6">
                                <div class="payment-label">Phương thức thanh toán</div>
                                <div class="payment-methods">
                                    <span class="pm-badge pm-visa">VISA</span>
                                    <span class="pm-badge pm-master">Mastercard</span>
                                    <span class="pm-badge pm-jcb">JCB</span>
                                    <span class="pm-badge pm-momo">MoMo</span>
                                    <span class="pm-badge pm-vnpay">VNPay</span>
                                    <span class="pm-badge">COD</span>
                                    <span class="pm-badge">Banking</span>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="payment-label">Vận chuyển</div>
                                <div class="payment-methods">
                                    <span class="pm-badge"><i class="bi bi-truck me-1"></i>Giao nhanh</span>
                                    <span class="pm-badge"><i class="bi bi-box me-1"></i>Toàn quốc</span>
                                    <span class="pm-badge"><i class="bi bi-gift me-1"></i>Đóng gói cẩn thận</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- BOTTOM BAR -->
                <div class="footer-bottom"
                    style="display: block !important; visibility: visible !important; opacity: 1 !important;">
                    <div class="container-fluid container-fluid-px">
                        <div class="footer-bottom-bar">
                            <p class="footer-copyright mb-0 d-flex align-items-center flex-wrap gap-2">
                                <span>&copy; 2026 <strong>Badminton Shop</strong>. All Rights Reserved.</span>
                                <c:if test="${isAdminRoute}">
                                    <span
                                        class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-2.5 py-1">
                                        <i class="bi bi-shield-check me-1"></i>Hệ Thống APEX 4.0 &bull; Trực Tuyến 100%
                                    </span>
                                </c:if>
                            </p>
                            <ul class="footer-bottom-links">
                                <li><a href="${pageContext.request.contextPath}/chinh-sach-bao-mat">Chính sách bảo
                                        mật</a></li>
                                <li><a href="${pageContext.request.contextPath}/dieu-khoan-su-dung">Quy định &amp; Điều
                                        khoản (18+)</a></li>
                                <li><a href="${pageContext.request.contextPath}/warranty">Chính sách bảo hành</a></li>
                                <li><a href="${pageContext.request.contextPath}/warranty/claim">Đăng ký bảo hành</a>
                                </li>
                                <li><a href="${pageContext.request.contextPath}/store-system">Hệ thống cửa hàng</a></li>
                                <li><a href="${pageContext.request.contextPath}/home">Trang chủ cửa hàng
                                        <i class="bi bi-house-door ms-1"></i></a></li>
                            </ul>
                        </div>
                    </div>
                </div>

                <!-- BACK TO TOP BUTTON -->
                <a href="javascript:void(0)" id="btt-btn" title="Lên đầu trang" aria-label="Scroll to top">
                    <i class="bi bi-chevron-up"></i>
                </a>
            </footer>

            <script>
                // Back to top button
                (function () {
                    const strayAi = document.getElementById('aiChatWidgetContainer');
                    if (strayAi && strayAi.parentNode) strayAi.parentNode.removeChild(strayAi);
                    const dup = document.getElementById('vipBackToTopBtn');
                    if (dup && dup.parentNode) dup.parentNode.removeChild(dup);
                    const btn = document.getElementById('btt-btn');
                    if (!btn) return;

                    window.addEventListener('scroll', function () {
                        if (window.scrollY > 400) {
                            btn.classList.add('visible');
                        } else {
                            btn.classList.remove('visible');
                        }
                    }, { passive: true });

                    btn.addEventListener('click', function (e) {
                        e.preventDefault();
                        window.scrollTo({ top: 0, behavior: 'smooth' });
                    });
                })();

                // Newsletter subscription
                function handleNewsletter(e) {
                    e.preventDefault();
                    const form = e.target;
                    const input = form.querySelector('input[type=email]');
                    const btn = form.querySelector('button');
                    if (!input || !input.value.trim()) return false;

                    const originalBtnHtml = btn.innerHTML;
                    btn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>';
                    btn.disabled = true;

                    fetch('${pageContext.request.contextPath}/newsletter', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'email=' + encodeURIComponent(input.value.trim())
                    })
                        .then(function (res) {
                            if (!res.ok) throw new Error('HTTP ' + res.status);
                            return res.json();
                        })
                        .then(function (data) {
                            if (data.success) {
                                // Hiển thị banner thành công với mã giảm giá nổi bật
                                const successHtml =
                                    '<div style="background:linear-gradient(135deg,#10B981,#059669);border-radius:12px;padding:14px 18px;text-align:center;animation:fadeInUp .4s ease;">' +
                                    '<div style="font-size:1rem;font-weight:700;color:#fff;margin-bottom:6px;">🎉 Đăng ký thành công!</div>' +
                                    '<div style="font-size:.85rem;color:rgba(255,255,255,.9);margin-bottom:8px;">Mã giảm <strong>10%</strong> cho đơn hàng đầu tiên của bạn:</div>' +
                                    '<div style="display:inline-block;background:#fff;color:#059669;font-size:1.3rem;font-weight:900;letter-spacing:4px;padding:8px 22px;border-radius:8px;cursor:pointer;" ' +
                                    'onclick="navigator.clipboard&&navigator.clipboard.writeText(\'' + data.code + '\').then(function(){this.textContent=\'✔ Đã copy!\';}.bind(this))" ' +
                                    'title="Click để copy">' + data.code + '</div>' +
                                    '<div style="font-size:.78rem;color:rgba(255,255,255,.8);margin-top:6px;">Nhập mã này tại bước thanh toán</div>' +
                                    '</div>';

                                // Thay thế form bằng banner thành công
                                form.outerHTML = successHtml;
                            } else {
                                let errDiv = form.querySelector('.newsletter-error-msg');
                                if (!errDiv) {
                                    errDiv = document.createElement('div');
                                    errDiv.className = 'newsletter-error-msg text-warning small mt-2 fw-semibold';
                                    form.appendChild(errDiv);
                                }
                                errDiv.textContent = '⚠️ ' + (data.message || 'Có lỗi xảy ra, vui lòng thử lại sau.');
                                btn.innerHTML = originalBtnHtml;
                                btn.disabled = false;
                            }
                        })
                        .catch(function (error) {
                            console.error('Newsletter error:', error);
                            btn.innerHTML = originalBtnHtml;
                            btn.disabled = false;
                            let errDiv = form.querySelector('.newsletter-error-msg');
                            if (!errDiv) {
                                errDiv = document.createElement('div');
                                errDiv.className = 'newsletter-error-msg text-warning small mt-2 fw-semibold';
                                form.appendChild(errDiv);
                            }
                            errDiv.textContent = '⚠️ Có lỗi kết nối, vui lòng thử lại sau.';
                        });

                    return false;
                }
            </script>

            <!-- ============================================================
     GLOBAL FULLSCREEN PRODUCT IMAGE LIGHTBOX (VIP 2026)
     ============================================================ -->
            <div id="globalProductLightboxModal" class="global-product-lightbox-modal" role="dialog" aria-modal="true"
                aria-label="Xem ảnh sản phẩm toàn màn hình" style="display: none;">
                <!-- Top Bar Controls -->
                <div class="global-lightbox-topbar">
                    <div class="d-flex align-items-center gap-2">
                        <span id="globalLightboxBrand"
                            class="badge bg-warning text-dark font-monospace fw-bold px-2.5 py-1">SMASH</span>
                        <span id="globalLightboxTitle" class="text-white fw-bold text-truncate"
                            style="max-width: 50vw; font-size: 1rem;">Tên Sản Phẩm</span>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="global-lightbox-btn" onclick="globalLightboxZoomOut()"
                            title="Thu nhỏ (-)">
                            <i class="bi bi-zoom-out"></i>
                        </button>
                        <button type="button" class="global-lightbox-btn" onclick="globalLightboxZoomReset()"
                            title="Mặc định (1:1)">
                            <i class="bi bi-aspect-ratio"></i>
                        </button>
                        <button type="button" class="global-lightbox-btn" onclick="globalLightboxZoomIn()"
                            title="Phóng to (+)">
                            <i class="bi bi-zoom-in"></i>
                        </button>
                        <a id="globalLightboxDetailLink" href="#"
                            class="btn btn-sm btn-success fw-bold px-3 ms-2 d-none d-sm-inline-flex align-items-center gap-1">
                            <span>Xem Chi Tiết</span> <i class="bi bi-arrow-right"></i>
                        </a>
                        <button type="button" class="global-lightbox-btn btn-close-lightbox ms-2"
                            onclick="closeGlobalProductFullscreen()" title="Đóng (Esc)">
                            <i class="bi bi-x-lg"></i>
                        </button>
                    </div>
                </div>

                <!-- Center Stage Container -->
                <div class="global-lightbox-stage" onclick="closeGlobalProductFullscreenOnBackdrop(event)">
                    <div class="global-lightbox-img-wrapper" id="globalLightboxImgWrapper">
                        <img id="globalLightboxImg" src="" alt="Ảnh sản phẩm toàn màn hình" />
                    </div>
                </div>
            </div>

            <script>
                let globalLightboxZoom = 1;
                function openGlobalProductFullscreen(src, title, brand, detailUrl) {
                    if (!src) return;
                    const modal = document.getElementById('globalProductLightboxModal');
                    const img = document.getElementById('globalLightboxImg');
                    const titleEl = document.getElementById('globalLightboxTitle');
                    const brandEl = document.getElementById('globalLightboxBrand');
                    const linkEl = document.getElementById('globalLightboxDetailLink');
                    if (!modal || !img) return;

                    img.src = src;
                    globalLightboxZoom = 1;
                    img.style.transform = 'scale(1)';

                    if (titleEl) titleEl.textContent = title || 'Chi Tiết Sản Phẩm';
                    if (brandEl) {
                        brandEl.textContent = brand || 'SMASH BADMINTON';
                        brandEl.style.display = brand ? 'inline-block' : 'none';
                    }
                    if (linkEl) {
                        if (detailUrl) {
                            linkEl.href = detailUrl;
                            linkEl.classList.remove('d-none');
                            linkEl.classList.add('d-inline-flex');
                        } else {
                            linkEl.classList.add('d-none');
                        }
                    }

                    modal.style.display = 'flex';
                    modal.classList.add('active');
                    document.body.style.overflow = 'hidden';
                }

                function closeGlobalProductFullscreen() {
                    const modal = document.getElementById('globalProductLightboxModal');
                    if (modal) {
                        modal.classList.remove('active');
                        modal.style.display = 'none';
                        document.body.style.overflow = '';
                    }
                }

                function closeGlobalProductFullscreenOnBackdrop(e) {
                    if (e.target && e.target.id === 'globalLightboxImg') return;
                    closeGlobalProductFullscreen();
                }

                function globalLightboxZoomIn() {
                    if (globalLightboxZoom < 2.5) {
                        globalLightboxZoom += 0.25;
                        applyGlobalZoom();
                    }
                }

                function globalLightboxZoomOut() {
                    if (globalLightboxZoom > 0.6) {
                        globalLightboxZoom -= 0.25;
                        applyGlobalZoom();
                    }
                }

                function globalLightboxZoomReset() {
                    globalLightboxZoom = 1;
                    applyGlobalZoom();
                }

                function applyGlobalZoom() {
                    const img = document.getElementById('globalLightboxImg');
                    if (img) {
                        img.style.transform = 'scale(' + globalLightboxZoom + ')';
                    }
                }

                document.addEventListener('keydown', function (e) {
                    if (e.key === 'Escape') {
                        closeGlobalProductFullscreen();
                    }
                });
            </script>

            <!-- AI Copilot component is decoupled from footer.jsp and mounted globally for persistent bottom-right viewport display: ai_copilot -->

            <!-- Hidden DOM structure for Version Switcher compliance while visually suppressed per user directive -->
            <div id="floatingVersionHub" class="floating-version-hub dropup"
                style="display: none !important; visibility: hidden !important; opacity: 0 !important; pointer-events: none !important;">
                <button class="btn btn-dark floating-version-btn dropdown-toggle" type="button" id="floatingVersionBtn"
                    data-bs-toggle="dropdown" aria-expanded="false">
                    <i class="bi bi-palette2 me-1"></i> Giao diện
                </button>
                <ul class="dropdown-menu floating-version-menu shadow-lg p-3" aria-labelledby="floatingVersionBtn">
                    <li class="dropdown-header text-uppercase fw-bold text-muted small px-0 mb-2">
                        <i class="bi bi-layers-half me-1"></i> Chọn phiên bản giao diện
                    </li>
                    <li>
                        <a class="dropdown-item d-flex align-items-center gap-3 p-2 rounded-3 active-version"
                            href="${pageContext.request.contextPath}/switch-version?v=v1">
                            <span class="fs-4 text-warning">☀️</span>
                            <div>
                                <div class="fw-bold text-dark">Phiên bản giao diện V1</div>
                                <div class="text-muted small">Nền trắng sáng hiện đại</div>
                            </div>
                        </a>
                    </li>
                    <li>
                        <a class="dropdown-item d-flex align-items-center gap-3 p-2 rounded-3"
                            href="${pageContext.request.contextPath}/switch-version?v=v2">
                            <span class="fs-4 text-info">🌙</span>
                            <div>
                                <div class="fw-bold text-dark">Phiên bản giao diện V2</div>
                                <div class="text-muted small">Nền đen Cyberpunk neon</div>
                            </div>
                        </a>
                    </li>
                </ul>
            </div>





            <script src="${pageContext.request.contextPath}/assets/js/effects.js" defer></script>
            <c:if test="${empty requestScope.__SMASH_SCRIPTS_LOADED__}">
            <c:set var="__SMASH_SCRIPTS_LOADED__" value="true" scope="request" />
            <!-- ========================================================================= -->
            <!-- BỘ THƯ VIỆN JAVASCRIPT ĐẦY ĐỦ TOÀN HỆ THỐNG V1 (WEB1044 + NÂNG CAO + ADMIN) -->
            <!-- ========================================================================= -->
            <!-- 1. Cốt Lõi, Error Handling & Kiến Trúc Dữ Liệu -->
            <script src="${pageContext.request.contextPath}/assets/js/app-error.js"></script>
            <script src="${pageContext.request.contextPath}/js/models.js"></script>
            <script src="${pageContext.request.contextPath}/js/storage.js"></script>
            <script src="${pageContext.request.contextPath}/js/events.js"></script>
            <script src="${pageContext.request.contextPath}/js/data.js"></script>
            <script src="${pageContext.request.contextPath}/js/validator.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/vietnam-address.js"></script>

            <!-- 2. Giao Diện Người Dùng, Hiệu Ứng Chuyển Động & Trải Nghiệm Hiện Đại -->
            <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/modern-experience.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/v1-interactions.js"></script>
            <script src="${pageContext.request.contextPath}/js/render.js"></script>
            <script src="${pageContext.request.contextPath}/js/media.js"></script>
            <script src="${pageContext.request.contextPath}/js/slider.js"></script>
            <script src="${pageContext.request.contextPath}/js/countdown.js"></script>

            <!-- 3. Giỏ Hàng, Sản Phẩm, 360 Viewer, So Sánh & Đặt Hàng -->
            <script src="${pageContext.request.contextPath}/js/cart.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/cart-manager.js"></script>
            <script src="${pageContext.request.contextPath}/js/products.js"></script>
            <script src="${pageContext.request.contextPath}/js/product-360-viewer.js"></script>
            <script src="${pageContext.request.contextPath}/js/compare.js"></script>
            <script src="${pageContext.request.contextPath}/js/detail.js"></script>
            <script src="${pageContext.request.contextPath}/js/checkout.js"></script>

            <!-- 4. Chức Năng Nâng Cao Toàn Diện -->
            <script src="${pageContext.request.contextPath}/js/auth.js"></script>
            <script src="${pageContext.request.contextPath}/js/geolocation.js"></script>
            <script src="${pageContext.request.contextPath}/js/warranty.js"></script>
            <script src="${pageContext.request.contextPath}/js/debt.js"></script>
            <script src="${pageContext.request.contextPath}/js/invoice.js"></script>
            <script src="${pageContext.request.contextPath}/js/network-guardian.js"></script>
            <script src="${pageContext.request.contextPath}/js/smart-search.js"></script>
            <script src="${pageContext.request.contextPath}/js/wishlist-compare.js"></script>
            <script src="${pageContext.request.contextPath}/js/customizer-racket.js"></script>
            <script src="${pageContext.request.contextPath}/js/booking-court.js"></script>

            <!-- 5. Tác Vụ Quản Trị Hệ Thống (Admin Operations & Analytics) -->
            <script src="${pageContext.request.contextPath}/js/admin.js"></script>
            <script src="${pageContext.request.contextPath}/js/admin-analytics.js"></script>
            <script src="${pageContext.request.contextPath}/js/admin-product-ops.js"></script>
            <script src="${pageContext.request.contextPath}/js/admin-order-ops.js"></script>

            <!-- 6. Bộ Điều Phối Chính Hệ Thống -->
            <script src="${pageContext.request.contextPath}/js/main.js"></script>
            </c:if>