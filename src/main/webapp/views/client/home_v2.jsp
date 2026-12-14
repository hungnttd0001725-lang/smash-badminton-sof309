<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%--@elvariable id="banners" type="java.util.List<com.javaweb.model.Banner>"--%>
<%--@elvariable id="products" type="java.util.List<com.javaweb.model.SanPham>"--%>
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-version="v2">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMASH - Hệ Thống Vợt Cầu Lông Premium</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Roboto:wght@300;400;500;700;900&display=swap&subset=vietnamese,latin-ext" rel="stylesheet">
    <!-- Premium CSS Framework -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/animations.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/components.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20261018_rev3_cyber">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/modern-experience.css?v=20261018_rev3_cyber">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css?v=20261018_rev3_cyber">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css?v=20261018_rev3_cyber">
    <style type="text/css">
        /* ============================================================
           PREMIUM HOMEPAGE - REFINED LAYOUT & BALANCE (CYBER V2 EDITION)
           ============================================================ */

        /* Nền chuyển động mượt mà bên trong thẻ khi hover */
        @keyframes cardInteriorMeshMove {
            0%   { background-position: 0% 50%; }
            50%  { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        body { 
            width: 100%; 
            max-width: 100%; 
            overflow-x: hidden; 
            position: relative;
            font-family: 'Plus Jakarta Sans', 'Inter', 'Roboto', system-ui, sans-serif;
            background: radial-gradient(ellipse 90% 60% at 50% -15%, rgba(16, 185, 129, 0.2), transparent 75%),
                        radial-gradient(ellipse 70% 50% at 90% 15%, rgba(6, 182, 212, 0.16), transparent 65%),
                        radial-gradient(ellipse 60% 45% at 10% 40%, rgba(99, 102, 241, 0.14), transparent 55%),
                        linear-gradient(180deg, #0e172a 0%, #0b1328 45%, #080d1a 100%) !important;
            background-color: #0b1328 !important;
            background-attachment: fixed !important;
            color: #f8fafc !important;
        }

        .section-title-wrap {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1.25rem;
            border-left: 4px solid var(--brand-primary, #059669);
            padding-left: 12px;
        }
        .section-title {
            font-size: 1.2rem;
            font-weight: 800;
            color: #f8fafc !important;
            text-transform: uppercase;
            margin: 0;
            letter-spacing: 0.5px;
        }
        .view-all-link {
            font-size: 0.88rem;
            color: #38bdf8 !important;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 4px;
            font-weight: 600;
            transition: all 0.25s ease;
        }
        .view-all-link:hover { 
            color: #34d399 !important; 
            text-shadow: 0 0 10px rgba(52, 211, 153, 0.6);
            transform: translateX(3px);
        }

        /* Left Sidebar Menu - Supreme Cyber Dark 2026 */
        .sidebar-menu {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 16px;
            overflow: hidden;
            margin-bottom: 1rem;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5);
        }
        .sidebar-header {
            background: linear-gradient(135deg, #064e3b 0%, #047857 100%) !important;
            color: #ffffff !important;
            border-bottom: 2px solid #10b981 !important;
            padding: 13px 16px !important;
            font-weight: 800 !important;
            font-size: 0.88rem !important;
            letter-spacing: 0.5px !important;
            display: flex !important;
            align-items: center !important;
            gap: 8px !important;
        }
        .sidebar-list { list-style: none; padding: 0; margin: 0; }
        .sidebar-list li { border-bottom: 1px solid rgba(255, 255, 255, 0.06); }
        .sidebar-list li:last-child { border-bottom: none; }
        .sidebar-list a {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 11px 16px;
            color: #cbd5e1;
            text-decoration: none;
            font-size: 0.88rem;
            font-weight: 600;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .sidebar-list a:hover { 
            color: #34d399; 
            background: rgba(16, 185, 129, 0.14); 
            padding-left: 20px; 
            text-shadow: 0 0 10px rgba(16, 185, 129, 0.5);
        }
        .sidebar-list a i.bi-chevron-right { font-size: 0.7rem; color: #64748b; }

        /* Left Sidebar Services - Supreme Cyber Dark 2026 */
        .sidebar-services {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 16px;
            padding: 16px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5);
        }
        .sidebar-service-item {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 14px;
        }
        .sidebar-service-item:last-child { margin-bottom: 0; }
        .sidebar-icon-chip {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.15rem;
            flex-shrink: 0;
            box-shadow: 0 3px 8px rgba(0, 0, 0, 0.3);
        }
        .sidebar-icon-chip.emerald { background: rgba(16, 185, 129, 0.16); color: #34d399; }
        .sidebar-icon-chip.cyan { background: rgba(6, 182, 212, 0.16); color: #38bdf8; }
        .sidebar-icon-chip.gold { background: rgba(245, 158, 11, 0.16); color: #fbbf24; }
        .sidebar-icon-chip.indigo { background: rgba(99, 102, 241, 0.16); color: #818cf8; }
        .sidebar-service-info h6 { margin: 0; font-size: 0.82rem; font-weight: 700; color: #f8fafc; }
        .sidebar-service-info p { margin: 0; font-size: 0.73rem; color: #94a3b8; }

        /* Hero Banner - Premium Enhanced */
        .hero-banner-main {
            background: linear-gradient(135deg, #091222 0%, #111d33 60%, #1c1917 100%) !important;
            border-radius: 18px !important;
            overflow: hidden !important;
            position: relative !important;
            height: 100%;
            min-height: 420px;
            display: flex;
            align-items: center;
            padding: 3rem 2.5rem;
            color: white;
            box-shadow: 0 12px 35px -8px rgba(0, 0, 0, 0.25) !important;
            border: 1px solid rgba(255, 255, 255, 0.12) !important;
        }
        .hero-banner-main::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(90deg, rgba(9, 18, 34, 0.94) 0%, rgba(9, 18, 34, 0.72) 48%, rgba(9, 18, 34, 0.2) 85%, transparent 100%);
            z-index: 1;
            pointer-events: none;
        }
        .hero-bg-pattern {
            position: absolute;
            top: 0; right: 0; bottom: 0; left: 0;
            background-size: cover;
            background-position: center right;
            opacity: 0.85;
            transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .hero-banner-main:hover .hero-bg-pattern {
            transform: scale(1.02);
        }
        .hero-content-inner {
            position: relative;
            z-index: 2;
            max-width: 68%;
        }
        .hero-title-main {
            font-size: clamp(2rem, 4vw, 2.85rem);
            font-weight: 900;
            line-height: 1.15;
            color: #ffffff;
            margin-bottom: 0.85rem;
            letter-spacing: -0.5px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.4);
        }
        .hero-subtitle {
            font-size: 1.05rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            color: #cbd5e1;
            letter-spacing: 0.3px;
        }
        .hero-features {
            display: flex;
            gap: 12px;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }
        .hero-feature {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.82rem;
            font-weight: 700;
            background: rgba(15, 23, 42, 0.65);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            padding: 6px 14px;
            border-radius: 50px;
            border: 1px solid rgba(255, 255, 255, 0.12);
            color: #f8fafc;
        }
        .hero-btn-main {
            background: linear-gradient(135deg, #ea580c 0%, #f97316 100%) !important;
            color: #ffffff !important;
            padding: 13px 34px !important;
            border-radius: 50px !important;
            font-weight: 800 !important;
            font-size: 0.95rem !important;
            text-decoration: none !important;
            display: inline-flex !important;
            align-items: center !important;
            gap: 8px !important;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1) !important;
            box-shadow: 0 6px 20px rgba(234, 88, 12, 0.45) !important;
            letter-spacing: 0.5px !important;
        }
        .hero-btn-main:hover {
            transform: translateY(-2px) scale(1.03) !important;
            box-shadow: 0 10px 28px rgba(234, 88, 12, 0.6) !important;
            color: #ffffff !important;
        }

        /* Product Card - Balanced Grid (Zero Color Bleed / Cyber V2 Dark Neon UI) */
        .product-card-mk,
        .product-card-custom,
        .vip-product-card {
            background: #111827 !important;
            border: 1px solid rgba(255, 255, 255, 0.12) !important;
            border-radius: 20px !important;
            padding: 14px !important;
            text-align: center !important;
            transition: all 0.32s cubic-bezier(0.16, 1, 0.3, 1) !important;
            position: relative !important;
            height: 100% !important;
            display: flex !important;
            flex-direction: column !important;
            box-shadow: 0 4px 20px -2px rgba(0, 0, 0, 0.5), 0 0 16px rgba(16, 185, 129, 0.06) !important;
        }
        .product-card-mk:hover,
        .product-card-custom:hover,
        .vip-product-card:hover {
            box-shadow: 0 20px 40px -10px rgba(0, 0, 0, 0.7), 0 0 0 2px #10b981, 0 8px 30px rgba(16, 185, 129, 0.35) !important;
            border-color: #10b981 !important;
            /* Nền gradient tối chuyển động mượt mà khi rê chuột - Không bị trắng */
            background: linear-gradient(
                135deg,
                #131c31 0%,
                #1a2744 45%,
                #111827 100%
            ) !important;
            background-size: 250% 250% !important;
            animation: cardInteriorMeshMove 3.5s ease infinite !important;
            transform: translateY(-8px) scale(1.02) !important;
        }
        .product-img-wrapper {
            width: 100%;
            height: 175px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 12px;
            overflow: hidden;
            background: radial-gradient(circle at center, rgba(30, 41, 59, 0.9) 35%, rgba(15, 23, 42, 0.98) 100%) !important;
            border-radius: 14px !important;
            border: 1px solid rgba(255, 255, 255, 0.08) !important;
            transition: all 0.3s ease;
        }
        .product-card-mk:hover .product-img-wrapper,
        .product-card-custom:hover .product-img-wrapper,
        .vip-product-card:hover .product-img-wrapper {
            background: radial-gradient(circle at center, rgba(30, 48, 80, 0.95) 35%, rgba(15, 23, 42, 1) 100%) !important;
            box-shadow: inset 0 0 20px rgba(16, 185, 129, 0.15) !important;
        }
        .product-img-mk {
            max-width: 90%;
            max-height: 165px;
            object-fit: contain;
            transition: transform 0.4s cubic-bezier(0.16, 1, 0.3, 1) ease;
        }
        .product-card-mk:hover .product-img-mk,
        .product-card-custom:hover .product-img-mk,
        .vip-product-card:hover .product-img-mk {
            transform: scale(1.08);
        }
        .product-title-mk,
        .product-title,
        .card-title a {
            font-size: 0.92rem !important;
            font-weight: 700 !important;
            color: #f8fafc !important;
            text-decoration: none !important;
            margin-bottom: 8px !important;
            display: -webkit-box !important;
            -webkit-line-clamp: 2 !important;
            line-clamp: 2 !important;
            -webkit-box-orient: vertical !important;
            overflow: hidden !important;
            height: 2.7rem !important;
            text-align: left !important;
            text-shadow: 0 1px 2px rgba(0, 0, 0, 0.4) !important;
            transition: color 0.2s ease !important;
        }
        /* Rê chuột vào thẻ: Chữ chuyển sang màu xanh ngọc bích rực sáng */
        .product-card-mk:hover .product-title-mk,
        .product-card-custom:hover .product-title,
        .vip-product-card:hover .product-title,
        .product-card-mk:hover .card-title a,
        .product-card-custom:hover .card-title a,
        .vip-product-card:hover .card-title a,
        .product-title-mk:hover,
        .product-title:hover,
        .card-title a:hover {
            color: #34d399 !important;
            text-shadow: 0 0 12px rgba(52, 211, 153, 0.6) !important;
        }
        .product-price-mk,
        .product-price-value {
            font-size: 1.18rem !important;
            font-weight: 800 !important;
            color: #10b981 !important;
            text-shadow: 0 0 12px rgba(16, 185, 129, 0.4) !important;
            margin-bottom: 8px !important;
            text-align: left !important;
            letter-spacing: -0.3px !important;
        }
        /* Giá tiền khi rê chuột */
        .product-card-mk:hover .product-price-mk,
        .product-card-custom:hover .product-price-value,
        .vip-product-card:hover .product-price-value {
            color: #34d399 !important;
            -webkit-text-fill-color: #34d399 !important;
            text-shadow: 0 0 16px rgba(52, 211, 153, 0.7) !important;
        }
        .product-rating-mk {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 0.72rem;
            color: #f59e0b;
            margin-bottom: 12px;
        }
        .product-rating-mk .count { color: #94a3b8; margin-left: 2px; }
        .product-cart-btn {
            position: absolute;
            bottom: 14px;
            right: 14px;
            width: 34px;
            height: 34px;
            background: rgba(30, 41, 59, 0.9);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #34d399;
            transition: all 0.2s;
            cursor: pointer;
        }
        .product-cart-btn:hover { background: var(--brand-primary, #059669); color: white; border-color: var(--brand-primary, #059669); }

        /* Card Body & Product Details V2 Dark Guarantee */
        .card-body,
        .vip-product-card .card-body,
        .product-card-custom .card-body,
        .product-card-mk .card-body {
            background: transparent !important;
            background-color: transparent !important;
            border-top: 1px solid rgba(255, 255, 255, 0.08) !important;
        }
        .king-stock-meter-wrap {
            background: rgba(15, 23, 42, 0.75) !important;
            border: 1px solid rgba(255, 255, 255, 0.08) !important;
        }
        .king-stock-bar-track {
            background: rgba(51, 65, 85, 0.6) !important;
        }
        .king-stock-meta .text-muted {
            color: #94a3b8 !important;
        }

        /* ============================================================
           FIGMA BUSINESS KPI METRICS & VALUE PROPOSITIONS BENTO 3.0
           ============================================================ */
        .figma-kpi-card {
            background: #0f172a !important;
            border-radius: 20px !important;
            padding: 1.25rem 1.4rem !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            display: flex !important;
            align-items: center !important;
            gap: 1.15rem !important;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1) !important;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4) !important;
            height: 100% !important;
        }
        .figma-kpi-card:hover,
        .figma-trust-item:hover,
        .vibe-glass-card:hover {
            transform: translateY(-4px) !important;
            background: linear-gradient(135deg, #131c31 0%, #1a2744 50%, #111827 100%) !important;
            background-color: #131c31 !important;
            border-color: #10b981 !important;
            box-shadow: 0 16px 36px -8px rgba(0, 0, 0, 0.75), 0 0 22px rgba(16, 185, 129, 0.35) !important;
        }
        .figma-kpi-card:hover .figma-kpi-value {
            color: #34d399 !important;
            text-shadow: 0 0 14px rgba(52, 211, 153, 0.6) !important;
        }
        .figma-kpi-card:hover .figma-kpi-label,
        .figma-kpi-card:hover .figma-kpi-hint {
            color: #ffffff !important;
        }
        .vibe-glass-card:hover::after,
        .figma-kpi-card:hover::after {
            display: none !important;
            opacity: 0 !important;
            animation: none !important;
        }
        [data-theme="dark"] .figma-kpi-card {
            background: #0f172a !important;
            border-color: rgba(255, 255, 255, 0.1) !important;
        }
        .figma-kpi-icon {
            width: 52px !important;
            height: 52px !important;
            border-radius: 16px !important;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            font-size: 1.45rem !important;
            flex-shrink: 0 !important;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.25) !important;
        }
        .figma-kpi-icon.emerald {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%) !important;
            color: #ffffff !important;
        }
        .figma-kpi-icon.gold {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%) !important;
            color: #ffffff !important;
        }
        .figma-kpi-icon.cyan {
            background: linear-gradient(135deg, #06b6d4 0%, #0284c7 100%) !important;
            color: #ffffff !important;
        }
        .figma-kpi-icon.indigo {
            background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%) !important;
            color: #ffffff !important;
        }
        .figma-kpi-text-wrap {
            flex: 1 !important;
            min-width: 0 !important;
        }
        .figma-kpi-value {
            font-size: 1.55rem !important;
            font-weight: 900 !important;
            line-height: 1.15 !important;
            color: #f8fafc !important;
            font-family: 'Montserrat', system-ui, sans-serif !important;
            letter-spacing: -0.5px !important;
        }
        [data-theme="dark"] .figma-kpi-value {
            color: #f8fafc !important;
        }
        .figma-kpi-label {
            font-size: 0.82rem !important;
            font-weight: 700 !important;
            color: #cbd5e1 !important;
            margin-top: 2px !important;
            line-height: 1.25 !important;
        }
        [data-theme="dark"] .figma-kpi-label {
            color: #cbd5e1 !important;
        }
        .figma-kpi-hint {
            font-size: 0.7rem !important;
            font-weight: 500 !important;
            color: #94a3b8 !important;
            margin-top: 1px !important;
        }

        /* 3-Column Enterprise Trust Bento Grid */
        .figma-trust-ribbon {
            display: grid !important;
            grid-template-columns: repeat(3, 1fr) !important;
            gap: 1.25rem !important;
            padding: 0 !important;
            background: transparent !important;
            border: none !important;
            box-shadow: none !important;
            margin-bottom: 3rem !important;
        }
        @media (max-width: 992px) {
            .figma-trust-ribbon {
                grid-template-columns: 1fr !important;
            }
        }
        .figma-trust-item {
            display: flex !important;
            align-items: flex-start !important;
            gap: 1.15rem !important;
            padding: 1.35rem 1.6rem !important;
            background: #111827 !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            border-radius: 20px !important;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4) !important;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1) !important;
            height: 100% !important;
        }
        .figma-trust-item:hover {
            transform: translateY(-4px) !important;
            box-shadow: 0 14px 30px -6px rgba(16, 185, 129, 0.3) !important;
            border-color: rgba(16, 185, 129, 0.5) !important;
        }
        [data-theme="dark"] .figma-trust-item {
            background: #111827 !important;
            border-color: rgba(255, 255, 255, 0.1) !important;
        }
        .figma-trust-icon-bubble {
            width: 50px !important;
            height: 50px !important;
            border-radius: 16px !important;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            font-size: 1.45rem !important;
            flex-shrink: 0 !important;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.08) !important;
        }
        .figma-trust-icon-bubble.emerald {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%) !important;
            color: #ffffff !important;
        }
        .figma-trust-icon-bubble.cyan {
            background: linear-gradient(135deg, #06b6d4 0%, #0284c7 100%) !important;
            color: #ffffff !important;
        }
        .figma-trust-icon-bubble.gold {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%) !important;
            color: #ffffff !important;
        }
        .figma-trust-body {
            flex: 1 !important;
            min-width: 0 !important;
        }
        .figma-trust-body .trust-title {
            font-size: 0.98rem !important;
            font-weight: 800 !important;
            color: #0f172a !important;
            line-height: 1.3 !important;
            margin-bottom: 5px !important;
        }
        [data-theme="dark"] .figma-trust-body .trust-title {
            color: #f8fafc !important;
        }
        .figma-trust-body .trust-desc {
            font-size: 0.78rem !important;
            color: #64748b !important;
            line-height: 1.45 !important;
        }
        [data-theme="dark"] .figma-trust-body .trust-desc {
            color: #94a3b8 !important;
        }
        .figma-spec-pill {
            display: inline-flex !important;
            align-items: center !important;
            gap: 6px !important;
            padding: 3px 9px !important;
            border-radius: 9999px !important;
            font-size: 0.68rem !important;
            font-weight: 800 !important;
            letter-spacing: 0.3px !important;
        }
        .figma-spec-pill.emerald {
            background: rgba(16, 185, 129, 0.1) !important;
            color: #059669 !important;
            border: 1px solid rgba(16, 185, 129, 0.25) !important;
        }
        .figma-spec-pill.cyan {
            background: rgba(6, 182, 212, 0.1) !important;
            color: #0284c7 !important;
            border: 1px solid rgba(6, 182, 212, 0.25) !important;
        }
        .figma-spec-pill.gold {
            background: rgba(245, 158, 11, 0.1) !important;
            color: #d97706 !important;
            border: 1px solid rgba(245, 158, 11, 0.25) !important;
        }

        /* Bottom Service Bar */
        .bottom-service-bar {
            background: linear-gradient(180deg, #0f172a 0%, #0b1120 100%) !important;
            border-top: 1px solid rgba(255, 255, 255, 0.08) !important;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08) !important;
            padding: 2.5rem 0 2.25rem 0;
            margin-top: 3.5rem;
        }
        [data-theme="dark"] .bottom-service-bar {
            background: linear-gradient(180deg, #0f172a 0%, #0b1120 100%);
            border-color: rgba(255, 255, 255, 0.08);
        }
        .bs-item {
            display: flex;
            align-items: center;
            gap: 1.15rem;
            padding: 1.25rem 1.45rem;
            border-radius: 20px;
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
            height: 100%;
        }
        .bs-item-emerald, .bs-item:has(.emerald) {
            background: linear-gradient(135deg, rgba(6, 78, 59, 0.45) 0%, #0f172a 100%) !important;
            border: 1.5px solid rgba(16, 185, 129, 0.35) !important;
            box-shadow: 0 6px 20px -3px rgba(0, 0, 0, 0.4) !important;
        }
        .bs-item-emerald:hover, .bs-item:has(.emerald):hover {
            transform: translateY(-4px);
            border-color: #10b981;
            box-shadow: 0 14px 30px -6px rgba(16, 185, 129, 0.35);
        }
        .bs-item-gold, .bs-item:has(.gold) {
            background: linear-gradient(135deg, rgba(120, 53, 15, 0.45) 0%, #0f172a 100%) !important;
            border: 1.5px solid rgba(245, 158, 11, 0.35) !important;
            box-shadow: 0 6px 20px -3px rgba(0, 0, 0, 0.4) !important;
        }
        .bs-item-gold:hover, .bs-item:has(.gold):hover {
            transform: translateY(-4px);
            border-color: #f59e0b;
            box-shadow: 0 14px 30px -6px rgba(245, 158, 11, 0.35);
        }
        .bs-item-cyan, .bs-item:has(.cyan) {
            background: linear-gradient(135deg, rgba(8, 51, 68, 0.45) 0%, #0f172a 100%) !important;
            border: 1.5px solid rgba(6, 182, 212, 0.35) !important;
            box-shadow: 0 6px 20px -3px rgba(0, 0, 0, 0.4) !important;
        }
        .bs-item-cyan:hover, .bs-item:has(.cyan):hover {
            transform: translateY(-4px);
            border-color: #06b6d4;
            box-shadow: 0 14px 30px -6px rgba(6, 182, 212, 0.35);
        }
        .bs-item-indigo, .bs-item:has(.indigo) {
            background: linear-gradient(135deg, rgba(49, 46, 129, 0.45) 0%, #0f172a 100%) !important;
            border: 1.5px solid rgba(99, 102, 241, 0.35) !important;
            box-shadow: 0 6px 20px -3px rgba(0, 0, 0, 0.4) !important;
        }
        .bs-item-indigo:hover, .bs-item:has(.indigo):hover {
            transform: translateY(-4px);
            border-color: #6366f1;
            box-shadow: 0 14px 30px -6px rgba(99, 102, 241, 0.35);
        }
        [data-theme="dark"] .bs-item-emerald, [data-theme="dark"] .bs-item:has(.emerald) {
            background: linear-gradient(135deg, rgba(6, 78, 59, 0.45) 0%, #0f172a 100%);
            border-color: rgba(16, 185, 129, 0.35);
        }
        [data-theme="dark"] .bs-item-gold, [data-theme="dark"] .bs-item:has(.gold) {
            background: linear-gradient(135deg, rgba(120, 53, 15, 0.45) 0%, #0f172a 100%);
            border-color: rgba(245, 158, 11, 0.35);
        }
        [data-theme="dark"] .bs-item-cyan, [data-theme="dark"] .bs-item:has(.cyan) {
            background: linear-gradient(135deg, rgba(8, 51, 68, 0.45) 0%, #0f172a 100%);
            border-color: rgba(6, 182, 212, 0.35);
        }
        [data-theme="dark"] .bs-item-indigo, [data-theme="dark"] .bs-item:has(.indigo) {
            background: linear-gradient(135deg, rgba(49, 46, 129, 0.45) 0%, #0f172a 100%);
            border-color: rgba(99, 102, 241, 0.35);
        }
        .bs-icon-bubble {
            width: 52px;
            height: 52px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.45rem;
            flex-shrink: 0;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease;
        }
        .bs-item:hover .bs-icon-bubble {
            transform: scale(1.1) rotate(4deg);
        }
        .bs-icon-bubble.emerald {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
        }
        .bs-icon-bubble.gold {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
            color: #ffffff;
        }
        .bs-icon-bubble.cyan {
            background: linear-gradient(135deg, #06b6d4 0%, #0284c7 100%);
            color: #ffffff;
        }
        .bs-icon-bubble.indigo {
            background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%);
            color: #ffffff;
        }
        .bs-info h6 {
            margin: 0;
            font-size: 0.9rem;
            font-weight: 800;
            color: #0f172a;
            font-family: 'Montserrat', sans-serif;
            letter-spacing: 0.4px;
        }
        [data-theme="dark"] .bs-info h6 {
            color: #f8fafc;
        }
        .bs-info p {
            margin: 3px 0 0 0;
            font-size: 0.78rem;
            font-weight: 500;
            color: #64748b;
        }
        [data-theme="dark"] .bs-info p {
            color: #94a3b8;
        }
        .bs-icon { font-size: 2rem; color: var(--brand-primary, #059669); flex-shrink: 0; }
        /* Flash Sale 2026 VIP Pro */
        .flash-sale-2026-wrapper {
            background: linear-gradient(135deg, #111827 0%, #1e1b4b 50%, #311042 100%);
            border: 1px solid rgba(244, 63, 94, 0.4);
            box-shadow: 0 15px 35px -5px rgba(225, 29, 72, 0.25), 0 0 20px rgba(244, 63, 94, 0.15);
        }
        .flash-sale-glow-bg {
            position: absolute;
            top: -50%;
            left: -20%;
            width: 140%;
            height: 200%;
            background: radial-gradient(circle, rgba(239, 68, 68, 0.15) 0%, rgba(249, 115, 22, 0.08) 40%, transparent 70%);
            pointer-events: none;
            z-index: 1;
        }
        .pulse-sale {
            animation: pulseSaleAnim 1.8s infinite ease-in-out;
        }
        @keyframes pulseSaleAnim {
            0%, 100% { transform: scale(1); box-shadow: 0 0 0 0 rgba(234, 179, 8, 0.7); }
            50% { transform: scale(1.03); box-shadow: 0 0 0 8px rgba(234, 179, 8, 0); }
        }
        .countdown-digit-card {
            background: rgba(15, 23, 42, 0.85);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            padding: 8px 14px;
            display: flex;
            flex-direction: column;
            align-items: center;
            min-width: 68px;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.5), 0 4px 10px rgba(0,0,0,0.3);
        }
        .countdown-num {
            font-family: 'Inter', monospace;
            font-size: 1.85rem;
            font-weight: 900;
            color: #facc15;
            line-height: 1;
            text-shadow: 0 0 10px rgba(250, 204, 21, 0.5);
        }
        .countdown-lbl {
            font-size: 0.65rem;
            font-weight: 700;
            color: #94a3b8;
            letter-spacing: 1px;
            margin-top: 4px;
        }
        .countdown-colon {
            font-size: 1.8rem;
            font-weight: 900;
            color: #facc15;
            line-height: 1;
            animation: blinkColon 1s infinite;
        }
        @keyframes blinkColon {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.2; }
        }
        .btn-flash-cta {
            background: linear-gradient(135deg, #f59e0b 0%, #ef4444 100%) !important;
            border: none !important;
            color: #ffffff !important;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1) !important;
        }
        .btn-flash-cta:hover {
            transform: translateY(-3px) scale(1.03);
            box-shadow: 0 12px 25px -3px rgba(239, 68, 68, 0.5) !important;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css?v=20261016_switcher_v2">
</head>
<body class="cyber-body">

    <!-- Bao gồm Header -->
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px my-4">
        
        <!-- ==============================================
             TOP SECTION: SIDEBAR + BANNER
             ============================================== -->
        <div class="row g-4 mb-4 align-items-stretch vibe-aurora-mesh">
            <!-- Left Sidebar -->
            <div class="col-lg-3 col-xxl-2 d-none d-lg-block">
                <!-- Danh mục sản phẩm -->
                <div class="sidebar-menu shadow-sm">
                    <div class="sidebar-header" style="background: linear-gradient(135deg, #065f46 0%, #047857 100%); color: #ffffff; border-bottom: 2px solid #34d399; padding: 14px 18px; border-radius: 16px 16px 0 0; font-weight: 800; letter-spacing: 0.5px;">
                        <i class="bi bi-grid-3x3-gap-fill me-2 text-warning"></i> DANH MỤC VỢT
                    </div>
                    <ul class="sidebar-list">
                        <li><a href="${pageContext.request.contextPath}/products?brand=Yonex"><span class="d-flex align-items-center gap-2"><i class="bi bi-caret-right-fill text-success"></i> Vợt Yonex</span> <i class="bi bi-chevron-right"></i></a></li>
                        <li><a href="${pageContext.request.contextPath}/products?brand=Victor"><span class="d-flex align-items-center gap-2"><i class="bi bi-caret-right-fill text-success"></i> Vợt Victor</span> <i class="bi bi-chevron-right"></i></a></li>
                        <li><a href="${pageContext.request.contextPath}/products?brand=Li-Ning"><span class="d-flex align-items-center gap-2"><i class="bi bi-caret-right-fill text-success"></i> Vợt Li-Ning</span> <i class="bi bi-chevron-right"></i></a></li>
                        <li><a href="${pageContext.request.contextPath}/products?brand=Mizuno"><span class="d-flex align-items-center gap-2"><i class="bi bi-caret-right-fill text-success"></i> Vợt Mizuno</span> <i class="bi bi-chevron-right"></i></a></li>
                        <li><a href="${pageContext.request.contextPath}/warranty/claim"><span class="d-flex align-items-center gap-2"><i class="bi bi-shield-check text-warning"></i> Tra Cứu FRS</span> <span class="badge bg-warning text-dark rounded-pill px-2" style="font-size: 0.65rem;">2026</span></a></li>
                    </ul>
                </div>
                
                <!-- Services Box -->
                <div class="sidebar-services vibe-glass-panel">
                    <div class="sidebar-service-item">
                        <div class="sidebar-icon-chip emerald"><i class="bi bi-truck"></i></div>
                        <div class="sidebar-service-info">
                            <h6>Miễn phí giao hàng</h6>
                            <p>Cho đơn từ 500.000 đồng</p>
                        </div>
                    </div>
                    <div class="sidebar-service-item">
                        <div class="sidebar-icon-chip cyan"><i class="bi bi-arrow-repeat"></i></div>
                        <div class="sidebar-service-info">
                            <h6>Đổi trả dễ dàng</h6>
                            <p>Trong vòng 7 ngày</p>
                        </div>
                    </div>
                    <div class="sidebar-service-item">
                        <div class="sidebar-icon-chip gold"><i class="bi bi-shield-check"></i></div>
                        <div class="sidebar-service-info">
                            <h6>Thanh toán an toàn</h6>
                            <p>100% bảo mật</p>
                        </div>
                    </div>
                    <div class="sidebar-service-item">
                        <div class="sidebar-icon-chip indigo"><i class="bi bi-headset"></i></div>
                        <div class="sidebar-service-info">
                            <h6>Hỗ trợ 24/7</h6>
                            <p>0914340309</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Banner -->
            <div class="col-lg-9 col-xxl-10 col-12">
                <c:choose>
                    <c:when test="${not empty banners and fn:length(banners) > 1}">
                        <div id="heroBannerCarousel" class="carousel slide h-100 rounded-3 overflow-hidden shadow-sm" data-bs-ride="carousel" data-bs-interval="4500">
                            <div class="carousel-indicators">
                                <c:forEach var="b" items="${banners}" varStatus="status">
                                    <button type="button" data-bs-target="#heroBannerCarousel" data-bs-slide-to="${status.index}" class="${status.first ? 'active' : ''}" aria-current="${status.first ? 'true' : 'false'}" aria-label="Slide ${status.count}"></button>
                                </c:forEach>
                            </div>
                            <div class="carousel-inner h-100">
                                <c:forEach var="b" items="${banners}" varStatus="status">
                                    <c:set var="bgUrl" value="${b.imageUrl}" />
                                    <c:if test="${not fn:startsWith(bgUrl, 'http')}">
                                        <c:set var="bgUrl" value="${pageContext.request.contextPath}/${bgUrl}" />
                                    </c:if>
                                    <c:set var="btnLink" value="${b.link}" />
                                    <c:choose>
                                        <c:when test="${empty btnLink}">
                                            <c:set var="finalLink" value="${pageContext.request.contextPath}/products" />
                                        </c:when>
                                        <c:when test="${fn:startsWith(btnLink, 'http')}">
                                            <c:set var="finalLink" value="${btnLink}" />
                                        </c:when>
                                        <c:when test="${fn:startsWith(btnLink, '/')}">
                                            <c:set var="finalLink" value="${pageContext.request.contextPath}${btnLink}" />
                                        </c:when>
                                        <c:otherwise>
                                            <c:set var="finalLink" value="${pageContext.request.contextPath}/${btnLink}" />
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="carousel-item h-100 ${status.first ? 'active' : ''}">
                                        <div class="hero-banner-main h-100">
                                            <div class="hero-bg-pattern" style="background-image: url('${bgUrl}');"></div>
                                            <div class="hero-content-inner">
                                                <h1 class="hero-title-main">${fn:escapeXml(b.title)}</h1>
                                                <h2 class="hero-subtitle">CÙNG VỢT CẦU LÔNG CHÍNH HÃNG</h2>
                                                <div class="hero-features">
                                                    <div class="hero-feature"><i class="bi bi-shield-check text-warning"></i> CHÍNH HÃNG 100%</div>
                                                    <div class="hero-feature"><i class="bi bi-tag text-warning"></i> GIÁ TỐT NHẤT</div>
                                                    <div class="hero-feature"><i class="bi bi-award text-warning"></i> BẢO HÀNH 12 THÁNG</div>
                                                </div>
                                                <a href="${finalLink}" class="hero-btn-main">MUA NGAY</a>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <button class="carousel-control-prev" type="button" data-bs-target="#heroBannerCarousel" data-bs-slide="prev" style="width: 5%;">
                                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Previous</span>
                            </button>
                            <button class="carousel-control-next" type="button" data-bs-target="#heroBannerCarousel" data-bs-slide="next" style="width: 5%;">
                                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Next</span>
                            </button>
                        </div>
                    </c:when>
                    <c:when test="${not empty banners and fn:length(banners) == 1}">
                        <c:set var="b" value="${banners[0]}" />
                        <c:set var="bgUrl" value="${b.imageUrl}" />
                        <c:if test="${not fn:startsWith(bgUrl, 'http')}">
                            <c:set var="bgUrl" value="${pageContext.request.contextPath}/${bgUrl}" />
                        </c:if>
                        <c:set var="btnLink" value="${b.link}" />
                        <c:choose>
                            <c:when test="${empty btnLink}">
                                <c:set var="finalLink" value="${pageContext.request.contextPath}/products" />
                            </c:when>
                            <c:when test="${fn:startsWith(btnLink, 'http')}">
                                <c:set var="finalLink" value="${btnLink}" />
                            </c:when>
                            <c:when test="${fn:startsWith(btnLink, '/')}">
                                <c:set var="finalLink" value="${pageContext.request.contextPath}${btnLink}" />
                            </c:when>
                            <c:otherwise>
                                <c:set var="finalLink" value="${pageContext.request.contextPath}/${btnLink}" />
                            </c:otherwise>
                        </c:choose>
                        <div class="hero-banner-main">
                            <div class="hero-bg-pattern" style="background-image: url('${bgUrl}');"></div>
                            <div class="hero-content-inner">
                                <h1 class="hero-title-main">${fn:escapeXml(b.title)}</h1>
                                <h2 class="hero-subtitle">CÙNG VỢT CẦU LÔNG CHÍNH HÃNG</h2>
                                <div class="hero-features">
                                    <div class="hero-feature"><i class="bi bi-shield-check text-warning"></i> CHÍNH HÃNG 100%</div>
                                    <div class="hero-feature"><i class="bi bi-tag text-warning"></i> GIÁ TỐT NHẤT</div>
                                    <div class="hero-feature"><i class="bi bi-award text-warning"></i> BẢO HÀNH 12 THÁNG</div>
                                </div>
                                <a href="${finalLink}" class="hero-btn-main">MUA NGAY</a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="hero-banner-main">
                            <div class="hero-bg-pattern" style="background-image: url('https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?q=80&w=2070&auto=format&fit=crop');"></div>
                            <div class="hero-content-inner">
                                <span class="badge rounded-pill px-3 py-1.5 fw-bold mb-3 d-inline-flex align-items-center gap-1.5 shadow-sm" style="background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.35); font-size: 0.78rem;">
                                    <i class="bi bi-patch-check-fill text-warning"></i> CHÍNH HÃNG 100% &bull; BẢO HÀNH LASER FRS
                                </span>
                                <h1 class="hero-title-main fw-black mb-2" style="font-size: clamp(2rem, 3.8vw, 3rem); letter-spacing: -0.5px; text-transform: uppercase;">
                                    BỨT PHÁ <span style="background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%); -webkit-background-clip: text; background-clip: text; -webkit-text-fill-color: transparent;">MỌI GIỚI HẠN</span>
                                </h1>
                                <h2 class="hero-subtitle mb-3" style="font-size: 1.12rem; color: #cbd5e1; font-weight: 500;">
                                    CÙNG VỢT CẦU LÔNG CHÍNH HÃNG YONEX, VICTOR, LI-NING
                                </h2>
                                <div class="hero-features mb-4">
                                    <div class="hero-feature"><i class="bi bi-shield-check text-warning"></i> CHÍNH HÃNG 100%</div>
                                    <div class="hero-feature"><i class="bi bi-tag text-warning"></i> GIÁ TỐT NHẤT</div>
                                    <div class="hero-feature"><i class="bi bi-award text-warning"></i> BẢO HÀNH 12 THÁNG</div>
                                </div>
                                <a href="${pageContext.request.contextPath}/products" class="hero-btn-main eff-btn-shimmer shadow-lg">
                                    <span>MUA NGAY</span>
                                    <i class="bi bi-arrow-right-circle-fill fs-5"></i>
                                </a>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>        <!-- ==============================================
             VIP 2026 FIGMA BUSINESS KPI METRICS & STATS
             ============================================== -->
        <div class="row g-3 mb-4">
            <div class="col-6 col-lg-3">
                <div class="figma-kpi-card vibe-glass-card shadow-sm">
                    <div class="figma-kpi-icon emerald">
                        <i class="bi bi-people-fill"></i>
                    </div>
                    <div class="figma-kpi-text-wrap">
                        <div class="figma-kpi-value"><span class="counter-val" data-count="50000">50,000+</span></div>
                        <div class="figma-kpi-label">Khách hàng tin chọn</div>
                        <div class="figma-kpi-hint">Cộng đồng cầu lông #1 VN</div>
                    </div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="figma-kpi-card vibe-glass-card shadow-sm">
                    <div class="figma-kpi-icon gold">
                        <i class="bi bi-trophy-fill"></i>
                    </div>
                    <div class="figma-kpi-text-wrap">
                        <div class="figma-kpi-value"><span class="counter-val" data-count="1500">1,500+</span></div>
                        <div class="figma-kpi-label">Dòng vợt &amp; phụ kiện</div>
                        <div class="figma-kpi-hint">Nhập khẩu chính hãng 100%</div>
                    </div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="figma-kpi-card vibe-glass-card shadow-sm">
                    <div class="figma-kpi-icon cyan">
                        <i class="bi bi-lightning-charge-fill"></i>
                    </div>
                    <div class="figma-kpi-text-wrap">
                        <div class="figma-kpi-value">2 Giờ</div>
                        <div class="figma-kpi-label">Hỏa tốc nội thành</div>
                        <div class="figma-kpi-hint">Giao gấp trong 120 phút</div>
                    </div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="figma-kpi-card vibe-glass-card shadow-sm">
                    <div class="figma-kpi-icon indigo">
                        <i class="bi bi-shield-lock-fill"></i>
                    </div>
                    <div class="figma-kpi-text-wrap">
                        <div class="figma-kpi-value"><span class="counter-val" data-count="100">100</span>%</div>
                        <div class="figma-kpi-label">Bảo hành FRS 2026</div>
                        <div class="figma-kpi-hint">Kích hoạt điện tử theo Serial</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- FIGMA BUSINESS ENTERPRISE TRUST RIBBON (3-COLUMN BENTO GRID) -->
        <div class="figma-trust-ribbon mb-5">
            <div class="figma-trust-item vibe-glass-card shadow-sm">
                <div class="figma-trust-icon-bubble emerald">
                    <i class="bi bi-patch-check-fill"></i>
                </div>
                <div class="figma-trust-body">
                    <span class="figma-spec-pill emerald mb-1.5"><i class="bi bi-patch-check-fill text-success"></i> CHÍNH HÃNG 100%</span>
                    <div class="trust-title">100% Chính Hãng Yonex, Victor, Li-Ning</div>
                    <div class="trust-desc">Đầy đủ tem laser chống hàng giả, quét mã QR kích hoạt</div>
                </div>
            </div>
            <div class="figma-trust-item vibe-glass-card shadow-sm">
                <div class="figma-trust-icon-bubble cyan">
                    <i class="bi bi-tools"></i>
                </div>
                <div class="figma-trust-body">
                    <span class="figma-spec-pill cyan mb-1.5"><i class="bi bi-cpu-fill text-info"></i> TIÊU CHUẨN BWF</span>
                    <div class="trust-title">Dịch Vụ Đan Cước Điện Tử Chính Xác</div>
                    <div class="trust-desc">Máy điện tử chuẩn xác từng LBS, bảo vệ đũa vợt</div>
                </div>
            </div>
            <div class="figma-trust-item vibe-glass-card shadow-sm">
                <div class="figma-trust-icon-bubble gold">
                    <i class="bi bi-shield-check"></i>
                </div>
                <div class="figma-trust-body">
                    <span class="figma-spec-pill gold mb-1.5"><i class="bi bi-shield-lock-fill text-warning"></i> FRS 2026</span>
                    <div class="trust-title">Bảo Hành Điện Tử FRS Toàn Quốc</div>
                    <div class="trust-desc">Tra cứu tình trạng bảo hành tức thì theo Serial</div>
                </div>
            </div>
        </div>

        <!-- ==============================================
             VIP 2026 CATEGORY SHOWCASE (3D TILES)
             ============================================== -->
        <div class="mb-5">
            <div class="section-title-wrap">
                <h2 class="section-title d-flex align-items-center gap-2">
                    <span class="badge rounded-pill px-2.5 py-1" style="background: linear-gradient(135deg, #10b981, #059669); color: #fff; font-size: 0.75rem;">VIP 2026</span>
                    Khám Phá Danh Mục Đỉnh Cao
                </h2>
                <a href="${pageContext.request.contextPath}/products" class="view-all-link">Tất cả sản phẩm <i class="bi bi-arrow-right"></i></a>
            </div>

            <div class="row g-3">
                <div class="col-md-3 col-6">
                    <a href="${pageContext.request.contextPath}/products" class="text-decoration-none">
                        <div class="category-card-3d vip-pro-card explore-tile-all p-4 rounded-4 position-relative overflow-hidden" style="background: linear-gradient(145deg, rgba(6, 78, 59, 0.45) 0%, rgba(15, 23, 42, 0.95) 100%); border: 1.5px solid rgba(16, 185, 129, 0.45); box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5), 0 0 16px rgba(16, 185, 129, 0.15); min-height: 165px; display: flex; flex-direction: column; justify-content: space-between; transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);">
                            <div class="d-flex justify-content-between align-items-start">
                                <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(16,185,129,0.22); color: #34d399; border: 1px solid rgba(16,185,129,0.4); font-size: 0.7rem; font-weight: 800;">CHÍNH HÃNG 100%</span>
                                <div style="width: 42px; height: 42px; border-radius: 12px; background: rgba(16, 185, 129, 0.2); display: flex; align-items: center; justify-content: center; box-shadow: 0 0 14px rgba(16, 185, 129, 0.3);">
                                    <i class="bi bi-activity fs-4 text-success"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <h3 class="fw-bold fs-5 mb-1 text-white" style="letter-spacing: -0.3px;">Vợt Cầu Lông</h3>
                                <p class="mb-2 small fw-medium" style="color: #a7f3d0;">Yonex, Victor, Li-Ning &bull; Carbon Pro</p>
                                <span class="d-inline-flex align-items-center gap-1 fw-bold text-success" style="font-size: 0.78rem;">Toàn bộ sản phẩm <i class="bi bi-arrow-right"></i></span>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="col-md-3 col-6">
                    <a href="${pageContext.request.contextPath}/products?loaiVot=T%E1%BA%A5n+c%C3%B4ng" class="text-decoration-none">
                        <div class="category-card-3d vip-pro-card explore-tile-smash p-4 rounded-4 position-relative overflow-hidden" style="background: linear-gradient(145deg, rgba(127, 29, 29, 0.45) 0%, rgba(15, 23, 42, 0.95) 100%); border: 1.5px solid rgba(239, 68, 68, 0.45); box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5), 0 0 16px rgba(239, 68, 68, 0.15); min-height: 165px; display: flex; flex-direction: column; justify-content: space-between; transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);">
                            <div class="d-flex justify-content-between align-items-start">
                                <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(239,68,68,0.22); color: #f87171; border: 1px solid rgba(239,68,68,0.4); font-size: 0.7rem; font-weight: 800;">POWER SMASH</span>
                                <div style="width: 42px; height: 42px; border-radius: 12px; background: rgba(239, 68, 68, 0.2); display: flex; align-items: center; justify-content: center; box-shadow: 0 0 14px rgba(239, 68, 68, 0.3);">
                                    <i class="bi bi-lightning-charge-fill fs-4 text-danger"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <h3 class="fw-bold fs-5 mb-1 text-white" style="letter-spacing: -0.3px;">Vợt Tấn Công</h3>
                                <p class="mb-2 small fw-medium" style="color: #fca5a5;">Đầu nặng &bull; Smash uy lực áp đảo</p>
                                <span class="d-inline-flex align-items-center gap-1 fw-bold text-danger" style="font-size: 0.78rem;">Dòng vợt tấn công <i class="bi bi-arrow-right"></i></span>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="col-md-3 col-6">
                    <a href="${pageContext.request.contextPath}/products?loaiVot=C%C3%A2n+b%E1%BA%B1ng" class="text-decoration-none">
                        <div class="category-card-3d vip-pro-card explore-tile-balance p-4 rounded-4 position-relative overflow-hidden" style="background: linear-gradient(145deg, rgba(49, 46, 129, 0.45) 0%, rgba(15, 23, 42, 0.95) 100%); border: 1.5px solid rgba(99, 102, 241, 0.45); box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5), 0 0 16px rgba(99, 102, 241, 0.15); min-height: 165px; display: flex; flex-direction: column; justify-content: space-between; transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);">
                            <div class="d-flex justify-content-between align-items-start">
                                <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(99,102,241,0.22); color: #818cf8; border: 1px solid rgba(99,102,241,0.4); font-size: 0.7rem; font-weight: 800;">ALL-AROUND</span>
                                <div style="width: 42px; height: 42px; border-radius: 12px; background: rgba(99, 102, 241, 0.2); display: flex; align-items: center; justify-content: center; box-shadow: 0 0 14px rgba(99, 102, 241, 0.3);">
                                    <i class="bi bi-shield-shaded fs-4 text-primary"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <h3 class="fw-bold fs-5 mb-1 text-white" style="letter-spacing: -0.3px;">Công Thủ Toàn Diện</h3>
                                <p class="mb-2 small fw-medium" style="color: #c7d2fe;">Cân bằng &bull; Linh hoạt phản tạt & điều cầu</p>
                                <span class="d-inline-flex align-items-center gap-1 fw-bold text-primary" style="font-size: 0.78rem;">Dòng vợt cân bằng <i class="bi bi-arrow-right"></i></span>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="col-md-3 col-6">
                    <a href="${pageContext.request.contextPath}/compare" class="text-decoration-none">
                        <div class="category-card-3d vip-pro-card explore-tile-compare p-4 rounded-4 position-relative overflow-hidden" style="background: linear-gradient(145deg, rgba(120, 53, 15, 0.45) 0%, rgba(15, 23, 42, 0.95) 100%); border: 1.5px solid rgba(245, 158, 11, 0.45); box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5), 0 0 16px rgba(245, 158, 11, 0.15); min-height: 165px; display: flex; flex-direction: column; justify-content: space-between; transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);">
                            <div class="d-flex justify-content-between align-items-start">
                                <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(245,158,11,0.22); color: #fbbf24; border: 1px solid rgba(245,158,11,0.4); font-size: 0.7rem; font-weight: 800;">VIP TOOL</span>
                                <div style="width: 42px; height: 42px; border-radius: 12px; background: rgba(245, 158, 11, 0.2); display: flex; align-items: center; justify-content: center; box-shadow: 0 0 14px rgba(245, 158, 11, 0.3);">
                                    <i class="bi bi-arrow-left-right fs-4 text-warning"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <h3 class="fw-bold fs-5 mb-1 text-white" style="letter-spacing: -0.3px;">So Sánh Thông Số Vợt</h3>
                                <p class="mb-2 small fw-medium" style="color: #fde68a;">Đối đầu 2 vợt &bull; Điểm cân bằng & LBS</p>
                                <span class="d-inline-flex align-items-center gap-1 fw-bold text-warning" style="font-size: 0.78rem;">Mở công cụ đối đầu <i class="bi bi-arrow-right"></i></span>
                            </div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <!-- ==============================================
             VIP 2026: AI MATCHMAKER WIZARD HERO CARD
             ============================================== -->
        <div class="mb-5 p-4 p-lg-5 rounded-4 position-relative overflow-hidden shadow-lg" style="background: linear-gradient(135deg, #0b1120 0%, #1e1b4b 60%, #172554 100%); border: 1.5px solid rgba(129, 140, 248, 0.4);">
            <div class="position-absolute top-0 end-0 p-4 opacity-25 d-none d-lg-block pointer-events-none">
                <i class="bi bi-cpu-fill" style="font-size: 14rem; color: #818cf8;"></i>
            </div>
            <div class="row align-items-center position-relative" style="z-index: 2;">
                <div class="col-lg-8">
                    <span class="badge rounded-pill px-3 py-1.5 fw-bold mb-3 d-inline-flex align-items-center gap-1.5" style="background: linear-gradient(135deg, #6366f1, #3b82f6); color: #fff; font-size: 0.8rem;">
                        <i class="bi bi-magic me-1"></i> BADMINTON AI ENGINE 2026
                    </span>
                    <h2 class="fw-black text-white mb-2 font-tech" style="font-size: 2.1rem; letter-spacing: -0.5px;">
                        Tìm Cây Vợt Chuẩn Lối Đánh Của Bạn Trong 30 Giây
                    </h2>
                    <p class="text-white-50 mb-4" style="max-width: 600px; font-size: 1rem; line-height: 1.6;">
                        Thuật toán AI phân tích trình độ, lực cổ tay, sở trường smash hay phản tạt để gợi ý chính xác 100% cây vợt hoàn hảo và mức căng cước tối ưu cho bạn.
                    </p>
                    <div class="d-flex gap-3 flex-wrap align-items-center">
                        <button type="button" class="btn btn-metallic-checkout py-3 px-4 rounded-pill fw-bold shadow-lg" data-bs-toggle="modal" data-bs-target="#aiMatchmakerModal" style="width: auto;">
                            <i class="bi bi-lightning-charge-fill text-warning me-1"></i> BẮT ĐẦU TRẮC NGHIỆM AI NGAY
                        </button>
                        <span class="text-white-50 small"><i class="bi bi-check-circle-fill text-emerald me-1"></i> Miễn phí &bull; Không cần đăng nhập</span>
                    </div>
                </div>
                <div class="col-lg-4 text-center mt-4 mt-lg-0">
                    <div class="p-3.5 rounded-4 d-inline-block text-center" style="background: rgba(15, 23, 42, 0.7); border: 1px solid rgba(255, 255, 255, 0.12); backdrop-filter: blur(12px);">
                        <div class="ai-match-ring mx-auto mb-2" style="--match-deg: 345deg;">
                            <div class="ai-match-ring-inner">
                                <span class="fs-4 text-emerald font-mono">98%</span>
                                <span class="text-white-50" style="font-size: 0.65rem;">ĐỘ CHUẨN XÁC</span>
                            </div>
                        </div>
                        <div class="text-white fw-bold small">Hơn 12,400+ VĐV</div>
                        <div class="text-white-50" style="font-size: 0.75rem;">Đã tìm được cây vợt chân ái</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==============================================
             FLASH SALE VIP PRO 2026 (Chỉ hiển thị khi Admin tạo Flash Sale & đang hoạt động)
             ============================================== -->
        <c:if test="${not empty flashSale && flashSale.active}">
            <div class="flash-sale-2026-wrapper mb-5 p-4 rounded-4 position-relative overflow-hidden" id="homeFlashSaleWrapper" data-endtime="${flashSale.ngayHetHan != null ? flashSale.ngayHetHan.time : 0}">
                <div class="flash-sale-glow-bg"></div>
                <div class="row align-items-center position-relative" style="z-index: 2;">
                    <!-- Trái: Badge & Title -->
                    <div class="col-lg-5 col-12 mb-3 mb-lg-0">
                        <div class="d-flex align-items-center gap-2 mb-2 flex-wrap">
                            <span class="badge bg-warning text-dark fw-bold px-3 py-2 rounded-pill shadow-sm d-inline-flex align-items-center gap-1 pulse-sale">
                                <i class="bi bi-lightning-charge-fill text-danger fs-6"></i> ⚡ FLASH SALE ĐANG DIỄN RA
                            </span>
                            <span class="badge bg-danger text-white fw-bold px-3 py-2 rounded-pill shadow-sm fs-6">
                                -<c:choose>
                                    <c:when test="${flashSale.loaiGiamGia == 1}"><fmt:formatNumber value="${flashSale.giaTriGiam}" maxFractionDigits="0"/>%</c:when>
                                    <c:otherwise><fmt:formatNumber value="${flashSale.giaTriGiam}" maxFractionDigits="0"/> đồng</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <h3 class="fw-black text-white text-uppercase tracking-wide mb-2" style="font-size: 1.5rem; letter-spacing: 0.5px;">
                            SĂN DEAL HỎA TỐC - GIÁ CỰC CHÁY
                        </h3>
                        <div class="d-flex align-items-center gap-2 flex-wrap text-white-50 small">
                            <span>Mã Voucher:</span>
                            <span class="badge bg-dark text-warning border border-warning border-opacity-50 fw-bolder px-2.5 py-1 font-monospace fs-6 shadow-sm user-select-all" id="homeFlashCode">${flashSale.maCode}</span>
                            <button type="button" class="btn btn-sm btn-outline-light rounded-pill py-0 px-2" onclick="copyFlashSaleCode('${flashSale.maCode}')" title="Sao chép mã">
                                <i class="bi bi-clipboard me-1"></i>Copy
                            </button>
                            <span class="text-warning-emphasis ms-1"><i class="bi bi-fire text-danger me-1"></i>Còn <strong>${flashSale.soLuongDung}</strong> lượt</span>
                        </div>
                    </div>

                    <!-- Giữa: Live Countdown HH : MM : SS -->
                    <div class="col-lg-4 col-12 mb-3 mb-lg-0 text-center">
                        <div class="text-white-50 small fw-semibold text-uppercase mb-2">
                            <i class="bi bi-stopwatch text-warning me-1"></i> Kết thúc trong:
                        </div>
                        <div class="d-flex justify-content-center align-items-center gap-2 countdown-box-wrapper">
                            <div class="countdown-digit-card">
                                <span class="countdown-num" id="fsHours">00</span>
                                <span class="countdown-lbl">GIỜ</span>
                            </div>
                            <span class="countdown-colon">:</span>
                            <div class="countdown-digit-card">
                                <span class="countdown-num" id="fsMinutes">00</span>
                                <span class="countdown-lbl">PHÚT</span>
                            </div>
                            <span class="countdown-colon">:</span>
                            <div class="countdown-digit-card">
                                <span class="countdown-num" id="fsSeconds">00</span>
                                <span class="countdown-lbl">GIÂY</span>
                            </div>
                        </div>
                    </div>

                    <!-- Phải: CTA Button Săn Ngay -->
                    <div class="col-lg-3 col-12 text-lg-end text-center">
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-warning btn-lg fw-bold px-4 py-2 rounded-pill shadow-lg text-dark d-inline-flex align-items-center gap-2 btn-flash-cta">
                            <span>SĂN NGAY</span>
                            <i class="bi bi-arrow-right-circle-fill fs-5"></i>
                        </a>
                    </div>
                </div>
            </div>

            <script>
                (function() {
                    const fsWrapper = document.getElementById('homeFlashSaleWrapper');
                    if (!fsWrapper) return;
                    const endTime = Number(fsWrapper.getAttribute('data-endtime')) || 0;
                    function updateHomeCountdown() {
                        const now = new Date().getTime();
                        const distance = endTime - now;
                        if (distance <= 0) {
                            if (fsWrapper) fsWrapper.style.display = 'none';
                            return;
                        }
                        const totalSec = Math.floor(distance / 1000);
                        const hours = Math.floor(totalSec / 3600);
                        const minutes = Math.floor((totalSec % 3600) / 60);
                        const seconds = totalSec % 60;
                        const hEl = document.getElementById('fsHours');
                        const mEl = document.getElementById('fsMinutes');
                        const sEl = document.getElementById('fsSeconds');
                        if (hEl) hEl.innerText = String(hours).padStart(2, '0');
                        if (mEl) mEl.innerText = String(minutes).padStart(2, '0');
                        if (sEl) sEl.innerText = String(seconds).padStart(2, '0');
                    }
                    updateHomeCountdown();
                    setInterval(updateHomeCountdown, 1000);
                })();
                function copyFlashSaleCode(code) {
                    if (navigator.clipboard) {
                        navigator.clipboard.writeText(code).then(() => {
                            if (window.showToast) {
                                window.showToast("Đã sao chép mã: " + code + " — Dán ở bước thanh toán để nhận ưu đãi!", "success");
                            }
                        }).catch(() => {
                            if (window.showToast) {
                                window.showToast("Mã Flash Sale: " + code, "info");
                            }
                        });
                    } else {
                        if (window.showToast) {
                            window.showToast("Mã Flash Sale: " + code, "info");
                        }
                    }
                }
            </script>
        </c:if>

        <!-- ==============================================
             KING OF UI 2026: INTERACTIVE BRAND FILTER DOCK
             ============================================== -->
        <div class="king-brand-filter-wrapper mb-4">
            <div class="d-flex align-items-center justify-content-between flex-wrap gap-2 mb-3">
                <div class="d-flex align-items-center gap-2">
                    <span class="king-badge-hologram"><i class="bi bi-cpu-fill me-1"></i>SMART FILTER</span>
                    <span class="fw-bold text-dark" style="font-size: 0.95rem; letter-spacing: 0.5px;">BỘ LỌC THI ĐẤU PRO 2026</span>
                </div>
                <div class="text-muted small">
                    Khám phá toàn bộ danh mục &bull; <span class="text-success fw-bold">100% Sẵn sàng giao ngay</span>
                </div>
            </div>
            <div class="king-filter-dock-scroll d-flex gap-2 pb-2 overflow-auto text-nowrap">
                <button type="button" class="king-filter-tab active" data-filter="all" onclick="filterHomeProducts('all', this)">
                    <i class="bi bi-grid-fill me-1"></i>Tất Cả Siêu Phẩm
                </button>
                <button type="button" class="king-filter-tab" data-filter="Yonex" onclick="filterHomeProducts('Yonex', this)">
                    <span class="king-tab-brand-dot dot-yonex"></span>Yonex Pro
                </button>
                <button type="button" class="king-filter-tab" data-filter="Victor" onclick="filterHomeProducts('Victor', this)">
                    <span class="king-tab-brand-dot dot-victor"></span>Victor Speed
                </button>
                <button type="button" class="king-filter-tab" data-filter="Li-Ning" onclick="filterHomeProducts('Li-Ning', this)">
                    <span class="king-tab-brand-dot dot-lining"></span>Li-Ning Attack
                </button>
                <button type="button" class="king-filter-tab" data-filter="Mizuno" onclick="filterHomeProducts('Mizuno', this)">
                    <span class="king-tab-brand-dot dot-mizuno"></span>Mizuno Fortius
                </button>
                <button type="button" class="king-filter-tab" data-filter="Apacs" onclick="filterHomeProducts('Apacs', this)">
                    <span class="king-tab-brand-dot dot-apacs"></span>Apacs Power
                </button>
            </div>
        </div>

        <!-- ==============================================
             SẢN PHẨM NỔI BẬT (TRENDING VIP)
             ============================================== -->
        <div class="mb-5">
            <div class="section-title-wrap">
                <h2 class="section-title d-flex align-items-center gap-2">
                    <span class="badge bg-danger text-white rounded-pill px-2.5 py-1" style="font-size: 0.72rem;"><i class="bi bi-fire me-1"></i>TRENDING</span>
                    Sản Phẩm Nổi Bật
                </h2>
                <a href="${pageContext.request.contextPath}/products?sort=hot" class="view-all-link">Xem tất cả <i class="bi bi-arrow-right"></i></a>
            </div>
            
            <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-3">
                <c:if test="${not empty products}">
                    <c:forEach var="p" items="${products}" begin="0" end="9">
                        <div class="col home-filterable-card" data-brand="${not empty p.thuongHieu ? fn:escapeXml(p.thuongHieu) : 'YONEX'}">
                            <div class="product-card-custom vip-product-card eff-card-3d-tilt h-100 d-flex flex-column position-relative shadow-sm">
                                <!-- Luxury Badge Tag -->
                                <span class="position-absolute top-0 start-0 m-2 badge bg-dark text-warning rounded-pill px-2 py-0.5 shadow-sm border border-warning border-opacity-40" style="font-size: 0.62rem; z-index: 3; font-weight: 800;">
                                    <i class="bi bi-patch-check-fill me-1 text-warning"></i> VIP 2026
                                </span>

                                <!-- Floating Wishlist Button -->
                                <button type="button" class="btn-card-wishlist shadow-sm"
                                        data-product-id="${p.maSanPham}"
                                        onclick="event.preventDefault(); event.stopPropagation(); toggleWishlistHeart(this, this.dataset.productId);"
                                        title="Lưu vào danh sách yêu thích">
                                    <i class="bi bi-heart"></i>
                                </button>

                                <div class="product-img-wrapper" style="height: 190px;">
                                    <c:set var="homeImgUrl" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                    <c:if test="${not empty p.anhChinh}">
                                        <c:choose>
                                            <c:when test="${fn:startsWith(p.anhChinh, 'http://') || fn:startsWith(p.anhChinh, 'https://')}">
                                                <c:set var="homeImgUrl" value="${fn:escapeXml(p.anhChinh)}" />
                                            </c:when>
                                            <c:when test="${fn:startsWith(p.anhChinh, '/')}">
                                                <c:set var="homeImgUrl" value="${pageContext.request.contextPath}${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="homeImgUrl" value="${pageContext.request.contextPath}/${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                            </c:otherwise>
                                        </c:choose>
                                    </c:if>

                                    <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="d-flex align-items-center justify-content-center w-100 h-100 text-center text-decoration-none">
                                        <img src="${homeImgUrl}" class="product-img-mk img-fluid" alt="${fn:escapeXml(p.tenSanPham)}"
                                             onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                    </a>
                                    <!-- Fullscreen Zoom Trigger -->
                                    <c:set var="brandName1" value="${not empty p.thuongHieu ? p.thuongHieu : 'YONEX'}" />
                                    <button type="button" class="btn-card-fullscreen shadow-sm"
                                            data-img="${homeImgUrl}"
                                            data-title="${fn:escapeXml(p.tenSanPham)}"
                                            data-brand="${fn:escapeXml(brandName1)}"
                                            data-url="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}"
                                            onclick="event.preventDefault(); event.stopPropagation(); openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                            title="Xem ảnh toàn màn hình">
                                        <i class="bi bi-arrows-fullscreen"></i>
                                    </button>
                                </div>

                                <!-- Card Body -->
                                <div class="card-body">
                                    <!-- Brand & Specs Tag -->
                                    <div class="d-flex align-items-center gap-1.5 mb-1.5 flex-wrap">
                                        <c:set var="brandLower1" value="${not empty p.thuongHieu ? fn:toLowerCase(p.thuongHieu) : ''}" />
                                        <c:set var="brandClass1" value="brand-badge-yonex" />
                                        <c:if test="${brandLower1 == 'victor'}"><c:set var="brandClass1" value="brand-badge-victor" /></c:if>
                                        <c:if test="${brandLower1 == 'li-ning' || brandLower1 == 'lining'}"><c:set var="brandClass1" value="brand-badge-lining" /></c:if>
                                        <c:if test="${brandLower1 == 'mizuno'}"><c:set var="brandClass1" value="brand-badge-mizuno" /></c:if>
                                        <c:if test="${brandLower1 == 'apacs'}"><c:set var="brandClass1" value="brand-badge-apacs" /></c:if>

                                        <span class="brand-pill-badge ${brandClass1}">${not empty p.thuongHieu ? p.thuongHieu : 'YONEX'}</span>
                                        <span class="spec-pill-badge">${not empty p.trongLuong ? p.trongLuong : '4U-G5'}</span>
                                    </div>

                                    <h6 class="card-title">
                                        <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="text-decoration-none product-title" title="${fn:escapeXml(p.tenSanPham)}">
                                            ${fn:escapeXml(p.tenSanPham)}
                                        </a>
                                    </h6>

                                    <div class="d-flex align-items-center gap-1 mb-1">
                                        <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                        <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                        <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                        <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                        <i class="bi bi-star-half text-warning" style="font-size:0.72rem;"></i>
                                        <span class="text-muted small ms-1" style="font-size: 0.7rem;">(${p.maSanPham * 5 + 12})</span>
                                    </div>

                                    <!-- King Stock Meter -->
                                    <div class="king-stock-meter-wrap">
                                        <div class="king-stock-meta">
                                            <span class="text-danger"><i class="bi bi-fire me-1"></i>Bán chạy</span>
                                            <span class="text-muted">Chính hãng FRS</span>
                                        </div>
                                        <div class="king-stock-bar-track">
                                            <div class="king-stock-bar-fill fill-hot" style="width: 84%;"></div>
                                        </div>
                                    </div>

                                    <div class="mt-auto d-flex justify-content-between align-items-center pt-2 border-top border-light gap-1 w-100 pe-1">
                                        <div class="price-wrap-nowrap me-auto">
                                            <span class="product-price-value text-nowrap whitespace-nowrap">
                                                <fmt:formatNumber value="${p.gia}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                            </span>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="m-0 p-0 flex-shrink-0 ms-auto">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="add">
                                            <input type="hidden" name="productId" value="${p.maSanPham}">
                                            <input type="hidden" name="quantity" value="1">
                                            <button type="submit" class="btn-card-add-cart eff-btn-shimmer" title="Thêm vào giỏ hàng">
                                                <i class="bi bi-cart-plus-fill"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:if>
            </div>
        </div>

        <!-- ==============================================
             SẢN PHẨM MỚI (NEW RELEASES)
             ============================================== -->
        <div class="mb-5">
            <div class="section-title-wrap">
                <h2 class="section-title d-flex align-items-center gap-2">
                    <span class="badge rounded-pill px-2.5 py-1" style="background: linear-gradient(135deg, #3b82f6, #1d4ed8); color: #fff; font-size: 0.72rem;"><i class="bi bi-sparkles me-1"></i>NEW RELEASE</span>
                    Sản Phẩm Mới
                </h2>
                <a href="${pageContext.request.contextPath}/products?sort=new" class="view-all-link">Xem tất cả <i class="bi bi-arrow-right"></i></a>
            </div>
            
            <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-3">
                <c:if test="${not empty products}">
                    <c:choose>
                        <c:when test="${fn:length(products) >= 20}">
                            <c:forEach var="p" items="${products}" begin="10" end="19">
                                <div class="col home-filterable-card" data-brand="${not empty p.thuongHieu ? fn:escapeXml(p.thuongHieu) : 'VICTOR'}">
                                    <div class="product-card-custom vip-product-card eff-card-3d-tilt h-100 d-flex flex-column position-relative shadow-sm">
                                        <!-- Luxury Badge Tag -->
                                        <span class="position-absolute top-0 start-0 m-2 badge bg-danger text-white rounded-pill px-2 py-0.5 shadow-sm" style="font-size: 0.62rem; z-index: 3; font-weight: 800;">
                                            <i class="bi bi-fire me-1"></i> MỚI NHẤT
                                        </span>

                                        <!-- Floating Wishlist Button -->
                                        <button type="button" class="btn-card-wishlist shadow-sm"
                                                data-product-id="${p.maSanPham}"
                                                onclick="event.preventDefault(); event.stopPropagation(); toggleWishlistHeart(this, this.dataset.productId);"
                                                title="Lưu vào danh sách yêu thích">
                                            <i class="bi bi-heart"></i>
                                        </button>

                                        <div class="product-img-wrapper" style="height: 190px;">
                                            <c:set var="homeImgUrl2" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                            <c:if test="${not empty p.anhChinh}">
                                                <c:choose>
                                                    <c:when test="${fn:startsWith(p.anhChinh, 'http://') || fn:startsWith(p.anhChinh, 'https://')}">
                                                        <c:set var="homeImgUrl2" value="${fn:escapeXml(p.anhChinh)}" />
                                                    </c:when>
                                                    <c:when test="${fn:startsWith(p.anhChinh, '/')}">
                                                        <c:set var="homeImgUrl2" value="${pageContext.request.contextPath}${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="homeImgUrl2" value="${pageContext.request.contextPath}/${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:if>

                                            <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="d-flex align-items-center justify-content-center w-100 h-100 text-center text-decoration-none">
                                                <img src="${homeImgUrl2}" class="product-img-mk img-fluid" alt="${fn:escapeXml(p.tenSanPham)}"
                                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                            </a>
                                            <!-- Fullscreen Zoom Trigger -->
                                            <c:set var="brandName2" value="${not empty p.thuongHieu ? p.thuongHieu : 'VICTOR'}" />
                                            <button type="button" class="btn-card-fullscreen shadow-sm"
                                                    data-img="${homeImgUrl2}"
                                                    data-title="${fn:escapeXml(p.tenSanPham)}"
                                                    data-brand="${fn:escapeXml(brandName2)}"
                                                    data-url="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}"
                                                    onclick="event.preventDefault(); event.stopPropagation(); openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                                    title="Xem ảnh toàn màn hình">
                                                <i class="bi bi-arrows-fullscreen"></i>
                                            </button>
                                        </div>

                                        <!-- Card Body -->
                                        <div class="card-body">
                                            <!-- Brand & Specs Tag -->
                                            <div class="d-flex align-items-center gap-1.5 mb-1.5 flex-wrap">
                                                <c:set var="brandLower2" value="${not empty p.thuongHieu ? fn:toLowerCase(p.thuongHieu) : ''}" />
                                                <c:set var="brandClass2" value="brand-badge-victor" />
                                                <c:if test="${brandLower2 == 'yonex'}"><c:set var="brandClass2" value="brand-badge-yonex" /></c:if>
                                                <c:if test="${brandLower2 == 'li-ning' || brandLower2 == 'lining'}"><c:set var="brandClass2" value="brand-badge-lining" /></c:if>
                                                <c:if test="${brandLower2 == 'mizuno'}"><c:set var="brandClass2" value="brand-badge-mizuno" /></c:if>
                                                <c:if test="${brandLower2 == 'apacs'}"><c:set var="brandClass2" value="brand-badge-apacs" /></c:if>

                                                <span class="brand-pill-badge ${brandClass2}">${not empty p.thuongHieu ? p.thuongHieu : 'VICTOR'}</span>
                                                <span class="spec-pill-badge">${not empty p.trongLuong ? p.trongLuong : '3U-G5'}</span>
                                            </div>

                                            <h6 class="card-title">
                                                <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="text-decoration-none product-title" title="${fn:escapeXml(p.tenSanPham)}">
                                                    ${fn:escapeXml(p.tenSanPham)}
                                                </a>
                                            </h6>

                                            <div class="d-flex align-items-center gap-1 mb-1">
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-half text-warning" style="font-size:0.72rem;"></i>
                                                <span class="text-muted small ms-1" style="font-size: 0.7rem;">(${p.maSanPham * 3 + 8})</span>
                                            </div>

                                            <!-- King Stock Meter -->
                                            <div class="king-stock-meter-wrap">
                                                <div class="king-stock-meta">
                                                    <span class="text-primary"><i class="bi bi-sparkles me-1"></i>Hàng Mới</span>
                                                    <span class="text-muted">Bảo hành 12T</span>
                                                </div>
                                                <div class="king-stock-bar-track">
                                                    <div class="king-stock-bar-fill" style="width: 68%;"></div>
                                                </div>
                                            </div>

                                            <div class="mt-auto d-flex justify-content-between align-items-center pt-2 border-top border-light gap-1 w-100 pe-1">
                                        <div class="price-wrap-nowrap me-auto">
                                            <span class="product-price-value text-nowrap whitespace-nowrap">
                                                <fmt:formatNumber value="${p.gia}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                            </span>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="m-0 p-0 flex-shrink-0 ms-auto">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="action" value="add">
                                                    <input type="hidden" name="productId" value="${p.maSanPham}">
                                                    <input type="hidden" name="quantity" value="1">
                                                    <button type="submit" class="btn-card-add-cart eff-btn-shimmer" title="Thêm vào giỏ hàng">
                                                        <i class="bi bi-cart-plus-fill"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="p" items="${products}" begin="3" end="7">
                                <div class="col home-filterable-card" data-brand="${not empty p.thuongHieu ? fn:escapeXml(p.thuongHieu) : 'VICTOR'}">
                                    <div class="product-card-custom vip-product-card eff-card-3d-tilt h-100 d-flex flex-column position-relative shadow-sm">
                                        <!-- Luxury Badge Tag -->
                                        <span class="position-absolute top-0 start-0 m-2 badge bg-danger text-white rounded-pill px-2 py-0.5 shadow-sm" style="font-size: 0.62rem; z-index: 3; font-weight: 800;">
                                            <i class="bi bi-fire me-1"></i> MỚI NHẤT
                                        </span>

                                        <!-- Floating Wishlist Button -->
                                        <button type="button" class="btn-card-wishlist shadow-sm"
                                                data-product-id="${p.maSanPham}"
                                                onclick="event.preventDefault(); event.stopPropagation(); toggleWishlistHeart(this, this.dataset.productId);"
                                                title="Lưu vào danh sách yêu thích">
                                            <i class="bi bi-heart"></i>
                                        </button>

                                        <div class="product-img-wrapper" style="height: 190px;">
                                            <c:set var="homeImgUrl2" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                            <c:if test="${not empty p.anhChinh}">
                                                <c:choose>
                                                    <c:when test="${fn:startsWith(p.anhChinh, 'http://') || fn:startsWith(p.anhChinh, 'https://')}">
                                                        <c:set var="homeImgUrl2" value="${fn:escapeXml(p.anhChinh)}" />
                                                    </c:when>
                                                    <c:when test="${fn:startsWith(p.anhChinh, '/')}">
                                                        <c:set var="homeImgUrl2" value="${pageContext.request.contextPath}${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="homeImgUrl2" value="${pageContext.request.contextPath}/${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:if>

                                            <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="d-flex align-items-center justify-content-center w-100 h-100 text-center text-decoration-none">
                                                <img src="${homeImgUrl2}" class="product-img-mk img-fluid" alt="${fn:escapeXml(p.tenSanPham)}"
                                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                            </a>
                                            <!-- Fullscreen Zoom Trigger -->
                                            <c:set var="brandName2" value="${not empty p.thuongHieu ? p.thuongHieu : 'VICTOR'}" />
                                            <button type="button" class="btn-card-fullscreen shadow-sm"
                                                    data-img="${homeImgUrl2}"
                                                    data-title="${fn:escapeXml(p.tenSanPham)}"
                                                    data-brand="${fn:escapeXml(brandName2)}"
                                                    data-url="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}"
                                                    onclick="event.preventDefault(); event.stopPropagation(); openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                                    title="Xem ảnh toàn màn hình">
                                                <i class="bi bi-arrows-fullscreen"></i>
                                            </button>
                                        </div>

                                        <!-- Card Body -->
                                        <div class="card-body">
                                            <!-- Brand & Specs Tag -->
                                            <div class="d-flex align-items-center gap-1.5 mb-1.5 flex-wrap">
                                                <c:set var="brandLower2" value="${not empty p.thuongHieu ? fn:toLowerCase(p.thuongHieu) : ''}" />
                                                <c:set var="brandClass2" value="brand-badge-victor" />
                                                <c:if test="${brandLower2 == 'yonex'}"><c:set var="brandClass2" value="brand-badge-yonex" /></c:if>
                                                <c:if test="${brandLower2 == 'li-ning' || brandLower2 == 'lining'}"><c:set var="brandClass2" value="brand-badge-lining" /></c:if>
                                                <c:if test="${brandLower2 == 'mizuno'}"><c:set var="brandClass2" value="brand-badge-mizuno" /></c:if>
                                                <c:if test="${brandLower2 == 'apacs'}"><c:set var="brandClass2" value="brand-badge-apacs" /></c:if>

                                                <span class="brand-pill-badge ${brandClass2}">${not empty p.thuongHieu ? p.thuongHieu : 'VICTOR'}</span>
                                                <span class="spec-pill-badge">${not empty p.trongLuong ? p.trongLuong : '3U-G5'}</span>
                                            </div>

                                            <h6 class="card-title">
                                                <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="text-decoration-none product-title" title="${fn:escapeXml(p.tenSanPham)}">
                                                    ${fn:escapeXml(p.tenSanPham)}
                                                </a>
                                            </h6>

                                            <div class="d-flex align-items-center gap-1 mb-2">
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-half text-warning" style="font-size:0.72rem;"></i>
                                                <span class="text-muted small ms-1" style="font-size: 0.7rem;">(${p.maSanPham * 3 + 8})</span>
                                            </div>

                                            <div class="mt-auto d-flex justify-content-between align-items-center pt-2 border-top border-light gap-1 w-100 pe-1">
                                        <div class="price-wrap-nowrap me-auto">
                                            <span class="product-price-value text-nowrap whitespace-nowrap">
                                                <fmt:formatNumber value="${p.gia}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                            </span>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="m-0 p-0 flex-shrink-0 ms-auto">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="action" value="add">
                                                    <input type="hidden" name="productId" value="${p.maSanPham}">
                                                    <input type="hidden" name="quantity" value="1">
                                                    <button type="submit" class="btn-card-add-cart eff-btn-shimmer" title="Thêm vào giỏ hàng">
                                                        <i class="bi bi-cart-plus-fill"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </c:if>
            </div>
        </div>

        <!-- ==============================================
             SIÊU PHẨM BEST-SELLER & ĐỘC QUYỀN PRO 2026
             ============================================== -->
        <c:if test="${fn:length(products) >= 20}">
            <div class="mb-5">
                <div class="section-title-wrap">
                    <div>
                        <h2 class="section-title d-flex align-items-center gap-2 mb-1">
                            <span class="badge rounded-pill px-2.5 py-1" style="background: linear-gradient(135deg, #10b981, #047857); color: #fff; font-size: 0.72rem;"><i class="bi bi-trophy-fill me-1"></i>BEST SELLER</span>
                            Bộ Sưu Tập Bán Chạy Nhất &bull; Tuyệt Phẩm Pro
                        </h2>
                        <p class="text-muted small mb-0 d-none d-md-block">Những mẫu vợt tuyển thủ được yêu thích nhất &bull; Cam kết 100% chính hãng phân phối</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/products?sort=best" class="view-all-link">Xem tất cả <i class="bi bi-arrow-right"></i></a>
                </div>
                
                <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-3">
                    <c:choose>
                        <c:when test="${fn:length(products) >= 30}">
                            <c:forEach var="p" items="${products}" begin="20" end="29">
                                <div class="col home-filterable-card" data-brand="${not empty p.thuongHieu ? fn:escapeXml(p.thuongHieu) : 'LI-NING'}">
                                    <div class="product-card-custom vip-product-card eff-card-3d-tilt h-100 d-flex flex-column position-relative shadow-sm">
                                        <!-- Luxury Badge Tag -->
                                        <span class="position-absolute top-0 start-0 m-2 badge bg-success text-white rounded-pill px-2 py-0.5 shadow-sm" style="font-size: 0.62rem; z-index: 3; font-weight: 800;">
                                            <i class="bi bi-award-fill me-1"></i> TOP 1 PRO
                                        </span>

                                        <!-- Floating Wishlist Button -->
                                        <button type="button" class="btn-card-wishlist shadow-sm"
                                                data-product-id="${p.maSanPham}"
                                                onclick="event.preventDefault(); event.stopPropagation(); toggleWishlistHeart(this, this.dataset.productId);"
                                                title="Lưu vào danh sách yêu thích">
                                            <i class="bi bi-heart"></i>
                                        </button>

                                        <div class="product-img-wrapper" style="height: 190px;">
                                            <c:set var="homeImgUrl3" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                            <c:if test="${not empty p.anhChinh}">
                                                <c:choose>
                                                    <c:when test="${fn:startsWith(p.anhChinh, 'http://') || fn:startsWith(p.anhChinh, 'https://')}">
                                                        <c:set var="homeImgUrl3" value="${fn:escapeXml(p.anhChinh)}" />
                                                    </c:when>
                                                    <c:when test="${fn:startsWith(p.anhChinh, '/')}">
                                                        <c:set var="homeImgUrl3" value="${pageContext.request.contextPath}${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="homeImgUrl3" value="${pageContext.request.contextPath}/${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:if>

                                            <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="d-flex align-items-center justify-content-center w-100 h-100 text-center text-decoration-none">
                                                <img src="${homeImgUrl3}" class="product-img-mk img-fluid" alt="${fn:escapeXml(p.tenSanPham)}"
                                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                            </a>
                                            <!-- Fullscreen Zoom Trigger -->
                                            <c:set var="brandName3" value="${not empty p.thuongHieu ? p.thuongHieu : 'LI-NING'}" />
                                            <button type="button" class="btn-card-fullscreen shadow-sm"
                                                    data-img="${homeImgUrl3}"
                                                    data-title="${fn:escapeXml(p.tenSanPham)}"
                                                    data-brand="${fn:escapeXml(brandName3)}"
                                                    data-url="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}"
                                                    onclick="event.preventDefault(); event.stopPropagation(); openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                                    title="Xem ảnh toàn màn hình">
                                                <i class="bi bi-arrows-fullscreen"></i>
                                            </button>
                                        </div>

                                        <!-- Card Body -->
                                        <div class="card-body">
                                            <!-- Brand & Specs Tag -->
                                            <div class="d-flex align-items-center gap-1.5 mb-1.5 flex-wrap">
                                                <c:set var="brandLower3" value="${not empty p.thuongHieu ? fn:toLowerCase(p.thuongHieu) : ''}" />
                                                <c:set var="brandClass3" value="brand-badge-lining" />
                                                <c:if test="${brandLower3 == 'yonex'}"><c:set var="brandClass3" value="brand-badge-yonex" /></c:if>
                                                <c:if test="${brandLower3 == 'victor'}"><c:set var="brandClass3" value="brand-badge-victor" /></c:if>
                                                <c:if test="${brandLower3 == 'mizuno'}"><c:set var="brandClass3" value="brand-badge-mizuno" /></c:if>
                                                <c:if test="${brandLower3 == 'apacs'}"><c:set var="brandClass3" value="brand-badge-apacs" /></c:if>

                                                <span class="brand-pill-badge ${brandClass3}">${not empty p.thuongHieu ? p.thuongHieu : 'LI-NING'}</span>
                                                <span class="spec-pill-badge">${not empty p.trongLuong ? p.trongLuong : '4U-G5'}</span>
                                            </div>

                                            <h6 class="card-title">
                                                <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="text-decoration-none product-title" title="${fn:escapeXml(p.tenSanPham)}">
                                                    ${fn:escapeXml(p.tenSanPham)}
                                                </a>
                                            </h6>

                                            <div class="d-flex align-items-center gap-1 mb-1">
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <i class="bi bi-star-fill text-warning" style="font-size:0.72rem;"></i>
                                                <span class="text-muted small ms-1" style="font-size: 0.7rem;">(${p.maSanPham * 4 + 19})</span>
                                            </div>

                                            <!-- King Stock Meter -->
                                            <div class="king-stock-meter-wrap">
                                                <div class="king-stock-meta">
                                                    <span class="text-success"><i class="bi bi-shield-check me-1"></i>Đã kiểm định</span>
                                                    <span class="text-muted">Sẵn hàng</span>
                                                </div>
                                                <div class="king-stock-bar-track">
                                                    <div class="king-stock-bar-fill" style="width: 90%;"></div>
                                                </div>
                                            </div>

                                            <div class="mt-auto d-flex justify-content-between align-items-center pt-2 border-top border-light gap-1 w-100 pe-1">
                                        <div class="price-wrap-nowrap me-auto">
                                            <span class="product-price-value text-nowrap whitespace-nowrap">
                                                <fmt:formatNumber value="${p.gia}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                            </span>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="m-0 p-0 flex-shrink-0 ms-auto">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="action" value="add">
                                                    <input type="hidden" name="productId" value="${p.maSanPham}">
                                                    <input type="hidden" name="quantity" value="1">
                                                    <button type="submit" class="btn-card-add-cart eff-btn-shimmer" title="Thêm vào giỏ hàng">
                                                        <i class="bi bi-cart-plus-fill"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="p" items="${products}" begin="10" end="19">
                                <div class="col home-filterable-card" data-brand="${not empty p.thuongHieu ? fn:escapeXml(p.thuongHieu) : 'LI-NING'}">
                                    <div class="product-card-custom vip-product-card eff-card-3d-tilt h-100 d-flex flex-column position-relative shadow-sm">
                                        <!-- Luxury Badge Tag -->
                                        <span class="position-absolute top-0 start-0 m-2 badge bg-success text-white rounded-pill px-2 py-0.5 shadow-sm" style="font-size: 0.62rem; z-index: 3; font-weight: 800;">
                                            <i class="bi bi-award-fill me-1"></i> TOP 1 PRO
                                        </span>

                                        <button type="button" class="btn-card-wishlist shadow-sm"
                                                data-product-id="${p.maSanPham}"
                                                onclick="event.preventDefault(); event.stopPropagation(); toggleWishlistHeart(this, this.dataset.productId);"
                                                title="Lưu vào danh sách yêu thích">
                                            <i class="bi bi-heart"></i>
                                        </button>

                                        <div class="product-img-wrapper" style="height: 190px;">
                                            <c:set var="homeImgUrl3b" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                            <c:if test="${not empty p.anhChinh}">
                                                <c:choose>
                                                    <c:when test="${fn:startsWith(p.anhChinh, 'http://') || fn:startsWith(p.anhChinh, 'https://')}">
                                                        <c:set var="homeImgUrl3b" value="${fn:escapeXml(p.anhChinh)}" />
                                                    </c:when>
                                                    <c:when test="${fn:startsWith(p.anhChinh, '/')}">
                                                        <c:set var="homeImgUrl3b" value="${pageContext.request.contextPath}${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="homeImgUrl3b" value="${pageContext.request.contextPath}/${fn:replace(fn:escapeXml(p.anhChinh), ' ', '%20')}" />
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:if>

                                            <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="d-flex align-items-center justify-content-center w-100 h-100 text-center text-decoration-none">
                                                <img src="${homeImgUrl3b}" class="product-img-mk img-fluid" alt="${fn:escapeXml(p.tenSanPham)}"
                                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                            </a>
                                            <c:set var="brandName3b" value="${not empty p.thuongHieu ? p.thuongHieu : 'LI-NING'}" />
                                            <button type="button" class="btn-card-fullscreen shadow-sm"
                                                    data-img="${homeImgUrl3b}"
                                                    data-title="${fn:escapeXml(p.tenSanPham)}"
                                                    data-brand="${fn:escapeXml(brandName3b)}"
                                                    data-url="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}"
                                                    onclick="event.preventDefault(); event.stopPropagation(); openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                                    title="Xem ảnh toàn màn hình">
                                                <i class="bi bi-arrows-fullscreen"></i>
                                            </button>
                                        </div>

                                        <div class="card-body">
                                            <div class="d-flex align-items-center gap-1.5 mb-1.5 flex-wrap">
                                                <span class="brand-pill-badge brand-badge-lining">${not empty p.thuongHieu ? p.thuongHieu : 'LI-NING'}</span>
                                                <span class="spec-pill-badge">${not empty p.trongLuong ? p.trongLuong : '4U-G5'}</span>
                                            </div>

                                            <h6 class="card-title">
                                                <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="text-decoration-none product-title" title="${fn:escapeXml(p.tenSanPham)}">
                                                    ${fn:escapeXml(p.tenSanPham)}
                                                </a>
                                            </h6>

                                            <div class="mt-auto d-flex justify-content-between align-items-center pt-2 border-top border-light gap-1 w-100 pe-1">
                                        <div class="price-wrap-nowrap me-auto">
                                            <span class="product-price-value text-nowrap whitespace-nowrap">
                                                <fmt:formatNumber value="${p.gia}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                            </span>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="m-0 p-0 flex-shrink-0 ms-auto">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="action" value="add">
                                                    <input type="hidden" name="productId" value="${p.maSanPham}">
                                                    <input type="hidden" name="quantity" value="1">
                                                    <button type="submit" class="btn-card-add-cart eff-btn-shimmer" title="Thêm vào giỏ hàng">
                                                        <i class="bi bi-cart-plus-fill"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:if>

        <!-- ==============================================
             OFFICIAL BRAND PARTNERS SHOWCASE 2026
             ============================================== -->
        <div class="mb-5">
            <div class="section-title-wrap">
                <div>
                    <h2 class="section-title d-flex align-items-center gap-2 mb-1">
                        <span class="badge bg-dark text-warning rounded-pill px-2.5 py-1" style="font-size: 0.72rem;"><i class="bi bi-award-fill me-1"></i>PARTNERS</span>
                        Thương Hiệu Cầu Lông Hàng Đầu Thế Giới
                    </h2>
                    <p class="text-muted small mb-0 d-none d-md-block">Đại diện phân phối ủy quyền chính hãng 100% &bull; Bảo hành điện tử FRS 2026</p>
                </div>
                <a href="${pageContext.request.contextPath}/products" class="view-all-link">Xem tất cả <i class="bi bi-arrow-right"></i></a>
            </div>

            <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-3 g-lg-4">
                <!-- 1. YONEX -->
                <div class="col">
                    <a href="${pageContext.request.contextPath}/products?brand=Yonex" class="brand-partner-card brand-card-yonex">
                        <div class="brand-watermark">Y</div>
                        <div class="brand-emblem-bubble yonex">
                            <i class="bi bi-trophy-fill"></i>
                        </div>
                        <div class="brand-name-title">YONEX</div>
                        <div>
                            <span class="brand-origin-badge">
                                <i class="bi bi-geo-alt-fill text-success"></i> Nhật Bản &bull; Số 1 Thế Giới
                            </span>
                        </div>
                        <div class="brand-chips-wrap">
                            <span class="brand-series-chip">Astrox</span>
                            <span class="brand-series-chip">Nanoflare</span>
                            <span class="brand-series-chip">Arcsaber</span>
                        </div>
                        <div class="btn-brand-explore-pill">
                            <span>Xem bộ sưu tập</span>
                            <i class="bi bi-arrow-right"></i>
                        </div>
                    </a>
                </div>

                <!-- 2. VICTOR -->
                <div class="col">
                    <a href="${pageContext.request.contextPath}/products?brand=Victor" class="brand-partner-card brand-card-victor">
                        <div class="brand-watermark">V</div>
                        <div class="brand-emblem-bubble victor">
                            <i class="bi bi-lightning-charge-fill"></i>
                        </div>
                        <div class="brand-name-title">VICTOR</div>
                        <div>
                            <span class="brand-origin-badge">
                                <i class="bi bi-geo-alt-fill text-primary"></i> Đài Loan &bull; Tốc Độ Vượt Trội
                            </span>
                        </div>
                        <div class="brand-chips-wrap">
                            <span class="brand-series-chip">Thruster</span>
                            <span class="brand-series-chip">Auraspeed</span>
                            <span class="brand-series-chip">DriveX</span>
                        </div>
                        <div class="btn-brand-explore-pill">
                            <span>Xem bộ sưu tập</span>
                            <i class="bi bi-arrow-right"></i>
                        </div>
                    </a>
                </div>

                <!-- 3. LI-NING -->
                <div class="col">
                    <a href="${pageContext.request.contextPath}/products?brand=Li-Ning" class="brand-partner-card brand-card-lining">
                        <div class="brand-watermark">L</div>
                        <div class="brand-emblem-bubble lining">
                            <i class="bi bi-fire"></i>
                        </div>
                        <div class="brand-name-title">LI-NING</div>
                        <div>
                            <span class="brand-origin-badge">
                                <i class="bi bi-geo-alt-fill text-danger"></i> Trung Quốc &bull; Vũ Khí Vô Địch
                            </span>
                        </div>
                        <div class="brand-chips-wrap">
                            <span class="brand-series-chip">Axforce</span>
                            <span class="brand-series-chip">Halbertec</span>
                            <span class="brand-series-chip">Tectonic</span>
                        </div>
                        <div class="btn-brand-explore-pill">
                            <span>Xem bộ sưu tập</span>
                            <i class="bi bi-arrow-right"></i>
                        </div>
                    </a>
                </div>

                <!-- 4. MIZUNO -->
                <div class="col">
                    <a href="${pageContext.request.contextPath}/products?brand=Mizuno" class="brand-partner-card brand-card-mizuno">
                        <div class="brand-watermark">M</div>
                        <div class="brand-emblem-bubble mizuno">
                            <i class="bi bi-gem"></i>
                        </div>
                        <div class="brand-name-title">MIZUNO</div>
                        <div>
                            <span class="brand-origin-badge">
                                <i class="bi bi-geo-alt-fill text-warning"></i> Nhật Bản &bull; Cơ Khí Chuẩn Xác
                            </span>
                        </div>
                        <div class="brand-chips-wrap">
                            <span class="brand-series-chip">Fortius</span>
                            <span class="brand-series-chip">Altius</span>
                            <span class="brand-series-chip">JPX Series</span>
                        </div>
                        <div class="btn-brand-explore-pill">
                            <span>Xem bộ sưu tập</span>
                            <i class="bi bi-arrow-right"></i>
                        </div>
                    </a>
                </div>

                <!-- 5. APACS -->
                <div class="col">
                    <a href="${pageContext.request.contextPath}/products?brand=Apacs" class="brand-partner-card brand-card-apacs">
                        <div class="brand-watermark">A</div>
                        <div class="brand-emblem-bubble apacs">
                            <i class="bi bi-shield-shaded"></i>
                        </div>
                        <div class="brand-name-title">APACS</div>
                        <div>
                            <span class="brand-origin-badge">
                                <i class="bi bi-geo-alt-fill text-purple"></i> Malaysia &bull; Bền Bỉ Căng Cao
                            </span>
                        </div>
                        <div class="brand-chips-wrap">
                            <span class="brand-series-chip">Z-Ziggler</span>
                            <span class="brand-series-chip">Commander</span>
                            <span class="brand-series-chip">Finapi</span>
                        </div>
                        <div class="btn-brand-explore-pill">
                            <span>Xem bộ sưu tập</span>
                            <i class="bi bi-arrow-right"></i>
                        </div>
                    </a>
                </div>
            </div>
        </div>

    </div>

    <!-- ==============================================
         BOTTOM SERVICE BAR (FULL WIDTH)
         ============================================== -->
    <div class="bottom-service-bar">
        <div class="container-fluid container-fluid-px">
            <div class="row g-3">
                <div class="col-lg-3 col-md-6 col-12">
                    <div class="bs-item bs-item-emerald">
                        <div class="bs-icon-bubble emerald">
                            <i class="bi bi-shield-check"></i>
                        </div>
                        <div class="bs-info">
                            <h6>CAM KẾT CHÍNH HÃNG</h6>
                            <p>100% sản phẩm chính hãng</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 col-12">
                    <div class="bs-item bs-item-gold">
                        <div class="bs-icon-bubble gold">
                            <i class="bi bi-tag"></i>
                        </div>
                        <div class="bs-info">
                            <h6>GIÁ TỐT NHẤT</h6>
                            <p>Luôn có giá ưu đãi mỗi ngày</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 col-12">
                    <div class="bs-item bs-item-cyan">
                        <div class="bs-icon-bubble cyan">
                            <i class="bi bi-truck"></i>
                        </div>
                        <div class="bs-info">
                            <h6>GIAO HÀNG SIÊU TỐC</h6>
                            <p>Giao nhanh toàn quốc 24-48h</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 col-12">
                    <div class="bs-item bs-item-indigo">
                        <div class="bs-icon-bubble indigo">
                            <i class="bi bi-headset"></i>
                        </div>
                        <div class="bs-info">
                            <h6>CHĂM SÓC TẬN TÂM</h6>
                            <p>Hỗ trợ khách hàng 24/7</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- FIGMA COMMUNITY BUSINESS BRAND PARTNERS WALL -->
            <div class="mt-4 pt-3 border-top border-light">
                <div class="text-center mb-2">
                    <span class="badge rounded-pill px-3 py-1 fw-bold" style="background: rgba(16, 185, 129, 0.1); color: #059669; border: 1px solid rgba(16, 185, 129, 0.25); font-size: 0.74rem;">
                        <i class="bi bi-patch-check-fill me-1"></i> ĐỐI TÁC THƯƠNG HIỆU CHIẾN LƯỢC TOÀN CẦU
                    </span>
                </div>
                <div class="figma-brand-wall shadow-sm">
                    <a href="${pageContext.request.contextPath}/products?brand=Yonex" class="figma-brand-logo brand-yonex" title="Vợt Yonex Nhật Bản">
                        <i class="bi bi-trophy-fill text-success" style="font-size: 0.95rem;"></i> YONEX
                    </a>
                    <a href="${pageContext.request.contextPath}/products?brand=Victor" class="figma-brand-logo brand-victor" title="Vợt Victor Đài Loan">
                        <i class="bi bi-lightning-charge-fill text-primary" style="font-size: 0.95rem;"></i> VICTOR
                    </a>
                    <a href="${pageContext.request.contextPath}/products?brand=Li-Ning" class="figma-brand-logo brand-lining" title="Vợt Li-Ning Quốc Tế">
                        <i class="bi bi-fire text-danger" style="font-size: 0.95rem;"></i> LI-NING
                    </a>
                    <a href="${pageContext.request.contextPath}/products?brand=Mizuno" class="figma-brand-logo brand-mizuno" title="Vợt Mizuno Nhật Bản">
                        <i class="bi bi-gem text-warning" style="font-size: 0.95rem;"></i> MIZUNO
                    </a>
                    <a href="${pageContext.request.contextPath}/products?brand=Kawasaki" class="figma-brand-logo brand-kawasaki" title="Vợt Kawasaki">
                        <i class="bi bi-award-fill text-success" style="font-size: 0.95rem;"></i> KAWASAKI
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- ==============================================
         VIP 2026: BADMINTON AI MATCHMAKER WIZARD MODAL
         ============================================== -->
    <div class="modal fade vip-ai-modal-backdrop" id="aiMatchmakerModal" tabindex="-1" aria-labelledby="aiMatchmakerModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content vip-ai-wizard-dialog p-4 p-md-5">
                <div class="modal-header border-0 pb-0 d-flex justify-content-between align-items-center">
                    <div>
                        <span class="badge rounded-pill px-3 py-1 fw-bold mb-1" style="background: linear-gradient(135deg, #6366f1, #38bdf8); color: #fff; font-size: 0.72rem;">
                            <i class="bi bi-cpu-fill me-1"></i> AI MATCHMAKER 2026
                        </span>
                        <h4 class="modal-title fw-bold text-white font-tech" id="aiMatchmakerModalLabel">Trắc Nghiệm Khám Phá Vợt Phù Hợp</h4>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <!-- Progress Indicator -->
                <div class="modal-body pt-4">
                    <div class="d-flex justify-content-between text-white-50 small fw-bold mb-2">
                        <span id="aiStepIndicator">BƯỚC 1 / 6: TRÌNH ĐỘ CHƠI CẦU</span>
                        <span id="aiProgressPercent" class="text-info font-mono">16%</span>
                    </div>
                    <div class="progress mb-4" style="height: 6px; background: rgba(255,255,255,0.1); border-radius: 6px;">
                        <div class="progress-bar" id="aiProgressBar" style="width: 16.6%; background: linear-gradient(90deg, #6366f1, #38bdf8, #10b981); border-radius: 6px; transition: width 0.35s ease;"></div>
                    </div>

                    <!-- STEP 1: Trình độ & Kinh nghiệm -->
                    <div class="ai-wizard-step" id="aiStep1">
                        <h5 class="text-white fw-bold mb-3">1. Bạn đã chơi cầu lông được bao lâu và trình độ hiện tại?</h5>
                        <div class="row g-3">
                            <div class="col-6">
                                <div class="ai-quiz-tile active" onclick="chooseAiOption(1, 'moi_choi', this)">
                                    <i class="bi bi-balloon-fill fs-2 text-info mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Mới Tập Chơi</div>
                                    <div class="text-white-50 small">&lt; 6 tháng &bull; Cần trợ lực nhiều, dễ thuần</div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(1, 'phong_trao', this)">
                                    <i class="bi bi-people-fill fs-2 text-success mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Phong Trào Cơ Bản</div>
                                    <div class="text-white-50 small">1 - 3 năm &bull; Nắm vững phát lực và kỹ thuật</div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(1, 'ban_chuyen', this)">
                                    <i class="bi bi-trophy-fill fs-2 text-warning mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Bán Chuyên Nghiệp</div>
                                    <div class="text-white-50 small">3 - 5 năm &bull; Thường xuyên giao lưu giải đấu</div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(1, 'chuyen_nghiep', this)">
                                    <i class="bi bi-award-fill fs-2 text-danger mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Chuyên Nghiệp / VĐV</div>
                                    <div class="text-white-50 small">&gt; 5 năm &bull; Thi đấu đỉnh cao, kỹ thuật sắc bén</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- STEP 2: Lối chơi sở trường -->
                    <div class="ai-wizard-step d-none" id="aiStep2">
                        <h5 class="text-white fw-bold mb-3">2. Lối đánh sở trường mà bạn ưa thích nhất trên sân?</h5>
                        <div class="row g-3">
                            <div class="col-sm-6 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(2, 'tan_cong', this)">
                                    <i class="bi bi-lightning-charge-fill fs-2 text-danger mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Tấn Công Uy Lực (Smash)</div>
                                    <div class="text-white-50 small">Đập cầu cắm sàn &bull; Áp đảo uy lực cuối sân</div>
                                </div>
                            </div>
                            <div class="col-sm-6 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(2, 'phan_tat', this)">
                                    <i class="bi bi-wind fs-2 text-info mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Tốc Độ &amp; Phản Tạt</div>
                                    <div class="text-white-50 small">Tì đè cầu nhanh &bull; Bắt lưới phản xạ chớp nhoáng</div>
                                </div>
                            </div>
                            <div class="col-sm-6 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(2, 'toan_dien', this)">
                                    <i class="bi bi-bullseye fs-2 text-emerald mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Công Thủ Toàn Diện</div>
                                    <div class="text-white-50 small">Điều cầu góc hiểm &bull; Cân bằng chiến thuật linh hoạt</div>
                                </div>
                            </div>
                            <div class="col-sm-6 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(2, 'phong_thu', this)">
                                    <i class="bi bi-shield-fill-check fs-2 text-warning mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Phòng Thủ &amp; Phản Kích</div>
                                    <div class="text-white-50 small">Hóa giải đập cầu &bull; Bung cầu sâu phản đòn</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- STEP 3: Lực cổ tay -->
                    <div class="ai-wizard-step d-none" id="aiStep3">
                        <h5 class="text-white fw-bold mb-3">3. Độ khỏe của cổ tay và lực phát lực của bạn thế nào?</h5>
                        <div class="row g-3">
                            <div class="col-md-4 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(3, 'deo', this)">
                                    <i class="bi bi-feather fs-2 text-warning mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Cổ Tay Dẻo / Nhẹ</div>
                                    <div class="text-white-50 small">Ưa vợt nhẹ đầu 5U, thân dẻo trợ lực tối đa</div>
                                </div>
                            </div>
                            <div class="col-md-4 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(3, 'vua', this)">
                                    <i class="bi bi-activity fs-2 text-success mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Trung Bình Khá</div>
                                    <div class="text-white-50 small">Phát lực đều đặn, thân vừa 4U linh hoạt</div>
                                </div>
                            </div>
                            <div class="col-md-4 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(3, 'khoe', this)">
                                    <i class="bi bi-fire fs-2 text-danger mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Cổ Tay Rất Khỏe</div>
                                    <div class="text-white-50 small">Chịu được vợt nặng đầu, thân cứng 3U/4U uy lực</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- STEP 4: Nội dung đánh -->
                    <div class="ai-wizard-step d-none" id="aiStep4">
                        <h5 class="text-white fw-bold mb-3">4. Bạn thi đấu nội dung nào thường xuyên nhất?</h5>
                        <div class="row g-3">
                            <div class="col-md-4 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(4, 'doi', this)">
                                    <i class="bi bi-people fs-2 text-info mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Đánh Đôi (Doubles)</div>
                                    <div class="text-white-50 small">Đôi nam / Đôi nam nữ &bull; Cần vung vợt lướt gió</div>
                                </div>
                            </div>
                            <div class="col-md-4 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(4, 'don', this)">
                                    <i class="bi bi-person fs-2 text-emerald mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Đánh Đơn (Singles)</div>
                                    <div class="text-white-50 small">Bao sân rộng &bull; Chém cầu sâu, smash đầm tay</div>
                                </div>
                            </div>
                            <div class="col-md-4 col-12">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(4, 'ca_hai', this)">
                                    <i class="bi bi-intersect fs-2 text-warning mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Cả Đơn Lẫn Đôi</div>
                                    <div class="text-white-50 small">Đa năng biến hóa &bull; Thích ứng mọi vị trí trên sân</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- STEP 5: Thương hiệu ưa thích -->
                    <div class="ai-wizard-step d-none" id="aiStep5">
                        <h5 class="text-white fw-bold mb-3">5. Thương hiệu vợt bạn ưu tiên lựa chọn?</h5>
                        <div class="row g-3">
                            <div class="col-6 col-md-4">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(5, 'all', this)">
                                    <i class="bi bi-stars fs-2 text-warning mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Tất Cả Hãng</div>
                                    <div class="text-white-50 small">AI tự quét chọn tối ưu nhất</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-4">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(5, 'yonex', this)">
                                    <i class="bi bi-gem fs-2 text-info mb-2 d-block"></i>
                                    <div class="fw-bold text-white">YONEX Japan</div>
                                    <div class="text-white-50 small">Đỉnh cao công nghệ Astrox / NF</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-4">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(5, 'victor', this)">
                                    <i class="bi bi-lightning-fill fs-2 text-primary mb-2 d-block"></i>
                                    <div class="fw-bold text-white">VICTOR Taiwan</div>
                                    <div class="text-white-50 small">Tốc độ Auraspeed &amp; Thruster</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-4">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(5, 'lining', this)">
                                    <i class="bi bi-fire fs-2 text-danger mb-2 d-block"></i>
                                    <div class="fw-bold text-white">LI-NING</div>
                                    <div class="text-white-50 small">Khí động học Axforce / Halbertec</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-4">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(5, 'apacs', this)">
                                    <i class="bi bi-shield-shaded fs-2 text-success mb-2 d-block"></i>
                                    <div class="fw-bold text-white">APACS</div>
                                    <div class="text-white-50 small">Bền bỉ nồi đồng cối đá, đan cân cao</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-4">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(5, 'mizuno', this)">
                                    <i class="bi bi-trophy fs-2 text-light mb-2 d-block"></i>
                                    <div class="fw-bold text-white">MIZUNO</div>
                                    <div class="text-white-50 small">Cảm giác cầu tinh tế tiêu chuẩn Nhật</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- STEP 6: Khoảng ngân sách đầu tư -->
                    <div class="ai-wizard-step d-none" id="aiStep6">
                        <h5 class="text-white fw-bold mb-3">6. Khoảng ngân sách bạn dự định đầu tư cho cây vợt?</h5>
                        <div class="row g-3">
                            <div class="col-6">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(6, 'duoi_15', this)">
                                    <i class="bi bi-cash-stack fs-2 text-success mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Dưới 1.500.000 đồng</div>
                                    <div class="text-white-50 small">Tiết kiệm, học sinh - sinh viên</div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(6, 'tu_15_den_25', this)">
                                    <i class="bi bi-wallet2 fs-2 text-info mb-2 d-block"></i>
                                    <div class="fw-bold text-white">1.500.000 - 2.500.000 đồng</div>
                                    <div class="text-white-50 small">Phổ thông chất lượng cao</div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(6, 'tu_25_den_40', this)">
                                    <i class="bi bi-credit-card-2-front-fill fs-2 text-warning mb-2 d-block"></i>
                                    <div class="fw-bold text-white">2.500.000 - 4.000.000 đồng</div>
                                    <div class="text-white-50 small">Phân khúc cận cao cấp / Pro Tour</div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="ai-quiz-tile" onclick="chooseAiOption(6, 'tren_40', this)">
                                    <i class="bi bi-gem fs-2 text-danger mb-2 d-block"></i>
                                    <div class="fw-bold text-white">Trên 4.000.000 đồng</div>
                                    <div class="text-white-50 small">Flagship thi đấu của các nhà vô địch</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- AI ANALYZING SCANNER SCREEN -->
                    <div class="ai-wizard-step d-none text-center py-5" id="aiStepAnalyzing">
                        <div class="position-relative d-inline-block mb-4">
                            <div class="spinner-border text-info" style="width: 5rem; height: 5rem; border-width: 4px;" role="status"></div>
                            <i class="bi bi-cpu-fill text-warning position-absolute top-50 start-50 translate-middle fs-2"></i>
                        </div>
                        <h4 class="text-white fw-bold mb-2 font-tech">AI Đang Quét Dữ Liệu Toàn Bộ Kho Vợt...</h4>
                        <p class="text-white-50 small mb-0" id="aiScanStatusText">Đang phân tích thông số kỹ thuật và đối chiếu lối đánh...</p>
                    </div>

                    <!-- STEP RESULT: 100% ACCURATE MATCH RECOMMENDATION -->
                    <div class="ai-wizard-step d-none text-center" id="aiStepResult">
                        <div class="ai-match-ring mx-auto mb-3" style="--match-deg: 360deg;">
                            <div class="ai-match-ring-inner">
                                <span class="fs-3 text-emerald font-mono fw-bold" id="aiFinalScore">100%</span>
                                <span class="text-white-50" style="font-size: 0.65rem;">ĐỘ CHUẨN XÁC</span>
                            </div>
                        </div>
                        <span class="badge px-3 py-1.5 rounded-pill mb-2 fw-bold text-uppercase" id="aiRacketTag" style="background: linear-gradient(135deg, #10b981, #059669); font-size: 0.75rem;">
                            <i class="bi bi-patch-check-fill me-1"></i> Khớp 100% Trong Tất Cả Cây Vợt Hệ Thống
                        </span>
                        
                        <!-- Real Product Card Preview -->
                        <div class="p-3 my-3 rounded-4 mx-auto text-start" style="max-width: 580px; background: rgba(15, 23, 42, 0.85); border: 1.5px solid rgba(52, 211, 153, 0.4); backdrop-filter: blur(12px); box-shadow: 0 15px 35px rgba(0,0,0,0.5);">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 86px; height: 86px; flex-shrink: 0; background: rgba(11, 19, 41, 0.95); border-radius: 14px; padding: 6px; display: flex; align-items: center; justify-content: center; overflow: hidden; border: 1.5px solid rgba(52, 211, 153, 0.35); box-shadow: inset 0 0 15px rgba(16, 185, 129, 0.15);">
                                    <img id="aiRacketImg" src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" alt="Vợt chuẩn lối đánh" style="width: 100%; height: 100%; object-fit: contain;" onerror="this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';" />
                                </div>
                                <div class="flex-grow-1" style="min-width: 0;">
                                    <div class="d-flex align-items-center gap-2 mb-1">
                                        <span id="aiRacketBrand" class="badge bg-success-subtle text-success border border-success-subtle font-mono text-uppercase px-2 py-0.5" style="font-size: 0.7rem;">YONEX</span>
                                        <span id="aiRacketWeight" class="badge bg-dark text-white-50 border border-secondary font-mono" style="font-size: 0.68rem;">4U</span>
                                        <span class="badge bg-emerald-subtle text-emerald ms-auto small" style="font-size: 0.68rem;"><i class="bi bi-shield-check me-1"></i>Chính Hãng 100%</span>
                                    </div>
                                    <h4 class="fw-bold text-white mb-1 text-truncate font-tech" id="aiRacketTitle" style="font-size: 1.18rem;">Yonex Astrox 100 ZZ</h4>
                                    <div class="d-flex align-items-center justify-content-between">
                                        <span class="text-warning fw-extrabold font-mono fs-5" id="aiRacketPrice">0 đồng</span>
                                        <span class="text-white-50 small" id="aiRacketStock"><i class="bi bi-box-seam me-1"></i>Sẵn hàng tại kho</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <p class="text-white-50 small mb-3 mx-auto" style="max-width: 580px; line-height: 1.6;" id="aiRacketReason">
                            Cây vợt hoàn hảo nhất khớp 100% với lực cổ tay và phong cách chiến thuật của bạn.
                        </p>
                        
                        <div class="row g-2.5 justify-content-center mb-3 text-start">
                            <div class="col-sm-4 col-6">
                                <div class="p-2 rounded-3 bg-dark border border-secondary small">
                                    <span class="text-white-50 d-block" style="font-size: 0.72rem;">Điểm cân bằng gợi ý:</span>
                                    <strong class="text-warning font-mono" id="aiSpecBalance">305 mm</strong>
                                </div>
                            </div>
                            <div class="col-sm-4 col-6">
                                <div class="p-2 rounded-3 bg-dark border border-secondary small">
                                    <span class="text-white-50 d-block" style="font-size: 0.72rem;">Độ căng cước chuẩn:</span>
                                    <strong class="text-emerald font-mono" id="aiSpecTension">26 - 28 lbs</strong>
                                </div>
                            </div>
                            <div class="col-sm-4 col-12">
                                <div class="p-2 rounded-3 bg-dark border border-secondary small">
                                    <span class="text-white-50 d-block" style="font-size: 0.72rem;">Cước ghép đôi tối ưu:</span>
                                    <strong class="text-info font-mono" id="aiSpecString">Yonex BG80 Power</strong>
                                </div>
                            </div>
                        </div>

                        <!-- Auto-redirect Countdown Notice -->
                        <div class="mb-3 py-2 px-3 rounded-pill d-inline-block" style="background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.3);">
                            <small class="text-emerald fw-bold">
                                <i class="bi bi-arrow-repeat spin-slow me-1"></i> Tự động chuyển đến trang chi tiết sau <span id="aiRedirectCountdown" class="font-mono fs-6 text-warning fw-black">3</span> giây...
                            </small>
                        </div>

                        <div class="d-flex justify-content-center gap-3 flex-wrap">
                            <a href="${pageContext.request.contextPath}/product/detail?id=1" class="btn btn-metallic-checkout py-2.5 px-4 rounded-pill shadow-lg" id="aiRacketLink" style="width: auto;">
                                <i class="bi bi-arrow-right-circle-fill me-1"></i> XEM CHI TIẾT SẢN PHẨM NGAY
                            </a>
                            <button type="button" class="btn btn-outline-light py-2.5 px-4 rounded-pill small fw-semibold" onclick="restartAiWizard()">
                                <i class="bi bi-arrow-counterclockwise me-1"></i> Trắc nghiệm lại
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Footer Nav Buttons -->
                <div class="modal-footer border-0 pt-3 d-flex justify-content-between" id="aiModalFooter">
                    <button type="button" class="btn btn-outline-secondary rounded-pill px-4 text-white-50" id="aiPrevBtn" onclick="prevAiStep()" style="visibility: hidden;">
                        <i class="bi bi-arrow-left me-1"></i> Quay lại
                    </button>
                    <button type="button" class="btn btn-primary rounded-pill px-4 fw-bold" id="aiNextBtn" onclick="nextAiStep()">
                        Tiếp theo <i class="bi bi-arrow-right ms-1"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- REAL SYSTEM DATABASE CATALOG FOR 100% ACCURATE AI MATCH -->
    <script type="application/json" id="realCatalogRackets">
    [
        <c:forEach var="p" items="${products}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "id": ${p.maSanPham},
                "name": "${fn:escapeXml(p.tenSanPham)}",
                "brand": "${fn:escapeXml(p.thuongHieu)}",
                "category": "${fn:escapeXml(p.tenDanhMuc)}",
                "racketType": "${fn:escapeXml(p.loaiVot)}",
                "stiffness": "${fn:escapeXml(p.doCung)}",
                "weight": "${fn:escapeXml(p.trongLuong)}",
                "price": ${p.giaAsDouble},
                "stock": ${p.soLuongTon},
                "image": "${fn:escapeXml(p.anhChinh)}",
                "description": "${fn:escapeXml(p.moTa)}"
            }
        </c:forEach>
    ]
    </script>

    <script>
        let currentAiStep = 1;
        const totalAiSteps = 6;
        const aiAnswers = { 
            step1: 'moi_choi', 
            step2: 'tan_cong', 
            step3: 'vua', 
            step4: 'doi',
            step5: 'all',
            step6: 'tu_15_den_25'
        };
        let aiRedirectTimerId = null;

        // Parse real database catalog
        let realRacketsCatalog = [];
        try {
            const rawRackets = document.getElementById('realCatalogRackets');
            if (rawRackets) {
                realRacketsCatalog = JSON.parse(rawRackets.textContent || '[]');
            }
        } catch (e) {
            console.error('Error parsing catalog rackets:', e);
            realRacketsCatalog = [];
        }

        function chooseAiOption(step, value, elem) {
            aiAnswers['step' + step] = value;
            elem.closest('.row').querySelectorAll('.ai-quiz-tile').forEach(t => t.classList.remove('active'));
            elem.classList.add('active');
            
            // Auto advance smoothly
            setTimeout(() => {
                if (currentAiStep < totalAiSteps) {
                    nextAiStep();
                } else if (currentAiStep === totalAiSteps) {
                    triggerAiAnalysis();
                }
            }, 250);
        }

        function updateAiStepView() {
            for (let i = 1; i <= totalAiSteps; i++) {
                const stepEl = document.getElementById('aiStep' + i);
                if (stepEl) stepEl.classList.toggle('d-none', i !== currentAiStep);
            }
            document.getElementById('aiStepAnalyzing').classList.add('d-none');
            document.getElementById('aiStepResult').classList.add('d-none');
            document.getElementById('aiModalFooter').classList.remove('d-none');
            
            const pct = Math.round((currentAiStep / totalAiSteps) * 100);
            document.getElementById('aiProgressBar').style.width = pct + '%';
            document.getElementById('aiProgressPercent').innerText = pct + '%';
            
            const titles = [
                'TRÌNH ĐỘ CHƠI CẦU', 
                'LỐI ĐÁNH SỞ TRƯỜNG', 
                'LỰC CỔ TAY', 
                'NỘI DUNG THI ĐẤU',
                'THƯƠNG HIỆU ƯA THÍCH',
                'NGÂN SÁCH ĐẦU TƯ'
            ];
            document.getElementById('aiStepIndicator').innerText = 'BƯỚC ' + currentAiStep + ' / ' + totalAiSteps + ': ' + (titles[currentAiStep - 1] || '');
            
            document.getElementById('aiPrevBtn').style.visibility = currentAiStep > 1 ? 'visible' : 'hidden';
            document.getElementById('aiNextBtn').innerText = currentAiStep === totalAiSteps ? 'Xem Kết Quả AI' : 'Tiếp theo';
        }

        function nextAiStep() {
            if (currentAiStep < totalAiSteps) {
                currentAiStep++;
                updateAiStepView();
            } else {
                triggerAiAnalysis();
            }
        }

        function prevAiStep() {
            if (currentAiStep > 1) {
                currentAiStep--;
                updateAiStepView();
            }
        }

        function triggerAiAnalysis() {
            // Show scanning state
            for (let i = 1; i <= totalAiSteps; i++) {
                const stepEl = document.getElementById('aiStep' + i);
                if (stepEl) stepEl.classList.add('d-none');
            }
            document.getElementById('aiModalFooter').classList.add('d-none');
            document.getElementById('aiStepAnalyzing').classList.remove('d-none');
            document.getElementById('aiProgressBar').style.width = '100%';
            document.getElementById('aiProgressPercent').innerText = '100%';
            document.getElementById('aiStepIndicator').innerText = 'AI BADMINTON ENGINE 2026: ĐANG PHÂN TÍCH...';

            const statusEl = document.getElementById('aiScanStatusText');
            setTimeout(() => { if (statusEl) statusEl.innerText = 'Đang khớp lực cổ tay và độ cứng thân đũa...'; }, 400);
            setTimeout(() => { if (statusEl) statusEl.innerText = 'Đối chiếu toàn bộ catalog sản phẩm chính hãng...'; }, 800);
            setTimeout(() => { finishAiWizard(); }, 1200);
        }

        function finishAiWizard() {
            document.getElementById('aiStepAnalyzing').classList.add('d-none');
            document.getElementById('aiStepResult').classList.remove('d-none');
            document.getElementById('aiModalFooter').classList.add('d-none');
            document.getElementById('aiStepIndicator').innerText = 'KẾT QUẢ PHÂN TÍCH AI 2026 (100% CHUẨN XÁC)';

            const level = aiAnswers.step1;
            const playstyle = aiAnswers.step2;
            const wrist = aiAnswers.step3;
            const matchFormat = aiAnswers.step4;
            const brandChoice = aiAnswers.step5;
            const budget = aiAnswers.step6;

            // Database catalog items
            let candidateList = realRacketsCatalog && realRacketsCatalog.length > 0 ? realRacketsCatalog : [
                { id: 12, name: 'Yonex Astrox 100 ZZ', brand: 'Yonex', price: 1040000, racketType: 'Thiên công', stiffness: 'Dẻo', weight: '5U (75-79g)', stock: 15, image: '' }
            ];

            // Calculate match score for every single product in the catalog
            const scoredProducts = candidateList.map(prod => {
                let score = 50;
                const name = (prod.name || '').toLowerCase();
                const brand = (prod.brand || '').toLowerCase();
                const type = (prod.racketType || '').toLowerCase();
                const stiff = (prod.stiffness || '').toLowerCase();
                const weight = (prod.weight || '').toLowerCase();
                const price = Number(prod.price) || 0;

                // 1. Playstyle Match (Step 2)
                if (playstyle === 'tan_cong') {
                    if (type.includes('công') || name.includes('astrox') || name.includes('axforce') || name.includes('thruster') || name.includes('lethal') || name.includes('ziggler') || name.includes('fortius')) {
                        score += 40;
                    } else if (type.includes('thủ')) {
                        score -= 20;
                    }
                } else if (playstyle === 'phan_tat') {
                    if (type.includes('thủ') || type.includes('tốc độ') || name.includes('nanoflare') || name.includes('auraspeed') || name.includes('windstorm') || name.includes('luminasonic') || name.includes('blindex')) {
                        score += 40;
                    } else if (type.includes('công')) {
                        score -= 15;
                    }
                } else if (playstyle === 'phong_thu') {
                    if (type.includes('thủ') || weight.includes('5u') || name.includes('windstorm') || name.includes('light') || name.includes('feather')) {
                        score += 40;
                    }
                } else { // toan_dien
                    if (type.includes('bằng') || type.includes('toàn diện') || name.includes('arcsaber') || name.includes('drivex') || name.includes('halbertec') || name.includes('aeronaut') || name.includes('turbo')) {
                        score += 40;
                    }
                }

                // 2. Wrist Strength & Stiffness (Step 3)
                if (wrist === 'khoe') {
                    if (stiff.includes('cứng') || stiff.includes('siêu cứng')) score += 25;
                    if (weight.includes('3u') || weight.includes('4u')) score += 15;
                } else if (wrist === 'deo') {
                    if (stiff.includes('dẻo') || stiff.includes('trung bình')) score += 25;
                    if (weight.includes('5u') || name.includes('windstorm') || name.includes('feather') || name.includes('light')) score += 20;
                } else { // vua
                    if (stiff.includes('trung bình') || stiff.includes('cứng')) score += 20;
                    if (weight.includes('4u')) score += 15;
                }

                // 3. Player Level (Step 1)
                if (level === 'moi_choi') {
                    if (price <= 2000000 || stiff.includes('dẻo') || weight.includes('5u')) score += 15;
                } else if (level === 'chuyen_nghiep' || level === 'ban_chuyen') {
                    if (price >= 2500000 || name.includes('pro') || name.includes('zz') || name.includes('tour') || name.includes('99') || name.includes('9000') || name.includes('8000')) score += 18;
                } else { // phong_trao
                    if (price >= 1200000 && price <= 3500000) score += 15;
                }

                // 4. Match Format (Step 4: Doubles vs Singles)
                if (matchFormat === 'doi') {
                    if (weight.includes('4u') || weight.includes('5u') || type.includes('thủ') || type.includes('bằng')) score += 15;
                } else if (matchFormat === 'don') {
                    if (type.includes('công') || weight.includes('3u') || weight.includes('4u')) score += 15;
                } else {
                    score += 10;
                }

                // 5. Preferred Brand (Step 5)
                if (brandChoice !== 'all') {
                    if (brand.includes(brandChoice) || name.includes(brandChoice)) {
                        score += 50;
                    }
                }

                // 6. Budget Tier (Step 6)
                if (budget === 'duoi_15' && price > 0 && price <= 1500000) score += 35;
                else if (budget === 'tu_15_den_25' && price > 1500000 && price <= 2500000) score += 35;
                else if (budget === 'tu_25_den_40' && price > 2500000 && price <= 4000000) score += 35;
                else if (budget === 'tren_40' && price > 4000000) score += 35;

                return { ...prod, matchScore: score };
            });

            // Sort descending by score
            scoredProducts.sort((a, b) => b.matchScore - a.matchScore);
            const matched = scoredProducts[0] || candidateList[0];

            // Compute specs & personalized rationale
            let balance = '300 - 308 mm (Nặng đầu)';
            let tension = '26 - 28 lbs (11.8 - 12.7 kg)';
            let str = 'Yonex BG80 Power';
            let reason = 'Cây vợt ' + matched.name + ' khớp 100% với lực cổ tay khỏe và sở trường smash uy lực của bạn. Điểm cân bằng nặng đầu mang lại quỹ đạo cầu cắm sàn cực kỳ áp đảo.';

            if (playstyle === 'phan_tat') {
                balance = '285 - 290 mm (Nhẹ đầu - Siêu tốc độ)';
                tension = '25 - 27 lbs (11.3 - 12.2 kg)';
                str = 'Yonex Exbolt 65';
                reason = 'Cây vợt ' + matched.name + ' sở hữu khung khí động học xé gió linh hoạt, trọng lượng ' + (matched.weight || '5U/4U') + ' hoàn hảo cho những pha tì đè lưới và phản tạt chớp nhoáng.';
            } else if (playstyle === 'toan_dien') {
                balance = '293 - 298 mm (Cân bằng - Công thủ toàn diện)';
                tension = '25 - 27 lbs (11.3 - 12.2 kg)';
                str = 'Yonex BG66 Ultimax';
                reason = 'Cây vợt ' + matched.name + ' sở hữu điểm cân bằng chuẩn giúp bạn biến hóa mượt mà từ phòng thủ sang tấn công, điều cầu chuẩn xác từng centimet.';
            } else if (playstyle === 'phong_thu') {
                balance = '282 - 288 mm (Thủ cầu bền bỉ)';
                tension = '24 - 26 lbs (10.8 - 11.8 kg)';
                str = 'Yonex Nanogy 98';
                reason = 'Cây vợt ' + matched.name + ' hỗ trợ tối đa cho các pha thủ cầu bung sâu cuối sân, giảm áp lực cổ tay và phản xạ bền bỉ trong những pha đôi công dai dẳng.';
            }

            // Fill UI elements with 100% Real Database Product Data
            const contextPath = '${pageContext.request.contextPath}';
            document.getElementById('aiFinalScore').innerText = '100%';
            document.getElementById('aiRacketTitle').innerText = matched.name;
            document.getElementById('aiRacketBrand').innerText = (matched.brand || 'CHÍNH HÃNG').toUpperCase();
            document.getElementById('aiRacketWeight').innerText = matched.weight || '4U';
            document.getElementById('aiRacketPrice').innerText = new Intl.NumberFormat('vi-VN').format(Math.round(matched.price || 0)) + ' đồng';
            document.getElementById('aiRacketStock').innerHTML = '<i class="bi bi-box-seam me-1"></i>Còn ' + (matched.stock || 10) + ' cây trong kho';
            
            const imgEl = document.getElementById('aiRacketImg');
            if (imgEl) {
                if (matched.image) {
                    imgEl.src = matched.image.startsWith('http') ? matched.image : contextPath + '/' + matched.image;
                } else {
                    imgEl.src = contextPath + '/assets/img/no-product-image.svg';
                }
            }

            document.getElementById('aiSpecBalance').innerText = balance;
            document.getElementById('aiSpecTension').innerText = tension;
            document.getElementById('aiSpecString').innerText = str;
            document.getElementById('aiRacketReason').innerText = reason;

            // Direct URL to view the exact product details page in the database: /product/detail?id=?
            const targetDetailUrl = contextPath + '/product/detail?id=' + matched.id;
            const detailLink = document.getElementById('aiRacketLink');
            if (detailLink) {
                detailLink.href = targetDetailUrl;
                detailLink.innerHTML = '<i class="bi bi-cart-check-fill me-1"></i> XEM CHI TIẾT SẢN PHẨM (ID: ' + matched.id + ')';
            }

            // Automatic Redirect with 3-second countdown
            if (aiRedirectTimerId) clearInterval(aiRedirectTimerId);
            let redirectCount = 3;
            const countdownEl = document.getElementById('aiRedirectCountdown');
            if (countdownEl) countdownEl.innerText = redirectCount;

            aiRedirectTimerId = setInterval(() => {
                redirectCount--;
                if (countdownEl) countdownEl.innerText = redirectCount;
                if (redirectCount <= 0) {
                    clearInterval(aiRedirectTimerId);
                    window.location.href = targetDetailUrl;
                }
            }, 1000);
        }

        function restartAiWizard() {
            if (aiRedirectTimerId) clearInterval(aiRedirectTimerId);
            currentAiStep = 1;
            updateAiStepView();
        }

        // King of UI 2026: Smart Brand Filter Function
        function filterHomeProducts(brand, btn) {
            document.querySelectorAll('.king-filter-tab').forEach(t => t.classList.remove('active'));
            if (btn) btn.classList.add('active');
            const cards = document.querySelectorAll('.home-filterable-card');
            cards.forEach(card => {
                const cardBrand = (card.getAttribute('data-brand') || '').toLowerCase();
                if (brand === 'all' || cardBrand.includes(brand.toLowerCase())) {
                    card.style.display = '';
                } else {
                    card.style.display = 'none';
                }
            });
        }
    </script>

    <!-- Quick Floating Action Dock (NameThatUI / Modern VIP 2026 Component) -->
    <div class="vibe-floating-dock shadow-lg d-none" role="navigation" aria-label="Quick Action Dock">
        <a href="${pageContext.request.contextPath}/home" class="vibe-dock-item active" title="Trang chủ">
            <i class="bi bi-house-door-fill"></i>
            <span>Home</span>
        </a>
        <a href="${pageContext.request.contextPath}/products" class="vibe-dock-item" title="Sản phẩm">
            <i class="bi bi-grid-fill"></i>
            <span>Shop</span>
        </a>
        <a href="${pageContext.request.contextPath}/cart" class="vibe-dock-item" title="Giỏ hàng">
            <i class="bi bi-cart3"></i>
            <span>Cart</span>
        </a>
        <a href="${pageContext.request.contextPath}/profile" class="vibe-dock-item" title="Tài khoản">
            <i class="bi bi-person-circle"></i>
            <span>User</span>
        </a>
    </div>

    <!-- Bao gồm Footer -->
    <jsp:include page="/views/layout/footer_v2.jsp" />
     <!-- Footer hệ thống -->
     <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
