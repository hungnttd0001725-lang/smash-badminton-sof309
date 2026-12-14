<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-version="v2">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="${fn:escapeXml(product.moTa)}">
    <title>${fn:escapeXml(product.tenSanPham)} - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Roboto:wght@300;400;500;700;900&display=swap&subset=vietnamese,latin-ext" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20261013_crystal_clear">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/modern-experience.css?v=20261013">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 100%);
            --accent-gradient: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
            --primary-color: #059669;
            --bg-body: #0b1328;
            --surface-color: #111827;
            --border-color: rgba(255, 255, 255, 0.12);
            --text-main: #f8fafc;
            --text-muted: #cbd5e1;
            --radius-xl: 28px;
            --radius-lg: 20px;
            --radius-md: 14px;
            --radius-sm: 10px;
            --shadow-subtle: 0 10px 30px -5px rgba(15, 23, 42, 0.04);
            --shadow-hover: 0 20px 40px -12px rgba(5, 150, 105, 0.18);
            --shadow-card: 0 4px 20px rgba(0, 0, 0, 0.03);
        }

        body { 
            background-color: var(--bg-body); 
            color: var(--text-main); 
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            letter-spacing: -0.01em;
            -webkit-font-smoothing: antialiased;
        }

        .card { 
            border: none;
            border-radius: var(--radius-lg);
            background: var(--surface-color);
            box-shadow: var(--shadow-subtle);
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
        }
        
        .premium-card { 
            background: var(--surface-color); 
            border-radius: var(--radius-lg); 
            box-shadow: var(--shadow-subtle);
            border: 1px solid rgba(226, 232, 240, 0.8);
        }

        /* Product Gallery & Fullscreen Image Viewer */
        .product-image-main {
            border-radius: 24px;
            overflow: hidden;
            background: radial-gradient(circle at center, #ffffff 40%, #f8fafc 85%, #f1f5f9 100%) !important;
            border: 1px solid rgba(226, 232, 240, 0.9);
            position: relative;
            box-shadow: 0 14px 35px -5px rgba(15, 23, 42, 0.08);
            cursor: pointer;
            min-height: 480px;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            text-align: center !important;
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .product-image-main img {
            max-width: 90% !important;
            max-height: 440px !important;
            width: auto !important;
            height: auto !important;
            object-fit: contain !important;
            object-position: center center !important;
            transition: transform 0.45s cubic-bezier(0.16, 1, 0.3, 1), filter 0.35s ease;
            filter: drop-shadow(0 14px 25px rgba(15, 23, 42, 0.12));
            padding: 1.5rem;
            margin: 0 auto !important;
            display: block !important;
        }
        .product-image-main:hover img {
            transform: scale(1.06) rotate(-0.5deg);
            filter: drop-shadow(0 22px 35px rgba(5, 150, 105, 0.25));
        }
        .btn-fullscreen-trigger {
            position: absolute;
            bottom: 16px;
            right: 16px;
            z-index: 5;
            background: rgba(15, 23, 42, 0.85);
            color: #ffffff;
            border: 1px solid rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(8px);
            border-radius: 9999px;
            padding: 8px 16px;
            font-size: 0.8rem;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.25);
            transition: all 0.25s ease;
            cursor: pointer;
        }
        .btn-fullscreen-trigger:hover {
            background: #059669;
            color: #ffffff;
            border-color: #10b981;
            transform: scale(1.05);
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.4);
        }

        /* Fullscreen Lightbox Modal */
        .product-lightbox-modal {
            position: fixed !important;
            inset: 0 !important;
            z-index: 999999 !important;
            background: rgba(8, 12, 22, 0.98) !important;
            backdrop-filter: blur(18px) !important;
            display: none;
            align-items: center !important;
            justify-content: center !important;
            flex-direction: column !important;
            padding: 1.5rem !important;
        }
        .product-lightbox-modal:fullscreen,
        .product-lightbox-modal:-webkit-full-screen {
            width: 100vw !important;
            height: 100vh !important;
            display: flex !important;
            flex-direction: column !important;
            align-items: center !important;
            justify-content: center !important;
            background: rgba(8, 12, 22, 0.98) !important;
            backdrop-filter: blur(20px) !important;
        }
        .product-lightbox-modal.active {
            display: flex !important;
            animation: fadeInLightbox 0.25s cubic-bezier(0.16, 1, 0.3, 1) forwards !important;
        }
        @keyframes fadeInLightbox {
            from { opacity: 0; transform: scale(0.96); }
            to { opacity: 1; transform: scale(1); }
        }
        .lightbox-close-btn {
            position: absolute;
            top: 24px;
            right: 28px;
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: #ffffff;
            width: 48px;
            height: 48px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            cursor: pointer;
            transition: all 0.2s;
            z-index: 10;
        }
        .lightbox-close-btn:hover {
            background: #ef4444;
            transform: rotate(90deg);
        }
        .lightbox-content-box {
            position: relative;
            max-width: 95vw;
            max-height: 85vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }
        .lightbox-content-box img {
            max-width: 90vw;
            max-height: 80vh;
            width: auto;
            height: auto;
            object-fit: contain;
            margin: auto;
            background: #ffffff;
            padding: 16px;
            border-radius: 20px;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.6);
            transition: transform 0.3s ease;
        }

        /* Specs Grid Styling */
        .specs-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
        }
        .spec-item {
            background: #060911;
            border: 1px solid var(--border-color);
            border-radius: var(--radius-sm);
            padding: 12px;
            text-align: center;
            transition: all 0.2s ease;
        }
        .spec-item:hover {
            border-color: var(--primary-color);
            background: #ecfdf5;
        }
        .spec-label {
            font-size: 0.75rem;
            color: var(--text-muted);
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 4px;
        }
        .spec-value {
            font-size: 0.9rem;
            color: var(--text-main);
            font-weight: 700;
        }

        /* Quantity Buttons & Inputs */
        .qty-wrapper {
            background: #0b1329;
            border-radius: var(--radius-sm);
            padding: 6px;
            border: 1px solid var(--border-color);
            display: inline-flex;
            align-items: center;
        }
        .qty-btn {
            width: 36px; height: 36px;
            border: none;
            background: rgba(15, 23, 42, 0.95);
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 700;
            color: var(--text-main);
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex; align-items: center; justify-content: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.04);
        }
        .qty-btn:hover { background: var(--primary-color); color: white; }
        .qty-input { 
            width: 45px; 
            text-align: center; 
            border: none; 
            background: transparent;
            font-weight: 700; 
            font-size: 1rem;
            color: var(--text-main);
        }
        .qty-input:focus { outline: none; }

        /* Custom Primary Button */
        .btn-primary-custom {
            background: var(--primary-gradient);
            border: none;
            color: white;
            font-weight: 700;
            border-radius: var(--radius-md);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            box-shadow: 0 4px 20px rgba(5, 150, 105, 0.3);
        }
        .btn-primary-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(5, 150, 105, 0.45);
            color: white;
        }

        @keyframes cardInteriorMeshMove {
            0%   { background-position: 0% 50%; }
            50%  { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        .product-card {
            border-radius: 22px;
            border: 1.5px solid rgba(255, 255, 255, 0.12) !important;
            transition: all 0.38s cubic-bezier(0.16, 1, 0.3, 1);
            background: #0f172a !important;
            box-shadow: 0 4px 20px -2px rgba(0, 0, 0, 0.5), 0 0 16px rgba(16, 185, 129, 0.06);
            overflow: hidden;
        }
        .product-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 20px 40px -10px rgba(0, 0, 0, 0.7), 0 0 0 2px #10b981, 0 8px 30px rgba(16, 185, 129, 0.35) !important;
            border-color: #10b981 !important;
            /* Nền gradient tối chuyển động mượt mà khi rê chuột - Tuyệt đối không có màu trắng */
            background: linear-gradient(
                135deg,
                #131c31 0%,
                #1a2744 45%,
                #111827 100%
            ) !important;
            background-size: 250% 250% !important;
            animation: cardInteriorMeshMove 3.5s ease infinite !important;
        }
        .product-card:hover .product-title,
        .product-card:hover .card-title a {
            color: #34d399 !important;
            text-shadow: 0 0 10px rgba(52, 211, 153, 0.4) !important;
        }
        .product-card:hover .product-price-value,
        .product-card:hover .product-price-mk {
            color: #38bdf8 !important;
            -webkit-text-fill-color: #38bdf8 !important;
            text-shadow: 0 0 10px rgba(56, 189, 248, 0.4) !important;
        }

        .review-item { border-bottom: 1px solid var(--border-color) !important; }
        .review-item:last-child { border-bottom: none !important; }
        
        .rounded-xl { border-radius: var(--radius-md) !important; }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(12px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-in {
            animation: fadeIn 0.5s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }

        /* Badge custom */
        .badge-brand {
            background: #0f172a;
            color: #fff;
            letter-spacing: 1px;
            font-size: 0.7rem;
            padding: 6px 12px;
            border-radius: 30px;
            font-weight: 700;
            text-transform: uppercase;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px mt-4 mb-5">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb bg-transparent p-0 mb-0">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted fw-medium">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/products" class="text-decoration-none text-muted fw-medium">Sản phẩm</a></li>
                <li class="breadcrumb-item active text-success fw-semibold" aria-current="page">${fn:escapeXml(product.tenSanPham)}</li>
            </ol>
        </nav>

        <!-- ===== PRODUCT DETAIL CARD (NAMETHATUI GLOSSY GLASS PANEL) ===== -->
        <div class="card vibe-glass-panel p-4 p-lg-5 mb-5 animate-fade-in shadow-sm">
            <div class="row g-5 align-items-start">
                <!-- ===== PRODUCT GALLERY ===== -->
                <div class="col-lg-6">
                    <div class="position-sticky" style="top: 100px;">
                        <div class="product-image-main p-3 d-flex align-items-center justify-content-center" id="imageContainer" onclick="openProductFullscreenModal()" title="Nhấp để xem toàn màn hình">
                            <c:if test="${not empty product.thuongHieu}">
                                <div class="position-absolute top-0 start-0 m-4 z-2">
                                    <span class="badge-brand shadow-sm">
                                        <i class="bi bi-award-fill me-1 text-warning"></i> ${fn:escapeXml(product.thuongHieu)}
                                    </span>
                                </div>
                            </c:if>
                            <c:choose>
                                <c:when test="${not empty product.anhChinh && !fn:startsWith(product.anhChinh, 'http')}">
                                    <c:set var="detailMainPath" value="${fn:startsWith(product.anhChinh, '/') ? product.anhChinh : ('/' += product.anhChinh)}" />
                                    <img id="mainProductImg" src="${pageContext.request.contextPath}${fn:replace(detailMainPath, ' ', '%20')}"
                                         class="img-fluid object-fit-contain" alt="${fn:escapeXml(product.tenSanPham)}"
                                         onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                </c:when>
                                <c:when test="${not empty product.anhChinh && fn:startsWith(product.anhChinh, 'http')}">
                                    <img id="mainProductImg" src="${product.anhChinh}"
                                         class="img-fluid object-fit-contain" alt="${fn:escapeXml(product.tenSanPham)}"
                                         onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                </c:when>
                                <c:otherwise>
                                    <img id="mainProductImg" src="${pageContext.request.contextPath}/assets/img/no-product-image.svg"
                                         class="img-fluid object-fit-contain" alt="${fn:escapeXml(product.tenSanPham)}">
                                </c:otherwise>
                            </c:choose>
                            <!-- Nút phóng to toàn màn hình -->
                            <button type="button" class="btn-fullscreen-trigger" onclick="event.stopPropagation(); openProductFullscreenModal();" title="Xem ảnh sản phẩm toàn màn hình">
                                <i class="bi bi-arrows-fullscreen"></i> <span>Xem Toàn Màn Hình</span>
                            </button>
                        </div>
                    </div>
                </div>

                <!-- ===== PRODUCT INFO ===== -->
                <div class="col-lg-6">
                    <div class="ps-lg-3">
                        <h1 class="fw-extrabold mb-3 text-dark" style="font-size: 1.85rem; line-height: 1.35; font-weight: 800;">
                            ${fn:escapeXml(product.tenSanPham)}
                        </h1>

                        <!-- Rating & Stock Status -->
                        <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-4">
                            <div class="d-flex align-items-center gap-2">
                                <div class="text-warning fs-6">
                                    <c:forEach begin="1" end="5" var="i">
                                        <i class="bi bi-star${i <= avgRating + 0.5 ? '-fill' : ''}"></i>
                                    </c:forEach>
                                </div>
                                <span class="fw-bold fs-6 text-dark"><fmt:formatNumber value="${avgRating}" maxFractionDigits="1" minFractionDigits="1"/></span>
                                <span class="text-muted small">(${totalReviews} đánh giá)</span>
                            </div>
                            <div>
                                <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-1 rounded-pill fw-semibold">
                                    <i class="bi bi-check-circle-fill me-1"></i> Kho sẵn: ${product.soLuongTon}
                                </span>
                            </div>
                        </div>

                        <!-- VIP 2026 LUXURY PRICE HERO CARD -->
                        <div class="vip-price-hero-box mb-4 p-3.5 rounded-4 position-relative overflow-hidden">
                            <div class="d-flex align-items-center justify-content-between mb-2">
                                <span class="badge rounded-pill px-2.5 py-1 text-white fw-bold d-inline-flex align-items-center gap-1 shadow-sm" style="background: linear-gradient(135deg, #ef4444, #b91c1c); font-size: 0.72rem; letter-spacing: 0.5px;">
                                    <i class="bi bi-fire"></i> GIÁ ƯU ĐÃI VIP 2026
                                </span>
                                <span class="badge bg-info-subtle text-info border border-info-subtle rounded-pill px-2.5 py-1 fw-bold font-monospace" style="font-size: 0.72rem;">
                                    TIẾT KIỆM 15%
                                </span>
                            </div>
                            <div class="d-flex align-items-baseline gap-3 flex-wrap">
                                <span class="text-danger price-main-num" style="font-size: 2.35rem; font-weight: 900; letter-spacing: -0.5px; font-family: 'Plus Jakarta Sans', sans-serif;">${product.giaFormatted}</span>
                                <span class="text-decoration-line-through text-muted fs-5 font-monospace"><fmt:formatNumber value="${product.gia / 0.85}" type="currency" currencySymbol=" đồng" maxFractionDigits="0"/></span>
                                <span class="badge bg-danger text-white px-2 py-1 rounded-pill fw-bold shadow-sm" style="font-size: 0.75rem;">-15% GIẢM SỐC</span>
                            </div>
                            <div class="vip-price-perks d-flex flex-wrap gap-3 mt-2.5 pt-2 border-top border-secondary border-opacity-25">
                                <span class="small text-muted d-inline-flex align-items-center gap-1" style="font-size: 0.8rem;">
                                    <i class="bi bi-credit-card-2-front text-info"></i> Trả góp 0% chỉ từ <strong class="text-light font-monospace"><fmt:formatNumber value="${product.gia / 6}" pattern="#,###"/> đồng/tháng</strong>
                                </span>
                                <span class="small text-muted d-inline-flex align-items-center gap-1" style="font-size: 0.8rem;">
                                    <i class="bi bi-lightning-charge-fill text-warning"></i> Giao hỏa tốc <strong>2H</strong> nội thành
                                </span>
                            </div>
                        </div>

                        <!-- Specs Grid Box -->
                        <div class="mb-4">
                            <label class="form-label fw-bold text-muted small mb-2 uppercase tracking-wide">THÔNG SỐ KỸ THUẬT</label>
                            <div class="specs-grid">
                                <div class="spec-item">
                                    <div class="spec-label">Độ Cứng</div>
                                    <div class="spec-value">${not empty product.doCung ? product.doCung : 'Tiêu chuẩn'}</div>
                                </div>
                                <div class="spec-item">
                                    <div class="spec-label">Trọng Lượng</div>
                                    <div class="spec-value">${not empty product.trongLuong ? product.trongLuong : '4U - G5'}</div>
                                </div>
                                <div class="spec-item">
                                    <div class="spec-label">Chất Liệu</div>
                                    <div class="spec-value">${not empty product.chatLieu ? product.chatLieu : 'Carbon Nano Pro'}</div>
                                </div>
                            </div>
                        </div>

                        <!-- VIP 2026 RACKET PERFORMANCE METER -->
                        <div class="mb-4 p-3.5 rounded-4" style="background: linear-gradient(145deg, #0f172a 0%, #1e293b 100%); border: 1px solid rgba(16,185,129,0.3); box-shadow: 0 10px 25px rgba(0,0,0,0.15);">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <span class="badge bg-warning text-dark fw-bold rounded-pill px-2.5 py-1" style="font-size: 0.7rem; letter-spacing: 0.5px;">RACKET TECH METRICS</span>
                                <span class="text-white-50 small" style="font-size: 0.72rem;"><i class="bi bi-cpu-fill text-warning me-1"></i>Chuẩn thi đấu FRS 2026</span>
                            </div>
                            
                            <!-- Meter 1: Smash Power -->
                            <div class="mb-2.5">
                                <div class="d-flex justify-content-between text-white small fw-bold mb-1" style="font-size: 0.78rem;">
                                    <span><i class="bi bi-lightning-fill text-danger me-1"></i>Sức Mạnh Tấn Công (Smash Power)</span>
                                    <span class="text-warning">9.6 / 10</span>
                                </div>
                                <div class="progress" style="height: 7px; background: rgba(255,255,255,0.1); border-radius: 10px;">
                                    <div class="progress-bar" role="progressbar" style="width: 96%; background: linear-gradient(90deg, #f59e0b, #ef4444); border-radius: 10px;"></div>
                                </div>
                            </div>

                            <!-- Meter 2: Defense & Speed -->
                            <div class="mb-2.5">
                                <div class="d-flex justify-content-between text-white small fw-bold mb-1" style="font-size: 0.78rem;">
                                    <span><i class="bi bi-speedometer2 text-info me-1"></i>Tốc Độ Phản Tạt (Defense Speed)</span>
                                    <span class="text-info">9.3 / 10</span>
                                </div>
                                <div class="progress" style="height: 7px; background: rgba(255,255,255,0.1); border-radius: 10px;">
                                    <div class="progress-bar" role="progressbar" style="width: 93%; background: linear-gradient(90deg, #38bdf8, #2563eb); border-radius: 10px;"></div>
                                </div>
                            </div>

                            <!-- Meter 3: Control & Precision -->
                            <div>
                                <div class="d-flex justify-content-between text-white small fw-bold mb-1" style="font-size: 0.78rem;">
                                    <span><i class="bi bi-bullseye text-success me-1"></i>Kiểm Soát Điều Cầu (Control Touch)</span>
                                    <span style="color: #34d399;">9.8 / 10</span>
                                </div>
                                <div class="progress" style="height: 7px; background: rgba(255,255,255,0.1); border-radius: 10px;">
                                    <div class="progress-bar" role="progressbar" style="width: 98%; background: linear-gradient(90deg, #34d399, #059669); border-radius: 10px;"></div>
                                </div>
                            </div>
                        </div>

                        <!-- MÔ TẢ CHI TIẾT SẢN PHẨM (3 CÂU LIÊN KẾT DATABASE V2) -->
                        <div class="mb-4 p-3 rounded-4" style="background: rgba(15, 23, 42, 0.7); border: 1.5px solid rgba(16, 185, 129, 0.25); border-left: 4px solid #10b981;">
                            <div class="d-flex align-items-center gap-1.5 mb-1.5">
                                <i class="bi bi-info-circle-fill text-emerald" style="font-size: 0.9rem;"></i>
                                <span class="fw-bold text-white text-uppercase small" style="font-size: 0.78rem; letter-spacing: 0.5px;">Mô Tả &amp; Đặc Tính Thực Chiến (Từ Database):</span>
                            </div>
                            <p class="mb-0 small lh-base" style="font-size: 0.9rem; color: #cbd5e1 !important;">
                                <c:choose>
                                    <c:when test="${not empty product.moTa}">
                                        <c:out value="${product.moTa}"/>
                                    </c:when>
                                    <c:when test="${not empty product.dacTinhThucChien}">
                                        <c:out value="${product.dacTinhThucChien}"/>
                                    </c:when>
                                    <c:otherwise>
                                        Khung vợt được chế tác từ sợi carbon cao cấp tối ưu hóa luồng khí động học và gia tăng độ ổn định tuyệt đối trong từng pha vung vợt. Điểm cân bằng lý tưởng cùng thân vợt trợ lực hỗ trợ lối đánh công thủ toàn diện, bộc phát uy lực đập cầu smash cắm sân và phản tạt tì đè thoát cầu sắc bén. Trục vợt hấp thụ triệt để rung chấn kết hợp khả năng chịu cân lên đến 30 lbs, mang lại cảm giác tiếp xúc cầu êm ái, đầm tay và tiếng nổ cầu giòn tan đầy uy lực.
                                    </c:otherwise>
                                </c:choose>
                            </p>
                        </div>

                        <!-- Tension Recommendation with Interactive Click Selection -->
                        <div class="mb-4">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <label class="form-label fw-bold text-muted small mb-0" style="font-size: 0.75rem; letter-spacing: 0.5px;">MỨC CĂNG KHUYẾN NGHỊ (TENSION):</label>
                                <span id="selectedTensionNote" class="badge bg-info-subtle text-info border border-info-subtle rounded-pill px-2.5 py-0.5 fw-semibold" style="font-size: 0.72rem;">Đang chọn: 28 lbs (Bán chuyên)</span>
                            </div>
                            <div class="d-flex gap-2 flex-wrap tension-pill-group">
                                <button type="button" class="tension-pill-item btn btn-sm rounded-pill font-monospace px-3 py-1.5" data-tension="24" onclick="selectDetailTension(this, '24 lbs (Tập luyện - Trợ lực tay yếu)')" style="font-size: 0.78rem;">24 lbs (Tập luyện)</button>
                                <button type="button" class="tension-pill-item btn btn-sm rounded-pill font-monospace px-3 py-1.5" data-tension="26" onclick="selectDetailTension(this, '26 lbs (Phong trào - Kiểm soát tốt)')" style="font-size: 0.78rem;">26 lbs (Phong trào)</button>
                                <button type="button" class="tension-pill-item btn btn-sm rounded-pill font-monospace px-3 py-1.5 active" data-tension="28" onclick="selectDetailTension(this, '28 lbs (Bán chuyên - Nổ cầu vang)')" style="font-size: 0.78rem;">28 lbs (Bán chuyên)</button>
                                <button type="button" class="tension-pill-item btn btn-sm rounded-pill font-monospace px-3 py-1.5" data-tension="30" onclick="selectDetailTension(this, '30 lbs (Chuyên nghiệp - Tấn công uy lực)')" style="font-size: 0.78rem;">30 lbs (Chuyên nghiệp)</button>
                            </div>
                        </div>

                        <!-- Actions (Only Add to Cart) -->
                        <div class="p-3 bg-dark text-white border border-secondary border-opacity-25 border rounded-xl shadow-sm">
                            <c:choose>
                                <c:when test="${product.soLuongTon > 0}">
                                    <form action="${pageContext.request.contextPath}/cart" method="POST" id="addCartForm" class="d-flex flex-column gap-3 mb-0">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${product.maSanPham}">
                                        
                                        <div class="d-flex align-items-center justify-content-between">
                                            <label class="form-label fw-bold text-muted mb-0" style="font-size:0.75rem; letter-spacing: 0.5px;">CHỌN SỐ LƯỢNG:</label>
                                            <div class="qty-wrapper">
                                                <button class="qty-btn" type="button" onclick="changeQty(-1)"><i class="bi bi-dash"></i></button>
                                                <input type="number" class="qty-input" id="qtyInput" name="quantity" value="1" min="1" max="${product.soLuongTon}">
                                                <button class="qty-btn" type="button" onclick="changeQty(1)"><i class="bi bi-plus"></i></button>
                                            </div>
                                        </div>
                                        
                                        <div class="d-flex gap-2">
                                            <button type="submit" class="btn btn-primary-custom eff-btn-shimmer flex-grow-1 py-3 d-flex align-items-center justify-content-center gap-2">
                                                <i class="bi bi-bag-plus-fill fs-5"></i>
                                                <span class="fs-6 fw-bold">THÊM VÀO GIỎ HÀNG</span>
                                            </button>
                                            <a href="${pageContext.request.contextPath}/stringing/booking" class="btn btn-outline-info text-info border-info d-flex align-items-center justify-content-center gap-1.5 px-3.5 py-3 rounded-pill fw-bold shadow-sm" style="font-size: 0.88rem; white-space: nowrap; " title="Đặt dịch vụ đan cước điện tử chuẩn BWF">
                                                <i class="bi bi-tools text-warning"></i> Đặt Đan Cước
                                            </a>
                                        </div>
                                    </form>
                                    <form action="${pageContext.request.contextPath}/compare" method="POST" class="mt-2">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                        <input type="hidden" name="action" value="add" />
                                        <input type="hidden" name="id" value="${product.maSanPham}" />
                                        <input type="hidden" name="redirect" value="${pageContext.request.contextPath}/product/detail?id=${product.maSanPham}" />
                                        <button type="submit" class="btn btn-outline-secondary w-100 py-2 rounded-pill fw-semibold shadow-sm" style="font-size: 0.85rem;">
                                            <i class="bi bi-arrow-left-right me-1 text-success"></i> So Sánh Thông Số Vợt
                                        </button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <div class="alert alert-danger mb-2 d-flex align-items-center gap-3 border-0 bg-danger-subtle py-3" style="border-radius:12px;">
                                        <i class="bi bi-exclamation-circle-fill fs-3 text-danger"></i>
                                        <div>
                                             <h6 class="fw-bold mb-1 text-danger">Tạm thời hết hàng</h6>
                                             <p class="mb-0 text-dark small">Sản phẩm này đang được nhập thêm. Vui lòng quay lại sau!</p>
                                        </div>
                                    </div>
                                    <form action="${pageContext.request.contextPath}/compare" method="POST">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                        <input type="hidden" name="action" value="add" />
                                        <input type="hidden" name="id" value="${product.maSanPham}" />
                                        <input type="hidden" name="redirect" value="${pageContext.request.contextPath}/product/detail?id=${product.maSanPham}" />
                                        <button type="submit" class="btn btn-outline-secondary w-100 py-2 rounded-pill fw-semibold shadow-sm" style="font-size: 0.85rem;">
                                            <i class="bi bi-arrow-left-right me-1 text-success"></i> So Sánh Thông Số Vợt
                                        </button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        
                        <!-- VIP 2026: 4-CARD LUXURY TRUST & WARRANTY GRID -->
                        <div class="trust-guarantee-grid mt-4 pt-3 border-top border-secondary border-opacity-25">
                            <div class="row g-2.5">
                                <div class="col-6">
                                    <div class="trust-card p-2.5 rounded-3 d-flex align-items-start gap-2 h-100 shadow-xs border border-secondary border-opacity-25">
                                        <div class="trust-icon-box flex-shrink-0 text-success rounded-circle d-flex align-items-center justify-content-center" style="width: 32px; height: 32px; background: rgba(16, 185, 129, 0.15);">
                                            <i class="bi bi-patch-check-fill fs-5"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-0 fw-bold text-white" style="font-size: 0.8rem;">Chính Hãng 100% BWF</h6>
                                            <span class="text-muted small" style="font-size: 0.72rem;">Quét Laser mã vạch bảo mật</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="trust-card p-2.5 rounded-3 d-flex align-items-start gap-2 h-100 shadow-xs border border-secondary border-opacity-25">
                                        <div class="trust-icon-box flex-shrink-0 text-warning rounded-circle d-flex align-items-center justify-content-center" style="width: 32px; height: 32px; background: rgba(245, 158, 11, 0.15);">
                                            <i class="bi bi-lightning-charge-fill fs-5"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-0 fw-bold text-white" style="font-size: 0.8rem;">Giao Hỏa Tốc 2 Giờ</h6>
                                            <span class="text-muted small" style="font-size: 0.72rem;">Kiểm tra thử trước khi nhận</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="trust-card p-2.5 rounded-3 d-flex align-items-start gap-2 h-100 shadow-xs border border-secondary border-opacity-25">
                                        <div class="trust-icon-box flex-shrink-0 text-info rounded-circle d-flex align-items-center justify-content-center" style="width: 32px; height: 32px; background: rgba(56, 189, 248, 0.15);">
                                            <i class="bi bi-arrow-repeat fs-5"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-0 fw-bold text-white" style="font-size: 0.8rem;">Đổi Mới 7 Ngày</h6>
                                            <span class="text-muted small" style="font-size: 0.72rem;">Lỗi 1 đổi 1 nhanh chóng</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="trust-card p-2.5 rounded-3 d-flex align-items-start gap-2 h-100 shadow-xs border border-secondary border-opacity-25">
                                        <div class="trust-icon-box flex-shrink-0 text-danger rounded-circle d-flex align-items-center justify-content-center" style="width: 32px; height: 32px; background: rgba(239, 68, 68, 0.15);">
                                            <i class="bi bi-gift-fill fs-5"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-0 fw-bold text-white" style="font-size: 0.8rem;">Quà Tặng VIP 2026</h6>
                                            <span class="text-muted small" style="font-size: 0.72rem;">Bao nhung + 2 cuốn cán VS</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ===== VIP 2026: RACKET CUSTOMIZER STUDIO ===== -->
        <div class="vip-customizer-studio mb-5">
            <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
                <div>
                    <span class="badge px-3 py-1.5 rounded-pill mb-2 fw-bold" style="background: linear-gradient(135deg, #10b981, #059669); font-size: 0.75rem; letter-spacing: 1px;">
                        <i class="bi bi-gear-wide-connected me-1"></i> VIP CUSTOMIZER STUDIO 2026
                    </span>
                    <h3 class="fw-bold mb-1 text-white font-tech" style="font-size: 1.65rem;">Phòng Thiết Kế Đan Cước &amp; Tùy Biến Vợt</h3>
                    <p class="text-white-50 small mb-0">Tự do tùy biến dây cước, số lbs căng chuẩn thi đấu và in Stencil logo chuyên nghiệp độc quyền cho riêng bạn.</p>
                </div>
                <div class="d-flex align-items-center gap-2">
                    <span class="badge bg-dark bg-opacity-75 border border-white-50 px-3 py-2 rounded-pill font-mono text-emerald">
                        <i class="bi bi-shield-check text-emerald me-1"></i> Máy Căng Điện Tử Victor C-7032PRO
                    </span>
                </div>
            </div>

            <div class="row g-4 align-items-center">
                <!-- Left: Live Interactive Wireframe Racket Preview -->
                <div class="col-lg-5">
                    <div class="racket-preview-stage">
                        <div class="position-absolute top-0 start-0 m-3 badge rounded-pill px-3 py-1.5" style="background: rgba(15, 23, 42, 0.85); border: 1px solid rgba(16, 185, 129, 0.4); font-size: 0.75rem;">
                            <span class="text-emerald fw-bold">â— LIVE 3D WIREFRAME</span>
                        </div>
                        
                        <!-- Dynamic SVG Racket -->
                        <div class="position-relative d-flex justify-content-center align-items-center my-3" style="width: 220px; height: 320px;">
                            <svg viewBox="0 0 200 320" class="wireframe-racket-svg" id="wireframeRacketSvg" style="width: 100%; height: 100%;">
                                <!-- Outer Frame -->
                                <ellipse cx="100" cy="110" rx="72" ry="92" fill="none" stroke="#334155" stroke-width="8" />
                                <ellipse cx="100" cy="110" rx="68" ry="88" fill="#0b1120" stroke="#10b981" stroke-width="2" />
                                
                                <!-- Shaft & Handle -->
                                <rect x="96" y="200" width="8" height="70" fill="#475569" rx="2" />
                                <rect x="93" y="270" width="14" height="45" fill="#f59e0b" rx="3" />
                                
                                <!-- Dynamic String Mesh Lines -->
                                <g id="svgStringsMesh" stroke="#10b981" stroke-width="1.2" opacity="0.85">
                                    <!-- Vertical strings -->
                                    <line x1="60" y1="50" x2="60" y2="170" class="wireframe-mesh-line" />
                                    <line x1="75" y1="35" x2="75" y2="185" class="wireframe-mesh-line" />
                                    <line x1="90" y1="25" x2="90" y2="195" class="wireframe-mesh-line" />
                                    <line x1="100" y1="22" x2="100" y2="198" class="wireframe-mesh-line" />
                                    <line x1="110" y1="25" x2="110" y2="195" class="wireframe-mesh-line" />
                                    <line x1="125" y1="35" x2="125" y2="185" class="wireframe-mesh-line" />
                                    <line x1="140" y1="50" x2="140" y2="170" class="wireframe-mesh-line" />
                                    <!-- Horizontal strings -->
                                    <line x1="45" y1="70" x2="155" y2="70" />
                                    <line x1="38" y1="90" x2="162" y2="90" />
                                    <line x1="35" y1="110" x2="165" y2="110" />
                                    <line x1="38" y1="130" x2="162" y2="130" />
                                    <line x1="45" y1="150" x2="155" y2="150" />
                                </g>

                                <!-- Dynamic Stencil Logo -->
                                <g id="stencilLogoGroup" fill="none" stroke="#ef4444" stroke-width="3" stroke-linecap="round">
                                    <!-- YY / Stencil Symbol -->
                                    <path id="stencilPath" d="M85,95 L100,115 L115,95 M100,115 L100,135" />
                                </g>
                            </svg>
                        </div>

                        <!-- Real-time HUD Status -->
                        <div class="w-100 p-2.5 rounded-3 mt-2 text-center" style="background: rgba(15, 23, 42, 0.7); border: 1px solid rgba(255,255,255,0.08); font-size: 0.8rem;">
                            <span class="text-white-50">Tùy biến:</span> 
                            <strong class="text-emerald" id="hudStringName">Yonex BG65</strong> &bull; 
                            <strong class="text-warning" id="hudTensionVal">26 lbs</strong> &bull; 
                            <span class="text-info" id="hudStencilName">Logo Yonex (YY)</span>
                        </div>
                    </div>
                </div>

                <!-- Right: Customizer Controls -->
                <div class="col-lg-7">
                    <!-- 1. Chọn loại cước -->
                    <div class="mb-3">
                        <label class="form-label fw-bold text-white small mb-2 d-flex justify-content-between">
                            <span>1. CHỌN LOẠI CƯỚC CĂNG (BADMINTON STRINGS):</span>
                            <span class="text-emerald font-mono fw-bold" id="selectedStringPrice">+120.000 đồng (Đã gồm công căng)</span>
                        </label>
                        <div class="row g-2">
                            <div class="col-6 col-md-3">
                                <div class="string-card-mini active" onclick="selectString(this, 'Yonex BG65', 'Bền bỉ &amp; Trợ lực', '+120.000 đồng')">
                                    <div class="fw-bold small text-white">BG65</div>
                                    <div class="text-white-50" style="font-size: 0.7rem;">0.70mm &bull; Bền bỉ</div>
                                    <div class="badge bg-success bg-opacity-25 text-emerald mt-1 font-mono" style="font-size: 0.65rem;">Chuẩn quốc dân</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="string-card-mini" onclick="selectString(this, 'BG80 Power', 'Smash uy lực', '+150.000 đồng')">
                                    <div class="fw-bold small text-white">BG80 Power</div>
                                    <div class="text-white-50" style="font-size: 0.7rem;">0.68mm &bull; Nổ to</div>
                                    <div class="badge bg-danger bg-opacity-25 text-danger mt-1 font-mono" style="font-size: 0.65rem;">Smash King</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="string-card-mini" onclick="selectString(this, 'Aerobite', 'Kiểm soát &amp; Xoáy', '+190.000 đồng')">
                                    <div class="fw-bold small text-white">Aerobite</div>
                                    <div class="text-white-50" style="font-size: 0.7rem;">Hybrid &bull; Cắt cầu</div>
                                    <div class="badge bg-info bg-opacity-25 text-info mt-1 font-mono" style="font-size: 0.65rem;">Kỹ thuật cao</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="string-card-mini" onclick="selectString(this, 'Exbolt 65', 'Tốc độ phản tạt', '+170.000 đồng')">
                                    <div class="fw-bold small text-white">Exbolt 65</div>
                                    <div class="text-white-50" style="font-size: 0.7rem;">0.65mm &bull; Siêu nảy</div>
                                    <div class="badge bg-warning bg-opacity-25 text-warning mt-1 font-mono" style="font-size: 0.65rem;">Mới 2026</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- 2. Mức căng cước (Tension Slider 18-32 lbs) -->
                    <div class="tension-slider-wrap mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <label class="form-label fw-bold text-white small mb-0">2. LỰC CĂNG (TENSION SLIDER):</label>
                            <div class="d-flex align-items-center gap-2">
                                <span class="fs-4 fw-bold font-mono text-warning" id="sliderTensionNum">26</span>
                                <span class="text-white-50 small">lbs (~11.8 kg)</span>
                                <span class="badge rounded-pill px-2.5 py-1" id="tensionWarningBadge" style="background: rgba(16, 185, 129, 0.2); color: #10b981; font-size: 0.7rem;">
                                    Phong trào chuẩn
                                </span>
                            </div>
                        </div>
                        <input type="range" class="tension-slider-input" id="racketTensionSlider" min="18" max="32" value="26" step="0.5" oninput="updateTension(this.value)">
                        <div class="d-flex justify-content-between text-white-50 small mt-1 font-mono" style="font-size: 0.7rem;">
                            <span>18 lbs (Người mới)</span>
                            <span>24 lbs (Tập luyện)</span>
                            <span class="text-emerald">26-27 lbs (Phong trào)</span>
                            <span class="text-danger">28-32 lbs (Cổ tay khỏe)</span>
                        </div>
                    </div>

                    <!-- 3. Màu sắc dây & Stencil Logo -->
                    <div class="row g-3 mb-4">
                        <div class="col-sm-6">
                            <label class="form-label fw-bold text-white small mb-2">3. MÀU DÂY CƯỚC:</label>
                            <div class="d-flex gap-2 align-items-center">
                                <div class="color-dot-btn active" style="background: #10b981;" onclick="setMeshColor(this, '#10b981', 'Neon Volt')" title="Neon Volt"></div>
                                <div class="color-dot-btn" style="background: rgba(15, 23, 42, 0.95);" onclick="setMeshColor(this, '#ffffff', 'Pure White')" title="Pure White"></div>
                                <div class="color-dot-btn" style="background: #ef4444;" onclick="setMeshColor(this, '#ef4444', 'Cyber Red')" title="Cyber Red"></div>
                                <div class="color-dot-btn" style="background: #0284c7;" onclick="setMeshColor(this, '#0284c7', 'Electric Blue')" title="Electric Blue"></div>
                                <span class="text-white-50 small ms-2" id="colorNameLabel">Neon Volt</span>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <label class="form-label fw-bold text-white small mb-2">4. IN STENCIL LOGO:</label>
                            <select class="form-select form-select-sm bg-dark text-white border-secondary rounded-pill px-3" id="stencilSelect" onchange="setStencilLogo(this.value)">
                                <option value="yonex">Logo Yonex (YY Đỏ)</option>
                                <option value="victor">Logo Victor (Mũi tên)</option>
                                <option value="lining">Logo Li-Ning</option>
                                <option value="none">Không in Logo (Cước trơn)</option>
                            </select>
                        </div>
                    </div>

                    <!-- Nút áp dụng tùy biến -->
                    <div class="d-flex gap-2">
                        <button type="button" class="btn btn-metallic-checkout py-2.5 rounded-pill shadow-lg" onclick="applyCustomizerToCart()">
                            <i class="bi bi-check2-circle fs-5"></i>
                            <span>ÁP DỤNG TÙY BIẾN ĐAN CƯỚC VÀO GIỎ HÀNG</span>
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function selectString(elem, name, desc, price) {
                document.querySelectorAll('.string-card-mini').forEach(c => c.classList.remove('active'));
                elem.classList.add('active');
                document.getElementById('hudStringName').innerText = name;
                document.getElementById('selectedStringPrice').innerText = price + ' (Đã gồm công căng)';
            }

            function updateTension(val) {
                document.getElementById('sliderTensionNum').innerText = val;
                document.getElementById('hudTensionVal').innerText = val + ' lbs';
                const kg = (val * 0.453592).toFixed(1);
                const badge = document.getElementById('tensionWarningBadge');
                if (val < 24) {
                    badge.style.background = 'rgba(59, 130, 246, 0.2)';
                    badge.style.color = '#60a5fa';
                    badge.innerText = 'Trợ lực người mới';
                } else if (val <= 27.5) {
                    badge.style.background = 'rgba(16, 185, 129, 0.2)';
                    badge.style.color = '#10b981';
                    badge.innerText = 'Phong trào chuẩn';
                } else {
                    badge.style.background = 'rgba(239, 68, 68, 0.25)';
                    badge.style.color = '#f87171';
                    badge.innerText = 'âš ️ Căng cao - Cần cổ tay khỏe!';
                }
            }

            function setMeshColor(elem, colorHex, colorName) {
                document.querySelectorAll('.color-dot-btn').forEach(d => d.classList.remove('active'));
                elem.classList.add('active');
                document.getElementById('svgStringsMesh').setAttribute('stroke', colorHex);
                document.getElementById('colorNameLabel').innerText = colorName;
            }

            function setStencilLogo(brand) {
                const group = document.getElementById('stencilLogoGroup');
                const path = document.getElementById('stencilPath');
                const hud = document.getElementById('hudStencilName');
                if (brand === 'yonex') {
                    group.style.display = 'block';
                    group.setAttribute('stroke', '#ef4444');
                    path.setAttribute('d', 'M85,95 L100,115 L115,95 M100,115 L100,135');
                    hud.innerText = 'Logo Yonex (YY)';
                } else if (brand === 'victor') {
                    group.style.display = 'block';
                    group.setAttribute('stroke', '#3b82f6');
                    path.setAttribute('d', 'M85,100 L100,130 L115,100');
                    hud.innerText = 'Logo Victor';
                } else if (brand === 'lining') {
                    group.style.display = 'block';
                    group.setAttribute('stroke', '#f59e0b');
                    path.setAttribute('d', 'M85,120 Q100,90 115,125');
                    hud.innerText = 'Logo Li-Ning';
                } else {
                    group.style.display = 'none';
                    hud.innerText = 'Cước trơn';
                }
            }

            function applyCustomizerToCart() {
                const stringName = document.getElementById('hudStringName').innerText;
                const tension = document.getElementById('sliderTensionNum').innerText;
                const color = document.getElementById('colorNameLabel').innerText;
                const stencil = document.getElementById('hudStencilName').innerText;
                
                alert('Đã áp dụng cấu hình tùy biến đan cước: ' + stringName + ' (' + tension + ' lbs, ' + color + ', ' + stencil + ') vào đơn hàng! Đang thêm vào giỏ hàng...');
                const addForm = document.getElementById('addCartForm');
                if (addForm) {
                    addForm.submit();
                }
            }
        </script>

        <!-- ===== DESCRIPTION ===== -->
        <div class="card p-4 p-lg-5 mb-5 animate-fade-in bg-dark text-white border border-secondary border-opacity-25 shadow-sm">
            <h3 class="fw-bold fs-4 mb-4 text-dark border-start border-4 border-success ps-3">Mô Tả Chi Tiết Sản Phẩm</h3>
            <div class="text-secondary" style="line-height: 1.9; font-size: 1.02rem;">
                <c:choose>
                    <c:when test="${not empty product.moTa}">
                        <div style="white-space: pre-line;"><c:out value="${product.moTa}" /></div>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted fst-italic mb-0">Chưa có mô tả chi tiết cho sản phẩm này.</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- ===== RELATED PRODUCTS ===== -->
        <c:if test="${not empty relatedProducts}">
            <div class="mb-5 animate-fade-in">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3 class="fw-bold fs-4 mb-0 text-dark border-start border-4 border-success ps-3">Sản Phẩm Liên Quan</h3>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-outline-success rounded-pill btn-sm px-3 fw-semibold d-inline-flex align-items-center gap-1">
                        Xem tất cả <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
                <div class="row row-cols-2 row-cols-md-4 g-4">
                    <c:forEach var="rp" items="${relatedProducts}">
                        <div class="col">
                            <div class="card product-card h-100 overflow-hidden shadow-sm">
                                <div class="product-img-wrapper position-relative bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-center justify-content-center p-3" style="height: 220px; overflow: hidden; border-bottom: 1px solid #f1f5f9;">
                                    <c:if test="${rp.soLuongTon == 0}">
                                        <span class="badge bg-danger position-absolute top-0 start-0 m-2 z-2 rounded-pill px-2 py-1 shadow-sm" style="font-size:0.7rem;">Hết Hàng</span>
                                    </c:if>
                                    <c:if test="${rp.soLuongTon > 0 && not empty rp.thuongHieu}">
                                        <span class="badge bg-dark position-absolute top-0 start-0 m-2 z-2 rounded-pill px-2 py-1 shadow-sm" style="font-size: 0.7rem;">${fn:escapeXml(rp.thuongHieu)}</span>
                                    </c:if>
                                    <c:set var="relImgUrl" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                    <c:if test="${not empty rp.anhChinh}">
                                        <c:choose>
                                            <c:when test="${fn:startsWith(rp.anhChinh, 'http://') || fn:startsWith(rp.anhChinh, 'https://')}">
                                                <c:set var="relImgUrl" value="${fn:escapeXml(rp.anhChinh)}" />
                                            </c:when>
                                            <c:when test="${fn:startsWith(rp.anhChinh, '/')}">
                                                <c:set var="relImgUrl" value="${pageContext.request.contextPath}${fn:escapeXml(rp.anhChinh)}" />
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="relImgUrl" value="${pageContext.request.contextPath}/${fn:escapeXml(rp.anhChinh)}" />
                                            </c:otherwise>
                                        </c:choose>
                                    </c:if>

                                    <a href="${pageContext.request.contextPath}/product/detail?id=${rp.maSanPham}" class="d-flex align-items-center justify-content-center w-100 h-100 text-center text-decoration-none">
                                        <img src="${relImgUrl}"
                                             class="product-img-mk img-fluid"
                                             style="max-height: 180px; max-width: 90%; object-fit: contain !important; object-position: center center !important; margin: auto; display: block;"
                                             alt="${fn:escapeXml(rp.tenSanPham)}"
                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                    </a>
                                    <c:set var="rpBrandName" value="${not empty rp.thuongHieu ? rp.thuongHieu : 'YONEX'}" />
                                    <!-- Fullscreen Zoom Trigger -->
                                    <button type="button" class="btn-card-fullscreen shadow-sm"
                                            data-img="${relImgUrl}"
                                            data-title="${fn:escapeXml(rp.tenSanPham)}"
                                            data-brand="${fn:escapeXml(rpBrandName)}"
                                            data-url="${pageContext.request.contextPath}/product/detail?id=${rp.maSanPham}"
                                            onclick="event.preventDefault(); event.stopPropagation(); openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                            title="Xem ảnh toàn màn hình">
                                        <i class="bi bi-arrows-fullscreen"></i>
                                    </button>
                                </div>
                                <div class="card-body py-3 d-flex flex-column justify-content-between">
                                    <div>
                                        <h6 class="mb-1 text-truncate">
                                            <a href="${pageContext.request.contextPath}/product/detail?id=${rp.maSanPham}"
                                               class="product-name fw-bold text-dark text-decoration-none" style="font-size:0.95rem;">${fn:escapeXml(rp.tenSanPham)}</a>
                                        </h6>
                                        <p class="product-price fw-bold text-success mb-2 whitespace-nowrap text-nowrap" style="font-size:1.02rem;">${rp.giaFormatted}</p>
                                    </div>
                                    <div class="d-flex align-items-center pt-2 border-top">
                                        <div class="text-warning small">
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                        </div>
                                        <span class="ms-1 text-muted small" style="font-size: 0.75rem;">(5.0)</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:if>

        <!-- ===== REVIEWS ===== -->
        <div class="premium-card animate-fade-in shadow-sm">
            <div class="card-header border-0 bg-transparent p-4 pb-0">
                <h4 class="fw-bold mb-0 text-dark border-start border-4 border-warning ps-3" style="border-color: #f59e0b !important;">
                    Đánh Giá & Nhận Xét
                </h4>
            </div>
            <div class="card-body p-4">
                <c:if test="${param.message == 'review_success'}">
                    <div class="alert alert-success border-0 shadow-sm rounded-xl mb-4"><i class="bi bi-check-circle-fill me-2"></i>Cảm ơn bạn đã đánh giá sản phẩm!</div>
                </c:if>
                <c:if test="${param.error == 'not_purchased'}">
                    <div class="alert alert-danger border-0 shadow-sm rounded-xl mb-4"><i class="bi bi-exclamation-triangle-fill me-2"></i>Bạn cần mua và nhận hàng thành công mới có thể đánh giá sản phẩm này.</div>
                </c:if>
                
                <div class="row g-4 mb-4 align-items-center">
                    <div class="col-md-4">
                        <div class="text-center p-4 rounded-xl bg-dark text-white border border-secondary border-opacity-25 border border-opacity-75">
                            <div style="font-size:3.5rem; font-weight:800; color:var(--text-main); line-height:1;">
                                <fmt:formatNumber value="${avgRating}" maxFractionDigits="1" minFractionDigits="1"/>
                            </div>
                            <div class="my-2 text-warning fs-5">
                                <c:forEach begin="1" end="5" var="i">
                                    <i class="bi bi-star${i <= avgRating + 0.5 ? '-fill' : ''}"></i>
                                </c:forEach>
                            </div>
                            <p class="text-muted mb-0 small">
                                Dựa trên <strong>${totalReviews}</strong> đánh giá thực tế
                            </p>
                        </div>
                    </div>
                    <div class="col-md-8">
                        <c:if test="${not empty sessionScope.user}">
                            <h5 class="fw-bold mb-3 text-dark" style="font-size:1rem;">Gửi Đánh Giá Của Bạn</h5>
                            <form action="${pageContext.request.contextPath}/review" method="POST">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="productId" value="${product.maSanPham}">
                                <div class="mb-3">
                                    <label class="form-label fw-semibold text-muted small">CHẤT LƯỢNG SẢN PHẨM</label>
                                    <select class="form-select border-2 rounded-pill px-3 shadow-sm" name="rating" required style="width:auto;">
                                        <option value="5">⭐⭐⭐⭐⭐ Tuyệt vời</option>
                                        <option value="4">⭐⭐⭐⭐ Tốt</option>
                                        <option value="3">⭐⭐⭐ Bình thường</option>
                                        <option value="2">⭐⭐ Kém</option>
                                        <option value="1">⭐ Tồi tệ</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <textarea class="form-control border-2 rounded-xl shadow-sm" name="comment" rows="3"
                                              placeholder="Hãy chia sẻ cảm nhận chi tiết của bạn về sản phẩm..."></textarea>
                                </div>
                                <button type="submit" class="btn btn-primary-custom rounded-pill px-4 py-2 fw-semibold shadow-sm">
                                    <i class="bi bi-send-fill me-1"></i> Gửi Đánh Giá Ngay
                                </button>
                            </form>
                        </c:if>
                        <c:if test="${empty sessionScope.user}">
                            <div class="alert alert-light border text-center py-4 rounded-xl d-flex flex-column justify-content-center align-items-center shadow-sm" style="min-height:160px;">
                                <i class="bi bi-chat-square-text fs-2 d-block mb-2 text-muted opacity-50"></i>
                                <p class="mb-2 text-muted">Hãy đăng nhập để chia sẻ đánh giá của bạn</p>
                                <a href="${pageContext.request.contextPath}/login"
                                   class="btn btn-primary-custom rounded-pill px-4 py-2 fw-semibold shadow-sm">
                                    <i class="bi bi-person-fill me-1"></i> Đăng nhập ngay
                                </a>
                            </div>
                        </c:if>
                    </div>
                </div>

                <!-- Review List -->
                <div class="border-top pt-4">
                    <c:choose>
                        <c:when test="${empty reviews}">
                            <div class="text-center py-4 text-muted">
                                <i class="bi bi-chat-left fs-2 d-block mb-2 text-secondary opacity-50"></i>
                                Chưa có đánh giá nào. Hãy là người đầu tiên đánh giá sản phẩm này!
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="review" items="${reviews}">
                                <div class="d-flex gap-3 review-item pb-3 mb-3">
                                    <img src="https://ui-avatars.com/api/?name=${fn:escapeXml(review.tenNguoiDung)}&background=059669&color=fff"
                                         class="rounded-circle flex-shrink-0 shadow-sm"
                                         style="width:44px;height:44px;object-fit:cover;"
                                         alt="${fn:escapeXml(review.tenNguoiDung)}">
                                    <div class="flex-grow-1">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="mb-0 fw-bold text-dark" style="font-size:0.95rem;">${fn:escapeXml(review.tenNguoiDung)}</h6>
                                            <span class="text-muted" style="font-size:0.78rem;">
                                                <fmt:formatDate value="${review.ngayGuiDanhGia}" pattern="dd/MM/yyyy HH:mm"/>
                                            </span>
                                        </div>
                                        <div class="mb-1 text-warning" style="font-size:0.85rem;">
                                            <c:forEach begin="1" end="5" var="i">
                                                <i class="bi bi-star${i <= review.soDiemDanhGia ? '-fill' : ''}"></i>
                                            </c:forEach>
                                        </div>
                                        <p class="mb-0 text-secondary" style="font-size:0.9rem; line-height: 1.5;">${fn:escapeXml(review.binhLuan)}</p>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- FULLSCREEN PRODUCT IMAGE LIGHTBOX MODAL -->
    <div id="productLightboxModal" class="product-lightbox-modal" onclick="closeProductFullscreenModal(event)">
        <button type="button" class="lightbox-close-btn" onclick="closeProductFullscreenModal(event)" aria-label="Đóng">&times;</button>
        <div class="text-center text-white mb-3" style="z-index: 10;">
            <div class="badge rounded-pill px-3 py-1.5 fw-bold mb-2" style="background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16,185,129,0.3);">
                <i class="bi bi-patch-check-fill me-1"></i> 100% ẢNH CHÍNH HÃNG CHI TIẾT CAO
            </div>
            <h4 class="fw-bold mb-0 text-white">${fn:escapeXml(product.tenSanPham)}</h4>
            <small class="text-white-50">Nhấp ra ngoài hoặc bấm phím ESC để đóng</small>
        </div>
        <div class="lightbox-content-box" onclick="event.stopPropagation()">
            <c:choose>
                <c:when test="${not empty product.anhChinh && fn:startsWith(product.anhChinh, 'http')}">
                    <img id="lightboxImg" src="${product.anhChinh}" alt="${fn:escapeXml(product.tenSanPham)}">
                </c:when>
                <c:when test="${not empty product.anhChinh}">
                    <c:set var="detailLbPath" value="${fn:startsWith(product.anhChinh, '/') ? product.anhChinh : ('/' += product.anhChinh)}" />
                    <img id="lightboxImg" src="${pageContext.request.contextPath}${fn:replace(detailLbPath, ' ', '%20')}" alt="${fn:escapeXml(product.tenSanPham)}">
                </c:when>
                <c:otherwise>
                    <img id="lightboxImg" src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" alt="${fn:escapeXml(product.tenSanPham)}">
                </c:otherwise>
            </c:choose>
        </div>
        <div class="d-flex gap-2 mt-3" style="z-index: 10;">
            <button type="button" class="btn btn-sm btn-outline-light rounded-pill px-3" onclick="zoomLightbox(1.2)"><i class="bi bi-zoom-in me-1"></i>Phóng to</button>
            <button type="button" class="btn btn-sm btn-outline-light rounded-pill px-3" onclick="zoomLightbox(1.0)"><i class="bi bi-arrow-counterclockwise me-1"></i>Mặc định</button>
            <button type="button" class="btn btn-sm btn-outline-light rounded-pill px-3" onclick="zoomLightbox(0.8)"><i class="bi bi-zoom-out me-1"></i>Thu nhỏ</button>
        </div>
    </div>

    <!-- NameThatUI Floating Quick Dock Bar -->
    <div class="vibe-floating-dock shadow-lg d-none" role="navigation" aria-label="Quick Action Dock">
        <a href="${pageContext.request.contextPath}/products" class="vibe-dock-item" title="Xem tất cả sản phẩm">
            <i class="bi bi-grid-fill"></i>
            <span class="vibe-dock-tooltip">Sản phẩm</span>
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
    <script>
        function changeQty(delta) {
            const input = document.getElementById('qtyInput');
            let val = parseInt(input.value) || 1;
            val += delta;
            const max = parseInt(input.max) || 9999;
            const min = parseInt(input.min) || 1;
            val = Math.max(min, Math.min(max, val));
            input.value = val;
        }

        const qtyInput = document.getElementById('qtyInput');
        if (qtyInput) {
            qtyInput.addEventListener('change', function() {
                let val = parseInt(this.value) || 1;
                const max = parseInt(this.max) || 9999;
                const min = parseInt(this.min) || 1;
                val = Math.max(min, Math.min(max, val));
                this.value = val;
            });
        }

        const imageContainer = document.getElementById('imageContainer');
        const mainProductImg = document.getElementById('mainProductImg');
        if (imageContainer && mainProductImg) {
            imageContainer.addEventListener('mousemove', (e) => {
                const rect = imageContainer.getBoundingClientRect();
                const x = ((e.clientX - rect.left) / rect.width) * 100;
                const y = ((e.clientY - rect.top) / rect.height) * 100;
                mainProductImg.style.transformOrigin = x + '% ' + y + '%';
                mainProductImg.style.transform = 'scale(1.25)';
            });
            imageContainer.addEventListener('mouseleave', () => {
                mainProductImg.style.transformOrigin = 'center center';
                mainProductImg.style.transform = 'scale(1)';
            });
        }

        // Fullscreen Lightbox logic
        let currentLightboxScale = 1;
        function openProductFullscreenModal() {
            const modal = document.getElementById('productLightboxModal');
            const mainImg = document.getElementById('mainProductImg');
            const lbImg = document.getElementById('lightboxImg');
            if (mainImg && lbImg && mainImg.src) {
                lbImg.src = mainImg.src;
            }
            if (modal) {
                modal.style.display = 'flex';
                modal.classList.add('active');
                document.body.style.overflow = 'hidden';
                currentLightboxScale = 1;
                if (lbImg) lbImg.style.transform = 'scale(1)';
                try {
                    if (modal.requestFullscreen) {
                        modal.requestFullscreen().catch(() => {});
                    } else if (modal.webkitRequestFullscreen) {
                        modal.webkitRequestFullscreen();
                    }
                } catch (e) {}
            }
        }
        function closeProductFullscreenModal(e) {
            const modal = document.getElementById('productLightboxModal');
            if (modal) {
                modal.classList.remove('active');
                modal.style.display = 'none';
                document.body.style.overflow = '';
                currentLightboxScale = 1;
                const img = document.getElementById('lightboxImg');
                if (img) img.style.transform = 'scale(1)';
                try {
                    if (document.fullscreenElement) {
                        document.exitFullscreen().catch(() => {});
                    } else if (document.webkitFullscreenElement) {
                        document.webkitExitFullscreen();
                    }
                } catch (err) {}
            }
        }
        function zoomLightbox(factor) {
            const img = document.getElementById('lightboxImg');
            if (!img) return;
            if (factor === 1.0) currentLightboxScale = 1;
            else currentLightboxScale = Math.min(2.5, Math.max(0.6, currentLightboxScale * factor));
            img.style.transform = 'scale(' + currentLightboxScale + ')';
        }
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') closeProductFullscreenModal();
        });
        document.addEventListener('fullscreenchange', function() {
            if (!document.fullscreenElement && !document.webkitFullscreenElement) {
                const modal = document.getElementById('productLightboxModal');
                if (modal && modal.classList.contains('active')) {
                    modal.classList.remove('active');
                    modal.style.display = 'none';
                    document.body.style.overflow = '';
                }
            }
        });
        document.addEventListener('webkitfullscreenchange', function() {
            if (!document.fullscreenElement && !document.webkitFullscreenElement) {
                const modal = document.getElementById('productLightboxModal');
                if (modal && modal.classList.contains('active')) {
                    modal.classList.remove('active');
                    modal.style.display = 'none';
                    document.body.style.overflow = '';
                }
            }
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>

    <!-- VIP 2026 FLOATING STICKY BUY DOCK -->
    <div id="stickyBuyDock" class="sticky-buy-dock shadow-lg py-2 px-3">
        <div class="container d-flex align-items-center justify-content-between">
            <div class="d-flex align-items-center gap-3">
                <img src="${cardImgUrl}" alt="${fn:escapeXml(product.tenSanPham)}" class="rounded-3 border border-secondary border-opacity-50" style="width: 44px; height: 44px; object-fit: contain; background: #0f172a;" />
                <div class="d-none d-sm-block">
                    <h6 class="mb-0 fw-bold text-truncate text-white" style="max-width: 280px; font-size: 0.88rem;">${fn:escapeXml(product.tenSanPham)}</h6>
                    <span class="badge bg-dark text-cyan border border-info border-opacity-25" style="font-size: 0.65rem;">VIP 2026 CYBER SPEC</span>
                </div>
            </div>
            <div class="d-flex align-items-center gap-3">
                <div class="text-end">
                    <span class="fw-bolder text-danger fs-5 font-monospace whitespace-nowrap">${product.giaFormatted}</span>
                </div>
                <button type="button" class="btn btn-primary-custom eff-btn-shimmer px-4 py-2 rounded-pill fw-bold shadow-sm d-flex align-items-center gap-1.5" onclick="var f = document.getElementById('addCartForm'); if (f) f.submit();">
                    <i class="bi bi-bag-plus-fill"></i>
                    <span>Thêm Giỏ Hàng</span>
                </button>
            </div>
        </div>
    </div>

    <script>
        function selectDetailTension(btn, label) {
            document.querySelectorAll('.tension-pill-item').forEach(function(b) { b.classList.remove('active'); });
            if (btn) btn.classList.add('active');
            var note = document.getElementById('selectedTensionNote');
            if (note) note.textContent = 'Đang chọn: ' + label;
        }

        (function() {
            var dock = document.getElementById('stickyBuyDock');
            var form = document.getElementById('addCartForm');
            if (!dock || !form) return;
            window.addEventListener('scroll', function() {
                var rect = form.getBoundingClientRect();
                if (rect.bottom < 0) {
                    dock.classList.add('visible');
                } else {
                    dock.classList.remove('visible');
                }
            }, { passive: true });
        })();
    </script>

</body>
</html>