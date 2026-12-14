<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8" />
                    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                    <title>Cyber Command - Quản Trị Bảo Hành 2 Mã &amp; Thẩm Định Laser 2026</title>
                    <link rel="icon" type="image/svg+xml"
                        href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
                    <link
                        href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@500;600;700;800&family=JetBrains+Mono:wght@500;600;700&display=swap"
                        rel="stylesheet">
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet" />
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css" />
                    <link rel="stylesheet"
                        href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5" />
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css" />
                    <link rel="stylesheet"
                        href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
                    <style>
                        .serial-tag {
                            background: #090d16;
                            color: #38bdf8;
                            font-family: 'JetBrains Mono', monospace;
                            letter-spacing: 0.05em;
                            padding: 4px 10px;
                            border-radius: 6px;
                            border: 1px solid rgba(56, 189, 248, 0.4);
                            box-shadow: 0 0 8px rgba(56, 189, 248, 0.15);
                            display: inline-block;
                        }

                        .code-warranty-badge-v2 {
                            background: rgba(16, 185, 129, 0.12);
                            color: #34d399;
                            font-family: 'JetBrains Mono', monospace;
                            font-weight: 700;
                            padding: 4px 10px;
                            border-radius: 6px;
                            border: 1px solid rgba(52, 211, 153, 0.4);
                            box-shadow: 0 0 8px rgba(16, 185, 129, 0.15);
                            display: inline-block;
                        }

                        .badge-warranty-active {
                            background: rgba(16, 185, 129, 0.2);
                            color: #34d399;
                            border: 1px solid rgba(52, 211, 153, 0.4);
                        }

                        .badge-warranty-process {
                            background: rgba(245, 158, 11, 0.2);
                            color: #fbbf24;
                            border: 1px solid rgba(251, 191, 36, 0.4);
                        }

                        .badge-warranty-rejected {
                            background: rgba(239, 68, 68, 0.2);
                            color: #f87171;
                            border: 1px solid rgba(248, 113, 113, 0.4);
                        }

                        .badge-warranty-expired {
                            background: rgba(15, 23, 42, 0.6);
                            color: #94a3b8;
                            border: 1px solid rgba(148, 163, 184, 0.3);
                        }

                        .cyber-tech-hub {
                            background: rgba(15, 23, 42, 0.85);
                            border: 1px solid rgba(56, 189, 248, 0.25);
                            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
                            backdrop-filter: blur(16px);
                        }
                    </style>
                </head>

                <body class="cyber-body">
                    <div class="admin-shell">
                        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />
                        <div class="admin-main-wrap">
                            <jsp:include page="/views/layout/admin_header_v2.jsp" />

                            <main class="admin-main-content">
                                <!-- Apex 2026 VIP PRO Hero Banner -->
                                <div
                                    class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                                    <div
                                        class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block pointer-events-none">
                                        <i class="bi bi-shield-lock-fill"
                                            style="font-size: 8rem; color: #38bdf8; line-height: 0;"></i>
                                    </div>
                                    <div class="position-relative" style="z-index: 2;">
                                        <div class="d-flex align-items-center gap-2 mb-2">
                                            <span class="vip-hologram-tag">
                                                <i class="bi bi-tools me-1"></i>Trạm Kỹ Thuật Viên V2 Cyber
                                            </span>
                                            <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1"
                                                style="background: rgba(56, 189, 248, 0.15); color: #38bdf8; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(56, 189, 248, 0.3);">
                                                <span class="live-beacon-pulse me-1"></span>
                                                Quản Trị Bảo Hành 2 Mã &amp; Hẹn Ngày Trả Vợt Tự Động
                                            </span>
                                        </div>
                                        <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                                            Trung Tâm Thẩm Định &amp; <span class="vip-shimmer-text-gold">Tra Cứu Bảo
                                                Hành 2 Mã</span>
                                        </h2>
                                        <p class="admin-hero-sub text-white-50 mb-0">
                                            Cung cấp đầy đủ Mã Bảo Hành Sản Phẩm (BH...) &amp; Mã Serial Laser nón vợt.
                                            Tra cứu tức thì thời hạn, số ngày còn lại và phát hành thông báo hẹn trả
                                            khách.
                                        </p>
                                    </div>
                                    <div class="d-flex align-items-center gap-2 flex-wrap position-relative"
                                        style="z-index: 2;">
                                        <button type="button"
                                            class="btn btn-emerald-glow rounded-pill px-4 py-2.5 fw-bold shadow-lg text-white"
                                            style="background: linear-gradient(135deg, #0ea5e9 0%, #0284c7 100%);"
                                            data-bs-toggle="modal" data-bs-target="#createWarrantyModal">
                                            <i class="bi bi-plus-circle-fill me-1"></i> Kích Hoạt Bảo Hành Serial
                                        </button>
                                    </div>
                                </div>

                                <!-- Alert Messages -->
                                <c:if test="${not empty sessionScope.successMessage}">
                                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4"
                                        role="alert"
                                        style="background: rgba(16, 185, 129, 0.2); border: 1px solid rgba(52, 211, 153, 0.4) !important; color: #a7f3d0;">
                                        <i class="bi bi-check-circle-fill me-2"></i>${sessionScope.successMessage}
                                        <button type="button" class="btn-close btn-close-white"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                    <c:remove var="successMessage" scope="session" />
                                </c:if>
                                <c:if test="${not empty sessionScope.errorMessage}">
                                    <div class="alert alert-danger alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4"
                                        role="alert"
                                        style="background: rgba(239, 68, 68, 0.2); border: 1px solid rgba(248, 113, 113, 0.4) !important; color: #fecaca;">
                                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${sessionScope.errorMessage}
                                        <button type="button" class="btn-close btn-close-white"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                    <c:remove var="errorMessage" scope="session" />
                                </c:if>

                                <!-- KHỐI DÀNH CHO NHÂN VIÊN / KỸ THUẬT VIÊN CỬA HÀNG: TRA CỨU & QUY TRÌNH THẨM ĐỊNH -->
                                <div class="card border-0 rounded-4 shadow-sm mb-4 cyber-tech-hub">
                                    <div class="card-body p-4">
                                        <div class="d-flex align-items-center justify-content-between flex-wrap gap-2 mb-3 pb-3"
                                            style="border-bottom: 1px solid rgba(255, 255, 255, 0.1);">
                                            <div class="d-flex align-items-center gap-2">
                                                <span class="badge p-2 rounded-3"
                                                    style="background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4);"><i
                                                        class="bi bi-person-badge fs-5"></i></span>
                                                <div>
                                                    <h5 class="fw-bold mb-0 text-white">Dành Cho Nhân Viên / Kỹ Thuật
                                                        Viên Cửa Hàng</h5>
                                                    <span class="text-white-50 small">Tra cứu thời hạn tức thì bằng 2 mã
                                                        &amp; cập nhật tiến độ thẩm định, hẹn ngày trả vợt</span>
                                                </div>
                                            </div>
                                            <div class="d-flex align-items-center gap-2">
                                                <span class="badge px-3 py-1.5 rounded-pill font-monospace small"
                                                    style="background: rgba(255,255,255,0.05); color: #38bdf8; border: 1px solid rgba(56,189,248,0.3);">
                                                    <i class="bi bi-cpu text-info me-1"></i>Hỗ trợ: BH0001 | Serial
                                                    Laser | #DH
                                                </span>
                                            </div>
                                        </div>

                                        <!-- 3 Thẻ Hướng Dẫn Nghiệp Vụ Chuẩn KTV -->
                                        <div class="row g-3 mb-4">
                                            <div class="col-md-4">
                                                <div class="p-3 rounded-3 h-100"
                                                    style="background: rgba(255,255,255,0.03); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                    <div class="d-flex align-items-center gap-2 text-info fw-bold mb-1">
                                                        <i class="bi bi-search"></i> 1. Tra cứu thời hạn tức thì
                                                    </div>
                                                    <p class="small text-white-50 mb-0">
                                                        Khi gõ mã <strong>BH0001</strong> hoặc Serial Laser, hệ thống
                                                        hiển thị tức thì: ngày mua, ngày kích hoạt, thời hạn (12 tháng)
                                                        và <strong>"Còn lại bao nhiêu ngày bảo hành"</strong> tính đến
                                                        hôm nay.
                                                    </p>
                                                </div>
                                            </div>
                                            <div class="col-md-4">
                                                <div class="p-3 rounded-3 h-100"
                                                    style="background: rgba(255,255,255,0.03); border: 1px solid rgba(245, 158, 11, 0.25);">
                                                    <div
                                                        class="d-flex align-items-center gap-2 text-warning fw-bold mb-1">
                                                        <i class="bi bi-clipboard2-pulse"></i> 2. Cập nhật tiến độ thẩm
                                                        định
                                                    </div>
                                                    <p class="small text-white-50 mb-0">
                                                        Kỹ thuật viên cập nhật 3 trạng thái chuẩn:
                                                        <strong>DANG_XU_LY</strong> (gửi hãng giám định),
                                                        <strong>HIEU_LUC</strong> (chấp nhận đổi vợt mới),
                                                        <strong>TU_CHOI_DO_VA_CHAM</strong> (từ chối va chạm).
                                                    </p>
                                                </div>
                                            </div>
                                            <div class="col-md-4">
                                                <div class="p-3 rounded-3 h-100"
                                                    style="background: rgba(255,255,255,0.03); border: 1px solid rgba(16, 185, 129, 0.25);">
                                                    <div
                                                        class="d-flex align-items-center gap-2 text-success fw-bold mb-1">
                                                        <i class="bi bi-calendar-check"></i> 3. Hẹn ngày trả sản phẩm
                                                    </div>
                                                    <p class="small text-white-50 mb-0">
                                                        Dựa vào tiến độ thẩm định gắn với mã bảo hành, hệ thống
                                                        <strong>tự động phát hành thông báo</strong> trực tiếp gửi đến
                                                        khách hàng đến nhận lại vợt.
                                                    </p>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Thanh Tìm Kiếm Đa Năng Cho KTV & Nhân Viên -->
                                        <form action="${pageContext.request.contextPath}/admin/warranty" method="GET"
                                            class="row g-2 align-items-center">
                                            <div class="col-md-9">
                                                <div class="input-group input-group-lg">
                                                    <span
                                                        class="input-group-text border-end-0 rounded-start-pill text-info"
                                                        style="background: rgba(11, 18, 33, 0.95); border-color: rgba(56, 189, 248, 0.3);"><i
                                                            class="bi bi-upc-scan"></i></span>
                                                    <input type="text" name="serial" id="techWarrantySearchInputV2"
                                                        value="${fn:escapeXml(param.serial)}"
                                                        class="form-control border-start-0 rounded-end-pill font-monospace fs-6 text-white"
                                                        style="background: rgba(11, 18, 33, 0.95); border-color: rgba(56, 189, 248, 0.3);"
                                                        placeholder="Gõ mã BH0001, APAC595, DH1, tên khách hàng hoặc SĐT để tra cứu thời hạn tức thì..."
                                                        onkeyup="instantFilterWarrantyTableV2(this.value)">
                                                </div>
                                            </div>
                                            <div class="col-md-3 d-flex gap-2">
                                                <button type="submit"
                                                    class="btn btn-info btn-lg rounded-pill w-100 fw-bold fs-6 shadow-sm"
                                                    style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border: none;"><i
                                                        class="bi bi-search me-1"></i>Tra Cứu</button>
                                                <c:if test="${not empty param.serial}">
                                                    <a href="${pageContext.request.contextPath}/admin/warranty"
                                                        class="btn btn-dark btn-lg rounded-pill px-3 border"
                                                        style="border-color: rgba(255,255,255,0.2) !important;"
                                                        title="Xóa bộ lọc"><i class="bi bi-x-circle text-white"></i></a>
                                                </c:if>
                                            </div>
                                        </form>
                                    </div>
                                </div>

                                <!-- BẢNG DANH SÁCH BẢO HÀNH GỘP THEO ĐƠN HÀNG (ORDER-CENTRIC V2) -->
                                <div class="card border-0 rounded-4 shadow-sm overflow-hidden admin-glass-card mb-4"
                                    style="background: rgba(15, 23, 42, 0.85); border: 1px solid rgba(56, 189, 248, 0.25) !important;">
                                    <div class="card-header p-3 d-flex justify-content-between align-items-center flex-wrap gap-2"
                                        style="background: rgba(11, 18, 33, 0.95) !important; border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;">
                                        <div class="d-flex align-items-center gap-2">
                                            <h6 class="fw-bold mb-0 text-white"><i
                                                    class="bi bi-shield-lock-fill text-info me-2"></i>Sổ Bộ Bảo Hành Theo Đơn Hàng (${not empty uniqueOrdersCount ? uniqueOrdersCount : fn:length(orderWarrantiesMap)})</h6>
                                            <span class="badge px-2 py-1 font-monospace small"
                                                style="background: rgba(255,255,255,0.05); color: #38bdf8; border: 1px solid rgba(56,189,248,0.3);">
                                                ${fn:length(warranties)} Cây Vợt Khắc Laser
                                            </span>
                                        </div>
                                        <div class="d-flex gap-2 flex-wrap">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle px-2.5 py-1.5 rounded-pill"><i
                                                    class="bi bi-check-circle me-1"></i>Đổi mới / Hiệu lực: ${activeCount}</span>
                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle px-2.5 py-1.5 rounded-pill"><i
                                                    class="bi bi-hourglass-split me-1"></i>Gửi hãng giám định: ${processingCount}</span>
                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1.5 rounded-pill"><i
                                                    class="bi bi-shield-x me-1"></i>Từ chối va chạm: ${rejectedCount}</span>
                                        </div>
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-hover align-middle mb-0 admin-table-luxury"
                                            id="adminWarrantyTableV2" style="min-width: 1050px;">
                                            <thead style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.12); color: #cbd5e1;">
                                                <tr>
                                                    <th class="ps-4 text-center text-nowrap" style="width: 120px; min-width: 110px; white-space: nowrap !important;">MÃ ĐƠN</th>
                                                    <th class="text-start" style="min-width: 220px;">KHÁCH HÀNG &amp; SĐT</th>
                                                    <th style="min-width: 280px;">SẢN PHẨM &amp; SỐ LƯỢNG</th>
                                                    <th class="text-end text-nowrap" style="width: 160px; min-width: 150px; white-space: nowrap !important;">TỔNG TIỀN &amp; NGÀY MUA</th>
                                                    <th class="text-center text-nowrap" style="width: 160px; min-width: 150px; white-space: nowrap !important;">TRẠNG THÁI CHUNG</th>
                                                    <th class="text-center pe-4 text-nowrap" style="width: 220px; min-width: 210px; white-space: nowrap !important;">THAO TÁC BẢO HÀNH</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:choose>
                                                    <c:when test="${not empty orderWarrantiesMap}">
                                                        <c:forEach var="entry" items="${orderWarrantiesMap}">
                                                            <c:set var="orderId" value="${entry.key}" />
                                                            <c:set var="orderRackets" value="${entry.value}" />
                                                            <c:set var="orderObj" value="${orderMap[orderId]}" />
                                                            <c:set var="firstRacket" value="${orderRackets[0]}" />

                                                            <!-- Resolve Customer Info & Avatar -->
                                                            <c:set var="custObj" value="${orderObj != null ? userMap[orderObj.maNguoiDung] : userMap[firstRacket.maKhachHang]}" />
                                                            <c:set var="custName" value="${not empty custObj ? custObj.hoTen : (not empty firstRacket.hoTenKhachHang ? firstRacket.hoTenKhachHang : 'Khách hàng')}" />
                                                            <c:set var="custPhone" value="${not empty custObj and not empty custObj.soDienThoai ? custObj.soDienThoai : firstRacket.soDienThoai}" />
                                                            <c:set var="custAvatar" value="" />
                                                            <c:choose>
                                                                <c:when test="${not empty custObj and not empty custObj.hinhAnh}">
                                                                    <c:set var="custAvatar" value="${fn:startsWith(custObj.hinhAnh, 'http') ? custObj.hinhAnh : pageContext.request.contextPath.concat('/').concat(custObj.hinhAnh)}" />
                                                                </c:when>
                                                                <c:when test="${not empty custObj and not empty custObj.avatarUrl and not fn:endsWith(custObj.avatarUrl, 'default-avatar.svg')}">
                                                                    <c:set var="custAvatar" value="${fn:startsWith(custObj.avatarUrl, 'http') ? custObj.avatarUrl : pageContext.request.contextPath.concat('/').concat(custObj.avatarUrl)}" />
                                                                </c:when>
                                                            </c:choose>

                                                            <!-- Check Overall Status for Order -->
                                                            <c:set var="hasProcessing" value="false" />
                                                            <c:set var="hasRejected" value="false" />
                                                            <c:forEach var="rk" items="${orderRackets}">
                                                                <c:if test="${rk.trangThai == 'DANG_XU_LY'}">
                                                                    <c:set var="hasProcessing" value="true" />
                                                                </c:if>
                                                                <c:if test="${rk.trangThai == 'TU_CHOI_DO_VA_CHAM' || rk.trangThai == 'TU_CHOI_BAO_HANH'}">
                                                                    <c:set var="hasRejected" value="true" />
                                                                </c:if>
                                                            </c:forEach>

                                                            <!-- Concatenate search data for real-time filter -->
                                                            <c:set var="rowSearchData" value="dh${orderId} ${fn:toLowerCase(custName)} ${custPhone}" />
                                                            <c:forEach var="rk" items="${orderRackets}">
                                                                <c:set var="rowSearchData" value="${rowSearchData} ${fn:toLowerCase(rk.maPhieuBaoHanh)} ${fn:toLowerCase(rk.serialVot)} ${fn:toLowerCase(rk.tenSanPham)}" />
                                                            </c:forEach>

                                                            <tr class="warranty-row-v2" data-search="${rowSearchData}">
                                                                <!-- 1. MÃ ĐƠN -->
                                                                <td class="ps-4 text-center text-nowrap" style="white-space: nowrap !important;">
                                                                    <span class="badge font-mono fw-bold"
                                                                        style="background: rgba(11, 18, 33, 0.95); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4); font-size: 0.85rem; padding: 6px 12px; border-radius: 8px;">
                                                                        #DH${orderId}
                                                                    </span>
                                                                    <c:if test="${not empty orderObj and not empty orderObj.phuongThucThanhToan}">
                                                                        <div class="text-white-50 small mt-1 font-mono" style="font-size: 0.7rem;">${orderObj.phuongThucThanhToan}</div>
                                                                    </c:if>
                                                                </td>

                                                                <!-- 2. KHÁCH HÀNG & SĐT (Avatar tròn) -->
                                                                <td class="text-start">
                                                                    <div class="d-flex align-items-center gap-2">
                                                                        <div class="position-relative flex-shrink-0" style="width: 36px; height: 36px;">
                                                                            <c:choose>
                                                                                <c:when test="${not empty custAvatar}">
                                                                                    <img src="${custAvatar}" alt="${fn:escapeXml(custName)}" class="rounded-circle border border-secondary shadow-xs" style="width: 36px; height: 36px; object-fit: cover;" onerror="this.style.display='none';this.nextElementSibling.style.display='flex';">
                                                                                    <div class="rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold justify-content-center align-items-center shadow-xs" style="width: 36px; height: 36px; font-size: 13px; display: none;">${fn:substring(custName, 0, 1)}</div>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <div class="rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold d-flex justify-content-center align-items-center shadow-xs" style="width: 36px; height: 36px; font-size: 13px;">${fn:substring(custName, 0, 1)}</div>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </div>
                                                                        <div class="min-w-0">
                                                                            <div class="fw-bold text-white text-truncate" style="max-width: 170px;" title="${fn:escapeXml(custName)}">${custName}</div>
                                                                            <c:if test="${not empty custPhone}">
                                                                                <div class="text-white-50 small font-mono" style="font-size: 0.73rem;"><i class="bi bi-telephone me-1 text-info"></i>${custPhone}</div>
                                                                            </c:if>
                                                                        </div>
                                                                    </div>
                                                                </td>

                                                                <!-- 3. SẢN PHẨM & SỐ LƯỢNG -->
                                                                <td>
                                                                    <div class="fw-bold text-white text-truncate" style="max-width: 270px;" title="${fn:escapeXml(firstRacket.tenSanPham)}">
                                                                        ${fn:escapeXml(firstRacket.tenSanPham)}
                                                                        <c:if test="${fn:length(orderRackets) > 1}">
                                                                            <span class="badge ms-1" style="background: rgba(255,255,255,0.08); color: #cbd5e1; border: 1px solid rgba(255,255,255,0.15); font-size: 0.72rem; font-weight: 600; border-radius: 8px; padding: 2px 7px;">
                                                                                + ${fn:length(orderRackets) - 1} sản phẩm khác
                                                                            </span>
                                                                        </c:if>
                                                                    </div>
                                                                    <div class="d-flex align-items-center gap-1.5 mt-1 flex-wrap">
                                                                        <span class="badge font-mono" style="background: rgba(16, 185, 129, 0.15); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.35); font-size: 0.72rem; font-weight: 700; border-radius: 6px; padding: 2px 8px;">
                                                                            <i class="bi bi-patch-check-fill me-1"></i>Tổng: ${fn:length(orderRackets)} Vợt Khắc Laser
                                                                        </span>
                                                                        <span class="text-white-50 small font-mono" style="font-size: 0.72rem;">
                                                                            BH: ${firstRacket.thoiHanThang} Tháng
                                                                        </span>
                                                                    </div>
                                                                </td>

                                                                <!-- 4. TỔNG TIỀN & NGÀY MUA -->
                                                                <td class="text-end text-nowrap" style="white-space: nowrap !important;">
                                                                    <c:choose>
                                                                        <c:when test="${not empty orderObj}">
                                                                            <div class="fw-bold text-warning font-mono" style="font-size: 0.95rem;">
                                                                                <fmt:formatNumber value="${orderObj.tongTien}" type="number" groupingUsed="true" /> đồng
                                                                            </div>
                                                                            <div class="text-white-50 small font-mono" style="font-size: 0.73rem;">
                                                                                ${orderObj.ngayDatFormatted}
                                                                            </div>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <div class="fw-bold text-white font-mono" style="font-size: 0.9rem;">
                                                                                Đơn Hàng #${orderId}
                                                                            </div>
                                                                            <div class="text-white-50 small font-mono" style="font-size: 0.73rem;">
                                                                                ${firstRacket.ngayDatHangFormatted}
                                                                            </div>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>

                                                                <!-- 5. TRẠNG THÁI CHUNG -->
                                                                <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                                    <c:choose>
                                                                        <c:when test="${hasProcessing}">
                                                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-3 py-1.5 fw-bold" style="font-size: 0.78rem;">
                                                                                <i class="bi bi-hourglass-split me-1"></i>Đang Giám Định
                                                                            </span>
                                                                        </c:when>
                                                                        <c:when test="${hasRejected}">
                                                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-3 py-1.5 fw-bold" style="font-size: 0.78rem;">
                                                                                <i class="bi bi-shield-x me-1"></i>Từ Chối Va Chạm
                                                                            </span>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-1.5 fw-bold" style="font-size: 0.78rem;">
                                                                                <i class="bi bi-shield-check me-1"></i>Đổi Mới / Hiệu Lực
                                                                            </span>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>

                                                                <!-- 6. THAO TÁC BẢO HÀNH -->
                                                                <td class="text-center pe-4 text-nowrap" style="white-space: nowrap !important;">
                                                                    <button type="button" 
                                                                            class="btn btn-sm text-white font-bold text-xs px-3.5 py-2 rounded-xl shadow-md d-inline-flex align-items-center gap-1.5 text-nowrap"
                                                                            style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border: 1px solid rgba(56, 189, 248, 0.4); box-shadow: 0 4px 14px rgba(2, 132, 199, 0.35);"
                                                                            data-bs-toggle="modal" 
                                                                            data-bs-target="#adminOrderWarrantyModalV2_${orderId}"
                                                                            title="Xem chi tiết bảo hành ${fn:length(orderRackets)} cây vợt của đơn hàng này">
                                                                        <i class="bi bi-shield-check fs-6 text-info"></i>
                                                                        <span>Xem Bảo Hành (${fn:length(orderRackets)} Vợt)</span>
                                                                    </button>
                                                                </td>
                                                            </tr>

                                                            <!-- MODAL V2 CHO ĐƠN HÀNG #DH... -->
                                                            <div class="modal fade" id="adminOrderWarrantyModalV2_${orderId}" tabindex="-1" aria-hidden="true">
                                                                <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
                                                                    <div class="modal-content border-0 shadow-lg text-white" style="border-radius: 20px; background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.35) !important;">
                                                                        <div class="modal-header" style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%); border-bottom: 1px solid rgba(56, 189, 248, 0.25); border-top-left-radius: 20px; border-top-right-radius: 20px;">
                                                                            <div class="d-flex align-items-center gap-2">
                                                                                <i class="bi bi-shield-lock-fill fs-4 text-warning"></i>
                                                                                <div>
                                                                                    <h5 class="modal-title fw-bold mb-0 text-white">Hồ Sơ Bảo Hành Serial Laser - Đơn Hàng #DH${orderId}</h5>
                                                                                    <span class="small text-white-50" style="font-size: 0.78rem;">Mã Serial Khắc Laser Nón Vợt &amp; Mã Bảo Hành Sản Phẩm Chính Hãng</span>
                                                                                </div>
                                                                            </div>
                                                                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                                                        </div>
                                                                        <div class="modal-body p-4" style="background: #0b1221;">
                                                                            <!-- Dải tóm tắt đơn hàng -->
                                                                            <div class="mb-3 d-flex justify-content-between align-items-center flex-wrap gap-2 p-3 rounded-3" style="background: rgba(15, 23, 42, 0.9); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                                <div>
                                                                                    <span class="text-white-50 small">Khách hàng:</span> <strong class="text-white">${custName}</strong>
                                                                                    <c:if test="${not empty custPhone}">
                                                                                        <span class="mx-2 text-white-50">|</span>
                                                                                        <span class="text-white-50 small">SĐT:</span> <strong class="text-info font-mono">${custPhone}</strong>
                                                                                    </c:if>
                                                                                    <span class="mx-2 text-white-50">|</span>
                                                                                    <span class="text-white-50 small">Ngày đặt:</span> <strong class="text-white font-mono">${orderObj != null ? orderObj.ngayDatFormatted : firstRacket.ngayDatHangFormatted}</strong>
                                                                                </div>
                                                                                <div>
                                                                                    <span class="badge px-2.5 py-1 font-mono" style="background: rgba(56, 189, 248, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.3);">Đơn Hàng #DH${orderId}</span>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Danh sách từng cây vợt trong đơn hàng -->
                                                                            <div class="d-flex flex-column gap-3">
                                                                                <c:forEach var="w" items="${orderRackets}">
                                                                                    <c:set var="wImg" value="${not empty w.anhSanPham ? (fn:startsWith(w.anhSanPham, 'http') ? w.anhSanPham : pageContext.request.contextPath.concat('/').concat(w.anhSanPham)) : pageContext.request.contextPath.concat('/assets/img/products/default.jpg')}" />
                                                                                    <div class="p-3 rounded-3" style="background: rgba(15, 23, 42, 0.95); border: 1px solid rgba(56, 189, 248, 0.25);">
                                                                                        <div class="row g-3 align-items-center">
                                                                                            <!-- Thumbnail -->
                                                                                            <div class="col-sm-auto text-center">
                                                                                                <div style="width: 76px; height: 76px; background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.2); border-radius: 12px; display: flex; align-items: center; justify-content: center; padding: 4px;">
                                                                                                    <img src="${wImg}" alt="${fn:escapeXml(w.tenSanPham)}" style="max-height: 68px; max-width: 68px; object-fit: contain;" onerror="this.src='${pageContext.request.contextPath}/assets/img/products/default.jpg'">
                                                                                                </div>
                                                                                            </div>
                                                                                            <!-- Tên Vợt, Thương hiệu -->
                                                                                            <div class="col-sm">
                                                                                                <div class="d-flex align-items-center gap-2 mb-1">
                                                                                                    <span class="badge py-0.5 px-2 font-mono" style="font-size: 0.7rem; background: rgba(56, 189, 248, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.3);">
                                                                                                        ${not empty w.thuongHieu ? w.thuongHieu : 'Chính Hãng'}
                                                                                                    </span>
                                                                                                    <span class="text-white-50 small font-mono">Mã SP: #${w.maSanPham > 0 ? w.maSanPham : 1}</span>
                                                                                                </div>
                                                                                                <h6 class="fw-bold text-white mb-1">${fn:escapeXml(w.tenSanPham)}</h6>
                                                                                                <div class="d-flex flex-wrap gap-2 text-white-50 small">
                                                                                                    <span>Thời hạn: <strong class="text-white font-mono">${w.thoiHanThang} Tháng</strong></span>
                                                                                                    <span>&bull;</span>
                                                                                                    <span>Hết hạn: <strong class="text-white font-mono">${w.ngayHetHanFormatted}</strong></span>
                                                                                                </div>
                                                                                            </div>
                                                                                            <!-- Badge số ngày còn lại & Trạng thái -->
                                                                                            <div class="col-sm-auto text-sm-end">
                                                                                                <div class="mb-1">
                                                                                                    <c:choose>
                                                                                                        <c:when test="${w.soNgayConLai > 0}">
                                                                                                            <span class="badge px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem; background: rgba(16, 185, 129, 0.15); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.35);">
                                                                                                                <i class="bi bi-clock-history me-1"></i>${w.thoiHanConLaiText}
                                                                                                            </span>
                                                                                                        </c:when>
                                                                                                        <c:otherwise>
                                                                                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem;">
                                                                                                                <i class="bi bi-x-circle me-1"></i>Đã hết hạn
                                                                                                            </span>
                                                                                                        </c:otherwise>
                                                                                                    </c:choose>
                                                                                                </div>
                                                                                                <div>
                                                                                                    <c:choose>
                                                                                                        <c:when test="${w.trangThai == 'DANG_XU_LY'}">
                                                                                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                                <i class="bi bi-gear-wide-connected me-1"></i>Đang Giám Định
                                                                                                            </span>
                                                                                                        </c:when>
                                                                                                        <c:when test="${w.trangThai == 'TU_CHOI_DO_VA_CHAM' || w.trangThai == 'TU_CHOI_BAO_HANH'}">
                                                                                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                                <i class="bi bi-x-circle-fill me-1"></i>Từ Chối Va Chạm
                                                                                                            </span>
                                                                                                        </c:when>
                                                                                                        <c:otherwise>
                                                                                                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                                <i class="bi bi-check-circle-fill me-1"></i>Đổi Vợt Mới
                                                                                                            </span>
                                                                                                        </c:otherwise>
                                                                                                    </c:choose>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>

                                                                                        <!-- 2 Mã Bảo Hành Độc Bản -->
                                                                                        <div class="mt-3 pt-3 border-top border-white border-opacity-10">
                                                                                            <div class="p-2.5 rounded-3" style="background: rgba(11, 18, 33, 0.95); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                                                <div class="row g-2">
                                                                                                    <div class="col-md-6">
                                                                                                        <label class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                            <i class="bi bi-qr-code text-info"></i> 1. MÃ TRA CỨU SERIAL LASER (NÓN VỢT):
                                                                                                        </label>
                                                                                                        <div class="d-flex align-items-center justify-content-between p-2 rounded-2" style="background: rgba(15, 23, 42, 0.9); border: 1px dashed rgba(56, 189, 248, 0.4);">
                                                                                                            <span class="font-mono fw-bolder text-info fs-6">${fn:escapeXml(w.serialVot)}</span>
                                                                                                            <button type="button" class="btn btn-sm text-info ms-auto p-0 border-0"
                                                                                                                onclick="copyText('${fn:escapeXml(w.serialVot)}')" title="Sao chép Mã Serial">
                                                                                                                <i class="bi bi-clipboard"></i>
                                                                                                            </button>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                    <div class="col-md-6">
                                                                                                        <label class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                            <i class="bi bi-shield-check text-success"></i> 2. MÃ PHIẾU BẢO HÀNH SẢN PHẨM:
                                                                                                        </label>
                                                                                                        <div class="d-flex align-items-center justify-content-between p-2 rounded-2" style="background: rgba(15, 23, 42, 0.9); border: 1px dashed rgba(16, 185, 129, 0.4);">
                                                                                                            <span class="font-mono fw-bolder text-success fs-6">${fn:escapeXml(w.maPhieuBaoHanh)}</span>
                                                                                                            <button type="button" class="btn btn-sm text-success ms-auto p-0 border-0"
                                                                                                                onclick="copyText('${fn:escapeXml(w.maPhieuBaoHanh)}')" title="Sao chép Mã Phiếu BH">
                                                                                                                <i class="bi bi-clipboard"></i>
                                                                                                            </button>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>

                                                                                        <!-- Chi Tiết Biên Bản KTV & Nút Thao Tác Thẩm Định -->
                                                                                        <div class="mt-3 pt-2 d-flex justify-content-between align-items-center flex-wrap gap-2">
                                                                                            <div class="small">
                                                                                                <c:if test="${not empty w.lyDoBaoHanh}">
                                                                                                    <span class="text-white-50">KH báo:</span> <strong class="text-danger me-2">${fn:escapeXml(w.lyDoBaoHanh)}</strong>
                                                                                                </c:if>
                                                                                                <c:if test="${not empty w.ketQuaThamDinh}">
                                                                                                    <span class="text-white-50">KTV:</span> <strong class="text-success">${fn:escapeXml(w.ketQuaThamDinh)}</strong>
                                                                                                </c:if>
                                                                                                <c:if test="${not empty w.ngayHenTra}">
                                                                                                    <span class="badge px-2 py-0.5 rounded-pill font-mono ms-2" style="background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4);">
                                                                                                        <i class="bi bi-calendar-check me-1"></i>Hẹn trả: ${w.ngayHenTraFormatted}
                                                                                                    </span>
                                                                                                </c:if>
                                                                                            </div>
                                                                                            <div>
                                                                                                <button type="button" 
                                                                                                        class="btn btn-sm btn-outline-info rounded-pill px-3 py-1.5 fw-bold shadow-xs d-inline-flex align-items-center gap-1"
                                                                                                        data-id="${w.maBaoHanh}"
                                                                                                        data-code="${fn:escapeXml(w.maPhieuBaoHanh)}"
                                                                                                        data-serial="${fn:escapeXml(w.serialVot)}"
                                                                                                        data-product="${fn:escapeXml(w.tenSanPham)}"
                                                                                                        data-status="${fn:escapeXml(w.trangThai)}"
                                                                                                        data-assessment="${fn:escapeXml(w.ketQuaThamDinh)}"
                                                                                                        data-remaining="${w.thoiHanConLaiText}"
                                                                                                        data-hentra="${w.ngayHenTraFormatted}"
                                                                                                        onclick="openAssessModalFromOrderModalV2(this, 'adminOrderWarrantyModalV2_${orderId}')">
                                                                                                    <i class="bi bi-clipboard2-pulse"></i>
                                                                                                    <span>Thẩm Định &amp; Hẹn Trả</span>
                                                                                                </button>
                                                                                            </div>
                                                                                        </div>
                                                                                    </div>
                                                                                </c:forEach>
                                                                            </div>
                                                                        </div>
                                                                        <div class="modal-footer p-3 border-top border-white border-opacity-10" style="background: #0f172a;">
                                                                            <button type="button" class="btn btn-dark rounded-pill px-4 border border-secondary" data-bs-dismiss="modal">Đóng</button>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </c:forEach>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <tr>
                                                            <td colspan="6" class="text-center py-5 text-white-50">
                                                                <i class="bi bi-inbox fs-1 d-block mb-2 text-secondary"></i>
                                                                Không tìm thấy hồ sơ bảo hành nào phù hợp với từ khóa tra cứu.
                                                            </td>
                                                        </tr>
                                                    </c:otherwise>
                                                </c:choose>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>

</main>
                            <jsp:include page="/views/layout/footer_v2.jsp" />
                        </div>
                    </div>

                    <!-- Modal Kích Hoạt Serial Mới -->
                    <div class="modal fade" id="createWarrantyModal" tabindex="-1" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered modal-lg">
                            <div class="modal-content rounded-4 border-0 shadow"
                                style="background: #0f172a; border: 1px solid rgba(56, 189, 248, 0.3) !important;">
                                <form action="${pageContext.request.contextPath}/admin/warranty" method="POST">
                                    <input type="hidden" name="action" value="create" />
                                    <div class="modal-header border-bottom p-4"
                                        style="border-color: rgba(255,255,255,0.1) !important;">
                                        <h5 class="modal-title fw-bold text-white"><i
                                                class="bi bi-patch-check-fill text-info me-2"></i>Kích Hoạt Bảo Hành
                                            Serial Mới</h5>
                                        <button type="button" class="btn-close btn-close-white"
                                            data-bs-dismiss="modal"></button>
                                    </div>
                                    <div class="modal-body p-4 text-white">
                                        <div class="row g-3">
                                            <div class="col-md-6">
                                                <label class="form-label fw-semibold">Mã Khắc Laser Nón Vợt <span
                                                        class="text-danger">*</span></label>
                                                <input type="text" name="serialVot" required
                                                    class="form-control rounded-3 font-monospace bg-dark text-white border-secondary"
                                                    placeholder="VD: YNX-88D-2026-XXXX">
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label fw-semibold">Thời Hạn Bảo Hành (Tháng)</label>
                                                <select name="thoiHanThang"
                                                    class="form-select rounded-3 bg-dark text-white border-secondary">
                                                    <option value="12">12 Tháng (Chính Hãng Phổ Biến)</option>
                                                    <option value="6">6 Tháng (Tiêu Chuẩn)</option>
                                                </select>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label fw-semibold">Mã Đơn Hàng (Số) <span
                                                        class="text-danger">*</span></label>
                                                <input type="number" name="maDonHang" required
                                                    class="form-control rounded-3 bg-dark text-white border-secondary"
                                                    placeholder="VD: 1">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label fw-semibold">Mã Khách Hàng (Số) <span
                                                        class="text-danger">*</span></label>
                                                <input type="number" name="maKhachHang" required
                                                    class="form-control rounded-3 bg-dark text-white border-secondary"
                                                    placeholder="VD: 2">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label fw-semibold">Mã Sản Phẩm Vợt <span
                                                        class="text-danger">*</span></label>
                                                <input type="number" name="maSanPham" required
                                                    class="form-control rounded-3 bg-dark text-white border-secondary"
                                                    placeholder="VD: 1">
                                            </div>
                                            <div class="col-12">
                                                <label class="form-label fw-semibold">Tên Sản Phẩm Vợt Cầu Lông <span
                                                        class="text-danger">*</span></label>
                                                <input type="text" name="tenSanPham" required
                                                    class="form-control rounded-3 bg-dark text-white border-secondary"
                                                    placeholder="VD: Vợt Cầu Lông Yonex Astrox 88D Pro 2026">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer border-top p-3"
                                        style="border-color: rgba(255,255,255,0.1) !important;">
                                        <button type="button" class="btn btn-outline-light rounded-pill px-4"
                                            data-bs-dismiss="modal">Đóng</button>
                                        <button type="submit" class="btn btn-info rounded-pill px-4 fw-bold">Xác Nhận
                                            Kích Hoạt</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>

                    <!-- MODAL THẨM ĐỊNH TIẾN ĐỘ & HẸN NGÀY TRẢ SẢN PHẨM CHO KỸ THUẬT VIÊN V2 -->
                    <div class="modal fade" id="assessModalV2" tabindex="-1" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered modal-lg">
                            <div class="modal-content rounded-4 border-0 shadow-lg"
                                style="background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.4) !important;">
                                <form action="${pageContext.request.contextPath}/admin/warranty" method="POST">
                                    <input type="hidden" name="action" value="assess" />
                                    <input type="hidden" name="id" id="assessIdV2" />

                                    <div class="modal-header border-bottom p-4"
                                        style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border-top-left-radius: 16px; border-top-right-radius: 16px;">
                                        <div class="text-white">
                                            <h5 class="modal-title fw-bold mb-1 d-flex align-items-center gap-2">
                                                <i class="bi bi-shield-check fs-4 text-warning"></i>
                                                Cập Nhật Tiến Độ Thẩm Định &amp; Hẹn Ngày Trả Vợt (V2)
                                            </h5>
                                            <span class="small opacity-80" style="font-size: 0.8rem;">Dành cho Kỹ thuật
                                                viên &amp; Nhân viên: Tự động gửi thông báo đến Khách hàng khi
                                                lưu</span>
                                        </div>
                                        <button type="button" class="btn-close btn-close-white"
                                            data-bs-dismiss="modal"></button>
                                    </div>

                                    <div class="modal-body p-4 text-white" style="background: #090d16;">
                                        <!-- Thẻ Tóm Tắt 2 Mã & Sản Phẩm -->
                                        <div class="p-3 rounded-3 mb-3 shadow-xs"
                                            style="background: rgba(255,255,255,0.03); border: 1px solid rgba(56, 189, 248, 0.25);">
                                            <div class="row g-2 align-items-center">
                                                <div class="col-sm-6">
                                                    <div class="text-white-50 small">Cây vợt:</div>
                                                    <h6 class="fw-bold text-white mb-1" id="assessProductNameV2">Tên Vợt
                                                    </h6>
                                                    <div class="d-flex align-items-center gap-2">
                                                        <span class="badge code-warranty-badge-v2"
                                                            id="assessCodeBadgeV2">BH0001</span>
                                                        <span class="badge serial-tag"
                                                            id="assessSerialBadgeV2">APAC595</span>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6 text-sm-end">
                                                    <div class="text-white-50 small">Thời hạn bảo hành:</div>
                                                    <span
                                                        class="badge bg-success-subtle text-success border border-success-subtle px-2.5 py-1 rounded-pill fw-bold"
                                                        id="assessRemainingTextV2">
                                                        Còn lại ... ngày bảo hành
                                                    </span>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- 1. Cập nhật tiến độ thẩm định -->
                                        <div class="mb-3">
                                            <label class="form-label fw-bold text-white">
                                                <i class="bi bi-flag-fill text-warning me-1"></i> 1. Tiến Độ Xử Lý &amp;
                                                Trạng Thái Thẩm Định <span class="text-danger">*</span>
                                            </label>
                                            <select name="trangThai" id="assessStatusV2"
                                                class="form-select form-select-lg rounded-3 fs-6 bg-dark text-white border-secondary"
                                                required>
                                                <option value="DANG_XU_LY">DANG_XU_LY - Đang gửi hãng giám định vết nứt
                                                    (Chờ kết quả soi carbon)</option>
                                                <option value="HIEU_LUC">HIEU_LUC - Chấp nhận bảo hành đổi vợt mới (Lỗi
                                                    kết cấu nhà sản xuất)</option>
                                                <option value="TU_CHOI_DO_VA_CHAM">TU_CHOI_DO_VA_CHAM - Từ chối bảo hành
                                                    do đấu kiếm/va chạm ngoài sân</option>
                                            </select>
                                        </div>

                                        <!-- 2. Biên bản kết quả thẩm định -->
                                        <div class="mb-3">
                                            <label class="form-label fw-bold text-white">
                                                <i class="bi bi-file-earmark-medical text-info me-1"></i> 2. Biên Bản Kỹ
                                                Thuật / Kết Quả Giám Định Chi Tiết
                                            </label>
                                            <textarea name="ketQuaThamDinh" id="assessResultV2"
                                                class="form-control rounded-3 bg-dark text-white border-secondary"
                                                rows="3"
                                                placeholder="Ghi rõ chi tiết: Vết nứt góc mấy giờ, tình trạng sợi carbon, biến dạng gen cước hoặc kết luận chính thức từ đại diện Yonex/Victor..."></textarea>
                                        </div>

                                        <!-- 3. Hẹn ngày trả sản phẩm -->
                                        <div class="mb-3">
                                            <div class="d-flex justify-content-between align-items-center mb-1">
                                                <label class="form-label fw-bold text-white mb-0">
                                                    <i class="bi bi-calendar-event text-success me-1"></i> 3. Hẹn Ngày
                                                    Trả Sản Phẩm Cho Khách Hàng
                                                </label>
                                                <div class="d-flex gap-1">
                                                    <button type="button"
                                                        class="btn btn-xs btn-outline-info py-0 px-2 rounded-pill small"
                                                        onclick="setFastAppointmentDateV2(3)">+3 Ngày</button>
                                                    <button type="button"
                                                        class="btn btn-xs btn-outline-info py-0 px-2 rounded-pill small"
                                                        onclick="setFastAppointmentDateV2(7)">+7 Ngày</button>
                                                    <button type="button"
                                                        class="btn btn-xs btn-outline-info py-0 px-2 rounded-pill small"
                                                        onclick="setFastAppointmentDateV2(14)">+14 Ngày</button>
                                                </div>
                                            </div>
                                            <input type="date" name="ngayHenTra" id="assessNgayHenTraV2"
                                                class="form-control rounded-3 bg-dark text-white border-secondary">
                                            <span class="text-white-50 small" style="font-size: 0.75rem;">Hệ thống sẽ
                                                đồng bộ ngày hẹn trả vào thông báo tài khoản của khách.</span>
                                        </div>

                                        <!-- Ghi chú tự động gửi thông báo -->
                                        <div class="alert alert-info py-2.5 px-3 rounded-3 small mb-0 d-flex align-items-center gap-2"
                                            style="background: rgba(14, 165, 233, 0.15); border: 1px solid rgba(56, 189, 248, 0.4); color: #bae6fd;">
                                            <i class="bi bi-bell-fill fs-5 text-info"></i>
                                            <div>
                                                <strong>Tự Động Gửi Thông Báo:</strong> Khi bấm lưu, hệ thống sẽ tự động
                                                phát hành thông báo thời gian thực về tài khoản Khách Hàng kèm mã bảo
                                                hành, kết quả thẩm định và ngày hẹn trả vợt.
                                            </div>
                                        </div>
                                    </div>

                                    <div class="modal-footer border-top p-3"
                                        style="border-color: rgba(255,255,255,0.1) !important; background: #0b1221;">
                                        <button type="button" class="btn btn-outline-light rounded-pill px-4"
                                            data-bs-dismiss="modal">Đóng</button>
                                        <button type="submit" class="btn btn-info rounded-pill px-4 fw-bold">
                                            <i class="bi bi-check2-circle me-1"></i>Lưu Tiến Độ &amp; Phát Hành Thông
                                            Báo
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
                    <script>
                        function copyText(txt) {
                            if (!txt) return;
                            navigator.clipboard.writeText(txt).then(function () {
                                var toastEl = document.createElement('div');
                                toastEl.className = 'position-fixed bottom-0 end-0 p-3';
                                toastEl.style.zIndex = '9999';
                                toastEl.innerHTML = '<div class="toast align-items-center text-white bg-info border-0 show" role="alert"><div class="d-flex"><div class="toast-body"><i class="bi bi-clipboard-check me-2"></i>Đã sao chép: <strong>' + txt + '</strong></div></div></div>';
                                document.body.appendChild(toastEl);
                                setTimeout(function () { toastEl.remove(); }, 2500);
                            });
                        }

                        function instantFilterWarrantyTableV2(val) {
                            var filter = (val || '').trim().toLowerCase();
                            var rows = document.querySelectorAll('#adminWarrantyTableV2 tbody tr.warranty-row-v2');
                            rows.forEach(function (row) {
                                var searchData = row.getAttribute('data-search') || '';
                                if (!filter || searchData.indexOf(filter) > -1) {
                                    row.style.display = '';
                                } else {
                                    row.style.display = 'none';
                                }
                            });
                        }

                        function setFastAppointmentDateV2(plusDays) {
                            var d = new Date();
                            d.setDate(d.getDate() + plusDays);
                            var yyyy = d.getFullYear();
                            var mm = String(d.getMonth() + 1).padStart(2, '0');
                            var dd = String(d.getDate()).padStart(2, '0');
                            document.getElementById('assessNgayHenTraV2').value = yyyy + '-' + mm + '-' + dd;
                        }

                        
        function openAssessModalFromOrderModalV2(btn, parentModalId) {
            var parentModalEl = document.getElementById(parentModalId);
            if (parentModalEl) {
                var modalInstance = bootstrap.Modal.getInstance(parentModalEl);
                if (modalInstance) {
                    modalInstance.hide();
                }
            }
            setTimeout(function() {
                openAssessModalV2(btn);
            }, 300);
        }
    
                        function openAssessModalV2(btnOrId, serial, status) {
                            var assessId = btnOrId;
                            var assessCode = 'BH0001';
                            var assessSerial = serial || '';
                            var assessProduct = 'Sản phẩm vợt';
                            var assessStatus = status || 'DANG_XU_LY';
                            var assessAssessment = '';
                            var assessRemaining = 'Còn bảo hành';
                            var assessHenTra = '';

                            if (btnOrId && btnOrId.dataset) {
                                assessId = btnOrId.dataset.id || '';
                                assessCode = btnOrId.dataset.code || ('BH' + assessId);
                                assessSerial = btnOrId.dataset.serial || '';
                                assessProduct = btnOrId.dataset.product || 'Vợt Cầu Lông';
                                assessStatus = btnOrId.dataset.status || 'DANG_XU_LY';
                                assessAssessment = btnOrId.dataset.assessment || '';
                                assessRemaining = btnOrId.dataset.remaining || 'Còn bảo hành';
                                assessHenTra = btnOrId.dataset.hentra || '';
                            }

                            document.getElementById('assessIdV2').value = assessId;
                            document.getElementById('assessCodeBadgeV2').textContent = assessCode;
                            document.getElementById('assessSerialBadgeV2').textContent = assessSerial;
                            document.getElementById('assessProductNameV2').textContent = assessProduct;
                            document.getElementById('assessStatusV2').value = assessStatus;
                            document.getElementById('assessResultV2').value = assessAssessment;
                            document.getElementById('assessRemainingTextV2').textContent = assessRemaining;

                            if (assessHenTra && assessHenTra.indexOf('/') > -1) {
                                var parts = assessHenTra.split('/');
                                if (parts.length === 3) {
                                    document.getElementById('assessNgayHenTraV2').value = parts[2] + '-' + parts[1] + '-' + parts[0];
                                }
                            } else {
                                document.getElementById('assessNgayHenTraV2').value = '';
                            }

                            new bootstrap.Modal(document.getElementById('assessModalV2')).show();
                        }

                        // Backward compatibility for generic calls
                        function openAssessModal(btnOrId, serial, status) {
                            openAssessModalV2(btnOrId, serial, status);
                        }
                    </script>
                    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
                </body>

                </html>