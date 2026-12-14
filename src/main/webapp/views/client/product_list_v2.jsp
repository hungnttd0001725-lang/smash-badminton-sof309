<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-version="v2">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Hệ thống vợt cầu lông thi đấu công nghệ Cyber V2 2026 - Badminton Shop. Laser FRS Cone Cap, đan cước điện tử chuẩn BWF.">
    <title>Sản Phẩm Cầu Lông Thi Đấu Cyber 2026 - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Roboto:wght@300;400;500;700;900&display=swap&subset=vietnamese,latin-ext" rel="stylesheet">
    <!-- Premium CSS Framework -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/animations.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/components.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20261013_crystal_clear">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/modern-experience.css?v=20261013">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/responsive.css?v=20261023">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
    <style>
        :root {
            --brand-primary: #10b981;
            --brand-primary-dark: #059669;
            --cyber-cyan: #06b6d4;
            --cyber-cyan-glow: #38bdf8;
            --cyber-bg-obsidian: #0b1328;
            --cyber-card-bg: rgba(15, 23, 42, 0.88);
            --brand-gradient: linear-gradient(135deg, #06b6d4 0%, #10b981 100%);
            --transition-smooth: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
        }
        body {
            font-family: 'Plus Jakarta Sans', 'Inter', system-ui, -apple-system, sans-serif;
            background-color: var(--cyber-bg-obsidian) !important;
            color: #f1f5f9 !important;
        }

        /* ==============================================================
           1. V2 CYBER PAVILION SHOWCASE BANNER 2026
           ============================================================== */
        .catalog-hero-pavilion-v2 {
            background: radial-gradient(120% 120% at 85% 15%, rgba(6, 182, 212, 0.25) 0%, transparent 60%),
                        linear-gradient(135deg, #091322 0%, #0d1f38 50%, #062b33 100%);
            color: #ffffff;
            border-radius: 24px;
            padding: 1.75rem 2rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 20px 45px -10px rgba(0, 0, 0, 0.6), 0 0 25px rgba(6, 182, 212, 0.15);
            border: 1px solid rgba(56, 189, 248, 0.28);
            margin-bottom: 1.75rem;
        }
        .catalog-hero-pavilion-v2::after {
            content: "";
            position: absolute;
            top: -40%;
            right: -10%;
            width: 340px;
            height: 340px;
            background: radial-gradient(circle, rgba(16, 185, 129, 0.2) 0%, transparent 70%);
            filter: blur(40px);
            pointer-events: none;
        }
        .hero-feature-pill-v2 {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            background: rgba(15, 23, 42, 0.7);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(56, 189, 248, 0.35);
            padding: 0.4rem 0.85rem;
            border-radius: 999px;
            font-size: 0.775rem;
            font-weight: 700;
            color: #38bdf8;
            white-space: nowrap;
            transition: var(--transition-smooth);
            box-shadow: 0 0 10px rgba(6, 182, 212, 0.1);
        }
        .hero-feature-pill-v2:hover {
            background: rgba(6, 182, 212, 0.25);
            color: #ffffff;
            border-color: #38bdf8;
            transform: translateY(-2px);
            box-shadow: 0 0 16px rgba(56, 189, 248, 0.35);
        }

        /* ==============================================================
           2. V2 CYBER SIDEBAR FILTER & CYBER SLIDER
           ============================================================== */
        .custom-card-filter-v2 {
            border: 1px solid rgba(56, 189, 248, 0.28);
            border-radius: 22px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5), 0 0 20px rgba(6, 182, 212, 0.08);
            background: var(--cyber-card-bg);
            backdrop-filter: blur(16px);
            overflow: hidden;
            transition: var(--transition-smooth);
        }
        .custom-card-filter-v2 .card-header {
            background: linear-gradient(135deg, rgba(6, 182, 212, 0.3) 0%, rgba(16, 185, 129, 0.25) 100%) !important;
            border-bottom: 1px solid rgba(56, 189, 248, 0.25);
            color: #ffffff;
            padding: 1.15rem 1.35rem;
        }
        .filter-section-title-v2 {
            font-size: 0.825rem;
            font-weight: 800;
            letter-spacing: 0.75px;
            color: #38bdf8;
            text-transform: uppercase;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .filter-radio-pill-v2 {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0.6rem 0.85rem;
            border-radius: 12px;
            border: 1px solid rgba(148, 163, 184, 0.15);
            background: rgba(30, 41, 59, 0.6);
            cursor: pointer;
            transition: all 0.2s ease;
            margin-bottom: 0.4rem;
            color: #cbd5e1;
        }
        .filter-radio-pill-v2:hover {
            background: rgba(6, 182, 212, 0.15);
            border-color: rgba(56, 189, 248, 0.4);
            color: #ffffff;
            transform: translateX(3px);
        }
        .filter-radio-pill-v2.is-active,
        .filter-radio-pill-v2:has(.form-check-input:checked) {
            background: rgba(6, 182, 212, 0.22);
            border-color: #38bdf8;
            box-shadow: 0 0 12px rgba(6, 182, 212, 0.25);
            color: #38bdf8;
            font-weight: 800;
        }

        /* V2 Price Slider Box */
        .cyber-price-slider-box {
            background: linear-gradient(145deg, rgba(15, 23, 42, 0.95) 0%, rgba(30, 41, 59, 0.8) 50%, rgba(15, 23, 42, 0.95) 100%);
            border: 1.5px solid rgba(56, 189, 248, 0.32);
            border-radius: 20px;
            padding: 1.35rem 1.25rem 1.15rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.6), 0 0 20px rgba(6, 182, 212, 0.12);
            position: relative;
            overflow: hidden;
            backdrop-filter: blur(14px);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .cyber-price-slider-box::before {
            content: "";
            position: absolute;
            top: 0; left: 0; right: 0; height: 4px;
            background: linear-gradient(90deg, #06b6d4 0%, #38bdf8 50%, #10b981 100%);
            border-radius: 20px 20px 0 0;
            box-shadow: 0 0 10px #06b6d4;
        }
        .cyber-price-slider-box:hover {
            border-color: #38bdf8;
            box-shadow: 0 14px 35px rgba(0, 0, 0, 0.7), 0 0 25px rgba(56, 189, 248, 0.25);
            transform: translateY(-2px);
        }
        .cyber-price-slider-box .slider-title {
            font-size: 0.825rem;
            font-weight: 800;
            color: #38bdf8;
            letter-spacing: 1.1px;
            text-transform: uppercase;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1.1rem;
            text-shadow: 0 0 10px rgba(56, 189, 248, 0.4);
            white-space: nowrap;
        }
        .cyber-price-slider-box .slider-track-wrap {
            position: relative;
            width: 100%;
            margin-bottom: 0.9rem;
            padding: 4px 0;
        }
        .cyber-price-slider-box .cyber-range-input {
            -webkit-appearance: none;
            appearance: none;
            width: 100%;
            height: 10px;
            border-radius: 999px;
            background: linear-gradient(to right, #06b6d4 0%, #10b981 100%);
            outline: none;
            cursor: pointer;
            box-shadow: inset 0 2px 5px rgba(0, 0, 0, 0.5), 0 0 8px rgba(6, 182, 212, 0.3);
            transition: all 0.2s ease;
        }
        .cyber-price-slider-box .cyber-range-input::-webkit-slider-thumb {
            -webkit-appearance: none;
            appearance: none;
            width: 26px;
            height: 26px;
            border-radius: 50%;
            background: #ffffff;
            border: 3.5px solid #06b6d4;
            box-shadow: 0 0 15px #06b6d4, 0 0 0 4px rgba(6, 182, 212, 0.3);
            cursor: grab;
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .cyber-price-slider-box .cyber-range-input::-webkit-slider-thumb:hover,
        .cyber-price-slider-box .cyber-range-input::-webkit-slider-thumb:active {
            transform: scale(1.22);
            border-color: #10b981;
            box-shadow: 0 0 20px #10b981, 0 0 0 8px rgba(16, 185, 129, 0.35);
            cursor: grabbing;
        }
        .cyber-price-slider-box .cyber-range-input::-moz-range-thumb {
            width: 26px;
            height: 26px;
            border-radius: 50%;
            background: #ffffff;
            border: 3.5px solid #06b6d4;
            box-shadow: 0 0 15px #06b6d4, 0 0 0 4px rgba(6, 182, 212, 0.3);
            cursor: grab;
        }
        .cyber-price-slider-box .slider-values-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 0.9rem;
            gap: 8px;
        }
        .cyber-price-slider-box .min-val {
            font-size: 0.85rem;
            font-weight: 700;
            color: #94a3b8;
            background: rgba(15, 23, 42, 0.8);
            padding: 0.35rem 0.65rem;
            border-radius: 10px;
            border: 1px solid rgba(148, 163, 184, 0.2);
            font-family: 'Plus Jakarta Sans', monospace;
            white-space: nowrap;
        }
        .cyber-price-slider-box .max-val {
            font-size: 1.05rem;
            font-weight: 900;
            color: #38bdf8;
            background: rgba(15, 23, 42, 0.95);
            padding: 0.35rem 0.85rem;
            border-radius: 10px;
            border: 1.5px solid rgba(56, 189, 248, 0.5);
            font-family: 'Plus Jakarta Sans', monospace;
            box-shadow: 0 0 12px rgba(56, 189, 248, 0.25);
            letter-spacing: 0.5px;
            white-space: nowrap;
        }
        .slider-presets-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 6px;
            margin-bottom: 0.85rem;
        }
        .preset-price-btn {
            background: rgba(30, 41, 59, 0.8);
            border: 1px solid rgba(148, 163, 184, 0.2);
            color: #cbd5e1;
            font-size: 0.75rem;
            font-weight: 700;
            padding: 0.45rem 0.5rem;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            text-align: center;
        }
        .preset-price-btn:hover {
            background: rgba(6, 182, 212, 0.2);
            color: #38bdf8;
            border-color: #38bdf8;
            box-shadow: 0 0 10px rgba(6, 182, 212, 0.25);
            transform: translateY(-1px);
        }
        .cyber-price-slider-box .btn-reset-slider {
            width: 100%;
            background: rgba(30, 41, 59, 0.85);
            color: #e2e8f0 !important;
            border: 1.5px solid rgba(56, 189, 248, 0.35);
            border-radius: 12px;
            padding: 0.75rem 1rem;
            font-weight: 700;
            font-size: 0.875rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.55rem;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            cursor: pointer;
            box-shadow: 0 0 12px rgba(6, 182, 212, 0.15);
        }
        .cyber-price-slider-box .btn-reset-slider:hover {
            background: linear-gradient(135deg, #06b6d4 0%, #10b981 100%);
            color: #ffffff !important;
            border-color: #10b981;
            box-shadow: 0 0 20px rgba(6, 182, 212, 0.45);
            transform: translateY(-2px);
        }
        .cyber-price-slider-box .btn-reset-slider:hover i {
            transform: rotate(180deg);
            color: #ffffff !important;
        }

        /* ==============================================================
           3. V2 TOOLBAR & VIEW SWITCHER
           ============================================================== */
        .vibe-glass-panel-v2 {
            background: var(--cyber-card-bg);
            border: 1px solid rgba(56, 189, 248, 0.25);
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(14px);
        }
        .view-switcher-group-v2 {
            display: inline-flex;
            background: rgba(15, 23, 42, 0.8);
            padding: 3px;
            border-radius: 12px;
            border: 1px solid rgba(56, 189, 248, 0.2);
        }
        .view-btn-v2 {
            border: none;
            background: transparent;
            color: #94a3b8;
            padding: 0.35rem 0.65rem;
            border-radius: 9px;
            font-size: 0.95rem;
            transition: var(--transition-smooth);
            cursor: pointer;
        }
        .view-btn-v2.is-active {
            background: rgba(6, 182, 212, 0.25);
            color: #38bdf8;
            box-shadow: 0 0 10px rgba(6, 182, 212, 0.3);
            font-weight: 700;
        }

        /* ==============================================================
           4. V2 PRODUCT CARD CYBER NEON 2026
           ============================================================== */
        @media (min-width: 992px) {
            .col-product-4, .col-product-5 {
                flex: 0 0 25% !important;
                max-width: 25% !important;
                width: 25% !important;
            }
        }
        @media (min-width: 768px) and (max-width: 991.98px) {
            .col-product-4, .col-product-5 {
                flex: 0 0 33.333333% !important;
                max-width: 33.333333% !important;
                width: 33.333333% !important;
            }
        }
        @media (max-width: 767.98px) {
            .col-product-4, .col-product-5 {
                flex: 0 0 50% !important;
                max-width: 50% !important;
                width: 50% !important;
            }
        }

        .product-card-custom-v2 {
            border: 1.5px solid rgba(56, 189, 248, 0.25);
            border-radius: 20px;
            background: rgba(15, 23, 42, 0.85) !important;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5), 0 0 15px rgba(6, 182, 212, 0.08);
            backdrop-filter: blur(14px);
            transition: var(--transition-smooth);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            position: relative;
        }
        .product-card-custom-v2:hover {
            transform: translateY(-8px) scale(1.015);
            border-color: #38bdf8;
            box-shadow: 0 18px 45px rgba(0, 0, 0, 0.7), 0 0 25px rgba(56, 189, 248, 0.35);
        }
        .product-img-wrapper-v2 {
            background: #ffffff !important;
            height: 195px !important;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            padding: 12px !important;
            border-bottom: 1px solid rgba(56, 189, 248, 0.2) !important;
            position: relative !important;
            overflow: hidden !important;
        }
        .product-img-mk {
            max-height: 175px !important;
            max-width: 92% !important;
            width: auto !important;
            height: auto !important;
            object-fit: contain !important;
            image-rendering: -webkit-optimize-contrast !important;
            transition: transform 0.4s cubic-bezier(0.16, 1, 0.3, 1) !important;
        }
        .product-card-custom-v2:hover .product-img-mk {
            transform: scale(1.08) translateY(-4px) !important;
        }

        .btn-card-action-floating-v2 {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: rgba(15, 23, 42, 0.85);
            border: 1px solid rgba(56, 189, 248, 0.35);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #38bdf8;
            font-size: 0.85rem;
            cursor: pointer;
            box-shadow: 0 0 8px rgba(6, 182, 212, 0.25);
            transition: var(--transition-smooth);
        }
        .btn-card-action-floating-v2:hover {
            background: #06b6d4;
            color: #ffffff;
            border-color: #38bdf8;
            transform: scale(1.12);
            box-shadow: 0 0 15px #06b6d4;
        }

        .product-title-v2 {
            font-size: 0.925rem;
            font-weight: 700;
            color: #f8fafc;
            line-height: 1.35;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            text-overflow: ellipsis;
            min-height: 2.5rem;
            transition: color 0.2s;
        }
        .product-card-custom-v2:hover .product-title-v2 {
            color: #38bdf8;
            text-shadow: 0 0 8px rgba(56, 189, 248, 0.4);
        }
        .spec-badge-micro-v2 {
            font-size: 0.68rem;
            font-weight: 700;
            padding: 0.2rem 0.5rem;
            border-radius: 6px;
            background: rgba(30, 41, 59, 0.8);
            color: #94a3b8;
            border: 1px solid rgba(148, 163, 184, 0.2);
        }

        /* Guaranteed No-Wrap Cyber Price */
        .product-price-value-v2 {
            white-space: nowrap !important;
            display: inline-flex !important;
            align-items: baseline !important;
            gap: 2px !important;
            font-size: 1.05rem !important;
            font-weight: 800 !important;
            color: #34d399 !important;
            letter-spacing: -0.3px !important;
            line-height: 1.2 !important;
            text-shadow: 0 0 8px rgba(52, 211, 153, 0.35);
        }

        .btn-card-add-cart-v2 {
            background: linear-gradient(135deg, #06b6d4 0%, #10b981 100%);
            color: #ffffff;
            border: none;
            width: 36px;
            height: 36px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
            cursor: pointer;
            box-shadow: 0 0 15px rgba(6, 182, 212, 0.35);
            transition: var(--transition-smooth);
        }
        .btn-card-add-cart-v2:hover {
            transform: scale(1.08) rotate(4deg);
            box-shadow: 0 0 25px rgba(16, 185, 129, 0.6);
            color: #ffffff;
        }

        /* LIST VIEW MODE V2 */
        .products-grid-wrapper.is-list-view #productsGridRow .product-item-col {
            flex: 0 0 100% !important;
            max-width: 100% !important;
            width: 100% !important;
        }
        .products-grid-wrapper.is-list-view .product-card-custom-v2 {
            flex-direction: row !important;
            align-items: center;
            padding: 1rem;
            gap: 1.5rem;
        }
        .products-grid-wrapper.is-list-view .product-img-wrapper-v2 {
            height: 160px !important;
            width: 170px !important;
            flex-shrink: 0;
            border-bottom: none !important;
            border-right: 1px solid rgba(56, 189, 248, 0.2) !important;
            border-radius: 14px;
        }
        .products-grid-wrapper.is-list-view .card-body {
            display: flex;
            flex-direction: column;
            justify-content: center;
            flex-grow: 1;
            padding: 0;
        }
        .products-grid-wrapper.is-list-view .list-actions-col {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            justify-content: center;
            min-width: 200px;
            padding-left: 1.5rem;
            border-left: 1px dashed rgba(56, 189, 248, 0.25);
        }
    </style>
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px mt-4 mb-5">
        <!-- Breadcrumb & Status -->
        <nav aria-label="breadcrumb" class="mb-3 d-flex justify-content-between align-items-center flex-wrap gap-2">
            <ol class="breadcrumb bg-transparent p-0 mb-0">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                <li class="breadcrumb-item active fw-bold text-white" aria-current="page">Sản Phẩm Cầu Lông Cyber</li>
            </ol>
            <div class="d-none d-md-flex align-items-center gap-2">
                <span class="badge rounded-pill px-3 py-1 font-tech" style="background: rgba(6, 182, 212, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.35);">
                    <i class="bi bi-patch-check-fill me-1"></i>Chính Hãng BWF Cyber 2026
                </span>
            </div>
        </nav>

        <div class="row g-4">
            <!-- ===== SIDEBAR FILTER ===== -->
            <div class="col-lg-3 col-xxl-3">
                <div class="sticky-sidebar" style="top: 24px; z-index: 10;">
                    <div class="custom-card-filter-v2">
                        <div class="card-header d-flex align-items-center justify-content-between">
                            <h6 class="mb-0 fw-bold d-flex align-items-center text-white">
                                <i class="bi bi-funnel-fill me-2 text-warning"></i>BỘ LỌC THI ĐẤU PRO 2026
                            </h6>
                            <span class="badge bg-warning text-dark font-tech px-2.5 py-1 rounded-pill shadow-xs" style="font-size: 0.68rem; font-weight: 800; letter-spacing: 0.5px;">APEX PRO</span>
                        </div>
                        <div class="card-body p-3.5 p-xl-4">
                            <form action="${pageContext.request.contextPath}/products" method="GET" id="filterForm">
                                <!-- Category -->
                                <div class="mb-4">
                                    <h6 class="filter-section-title-v2 mb-2.5">
                                        <i class="bi bi-tag-fill me-1 text-info"></i>Danh Mục Sản Phẩm
                                    </h6>
                                    <div class="d-flex flex-column">
                                        <c:forEach var="c" items="${categories}">
                                            <div class="filter-radio-pill-v2 ${selectedCategory == c.maDanhMuc ? 'is-active' : ''}">
                                                <div class="d-flex align-items-center gap-2">
                                                    <input class="form-check-input mt-0" type="radio" name="category"
                                                           id="cat_${c.maDanhMuc}" value="${c.maDanhMuc}"
                                                           <c:if test="${selectedCategory == c.maDanhMuc}">checked</c:if>>
                                                    <label class="form-check-label mb-0" for="cat_${c.maDanhMuc}" style="font-size:0.875rem; cursor:pointer;">
                                                        ${fn:escapeXml(c.tenDanhMuc)}
                                                    </label>
                                                </div>
                                                <i class="bi bi-chevron-right text-muted" style="font-size: 0.75rem;"></i>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>

                                <!-- Brand -->
                                <div class="mb-4 border-top border-secondary border-opacity-25 pt-3">
                                    <h6 class="filter-section-title-v2 mb-2.5">
                                        <i class="bi bi-award-fill me-1 text-primary"></i>Thương Hiệu
                                    </h6>
                                    <div class="d-flex flex-column">
                                        <c:forEach var="b" items="${['Yonex','Victor','Li-Ning','Mizuno','Kawasaki']}">
                                            <div class="filter-radio-pill-v2 ${selectedBrand == b ? 'is-active' : ''}">
                                                <div class="d-flex align-items-center gap-2">
                                                    <input class="form-check-input mt-0" type="radio" name="brand"
                                                           id="brand_${b}" value="${b}"
                                                           <c:if test="${selectedBrand == b}">checked</c:if>>
                                                    <label class="form-check-label mb-0" for="brand_${b}" style="font-size:0.875rem; cursor:pointer;">
                                                        ${b}
                                                    </label>
                                                </div>
                                                <span class="badge border border-secondary border-opacity-40 rounded-pill text-muted" style="font-size: 0.65rem;">PRO</span>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>

                                <!-- Khoảng Giá Tự Động Slider -->
                                <div class="mb-4 border-top border-secondary border-opacity-25 pt-3">
                                    <div class="cyber-price-slider-box" id="priceSliderBox">
                                        <div class="slider-title">
                                            <span class="d-flex align-items-center gap-1.5" style="white-space: nowrap;">
                                                <i class="bi bi-sliders2-vertical text-info"></i>KHOẢNG GIÁ TỐI ĐA
                                            </span>
                                            <span class="badge rounded-pill bg-info-subtle text-info fw-bold" style="font-size: 0.7rem;">TỰ ĐỘNG LIVE</span>
                                        </div>
                                        <div class="slider-track-wrap">
                                            <input type="range" class="cyber-range-input" id="cyberPriceRangeSlider" 
                                                   min="200000" max="6000000" step="200000" 
                                                   data-min="${not empty dbMinPrice ? dbMinPrice : 200000}" 
                                                   data-max="${not empty dbMaxPrice ? dbMaxPrice : 6000000}" 
                                                   value="${not empty currentMaxPrice ? currentMaxPrice : (not empty dbMaxPrice ? dbMaxPrice : 6000000)}" />
                                        </div>
                                        <div class="slider-values-row">
                                            <span class="min-val">
                                                <fmt:formatNumber value="${not empty dbMinPrice ? dbMinPrice : 200000}" pattern="#,###"/> đồng
                                            </span>
                                            <span class="max-val" id="cyberPriceMaxDisplay">
                                                <fmt:formatNumber value="${not empty currentMaxPrice ? currentMaxPrice : (not empty dbMaxPrice ? dbMaxPrice : 6000000)}" pattern="#,###"/> đồng
                                            </span>
                                        </div>
                                        <c:set var="calcMin" value="${not empty dbMinPrice ? dbMinPrice : 200000}" />
                                        <c:set var="calcMax" value="${not empty dbMaxPrice ? dbMaxPrice : 6000000}" />
                                        <c:set var="stepSpan" value="${(calcMax - calcMin) / 3}" />
                                        <div class="slider-presets-grid">
                                            <button type="button" class="preset-price-btn" data-price="${calcMin + stepSpan}" onclick="window.setPresetPrice(this.dataset.price)">
                                                &lt; <fmt:formatNumber value="${(calcMin + stepSpan)/1000000}" maxFractionDigits="1"/> Tr
                                            </button>
                                            <button type="button" class="preset-price-btn" data-price="${calcMin + stepSpan * 2}" onclick="window.setPresetPrice(this.dataset.price)">
                                                &lt; <fmt:formatNumber value="${(calcMin + stepSpan * 2)/1000000}" maxFractionDigits="1"/> Tr
                                            </button>
                                            <button type="button" class="preset-price-btn" data-price="${calcMax}" onclick="window.setPresetPrice(this.dataset.price)">
                                                Tất Cả (<fmt:formatNumber value="${calcMax/1000000}" maxFractionDigits="1"/>Tr)
                                            </button>
                                            <button type="button" class="preset-price-btn text-info fw-bold" onclick="window.resetPriceFilter()">
                                                <i class="bi bi-arrow-repeat me-1"></i>Đặt lại
                                            </button>
                                        </div>
                                        <button type="button" class="btn-reset-slider" id="btnResetPriceSlider" onclick="window.resetPriceFilter();">
                                            <i class="bi bi-arrow-repeat text-info"></i>
                                            <span>Xóa Bộ Lọc (Hiển Thị Tất Cả)</span>
                                        </button>
                                    </div>
                                    <input type="hidden" name="price" id="hiddenPriceFilterInput" value="${selectedPrice}" />
                                    <input type="hidden" name="sort" id="hiddenSortInput" value="${selectedSort}" />
                                    <input type="hidden" name="maxPrice" id="hiddenMaxPriceInput" value="${currentMaxPrice}" />
                                </div>

                                <!-- Loại Vợt / Lối Đánh -->
                                <div class="mb-4 border-top border-secondary border-opacity-25 pt-3">
                                    <h6 class="filter-section-title-v2 mb-2.5">
                                        <i class="bi bi-lightning-charge-fill me-1 text-warning"></i>Lối Đánh / Phong Cách
                                    </h6>
                                    <div class="d-flex flex-column">
                                        <div class="filter-radio-pill-v2 ${selectedLoaiVot == 'Tấn công' || selectedLoaiVot == 'Thiên công' ? 'is-active' : ''}">
                                            <div class="d-flex align-items-center gap-2">
                                                <input class="form-check-input mt-0" type="radio" name="loaiVot"
                                                       id="loaiVot_tancong" value="Tấn công"
                                                       <c:if test="${selectedLoaiVot == 'Tấn công' || selectedLoaiVot == 'Thiên công'}">checked</c:if>>
                                                <label class="form-check-label mb-0" for="loaiVot_tancong" style="font-size:0.875rem; cursor:pointer;">
                                                    Tấn công (Head Heavy)
                                                </label>
                                            </div>
                                            <span class="badge bg-danger-subtle text-danger rounded-pill" style="font-size: 0.65rem;">SMASH</span>
                                        </div>
                                        <div class="filter-radio-pill-v2 ${selectedLoaiVot == 'Phòng thủ' || selectedLoaiVot == 'Thiên thủ' ? 'is-active' : ''}">
                                            <div class="d-flex align-items-center gap-2">
                                                <input class="form-check-input mt-0" type="radio" name="loaiVot"
                                                       id="loaiVot_phongThu" value="Phòng thủ"
                                                       <c:if test="${selectedLoaiVot == 'Phòng thủ' || selectedLoaiVot == 'Thiên thủ'}">checked</c:if>>
                                                <label class="form-check-label mb-0" for="loaiVot_phongThu" style="font-size:0.875rem; cursor:pointer;">
                                                    Phòng thủ &amp; Phản tạt
                                                </label>
                                            </div>
                                            <span class="badge bg-info-subtle text-info rounded-pill" style="font-size: 0.65rem;">SPEED</span>
                                        </div>
                                        <div class="filter-radio-pill-v2 ${selectedLoaiVot == 'Cân bằng' ? 'is-active' : ''}">
                                            <div class="d-flex align-items-center gap-2">
                                                <input class="form-check-input mt-0" type="radio" name="loaiVot"
                                                       id="loaiVot_canBang" value="Cân bằng"
                                                       <c:if test="${selectedLoaiVot == 'Cân bằng'}">checked</c:if>>
                                                <label class="form-check-label mb-0" for="loaiVot_canBang" style="font-size:0.875rem; cursor:pointer;">
                                                    Công thủ toàn diện
                                                </label>
                                            </div>
                                            <span class="badge bg-primary-subtle text-primary rounded-pill" style="font-size: 0.65rem;">ALL</span>
                                        </div>
                                        <div class="filter-radio-pill-v2 ${selectedLoaiVot == 'Người mới' ? 'is-active' : ''}">
                                            <div class="d-flex align-items-center gap-2">
                                                <input class="form-check-input mt-0" type="radio" name="loaiVot"
                                                       id="loaiVot_nguoiMoi" value="Người mới"
                                                       <c:if test="${selectedLoaiVot == 'Người mới'}">checked</c:if>>
                                                <label class="form-check-label mb-0" for="loaiVot_nguoiMoi" style="font-size:0.875rem; cursor:pointer;">
                                                    Người mới &amp; Phong trào
                                                </label>
                                            </div>
                                            <span class="badge bg-success-subtle text-success rounded-pill" style="font-size: 0.65rem;">EASY</span>
                                        </div>
                                    </div>
                                </div>

                                <button type="submit" class="btn w-100 rounded-pill py-2.5 fw-bold shadow-sm text-white eff-btn-shimmer" style="background: var(--brand-gradient);">
                                    <i class="bi bi-funnel-fill me-1"></i> Áp Dụng Bộ Lọc
                                </button>
                                <a href="${pageContext.request.contextPath}/products"
                                   class="btn btn-outline-secondary border-secondary border-opacity-40 w-100 rounded-pill mt-2 py-2 fw-semibold text-light"
                                   onclick="event.preventDefault(); window.resetPriceFilter();">
                                    <i class="bi bi-x-circle me-1"></i> Xóa Bộ Lọc
                                </a>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            <!-- ===== PRODUCT GRID AREA ===== -->
            <div class="col-lg-9 col-xxl-9">
                <!-- V2 Cyber Showcase Banner -->
                <div class="catalog-hero-pavilion-v2">
                    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 position-relative z-1">
                        <div>
                            <div class="d-flex align-items-center gap-2 mb-2">
                                <span class="badge bg-info text-dark font-tech fw-bold px-2.5 py-1 rounded-pill" style="font-size: 0.7rem;">CYBER PRO 2026</span>
                                <span class="text-white-50 small">|</span>
                                <span class="text-white-50 small fw-semibold">Phân Phối Ủy Quyền Toàn Cầu</span>
                            </div>
                            <h4 class="fw-extrabold text-white mb-1" style="letter-spacing: -0.5px;">HỆ THỐNG VỢT THI ĐẤU QUỐC TẾ</h4>
                            <p class="text-white-50 mb-0 small" style="max-width: 580px;">
                                Trang bị máy đan điện tử Victor C-7032Pro 6 điểm kẹp, khắc Laser Serial Cone Cap tự động kích hoạt bảo hành điện tử FRS 12 tháng.
                            </p>
                        </div>
                        <div class="d-flex flex-wrap gap-2">
                            <div class="hero-feature-pill-v2">
                                <i class="bi bi-shield-check text-warning"></i>
                                <span>Bảo Hành Laser 12T</span>
                            </div>
                            <div class="hero-feature-pill-v2">
                                <i class="bi bi-lightning-charge-fill text-warning"></i>
                                <span>Giao Siêu Tốc 2H</span>
                            </div>
                            <div class="hero-feature-pill-v2">
                                <i class="bi bi-arrow-repeat text-warning"></i>
                                <span>Đổi Trả 7 Ngày</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Catalog Action Bar & Brand Segmented Pills -->
                <div class="vibe-glass-panel-v2 p-3 px-4 shadow-sm mb-4">
                    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-3">
                        <div class="d-flex align-items-center gap-2">
                            <c:if test="${not empty searchQuery}">
                                <h5 class="mb-0 fw-bold text-white" style="font-size:1.05rem;">
                                    Kết quả tìm kiếm cho: "<span class="text-info">${fn:escapeXml(searchQuery)}</span>"
                                </h5>
                            </c:if>
                            <c:if test="${empty searchQuery}">
                                <h5 class="mb-0 fw-bold text-white d-flex align-items-center" style="font-size:1.05rem;">
                                    Tất cả sản phẩm
                                    <span class="badge rounded-pill px-3 py-1 ms-2 font-tech" id="productResultCountBadge" style="background: rgba(6, 182, 212, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.35); font-size:0.75rem; font-weight: 800;">
                                        ${totalProducts} sản phẩm
                                    </span>
                                </h5>
                            </c:if>
                        </div>

                        <!-- Right Control: View Mode Switcher + Sort Dropdown -->
                        <div class="d-flex align-items-center gap-3">
                            <!-- View Switcher -->
                            <div class="view-switcher-group-v2 d-none d-sm-inline-flex" title="Chế độ hiển thị">
                                <button type="button" class="view-btn-v2 is-active" id="btnViewGrid" onclick="window.switchCatalogView('grid')" title="Dạng Lưới (Grid)">
                                    <i class="bi bi-grid-3x3-gap-fill"></i>
                                </button>
                                <button type="button" class="view-btn-v2" id="btnViewList" onclick="window.switchCatalogView('list')" title="Dạng Danh Sách (List)">
                                    <i class="bi bi-list-ul"></i>
                                </button>
                            </div>

                            <div class="d-flex align-items-center gap-2">
                                <label class="fw-semibold text-nowrap text-muted" style="font-size:0.85rem;">
                                    <i class="bi bi-sort-down me-1"></i>Sắp xếp:
                                </label>
                                <select class="form-select form-select-sm border-secondary border-opacity-40 bg-dark text-white rounded-pill px-3 py-2" id="sortSelect"
                                        style="width:auto; font-size:0.85rem; cursor: pointer; font-weight: 600;"
                                        onchange="window.location.href=this.value;">
                                    <option value="?sort=newest&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&loaiVot=${selectedLoaiVot}"
                                            <c:if test="${selectedSort == 'newest' || empty selectedSort}">selected</c:if>>
                                        Mới nhất
                                    </option>
                                    <option value="?sort=banchay&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&loaiVot=${selectedLoaiVot}"
                                            <c:if test="${selectedSort == 'banchay'}">selected</c:if>>
                                        Bán chạy nhất
                                    </option>
                                    <option value="?sort=discount&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&loaiVot=${selectedLoaiVot}"
                                            <c:if test="${selectedSort == 'discount' || selectedSort == 'khuyenmai'}">selected</c:if>>
                                        🔥 Khuyến mãi Hot
                                    </option>
                                    <option value="?sort=price_asc&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&loaiVot=${selectedLoaiVot}"
                                            <c:if test="${selectedSort == 'price_asc'}">selected</c:if>>
                                        Giá tăng dần
                                    </option>
                                    <option value="?sort=price_desc&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&loaiVot=${selectedLoaiVot}"
                                            <c:if test="${selectedSort == 'price_desc'}">selected</c:if>>
                                        Giá giảm dần
                                    </option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Horizontal Brand Quick Filter Pills -->
                    <div class="vibe-segmented-control w-100 overflow-x-auto pb-1">
                        <a href="${pageContext.request.contextPath}/products" class="vibe-segment-btn ${empty selectedBrand && selectedSort != 'discount' ? 'active' : ''}">
                            <i class="bi bi-grid-fill"></i> Tất cả
                        </a>
                        <a href="${pageContext.request.contextPath}/products?brand=Yonex" class="vibe-segment-btn ${selectedBrand == 'Yonex' ? 'active' : ''}">
                            Yonex
                        </a>
                        <a href="${pageContext.request.contextPath}/products?brand=Victor" class="vibe-segment-btn ${selectedBrand == 'Victor' ? 'active' : ''}">
                            Victor
                        </a>
                        <a href="${pageContext.request.contextPath}/products?brand=Li-Ning" class="vibe-segment-btn ${selectedBrand == 'Li-Ning' ? 'active' : ''}">
                            Li-Ning
                        </a>
                        <a href="${pageContext.request.contextPath}/products?brand=Mizuno" class="vibe-segment-btn ${selectedBrand == 'Mizuno' ? 'active' : ''}">
                            Mizuno
                        </a>
                        <a href="${pageContext.request.contextPath}/products?brand=Apacs" class="vibe-segment-btn ${selectedBrand == 'Apacs' ? 'active' : ''}">
                            Apacs
                        </a>
                        <a href="${pageContext.request.contextPath}/products?sort=discount" class="vibe-segment-btn ${selectedSort == 'discount' || selectedSort == 'khuyenmai' ? 'active' : ''}">
                            🔥 Sale Hot
                        </a>
                    </div>
                </div>

                <!-- ===== PRODUCTS GRID WRAPPER ===== -->
                <div id="productsGridWrapper" class="products-grid-wrapper position-relative">
                    <div class="row g-3 g-xl-4 mb-5" id="productsGridRow">
                    <c:choose>
                        <c:when test="${empty products}">
                            <div class="col-12 text-center py-5 bg-dark rounded-4 shadow-sm border border-secondary border-opacity-30">
                                <div class="mb-3 text-muted">
                                    <i class="bi bi-search text-info" style="font-size: 3.5rem; opacity: 0.45;"></i>
                                </div>
                                <h4 class="fw-bold text-white">Không tìm thấy sản phẩm phù hợp!</h4>
                                <p class="text-muted mb-4">Vui lòng điều chỉnh lại bộ lọc mức giá, thương hiệu hoặc xóa các tiêu chí lọc hiện tại.</p>
                                <a href="${pageContext.request.contextPath}/products" class="btn text-white rounded-pill px-4 py-2 fw-bold shadow-sm" style="background: var(--brand-gradient);">
                                    <i class="bi bi-arrow-repeat me-1"></i> Xóa Bộ Lọc (Hiển Thị Tất Cả)
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="p" items="${products}">
                                <div class="col-6 col-sm-6 col-md-4 col-lg-3 col-product-4 col-product-5 product-item-col" data-product-id="${p.maSanPham}" data-price="${p.gia}">
                                    <div class="product-card-custom-v2 vip-product-card eff-card-3d-tilt vibe-glass-card h-100 position-relative shadow-sm eff-card-ribbon-badge">
                                        <c:if test="${p.maSanPham % 3 == 0}">
                                            <div class="eff-corner-ribbon">HOT 2026</div>
                                        </c:if>
                                        
                                        <!-- Top Badges Overlay -->
                                        <div class="position-absolute top-0 start-0 m-2.5 z-2 d-flex flex-column gap-1">
                                            <c:choose>
                                                <c:when test="${p.soLuongTon == 0}">
                                                    <span class="badge bg-danger rounded-pill fw-bold px-2 py-0.5 shadow-sm" style="font-size: 0.65rem;">Hết hàng</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-dark text-warning border border-warning border-opacity-40 rounded-pill fw-bold px-2 py-0.5 shadow-sm d-inline-flex align-items-center gap-1" style="font-size: 0.62rem;">
                                                        <span class="vibe-pulse-ring"></span> VIP 2026
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <!-- Floating Actions (Wishlist & Quick View) -->
                                        <div class="position-absolute top-0 end-0 m-2.5 z-2 d-flex flex-column gap-1.5">
                                            <button type="button" class="btn-card-action-floating-v2 shadow-sm"
                                                    data-product-id="${p.maSanPham}"
                                                    onclick="event.preventDefault(); event.stopPropagation(); window.toggleWishlistHeart(this, this.dataset.productId);"
                                                    title="Lưu vào danh sách yêu thích">
                                                <i class="bi bi-heart"></i>
                                            </button>
                                        </div>

                                        <!-- Studio Image Wrapper -->
                                        <c:set var="cardImgUrl" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                        <c:if test="${not empty p.anhChinh}">
                                            <c:choose>
                                                <c:when test="${fn:startsWith(p.anhChinh, 'http')}">
                                                    <c:set var="cardImgUrl" value="${p.anhChinh}" />
                                                </c:when>
                                                <c:when test="${fn:startsWith(p.anhChinh, '/')}">
                                                    <c:set var="cardImgUrl" value="${pageContext.request.contextPath}${fn:replace(p.anhChinh, ' ', '%20')}" />
                                                </c:when>
                                                <c:otherwise>
                                                    <c:set var="cardImgUrl" value="${pageContext.request.contextPath}/${fn:replace(p.anhChinh, ' ', '%20')}" />
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>

                                        <div class="product-img-wrapper-v2">
                                            <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}" class="d-flex align-items-center justify-content-center w-100 h-100 text-center text-decoration-none">
                                                <img src="${cardImgUrl}"
                                                     class="product-img-mk img-fluid" alt="${fn:escapeXml(p.tenSanPham)}"
                                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg'">
                                            </a>
                                            <c:set var="plBrandName" value="${not empty p.thuongHieu ? p.thuongHieu : 'YONEX'}" />
                                            <!-- Fullscreen Zoom Action -->
                                            <button type="button" class="btn-card-fullscreen shadow-sm"
                                                    data-img="${cardImgUrl}"
                                                    data-title="${fn:escapeXml(p.tenSanPham)}"
                                                    data-brand="${fn:escapeXml(plBrandName)}"
                                                    data-url="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}"
                                                    onclick="event.preventDefault(); event.stopPropagation(); openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                                    title="Xem ảnh toàn màn hình">
                                                <i class="bi bi-arrows-fullscreen"></i>
                                            </button>
                                        </div>

                                        <!-- Card Info Area -->
                                        <div class="card-body p-3 d-flex flex-column">
                                            <!-- Brand & Tech Specs -->
                                            <div class="d-flex align-items-center gap-1.5 mb-2 flex-wrap">
                                                <c:set var="brandClass" value="brand-badge-yonex" />
                                                <c:if test="${fn:toLowerCase(p.thuongHieu) == 'victor'}"><c:set var="brandClass" value="brand-badge-victor" /></c:if>
                                                <c:if test="${fn:toLowerCase(p.thuongHieu) == 'li-ning' || fn:toLowerCase(p.thuongHieu) == 'lining'}"><c:set var="brandClass" value="brand-badge-lining" /></c:if>
                                                <c:if test="${fn:toLowerCase(p.thuongHieu) == 'mizuno'}"><c:set var="brandClass" value="brand-badge-mizuno" /></c:if>
                                                <c:if test="${fn:toLowerCase(p.thuongHieu) == 'apacs'}"><c:set var="brandClass" value="brand-badge-apacs" /></c:if>
                                                
                                                <span class="brand-pill-badge ${brandClass}">
                                                    ${not empty p.thuongHieu ? fn:escapeXml(p.thuongHieu) : 'YONEX'}
                                                </span>
                                                <c:if test="${not empty p.trongLuong}">
                                                    <span class="spec-badge-micro-v2">${fn:escapeXml(p.trongLuong)}</span>
                                                </c:if>
                                                <c:if test="${not empty p.loaiVot}">
                                                    <span class="spec-badge-micro-v2">${fn:escapeXml(p.loaiVot)}</span>
                                                </c:if>
                                            </div>

                                            <!-- Product Title (Clamped 2 Lines) -->
                                            <h6 class="card-title mb-1.5">
                                                <a href="${pageContext.request.contextPath}/product/detail?id=${p.maSanPham}"
                                                   class="text-decoration-none product-title-v2"
                                                   title="${fn:escapeXml(p.tenSanPham)}">
                                                    ${fn:escapeXml(p.tenSanPham)}
                                                </a>
                                            </h6>

                                            <!-- Rating Stars & Verified Purchases -->
                                            <div class="d-flex align-items-center gap-1 mb-2">
                                                <div class="text-warning d-inline-flex" style="font-size:0.72rem;">
                                                    <i class="bi bi-star-fill"></i>
                                                    <i class="bi bi-star-fill"></i>
                                                    <i class="bi bi-star-fill"></i>
                                                    <i class="bi bi-star-fill"></i>
                                                    <i class="bi bi-star-half"></i>
                                                </div>
                                                <span class="text-muted small ms-1" style="font-size: 0.7rem;">(${p.maSanPham * 4 + 11})</span>
                                                <span class="badge border border-secondary border-opacity-40 text-muted ms-auto" style="font-size: 0.65rem;">Bảo hành FRS</span>
                                            </div>

                                            <!-- Price & Action Button -->
                                            <div class="mt-auto d-flex justify-content-between align-items-center pt-2 border-top border-secondary border-opacity-25 gap-2 w-100">
                                                <div class="price-wrap-nowrap me-auto">
                                                    <span class="product-price-value-v2 text-nowrap whitespace-nowrap">
                                                        <c:out value="${p.giaFormatted}"/>
                                                    </span>
                                                </div>
                                                <c:if test="${p.soLuongTon > 0}">
                                                    <form action="${pageContext.request.contextPath}/cart" method="POST" class="m-0 p-0 flex-shrink-0 ms-auto">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="add">
                                                        <input type="hidden" name="productId" value="${p.maSanPham}">
                                                        <input type="hidden" name="quantity" value="1">
                                                        <button type="submit" class="btn-card-add-cart-v2 eff-btn-shimmer" title="Thêm vào giỏ hàng">
                                                            <i class="bi bi-cart-plus-fill"></i>
                                                        </button>
                                                    </form>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Phân trang" class="mt-4 mb-2">
                            <ul class="pagination justify-content-center">
                                <li class="page-item <c:if test="${currentPage == 1}">disabled</c:if>">
                                    <a class="page-link px-3 py-2 border-secondary border-opacity-40 bg-dark text-white shadow-sm" href="?page=${currentPage - 1}&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&sort=${selectedSort}&loaiVot=${selectedLoaiVot}<c:if test="${not empty searchQuery}">&q=${fn:escapeXml(searchQuery)}</c:if>">
                                        <i class="bi bi-chevron-left"></i>
                                    </a>
                                </li>
                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <li class="page-item <c:if test="${currentPage == i}">active</c:if>">
                                        <a class="page-link d-flex align-items-center justify-content-center shadow-sm" style="width: 42px; height: 42px;" href="?page=${i}&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&sort=${selectedSort}&loaiVot=${selectedLoaiVot}<c:if test="${not empty searchQuery}">&q=${fn:escapeXml(searchQuery)}</c:if>">${i}</a>
                                    </li>
                                </c:forEach>
                                <li class="page-item <c:if test="${currentPage == totalPages}">disabled</c:if>">
                                    <a class="page-link px-3 py-2 border-secondary border-opacity-40 bg-dark text-white shadow-sm" href="?page=${currentPage + 1}&category=${selectedCategory}&brand=${selectedBrand}&price=${selectedPrice}&sort=${selectedSort}&loaiVot=${selectedLoaiVot}<c:if test="${not empty searchQuery}">&q=${fn:escapeXml(searchQuery)}</c:if>">
                                        <i class="bi bi-chevron-right"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </c:if>
                </div> <!-- End productsGridWrapper -->
            </div>
        </div>
    </div>

    <!-- NameThatUI Floating Quick Dock Bar -->
    <div class="vibe-floating-dock shadow-lg d-none" role="navigation" aria-label="Quick Action Dock">
        <a href="${pageContext.request.contextPath}/home" class="vibe-dock-item" title="Trang chủ">
            <i class="bi bi-house-door-fill"></i>
            <span class="vibe-dock-tooltip">Trang chủ</span>
        </a>
        <a href="${pageContext.request.contextPath}/order-history" class="vibe-dock-item" title="Đơn hàng">
            <i class="bi bi-truck"></i>
            <span class="vibe-dock-tooltip">Đơn hàng</span>
        </a>
        <a href="${pageContext.request.contextPath}/warranty/claim" class="vibe-dock-item" title="Bảo hành FRS">
            <i class="bi bi-shield-check"></i>
            <span class="vibe-dock-tooltip">Bảo hành</span>
        </a>
        <a href="${pageContext.request.contextPath}/cart" class="vibe-dock-item" title="Giỏ hàng">
            <i class="bi bi-cart3"></i>
            <span class="vibe-dock-tooltip">Giỏ hàng</span>
        </a>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <script>
        // SPA-LIKE LIVE AJAX FILTER ENGINE & CATALOG VIEW CONTROLLER (CYBER V2)
        (function() {
            const form = document.getElementById('filterForm');
            const slider = document.getElementById('cyberPriceRangeSlider');
            const display = document.getElementById('cyberPriceMaxDisplay');
            const hiddenInput = document.getElementById('hiddenPriceFilterInput');
            const hiddenMaxInput = document.getElementById('hiddenMaxPriceInput');
            const hiddenSort = document.getElementById('hiddenSortInput');

            function formatVND(val) {
                return new Intl.NumberFormat('vi-VN').format(val) + ' đồng';
            }

            function updateSliderTrack(val) {
                if (!slider) return;
                const min = parseInt(slider.min, 10) || 200000;
                const max = parseInt(slider.max, 10) || 6000000;
                const range = (max - min) > 0 ? (max - min) : 1;
                const pct = Math.max(0, Math.min(100, ((val - min) / range) * 100));
                slider.style.background = 'linear-gradient(to right, #06b6d4 0%, #10b981 ' + pct + '%, #1e293b ' + pct + '%, #1e293b 100%)';
            }

            function filterCardsRealtime(maxPrice) {
                const productCols = document.querySelectorAll('.product-item-col');
                let matchCount = 0;
                const minPrice = slider ? (parseInt(slider.min, 10) || 0) : 0;
                productCols.forEach(col => {
                    const price = parseFloat(col.getAttribute('data-price') || '0');
                    if (price >= minPrice && price <= maxPrice) {
                        col.style.display = '';
                        matchCount++;
                    } else {
                        col.style.display = 'none';
                    }
                });
                const countBadge = document.querySelector('#productResultCountBadge');
                if (countBadge) {
                    countBadge.textContent = matchCount + ' sản phẩm';
                }
            }

            window.switchCatalogView = function(viewMode) {
                const wrapper = document.getElementById('productsGridWrapper');
                const btnGrid = document.getElementById('btnViewGrid');
                const btnList = document.getElementById('btnViewList');
                if (!wrapper) return;

                if (viewMode === 'list') {
                    wrapper.classList.add('is-list-view');
                    if (btnList) btnList.classList.add('is-active');
                    if (btnGrid) btnGrid.classList.remove('is-active');
                    localStorage.setItem('badminton_catalog_view_v2', 'list');
                } else {
                    wrapper.classList.remove('is-list-view');
                    if (btnGrid) btnGrid.classList.add('is-active');
                    if (btnList) btnList.classList.remove('is-active');
                    localStorage.setItem('badminton_catalog_view_v2', 'grid');
                }
            };

            const savedView = localStorage.getItem('badminton_catalog_view_v2');
            if (savedView === 'list') {
                window.switchCatalogView('list');
            }

            function executeFilterAjax(targetUrl, pushHistory = true) {
                const gridWrapper = document.getElementById('productsGridWrapper');
                if (gridWrapper) {
                    gridWrapper.style.transition = 'opacity 0.22s ease, transform 0.22s ease';
                    gridWrapper.style.opacity = '0.35';
                    gridWrapper.style.pointerEvents = 'none';
                    gridWrapper.style.transform = 'scale(0.995)';
                }

                if (pushHistory && targetUrl !== window.location.href) {
                    window.history.pushState(null, '', targetUrl);
                }

                fetch(targetUrl, {
                    headers: { 'X-Requested-With': 'XMLHttpRequest' }
                })
                .then(res => {
                    if (!res.ok) throw new Error('Network error');
                    return res.text();
                })
                .then(html => {
                    const parser = new DOMParser();
                    const doc = parser.parseFromString(html, 'text/html');

                    const newWrapper = doc.getElementById('productsGridWrapper');
                    if (gridWrapper && newWrapper) {
                        gridWrapper.innerHTML = newWrapper.innerHTML;
                    }

                    const oldCountBadge = document.querySelector('#productResultCountBadge');
                    const newCountBadge = doc.querySelector('#productResultCountBadge');
                    if (oldCountBadge && newCountBadge) {
                        oldCountBadge.innerHTML = newCountBadge.innerHTML;
                    }

                    const oldSegments = document.querySelector('.vibe-segmented-control');
                    const newSegments = doc.querySelector('.vibe-segmented-control');
                    if (oldSegments && newSegments) {
                        oldSegments.innerHTML = newSegments.innerHTML;
                        bindSegmentPillsAjax();
                    }

                    const currentView = localStorage.getItem('badminton_catalog_view_v2');
                    if (currentView === 'list') {
                        window.switchCatalogView('list');
                    }

                    bindPaginationAjax();

                    if (gridWrapper) {
                        gridWrapper.style.opacity = '1';
                        gridWrapper.style.pointerEvents = 'auto';
                        gridWrapper.style.transform = 'scale(1)';
                    }
                })
                .catch(err => {
                    console.error('Lỗi lọc sản phẩm AJAX:', err);
                    if (gridWrapper) {
                        gridWrapper.style.opacity = '1';
                        gridWrapper.style.pointerEvents = 'auto';
                        gridWrapper.style.transform = 'scale(1)';
                    }
                });
            }

            function triggerSidebarFilter() {
                if (!form) return;
                const formData = new FormData(form);
                const params = new URLSearchParams();
                for (const [k, v] of formData.entries()) {
                    if (v && v.trim() !== '') {
                        params.append(k, v.trim());
                    }
                }
                const targetUrl = form.action + (params.toString() ? ('?' + params.toString()) : '');
                executeFilterAjax(targetUrl);
            }

            function bindPaginationAjax() {
                const paginationNav = document.querySelector('#productsGridWrapper nav[aria-label="Phân trang"], nav[aria-label="Phân trang"]');
                if (!paginationNav) return;
                paginationNav.querySelectorAll('a.page-link').forEach(link => {
                    link.addEventListener('click', function(e) {
                        e.preventDefault();
                        const href = this.getAttribute('href');
                        if (href && !this.parentElement.classList.contains('disabled')) {
                            const fullUrl = href.startsWith('?') ? (window.location.pathname + href) : href;
                            executeFilterAjax(fullUrl);
                            const gridTop = document.getElementById('productsGridWrapper');
                            if (gridTop) {
                                gridTop.scrollIntoView({ behavior: 'smooth', block: 'start' });
                            }
                        }
                    });
                });
            }

            function bindSegmentPillsAjax() {
                document.querySelectorAll('.vibe-segmented-control a.vibe-segment-btn').forEach(btn => {
                    btn.addEventListener('click', function(e) {
                        e.preventDefault();
                        const href = this.getAttribute('href');
                        if (href) {
                            const urlObj = new URL(href, window.location.origin);
                            const brandParam = urlObj.searchParams.get('brand');
                            document.querySelectorAll('#filterForm input[name="brand"]').forEach(r => {
                                r.checked = (brandParam && r.value.toLowerCase() === brandParam.toLowerCase());
                            });
                            executeFilterAjax(href);
                        }
                    });
                });
            }

            if (form) {
                form.addEventListener('submit', function(e) {
                    e.preventDefault();
                    triggerSidebarFilter();
                });

                document.querySelectorAll('#filterForm input[type="radio"]').forEach(radio => {
                    radio.addEventListener('change', () => {
                        document.querySelectorAll('.filter-radio-pill-v2').forEach(pill => {
                            const pillRadio = pill.querySelector('input[type="radio"]');
                            if (pillRadio && pillRadio.checked) {
                                pill.classList.add('is-active');
                            } else {
                                pill.classList.remove('is-active');
                            }
                        });
                        triggerSidebarFilter();
                    });
                });
            }

            if (slider && display) {
                const dynamicMin = parseInt(slider.getAttribute('data-min'), 10);
                const dynamicMax = parseInt(slider.getAttribute('data-max'), 10);
                if (!isNaN(dynamicMax) && dynamicMax > 0) slider.max = dynamicMax;
                if (!isNaN(dynamicMin) && dynamicMin >= 0) slider.min = dynamicMin;

                const urlParams = new URLSearchParams(window.location.search);
                const hasPriceParam = urlParams.has('price') || urlParams.has('maxPrice');
                let currentVal = parseInt(slider.getAttribute('value'), 10);
                if (!hasPriceParam || isNaN(currentVal) || currentVal <= parseInt(slider.min, 10)) {
                    currentVal = parseInt(slider.max, 10);
                    slider.value = currentVal;
                }
                display.textContent = formatVND(currentVal);
                updateSliderTrack(currentVal);

                slider.addEventListener('input', function() {
                    const val = parseInt(this.value, 10);
                    display.textContent = formatVND(val);
                    const minVal = parseInt(this.min, 10) || 0;
                    if (hiddenInput) hiddenInput.value = minVal + '-' + val;
                    if (hiddenMaxInput) hiddenMaxInput.value = val;
                    updateSliderTrack(val);
                    filterCardsRealtime(val);
                });

                slider.addEventListener('change', function() {
                    const val = parseInt(this.value, 10);
                    const minVal = parseInt(this.min, 10) || 0;
                    if (hiddenInput) hiddenInput.value = minVal + '-' + val;
                    if (hiddenMaxInput) hiddenMaxInput.value = val;
                    triggerSidebarFilter();
                });
            }

            window.setPresetPrice = function(targetPrice) {
                if (!slider) return;
                const val = Math.round(Number(targetPrice));
                slider.value = val;
                if (display) display.textContent = formatVND(val);
                const minVal = parseInt(slider.min, 10) || 0;
                if (hiddenInput) hiddenInput.value = minVal + '-' + val;
                if (hiddenMaxInput) hiddenMaxInput.value = val;
                updateSliderTrack(val);
                filterCardsRealtime(val);
                triggerSidebarFilter();
            };

            window.resetPriceFilter = function() {
                if (slider) {
                    slider.value = slider.max;
                    updateSliderTrack(slider.max);
                }
                if (display) display.textContent = formatVND(slider ? slider.max : 6000000);
                if (hiddenInput) hiddenInput.value = '';
                if (hiddenMaxInput) hiddenMaxInput.value = '';
                if (hiddenSort) hiddenSort.value = '';
                document.querySelectorAll('#filterForm input[type="radio"]').forEach(r => r.checked = false);
                document.querySelectorAll('.filter-radio-pill-v2').forEach(pill => pill.classList.remove('is-active'));
                executeFilterAjax('${pageContext.request.contextPath}/products');
            };

            const sortSelect = document.getElementById('sortSelect');
            if (sortSelect) {
                sortSelect.addEventListener('change', function(e) {
                    e.preventDefault();
                    if (hiddenSort) hiddenSort.value = this.value;
                    triggerSidebarFilter();
                });
            }

            window.toggleWishlistHeart = function(btn, productId) {
                btn.classList.toggle('active');
                const icon = btn.querySelector('i');
                if (btn.classList.contains('active')) {
                    icon.className = 'bi bi-heart-fill text-danger';
                    if (window.showToast) window.showToast("Đã lưu vào danh sách yêu thích!", "success");
                } else {
                    icon.className = 'bi bi-heart';
                    if (window.showToast) window.showToast("Đã bỏ khỏi danh sách yêu thích", "info");
                }
                try {
                    fetch('${pageContext.request.contextPath}/wishlist', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'action=toggle&productId=' + encodeURIComponent(productId)
                    }).catch(() => {});
                } catch (e) {}
            };

            bindPaginationAjax();
            bindSegmentPillsAjax();

            window.addEventListener('popstate', () => {
                executeFilterAjax(window.location.href, false);
            });
        })();
    </script>
</body>
</html>
