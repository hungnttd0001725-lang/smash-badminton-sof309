<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Lịch Sử Đơn Hàng &amp; Hóa Đơn VIP Classic | Badminton Shop</title>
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
                        :root {
                            --primary-color: #059669;
                            --primary-hover: #047857;
                            --primary-light: #ecfdf5;
                            --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 100%);
                            --surface-color: #ffffff;
                            --bg-color: #f8fafc;
                            --border-color: #e2e8f0;
                            --text-main: #0f172a;
                            --text-muted: #64748b;
                            --card-shadow: 0 10px 30px -5px rgba(0, 0, 0, 0.05), 0 0 1px 1px rgba(0, 0, 0, 0.03);
                        }

                        html, body {
                            overflow-x: hidden !important;
                        }

                        body {
                            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
                            color: var(--text-main);
                            background-color: var(--bg-color);
                            letter-spacing: -0.01em;
                        }

                        .v1-glass-panel {
                            background: #ffffff;
                            border-radius: 1.25rem;
                            border: 1px solid var(--border-color);
                            box-shadow: var(--card-shadow);
                            transition: all 0.3s ease;
                        }

                        .v1-glass-panel:hover {
                            box-shadow: 0 15px 35px -5px rgba(5, 150, 105, 0.08);
                        }

                        .v1-table {
                            border-collapse: separate;
                            border-spacing: 0;
                            width: 100%;
                        }

                        .v1-table thead th {
                            font-size: 0.8rem;
                            text-transform: uppercase;
                            letter-spacing: 0.04em;
                            color: #475569;
                            font-weight: 700;
                            border-bottom: 2px solid #e2e8f0;
                            background-color: #f8fafc;
                        }

                        .v1-table tbody tr {
                            transition: all 0.2s ease;
                            border-bottom: 1px solid #f1f5f9;
                        }

                        .v1-table tbody tr:hover {
                            background-color: #f8fafc !important;
                        }

                        .v1-search-box {
                            position: relative;
                            display: flex;
                            align-items: center;
                            background: #f8fafc;
                            border: 1.5px solid #cbd5e1;
                            border-radius: 12px;
                            padding: 4px 12px;
                            transition: all 0.25s ease;
                        }

                        .v1-search-box:focus-within {
                            border-color: #059669;
                            background: #ffffff;
                            box-shadow: 0 0 0 3px rgba(5, 150, 105, 0.15);
                        }

                        .v1-search-box input {
                            border: none;
                            background: transparent;
                            outline: none;
                            width: 100%;
                            padding: 8px 10px;
                            font-size: 0.92rem;
                            color: #0f172a;
                        }

                        /* Product Warranty Card inside Modal */
                        .modal-product-card {
                            background: #ffffff;
                            border: 1px solid #e2e8f0;
                            border-radius: 16px;
                            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.03);
                            transition: transform 0.2s ease, box-shadow 0.2s ease;
                        }

                        .modal-product-card:hover {
                            border-color: #a7f3d0;
                            box-shadow: 0 8px 24px rgba(5, 150, 105, 0.08);
                        }

                        .modal-product-img-box {
                            width: 86px;
                            height: 86px;
                            background: #ffffff;
                            border: 1px solid #e2e8f0;
                            border-radius: 12px;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            padding: 4px;
                        }

                        .modal-product-img-box img {
                            max-height: 78px;
                            max-width: 78px;
                            object-fit: contain;
                        }

                        .dual-code-container {
                            background: #f8fafc;
                            border: 1px solid #e2e8f0;
                            border-radius: 12px;
                            padding: 12px 14px;
                        }

                        .code-box-clean {
                            background: #ffffff;
                            border: 1px solid #e2e8f0;
                            border-radius: 8px;
                            padding: 6px 12px;
                            display: flex;
                            align-items: center;
                            justify-content: space-between;
                        }

                        #copyToastV1 {
                            position: fixed;
                            bottom: 30px;
                            right: 30px;
                            background: #0f172a;
                            color: #ffffff;
                            padding: 12px 24px;
                            border-radius: 12px;
                            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
                            font-size: 0.88rem;
                            font-weight: 600;
                            z-index: 99999;
                            display: none;
                        }
                    </style>
                </head>

                <body>

                    <!-- Header Navigation V1 -->
                    <jsp:include page="/views/layout/header_v1.jsp" />

                    <c:set var="u" value="${not empty currentUser ? currentUser : sessionScope.user}" />

                    <div class="container-fluid container-fluid-px mt-4 mb-5" style="padding-left: clamp(1rem, 3vw, 2.5rem) !important; padding-right: clamp(1rem, 3vw, 2.5rem) !important; padding-bottom: 7rem !important; overflow-x: hidden;">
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
                                        <li class="breadcrumb-item active text-success fw-semibold" aria-current="page">
                                            Lịch Sử Đơn Hàng &amp; Hóa Đơn</li>
                                    </ol>
                                </nav>
                                <div class="d-flex align-items-center gap-2 mb-2 flex-wrap">
                                    <span
                                        class="badge bg-primary bg-opacity-10 text-primary border border-primary border-opacity-25 py-1 px-2.5 font-monospace">
                                        ID: #KH -
                                        <c:out value="${u.maNguoiDung}" />
                                    </span>
                                </div>
                                <h3 class="fw-bold mb-0 text-dark">Lịch Sử Đơn Hàng &amp; Hóa Đơn</h3>
                                <p class="text-muted mb-0 small">Theo dõi chi tiết các đơn mua thực tế từ CSDL SQL, hóa
                                    đơn điện tử VAT và quản lý hồ sơ bảo hành Serial Laser từng cây vợt</p>
                            </div>
                        </div>

                        <div class="row g-4">
                            <!-- CỘT TRÁI: SIDEBAR VIP V1 ĐỒNG BỘ 100% -->
                            <div class="col-lg-4 col-xl-3" style="max-width: 320px;">
                                <jsp:include page="/views/layout/account_sidebar_v1.jsp" />
                            </div>

                            <!-- CỘT PHẢI: ĐƠN HÀNG & HÓA ĐƠN DUY NHẤT -->
                            <div class="col-lg-8 col-xl-9">

                                <!-- Khung Nhập Mã Serial Khắc Laser / Mã Đơn Hàng Tra Cứu Tự Động -->
                                <div class="v1-glass-panel p-4 mb-4"
                                    style="border-radius: 1.5rem; border: 1px solid rgba(226, 232, 240, 0.9);">
                                    <div class="row g-3 align-items-center">
                                        <div class="col-md-7">
                                            <label
                                                class="form-label text-dark fw-bold mb-2 d-flex align-items-center gap-2">
                                                <i class="bi bi-upc-scan text-success fs-5"></i> Tra cứu Mã Serial hoặc
                                                Mã Đơn Hàng:
                                            </label>
                                            <div class="v1-search-box w-100"
                                                style="border-radius: 1rem; padding: 4px 14px; background: rgba(248, 250, 252, 0.85); border: 1.5px solid #cbd5e1;">
                                                <i class="bi bi-search text-success fs-5"></i>
                                                <input type="text" id="v1SerialSearchInput"
                                                    placeholder="VD: APAC595, BH1014, DH1..."
                                                    value="${fn:escapeXml(lookupQuery)}"
                                                    style="font-size: 0.92rem; padding: 10px 12px;">
                                                <button type="button" class="btn btn-sm text-muted border-0 px-2"
                                                    onclick="v1ClearSerialSearch()" title="Xóa tìm kiếm">
                                                    <i class="bi bi-x-circle"></i>
                                                </button>
                                            </div>
                                        </div>
                                        <div
                                            class="col-md-5 d-flex gap-2 align-items-end justify-content-md-end flex-wrap">
                                            <button type="button"
                                                class="btn btn-success px-4 py-2.5 rounded-2xl whitespace-nowrap flex-shrink-0 fw-bold d-inline-flex align-items-center justify-content-center gap-2 shadow-md eff-btn-shimmer text-white"
                                                onclick="v1FilterBySerial()"
                                                style="border-radius: 1rem; font-size: 0.85rem; padding: 11px 20px;">
                                                <i class="bi bi-search"></i> <span>Tra Cứu Nhanh</span>
                                            </button>
                                            <a href="${pageContext.request.contextPath}/warranty/claim"
                                                class="btn btn-outline-success px-4 py-2.5 rounded-2xl whitespace-nowrap flex-shrink-0 fw-semibold d-inline-flex align-items-center justify-content-center gap-1.5 shadow-sm"
                                                style="border-radius: 1rem; font-size: 0.85rem; padding: 11px 18px;">
                                                <i class="bi bi-shield-fill-check"></i> <span>Đến Form Bảo Hành</span>
                                            </a>
                                        </div>
                                    </div>
                                </div>

                                <!-- BẢNG ĐƠN HÀNG & HÓA ĐƠN RESPONSIVE TRÁNH TRÀN MÉP PHẢI (CHỐNG MẤT VIỀN) -->
                                <div class="w-full overflow-x-auto rounded-3xl border border-slate-200/80 bg-white shadow-xl shadow-slate-100 p-2 mb-4"
                                    style="border-radius: 1.5rem; border: 1px solid rgba(226, 232, 240, 0.9); box-shadow: 0 10px 30px -5px rgba(0, 0, 0, 0.05);">
                                    <div class="p-3 border-bottom d-flex justify-content-between align-items-center flex-wrap gap-3"
                                        style="background: #ffffff;">
                                        <div>
                                            <h4 class="mb-1 fw-bold text-dark"><i
                                                    class="bi bi-bag-check-fill me-2 text-success"></i>Đơn Hàng &amp;
                                                Hóa Đơn (${fn:length(orders)})</h4>
                                            <p class="text-muted mb-0 small">Danh sách đơn mua thực tế từ CSDL. Hình ảnh
                                                chi tiết từng cây vợt xem tại cột <strong>Bảo Hành Serial Laser</strong>
                                            </p>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <span
                                                class="badge bg-success-subtle text-success border border-success-subtle px-3 py-1.5 rounded-pill fw-bold">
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
                                                <h5 class="fw-bold mb-2 text-dark">Chưa có đơn hàng nào</h5>
                                                <p class="text-muted mb-4 small">Khám phá ngay các mẫu vợt và phụ kiện
                                                    cầu lông chính hãng từ cửa hàng.</p>
                                                <a href="${pageContext.request.contextPath}/products"
                                                    class="btn btn-primary px-4 py-2.5 fw-semibold shadow-sm"
                                                    style="background: var(--primary-gradient); border: none;">
                                                    <i class="bi bi-cart-plus me-2"></i>Khám Phá Sản Phẩm
                                                </a>
                                            </div>
                                        </c:when>

                                        <c:otherwise>
                                            <div class="table-responsive">
                                                <table
                                                    class="w-full min-w-[1000px] text-left border-collapse v1-table align-middle mb-0"
                                                    id="v1OrdersUnifiedTable" style="min-width: 1000px; width: 100%;">
                                                    <thead>
                                                        <tr style="background-color: #f8fafc;">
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

                                                            <tr class="v1-order-row"
                                                                data-order-code="DH${order.maDonHang}"
                                                                data-order-num="${order.maDonHang}">
                                                                <!-- 1. MÃ ĐƠN: Badge bo góc rõ ràng, độ tương phản cao, chống che mờ -->
                                                                <td class="ps-4 text-center py-3.5">
                                                                    <span
                                                                        class="badge font-mono fw-bold d-inline-flex align-items-center gap-1 shadow-2xs"
                                                                        style="background-color: #f1f5f9 !important; color: #0f172a !important; border: 1.5px solid #cbd5e1 !important; font-size: 0.82rem; border-radius: 10px; padding: 6px 12px; cursor: pointer;"
                                                                        onclick="v1CopyToClipboard('#DH${order.maDonHang}')"
                                                                        title="Sao chép mã đơn">
                                                                        #DH${order.maDonHang} <i
                                                                            class="bi bi-clipboard ms-1"
                                                                            style="color: #64748b; font-size: 0.75rem;"></i>
                                                                    </span>
                                                                </td>

                                                                <!-- 2. SẢN PHẨM & SỐ LƯỢNG: Đã bỏ cột hình ảnh (xem hình ảnh chi tiết từng cây vợt trong cột Bảo Hành Laser), chữ nổi bật rõ ràng 100% -->
                                                                <td class="py-3 px-3">
                                                                    <div class="min-w-0" style="max-width: 320px;">
                                                                        <div class="fw-bold mb-1.5 text-truncate"
                                                                            style="color: #0f172a; font-size: 0.92rem;"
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
                                                                                <span class="badge ms-1"
                                                                                    style="background-color: #f1f5f9 !important; color: #334155 !important; border: 1px solid #cbd5e1 !important; font-size: 0.72rem; font-weight: 600; border-radius: 8px; padding: 3px 8px;">
                                                                                    + ${orderItemCount - 1} sản phẩm khác
                                                                                </span>
                                                                            </c:if>
                                                                        </div>
                                                                        <div class="d-flex align-items-center gap-1.5 flex-wrap">
                                                                            <span class="badge font-mono"
                                                                                style="background-color: #f8fafc !important; color: #334155 !important; border: 1px solid #cbd5e1 !important; font-size: 0.72rem; font-weight: 600; border-radius: 8px; padding: 3px 8px;">
                                                                                <i class="bi bi-box-seam me-1 text-secondary"></i>Tổng: ${orderItemCount} Sản Phẩm
                                                                            </span>
                                                                            <span class="badge font-mono"
                                                                                style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1px solid #a7f3d0 !important; font-size: 0.72rem; font-weight: 700; border-radius: 8px; padding: 3px 8px;">
                                                                                <i class="bi bi-credit-card me-1 text-success"></i>${not empty order.phuongThucThanhToan ? order.phuongThucThanhToan : 'BANKING'}
                                                                            </span>
                                                                        </div>
                                                                    </div>
                                                                </td>

                                                                <!-- 3. NGÀY ĐẶT: Ngày và giờ xếp ngay ngắn 2 dòng (text-xs text-slate-500 font-medium) -->
                                                                <td class="text-center py-3.5">
                                                                    <div
                                                                        class="font-bold text-slate-800 text-xs font-mono">
                                                                        ${order.ngayDatFormatted}
                                                                    </div>
                                                                    <div
                                                                        class="text-slate-500 text-xs font-mono mt-0.5">
                                                                        ${order.gioDatFormatted}
                                                                    </div>
                                                                </td>

                                                                <!-- 4. TỔNG TIỀN: whitespace-nowrap font-extrabold text-base text-slate-900, "3.300.000 đồng" -->
                                                                <td
                                                                    class="text-end py-3.5 px-3 whitespace-nowrap text-nowrap">
                                                                    <span
                                                                        class="whitespace-nowrap font-extrabold text-base text-slate-900 font-mono">
                                                                        <fmt:formatNumber value="${order.tongTien}"
                                                                            type="number" groupingUsed="true" /> đ
                                                                    </span>
                                                                </td>

                                                                <!-- 5. TRẠNG THÁI: Badge pill-box kính mờ màu xanh ngọc (bg-emerald-50 text-emerald-700 border border-emerald-200/60 font-semibold text-xs px-3 py-1 rounded-full) -->
                                                                <td class="text-center py-3.5 px-3">
                                                                    <c:choose>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Hoàn thành'}">
                                                                            <span
                                                                                class="badge bg-emerald-50 text-emerald-700 border border-emerald-200 font-semibold text-xs px-3 py-1 rounded-full"
                                                                                style="background-color: #ecfdf5; color: #047857; border-color: #a7f3d0;"><i
                                                                                    class="bi bi-check2-all me-1"></i>Hoàn
                                                                                Thành</span>
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Đang giao hàng'}">
                                                                            <span
                                                                                class="badge bg-primary-subtle text-primary border border-primary-subtle font-semibold text-xs px-3 py-1 rounded-full"><i
                                                                                    class="bi bi-truck me-1"></i>Đang
                                                                                Giao</span>
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Đang xử lý'}">
                                                                            <span
                                                                                class="badge bg-info-subtle text-info border border-info-subtle font-semibold text-xs px-3 py-1 rounded-full"><i
                                                                                    class="bi bi-gear-wide-connected me-1"></i>Đang
                                                                                Xử Lý</span>
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${order.trangThaiDonHang == 'Đã hủy'}">
                                                                            <span
                                                                                class="badge bg-danger-subtle text-danger border border-danger-subtle font-semibold text-xs px-3 py-1 rounded-full"><i
                                                                                    class="bi bi-x-circle me-1"></i>Đã
                                                                                Hủy</span>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <span
                                                                                class="badge bg-warning-subtle text-warning border border-warning-subtle font-semibold text-xs px-3 py-1 rounded-full"><i
                                                                                    class="bi bi-clock-history me-1"></i>${order.trangThaiDonHang}</span>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>

                                                                <!-- 6. THAO TÁC: Action Button sang trọng gom gọn icon hóa đơn và chữ "Chi tiết ➔" -->
                                                                <td class="text-center py-3.5 px-3">
                                                                    <div
                                                                        class="d-inline-flex gap-1.5 align-items-center justify-content-center">
                                                                        <a href="${pageContext.request.contextPath}/order/invoice?id=${order.maDonHang}"
                                                                            class="btn btn-sm border border-slate-200 bg-white hover:bg-slate-100 d-inline-flex align-items-center justify-content-center text-slate-600 rounded-lg p-0"
                                                                            style="width: 32px; height: 32px;"
                                                                            title="Xem Hóa Đơn VAT">
                                                                            <i class="bi bi-receipt fs-6"></i>
                                                                        </a>
                                                                        <a href="${pageContext.request.contextPath}/order-detail?id=${order.maDonHang}"
                                                                            class="btn btn-sm text-white font-medium text-xs px-3.5 py-2 rounded-xl transition-all shadow-sm d-inline-flex align-items-center gap-1 text-nowrap"
                                                                            style="background-color: #0f172a;"
                                                                            onmouseover="this.style.backgroundColor='#059669'"
                                                                            onmouseout="this.style.backgroundColor='#0f172a'"
                                                                            title="Xem Chi Tiết Đơn Hàng">
                                                                            <span>Chi tiết</span> <i
                                                                                class="bi bi-arrow-right"></i>
                                                                        </a>
                                                                    </div>
                                                                </td>

                                                                <!-- 7. BẢO HÀNH SERIAL LASER: Nút "Bảo Hành Laser (2 SP)" với gradient xanh emerald nổi bật -->
                                                                <td class="pe-4 text-center py-3.5 px-3">
                                                                    <button type="button"
                                                                        class="btn btn-sm text-white font-bold text-xs px-4 py-2 rounded-xl shadow-md transition-all d-inline-flex align-items-center gap-1.5 eff-btn-shimmer text-nowrap"
                                                                        style="background: linear-gradient(to right, #059669, #0d9488); border: none; box-shadow: 0 4px 14px rgba(5, 150, 105, 0.25);"
                                                                        data-bs-toggle="modal"
                                                                        data-bs-target="#v1OrderWarrantyModal_${order.maDonHang}"
                                                                        title="Bấm để xem toàn bộ thông tin sản phẩm và mã bảo hành laser của đơn hàng này">
                                                                        <i
                                                                            class="bi bi-shield-check fs-6 text-white"></i>
                                                                        <span>Bảo Hành Laser (${orderItemCount}
                                                                            SP)</span>
                                                                    </button>
                                                                </td>
                                                            </tr>

                                                            <!-- MODAL XEM TOÀN BỘ THÔNG TIN SẢN PHẨM & 2 MÃ BẢO HÀNH CHO ĐƠN HÀNG NÀY (GIỮ NGUYÊN HÌNH ẢNH SẢN PHẨM Ở ĐÂY) -->
                                                            <div class="modal fade"
                                                                id="v1OrderWarrantyModal_${order.maDonHang}"
                                                                tabindex="-1" aria-hidden="true">
                                                                <div
                                                                    class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
                                                                    <div class="modal-content border-0 shadow-lg"
                                                                        style="border-radius: 20px;">
                                                                        <div class="modal-header text-white"
                                                                            style="background: linear-gradient(135deg, #059669 0%, #047857 100%); border-top-left-radius: 20px; border-top-right-radius: 20px;">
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
                                                                        <div class="modal-body p-4 bg-light">
                                                                            <!-- Dải tóm tắt đơn hàng -->
                                                                            <div
                                                                                class="mb-3 d-flex justify-content-between align-items-center flex-wrap gap-2 p-3 bg-white rounded-3 border">
                                                                                <div>
                                                                                    <span class="text-muted small">Khách
                                                                                        hàng:</span> <strong
                                                                                        class="text-dark">${fn:escapeXml(u.hoTen)}</strong>
                                                                                    <span
                                                                                        class="mx-2 text-muted">|</span>
                                                                                    <span class="text-muted small">Ngày
                                                                                        đặt:</span> <strong
                                                                                        class="text-dark font-monospace">
                                                                                        ${order.ngayDatFormatted} ${order.gioDatFormatted}
                                                                                    </strong>
                                                                                </div>
                                                                                <div>
                                                                                    <span
                                                                                        class="badge bg-primary-subtle text-primary border border-primary-subtle px-2.5 py-1 font-monospace">Đơn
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
                                                                                                class="modal-product-card p-3">
                                                                                                <div
                                                                                                    class="row g-3 align-items-center">
                                                                                                    <!-- Hình Ảnh Sản Phẩm (Giữ bên trong hồ sơ bảo hành) -->
                                                                                                    <div
                                                                                                        class="col-sm-auto text-center">
                                                                                                        <div
                                                                                                            class="modal-product-img-box">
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
                                                                                                                class="badge bg-success-subtle text-success border border-success-subtle py-0.5 px-2 font-monospace"
                                                                                                                style="font-size: 0.7rem;">${not
                                                                                                                empty
                                                                                                                w.thuongHieu
                                                                                                                ?
                                                                                                                w.thuongHieu
                                                                                                                : 'Chính
                                                                                                                Hãng'}</span>
                                                                                                            <span
                                                                                                                class="text-muted small">Mã
                                                                                                                SP:
                                                                                                                #${w.maSanPham
                                                                                                                > 0 ?
                                                                                                                w.maSanPham
                                                                                                                :
                                                                                                                1}</span>
                                                                                                        </div>
                                                                                                        <h6
                                                                                                            class="fw-bold text-dark mb-1">
                                                                                                            ${fn:escapeXml(w.tenSanPham)}
                                                                                                        </h6>
                                                                                                        <span
                                                                                                            class="visually-hidden">Tên
                                                                                                            Sản
                                                                                                            Phẩm</span>
                                                                                                        <div
                                                                                                            class="d-flex flex-wrap gap-2 text-muted small">
                                                                                                            <span>Số
                                                                                                                Lượng:
                                                                                                                <strong
                                                                                                                    class="text-dark">1</strong></span>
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
                                                                                                                        class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-2.5 py-1 rounded-pill fw-bold"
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
                                                                                                        <div class="small text-muted font-monospace"
                                                                                                            style="font-size: 0.75rem;">
                                                                                                            Thời Hạn BH:
                                                                                                            Đến ${w.ngayHetHanFormatted}
                                                                                                            (${w.thoiHanThang
                                                                                                            > 0 ?
                                                                                                            w.thoiHanThang
                                                                                                            : 12} Tháng)
                                                                                                        </div>
                                                                                                    </div>
                                                                                                </div>

                                                                                                <!-- 2 MÃ BẢO HÀNH ĐỘC BẢN: MÃ TRA CỨU SERIAL VÀ MÃ BẢO HÀNH SẢN PHẨM -->
                                                                                                <div
                                                                                                    class="mt-3 pt-3 border-top">
                                                                                                    <div
                                                                                                        class="dual-code-container">
                                                                                                        <div class="row g-2">
                                                                                                            <div class="col-md-6">
                                                                                                                <label class="form-label text-muted small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                                    <i class="bi bi-qr-code text-primary"></i> 1. MÃ TRA CỨU THỜI HẠN BH (Serial Laser):
                                                                                                                </label>
                                                                                                                <div class="code-box-clean">
                                                                                                                    <span class="font-monospace fw-bolder text-primary fs-6">${fn:escapeXml(w.serialVot)}</span>
                                                                                                                    <button type="button" class="btn btn-sm text-secondary ms-auto p-0 border-0"
                                                                                                                        onclick="v1CopyToClipboard('${fn:escapeXml(w.serialVot)}')"
                                                                                                                        title="Sao chép Mã Serial">
                                                                                                                        <i class="bi bi-clipboard"></i>
                                                                                                                    </button>
                                                                                                                </div>
                                                                                                                <span class="visually-hidden">Mã Serial Khắc Laser Nón Vợt</span>
                                                                                                            </div>
                                                                                                            <div class="col-md-6">
                                                                                                                <label class="form-label text-muted small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                                    <i class="bi bi-shield-check text-success"></i> 2. MÃ BẢO HÀNH SẢN PHẨM:
                                                                                                                </label>
                                                                                                                <div class="code-box-clean">
                                                                                                                    <span class="font-monospace fw-bolder text-success fs-6">${fn:escapeXml(w.maPhieuBaoHanh)}</span>
                                                                                                                    <button type="button" class="btn btn-sm text-secondary ms-auto p-0 border-0"
                                                                                                                        onclick="v1CopyToClipboard('${fn:escapeXml(w.maPhieuBaoHanh)}')"
                                                                                                                        title="Sao chép Mã Bảo Hành">
                                                                                                                        <i class="bi bi-clipboard"></i>
                                                                                                                    </button>
                                                                                                                </div>
                                                                                                            </div>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                    <div
                                                                                                        class="mt-2.5 d-flex justify-content-end gap-2 flex-wrap">
                                                                                                        <a href="${pageContext.request.contextPath}/warranty/claim?serial=${fn:escapeXml(w.serialVot)}&orderId=${order.maDonHang}"
                                                                                                            class="btn btn-outline-success btn-sm rounded-pill fw-semibold px-3">
                                                                                                            <i
                                                                                                                class="bi bi-search me-1"></i>
                                                                                                            Tra Cứu Trực
                                                                                                            Tuyến
                                                                                                        </a>
                                                                                                        <a href="${pageContext.request.contextPath}/warranty/claim?serial=${fn:escapeXml(w.serialVot)}&orderId=${order.maDonHang}&productName=${fn:escapeXml(w.tenSanPham)}"
                                                                                                            class="btn btn-success btn-sm rounded-pill fw-bold px-3 eff-btn-shimmer text-white">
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
                                                                                        <div
                                                                                            class="p-4 bg-white rounded-4 border text-center py-4">
                                                                                            <i
                                                                                                class="bi bi-shield-check text-success fs-2 mb-2"></i>
                                                                                            <h6
                                                                                                class="fw-bold text-dark">
                                                                                                Sản phẩm đơn hàng
                                                                                                #DH${order.maDonHang}
                                                                                            </h6>
                                                                                            <p
                                                                                                class="text-muted small mb-3">
                                                                                                Tất cả sản phẩm trong
                                                                                                đơn đều được áp dụng bảo
                                                                                                hành điện tử chính hãng
                                                                                                12 tháng.</p>
                                                                                            <a href="${pageContext.request.contextPath}/warranty/claim?orderId=${order.maDonHang}"
                                                                                                class="btn btn-success btn-sm rounded-pill fw-bold px-4">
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
                                                                        <div
                                                                            class="modal-footer bg-white border-0 py-2.5">
                                                                            <button type="button"
                                                                                class="btn btn-secondary btn-sm rounded-pill px-4"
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

                                <!-- Khung Điền Form Bảo Hành Tự Động (Card kính mờ hiện đại, phong cách Athletic Luxury SaaS 2026) -->
                                <div id="v1QuickWarrantySection" class="v1-glass-panel p-4 p-md-5 mb-4 mt-5 shadow-sm"
                                    style="border-radius: 1.5rem; border: 1px solid rgba(226, 232, 240, 0.9); background: #ffffff;">
                                    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
                                        <div>
                                            <h5 class="fw-bold text-success mb-1 d-flex align-items-center gap-2">
                                                <i class="bi bi-shield-check-fill fs-5"></i> Form Tiếp Nhận Yêu Cầu Bảo
                                                Hành Tự Động
                                            </h5>
                                            <p class="text-muted small mb-0">Hệ thống tự động đồng bộ thông tin vợt và
                                                đơn hàng để xử lý bảo hành siêu tốc trong 24h</p>
                                        </div>
                                        <a href="${pageContext.request.contextPath}/warranty/claim"
                                            class="btn btn-outline-success btn-sm px-3.5 py-2 rounded-xl fw-semibold d-inline-flex align-items-center gap-1.5 shadow-xs">
                                            <i class="bi bi-box-arrow-up-right"></i> Mở Trang Bảo Hành Chuyên Sâu
                                        </a>
                                    </div>

                                    <form action="${pageContext.request.contextPath}/warranty/claim" method="get"
                                        class="row g-4">
                                        <div class="col-md-4">
                                            <label class="form-label small fw-bold text-dark mb-1.5">Mã Serial Khắc Laser Nón Vợt:</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-light border-slate-200"
                                                    style="border-top-left-radius: 12px; border-bottom-left-radius: 12px;"><i
                                                        class="bi bi-qr-code text-primary"></i></span>
                                                <input type="text" id="quickClaimSerial" name="serial"
                                                    class="form-control font-monospace fw-bold text-primary"
                                                    placeholder="VD: APAC595..." required
                                                    style="border-top-right-radius: 12px; border-bottom-right-radius: 12px; background-color: #f8fafc; border-color: #e2e8f0; font-size: 0.9rem; padding: 10px 14px;">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label small fw-bold text-dark mb-1.5">Mã Đơn Hàng
                                                Gốc:</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-light border-slate-200"
                                                    style="border-top-left-radius: 12px; border-bottom-left-radius: 12px;"><i
                                                        class="bi bi-receipt text-success"></i></span>
                                                <input type="text" id="quickClaimOrder" name="orderId"
                                                    class="form-control font-monospace fw-bold" placeholder="VD: DH1..."
                                                    required
                                                    style="border-top-right-radius: 12px; border-bottom-right-radius: 12px; background-color: #f8fafc; border-color: #e2e8f0; font-size: 0.9rem; padding: 10px 14px;">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label small fw-bold text-dark mb-1.5">Tên Sản Phẩm Cần
                                                Bảo Hành:</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-light border-slate-200"
                                                    style="border-top-left-radius: 12px; border-bottom-left-radius: 12px;"><i
                                                        class="bi bi-shield-shaded text-muted"></i></span>
                                                <input type="text" id="quickClaimProduct"
                                                    class="form-control fw-semibold" placeholder="Tên cây vợt..."
                                                    readonly
                                                    style="border-top-right-radius: 12px; border-bottom-right-radius: 12px; background-color: #f8fafc; border-color: #e2e8f0; font-size: 0.9rem; padding: 10px 14px;">
                                            </div>
                                        </div>
                                        <div class="col-12 text-end pt-3">
                                            <button type="submit"
                                                class="btn text-white font-bold py-3.5 px-5 px-md-8 rounded-2xl shadow-lg transition-all d-inline-flex align-items-center gap-2"
                                                style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #064e3b 100%); border-radius: 1rem; border: none; font-size: 0.92rem;">
                                                <i class="bi bi-send-check fs-5"></i> <span>Xác Nhận &amp; Tiếp Tục Điền
                                                    Hồ Sơ Thẩm Định</span>
                                            </button>
                                        </div>
                                    </form>
                                </div>

                            </div>
                        </div>
                    </div>

                    <!-- Toast Copy V1 -->
                    <div id="copyToastV1"><i class="bi bi-check-circle-fill text-success me-2"></i>Đã sao chép mã!</div>

                    <!-- Footer V1 -->
                    <jsp:include page="/views/layout/footer_v1.jsp" />

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    <script>
                        function v1CopyToClipboard(text) {
                            if (!text) return;
                            navigator.clipboard.writeText(text).then(function () {
                                const toast = document.getElementById('copyToastV1');
                                if (toast) {
                                    toast.style.display = 'block';
                                    setTimeout(() => { toast.style.display = 'none'; }, 2200);
                                }
                            }).catch(function () {
                                const toast = document.getElementById('copyToastV1');
                                if (toast) {
                                    toast.innerText = 'Mã: ' + text;
                                    toast.style.display = 'block';
                                    setTimeout(() => { toast.style.display = 'none'; }, 2200);
                                }
                            });
                        }

                        function v1ClearSerialSearch() {
                            const input = document.getElementById('v1SerialSearchInput');
                            if (input) {
                                input.value = '';
                                v1FilterBySerial();
                            }
                        }

                        function v1FilterBySerial() {
                            const query = (document.getElementById('v1SerialSearchInput').value || '').trim().toLowerCase();
                            const rows = document.querySelectorAll('.v1-order-row');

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
                            const query = (document.getElementById('v1SerialSearchInput').value || '').trim();
                            if (query) {
                                v1FilterBySerial();
                            }
                        });
                    </script>
                </body>

                </html>