<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản Phẩm Yêu Thích - SMASH Badminton VIP 2026</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20261003_vivid_cards_vip9">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
    
    <style>
        :root {
            --brand-primary: #059669;
            --brand-primary-dark: #047857;
            --brand-gradient: linear-gradient(135deg, #10b981 0%, #059669 100%);
            --card-border: #e2e8f0;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
        }
        body { 
            font-family: 'Plus Jakarta Sans', 'Inter', system-ui, sans-serif; 
            background-color: #f8fafc;
            color: var(--text-main);
        }
        .page-header-box {
            background: linear-gradient(145deg, #ffffff 0%, #f0fdf4 100%);
            border: 1px solid #d1fae5;
            border-radius: 20px;
            padding: 1.75rem 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px -10px rgba(16, 185, 129, 0.1);
        }
        .page-title {
            font-size: 1.85rem;
            font-weight: 800;
            color: #0f172a;
            letter-spacing: -0.02em;
        }
        .empty-state {
            padding: 5rem 2rem;
            text-align: center;
            background: #ffffff;
            border-radius: 24px;
            border: 1.5px dashed #cbd5e1;
            box-shadow: 0 10px 30px -10px rgba(0,0,0,0.05);
        }
        .empty-state i {
            font-size: 4.5rem;
            color: #fca5a5;
            margin-bottom: 1.25rem;
            display: inline-block;
            animation: effPulseSubtle 2.5s infinite ease-in-out;
        }
        @keyframes effPulseSubtle {
            0%, 100% { transform: scale(1); opacity: 0.85; }
            50% { transform: scale(1.1); opacity: 1; }
        }
        .wishlist-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 1.5rem;
            display: flex;
            align-items: center;
            gap: 1.75rem;
            box-shadow: 0 4px 18px -2px rgba(15, 23, 42, 0.05);
            border: 1.5px solid var(--card-border);
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
            margin-bottom: 1.25rem;
            position: relative;
            overflow: hidden;
        }
        .wishlist-card:hover {
            box-shadow: 0 20px 40px -12px rgba(16, 185, 129, 0.18);
            transform: translateY(-4px);
            border-color: #10b981;
            background: linear-gradient(135deg, #ffffff 0%, #f0fdf4 100%);
        }
        .wishlist-img-wrapper {
            width: 140px;
            height: 140px;
            background: #ffffff;
            border-radius: 16px;
            border: 1.5px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            position: relative;
            overflow: hidden;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
            transition: all 0.25s ease;
        }
        .wishlist-card:hover .wishlist-img-wrapper {
            border-color: #10b981;
            box-shadow: 0 6px 20px rgba(5,150,105,0.18);
            transform: scale(1.03);
        }
        .wishlist-img {
            max-width: 100%;
            max-height: 100%;
            width: auto;
            height: auto;
            object-fit: contain !important;
            object-position: center center !important;
            padding: 0.5rem;
            display: block;
            margin: 0 auto;
            transition: transform 0.3s ease;
        }
        .wishlist-card:hover .wishlist-img {
            transform: scale(1.06);
        }
        .wishlist-fullscreen-btn {
            position: absolute;
            bottom: 8px;
            right: 8px;
            width: 32px;
            height: 32px;
            background: rgba(15,23,42,0.75);
            backdrop-filter: blur(4px);
            border: none;
            border-radius: 50%;
            color: #fff;
            font-size: 0.8rem;
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            cursor: pointer;
            transition: all 0.25s ease;
        }
        .wishlist-img-wrapper:hover .wishlist-fullscreen-btn {
            opacity: 1;
            transform: scale(1.1);
        }
        .wishlist-info { flex-grow: 1; }
        .wishlist-title {
            font-size: 1.18rem;
            font-weight: 700;
            color: #0f172a;
            text-decoration: none;
            display: block;
            margin-bottom: 0.6rem;
            transition: color 0.2s;
        }
        .wishlist-title:hover { color: #059669; }
        .wishlist-price {
            font-size: 1.35rem;
            font-weight: 800;
            color: #dc2626;
            font-family: 'JetBrains Mono', monospace, sans-serif;
            letter-spacing: -0.02em;
        }
        .wishlist-actions {
            display: flex;
            gap: 12px;
            align-items: center;
        }
        .btn-add-cart-wish {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff !important;
            border: none;
            border-radius: 9999px;
            padding: 10px 22px;
            font-weight: 700;
            font-size: 0.92rem;
            box-shadow: 0 6px 18px rgba(16, 185, 129, 0.3);
            transition: all 0.25s ease;
        }
        .btn-add-cart-wish:hover {
            background: linear-gradient(135deg, #059669 0%, #047857 100%);
            box-shadow: 0 8px 24px rgba(16, 185, 129, 0.45);
            transform: translateY(-2px);
        }
        .btn-remove-wish {
            border: 1.5px solid #fecaca;
            color: #dc2626;
            background: #fef2f2;
            border-radius: 9999px;
            padding: 9px 18px;
            font-weight: 600;
            font-size: 0.88rem;
            transition: all 0.25s ease;
        }
        .btn-remove-wish:hover {
            background: #dc2626;
            color: #ffffff !important;
            border-color: #dc2626;
            box-shadow: 0 6px 16px rgba(220, 38, 38, 0.25);
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <jsp:include page="/views/layout/header_v1.jsp" />

    <div class="container-fluid container-fluid-px mt-4 mb-5" style="min-height: 60vh;">
        <!-- Page Header Banner -->
        <div class="page-header-box d-flex flex-wrap justify-content-between align-items-center gap-3">
            <div>
                <div class="d-inline-flex align-items-center gap-2 px-3 py-1 rounded-pill bg-danger bg-opacity-10 text-danger fw-bold mb-2" style="font-size: 0.78rem;">
                    <i class="bi bi-heart-fill"></i> BỘ SƯU TẬP QUAN TÂM 2026
                </div>
                <h1 class="page-title mb-0">DANH SÁCH SẢN PHẨM YÊU THÍCH</h1>
            </div>
            <c:if test="${not empty wishlist}">
                <div class="d-flex align-items-center gap-2">
                    <span class="badge bg-white text-dark border border-slate-200 px-3.5 py-2.5 rounded-pill fw-bold shadow-xs">
                        <i class="bi bi-bookmarks-fill text-danger me-1"></i> ${fn:length(wishlist)} sản phẩm đã lưu
                    </span>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-outline-success rounded-pill px-4 py-2.5 fw-bold eff-btn-hover-fill">
                        <i class="bi bi-plus-lg me-1"></i> Khám Phá Thêm Vợt
                    </a>
                </div>
            </c:if>
        </div>
        
        <c:choose>
            <c:when test="${empty wishlist}">
                <div class="empty-state">
                    <i class="bi bi-heartbreak"></i>
                    <h3 class="fw-bold text-dark mt-2 mb-2">Danh Sách Yêu Thích Của Bạn Đang Trống</h3>
                    <p class="text-muted mb-4 fs-6" style="max-width: 480px; margin: 0 auto;">Hãy thả tim những mẫu vợt, phụ kiện và trang bị cầu lông cao cấp yêu thích để dễ dàng theo dõi và nhận ưu đãi riêng nhé!</p>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-add-cart-wish eff-btn-shimmer px-5 py-3">
                        <i class="bi bi-bag-plus-fill me-2"></i> Khám Phá Sản Phẩm Ngay
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row">
                    <div class="col-xl-11 col-xxl-10 mx-auto">
                        <c:forEach var="item" items="${wishlist}">
                            <div class="wishlist-card eff-card-3d-tilt">
                                <c:set var="wishImgUrl" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                <c:if test="${not empty item.sanPham.anhChinh}">
                                    <c:choose>
                                        <c:when test="${fn:startsWith(item.sanPham.anhChinh, 'http://') || fn:startsWith(item.sanPham.anhChinh, 'https://')}">
                                            <c:set var="wishImgUrl" value="${fn:escapeXml(item.sanPham.anhChinh)}" />
                                        </c:when>
                                        <c:when test="${fn:startsWith(item.sanPham.anhChinh, '/')}">
                                            <c:set var="wishImgUrl" value="${pageContext.request.contextPath}${fn:escapeXml(item.sanPham.anhChinh)}" />
                                        </c:when>
                                        <c:otherwise>
                                            <c:set var="wishImgUrl" value="${pageContext.request.contextPath}/${fn:escapeXml(item.sanPham.anhChinh)}" />
                                        </c:otherwise>
                                    </c:choose>
                                </c:if>

                                <div class="wishlist-img-wrapper"
                                     data-img="${wishImgUrl}"
                                     data-title="${fn:escapeXml(item.sanPham.tenSanPham)}"
                                     data-brand=""
                                     data-url="${pageContext.request.contextPath}/product/detail?id=${item.maSanPham}"
                                     onclick="openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);">
                                    <img src="${wishImgUrl}" class="wishlist-img" alt="${fn:escapeXml(item.sanPham.tenSanPham)}"
                                         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                    <button type="button" class="wishlist-fullscreen-btn" title="Xem toàn màn hình">
                                        <i class="bi bi-arrows-fullscreen"></i>
                                    </button>
                                </div>
                                <div class="wishlist-info">
                                    <div class="d-flex align-items-center gap-2 mb-1.5">
                                        <span class="badge bg-success bg-opacity-10 text-success fw-bold px-2.5 py-1 rounded-pill" style="font-size: 0.72rem;">
                                            Chính Hãng 100%
                                        </span>
                                        <span class="badge bg-slate-100 text-muted px-2 py-0.5 rounded-pill" style="font-size: 0.7rem;">
                                            Mã SP: #${item.maSanPham}
                                        </span>
                                    </div>
                                    <a href="${pageContext.request.contextPath}/product/detail?id=${item.maSanPham}" class="wishlist-title">
                                        ${fn:escapeXml(item.sanPham.tenSanPham)}
                                    </a>
                                    <div class="wishlist-price">
                                        <fmt:formatNumber value="${item.sanPham.gia}" type="number" maxFractionDigits="0"/> đồng
                                    </div>
                                    <div class="text-muted small mt-2 d-flex align-items-center gap-1">
                                        <i class="bi bi-clock-history"></i>
                                        <span>Đã lưu vào danh sách: <fmt:formatDate value="${item.ngayThem}" pattern="dd/MM/yyyy"/></span>
                                    </div>
                                </div>
                                <div class="wishlist-actions flex-column flex-sm-row">
                                    <form action="${pageContext.request.contextPath}/cart" method="post" class="mb-0">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${item.maSanPham}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn-add-cart-wish eff-btn-shimmer d-flex align-items-center gap-2">
                                            <i class="bi bi-cart-plus-fill"></i> Thêm Giỏ Hàng
                                        </button>
                                    </form>
                                    <form action="${pageContext.request.contextPath}/wishlist" method="post" class="mb-0">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="${item.maSanPham}">
                                        <button type="submit" class="btn-remove-wish d-flex align-items-center gap-1.5" title="Xóa khỏi yêu thích">
                                            <i class="bi bi-trash3"></i> Xóa
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <jsp:include page="/views/layout/footer_v1.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
