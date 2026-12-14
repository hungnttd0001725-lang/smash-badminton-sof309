<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>So Sánh Vợt Cầu Lông - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Ctext y='.9em' font-size='90'%3E%E2%9A%96%EF%B8%8F%3C/text%3E%3C/svg%3E" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css" />
    <style>
        :root {
            --primary-color: #059669;
            --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 100%);
            --surface-color: #ffffff;
            --bg-body: #f8fafc;
            --border-color: #e2e8f0;
            --radius-lg: 20px;
        }
        body {
            background-color: var(--bg-body);
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            color: #0f172a;
        }
        .compare-card {
            background: var(--surface-color);
            border-radius: var(--radius-lg);
            box-shadow: 0 4px 25px -4px rgba(15, 23, 42, 0.06);
            border: 1px solid var(--border-color);
            overflow: hidden;
        }
        .compare-table th {
            background-color: #060911;
            color: #64748b;
            font-weight: 700;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            width: 200px;
            vertical-align: middle;
            padding: 1rem 1.25rem;
        }
        .compare-table td {
            vertical-align: middle;
            padding: 1.25rem;
            text-align: center;
            border-left: 1px solid #f1f5f9;
            min-width: 220px;
        }
        .compare-img-box {
            width: 150px;
            height: 150px;
            margin: 0 auto 12px auto;
            border-radius: 12px;
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            position: relative;
            cursor: pointer;
            transition: all 0.25s ease;
        }
        .compare-img-box:hover {
            border-color: #10b981;
            box-shadow: 0 4px 16px rgba(5,150,105,0.15);
        }
        .compare-img-box img {
            max-width: 90%;
            max-height: 90%;
            width: auto;
            height: auto;
            object-fit: contain !important;
            object-position: center center !important;
            padding: 6px;
            display: block;
            margin: 0 auto;
        }
        .compare-fullscreen-btn {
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
        .compare-img-box:hover .compare-fullscreen-btn {
            opacity: 1;
        }
        .spec-badge {
            background: #0b1329;
            color: #334155;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 8px;
            display: inline-block;
            font-size: 0.875rem;
        }
        /* VIP Radar Spec Helpers */
        .radar-legend-dot-0 { background: rgba(16, 185, 129, 0.85); }
        .radar-legend-dot-1 { background: rgba(56, 189, 248, 0.85); }
        .radar-legend-dot-2 { background: rgba(245, 158, 11, 0.85); }
        .radar-legend-dot-3 { background: rgba(168, 85, 247, 0.85); }

        .spec-dot-0 { background: #10b981; box-shadow: 0 0 10px #10b981; }
        .spec-dot-1 { background: #38bdf8; box-shadow: 0 0 10px #38bdf8; }
        .spec-dot-2 { background: #f59e0b; box-shadow: 0 0 10px #f59e0b; }
        .spec-dot-3 { background: #a855f7; box-shadow: 0 0 10px #a855f7; }

        .spec-badge-0 { background: rgba(16, 185, 129, 0.2); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.4); }
        .spec-badge-1 { background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4); }
        .spec-badge-2 { background: rgba(245, 158, 11, 0.2); color: #f59e0b; border: 1px solid rgba(245, 158, 11, 0.4); }
        .spec-badge-3 { background: rgba(168, 85, 247, 0.2); color: #a855f7; border: 1px solid rgba(168, 85, 247, 0.4); }

        .stock-in { color: #10b981; }
        .stock-out { color: #ef4444; }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px py-5">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb bg-transparent p-0 mb-0">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/products" class="text-decoration-none text-muted">Sản phẩm</a></li>
                <li class="breadcrumb-item active text-success fw-semibold" aria-current="page">So sánh thông số</li>
            </ol>
        </nav>

        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
            <div>
                <h2 class="fw-bold mb-1"><i class="bi bi-arrow-left-right text-success me-2"></i>So Sánh Thông Số Vợt Cầu Lông</h2>
                <p class="text-muted mb-0 small">So sánh chi tiết thông số kỹ thuật, lối chơi, độ cứng và giá bán giữa các cây vợt.</p>
            </div>
            <div class="d-flex gap-2">
                <button type="button" class="btn btn-success rounded-pill btn-sm px-3 shadow-sm fw-semibold" data-bs-toggle="modal" data-bs-target="#addCompareModal">
                    <i class="bi bi-plus-lg me-1"></i>Thêm Vợt So Sánh
                </button>
                <c:if test="${not empty compareProducts}">
                    <form action="${pageContext.request.contextPath}/compare" method="POST" class="d-inline">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                        <input type="hidden" name="action" value="clear" />
                        <button type="submit" class="btn btn-outline-danger rounded-pill btn-sm px-3 shadow-sm fw-semibold" data-confirm="Bạn có chắc muốn làm trống danh sách so sánh?">
                            <i class="bi bi-trash3 me-1"></i>Xóa tất cả
                        </button>
                    </form>
                </c:if>
            </div>
        </div>

        <c:choose>
            <c:when test="${empty compareProducts}">
                <div class="compare-card text-center py-5">
                    <i class="bi bi-arrow-left-right text-muted" style="font-size: 3.5rem; opacity: 0.5;"></i>
                    <h5 class="fw-bold text-dark mt-3">Chưa có sản phẩm nào trong danh sách so sánh!</h5>
                    <p class="text-muted small">Hãy chọn tối đa 4 cây vợt từ trang sản phẩm để so sánh thông số trực quan.</p>
                    <div class="d-flex justify-content-center gap-2 mt-3">
                        <button type="button" class="btn btn-primary rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#addCompareModal">
                            <i class="bi bi-plus-circle me-1"></i>Chọn Vợt Để So Sánh
                        </button>
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-outline-secondary rounded-pill px-4">Xem Tất Cả Sản Phẩm</a>
                    </div>
                </div>
            </c:when>

            <c:otherwise>
                <div class="compare-card">
                    <div class="table-responsive">
                        <table class="table compare-table mb-0">
                            <tbody>
                                <!-- Product Card / Basic Info -->
                                <tr>
                                    <th>Sản Phẩm</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td>
                                            <c:set var="cmpImgUrl" value="${pageContext.request.contextPath}/assets/img/no-product-image.svg" />
                                            <c:if test="${not empty sp.anhChinh}">
                                                <c:choose>
                                                    <c:when test="${fn:startsWith(sp.anhChinh, 'http://') || fn:startsWith(sp.anhChinh, 'https://')}">
                                                        <c:set var="cmpImgUrl" value="${fn:escapeXml(sp.anhChinh)}" />
                                                    </c:when>
                                                    <c:when test="${fn:startsWith(sp.anhChinh, '/')}">
                                                        <c:set var="cmpImgUrl" value="${pageContext.request.contextPath}${fn:escapeXml(sp.anhChinh)}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="cmpImgUrl" value="${pageContext.request.contextPath}/${fn:escapeXml(sp.anhChinh)}" />
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:if>
                                            <c:set var="cmpBrandName" value="${not empty sp.thuongHieu ? sp.thuongHieu : 'SMASH'}" />
                                            <div class="compare-img-box"
                                                 data-img="${cmpImgUrl}"
                                                 data-title="${fn:escapeXml(sp.tenSanPham)}"
                                                 data-brand="${fn:escapeXml(cmpBrandName)}"
                                                 data-url="${pageContext.request.contextPath}/product/detail?id=${sp.maSanPham}"
                                                 onclick="openGlobalProductFullscreen(this.dataset.img, this.dataset.title, this.dataset.brand, this.dataset.url);"
                                                 title="Click để xem toàn màn hình">
                                                <img src="${cmpImgUrl}" alt="${fn:escapeXml(sp.tenSanPham)}"
                                                     onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';" />
                                                <button type="button" class="compare-fullscreen-btn" title="Xem toàn màn hình">
                                                    <i class="bi bi-arrows-fullscreen"></i>
                                                </button>
                                            </div>
                                            <h6 class="fw-bold text-dark mb-1">
                                                <a href="${pageContext.request.contextPath}/product/detail?id=${sp.maSanPham}" class="text-decoration-none text-dark">
                                                    ${fn:escapeXml(sp.tenSanPham)}
                                                </a>
                                            </h6>
                                            <div class="fw-bold text-danger fs-6 mb-2">
                                                <fmt:formatNumber value="${sp.gia}" type="currency" currencySymbol=" đồng" maxFractionDigits="0" />
                                            </div>
                                            <form action="${pageContext.request.contextPath}/compare" method="POST" class="d-inline">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                <input type="hidden" name="action" value="remove" />
                                                <input type="hidden" name="id" value="${sp.maSanPham}" />
                                                <button type="submit" class="btn btn-sm btn-outline-secondary rounded-pill px-3 py-1" style="font-size: 0.75rem;">
                                                    <i class="bi bi-x-lg me-1"></i>Xóa
                                                </button>
                                            </form>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Rating & Reviews -->
                                <tr>
                                    <th>Đánh Giá</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td>
                                            <div class="text-warning small mb-1">
                                                <c:forEach begin="1" end="5" var="star">
                                                    <i class="bi bi-star${star <= productRatings[sp.maSanPham] ? '-fill' : ''}"></i>
                                                </c:forEach>
                                            </div>
                                            <small class="text-muted">${productRatings[sp.maSanPham]} sao (${productReviewCounts[sp.maSanPham]} đánh giá)</small>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Brand -->
                                <tr>
                                    <th>Thương Hiệu</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td><span class="spec-badge fw-bold text-primary">${fn:escapeXml(sp.thuongHieu)}</span></td>
                                    </c:forEach>
                                </tr>

                                <!-- Play Style / Balance -->
                                <tr>
                                    <th>Lối Chơi / Điểm Cân Bằng</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td>
                                            <span class="spec-badge ${sp.loaiVot == 'Thiên công' ? 'bg-danger-subtle text-danger' : (sp.loaiVot == 'Thiên thủ' ? 'bg-success-subtle text-success' : 'bg-primary-subtle text-primary')}">
                                                ${fn:escapeXml(sp.loaiVot)}
                                            </span>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Shaft Stiffness -->
                                <tr>
                                    <th>Độ Cứng Thân Vợt</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td><span class="spec-badge">${fn:escapeXml(sp.doCung)}</span></td>
                                    </c:forEach>
                                </tr>

                                <!-- Weight -->
                                <tr>
                                    <th>Trọng Lượng</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td><span class="spec-badge">${fn:escapeXml(sp.trongLuong)}</span></td>
                                    </c:forEach>
                                </tr>

                                <!-- Material -->
                                <tr>
                                    <th>Chất Liệu</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td><small class="fw-semibold text-secondary">${fn:escapeXml(sp.chatLieu)}</small></td>
                                    </c:forEach>
                                </tr>

                                <!-- Stock Status -->
                                <tr>
                                    <th>Tình Trạng Kho</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td>
                                            <c:choose>
                                                <c:when test="${sp.soLuongTon > 0}">
                                                    <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-1">
                                                        Còn hàng (${sp.soLuongTon})
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-3 py-1">
                                                        Hết hàng
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Add To Cart Button -->
                                <tr>
                                    <th>Hành Động</th>
                                    <c:forEach var="sp" items="${compareProducts}">
                                        <td>
                                            <c:choose>
                                                <c:when test="${sp.soLuongTon > 0}">
                                                    <form action="${pageContext.request.contextPath}/cart" method="POST">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                        <input type="hidden" name="action" value="add" />
                                                        <input type="hidden" name="productId" value="${sp.maSanPham}" />
                                                        <input type="hidden" name="quantity" value="1" />
                                                        <button type="submit" class="btn btn-primary rounded-pill w-100 py-2 fw-semibold shadow-sm">
                                                            <i class="bi bi-cart-plus me-1"></i>Thêm Giỏ Hàng
                                                        </button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <button type="button" class="btn btn-secondary rounded-pill w-100 py-2 fw-semibold" disabled>
                                                        Tạm hết hàng
                                                    </button>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:forEach>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Modal: Add Product to Comparison -->
    <div class="modal fade" id="addCompareModal" tabindex="-1" aria-labelledby="addCompareModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header border-bottom p-4">
                    <h5 class="modal-title fw-bold" id="addCompareModalLabel"><i class="bi bi-plus-circle text-primary me-2"></i>Chọn Vợt Thêm Vào So Sánh</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4" style="max-height: 450px; overflow-y: auto;">
                    <div class="row g-3">
                        <c:forEach var="p" items="${allProducts}">
                            <div class="col-md-6">
                                <div class="p-3 border rounded-3 d-flex align-items-center justify-content-between gap-3 bg-dark text-white border border-secondary border-opacity-25">
                                    <div class="d-flex align-items-center gap-3">
                                        <div style="width: 48px; height: 48px; border-radius: 8px; background: rgba(15, 23, 42, 0.95); border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; overflow: hidden;">
                                            <c:choose>
                                                <c:when test="${not empty p.anhChinh}">
                                                    <c:choose>
                                                        <c:when test="${fn:startsWith(p.anhChinh, 'http://') || fn:startsWith(p.anhChinh, 'https://')}">
                                                            <img src="${fn:escapeXml(p.anhChinh)}" alt="${fn:escapeXml(p.tenSanPham)}" style="max-width: 100%; max-height: 100%; object-fit: contain;" />
                                                        </c:when>
                                                        <c:when test="${fn:startsWith(p.anhChinh, '/')}">
                                                            <img src="${pageContext.request.contextPath}${fn:escapeXml(p.anhChinh)}" alt="${fn:escapeXml(p.tenSanPham)}" style="max-width: 100%; max-height: 100%; object-fit: contain;" />
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img src="${pageContext.request.contextPath}/${fn:escapeXml(p.anhChinh)}" alt="${fn:escapeXml(p.tenSanPham)}" style="max-width: 100%; max-height: 100%; object-fit: contain;" />
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" alt="${fn:escapeXml(p.tenSanPham)}" style="max-width: 100%; max-height: 100%; object-fit: contain;" />
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div>
                                            <div class="fw-bold text-dark small text-truncate" style="max-width: 170px;">${fn:escapeXml(p.tenSanPham)}</div>
                                            <div class="text-danger fw-semibold small"><fmt:formatNumber value="${p.gia}" type="currency" currencySymbol=" đồng" maxFractionDigits="0" /></div>
                                        </div>
                                    </div>
                                    <form action="${pageContext.request.contextPath}/compare" method="POST">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                        <input type="hidden" name="action" value="add" />
                                        <input type="hidden" name="id" value="${p.maSanPham}" />
                                        <button type="submit" class="btn btn-sm btn-primary rounded-pill px-3">
                                            + Chọn
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ============================================================
         VIP 2026 FEATURE 3: DYNAMIC TECH RADAR CHART & SPEC VIEWER
         ============================================================ -->
    <c:if test="${not empty compareList && fn:length(compareList) >= 2}">
    <div class="container-fluid container-fluid-px mb-5">
        <div class="radar-chart-card">
            <!-- Header -->
            <div class="d-flex align-items-center gap-3 mb-4">
                <div style="width:52px;height:52px;border-radius:16px;background:linear-gradient(135deg,#10b981,#059669);display:flex;align-items:center;justify-content:center;flex-shrink:0;box-shadow:0 8px 20px rgba(16,185,129,0.4);">
                    <i class="bi bi-reception-4 fs-4 text-white"></i>
                </div>
                <div>
                    <div style="font-size:0.72rem;font-weight:700;letter-spacing:2px;color:#10b981;text-transform:uppercase;">VIP 2026 TECH INTELLIGENCE</div>
                    <h2 class="mb-0 fw-black" style="font-size:1.45rem;color:#ffffff;letter-spacing:-0.5px;">Phân Tích Radar Công Nghệ</h2>
                </div>
                <div class="ms-auto d-none d-md-flex align-items-center gap-2 px-4 py-2 rounded-pill" style="background:rgba(16,185,129,0.12);border:1px solid rgba(16,185,129,0.3);">
                    <span class="pulse-dot" style="width:8px;height:8px;border-radius:50%;background:#10b981;animation:meshPulse 1.5s infinite;"></span>
                    <span style="font-size:0.78rem;font-weight:600;color:#a7f3d0;">LIVE ANALYSIS</span>
                </div>
            </div>

            <div class="row g-4 align-items-center">
                <!-- Radar Chart -->
                <div class="col-lg-5 text-center">
                    <div style="position:relative;max-width:340px;margin:0 auto;">
                        <canvas id="techRadarChart" width="340" height="340"></canvas>
                    </div>
                    <div class="d-flex justify-content-center gap-4 mt-3">
                        <c:forEach var="p" items="${compareList}" varStatus="st">
                        <div class="d-flex align-items-center gap-2">
                            <div class="${st.index == 0 ? 'radar-legend-dot-0' : 'radar-legend-dot-1'}" style="width:14px;height:14px;border-radius:3px;"></div>
                            <span style="font-size:0.8rem;color:#cbd5e1;font-weight:600;">${fn:substring(fn:escapeXml(p.tenSanPham), 0, 20)}${fn:length(p.tenSanPham) > 20 ? '...' : ''}</span>
                        </div>
                        </c:forEach>
                    </div>
                </div>

                <!-- Spec Hologram Cards -->
                <div class="col-lg-7">
                    <div class="row g-3">
                        <c:forEach var="p" items="${compareList}" varStatus="st">
                        <div class="col-12">
                            <div class="spec-hologram-card">
                                <div class="d-flex align-items-center gap-3 mb-3">
                                    <div class="${st.index == 0 ? 'spec-dot-0' : 'spec-dot-1'}" style="width:10px;height:10px;border-radius:50%;"></div>
                                    <span class="fw-bold" style="color:#ffffff;font-size:0.95rem;">${fn:escapeXml(p.tenSanPham)}</span>
                                    <span class="ms-auto badge rounded-pill ${st.index == 0 ? 'spec-badge-0' : 'spec-badge-1'}" style="font-size:0.72rem;letter-spacing:0.5px;">#${st.index + 1} COMPETITOR</span>
                                </div>
                                <div class="row g-2">
                                    <div class="col-6 col-md-3">
                                        <div style="background:rgba(15,23,42,0.7);border-radius:12px;padding:12px;text-align:center;">
                                            <div style="font-size:0.65rem;color:#64748b;text-transform:uppercase;letter-spacing:1px;margin-bottom:4px;">Giá</div>
                                            <div style="font-size:0.85rem;font-weight:800;color:#fbbf24;">
                                                <fmt:formatNumber value="${p.gia}" type="number" groupingUsed="true"/> đồng
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-6 col-md-3">
                                        <div style="background:rgba(15,23,42,0.7);border-radius:12px;padding:12px;text-align:center;">
                                            <div style="font-size:0.65rem;color:#64748b;text-transform:uppercase;letter-spacing:1px;margin-bottom:4px;">Tồn kho</div>
                                            <div class="${p.soLuong > 0 ? 'stock-in' : 'stock-out'}" style="font-size:0.9rem;font-weight:800;">
                                                <c:choose>
                                                    <c:when test="${p.soLuong > 0}">${p.soLuong}</c:when>
                                                    <c:otherwise>Hết</c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-6 col-md-3">
                                        <div style="background:rgba(15,23,42,0.7);border-radius:12px;padding:12px;text-align:center;">
                                            <div style="font-size:0.65rem;color:#64748b;text-transform:uppercase;letter-spacing:1px;margin-bottom:4px;">Trọng lượng</div>
                                            <div style="font-size:0.9rem;font-weight:800;color:#a5b4fc;">
                                                ${not empty p.trongLuong ? p.trongLuong : '—'}
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-6 col-md-3">
                                        <div style="background:rgba(15,23,42,0.7);border-radius:12px;padding:12px;text-align:center;">
                                            <div style="font-size:0.65rem;color:#64748b;text-transform:uppercase;letter-spacing:1px;margin-bottom:4px;">Thương hiệu</div>
                                            <div style="font-size:0.82rem;font-weight:700;color:#e2e8f0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">
                                                ${not empty p.thuongHieu ? fn:escapeXml(p.thuongHieu) : '—'}
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        </c:forEach>
                    </div>

                    <!-- Balance Meter -->
                    <div class="mt-4">
                        <div class="d-flex justify-content-between mb-1">
                            <span style="font-size:0.78rem;font-weight:600;color:#64748b;text-transform:uppercase;letter-spacing:1px;">Điểm Giá / Hiệu Suất</span>
                            <span style="font-size:0.78rem;color:#a5b4fc;">Score Index</span>
                        </div>
                        <div class="balance-meter-track">
                            <div class="balance-meter-pearl" id="balancePearl" style="left:50%;"></div>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span style="font-size:0.72rem;color:#3b82f6;">Giá trị</span>
                            <span style="font-size:0.72rem;color:#10b981;">Cân bằng</span>
                            <span style="font-size:0.72rem;color:#ef4444;">Premium</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </c:if>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
    <%-- Data island: render product array as JSON for JS to consume without EL-in-script errors --%>
    <script type="application/json" id="radarData">
        [<c:forEach var="p" items="${compareList}" varStatus="st"><c:if test="${!st.first}">,</c:if>{"name":"${fn:escapeXml(p.tenSanPham)}","price":<c:choose><c:when test="${p.gia != null}">${p.gia}</c:when><c:otherwise>0</c:otherwise></c:choose>,"stock":<c:choose><c:when test="${p.soLuong != null}">${p.soLuong}</c:when><c:otherwise>0</c:otherwise></c:choose>}</c:forEach>]
    </script>
    <script>
    (function() {
        var canvas = document.getElementById('techRadarChart');
        if (!canvas) return;

        // Read product data from the JSON data island (no EL/JSP in script blocks)
        var dataEl = document.getElementById('radarData');
        if (!dataEl) return;
        var products;
        try { products = JSON.parse(dataEl.textContent || dataEl.innerText); }
        catch (e) { return; }
        if (!products || products.length < 2) return;

        // Compute normalized scores (0–100) relative to max price in list
        var maxPrice = Math.max.apply(null, products.map(function(p) { return p.price; }));
        function score(p) {
            var priceScore   = maxPrice > 0 ? Math.round((p.price / maxPrice) * 100) : 50;
            var stockScore   = Math.min(Math.round((p.stock / 50) * 100), 100);
            var valueScore   = 100 - Math.round((p.price / (maxPrice + 1)) * 60);
            var powerScore   = Math.round(priceScore * 0.9);
            var controlScore = Math.round((100 - priceScore) * 0.8 + 20);
            return [priceScore, stockScore, valueScore, powerScore, controlScore];
        }

        var colors = ['rgba(16,185,129,0.7)', 'rgba(56,189,248,0.7)', 'rgba(245,158,11,0.7)'];
        var fills  = ['rgba(16,185,129,0.18)', 'rgba(56,189,248,0.18)', 'rgba(245,158,11,0.18)'];

        var datasets = products.slice(0, 3).map(function(p, i) {
            return {
                label: p.name.length > 22 ? p.name.substring(0, 22) + '\u2026' : p.name,
                data: score(p),
                borderColor: colors[i],
                backgroundColor: fills[i],
                borderWidth: 2.5,
                pointBackgroundColor: colors[i],
                pointRadius: 5,
                pointHoverRadius: 8
            };
        });

        new Chart(canvas, {
            type: 'radar',
            data: {
                labels: ['Gi\u00e1 Tr\u1ecb', 'T\u1ed3n Kho', 'Ti\u1ebft Ki\u1ec7m', 'S\u1ee9c M\u1ea1nh', 'Ki\u1ec3m So\u00e1t'],
                datasets: datasets
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                scales: {
                    r: {
                        min: 0, max: 100,
                        ticks: { display: false, stepSize: 20 },
                        grid:        { color: 'rgba(255,255,255,0.07)' },
                        angleLines:  { color: 'rgba(255,255,255,0.07)' },
                        pointLabels: {
                            color: '#94a3b8',
                            font: { size: 12, weight: '600', family: "'Inter', sans-serif" }
                        }
                    }
                },
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        backgroundColor: '#0f172a',
                        borderColor: 'rgba(16,185,129,0.3)',
                        borderWidth: 1,
                        titleColor: '#a7f3d0',
                        bodyColor: '#e2e8f0',
                        padding: 12
                    }
                }
            }
        });

        // Balance pearl animation
        var pearl = document.getElementById('balancePearl');
        if (pearl && products.length >= 2) {
            var avgPrice = products.reduce(function(s, p) { return s + p.price; }, 0) / products.length;
            var pct = Math.min(Math.max(Math.round((avgPrice / (maxPrice + 1)) * 100), 5), 95);
            setTimeout(function() { pearl.style.left = pct + '%'; }, 400);
        }
    })();
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
