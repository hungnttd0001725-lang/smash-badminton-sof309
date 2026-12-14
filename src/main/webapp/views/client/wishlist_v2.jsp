<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản Phẩm Yêu Thích - SMASH</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20261003_vivid_cards_vip9">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #060911; }
        .page-title {
            font-size: 1.75rem;
            font-weight: 800;
            color: #0F172A;
            margin-bottom: 2rem;
            position: relative;
            padding-left: 15px;
        }
        .page-title::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 5px;
            background: var(--primary);
            border-radius: 4px;
        }
        .empty-state {
            padding: 4rem 2rem;
            text-align: center;
            background: rgba(15, 23, 42, 0.95);
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
        }
        .empty-state i {
            font-size: 5rem;
            color: #CBD5E1;
            margin-bottom: 1rem;
        }
        .wishlist-card {
            background: rgba(15, 23, 42, 0.95);
            border-radius: 12px;
            padding: 1.5rem;
            display: flex;
            align-items: center;
            gap: 1.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.02);
            border: 1px solid #E2E8F0;
            transition: all 0.3s;
            margin-bottom: 1rem;
        }
        .wishlist-card:hover {
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
            transform: translateY(-2px);
            border-color: #CBD5E1;
        }
        .wishlist-img-wrapper {
            width: 130px;
            height: 130px;
            background: rgba(15, 23, 42, 0.95);
            border-radius: 12px;
            border: 1px solid #E2E8F0;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            position: relative;
            overflow: hidden;
            cursor: pointer;
            transition: all 0.25s ease;
        }
        .wishlist-img-wrapper:hover {
            border-color: #10b981;
            box-shadow: 0 4px 16px rgba(5,150,105,0.15);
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
        }
        .wishlist-fullscreen-btn {
            position: absolute;
            bottom: 6px;
            right: 6px;
            width: 28px;
            height: 28px;
            background: rgba(15,23,42,0.7);
            border: none;
            border-radius: 50%;
            color: #fff;
            font-size: 0.75rem;
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            cursor: pointer;
            transition: opacity 0.2s ease;
        }
        .wishlist-img-wrapper:hover .wishlist-fullscreen-btn {
            opacity: 1;
        }
        .wishlist-info { flex-grow: 1; }
        .wishlist-title {
            font-size: 1.1rem;
            font-weight: 700;
            color: #0F172A;
            text-decoration: none;
            display: block;
            margin-bottom: 0.5rem;
        }
        .wishlist-title:hover { color: var(--primary); }
        .wishlist-price {
            font-size: 1.25rem;
            font-weight: 700;
            color: #DC2626;
        }
        .wishlist-actions {
            display: flex;
            gap: 10px;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px mt-5 mb-5" style="min-height: 50vh;">
        <h1 class="page-title">SẢN PHẨM YÊU THÍCH</h1>
        
        <c:choose>
            <c:when test="${empty wishlist}">
                <div class="empty-state">
                    <i class="bi bi-heart-break"></i>
                    <h3 class="fw-bold text-dark mt-3">Danh sách yêu thích trống</h3>
                    <p class="text-muted mb-4">Bạn chưa có sản phẩm nào trong danh sách yêu thích.</p>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-primary px-4 py-2 fw-bold">Khám Phá Sản Phẩm Ngay</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row">
                    <div class="col-lg-10 mx-auto">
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
                                    <a href="${pageContext.request.contextPath}/product/detail?id=${item.maSanPham}" class="wishlist-title">
                                        ${fn:escapeXml(item.sanPham.tenSanPham)}
                                    </a>
                                    <div class="wishlist-price">
                                        <fmt:formatNumber value="${item.sanPham.gia}" type="number" maxFractionDigits="0"/> đồng
                                    </div>
                                    <div class="text-muted small mt-2">Thêm ngày: <fmt:formatDate value="${item.ngayThem}" pattern="dd/MM/yyyy"/></div>
                                </div>
                                <div class="wishlist-actions flex-column flex-md-row">
                                    <form action="${pageContext.request.contextPath}/cart" method="post" class="mb-0">
    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${item.maSanPham}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn btn-primary eff-btn-shimmer d-flex align-items-center gap-2 fw-semibold">
                                            <i class="bi bi-cart-plus"></i> Thêm giỏ hàng
                                        </button>
                                    </form>
                                    <form action="${pageContext.request.contextPath}/wishlist" method="post" class="mb-0">
    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="${item.maSanPham}">
                                        <button type="submit" class="btn btn-outline-danger d-flex align-items-center gap-2 fw-semibold">
                                            <i class="bi bi-trash"></i> Xóa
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

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
