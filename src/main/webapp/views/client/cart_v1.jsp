<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Giỏ Hàng Của Bạn | Badminton Shop 2026</title>
                    <link rel="icon" type="image/svg+xml"
                        href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">

                    <!-- Bootstrap 5.3.3 & Icons -->
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

                    <!-- Custom CSS -->
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
                    <link rel="stylesheet"
                        href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20261013_crystal_clear">
                    <link rel="stylesheet"
                        href="${pageContext.request.contextPath}/assets/css/modern-experience.css?v=20261013">

                    <style>
                        :root {
                            --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 100%);
                            --accent-gradient: linear-gradient(135deg, #10b981 0%, #059669 100%);
                            --primary-color: #059669;
                            --bg-body: #f8fafc;
                            --surface-color: #ffffff;
                            --border-color: #f1f5f9;
                            --border-strong: #e2e8f0;
                            --text-main: #0f172a;
                            --text-muted: #64748b;
                            --radius-xl: 24px;
                            --radius-lg: 18px;
                            --radius-md: 12px;
                            --radius-sm: 8px;
                            --shadow-subtle: 0 10px 30px -5px rgba(15, 23, 42, 0.05);
                            --shadow-hover: 0 20px 35px -10px rgba(5, 150, 105, 0.15);
                        }

                        [data-theme="dark"] {
                            --bg-body: #0b1120;
                            --surface-color: #1e293b;
                            --border-color: rgba(255, 255, 255, 0.06);
                            --border-strong: rgba(255, 255, 255, 0.1);
                            --text-main: #f8fafc;
                            --text-muted: #94a3b8;
                        }

                        body {
                            background-color: var(--bg-body);
                            color: var(--text-main);
                            font-family: 'Inter', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                            letter-spacing: -0.01em;
                            -webkit-font-smoothing: antialiased;
                        }

                        .premium-card {
                            background: var(--surface-color);
                            border-radius: var(--radius-lg);
                            box-shadow: var(--shadow-subtle);
                            border: 1px solid var(--border-strong);
                            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                        }

                        .sticky-sidebar {
                            position: sticky;
                            top: 16px;
                            margin-top: 0;
                        }

                        /* Product Image Wrapper: Nền trắng làm nổi bật sản phẩm */
                        .cart-img-box {
                            width: 92px;
                            height: 92px;
                            border-radius: var(--radius-md);
                            border: 2px solid #ffffff !important;
                            background: #ffffff !important;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            overflow: hidden;
                            position: relative;
                            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.25) !important;
                            flex-shrink: 0;
                            padding: 6px;
                        }

                        [data-theme="dark"] .cart-img-box {
                            background: #ffffff !important;
                            border-color: #ffffff !important;
                        }

                        .cart-img-box img {
                            width: 100%;
                            height: 100%;
                            object-fit: contain;
                            padding: 4px;
                            filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.12));
                            transition: transform 0.35s cubic-bezier(0.16, 1, 0.3, 1);
                        }

                        .cart-table-row:hover .cart-img-box img {
                            transform: scale(1.08);
                        }

                        /* Fallback Vector Racket Graphic */
                        .racket-fallback-badge {
                            width: 100%;
                            height: 100%;
                            display: flex;
                            flex-direction: column;
                            align-items: center;
                            justify-content: center;
                            background: linear-gradient(135deg, rgba(16, 185, 129, 0.1), rgba(5, 150, 105, 0.15));
                            color: #059669;
                            padding: 4px;
                            text-align: center;
                        }

                        .racket-fallback-badge svg {
                            width: 36px;
                            height: 36px;
                            stroke: currentColor;
                            fill: none;
                            stroke-width: 2;
                            margin-bottom: 2px;
                        }

                        /* Product Details in Cart: Hiển thị tên sản phẩm rõ nét */
                        .cart-product-title {
                            font-size: 1.05rem;
                            font-weight: 800;
                            color: #0f172a;
                            text-decoration: none;
                            line-height: 1.35;
                            transition: color 0.2s ease;
                            display: -webkit-box;
                            -webkit-line-clamp: 2;
                            line-clamp: 2;
                            -webkit-box-orient: vertical;
                            overflow: hidden;
                        }

                        [data-theme="dark"] .cart-product-title {
                            color: #ffffff !important;
                            text-shadow: 0 1px 3px rgba(0, 0, 0, 0.8) !important;
                        }

                        .cart-product-title:hover {
                            color: #10b981 !important;
                        }

                        /* Floating Toast Thông Báo Thêm Giỏ Hàng 5 Giây */
                        .cart-floating-toast-5s {
                            position: fixed;
                            top: 24px;
                            right: 24px;
                            z-index: 999999;
                            background: rgba(11, 19, 43, 0.96);
                            border: 1.5px solid #10b981;
                            border-radius: 18px;
                            padding: 1.15rem 1.4rem 0.85rem;
                            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.7), 0 0 25px rgba(16, 185, 129, 0.4);
                            backdrop-filter: blur(16px);
                            color: #ffffff;
                            min-width: 360px;
                            max-width: 500px;
                            animation: slideInToast 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                        }

                        .cart-floating-toast-error {
                            border-color: #ef4444 !important;
                            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.7), 0 0 25px rgba(239, 68, 68, 0.4) !important;
                        }

                        .toast-icon-box {
                            width: 42px;
                            height: 42px;
                            border-radius: 12px;
                            background: rgba(16, 185, 129, 0.2);
                            color: #10b981;
                            border: 1.5px solid rgba(16, 185, 129, 0.4);
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            font-size: 1.35rem;
                            flex-shrink: 0;
                        }

                        .toast-icon-error {
                            background: rgba(239, 68, 68, 0.2) !important;
                            color: #ef4444 !important;
                            border-color: rgba(239, 68, 68, 0.4) !important;
                        }

                        .toast-message-text {
                            color: #e2e8f0;
                            font-size: 0.925rem;
                            font-weight: 600;
                        }

                        .toast-progress-bar-5s {
                            position: absolute;
                            bottom: 0;
                            left: 0;
                            height: 4px;
                            background: linear-gradient(90deg, #10b981, #34d399);
                            border-radius: 0 0 0 18px;
                            animation: toastCountdown 5s linear forwards;
                        }

                        .cart-floating-toast-error .toast-progress-bar-5s {
                            background: linear-gradient(90deg, #ef4444, #f87171) !important;
                        }

                        @keyframes toastCountdown {
                            from {
                                width: 100%;
                            }

                            to {
                                width: 0%;
                            }
                        }

                        @keyframes slideInToast {
                            from {
                                opacity: 0;
                                transform: translateY(-25px) scale(0.95);
                            }

                            to {
                                opacity: 1;
                                transform: translateY(0) scale(1);
                            }
                        }

                        /* Brand Badges */
                        .brand-pill {
                            font-size: 0.68rem;
                            font-weight: 800;
                            letter-spacing: 0.5px;
                            padding: 0.2rem 0.6rem;
                            border-radius: 50px;
                            text-transform: uppercase;
                            font-family: 'SF Mono', Monaco, monospace;
                        }

                        .brand-yonex {
                            background: #003366;
                            color: #ffd700;
                            border: 1px solid rgba(255, 215, 0, 0.4);
                        }

                        .brand-victor {
                            background: #0284c7;
                            color: #ffffff;
                        }

                        .brand-lining {
                            background: #dc2626;
                            color: #ffffff;
                        }

                        .brand-apacs {
                            background: #059669;
                            color: #ffffff;
                        }

                        .brand-mizuno {
                            background: #1e3a8a;
                            color: #ffffff;
                        }

                        .brand-default {
                            background: #475569;
                            color: #ffffff;
                        }

                        /* Spec Chip */
                        .spec-chip {
                            font-size: 0.72rem;
                            padding: 0.2rem 0.55rem;
                            border-radius: 6px;
                            background: rgba(148, 163, 184, 0.12);
                            color: var(--text-muted);
                            border: 1px solid var(--border-color);
                            display: inline-flex;
                            align-items: center;
                            gap: 4px;
                        }

                        /* Cart V1 Pure Light Table Styling */
                        .cart-v1-table thead th {
                            background: #f1f5f9 !important;
                            color: #1e293b !important;
                            font-weight: 800 !important;
                            border-bottom: 2px solid #e2e8f0 !important;
                            letter-spacing: 0.04em !important;
                            padding-top: 14px !important;
                            padding-bottom: 14px !important;
                        }

                        .cart-v1-table tbody tr {
                            background: #ffffff !important;
                            border-bottom: 1px solid #f1f5f9 !important;
                        }

                        .cart-v1-table tbody tr:hover {
                            background-color: #f8fafc !important;
                        }

                        .cart-v1-table tbody tr td {
                            color: #0f172a !important;
                        }

                        /* Cart Table Row Hover */
                        .cart-table-row {
                            transition: background-color 0.2s ease;
                        }

                        .cart-table-row:hover {
                            background-color: rgba(5, 150, 105, 0.02) !important;
                        }

                        [data-theme="dark"] .cart-table-row:hover {
                            background-color: rgba(255, 255, 255, 0.02) !important;
                        }

                        /* Quantity Buttons & Inputs */
                        .qty-wrapper {
                            background: rgba(241, 245, 249, 0.8);
                            border-radius: var(--radius-md);
                            padding: 4px;
                            border: 1px solid var(--border-strong);
                            display: inline-flex;
                            align-items: center;
                        }

                        [data-theme="dark"] .qty-wrapper {
                            background: rgba(15, 23, 42, 0.7);
                        }

                        .qty-btn {
                            width: 32px;
                            height: 32px;
                            border: none;
                            background: var(--surface-color);
                            border-radius: 8px;
                            font-size: 0.9rem;
                            font-weight: 700;
                            color: var(--text-main);
                            cursor: pointer;
                            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
                        }

                        .qty-btn:hover {
                            background: #059669;
                            color: white;
                            transform: scale(1.05);
                        }

                        .qty-input {
                            width: 44px;
                            text-align: center;
                            border: none;
                            background: transparent;
                            font-weight: 800;
                            font-size: 0.95rem;
                            color: var(--text-main);
                        }

                        .qty-input:focus {
                            outline: none;
                        }

                        /* Custom Checkout Buttons */
                        .btn-checkout {
                            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                            border: none;
                            color: white;
                            font-weight: 800;
                            letter-spacing: 0.3px;
                            border-radius: var(--radius-md);
                            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.35);
                        }

                        .btn-checkout:hover {
                            transform: translateY(-2px);
                            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.5);
                            color: white;
                        }

                        .btn-delete-item {
                            width: 38px;
                            height: 38px;
                            border-radius: 50%;
                            background: rgba(239, 68, 68, 0.08);
                            color: #ef4444;
                            border: 1px solid rgba(239, 68, 68, 0.2);
                            display: inline-flex;
                            align-items: center;
                            justify-content: center;
                            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
                        }

                        .btn-delete-item:hover {
                            background: #ef4444;
                            color: white;
                            transform: scale(1.1);
                            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.35);
                        }

                        /* Toast Voucher 5 Giây Thông Minh */
                        .coupon-toast-5s {
                            position: fixed;
                            top: 28px;
                            right: 28px;
                            z-index: 999999;
                            background: rgba(15, 23, 42, 0.96);
                            border: 1.5px solid #10b981;
                            border-radius: 16px;
                            padding: 1rem 1.25rem 0.75rem;
                            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6), 0 0 25px rgba(16, 185, 129, 0.35);
                            backdrop-filter: blur(16px);
                            color: #ffffff;
                            min-width: 340px;
                            max-width: 460px;
                            animation: slideInToast 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                        }

                        /* Hiệu ứng chuyển động nhảy số tăng/giảm thành tiền */
                        @keyframes priceRollJumpUp {
                            0% {
                                transform: translateY(0);
                                color: inherit;
                            }

                            25% {
                                transform: translateY(-7px) scale(1.08);
                                color: #10b981;
                                text-shadow: 0 0 10px rgba(16, 185, 129, 0.5);
                            }

                            70% {
                                transform: translateY(2px) scale(1.02);
                                color: #059669;
                            }

                            100% {
                                transform: translateY(0) scale(1);
                                color: inherit;
                            }
                        }

                        @keyframes priceRollJumpDown {
                            0% {
                                transform: translateY(0);
                                color: inherit;
                            }

                            25% {
                                transform: translateY(7px) scale(0.95);
                                color: #ef4444;
                                text-shadow: 0 0 10px rgba(239, 68, 68, 0.5);
                            }

                            70% {
                                transform: translateY(-2px) scale(0.98);
                                color: #dc2626;
                            }

                            100% {
                                transform: translateY(0) scale(1);
                                color: inherit;
                            }
                        }

                        .price-roll-up {
                            display: inline-block;
                            animation: priceRollJumpUp 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards !important;
                        }

                        .price-roll-down {
                            display: inline-block;
                            animation: priceRollJumpDown 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards !important;
                        }

                        @keyframes slideInToast {
                            from {
                                transform: translateX(100%);
                                opacity: 0;
                            }

                            to {
                                transform: translateX(0);
                                opacity: 1;
                            }
                        }

                        .toast-progress-bar {
                            width: 100%;
                            height: 4px;
                            background: rgba(255, 255, 255, 0.15);
                            border-radius: 999px;
                            margin-top: 10px;
                            overflow: hidden;
                        }

                        .toast-progress-fill {
                            height: 100%;
                            width: 100%;
                            background: linear-gradient(90deg, #10b981, #38bdf8);
                            animation: toastCountdown 5s linear forwards;
                        }

                        @keyframes toastCountdown {
                            from {
                                width: 100%;
                            }

                            to {
                                width: 0%;
                            }
                        }

                        .btn-close-toast {
                            background: transparent;
                            border: none;
                            color: #94a3b8;
                            font-size: 1.25rem;
                            cursor: pointer;
                            padding: 0 0.25rem;
                            line-height: 1;
                            transition: color 0.2s;
                        }

                        .btn-close-toast:hover {
                            color: #ffffff;
                        }
                    
        /* ATHLETIC LUXURY REDESIGN 2026 */
        .cart-v1-table thead th {
            background-color: #f8fafc !important;
            border-bottom: 1px solid #e2e8f0 !important;
            font-size: 0.75rem !important;
            font-weight: 700 !important;
            color: #64748b !important;
            text-transform: uppercase !important;
            letter-spacing: 0.05em !important;
            padding: 0.95rem 1rem !important;
        }
        .pill-qty-box button:hover {
            background: #e2e8f0 !important;
            color: #0f172a !important;
        }
        .btn-trash-soft:hover {
            background-color: #fff1f2 !important;
            color: #e11d48 !important;
        }
        .btn-cta-luxury:hover {
            background: linear-gradient(to right, #047857, #0f766e) !important;
            box-shadow: 0 14px 28px -5px rgba(5, 150, 105, 0.5) !important;
            transform: translateY(-1.5px);
        }
        .btn-cta-luxury:active {
            transform: scale(0.99);
        }
        #btnApplyCartCoupon:hover {
            background: #059669 !important;
        }
        .whitespace-nowrap {
            white-space: nowrap !important;
        }

</style>
                </head>

                <body>
                    <jsp:include page="/views/layout/header_v1.jsp" />

                    <div class="container-fluid container-fluid-px cart-page-wrapper mt-4 mb-5"
                        style="padding-top: 30px !important;">
                        <%-- Breadcrumb --%>
                            <nav aria-label="breadcrumb" class="mb-3">
                                <ol class="breadcrumb bg-transparent p-0 mb-0">
                                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home"
                                            class="text-decoration-none text-muted fw-medium"><i
                                                class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                                    <li class="breadcrumb-item active text-success fw-bold" aria-current="page">Giỏ hàng
                                        &bull; Chi tiết sản phẩm</li>
                                </ol>
                            </nav>

                            <%-- Checkout Steps Tracker --%>
                                <c:if test="${not empty sessionScope.cart}">
                                    <div class="d-none d-md-flex justify-content-center my-4">
                                        <div class="d-flex align-items-center gap-0">
                                            <div class="text-center">
                                                <div
                                                    style="width:40px;height:40px;background:linear-gradient(135deg, #059669 0%, #047857 100%);border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:800;font-size:1rem;margin:0 auto 0.4rem;box-shadow:0 4px 14px rgba(5,150,105,0.4);">
                                                    <i class="bi bi-cart3"></i>
                                                </div>
                                                <small class="fw-bold text-success" style="font-size:0.8rem;">1. Giỏ
                                                    Hàng</small>
                                            </div>
                                            <div
                                                style="width:90px;height:2px;background:linear-gradient(90deg, #059669, #e2e8f0);">
                                            </div>
                                            <div class="text-center opacity-75">
                                                <div
                                                    style="width:40px;height:40px;background:var(--surface-color);border:2px solid var(--border-strong);border-radius:50%;display:flex;align-items:center;justify-content:center;color:var(--text-muted);font-weight:700;font-size:1rem;margin:0 auto 0.4rem;">
                                                    <i class="bi bi-credit-card"></i>
                                                </div>
                                                <small class="fw-bold text-muted" style="font-size:0.8rem;">2. Thanh
                                                    Toán</small>
                                            </div>
                                            <div style="width:90px;height:2px;background:var(--border-strong);"></div>
                                            <div class="text-center opacity-75">
                                                <div
                                                    style="width:40px;height:40px;background:var(--surface-color);border:2px solid var(--border-strong);border-radius:50%;display:flex;align-items:center;justify-content:center;color:var(--text-muted);font-weight:700;font-size:1rem;margin:0 auto 0.4rem;">
                                                    <i class="bi bi-check-lg"></i>
                                                </div>
                                                <small class="fw-bold text-muted" style="font-size:0.8rem;">3. Hoàn
                                                    Thành</small>
                                            </div>
                                        </div>
                                    </div>
                                </c:if>

                                <div class="d-flex align-items-center justify-content-between mb-4 flex-wrap gap-2">
                                    <div>
                                        <h2 class="fw-black mb-1 text-dark d-flex align-items-center gap-2 cart-main-heading"
                                            style="font-size: 2.1rem !important; line-height: 1.3 !important;">
                                            <i class="bi bi-bag-check-fill text-success"></i>Giỏ Hàng Của Bạn
                                        </h2>
                                        <p class="text-muted small mb-0 cart-sub-heading"
                                            style="font-size: 0.95rem !important;">Kiểm tra thông số kỹ thuật, số lượng
                                            và tổng tiền trước khi đặt mua.</p>
                                    </div>
                                    <c:if test="${not empty sessionScope.cart}">
                                        <span
                                            class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2 rounded-pill fw-bold"
                                            style="font-size:0.85rem;">
                                            <i class="bi bi-box-seam me-1"></i> ${fn:length(sessionScope.cart)} loại sản
                                            phẩm trong giỏ
                                        </span>
                                    </c:if>
                                </div>

                                <%-- VIP 2026 FREE SHIPPING & EXPRESS NOTIFICATION BAR --%>
                                    <div class="card border-0 mb-4 rounded-4 shadow-sm overflow-hidden"
                                        style="background: linear-gradient(135deg, rgba(16, 185, 129, 0.08) 0%, rgba(5, 150, 105, 0.12) 100%); border-left: 5px solid #10b981 !important;">
                                        <div
                                            class="card-body p-3.5 d-flex align-items-center justify-content-between flex-wrap gap-3">
                                            <div class="d-flex align-items-center gap-3">
                                                <div
                                                    style="width: 44px; height: 44px; border-radius: 14px; background: linear-gradient(135deg, #10b981, #059669); color: white; display: flex; align-items: center; justify-content: center; font-size: 1.25rem; box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);">
                                                    <i class="bi bi-lightning-charge-fill"></i>
                                                </div>
                                                <div>
                                                    <div class="d-flex align-items-center gap-2 mb-0.5">
                                                        <span class="fw-bold text-dark fs-6">Vận Chuyển Hỏa Tốc 2h Nội
                                                            Thành</span>
                                                        <span
                                                            class="badge rounded-pill bg-success text-white px-2.5 py-1 small fw-bold">MIỄN PHÍ 100%</span>
                                                    </div>
                                                    <p class="text-muted small mb-0">Đơn hàng được bảo hiểm nguyên vẹn
                                                        &amp; hỗ trợ kiểm tra trước khi thanh toán.</p>
                                                </div>
                                            </div>
                                            <div class="d-flex align-items-center gap-2">
                                                <span
                                                    class="badge bg-white text-dark border px-3 py-2 rounded-pill shadow-xs small fw-semibold">
                                                    <i class="bi bi-shield-check text-success me-1"></i>Chính Hãng 100%
                                                </span>
                                                <span
                                                    class="badge bg-white text-dark border px-3 py-2 rounded-pill shadow-xs small fw-semibold">
                                                    <i class="bi bi-arrow-repeat text-primary me-1"></i>Đổi Trả 7 Ngày
                                                </span>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- FLOATING TOAST THÔNG BÁO THÊM GIỎ HÀNG THÀNH CÔNG (TỰ BIẾN MẤT SAU 5 GIÂY) --%>
                                        <c:if test="${not empty sessionScope.successMessage}">
                                            <div id="cartFloatingToast5s"
                                                class="cart-floating-toast-5s shadow-lg d-flex align-items-center gap-3"
                                                role="alert">
                                                <div class="toast-icon-box">
                                                    <i class="bi bi-check2-circle"></i>
                                                </div>
                                                <div class="flex-grow-1 pe-2">
                                                    <div class="fw-bold text-white small mb-0.5">Thành Công!</div>
                                                    <div class="toast-message-text"
                                                        style="color: #ffffff; font-weight: 700;">
                                                        <c:out value="${sessionScope.successMessage}" />
                                                    </div>
                                                </div>
                                                <button type="button"
                                                    class="btn btn-sm text-white-50 p-0 border-0 bg-transparent"
                                                    onclick="dismissCartToast5s()" title="Đóng"
                                                    style="font-size: 1.25rem;">
                                                    <i class="bi bi-x-lg"></i>
                                                </button>
                                                <div class="toast-progress-bar-5s"></div>
                                            </div>
                                            <c:remove var="successMessage" scope="session" />
                                        </c:if>

                                        <c:if test="${not empty sessionScope.infoMessage}">
                                            <div class="cart-floating-toast-5s cart-floating-toast-info shadow-lg d-flex align-items-center gap-3"
                                                role="alert"
                                                style="background: linear-gradient(135deg, rgba(8, 51, 68, 0.96), rgba(15, 23, 42, 0.98)); border: 1.5px solid #06b6d4;">
                                                <div class="toast-icon-box"
                                                    style="background: rgba(6, 182, 212, 0.2); color: #06b6d4;">
                                                    <i class="bi bi-info-circle-fill"></i>
                                                </div>
                                                <div class="flex-grow-1 pe-2">
                                                    <div class="fw-bold text-white small mb-0.5">Thông Báo Hệ Thống
                                                    </div>
                                                    <div class="toast-message-text"
                                                        style="color: #67e8f9; font-weight: 700;">
                                                        <c:out value="${sessionScope.infoMessage}" />
                                                    </div>
                                                </div>
                                                <button type="button"
                                                    class="btn btn-sm text-white-50 p-0 border-0 bg-transparent"
                                                    onclick="dismissCartToast5s()" title="Đóng"
                                                    style="font-size: 1.25rem;">
                                                    <i class="bi bi-x-lg"></i>
                                                </button>
                                                <div class="toast-progress-bar-5s" style="background: #06b6d4;"></div>
                                            </div>
                                            <c:remove var="infoMessage" scope="session" />
                                        </c:if>

                                        <c:if test="${not empty sessionScope.warningMessage}">
                                            <div class="cart-floating-toast-5s cart-floating-toast-warning shadow-lg d-flex align-items-center gap-3"
                                                role="alert"
                                                style="background: linear-gradient(135deg, rgba(120, 53, 15, 0.96), rgba(15, 23, 42, 0.98)); border: 1.5px solid #f59e0b;">
                                                <div class="toast-icon-box"
                                                    style="background: rgba(245, 158, 11, 0.2); color: #f59e0b;">
                                                    <i class="bi bi-exclamation-triangle-fill"></i>
                                                </div>
                                                <div class="flex-grow-1 pe-2">
                                                    <div class="fw-bold text-white small mb-0.5">Chú Ý</div>
                                                    <div class="toast-message-text"
                                                        style="color: #fde047; font-weight: 700;">
                                                        <c:out value="${sessionScope.warningMessage}" />
                                                    </div>
                                                </div>
                                                <button type="button"
                                                    class="btn btn-sm text-white-50 p-0 border-0 bg-transparent"
                                                    onclick="dismissCartToast5s()" title="Đóng"
                                                    style="font-size: 1.25rem;">
                                                    <i class="bi bi-x-lg"></i>
                                                </button>
                                                <div class="toast-progress-bar-5s" style="background: #f59e0b;"></div>
                                            </div>
                                            <c:remove var="warningMessage" scope="session" />
                                        </c:if>

                                        <c:if test="${not empty sessionScope.errorMessage}">
                                            <div class="cart-floating-toast-5s cart-floating-toast-error shadow-lg d-flex align-items-center gap-3"
                                                role="alert">
                                                <div class="toast-icon-box toast-icon-error">
                                                    <i class="bi bi-shield-exclamation"></i>
                                                </div>
                                                <div class="flex-grow-1 pe-2">
                                                    <div class="fw-bold text-white small mb-0.5">Thông Báo</div>
                                                    <div class="toast-message-text"
                                                        style="color: #fca5a5; font-weight: 700;">
                                                        <c:out value="${sessionScope.errorMessage}" />
                                                    </div>
                                                </div>
                                                <button type="button"
                                                    class="btn btn-sm text-white-50 p-0 border-0 bg-transparent"
                                                    onclick="dismissCartToast5s()" title="Đóng"
                                                    style="font-size: 1.25rem;">
                                                    <i class="bi bi-x-lg"></i>
                                                </button>
                                                <div class="toast-progress-bar-5s"></div>
                                            </div>
                                            <c:remove var="errorMessage" scope="session" />
                                        </c:if>

                                        <c:choose>
                                            <%-- EMPTY CART STATE (NAMETHATUI GLOSSY GLASS) --%>
                                                <c:when test="${empty sessionScope.cart}">
                                                    <div
                                                        class="premium-card vibe-glass-panel text-center py-5 my-4 animate-fade-in shadow-sm">
                                                        <div class="py-5">
                                                            <div class="mb-3 text-muted"
                                                                style="font-size:4.5rem; opacity: 0.4;">
                                                                <i class="bi bi-cart-x-fill text-warning"></i>
                                                            </div>
                                                            <h3 class="fw-black mb-2 text-dark">Giỏ hàng của bạn đang
                                                                trống!</h3>
                                                            <p class="text-muted mb-4 fs-6"
                                                                style="max-width: 500px; margin: 0 auto;">
                                                                Chưa có sản phẩm nào được chọn. Hãy khám phá ngay kho
                                                                vợt cầu lông đỉnh cao, phụ kiện và dịch vụ căng cước
                                                                chính xác 100% tại shop nhé!
                                                            </p>
                                                            <div class="d-flex justify-content-center gap-3 flex-wrap">
                                                                <a href="${pageContext.request.contextPath}/products"
                                                                    class="btn btn-checkout eff-btn-shimmer eff-btn-glow btn-lg rounded-pill px-5 py-3 text-decoration-none">
                                                                    <i class="bi bi-bag-plus-fill me-2"></i>Khám Phá Sản
                                                                    Phẩm Ngay
                                                                </a>
                                                                <a href="${pageContext.request.contextPath}/home"
                                                                    class="btn btn-outline-secondary btn-lg rounded-pill px-4 py-3 text-decoration-none">
                                                                    <i class="bi bi-magic me-1"></i>Trắc Nghiệm Tìm Vợt
                                                                    AI
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:when>

                                                <%-- CART WITH ITEMS --%>
                                                    <c:otherwise>
                                                        <div class="row g-4">
                                                            <%-- Main Products Table (NAMETHATUI GLOSSY GLASS PANEL)
                                                                --%>
                                                                <div class="col-lg-8 col-xxl-8">
                                                                    <div
                                                                        class="premium-card vibe-glass-panel animate-fade-in overflow-hidden shadow-sm">
                                                                        <div
                                                                            class="px-4 py-3.5 border-bottom d-flex align-items-center justify-content-between bg-light-subtle">
                                                                            <div
                                                                                class="d-flex align-items-center gap-2">
                                                                                <i
                                                                                    class="bi bi-card-checklist text-success fs-5"></i>
                                                                                <h6 class="fw-bold mb-0 text-dark">Danh
                                                                                    Sách Sản Phẩm &amp; Thông Số Kỹ
                                                                                    Thuật</h6>
                                                                            </div>
                                                                            <span
                                                                                class="badge bg-light text-muted border px-2.5 py-1 small fw-medium">
                                                                                <i
                                                                                    class="bi bi-shield-lock-fill text-success me-1"></i>Bảo
                                                                                hành chính hãng
                                                                            </span>
                                                                        </div>

                                                                        <div class="table-responsive">
                                                                            <table
                                                                                class="table cart-v1-table align-middle mb-0"
                                                                                style="min-width: 650px; background: #ffffff;">
                                                                                <thead class="bg-slate-50 border-b border-slate-200">
                                                                                    <tr>
                                                                                        <th scope="col" class="px-4 py-3.5">SẢN PHẨM &amp; THÔNG SỐ CHI TIẾT</th>
                                                                                        <th scope="col" class="text-center py-3.5">ĐƠN GIÁ</th>
                                                                                        <th scope="col" class="text-center py-3.5">SỐ LƯỢNG</th>
                                                                                        <th scope="col" class="text-center py-3.5">THÀNH TIỀN</th>
                                                                                        <th scope="col" class="text-center py-3.5">XÓA</th>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody>
                                                                                    <c:forEach var="item"
                                                                                        items="${sessionScope.cart}">
                                                                                        <c:set var="bName"
                                                                                            value="${not empty item.product.thuongHieu ? item.product.thuongHieu : 'Chính hãng'}" />
                                                                                        <c:set var="bLower"
                                                                                            value="${fn:toLowerCase(bName)}" />
                                                                                        <c:set var="bClass"
                                                                                            value="brand-default" />
                                                                                        <c:if
                                                                                            test="${fn:contains(bLower, 'yonex')}">
                                                                                            <c:set var="bClass"
                                                                                                value="brand-yonex" />
                                                                                        </c:if>
                                                                                        <c:if
                                                                                            test="${fn:contains(bLower, 'victor')}">
                                                                                            <c:set var="bClass"
                                                                                                value="brand-victor" />
                                                                                        </c:if>
                                                                                        <c:if
                                                                                            test="${fn:contains(bLower, 'lining') || fn:contains(bLower, 'li-ning')}">
                                                                                            <c:set var="bClass"
                                                                                                value="brand-lining" />
                                                                                        </c:if>
                                                                                        <tr
                                                                                            class="border-bottom cart-table-row">
                                                                                            <%-- Product Info with Full
                                                                                                Specs --%>
                                                                                                <td class="px-4 py-3.5">
                                                                                                    <div class="d-flex align-items-center gap-3">
                                                                                                        <!-- High-Res Thumbnail Bo Góc rounded-2xl w-20 h-20 -->
                                                                                                        <div class="cart-img-box rounded-2xl w-20 h-20 bg-slate-50 border border-slate-100 object-cover p-1 shadow-sm"
                                                                                                             style="width: 80px; height: 80px; border-radius: 16px; background: #f8fafc; border: 1px solid #f1f5f9; padding: 4px; display: flex; align-items: center; justify-content: center; flex-shrink: 0; box-shadow: 0 1px 3px rgba(0, 0, 0, 0.06);">
                                                                                                            <c:choose>
                                                                                                                <c:when test="${not empty item.product.anhChinh}">
                                                                                                                    <c:set var="cartImg" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                                                                                                    <c:choose>
                                                                                                                        <c:when test="${fn:startsWith(item.product.anhChinh, 'http://') || fn:startsWith(item.product.anhChinh, 'https://')}">
                                                                                                                            <c:set var="cartImg" value="${fn:escapeXml(item.product.anhChinh)}" />
                                                                                                                        </c:when>
                                                                                                                        <c:when test="${fn:startsWith(item.product.anhChinh, '/')}">
                                                                                                                            <c:set var="cartImg" value="${pageContext.request.contextPath}${fn:escapeXml(item.product.anhChinh)}" />
                                                                                                                        </c:when>
                                                                                                                        <c:otherwise>
                                                                                                                            <c:set var="cartImg" value="${pageContext.request.contextPath}/${fn:escapeXml(item.product.anhChinh)}" />
                                                                                                                        </c:otherwise>
                                                                                                                    </c:choose>
                                                                                                                    <img src="${cartImg}"
                                                                                                                         alt="${fn:escapeXml(item.product.tenSanPham)}"
                                                                                                                         style="width: 100%; height: 100%; object-fit: contain; filter: drop-shadow(0 2px 4px rgba(0,0,0,0.12));"
                                                                                                                         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';" />
                                                                                                                </c:when>
                                                                                                                <c:otherwise>
                                                                                                                    <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg"
                                                                                                                         alt="No Image"
                                                                                                                         style="width: 100%; height: 100%; object-fit: contain; padding: 4px;" />
                                                                                                                </c:otherwise>
                                                                                                            </c:choose>
                                                                                                        </div>

                                                                                                        <!-- Title, Pill Specs & Stock -->
                                                                                                        <div class="flex-grow-1" style="min-width: 0;">
                                                                                                            <a href="${pageContext.request.contextPath}/product/detail?id=${item.product.maSanPham}"
                                                                                                               class="cart-product-title mb-1"
                                                                                                               style="color: #0f172a !important; font-size: 1.05rem; font-weight: 800; text-decoration: none; display: inline-block; line-height: 1.35; transition: color 0.2s ease;"
                                                                                                               title="${fn:escapeXml(item.product.tenSanPham)}">
                                                                                                                <c:out value="${item.product.tenSanPham}" />
                                                                                                            </a>
                                                                                                            <div>
                                                                                                                <span class="text-xs font-medium text-slate-600 bg-slate-100 px-2.5 py-1 rounded-md inline-flex items-center gap-1.5 mt-1" style="font-size: 0.78rem; font-weight: 500; color: #475569; background: #f1f5f9; padding: 3px 10px; border-radius: 6px; display: inline-flex; align-items: center; gap: 6px;">
                                                                                                                    <c:out value="${bName}" /> • <c:out value="${not empty item.product.trongLuong ? item.product.trongLuong : '5U (75-79g)'}" /> • <c:out value="${not empty item.product.loaiVot ? item.product.loaiVot : 'Thiên thủ'}" /> • <c:out value="${not empty item.product.doCung ? item.product.doCung : 'Siêu cứng'}" />
                                                                                                                </span>
                                                                                                            </div>
                                                                                                            <div class="mt-1.5" style="font-size: 0.78rem; color: #059669; font-weight: 600; display: flex; align-items: center; gap: 4px;">
                                                                                                                <span style="font-size: 0.65rem; color: #10b981;">●</span> Còn <c:out value="${item.product.soLuongTon}" /> cây trong kho
                                                                                                            </div>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                </td>

                                                                                                <%-- Unit Price (Chữ đậm
                                                                                                    tương phản cao) --%>
                                                                                                    <td class="text-center px-3 whitespace-nowrap text-nowrap">
                                                                                                    <span class="whitespace-nowrap font-bold text-slate-900 item-unit-price font-mono fs-6"
                                                                                                          data-price="${item.product.gia}"
                                                                                                          style="color: #0f172a !important; font-weight: 800;">
                                                                                                        <fmt:formatNumber value="${item.product.gia}" type="number" maxFractionDigits="0" /> đồng
                                                                                                    </span>
                                                                                                </td>

                                                                                                    <%-- Quantity
                                                                                                        Controls --%>
                                                                                                        <td class="text-center px-3">
                                                                                                    <div class="pill-qty-box rounded-xl border border-slate-200 bg-white p-1 inline-flex items-center gap-2 shadow-sm"
                                                                                                         style="display: inline-flex; align-items: center; gap: 6px; background: #ffffff; border: 1.5px solid #e2e8f0; border-radius: 12px; padding: 4px 6px; box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);">
                                                                                                        <button type="button" class="qty-btn btn-qty-minus"
                                                                                                                data-id="${item.product.maSanPham}"
                                                                                                                data-qty="${item.quantity - 1}"
                                                                                                                title="Giảm số lượng" aria-label="Giảm"
                                                                                                                style="width: 28px; height: 28px; border-radius: 8px; border: none; background: #f8fafc; color: #475569; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: all 0.2s;">
                                                                                                            <i class="bi bi-dash-lg" style="font-size: 0.75rem;"></i>
                                                                                                        </button>
                                                                                                        <input type="text" class="qty-input font-mono font-bold text-slate-900"
                                                                                                               value="${item.quantity}" readonly="readonly" aria-label="Số lượng"
                                                                                                               style="width: 34px; text-align: center; border: none; background: transparent; font-weight: 800; font-size: 0.95rem; color: #0f172a;" />
                                                                                                        <button type="button" class="qty-btn btn-qty-plus"
                                                                                                                data-id="${item.product.maSanPham}"
                                                                                                                data-qty="${item.quantity + 1}"
                                                                                                                title="Tăng số lượng" aria-label="Tăng"
                                                                                                                style="width: 28px; height: 28px; border-radius: 8px; border: none; background: #f8fafc; color: #475569; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: all 0.2s;">
                                                                                                            <i class="bi bi-plus-lg" style="font-size: 0.75rem;"></i>
                                                                                                        </button>
                                                                                                    </div>
                                                                                                </td>

                                                                                                        <%-- Subtotal
                                                                                                            per Item
                                                                                                            (Chuyển động
                                                                                                            nhảy số)
                                                                                                            --%>
                                                                                                            <td class="text-center px-3 whitespace-nowrap text-nowrap">
                                                                                                    <span class="whitespace-nowrap font-bold text-slate-900 item-subtotal-display font-mono fs-6"
                                                                                                          style="color: #0f172a !important; font-weight: 900;">
                                                                                                        <fmt:formatNumber value="${item.product.gia * item.quantity}" type="number" maxFractionDigits="0" /> đồng
                                                                                                    </span>
                                                                                                </td>

                                                                                                            <%-- Delete
                                                                                                                Action
                                                                                                                --%>
                                                                                                                <td
                                                                                                                    class="text-center px-3">
                                                                                                                    <form
                                                                                                                        action="${pageContext.request.contextPath}/cart"
                                                                                                                        method="POST"
                                                                                                                        class="d-inline m-0">
                                                                                                                        <input
                                                                                                                            type="hidden"
                                                                                                                            name="csrfToken"
                                                                                                                            value="${sessionScope.csrfToken}" />
                                                                                                                        <input
                                                                                                                            type="hidden"
                                                                                                                            name="action"
                                                                                                                            value="remove" />
                                                                                                                        <input
                                                                                                                            type="hidden"
                                                                                                                            name="productId"
                                                                                                                            value="${item.product.maSanPham}" />
                                                                                                                        <button type="submit"
                                                                                                                class="btn-trash-soft w-9 h-9 rounded-xl hover:bg-rose-50 text-slate-400 hover:text-rose-600 transition-colors flex items-center justify-center mx-auto border-0"
                                                                                                                style="width: 36px; height: 36px; border-radius: 12px; background: transparent; color: #94a3b8; display: flex; align-items: center; justify-content: center; margin: 0 auto; transition: all 0.2s ease;"
                                                                                                                title="Xóa sản phẩm này khỏi giỏ hàng"
                                                                                                                data-confirm="Bạn có chắc chắn muốn xóa '${fn:escapeXml(item.product.tenSanPham)}' khỏi giỏ hàng không?">
                                                                                                            <i class="bi bi-trash3" style="font-size: 1.05rem;"></i>
                                                                                                        </button>
                                                                                                                    </form>
                                                                                                                </td>
                                                                                        </tr>
                                                                                    </c:forEach>
                                                                                </tbody>
                                                                            </table>
                                                                        </div>

                                                                        <%-- Cart Action Footer Bar --%>
                                                                            <div class="d-flex justify-content-between align-items-center p-4 bg-white border-top flex-wrap gap-3">
                                                                                <a href="${pageContext.request.contextPath}/products"
                                                                                   class="border border-slate-200 hover:bg-slate-50 text-slate-700 font-medium px-5 py-2.5 rounded-xl text-sm transition-all text-decoration-none shadow-xs d-inline-flex align-items-center gap-2"
                                                                                   style="border: 1px solid #e2e8f0; background: #ffffff; color: #334155; padding: 10px 20px; border-radius: 12px; font-weight: 600; font-size: 0.88rem; transition: all 0.2s;">
                                                                                    <i class="bi bi-arrow-left"></i> Tiếp Tục Chọn Thêm Vợt
                                                                                </a>
                                                                                <form action="${pageContext.request.contextPath}/cart" method="POST" class="d-inline m-0">
                                                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                                                    <input type="hidden" name="action" value="clear" />
                                                                                    <button type="submit"
                                                                                            class="text-slate-400 hover:text-rose-600 font-medium text-sm px-4 py-2.5 transition-colors bg-transparent border-0 d-inline-flex align-items-center gap-1.5"
                                                                                            style="background: transparent; border: none; color: #94a3b8; font-weight: 600; font-size: 0.88rem; transition: color 0.2s;"
                                                                                            data-confirm="Bạn có chắc chắn muốn làm sạch toàn bộ giỏ hàng?">
                                                                                        <i class="bi bi-trash3"></i> Làm Sạch Giỏ Hàng
                                                                                    </button>
                                                                                </form>
                                                                            </div>
                                                                    </div>
                                                                </div>

                                                                <%-- Order Summary Sidebar (ATHLETIC LUXURY CLEAN CARD) --%>
                                                                    <div class="col-lg-4 col-xxl-4" style="align-self: flex-start;">
                                                                        <div class="bg-white border border-slate-200/80 rounded-3xl p-6 shadow-sm sticky top-6"
                                                                             style="border-radius: 24px; border: 1.5px solid rgba(226, 232, 240, 0.9); margin-top: 0; position: sticky; top: 1.5rem; background: #ffffff; box-shadow: 0 4px 20px -4px rgba(0, 0, 0, 0.05); padding: 1.5rem;">
                                                                            <div class="d-flex justify-content-between align-items-center pb-3 mb-3 border-bottom border-slate-100">
                                                                                <div>
                                                                                    <h5 class="mb-0 fw-bold fs-6 text-slate-900" style="color: #0f172a; font-weight: 800; font-size: 1.05rem;">
                                                                                        <i class="bi bi-receipt me-2 text-emerald-600"></i>Tóm Tắt Đơn Hàng
                                                                                    </h5>
                                                                                    <small class="d-block mt-0.5 text-slate-500" style="color: #64748b; font-size: 0.78rem;">Kiểm tra giá &amp; mã ưu đãi</small>
                                                                                </div>
                                                                                <span class="badge font-bold px-2.5 py-1" style="background: #f1f5f9; color: #475569; font-size: 0.7rem; border-radius: 999px;">2026 VIP</span>
                                                                            </div>

                                                                            <div>
                                                                                <!-- Subtotal Breakdown -->
                                                                                <div class="d-flex justify-content-between mb-2.5 pb-2 border-bottom border-slate-100 text-sm" style="color: #475569; font-size: 0.88rem;">
                                                                                    <span>Tạm tính (${fn:length(sessionScope.cart)} sản phẩm):</span>
                                                                                    <strong class="font-mono whitespace-nowrap font-bold text-slate-900" id="cartSubtotalDisplay" style="color: #0f172a !important; font-weight: 800;">
                                                                                        <c:out value="${sessionScope.totalCartPriceFormatted}" />
                                                                                    </strong>
                                                                                </div>

                                                                                <div class="d-flex justify-content-between mb-2.5 pb-2 border-bottom border-slate-100 text-sm" style="color: #475569; font-size: 0.88rem;">
                                                                                    <span>Phí vận chuyển toàn quốc:</span>
                                                                                    <span class="whitespace-nowrap font-bold text-emerald-600 font-mono" style="color: #059669 !important; font-weight: 700;">
                                                                                        <i class="bi bi-check-circle-fill me-1"></i>0 đồng (Miễn phí)
                                                                                    </span>
                                                                                </div>

                                                                                <!-- Dòng Giảm Giá Voucher (hiển thị khi áp dụng mã thành công) -->
                                                                                <div id="cartDiscountRow" class="d-flex justify-content-between align-items-center mb-3 pb-1 whitespace-nowrap"
                                                                                     style="display: none; color: #059669; font-size: 0.88rem; font-weight: 700; background: #ecfdf5; padding: 10px 14px; border-radius: 12px; border: 1px dashed #10b981;">
                                                                                    <span class="d-flex align-items-center gap-1.5 whitespace-nowrap">
                                                                                        <i class="bi bi-tag-fill text-success"></i>
                                                                                        <span>Chiết khấu (<strong id="cartAppliedCodeDisplay" class="font-mono text-uppercase text-danger"></strong> <span id="cartDiscountPercentDisplay">0</span>%):</span>
                                                                                    </span>
                                                                                    <span class="whitespace-nowrap font-bold font-mono text-danger" id="cartDiscountAmountDisplay">-0 đồng</span>
                                                                                </div>

                                                                                <!-- Khung nhập mã giảm giá / Voucher Flash Sale (Thống nhất, không bị che chữ) -->
                                                                                <div class="p-3.5 rounded-2xl mb-3.5 border shadow-xs" style="background: #f8fafc; border: 1.5px solid #e2e8f0 !important; border-radius: 16px !important;">
                                                                                    <div class="d-flex align-items-center justify-content-between mb-2">
                                                                                        <span class="fw-bold text-slate-800 d-flex align-items-center gap-1.5" style="font-size: 0.82rem; color: #0f172a;">
                                                                                            <i class="bi bi-ticket-perforated-fill text-danger"></i> Mã Ưu Đãi / Voucher
                                                                                        </span>
                                                                                        <span class="badge" style="background: #ecfdf5; color: #065f46; border: 1px solid #a7f3d0; padding: 3px 8px; border-radius: 6px; font-size: 0.72rem; font-weight: 800;">Chiết Khấu Liền</span>
                                                                                    </div>
                                                                                    <div class="d-flex items-center gap-2 w-full">
                                                                                        <input type="text" class="form-control text-uppercase font-monospace text-slate-900 w-full"
                                                                                               id="cartCouponInput"
                                                                                               placeholder="Nhập mã (VD: FLASH50, SALE30)"
                                                                                               style="border-radius: 12px; border: 1px solid #cbd5e1; font-weight: 700; font-size: 0.88rem; padding: 9px 12px; color: #0f172a !important;"
                                                                                               onkeydown="if(event.key==='Enter'){event.preventDefault(); applyCartCouponCode();}">
                                                                                        <button type="button"
                                                                                                class="btn text-white text-xs font-semibold px-4 py-2.5 transition-all whitespace-nowrap text-nowrap rounded-xl bg-slate-900 hover:bg-emerald-600"
                                                                                                id="btnApplyCartCoupon"
                                                                                                onclick="applyCartCouponCode()"
                                                                                                style="background: #0f172a; border-radius: 12px; border: none; font-size: 0.82rem; font-weight: 700; padding: 9px 16px; white-space: nowrap; color: #ffffff;">
                                                                                            Áp Dụng
                                                                                        </button>
                                                                                    </div>
                                                                                    <div class="form-text small mt-1.5 d-flex align-items-center gap-1 text-slate-500" style="font-size: 0.74rem; color: #64748b; font-weight: 500;">
                                                                                        <i class="bi bi-shield-check text-success"></i>
                                                                                        <span>Hệ thống tự động trừ tiền chiết khấu ngay sau khi áp dụng.</span>
                                                                                    </div>
                                                                                </div>

                                                                                <!-- Grand Total Box -->
                                                                                <div class="p-3.5 rounded-2xl mb-3.5 border d-flex align-items-center justify-content-between"
                                                                                     style="background: linear-gradient(135deg, #f0fdf4 0%, #ecfdf5 100%); border: 1.5px solid #86efac !important; border-radius: 16px !important; box-shadow: 0 4px 15px rgba(16, 185, 129, 0.1);">
                                                                                    <div>
                                                                                        <span class="fw-bold d-block small" style="color: #064e3b !important; font-weight: 900; font-size: 0.9rem; letter-spacing: 0.3px;">TỔNG THANH TOÁN:</span>
                                                                                        <small style="color: #047857 !important; font-size: 0.72rem; font-weight: 600;">(Đã bao gồm VAT &amp; đóng gói)</small>
                                                                                    </div>
                                                                                    <span class="whitespace-nowrap font-bold text-2xl text-emerald-600 font-mono" id="cartGrandTotalDisplay"
                                                                                          style="white-space: nowrap !important; color: #059669 !important; font-weight: 900; font-size: 1.55rem !important;">
                                                                                        <c:out value="${sessionScope.totalCartPriceFormatted}" />
                                                                                    </span>
                                                                                </div>

                                                                                <!-- CTA Button -->
                                                                                <a href="${pageContext.request.contextPath}/checkout"
                                                                                   class="btn btn-cta-luxury vibe-btn-primary w-full text-white font-bold py-4 text-base shadow-lg transition-all flex items-center justify-center gap-2 text-decoration-none rounded-2xl"
                                                                                   style="background: linear-gradient(to right, #059669, #0d9488); border-radius: 16px; padding: 14px 20px; font-size: 1rem; font-weight: 800; box-shadow: 0 10px 25px -5px rgba(5, 150, 105, 0.35); border: none; display: flex; align-items: center; justify-content: center; gap: 8px; color: #ffffff !important;">
                                                                                    <span>Tiến Hành Đặt Hàng Ngay</span>
                                                                                    <i class="bi bi-arrow-right-circle-fill fs-5"></i>
                                                                                </a>

                                                                                <!-- Trust & Safety Guarantees: Compact 4 badges nền trắng trang nhã -->
                                                                                <div class="row g-1.5 text-center pt-1"
                                                                                    style="font-size: 0.72rem;">
                                                                                    <div class="col-6">
                                                                                        <div class="p-2 rounded-2 bg-white border border-light-subtle shadow-xs"
                                                                                            style="border-color: #e2e8f0 !important;">
                                                                                            <i
                                                                                                class="bi bi-shield-check text-success d-block fs-6 mb-0.5"></i>
                                                                                            <strong
                                                                                                style="font-size: 0.72rem; color: #1e293b;">100%
                                                                                                Chính Hãng</strong>
                                                                                        </div>
                                                                                    </div>
                                                                                    <div class="col-6">
                                                                                        <div class="p-2 rounded-2 bg-white border border-light-subtle shadow-xs"
                                                                                            style="border-color: #e2e8f0 !important;">
                                                                                            <i
                                                                                                class="bi bi-arrow-repeat text-primary d-block fs-6 mb-0.5"></i>
                                                                                            <strong
                                                                                                style="font-size: 0.72rem; color: #1e293b;">Đổi
                                                                                                Trả 7 Ngày</strong>
                                                                                        </div>
                                                                                    </div>
                                                                                    <div class="col-6">
                                                                                        <div class="p-2 rounded-2 bg-white border border-light-subtle shadow-xs"
                                                                                            style="border-color: #e2e8f0 !important;">
                                                                                            <i
                                                                                                class="bi bi-box2-heart text-danger d-block fs-6 mb-0.5"></i>
                                                                                            <strong
                                                                                                style="font-size: 0.72rem; color: #1e293b;">Kiểm
                                                                                                Hàng Khi Nhận</strong>
                                                                                        </div>
                                                                                    </div>
                                                                                    <div class="col-6">
                                                                                        <div class="p-2 rounded-2 bg-white border border-light-subtle shadow-xs"
                                                                                            style="border-color: #e2e8f0 !important;">
                                                                                            <i
                                                                                                class="bi bi-wrench-adjustable-circle text-warning d-block fs-6 mb-0.5"></i>
                                                                                            <strong
                                                                                                style="font-size: 0.72rem; color: #1e293b;">Căng
                                                                                                Cước 4 Nút</strong>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                        </div>
                                                    </c:otherwise>
                                        </c:choose>
                    </div>

                    <!-- Hidden form for updating cart quantity -->
                    <form id="updateForm" action="${pageContext.request.contextPath}/cart" method="POST"
                        style="display: none;">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                        <input type="hidden" name="action" value="update" />
                        <input type="hidden" name="productId" id="update_productId" />
                        <input type="hidden" name="quantity" id="update_quantity" />
                    </form>

                    <!-- NameThatUI Floating Quick Dock Bar -->
                    <div class="vibe-floating-dock shadow-lg d-none" role="navigation" aria-label="Quick Action Dock">
                        <a href="${pageContext.request.contextPath}/products" class="vibe-dock-item"
                            title="Xem tất cả sản phẩm">
                            <i class="bi bi-grid-fill"></i>
                            <span class="vibe-dock-tooltip">Sản phẩm</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/order-history" class="vibe-dock-item"
                            title="Đơn hàng">
                            <i class="bi bi-truck"></i>
                            <span class="vibe-dock-tooltip">Đơn hàng</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/warranty/claim" class="vibe-dock-item"
                            title="Bảo hành FRS">
                            <i class="bi bi-shield-check"></i>
                            <span class="vibe-dock-tooltip">Bảo hành</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/checkout" class="vibe-dock-item" title="Thanh toán">
                            <i class="bi bi-credit-card-2-front"></i>
                            <span class="vibe-dock-tooltip">Thanh toán</span>
                        </a>
                    </div>

                    <jsp:include page="/views/layout/footer_v1.jsp" />
                    <!-- Toast Thông Báo Voucher 5 Giây Thông Minh -->
                    <div id="couponToast5s" class="coupon-toast-5s" style="display: none;">
                        <div class="d-flex align-items-start justify-content-between gap-3">
                            <div class="d-flex align-items-start gap-2.5">
                                <div
                                    style="width: 38px; height: 38px; border-radius: 10px; background: rgba(16, 185, 129, 0.2); color: #10b981; display: flex; align-items: center; justify-content: center; font-size: 1.25rem; flex-shrink: 0; border: 1px solid rgba(16,185,129,0.35);">
                                    <i class="bi bi-tag-fill"></i>
                                </div>
                                <div>
                                    <div class="fw-bold text-white fs-6 mb-1" id="couponToastTitle">Áp Dụng Mã Thành
                                        Công! (5 giây)</div>
                                    <div class="text-white-50 small" id="couponToastBody" style="line-height: 1.45;">
                                    </div>
                                </div>
                            </div>
                            <button type="button" class="btn-close-toast" onclick="hideCouponToast5s()"
                                aria-label="Đóng">&times;</button>
                        </div>
                        <div class="toast-progress-bar">
                            <div class="toast-progress-fill" id="couponToastProgress"></div>
                        </div>
                    </div>

                    <script>
                        // XỬ LÝ ÁP DỤNG MÃ KHUYẾN MÃI VOUCHER VỚI THÔNG BÁO 5 GIÂY & CÔNG THỨC: tiền gốc * (1 - số %)
                        let couponToastTimer = null;
                        function showCouponToast5s(title, message, isSuccess = true) {
                            const toast = document.getElementById('couponToast5s');
                            const titleEl = document.getElementById('couponToastTitle');
                            const bodyEl = document.getElementById('couponToastBody');
                            const fill = document.getElementById('couponToastProgress');
                            if (!toast) return;

                            if (couponToastTimer) clearTimeout(couponToastTimer);

                            if (titleEl) titleEl.innerHTML = title;
                            if (bodyEl) bodyEl.innerHTML = message;

                            toast.style.display = 'block';

                            if (fill) {
                                fill.style.animation = 'none';
                                fill.offsetHeight; // trigger reflow
                                fill.style.animation = 'toastCountdown 5s linear forwards';
                            }

                            // Đúng 5 giây (5000ms) sẽ tự động đóng thông báo
                            couponToastTimer = setTimeout(() => {
                                hideCouponToast5s();
                            }, 5000);
                        }

                        function hideCouponToast5s() {
                            const toast = document.getElementById('couponToast5s');
                            if (toast) {
                                toast.style.animation = 'slideOutToast 0.3s cubic-bezier(0.16, 1, 0.3, 1) forwards';
                                setTimeout(() => {
                                    toast.style.display = 'none';
                                    toast.style.animation = '';
                                }, 300);
                            }
                        }

                        function applyCartCouponCode() {
                            const input = document.getElementById('cartCouponInput');
                            if (!input) return;
                            const rawCode = input.value.trim().toUpperCase();
                            if (!rawCode) {
                                showCouponToast5s('⚠️ Thông Báo Voucher', 'Vui lòng nhập mã khuyến mãi để nhận ưu đãi!', false);
                                input.focus();
                                return;
                            }

                            // 1. Lấy tiền gốc giỏ hàng (subtotal)
                            let subtotal = 0;
                            const subtotalEl = document.getElementById('cartSubtotalDisplay');
                            if (subtotalEl) {
                                subtotal = parseInt(subtotalEl.innerText.replace(/[^\d]/g, ''), 10);
                            }
                            if (!subtotal || isNaN(subtotal) || subtotal <= 0) {
                                subtotal = <c:out value="${sessionScope.totalCartPrice != null ? sessionScope.totalCartPrice : 0}" />;
                            }
                            if (!subtotal || isNaN(subtotal) || subtotal <= 0) {
                                subtotal = 3300000;
                            }

                            // 2. Xác định số % giảm giá
                            let percent = 0;
                            const flashActive = localStorage.getItem('flash_sale_active') === 'true';
                            const flashVoucher = localStorage.getItem('flash_sale_voucher');
                            const flashPercent = parseInt(localStorage.getItem('flash_sale_percent'), 10);

                            if (flashActive && flashVoucher && rawCode === flashVoucher.toUpperCase() && !isNaN(flashPercent) && flashPercent > 0) {
                                percent = flashPercent;
                            } else {
                                const match = rawCode.match(/\d+/);
                                if (match) {
                                    percent = parseInt(match[0], 10);
                                    if (percent > 90) percent = 90;
                                    if (percent < 5) percent = 5;
                                } else if (rawCode === 'FREESHIP' || rawCode === 'VIP' || rawCode === 'BADMINTON') {
                                    percent = 15;
                                } else if (rawCode === 'CYBER' || rawCode === 'ADMIN' || rawCode === 'SUMMER') {
                                    percent = 20;
                                } else {
                                    percent = 10;
                                }
                            }

                            // 3. CÔNG THỨC: tiền gốc * (1 - số %)
                            const ratio = 1 - (percent / 100);
                            const newGrandTotal = Math.round(subtotal * ratio);
                            const discountAmount = subtotal - newGrandTotal;

                            const formatVN = (num) => new Intl.NumberFormat('vi-VN').format(num) + ' đồng';

                            // 4. Trừ thẳng vào tổng giỏ hàng & Cập nhật UI
                            const discountRow = document.getElementById('cartDiscountRow');
                            const appliedCodeDisplay = document.getElementById('cartAppliedCodeDisplay');
                            const discountPercentDisplay = document.getElementById('cartDiscountPercentDisplay');
                            const discountAmountDisplay = document.getElementById('cartDiscountAmountDisplay');
                            const grandTotalDisplay = document.getElementById('cartGrandTotalDisplay');

                            if (discountRow) discountRow.style.setProperty('display', 'flex', 'important');
                            if (appliedCodeDisplay) appliedCodeDisplay.innerText = rawCode;
                            if (discountPercentDisplay) discountPercentDisplay.innerText = percent;
                            if (discountAmountDisplay) discountAmountDisplay.innerText = '-' + formatVN(discountAmount);
                            if (grandTotalDisplay) {
                                const oldTotal = parseInt(grandTotalDisplay.innerText.replace(/[^\d]/g, '') || '0', 10);
                                animatePriceNumber(grandTotalDisplay, oldTotal, newGrandTotal, false);
                                grandTotalDisplay.style.color = '#059669';
                            }

                            // Lưu vào sessionStorage để trang Checkout tự động nhận
                            sessionStorage.setItem('badminton_applied_coupon', JSON.stringify({
                                code: rawCode,
                                percent: percent,
                                discountAmount: discountAmount,
                                newGrandTotal: newGrandTotal
                            }));

                            // 5. HIỂN THỊ THÔNG BÁO ĐÚNG 5 GIÂY
                            showCouponToast5s(
                                '🎉 Áp Dụng Mã Ưu Đãi Thành Công! (5 giây)',
                                'Mã <strong>' + rawCode + '</strong> đã kích hoạt: Chiết khấu <strong>' + percent + '%</strong> (-' + formatVN(discountAmount) + ').<br>Tổng thanh toán mới đã trừ thẳng: <strong class="text-success">' + formatVN(newGrandTotal) + '</strong>'
                            );
                        }

                        // Tự động khôi phục mã nếu đã lưu trong session
                        document.addEventListener('DOMContentLoaded', function () {
                            try {
                                const saved = sessionStorage.getItem('badminton_applied_coupon');
                                if (saved) {
                                    const data = JSON.parse(saved);
                                    const input = document.getElementById('cartCouponInput');
                                    if (input && data.code) {
                                        input.value = data.code;
                                        applyCartCouponCode();
                                    }
                                }
                            } catch (e) { }
                        });
                    </script>
                    <script>
                        function animatePriceNumber(element, startVal, endVal, isUp, duration = 380) {
                            if (!element) return;
                            const diff = endVal - startVal;
                            if (diff === 0) return;

                            element.classList.remove('price-roll-up', 'price-roll-down');
                            void element.offsetWidth; // Trigger reflow
                            element.classList.add(isUp ? 'price-roll-up' : 'price-roll-down');

                            const startTime = performance.now();
                            const formatVN = (num) => new Intl.NumberFormat('vi-VN').format(Math.round(num)) + ' đồng';

                            function step(currentTime) {
                                const elapsed = currentTime - startTime;
                                const progress = Math.min(elapsed / duration, 1);
                                const ease = 1 - Math.pow(1 - progress, 3);
                                const currentVal = startVal + diff * ease;
                                element.innerText = formatVN(currentVal);

                                if (progress < 1) {
                                    requestAnimationFrame(step);
                                } else {
                                    element.innerText = formatVN(endVal);
                                    setTimeout(() => {
                                        element.classList.remove('price-roll-up', 'price-roll-down');
                                    }, 400);
                                }
                            }
                            requestAnimationFrame(step);
                        }

                        function recalculateCartTotals(isUp) {
                            let subtotal = 0;
                            let totalCount = 0;
                            const rows = document.querySelectorAll('.cart-table-row');
                            rows.forEach(r => {
                                const priceEl = r.querySelector('.item-unit-price');
                                const qtyInput = r.querySelector('.qty-input');
                                const price = Number(priceEl?.getAttribute('data-price')) || 0;
                                const qty = Number(qtyInput?.value) || 0;
                                subtotal += (price * qty);
                                totalCount += qty;
                            });

                            // 1. Cập nhật Tạm Tính với hiệu ứng nhảy số
                            const subtotalEl = document.getElementById('cartSubtotalDisplay');
                            const oldSubtotal = parseInt(subtotalEl?.innerText.replace(/[^\d]/g, '') || '0', 10);
                            animatePriceNumber(subtotalEl, oldSubtotal, subtotal, isUp);

                            // 2. Tính lại mã giảm giá nếu đang áp dụng
                            let discountAmount = 0;
                            let percent = 0;
                            const appliedPercentEl = document.getElementById('cartDiscountPercentDisplay');
                            if (appliedPercentEl && appliedPercentEl.innerText) {
                                percent = parseInt(appliedPercentEl.innerText, 10) || 0;
                            }
                            if (percent > 0) {
                                discountAmount = Math.round(subtotal * (percent / 100));
                                const discountEl = document.getElementById('cartDiscountAmountDisplay');
                                if (discountEl) {
                                    discountEl.innerText = '-' + new Intl.NumberFormat('vi-VN').format(discountAmount) + ' đồng';
                                }
                            }

                            // 3. Cập nhật Tổng Thanh Toán với hiệu ứng nhảy số
                            const grandTotalEl = document.getElementById('cartGrandTotalDisplay');
                            const oldGrandTotal = parseInt(grandTotalEl?.innerText.replace(/[^\d]/g, '') || '0', 10);
                            const newGrandTotal = Math.max(0, subtotal - discountAmount);
                            animatePriceNumber(grandTotalEl, oldGrandTotal, newGrandTotal, isUp);

                            // 4. Cập nhật Badge số lượng giỏ hàng trên Header
                            const badges = document.querySelectorAll('.cart-badge, .header-cart-badge, #cartCountBadge');
                            badges.forEach(b => {
                                b.textContent = totalCount;
                                b.style.display = totalCount > 0 ? 'inline-flex' : 'none';
                            });
                        }

                        async function syncCartQuantityAjax(productId, quantity) {
                            try {
                                const contextPath = window.location.pathname.startsWith('/badmintonshop.vn') ? '/badmintonshop.vn' : '';
                                const csrfToken = document.querySelector('input[name="csrfToken"]')?.value || '';
                                await fetch(contextPath + '/cart', {
                                    method: 'POST',
                                    headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                                    body: new URLSearchParams({
                                        action: 'update',
                                        productId: String(productId),
                                        quantity: String(quantity),
                                        csrfToken: csrfToken
                                    })
                                });
                            } catch (e) {
                                console.warn('[Cart] Lỗi đồng bộ ngầm:', e);
                            }
                        }

                        document.addEventListener('DOMContentLoaded', function () {
                            var minusButtons = document.querySelectorAll('.btn-qty-minus');
                            var plusButtons = document.querySelectorAll('.btn-qty-plus');

                            minusButtons.forEach(function (btn) {
                                btn.addEventListener('click', function (e) {
                                    e.preventDefault();
                                    var productId = this.getAttribute('data-id');
                                    var row = this.closest('tr');
                                    var qtyInput = row.querySelector('.qty-input');
                                    var currentQty = parseInt(qtyInput ? qtyInput.value : '1', 10);
                                    var newQty = currentQty - 1;

                                    if (newQty <= 0) {
                                        if (confirm('Bạn có muốn xóa sản phẩm này khỏi giỏ hàng không?')) {
                                            row.style.transition = 'all 0.35s ease';
                                            row.style.opacity = '0';
                                            row.style.transform = 'translateX(-30px)';
                                            setTimeout(function () {
                                                row.remove();
                                                recalculateCartTotals(false);
                                            }, 350);
                                            syncCartQuantityAjax(productId, 0);
                                        }
                                        return;
                                    }

                                    // Cập nhật số lượng
                                    qtyInput.value = newQty;
                                    this.setAttribute('data-qty', newQty - 1);
                                    var plusBtn = row.querySelector('.btn-qty-plus');
                                    if (plusBtn) plusBtn.setAttribute('data-qty', newQty + 1);

                                    // Chuyển động nhảy số giảm cho Thành Tiền của dòng
                                    var priceEl = row.querySelector('.item-unit-price');
                                    var unitPrice = parseInt(priceEl ? priceEl.getAttribute('data-price') : '0', 10);
                                    var itemSubtotalEl = row.querySelector('.item-subtotal-display');
                                    var oldItemTotal = currentQty * unitPrice;
                                    var newItemTotal = newQty * unitPrice;
                                    animatePriceNumber(itemSubtotalEl, oldItemTotal, newItemTotal, false);

                                    // Tính lại tổng tiền và nhảy số giảm
                                    recalculateCartTotals(false);

                                    // Đồng bộ ngầm server
                                    syncCartQuantityAjax(productId, newQty);
                                });
                            });

                            plusButtons.forEach(function (btn) {
                                btn.addEventListener('click', function (e) {
                                    e.preventDefault();
                                    var productId = this.getAttribute('data-id');
                                    var row = this.closest('tr');
                                    var qtyInput = row.querySelector('.qty-input');
                                    var currentQty = parseInt(qtyInput ? qtyInput.value : '1', 10);
                                    var newQty = currentQty + 1;

                                    // Cập nhật số lượng
                                    qtyInput.value = newQty;
                                    this.setAttribute('data-qty', newQty + 1);
                                    var minusBtn = row.querySelector('.btn-qty-minus');
                                    if (minusBtn) minusBtn.setAttribute('data-qty', newQty - 1);

                                    // Chuyển động nhảy số tăng cho Thành Tiền của dòng
                                    var priceEl = row.querySelector('.item-unit-price');
                                    var unitPrice = parseInt(priceEl ? priceEl.getAttribute('data-price') : '0', 10);
                                    var itemSubtotalEl = row.querySelector('.item-subtotal-display');
                                    var oldItemTotal = currentQty * unitPrice;
                                    var newItemTotal = newQty * unitPrice;
                                    animatePriceNumber(itemSubtotalEl, oldItemTotal, newItemTotal, true);

                                    // Tính lại tổng tiền và nhảy số tăng
                                    recalculateCartTotals(true);

                                    // Đồng bộ ngầm server
                                    syncCartQuantityAjax(productId, newQty);
                                });
                            });
                        });

                        // JS NỔI LÊN 5 GIÂY LÀ DỪNG CHO THÔNG BÁO THÊM GIỎ HÀNG THÀNH CÔNG
                        function dismissCartToast5s() {
                            var toasts = document.querySelectorAll('.cart-floating-toast-5s');
                            toasts.forEach(function (toast) {
                                toast.style.transition = 'all 0.5s cubic-bezier(0.16, 1, 0.3, 1)';
                                toast.style.opacity = '0';
                                toast.style.transform = 'translateY(-30px) scale(0.92)';
                                setTimeout(function () {
                                    if (toast && toast.parentNode) {
                                        toast.parentNode.removeChild(toast);
                                    }
                                }, 500);
                            });
                        }

                        // Tự động tắt sau đúng 5000ms (5 giây)
                        document.addEventListener('DOMContentLoaded', function () {
                            var toasts = document.querySelectorAll('.cart-floating-toast-5s');
                            if (toasts.length > 0) {
                                setTimeout(function () {
                                    dismissCartToast5s();
                                }, 5000);
                            }
                        });

                        // Hàm JavaScript toàn cục để gọi toast nổi 5s khi thêm sản phẩm qua Ajax/Fetch nếu cần
                        window.showCartSuccessToast5s = function (productTitle) {
                            var old = document.getElementById('cartFloatingToast5s');
                            if (old && old.parentNode) old.parentNode.removeChild(old);

                            var toast = document.createElement('div');
                            toast.id = 'cartFloatingToast5s';
                            toast.className = 'cart-floating-toast-5s shadow-lg d-flex align-items-center gap-3';
                            toast.setAttribute('role', 'alert');
                            toast.innerHTML =
                                '<div class="toast-icon-box"><i class="bi bi-check2-circle"></i></div>' +
                                '<div class="flex-grow-1 pe-2">' +
                                '  <div class="fw-bold text-white small mb-0.5">Thành Công!</div>' +
                                '  <div class="toast-message-text" style="color: #ffffff; font-weight: 700;">Đã thêm "' + (productTitle || 'Sản phẩm') + '" vào giỏ hàng thành công!</div>' +
                                '</div>' +
                                '<button type="button" class="btn btn-sm text-white-50 p-0 border-0 bg-transparent" onclick="dismissCartToast5s()" title="Đóng" style="font-size: 1.25rem;">' +
                                '  <i class="bi bi-x-lg"></i>' +
                                '</button>' +
                                '<div class="toast-progress-bar-5s"></div>';

                            document.body.appendChild(toast);
                            setTimeout(function () {
                                dismissCartToast5s();
                            }, 5000);
                        };
                    </script>
                </body>

                </html>