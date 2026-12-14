<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Lịch Sử Đơn Hàng &amp; Hóa Đơn - Cyber V2 VIP | Badminton Shop</title>
                    <link rel="icon" type="image/svg+xml"
                        href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">

                    <!-- Fonts & Bootstrap 5.3 -->
                    <link rel="preconnect" href="https://fonts.googleapis.com">
                    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                    <link
                        href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=JetBrains+Mono:wght@400;600;700&display=swap"
                        rel="stylesheet">
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">

                    <style>
                        html,
                        body {
                            overflow-x: hidden !important;
                        }

                        .cyber-glass-panel {
                            background: rgba(11, 18, 33, 0.85);
                            border-radius: 1.25rem;
                            border: 1px solid rgba(56, 189, 248, 0.2);
                            box-shadow: 0 10px 30px -5px rgba(0, 0, 0, 0.5);
                            backdrop-filter: blur(16px);
                            transition: all 0.3s ease;
                        }

                        .cyber-glass-panel:hover {
                            box-shadow: 0 15px 35px -5px rgba(56, 189, 248, 0.15);
                            border-color: rgba(56, 189, 248, 0.35);
                        }

                        .cyber-table {
                            border-collapse: separate;
                            border-spacing: 0;
                            width: 100%;
                        }

                        .cyber-table thead th {
                            font-size: 0.8rem;
                            text-transform: uppercase;
                            letter-spacing: 0.04em;
                            color: #94a3b8;
                            font-weight: 700;
                            border-bottom: 2px solid rgba(255, 255, 255, 0.1);
                            background-color: rgba(15, 23, 42, 0.95);
                        }

                        .cyber-table tbody tr {
                            transition: all 0.2s ease;
                            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
                        }

                        .cyber-table tbody tr:hover {
                            background-color: rgba(56, 189, 248, 0.04) !important;
                        }

                        .cyber-search-box {
                            position: relative;
                            display: flex;
                            align-items: center;
                            background: rgba(15, 23, 42, 0.8);
                            border: 1.5px solid rgba(56, 189, 248, 0.3);
                            border-radius: 12px;
                            padding: 4px 12px;
                            transition: all 0.25s ease;
                        }

                        .cyber-search-box:focus-within {
                            border-color: #38bdf8;
                            background: rgba(15, 23, 42, 0.95);
                            box-shadow: 0 0 12px rgba(56, 189, 248, 0.25);
                        }

                        .cyber-search-box input {
                            border: none;
                            background: transparent;
                            outline: none;
                            width: 100%;
                            padding: 8px 10px;
                            font-size: 0.92rem;
                            color: #ffffff;
                        }

                        /* Product Warranty Card inside Modal V2 */
                        .modal-product-card-v2 {
                            background: rgba(15, 23, 42, 0.9);
                            border: 1px solid rgba(56, 189, 248, 0.25);
                            border-radius: 16px;
                            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.4);
                            transition: transform 0.2s ease, border-color 0.2s ease;
                        }

                        .modal-product-card-v2:hover {
                            border-color: #38bdf8;
                        }

                        .modal-product-img-box-v2 {
                            width: 86px;
                            height: 86px;
                            background: #ffffff;
                            border: 1px solid rgba(56, 189, 248, 0.3);
                            border-radius: 12px;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            padding: 4px;
                        }

                        .modal-product-img-box-v2 img {
                            max-height: 78px;
                            max-width: 78px;
                            object-fit: contain;
                        }

                        .dual-code-container-v2 {
                            background: rgba(0, 0, 0, 0.3);
                            border: 1px solid rgba(255, 255, 255, 0.08);
                            border-radius: 12px;
                            padding: 12px 14px;
                        }

                        .code-box-clean-v2 {
                            background: rgba(15, 23, 42, 0.9);
                            border: 1px solid rgba(56, 189, 248, 0.3);
                            border-radius: 8px;
                            padding: 6px 12px;
                            display: flex;
                            align-items: center;
                            justify-content: space-between;
                        }

                        #copyToast {
                            position: fixed;
                            bottom: 30px;
                            right: 30px;
                            background: #0f172a;
                            border: 1px solid #38bdf8;
                            color: #ffffff;
                            padding: 12px 24px;
                            border-radius: 12px;
                            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.5);
                            font-size: 0.88rem;
                            font-weight: 600;
                            z-index: 99999;
                            display: none;
                        }
                    </style>
                </head>

                <body class="cyber-body">

                    <!-- Header Navigation V2 -->
                    <jsp:include page="/views/layout/header_v2.jsp" />

                    <c:set var="u" value="${not empty currentUser ? currentUser : sessionScope.user}" />

                    <div class="container-fluid container-fluid-px mt-4 mb-5"
                        style="padding-left: clamp(1rem, 3vw, 2.5rem) !important; padding-right: clamp(1rem, 3vw, 2.5rem) !important; padding-bottom: 7rem !important; overflow-x: hidden;">
                        <!-- Top Breadcrumbs & Version Switcher Capsule -->
                        <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                            <div>
                                <nav aria-label="breadcrumb">
                                    <ol class="breadcrumb bg-transparent p-0 mb-1">
                                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home"
                                                class="text-decoration-none text-muted"><i
                                                    class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profile"
                                                class="text-decoration-none text-muted">Tài khoản</a></li>
                                        <li class="breadcrumb-item active text-cyan fw-semibold" aria-current="page">
                                            Lịch Sử Đơn Hàng &amp; Hóa Đơn</li>
                                    </ol>
                                </nav>
                                <div class="d-flex align-items-center gap-2 mb-2 flex-wrap">
                                    <span
                                        class="badge bg-dark border border-secondary border-opacity-40 text-muted py-1 px-2.5 font-monospace">
                                        ID: #KH -
                                        <c:out value="${u.maNguoiDung}" />
                                    </span>
                                </div>
                                <h3 class="fw-bold mb-0 text-white">Lịch Sử Đơn Hàng &amp; Hóa Đơn</h3>
                                <p class="text-muted mb-0 small">Theo dõi chi tiết các đơn mua thực tế từ CSDL SQL, hóa
                                    đơn điện tử VAT và quản lý hồ sơ bảo hành Serial Laser từng cây vợt</p>
                            </div>
                        </div>

                        <div class="row g-4">
                            <!-- CỘT TRÁI: SIDEBAR VIP V2 ĐỒNG BỘ 100% -->
                            <div class="col-lg-4 col-xl-3" style="max-width: 320px;">
                                <jsp:include page="/views/layout/account_sidebar_v2.jsp" />
                            </div>

                            <!-- CỘT PHẢI: ĐƠN HÀNG & HÓA ĐƠN DUY NHẤT -->
                            <div class="col-lg-8 col-xl-9">

                                <!-- Khung Nhập Mã Serial Khắc Laser / Mã Đơn Hàng Tra Cứu Tự Động -->
                                <div class="cyber-glass-panel p-4 mb-4"
                                    style="border-radius: 1.5rem; border: 1px solid rgba(56, 189, 248, 0.3);">
                                    <div class="row g-3 align-items-center">
                                        <div class="col-md-7">
                                            <label
                                                class="form-label text-white fw-bold mb-2 d-flex align-items-center gap-2">
                                                <i class="bi bi-upc-scan text-cyan fs-5"></i> Tra cứu Mã Serial hoặc Mã
                                                Đơn Hàng:
                                            </label>
                                            <div class="cyber-search-box w-100"
                                                style="border-radius: 1rem; padding: 4px 14px; background: rgba(15, 23, 42, 0.85); border: 1.5px solid rgba(56, 189, 248, 0.35);">
                                                <i class="bi bi-search text-cyan fs-5"></i>
                                                <input type="text" id="serialSearchInput"
                                                    placeholder="VD: APAC595, BH1014, DH1..."
                                                    value="${fn:escapeXml(lookupQuery)}"
                                                    style="font-size: 0.92rem; padding: 10px 12px; color: #ffffff;">
                                                <button type="button" class="btn btn-sm text-muted border-0 px-2"
                                                    onclick="clearSerialSearch()" title="Xóa tìm kiếm">
                                                    <i class="bi bi-x-circle"></i>
                                                </button>
                                            </div>
                                        </div>
                                        <div
                                            class="col-md-5 d-flex gap-2 align-items-end justify-content-md-end flex-wrap">
                                            <button type="button"
                                                class="btn btn-outline-cyan px-4 py-2.5 rounded-2xl whitespace-nowrap flex-shrink-0 fw-bold d-inline-flex align-items-center justify-content-center gap-2 shadow-md eff-btn-shimmer"
                                                onclick="filterBySerial()"
                                                style="border-radius: 1rem; font-size: 0.85rem; padding: 11px 20px;">
                                                <i class="bi bi-search"></i> <span>Tra Cứu Nhanh</span>
                                            </button>
                                            <a href="${pageContext.request.contextPath}/warranty/claim"
                                                class="btn btn-dark border border-secondary border-opacity-50 text-white-50 px-4 py-2.5 rounded-2xl whitespace-nowrap flex-shrink-0 fw-semibold d-inline-flex align-items-center justify-content-center gap-1.5 shadow-sm"
                                                style="border-radius: 1rem; font-size: 0.85rem; padding: 11px 18px;">
                                                <i class="bi bi-shield-fill-check text-cyan"></i> <span>Đến Form Bảo
                                                    Hành</span>
                                            </a>
                                        </div>
                                    </div>
                                </div>

                                <!-- BẢNG ĐƠN HÀNG & HÓA ĐƠN RESPONSIVE TRÁNH TRÀN MÉP PHẢI (CHỐNG MẤT VIỀN) -->
                                <div class="w-full overflow-x-auto rounded-3xl border border-secondary border-opacity-30 shadow-xl p-2 mb-4"
                                    style="border-radius: 1.5rem; background: rgba(11, 18, 33, 0.95); backdrop-filter: blur(16px); border: 1px solid rgba(56, 189, 248, 0.25);">
                                    <div class="p-3 border-bottom d-flex justify-content-between align-items-center flex-wrap gap-3"
                                        style="border-color: rgba(255, 255, 255, 0.08) !important;">
                                        <div>
                                            <h4 class="mb-1 fw-bold text-white"><i
                                                    class="bi bi-bag-check-fill me-2 text-cyan"></i>Đơn Hàng &amp; Hóa
                                                Đơn (${fn:length(orders)})</h4>
                                            <p class="text-muted mb-0 small">Danh sách đơn mua thực tế từ CSDL. Hình ảnh
                                                chi tiết từng cây vợt xem tại cột <strong>Bảo Hành Serial Laser</strong>
                                            </p>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <span
                                                class="badge bg-dark border border-info border-opacity-40 text-cyan px-3 py-1.5 rounded-pill fw-bold">
                                                <i class="bi bi-shield-check me-1"></i>Bảo Hành Serial Laser Tích Hợp
                                            </span>
                                        </div>
                                    </div>

                                    <c:choose>
                                        <c:when test="${empty orders}">
                                            <div class="text-center py-5 my-4">
                                                <div class="mb-3 text-muted opacity-50" style="font-size: 4rem;">
                                                    <i class="bi bi-basket3"></i>
                                                </div>
                                                <h5 class="fw-bold mb-2 text-white">Chưa có đơn hàng nào</h5>
                                                <p class="text-muted mb-4 small">Khám phá ngay các mẫu vợt và phụ kiện
                                                    cầu lông chính hãng từ cửa hàng.</p>
                                                <a href="${pageContext.request.contextPath}/products"
                                                    class="btn btn-outline-cyan px-4 py-2.5 fw-semibold shadow-sm">
                                                    <i class="bi bi-cart-plus me-2"></i>Khám Phá Sản Phẩm
                                                </a>
                                            </div>
                                        </c:when>

                                        <c:otherwise>
                                            <div class="table-responsive">
                                                <table
                                                    class="w-full min-w-[1000px] text-left border-collapse cyber-table mb-0 align-middle"
                                                    id="classicOrdersTable" style="min-width: 1000px; width: 100%;">
                                                    <thead>
                                                        <tr>
                                                            <th class="ps-4 text-center py-3.5" style="width: 120px;">MÃ
                                                                ĐƠN</th>
                                                            <th class="py-3.5 px-3" style="min-width: 290px;">SẢN PHẨM
                                                                &amp; SỐ LƯỢNG</th>
                                                            <th class="text-center py-3.5" style="width: 130px;">NGÀY
                                                                ĐẶT</th>
                                                            <th class="text-end py-3.5 px-3" style="width: 150px;">TỔNG
                                                                TIỀN</th>
                                                            <th class="text-center py-3.5 px-3" style="width: 130px;">
                                                                TRẠNG THÁI</th>
                                                            <th class="text-center py-3.5 px-3" style="width: 140px;">
                                                                THAO TÁC</th>
                                                            <th class="pe-4 text-center py-3.5 px-3"
                                                                style="min-width: 210px;">BẢO HÀNH SERIAL LASER</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach var="order" items="${orders}">
                                                            <c:set var="matchedItem" value="" />
                                                            <c:forEach var="chk" items="${flatPurchasedItems}">
                                                                <c:if
                                                                    test="${empty matchedItem and chk.maDonHang == order.maDonHang}">
                                                                    <c:set var="matchedItem" value="${chk}" />
                                                                </c:if>
                                                            </c:forEach>
                                                            <c:set var="orderWarrantyList"
                                                                value="${orderWarrantiesMap[order.maDonHang]}" />
                                                            <c:set var="orderItemCount"
                                                                value="${fn:length(orderWarrantyList) > 0 ? fn:length(orderWarrantyList) : (fn:length(orderDetailsMap[order.maDonHang]) > 0 ? fn:length(orderDetailsMap[order.maDonHang]) : 1)}" />

                                                            <c:set var="firstImg"
                                                                value="${pageContext.request.contextPath}/assets/img/products/default.jpg" />
                                                            <c:choose>
                                                                <c:when
                                                                    test="${not empty orderWarrantyList and fn:length(orderWarrantyList) > 0 and not empty orderWarrantyList[0].anhSanPham}">
                                                                    <c:set var="rawImg"
                                                                        value="${orderWarrantyList[0].anhSanPham}" />
                                                                    <c:set var="firstImg"
                                                                        value="${fn:startsWith(rawImg, 'http') ? rawImg : pageContext.request.contextPath.concat('/').concat(rawImg)}" />
                                                                </c:when>
                                                                <c:when
                                                                    test="${not empty matchedItem and not empty matchedItem.anhSanPham}">
                                                                    <c:set var="rawImg"
                                                                        value="${matchedItem.anhSanPham}" />
                                                                    <c:set var="firstImg"
                                                                        value="${fn:startsWith(rawImg, 'http') ? rawImg : pageContext.request.contextPath.concat('/').concat(rawImg)}" />
                                                                </c:when>
                                                            </c:choose>

                                                            <tr class="classic-order-row"
                                                                data-order-code="DH${order.maDonHang}"
                                                                data-order-num="${order.maDonHang}">
                                                                <!-- 1. MÃ ĐƠN: Badge bo góc rounded-xl font-mono font-bold text-xs bg-dark text-cyan -->
                                                                <td class="ps-4 text-center py-3.5">
                                                                    <span
                                                                        class="badge bg-dark text-cyan border border-info border-opacity-50 px-3 py-1.5 rounded-xl font-mono font-bold text-xs d-inline-flex align-items-center gap-1 shadow-xs"
                                                                        style="cursor:pointer; background: rgba(15, 23, 42, 0.95); color: #00f5ff !important;"
                                                                        onclick="copyToClipboard('#DH${order.maDonHang}')"
                                                                        title="Sao chép mã đơn">
                                                                        #DH${order.maDonHang} <i
                                                                            class="bi bi-clipboard text-muted ms-1"
                                                                            style="font-size:0.75rem;"></i>
                                                                    </span>
                                                                </td>

                                                                <!-- 2. SẢN PHẨM & SỐ LƯỢNG: Đã bỏ cột hình ảnh (xem ảnh chi tiết trong cột Bảo Hành Laser) -->
                                                                <td class="py-3 px-3">
                                                                    <div class="min-w-0" style="max-width: 320px;">
                                                                        <div class="fw-bold text-white text-sm mb-1.5 text-truncate"
                                                                            title="${fn:escapeXml(matchedItem.tenSanPham)}">
                                                                            <c:choose>
                                                                                <c:when test="${not empty matchedItem}">
                                                                                    ${fn:escapeXml(matchedItem.tenSanPham)}
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    Đơn hàng #${order.maDonHang}
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                            <c:if test="${orderItemCount > 1}">
                                                                                <span
                                                                                    class="badge bg-dark text-info border border-secondary border-opacity-40 font-mono ms-1"
                                                                                    style="font-size: 0.72rem; color: #38bdf8 !important;">+
                                                                                    ${orderItemCount - 1} sản phẩm
                                                                                    khác</span>
                                                                            </c:if>
                                                                        </div>
                                                                        <div
                                                                            class="d-flex align-items-center gap-1.5 flex-wrap">
                                                                            <span
                                                                                class="badge bg-dark border border-secondary border-opacity-50 text-cyan font-mono"
                                                                                style="font-size: 0.72rem; color: #00f5ff !important;">
                                                                                <i
                                                                                    class="bi bi-box-seam me-1 text-secondary"></i>Tổng:
                                                                                ${orderItemCount} Sản Phẩm
                                                                            </span>
                                                                            <span
                                                                                class="badge bg-dark border border-secondary border-opacity-40 text-white-50 font-mono"
                                                                                style="font-size: 0.72rem;">
                                                                                <i
                                                                                    class="bi bi-credit-card me-1 text-cyan"></i>${not
                                                                                empty order.phuongThucThanhToan ?
                                                                                order.phuongThucThanhToan : 'BANKING'}
                                                                            </span>
                                                                        </div>
                                                                    </div>
                                                                </td>

                                                                <!-- 3. NGÀY ĐẶT: Ngày và giờ xếp ngay ngắn 2 dòng (text-xs text-slate-500 font-medium) -->
                                                                <td class="text-center py-3.5">
                                                                    <div
                                                                        class="fw-semibold text-white font-monospace text-xs">
                                                                        ${order.ngayDatFormatted}
                                                                    </div>
                                                                    <div
                                                                        class="text-muted font-monospace text-xs mt-0.5">
                                                                        ${order.gioDatFormatted}
                                                                    </div>
                                                                </td>

                                                                <!-- 4. TỔNG TIỀN: whitespace-nowrap font-extrabold text-base text-slate-900, "3.300.000 đồng" -->
                                                                <td
                                                                    class="text-end py-3.5 px-3 whitespace-nowrap text-nowrap">
                                                                    <span
                                                                        class="whitespace-nowrap font-extrabold text-base text-white font-mono">
                                                                        <fmt:formatNumber value="${order.tongTien}"
                                                                            type="number" groupingUsed="true" /> đ
                                                                    </span>
                                                                </td>

                                                                <!-- 5. TRẠNG THÁI: Badge pill-box kính mờ màu xanh ngọc -->
                                                                <td class="text-center py-3.5 px-3">
                                                                    <c:choose>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Hoàn thành'}">
                                                                            <span
                                                                                class="badge bg-success-subtle text-success border border-success-subtle py-1 px-3 rounded-pill fw-semibold text-xs"><i
                                                                                    class="bi bi-check2-all me-1"></i>Hoàn
                                                                                Thành</span>
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Đang giao hàng'}">
                                                                            <span
                                                                                class="badge bg-primary-subtle text-primary border border-primary-subtle py-1 px-3 rounded-pill fw-semibold text-xs"><i
                                                                                    class="bi bi-truck me-1"></i>Đang
                                                                                Giao</span>
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Đang xử lý'}">
                                                                            <span
                                                                                class="badge bg-info-subtle text-info border border-info-subtle py-1 px-3 rounded-pill fw-semibold text-xs"><i
                                                                                    class="bi bi-gear-wide-connected me-1"></i>Đang
                                                                                Xử Lý</span>
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Đã hủy'}">
                                                                            <span
                                                                                class="badge bg-danger-subtle text-danger border border-danger-subtle py-1 px-3 rounded-pill fw-semibold text-xs"><i
                                                                                    class="bi bi-x-circle me-1"></i>Đã
                                                                                Hủy</span>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <span
                                                                                class="badge bg-warning-subtle text-warning border border-warning-subtle py-1 px-3 rounded-pill fw-semibold text-xs"><i
                                                                                    class="bi bi-clock-history me-1"></i>${order.trangThaiDonHang}</span>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>

                                                                <!-- 6. THAO TÁC: Action Button sang trọng gom gọn icon hóa đơn và chữ "Chi tiết ➔" -->
                                                                <td class="text-center py-3.5 px-3">
                                                                    <div
                                                                        class="d-inline-flex gap-1.5 align-items-center justify-content-center">
                                                                        <a href="${pageContext.request.contextPath}/order/invoice?id=${order.maDonHang}"
                                                                            class="btn btn-sm border border-secondary border-opacity-40 bg-dark hover:bg-slate-800 d-inline-flex align-items-center justify-content-center text-cyan rounded-lg p-0"
                                                                            style="width: 32px; height: 32px;"
                                                                            title="Xem Hóa Đơn VAT">
                                                                            <i class="bi bi-receipt fs-6"></i>
                                                                        </a>
                                                                        <a href="${pageContext.request.contextPath}/order-detail?id=${order.maDonHang}"
                                                                            class="btn btn-sm text-white font-medium text-xs px-3.5 py-2 rounded-xl border border-cyan border-opacity-40 bg-dark hover:bg-cyan-900 transition-all shadow-sm d-inline-flex align-items-center gap-1 text-nowrap"
                                                                            title="Xem Chi Tiết Đơn Hàng">
                                                                            <span>Chi tiết</span> <i
                                                                                class="bi bi-arrow-right"></i>
                                                                        </a>
                                                                    </div>
                                                                </td>

                                                                <!-- 7. BẢO HÀNH SERIAL LASER: Nút "Bảo Hành Laser (2 SP)" với gradient cyan/emerald nổi bật -->
                                                                <td class="pe-4 text-center py-3.5 px-3">
                                                                    <button type="button"
                                                                        class="btn btn-sm text-white font-bold text-xs px-4 py-2 rounded-xl shadow-md transition-all d-inline-flex align-items-center gap-1.5 eff-btn-shimmer text-nowrap"
                                                                        style="background: linear-gradient(to right, #0284c7, #0d9488); border: none; box-shadow: 0 4px 14px rgba(6, 182, 212, 0.3);"
                                                                        data-bs-toggle="modal"
                                                                        data-bs-target="#v2OrderWarrantyModal_${order.maDonHang}"
                                                                        title="Bấm để xem toàn bộ thông tin sản phẩm và mã bảo hành laser của đơn hàng này">
                                                                        <i
                                                                            class="bi bi-shield-check text-cyan fs-6"></i>
                                                                        <span>Bảo Hành Laser (${orderItemCount}
                                                                            SP)</span>
                                                                    </button>
                                                                </td>
                                                            </tr>

                                                            <!-- MODAL XEM TOÀN BỘ THÔNG TIN SẢN PHẨM & 2 MÃ BẢO HÀNH CHO ĐƠN HÀNG NÀY (GIỮ NGUYÊN HÌNH ẢNH SẢN PHẨM Ở ĐÂY) -->
                                                            <div class="modal fade"
                                                                id="v2OrderWarrantyModal_${order.maDonHang}"
                                                                tabindex="-1" aria-hidden="true">
                                                                <div
                                                                    class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
                                                                    <div class="modal-content border-0 shadow-lg"
                                                                        style="border-radius: 20px; background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.35) !important;">
                                                                        <div class="modal-header text-white"
                                                                            style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border-top-left-radius: 20px; border-top-right-radius: 20px;">
                                                                            <div
                                                                                class="d-flex align-items-center gap-2">
                                                                                <i
                                                                                    class="bi bi-shield-lock-fill fs-4 text-warning"></i>
                                                                                <div>
                                                                                    <h5
                                                                                        class="modal-title fw-bold mb-0">
                                                                                        Hồ Sơ Bảo Hành Serial Laser -
                                                                                        Đơn Hàng #DH${order.maDonHang}
                                                                                    </h5>
                                                                                    <span class="small opacity-80"
                                                                                        style="font-size: 0.78rem;">Mã
                                                                                        Serial Khắc Laser Nón Vợt &amp;
                                                                                        Mã Bảo Hành Sản Phẩm Chính
                                                                                        Hãng</span>
                                                                                </div>
                                                                            </div>
                                                                            <button type="button"
                                                                                class="btn-close btn-close-white"
                                                                                data-bs-dismiss="modal"
                                                                                aria-label="Close"></button>
                                                                        </div>
                                                                        <div class="modal-body p-4 text-white"
                                                                            style="background: #090d16;">
                                                                            <!-- Dải tóm tắt đơn hàng -->
                                                                            <div class="mb-3 d-flex justify-content-between align-items-center flex-wrap gap-2 p-3 rounded-3"
                                                                                style="background: rgba(255, 255, 255, 0.03); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                                <div>
                                                                                    <span
                                                                                        class="text-white-50 small">Khách
                                                                                        hàng:</span> <strong
                                                                                        class="text-white">${fn:escapeXml(u.hoTen)}</strong>
                                                                                    <span
                                                                                        class="mx-2 text-white-50">|</span>
                                                                                    <span
                                                                                        class="text-white-50 small">Ngày
                                                                                        đặt:</span> <strong
                                                                                        class="text-cyan font-monospace">
                                                                                        ${order.ngayDatFormatted}
                                                                                        ${order.gioDatFormatted}
                                                                                    </strong>
                                                                                </div>
                                                                                <div>
                                                                                    <span class="badge font-monospace"
                                                                                        style="background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4);">Đơn
                                                                                        Hàng
                                                                                        #DH${order.maDonHang}</span>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Danh sách sản phẩm của đơn hàng (Hiển thị đầy đủ hình ảnh sản phẩm) -->
                                                                            <div class="d-flex flex-column gap-3">
                                                                                <c:choose>
                                                                                    <c:when
                                                                                        test="${not empty orderWarrantyList}">
                                                                                        <c:forEach var="w"
                                                                                            items="${orderWarrantyList}">
                                                                                            <c:set var="wImg"
                                                                                                value="${not empty w.anhSanPham ? (fn:startsWith(w.anhSanPham, 'http') ? w.anhSanPham : pageContext.request.contextPath.concat('/').concat(w.anhSanPham)) : pageContext.request.contextPath.concat('/assets/img/products/default.jpg')}" />
                                                                                            <div
                                                                                                class="modal-product-card-v2 p-3">
                                                                                                <div
                                                                                                    class="row g-3 align-items-center">
                                                                                                    <!-- Hình Ảnh Sản Phẩm (Giữ bên trong hồ sơ bảo hành) -->
                                                                                                    <div
                                                                                                        class="col-sm-auto text-center">
                                                                                                        <div
                                                                                                            class="modal-product-img-box-v2">
                                                                                                            <img src="${wImg}"
                                                                                                                alt="Hình Ảnh - ${fn:escapeXml(w.tenSanPham)}"
                                                                                                                onerror="this.src='${pageContext.request.contextPath}/assets/img/products/default.jpg'" />
                                                                                                        </div>
                                                                                                        <span
                                                                                                            class="visually-hidden">Hình
                                                                                                            Ảnh</span>
                                                                                                    </div>
                                                                                                    <!-- Tên Sản Phẩm, Số Lượng, Đơn Giá -->
                                                                                                    <div class="col-sm">
                                                                                                        <div
                                                                                                            class="d-flex align-items-center gap-2 mb-1">
                                                                                                            <span
                                                                                                                class="badge py-0.5 px-2 font-monospace"
                                                                                                                style="font-size: 0.7rem; background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.35);">${not
                                                                                                                empty
                                                                                                                w.thuongHieu
                                                                                                                ?
                                                                                                                w.thuongHieu
                                                                                                                : 'Chính
                                                                                                                Hãng'}</span>
                                                                                                            <span
                                                                                                                class="text-white-50 small">Mã
                                                                                                                SP:
                                                                                                                #${w.maSanPham
                                                                                                                > 0 ?
                                                                                                                w.maSanPham
                                                                                                                :
                                                                                                                1}</span>
                                                                                                        </div>
                                                                                                        <h6
                                                                                                            class="fw-bold text-white mb-1">
                                                                                                            ${fn:escapeXml(w.tenSanPham)}
                                                                                                        </h6>
                                                                                                        <span
                                                                                                            class="visually-hidden">Tên
                                                                                                            Sản
                                                                                                            Phẩm</span>
                                                                                                        <div
                                                                                                            class="d-flex flex-wrap gap-2 text-white-50 small">
                                                                                                            <span>Số
                                                                                                                Lượng:
                                                                                                                <strong
                                                                                                                    class="text-white">1</strong></span>
                                                                                                            <span>&bull;</span>
                                                                                                            <span>Đơn
                                                                                                                Giá:
                                                                                                                <strong
                                                                                                                    class="text-danger font-monospace">
                                                                                                                    <fmt:formatNumber
                                                                                                                        value="${w.donGia}"
                                                                                                                        type="number"
                                                                                                                        groupingUsed="true" />
                                                                                                                    đồng
                                                                                                                </strong></span>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                    <!-- Thời Hạn BH & Số Ngày Còn Lại -->
                                                                                                    <div
                                                                                                        class="col-sm-auto text-sm-end">
                                                                                                        <div
                                                                                                            class="mb-1">
                                                                                                            <c:choose>
                                                                                                                <c:when
                                                                                                                    test="${w.soNgayConLai > 0}">
                                                                                                                    <span
                                                                                                                        class="badge bg-success bg-opacity-20 text-success border border-success border-opacity-30 px-2.5 py-1 rounded-pill fw-bold"
                                                                                                                        style="font-size: 0.78rem;">
                                                                                                                        <i
                                                                                                                            class="bi bi-clock-history me-1"></i>${w.thoiHanConLaiText}
                                                                                                                    </span>
                                                                                                                </c:when>
                                                                                                                <c:otherwise>
                                                                                                                    <span
                                                                                                                        class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1 rounded-pill fw-bold"
                                                                                                                        style="font-size: 0.78rem;">
                                                                                                                        <i
                                                                                                                            class="bi bi-x-circle me-1"></i>Đã
                                                                                                                        hết
                                                                                                                        hạn
                                                                                                                        bảo
                                                                                                                        hành
                                                                                                                    </span>
                                                                                                                </c:otherwise>
                                                                                                            </c:choose>
                                                                                                        </div>
                                                                                                        <div class="small text-white-50 font-monospace"
                                                                                                            style="font-size: 0.75rem;">
                                                                                                            Thời Hạn BH:
                                                                                                            Đến
                                                                                                            ${w.ngayHetHanFormatted}
                                                                                                            (${w.thoiHanThang
                                                                                                            > 0 ?
                                                                                                            w.thoiHanThang
                                                                                                            : 12} Tháng)
                                                                                                        </div>
                                                                                                    </div>
                                                                                                </div>

                                                                                                <!-- 2 MÃ BẢO HÀNH ĐỘC BẢN: MÃ TRA CỨU SERIAL VÀ MÃ BẢO HÀNH SẢN PHẨM -->
                                                                                                <div class="mt-3 pt-3"
                                                                                                    style="border-top: 1px solid rgba(255, 255, 255, 0.08);">
                                                                                                    <div
                                                                                                        class="dual-code-container-v2">
                                                                                                        <div
                                                                                                            class="row g-2">
                                                                                                            <div
                                                                                                                class="col-md-6">
                                                                                                                <label
                                                                                                                    class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1"
                                                                                                                    style="font-size: 0.72rem;">
                                                                                                                    <i
                                                                                                                        class="bi bi-qr-code text-cyan"></i>
                                                                                                                    1.
                                                                                                                    MÃ
                                                                                                                    TRA
                                                                                                                    CỨU
                                                                                                                    THỜI
                                                                                                                    HẠN
                                                                                                                    BH
                                                                                                                    (Serial
                                                                                                                    Laser):
                                                                                                                </label>
                                                                                                                <div
                                                                                                                    class="code-box-clean-v2">
                                                                                                                    <span
                                                                                                                        class="font-monospace fw-bolder text-cyan fs-6">${fn:escapeXml(w.serialVot)}</span>
                                                                                                                    <button
                                                                                                                        type="button"
                                                                                                                        class="btn btn-sm text-secondary ms-auto p-0 border-0"
                                                                                                                        onclick="copyToClipboard('${fn:escapeXml(w.serialVot)}')"
                                                                                                                        title="Sao chép Mã Serial">
                                                                                                                        <i
                                                                                                                            class="bi bi-clipboard text-info"></i>
                                                                                                                    </button>
                                                                                                                </div>
                                                                                                                <span class="visually-hidden">Mã Serial Khắc Laser Nón Vợt</span>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="col-md-6">
                                                                                                                <label
                                                                                                                    class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1"
                                                                                                                    style="font-size: 0.72rem;">
                                                                                                                    <i
                                                                                                                        class="bi bi-shield-check text-success"></i>
                                                                                                                    2.
                                                                                                                    MÃ
                                                                                                                    BẢO
                                                                                                                    HÀNH
                                                                                                                    SẢN
                                                                                                                    PHẨM:
                                                                                                                </label>
                                                                                                                <div
                                                                                                                    class="code-box-clean-v2">
                                                                                                                    <span
                                                                                                                        class="font-monospace fw-bolder text-success fs-6">${fn:escapeXml(w.maPhieuBaoHanh)}</span>
                                                                                                                    <button
                                                                                                                        type="button"
                                                                                                                        class="btn btn-sm text-secondary ms-auto p-0 border-0"
                                                                                                                        onclick="copyToClipboard('${fn:escapeXml(w.maPhieuBaoHanh)}')"
                                                                                                                        title="Sao chép Mã Bảo Hành">
                                                                                                                        <i
                                                                                                                            class="bi bi-clipboard text-success"></i>
                                                                                                                    </button>
                                                                                                                </div>
                                                                                                            </div>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                    <div
                                                                                                        class="mt-2.5 d-flex justify-content-end gap-2 flex-wrap">
                                                                                                        <a href="${pageContext.request.contextPath}/warranty/claim?serial=${fn:escapeXml(w.serialVot)}&orderId=${order.maDonHang}"
                                                                                                            class="btn btn-outline-cyan btn-sm rounded-pill fw-semibold px-3">
                                                                                                            <i
                                                                                                                class="bi bi-search me-1"></i>
                                                                                                            Tra Cứu Trực
                                                                                                            Tuyến
                                                                                                        </a>
                                                                                                        <a href="${pageContext.request.contextPath}/warranty/claim?serial=${fn:escapeXml(w.serialVot)}&orderId=${order.maDonHang}&productName=${fn:escapeXml(w.tenSanPham)}"
                                                                                                            class="btn btn-info text-white btn-sm rounded-pill fw-bold px-3 eff-btn-shimmer"
                                                                                                            style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border: none;">
                                                                                                            <i
                                                                                                                class="bi bi-send-check me-1"></i>
                                                                                                            Yêu Cầu Xử
                                                                                                            Lý Bảo Hành
                                                                                                        </a>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                        </c:forEach>
                                                                                    </c:when>
                                                                                    <c:otherwise>
                                                                                        <!-- Fallback cho sản phẩm của đơn hàng -->
                                                                                        <div class="p-4 rounded-4 text-center py-4"
                                                                                            style="background: rgba(255,255,255,0.03); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                                            <i
                                                                                                class="bi bi-shield-check text-cyan fs-2 mb-2"></i>
                                                                                            <h6
                                                                                                class="fw-bold text-white">
                                                                                                Sản phẩm đơn hàng
                                                                                                #DH${order.maDonHang}
                                                                                            </h6>
                                                                                            <p
                                                                                                class="text-white-50 small mb-3">
                                                                                                Tất cả sản phẩm trong
                                                                                                đơn đều được áp dụng bảo
                                                                                                hành điện tử chính hãng
                                                                                                12 tháng.</p>
                                                                                            <a href="${pageContext.request.contextPath}/warranty/claim?orderId=${order.maDonHang}"
                                                                                                class="btn btn-outline-cyan btn-sm rounded-pill fw-bold px-4">
                                                                                                <i
                                                                                                    class="bi bi-shield-plus me-1"></i>
                                                                                                Kích Hoạt Bảo Hành Điện
                                                                                                Tử
                                                                                            </a>
                                                                                        </div>
                                                                                    </c:otherwise>
                                                                                </c:choose>
                                                                            </div>
                                                                        </div>
                                                                        <div class="modal-footer border-0 py-2.5"
                                                                            style="background: #0b1221;">
                                                                            <button type="button"
                                                                                class="btn btn-outline-light btn-sm rounded-pill px-4"
                                                                                data-bs-dismiss="modal">Đóng</button>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <!-- Khung Điền Form Bảo Hành Tự Động (Card kính mờ hiện đại Cyber Luxury SaaS 2026) -->
                                <div id="quickWarrantySection" class="cyber-glass-panel p-4 p-md-5 mb-4 mt-5 shadow-sm"
                                    style="border-radius: 1.5rem; background: rgba(11, 18, 33, 0.95); backdrop-filter: blur(16px); border: 1px solid rgba(56, 189, 248, 0.35);">
                                    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
                                        <div>
                                            <h5 class="fw-bold text-cyan mb-1 d-flex align-items-center gap-2">
                                                <i class="bi bi-shield-check-fill fs-5"></i> Form Tiếp Nhận Yêu Cầu Bảo
                                                Hành Tự Động
                                            </h5>
                                            <p class="text-white-50 small mb-0">Hệ thống tự động đồng bộ thông tin vợt
                                                và đơn hàng để xử lý bảo hành siêu tốc trong 24h</p>
                                        </div>
                                        <a href="${pageContext.request.contextPath}/warranty/claim"
                                            class="btn btn-outline-cyan btn-sm px-3.5 py-2 rounded-xl fw-semibold d-inline-flex align-items-center gap-1.5 shadow-xs">
                                            <i class="bi bi-box-arrow-up-right"></i> Mở Trang Bảo Hành Chuyên Sâu
                                        </a>
                                    </div>

                                    <form action="${pageContext.request.contextPath}/warranty/claim" method="get"
                                        class="row g-4">
                                        <div class="col-md-4">
                                            <label class="form-label small fw-bold text-white-50 mb-1.5">Mã Serial Khắc
                                                Laser Nón Vợt:</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-dark border-secondary text-cyan"
                                                    style="border-top-left-radius: 12px; border-bottom-left-radius: 12px;"><i
                                                        class="bi bi-qr-code"></i></span>
                                                <input type="text" id="quickClaimSerial" name="serial"
                                                    class="form-control bg-dark border-secondary text-white font-monospace fw-bold text-cyan"
                                                    placeholder="VD: APAC595..." required
                                                    style="border-top-right-radius: 12px; border-bottom-right-radius: 12px; font-size: 0.9rem; padding: 10px 14px;">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label small fw-bold text-white-50 mb-1.5">Mã Đơn Hàng
                                                Gốc:</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-dark border-secondary text-success"
                                                    style="border-top-left-radius: 12px; border-bottom-left-radius: 12px;"><i
                                                        class="bi bi-receipt"></i></span>
                                                <input type="text" id="quickClaimOrder" name="orderId"
                                                    class="form-control bg-dark border-secondary text-white font-monospace fw-bold"
                                                    placeholder="VD: DH1..." required
                                                    style="border-top-right-radius: 12px; border-bottom-right-radius: 12px; font-size: 0.9rem; padding: 10px 14px;">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label small fw-bold text-white-50 mb-1.5">Tên Sản Phẩm
                                                Cần Bảo Hành:</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-dark border-secondary text-muted"
                                                    style="border-top-left-radius: 12px; border-bottom-left-radius: 12px;"><i
                                                        class="bi bi-shield-shaded"></i></span>
                                                <input type="text" id="quickClaimProduct"
                                                    class="form-control bg-dark border-secondary text-white fw-semibold"
                                                    placeholder="Tên cây vợt..." readonly
                                                    style="border-top-right-radius: 12px; border-bottom-right-radius: 12px; font-size: 0.9rem; padding: 10px 14px;">
                                            </div>
                                        </div>
                                        <div class="col-12 text-end pt-3">
                                            <button type="submit"
                                                class="btn text-white font-bold py-3.5 px-5 px-md-8 rounded-2xl shadow-lg transition-all d-inline-flex align-items-center gap-2"
                                                style="background: linear-gradient(135deg, #090d16 0%, #0f172a 50%, #0369a1 100%); border-radius: 1rem; border: 1px solid rgba(56, 189, 248, 0.4); font-size: 0.92rem;">
                                                <i class="bi bi-send-check fs-5 text-cyan"></i> <span>Xác Nhận &amp;
                                                    Tiếp Tục Điền Hồ Sơ Thẩm Định</span>
                                            </button>
                                        </div>
                                    </form>
                                </div>

                            </div>
                        </div>
                    </div>

                    <!-- Toast Copy V2 -->
                    <div id="copyToast"><i class="bi bi-check-circle-fill text-cyan me-2"></i>Đã sao chép mã!</div>

                    <!-- Footer V2 -->
                    <jsp:include page="/views/layout/footer_v2.jsp" />

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    <script>
                        function copyToClipboard(text) {
                            if (!text) return;
                            navigator.clipboard.writeText(text).then(function () {
                                const toast = document.getElementById('copyToast');
                                if (toast) {
                                    toast.style.display = 'block';
                                    setTimeout(() => { toast.style.display = 'none'; }, 2200);
                                }
                            }).catch(function () {
                                const toast = document.getElementById('copyToast');
                                if (toast) {
                                    toast.innerText = 'Mã: ' + text;
                                    toast.style.display = 'block';
                                    setTimeout(() => { toast.style.display = 'none'; }, 2200);
                                }
                            });
                        }

                        function clearSerialSearch() {
                            const input = document.getElementById('serialSearchInput');
                            if (input) {
                                input.value = '';
                                filterBySerial();
                            }
                        }

                        function filterBySerial() {
                            const query = (document.getElementById('serialSearchInput').value || '').trim().toLowerCase();
                            const rows = document.querySelectorAll('.classic-order-row');

                            rows.forEach(r => {
                                if (!query) {
                                    r.style.display = '';
                                    return;
                                }
                                const orderCode = (r.getAttribute('data-order-code') || '').toLowerCase();
                                const orderNum = (r.getAttribute('data-order-num') || '').toLowerCase();
                                const text = r.innerText.toLowerCase();

                                if (orderCode.includes(query) || orderNum === query || query === '#' + orderNum || text.includes(query)) {
                                    r.style.display = '';
                                } else {
                                    r.style.display = 'none';
                                }
                            });
                        }

                        document.addEventListener('DOMContentLoaded', function () {
                            const query = (document.getElementById('serialSearchInput').value || '').trim();
                            if (query) {
                                filterBySerial();
                            }
                        });
                    </script>
                </body>

                </html>