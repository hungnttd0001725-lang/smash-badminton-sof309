<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dịch Vụ Đan Vợt Cầu Lông - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css" />
    <style>
        .badge-tiepnhan { background: #e0f2fe; color: #0369a1; border: 1px solid #bae6fd; }
        .badge-dangdan { background: #fef3c7; color: #b45309; border: 1px solid #fde68a; }
        .badge-hoanthanh { background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; }
        .badge-datra { background: rgba(15, 23, 42, 0.6); color: #475569; border: 1px solid #e2e8f0; }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <div class="admin-shell">
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />
        <div class="admin-main-wrap">
            <jsp:include page="/views/layout/admin_header_v2.jsp" />

            <main class="admin-main-content">
                <!-- Apex 2026 VIP PRO Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                    <div class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block pointer-events-none">
                        <i class="bi bi-activity" style="font-size: 8rem; color: #10b981; line-height: 0;"></i>
                    </div>
                    <div class="position-relative" style="z-index: 2;">
                        <div class="d-flex align-items-center gap-2 mb-2">
                            <span class="vip-hologram-tag">
                                <i class="bi bi-activity me-1"></i>Xưởng Đan Vợt &amp; Kỹ Thuật
                            </span>
                            <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1" style="background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.3);">
                                <span class="live-beacon-pulse me-1"></span>
                                Điện Tử Yonex &amp; Haribito 4 Nút
                            </span>
                        </div>
                        <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                            Dịch Vụ Căng Cước <span class="vip-shimmer-text-gold">Đan Vợt Pro</span>
                        </h2>
                        <p class="admin-hero-sub text-white-50 mb-0">
                            Quy trình căng cước máy điện tử chuẩn Yonex 4 nút &amp; Haribito Nhật Bản, chuyển đổi chuẩn Kg/Lbs.
                        </p>
                    </div>
                    <div class="d-flex align-items-center gap-2 flex-wrap position-relative" style="z-index: 2;">
                        <a href="${pageContext.request.contextPath}/technician" class="btn btn-outline-light rounded-pill px-3 py-2.5 fw-semibold shadow-sm">
                            <i class="bi bi-tools me-1 text-info"></i> Bàn Làm Việc KTV
                        </a>
                        <button type="button" class="btn btn-emerald-glow rounded-pill px-4 py-2.5 fw-bold shadow-lg text-white" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);" data-bs-toggle="modal" data-bs-target="#createTicketModal">
                            <i class="bi bi-plus-circle-fill me-1"></i> Tiếp Nhận Đan Vợt
                        </button>
                    </div>
                </div>

                <!-- Alert Messages -->
                <c:if test="${not empty sessionScope.successMessage}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i>${sessionScope.successMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="successMessage" scope="session" />
                </c:if>
                <c:if test="${not empty sessionScope.errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${sessionScope.errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="errorMessage" scope="session" />
                </c:if>

                <!-- KPI Status Cards VIP PRO Vivid -->
                <div class="row g-3 mb-4">
                    <div class="col-6 col-md-3">
                        <a href="${pageContext.request.contextPath}/admin/stringing?status=TIEP_NHAN" class="mini-stat-card mini-stat-cyan card p-4 h-100 border-0 text-decoration-none d-block">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Chờ Đan (Tiếp Nhận)</div>
                                    <div class="fw-black font-mono mt-1 counter-val" data-count="${totalReceived}" style="font-size: 2rem;">${totalReceived}</div>
                                    <div style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Mới tiếp nhận</div>
                                </div>
                                <div class="kpi-icon-bubble"><i class="bi bi-hourglass-top fs-4"></i></div>
                            </div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="${pageContext.request.contextPath}/admin/stringing?status=DANG_DAN" class="mini-stat-card mini-stat-gold card p-4 h-100 border-0 text-decoration-none d-block">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Đang Căng Trên Máy</div>
                                    <div class="fw-black font-mono mt-1 counter-val" data-count="${totalStringing}" style="font-size: 2rem;">${totalStringing}</div>
                                    <div style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">KTV đang xử lý</div>
                                </div>
                                <div class="kpi-icon-bubble"><i class="bi bi-gear-wide-connected fs-4"></i></div>
                            </div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="${pageContext.request.contextPath}/admin/stringing?status=HOAN_THANH" class="mini-stat-card mini-stat-emerald card p-4 h-100 border-0 text-decoration-none d-block">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Đã Xong (Chờ Trả)</div>
                                    <div class="fw-black font-mono mt-1 counter-val" data-count="${totalCompleted}" style="font-size: 2rem;">${totalCompleted}</div>
                                    <div style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Sẵn sàng trả khách</div>
                                </div>
                                <div class="kpi-icon-bubble"><i class="bi bi-check-circle fs-4"></i></div>
                            </div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="${pageContext.request.contextPath}/admin/stringing?status=DA_TRA_KHACH" class="mini-stat-card mini-stat-indigo card p-4 h-100 border-0 text-decoration-none d-block">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Đã Trả Khách</div>
                                    <div class="fw-black font-mono mt-1 counter-val" data-count="${totalReturned}" style="font-size: 2rem;">${totalReturned}</div>
                                    <div style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Hoàn tất dịch vụ</div>
                                </div>
                                <div class="kpi-icon-bubble"><i class="bi bi-bag-check fs-4"></i></div>
                            </div>
                        </a>
                    </div>
                </div>

                <!-- Tickets Table Full Width 100% -->
                <div class="card border-0 rounded-4 shadow-sm overflow-hidden admin-glass-card w-100 mb-4" style="background: rgba(11, 18, 33, 0.95); border: 1px solid rgba(255, 255, 255, 0.1) !important;">
                    <div class="card-header p-3.5 d-flex justify-content-between align-items-center flex-wrap gap-2" style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.1);">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-list-stars text-warning fs-5"></i>
                            <h6 class="fw-bold mb-0 text-white font-heading">Danh Sách Phiếu Căng Cước Đan Vợt</h6>
                            <span class="badge rounded-pill bg-info-subtle text-info small">Dữ liệu SQL thật 100%</span>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <a href="${pageContext.request.contextPath}/admin/stringing" class="btn btn-sm btn-outline-light rounded-pill px-3">Tất cả</a>
                            <a href="${pageContext.request.contextPath}/admin/stringing?status=CHO_BAO_GIA" class="btn btn-sm btn-outline-warning rounded-pill px-3">Chờ Báo Giá (${totalAwaitingQuote})</a>
                        </div>
                    </div>
                    <div class="table-responsive w-100">
                        <table class="table table-hover align-middle mb-0 admin-table-luxury w-100" style="background: transparent;">
                            <thead style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.12); color: #cbd5e1;">
                                <tr>
                                    <th class="ps-3 py-3 text-nowrap" style="width: 100px;">Mã Phiếu</th>
                                    <th class="py-3" style="min-width: 160px;">Khách Hàng</th>
                                    <th class="py-3" style="min-width: 200px;">Cây Vợt &amp; Loại Cước</th>
                                    <th class="py-3 text-center text-nowrap" style="width: 110px;">Mức Căng</th>
                                    <th class="py-3 text-nowrap" style="width: 160px;">Kỹ Thuật Viên</th>
                                    <th class="py-3 text-end text-nowrap" style="width: 120px;">Tổng Phí</th>
                                    <th class="py-3 text-center text-nowrap" style="width: 130px;">Trạng Thái</th>
                                    <th class="py-3 text-end pe-3 text-nowrap" style="width: 140px;">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty tickets}">
                                        <c:forEach var="t" items="${tickets}">
                                            <tr style="border-bottom: 1px solid rgba(255, 255, 255, 0.06);">
                                                <td class="ps-3 fw-bold font-monospace text-nowrap">
                                                    <span class="badge font-mono px-2 py-1" style="background: rgba(14, 165, 233, 0.2); color: #38bdf8; border: 1px solid rgba(14, 165, 233, 0.35); font-size: 0.84rem;">#DV-${t.maPhieuDan}</span>
                                                </td>
                                                <td>
                                                    <div class="fw-semibold text-white">${fn:escapeXml(t.tenKhachHang)}</div>
                                                    <div class="small text-white-50 font-monospace"><i class="bi bi-telephone text-info me-1"></i>${fn:escapeXml(t.soDienThoai)}</div>
                                                </td>
                                                <td>
                                                    <div class="fw-medium text-white d-flex align-items-center gap-1.5">
                                                        <span class="text-warning">🏸</span>
                                                        <span>${fn:escapeXml(t.tenVot)}</span>
                                                    </div>
                                                    <div class="small text-white-50"><i class="bi bi-lightning-charge text-warning me-1"></i>${fn:escapeXml(t.loaiCuoc)} <span class="badge bg-secondary-subtle text-light ms-1">${fn:escapeXml(t.kieuDan)}</span></div>
                                                </td>
                                                <td class="text-center text-nowrap">
                                                    <span class="badge font-mono px-2 py-1 rounded-pill" style="background: rgba(6, 182, 212, 0.2); color: #67e8f9; border: 1px solid rgba(6, 182, 212, 0.4); font-size: 0.82rem;">
                                                        ${t.soKyCangKg} kg <span class="opacity-75">(${t.soKyCangLbs} lbs)</span>
                                                    </span>
                                                </td>
                                                <td class="text-nowrap">
                                                    <div class="dropdown d-inline-block">
                                                        <button class="btn btn-sm btn-outline-secondary rounded-pill dropdown-toggle px-2.5 py-1 small text-light" type="button" data-bs-toggle="dropdown" aria-expanded="false" style="border-color: rgba(255,255,255,0.2);">
                                                            <i class="bi bi-person-gear text-info me-1"></i>
                                                            <span class="fw-semibold">${not empty t.kyThuatVien ? fn:escapeXml(t.kyThuatVien) : 'Chờ phân công'}</span>
                                                        </button>
                                                        <ul class="dropdown-menu shadow border-0 rounded-3 p-2" style="min-width: 230px; background: #0f172a; border: 1px solid rgba(255,255,255,0.15) !important;">
                                                            <li class="dropdown-header small text-uppercase fw-bold text-white-50"><i class="bi bi-tools me-1 text-warning"></i>Phân công Thợ đan</li>
                                                            <c:forEach var="tech" items="${technicians}">
                                                                <li>
                                                                    <form action="${pageContext.request.contextPath}/admin/stringing" method="POST" class="m-0 p-0">
                                                                        <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                        <input type="hidden" name="action" value="assignTechnician" />
                                                                        <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                        <input type="hidden" name="kyThuatVien" value="${tech.hoTen}" />
                                                                        <button type="submit" class="dropdown-item rounded-2 py-1.5 small text-white ${t.kyThuatVien == tech.hoTen ? 'active bg-success' : ''}">
                                                                            <i class="bi bi-person-check me-2 text-success"></i>${fn:escapeXml(tech.hoTen)}
                                                                        </button>
                                                                    </form>
                                                                </li>
                                                            </c:forEach>
                                                            <li>
                                                                <form action="${pageContext.request.contextPath}/admin/stringing" method="POST" class="m-0 p-0">
                                                                    <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                    <input type="hidden" name="action" value="assignTechnician" />
                                                                    <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                    <input type="hidden" name="kyThuatVien" value="Nguyễn Văn Thợ Đan" />
                                                                    <button type="submit" class="dropdown-item rounded-2 py-1.5 small text-white ${t.kyThuatVien == 'Nguyễn Văn Thợ Đan' ? 'active bg-success' : ''}">
                                                                        <i class="bi bi-tools me-2 text-warning"></i>Nguyễn Văn Thợ Đan (KTV)
                                                                    </button>
                                                                </form>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </td>
                                                <td class="text-end fw-bold font-monospace text-nowrap" style="color: #34d399;">
                                                    <fmt:formatNumber value="${t.tongChiPhi}" pattern="#,##0" />&nbsp;đồng
                                                </td>
                                                <td class="text-center text-nowrap">
                                                    <c:choose>
                                                        <c:when test="${t.trangThai == 'CHO_BAO_GIA'}">
                                                            <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(245, 158, 11, 0.2); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.4);"><i class="bi bi-hourglass-split me-1"></i>Chờ Báo Giá</span>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'CHO_THANH_TOAN'}">
                                                            <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(239, 68, 68, 0.2); color: #f87171; border: 1px solid rgba(239, 68, 68, 0.4);"><i class="bi bi-credit-card-2-front me-1"></i>Chờ Khách TT</span>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'DA_THANH_TOAN'}">
                                                            <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.4);"><i class="bi bi-check2-all me-1"></i>Đã TT (Chờ Đan)</span>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'TIEP_NHAN'}">
                                                            <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4);"><i class="bi bi-inbox me-1"></i>Tiếp Nhận</span>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'DANG_DAN'}">
                                                            <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(245, 158, 11, 0.2); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.4);"><i class="bi bi-gear-wide-connected spinner-border spinner-border-sm me-1" style="animation-duration: 2s;"></i>Đang Căng</span>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'HOAN_THANH'}">
                                                            <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.4);"><i class="bi bi-check-circle-fill me-1"></i>Xong (Chờ Trả)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge rounded-pill px-2.5 py-1" style="background: rgba(99, 102, 241, 0.2); color: #a5b4fc; border: 1px solid rgba(99, 102, 241, 0.4);"><i class="bi bi-bag-check-fill me-1"></i>Đã Trả Khách</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end pe-3 text-nowrap">
                                                    <c:choose>
                                                        <c:when test="${t.trangThai == 'CHO_BAO_GIA'}">
                                                            <button type="button" class="btn btn-sm rounded-pill px-3 py-1 fw-bold text-dark shadow-sm" style="background: linear-gradient(135deg, #fbbf24, #f59e0b); border: none;" onclick="openQuoteModal('${t.maPhieuDan}', '${fn:escapeXml(t.tenKhachHang)}', '${fn:escapeXml(t.tenVot)}', '${fn:escapeXml(t.loaiCuoc)}', '${t.giaCuoc}', '${t.tienCong}')">
                                                                <i class="bi bi-tag-fill me-1"></i>Báo Giá
                                                            </button>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'CHO_THANH_TOAN'}">
                                                            <form action="${pageContext.request.contextPath}/admin/stringing" method="POST" class="d-inline">
                                                                <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                <input type="hidden" name="action" value="confirmPayment" />
                                                                <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                <button type="submit" class="btn btn-sm btn-outline-success rounded-pill px-2.5 py-1 fw-bold" title="Xác nhận khách đã nộp tiền">
                                                                    <i class="bi bi-cash me-1"></i>Thu Tiền
                                                                </button>
                                                            </form>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'DA_THANH_TOAN' or t.trangThai == 'TIEP_NHAN'}">
                                                            <form action="${pageContext.request.contextPath}/admin/stringing" method="POST" class="d-inline">
                                                                <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                <input type="hidden" name="action" value="updateStatus" />
                                                                <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                <input type="hidden" name="trangThai" value="DANG_DAN" />
                                                                <button type="submit" class="btn btn-sm rounded-pill px-2.5 py-1 fw-bold text-dark shadow-sm" style="background: linear-gradient(135deg, #fbbf24, #f59e0b); border: none;">
                                                                    <i class="bi bi-play-fill me-1"></i>Lên Máy
                                                                </button>
                                                            </form>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'DANG_DAN'}">
                                                            <form action="${pageContext.request.contextPath}/admin/stringing" method="POST" class="d-inline">
                                                                <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                <input type="hidden" name="action" value="updateStatus" />
                                                                <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                <input type="hidden" name="trangThai" value="HOAN_THANH" />
                                                                <button type="submit" class="btn btn-sm btn-outline-success rounded-pill px-2.5 py-1 fw-bold">
                                                                    <i class="bi bi-check2 me-1"></i>Xong
                                                                </button>
                                                            </form>
                                                        </c:when>
                                                        <c:when test="${t.trangThai == 'HOAN_THANH'}">
                                                            <form action="${pageContext.request.contextPath}/admin/stringing" method="POST" class="d-inline">
                                                                <input type="hidden" name="csrfToken" value="${csrfToken}" />
                                                                <input type="hidden" name="action" value="updateStatus" />
                                                                <input type="hidden" name="id" value="${t.maPhieuDan}" />
                                                                <input type="hidden" name="trangThai" value="DA_TRA_KHACH" />
                                                                <button type="submit" class="btn btn-sm btn-success rounded-pill px-2.5 py-1 fw-bold shadow-sm" style="background: linear-gradient(135deg, #10b981, #059669); border: none;">
                                                                    <i class="bi bi-box-arrow-up-right me-1"></i>Trả Khách
                                                                </button>
                                                            </form>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-white-50 small"><i class="bi bi-check-all text-success me-1"></i>Xong</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="8" class="text-center py-5 text-white-50">
                                                <i class="bi bi-inbox fs-1 d-block mb-2 text-info"></i>
                                                Chưa có phiếu đan vợt nào trong danh mục này. Dữ liệu hoàn toàn từ hệ thống thật.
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

    <!-- Modal Báo Giá Cho Admin -->
    <div class="modal fade" id="quoteModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg" style="background: #0f172a; border: 1.5px solid rgba(56, 189, 248, 0.4) !important; color: #fff;">
                <form action="${pageContext.request.contextPath}/admin/stringing" method="POST">
                    <input type="hidden" name="csrfToken" value="${csrfToken}" />
                    <input type="hidden" name="action" value="submitQuote" />
                    <input type="hidden" name="id" id="quoteTicketIdInput" />
                    <div class="modal-header border-secondary border-opacity-50 p-3.5">
                        <h5 class="modal-title fw-bold text-info font-heading"><i class="bi bi-cash-stack me-2"></i>Báo Giá Đan Vợt #DV-<span id="quoteModalTicketId"></span></h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="p-3 rounded-3 mb-3" style="background: #1e293b; border: 1px solid rgba(255,255,255,0.08);">
                            <div class="small text-white-50 mb-1">Khách hàng: <strong class="text-white" id="quoteCustomerName"></strong></div>
                            <div class="small text-white-50 mb-1">Sản phẩm / Vợt: <strong class="text-white" id="quoteRacketName"></strong></div>
                            <div class="small text-white-50">Loại cước: <strong class="text-info" id="quoteStringName"></strong></div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label text-white-50 small fw-semibold">Giá cước đan (đồng) <span class="text-danger">*</span></label>
                            <input type="number" name="giaCuoc" id="quoteGiaCuocInput" required min="0" step="5000" class="form-control text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);">
                        </div>
                        <div class="mb-3">
                            <label class="form-label text-white-50 small fw-semibold">Tiền công căng máy điện tử (đồng) <span class="text-danger">*</span></label>
                            <input type="number" name="tienCong" id="quoteTienCongInput" required min="0" step="5000" value="30000" class="form-control text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);">
                        </div>
                        <div class="mb-3">
                            <label class="form-label text-white-50 small fw-semibold">Ghi chú kiểm tra tình trạng vợt gửi khách</label>
                            <textarea name="ghiChu" class="form-control text-white" rows="2" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" placeholder="VD: Khung vợt tốt, gen mới, cước căng 10.5kg chuẩn 4 nút..."></textarea>
                        </div>
                    </div>
                    <div class="modal-footer border-secondary border-opacity-50 p-3">
                        <button type="button" class="btn btn-secondary rounded-pill px-4" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-success fw-bold rounded-pill px-4" style="background: linear-gradient(135deg, #10b981, #059669); border: none;"><i class="bi bi-send-fill me-1"></i>Gửi Báo Giá &amp; Thông Báo Khách</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Tạo Phiếu Đan Vợt -->
    <div class="modal fade" id="createTicketModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content rounded-4 border-0 shadow-lg" style="background: #0f172a; border: 1.5px solid rgba(56, 189, 248, 0.4) !important; color: #fff;">
                <form action="${pageContext.request.contextPath}/admin/stringing" method="POST">
                    <input type="hidden" name="csrfToken" value="${csrfToken}" />
                    <input type="hidden" name="action" value="create" />
                    <div class="modal-header border-secondary border-opacity-50 p-4">
                        <h5 class="modal-title fw-bold text-white font-heading"><i class="bi bi-activity text-warning me-2"></i>Phiếu Tiếp Nhận Đan Vợt Mới</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold text-white-50 small">Tên Khách Hàng <span class="text-danger">*</span></label>
                                <input type="text" name="tenKhachHang" required class="form-control rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" placeholder="Họ và tên khách gửi vợt">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold text-white-50 small">Số Điện Thoại <span class="text-danger">*</span></label>
                                <input type="text" name="soDienThoai" required class="form-control rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" placeholder="09xxxxxxxx">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold text-white-50 small">Tên Cây Vợt <span class="text-danger">*</span></label>
                                <input type="text" name="tenVot" required class="form-control rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" placeholder="VD: Yonex Astrox 88D Pro 4U">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold text-white-50 small">Loại Dây Cước <span class="text-danger">*</span></label>
                                <select name="loaiCuoc" class="form-select rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);">
                                    <option value="Yonex BG65Ti">Yonex BG65Ti (Bền bỉ, nảy êm)</option>
                                    <option value="Yonex BG80">Yonex BG80 (Mặt vợt đanh, trợ lực cao)</option>
                                    <option value="Yonex Exbolt 65">Yonex Exbolt 65 (Tốc độ, âm thanh đã tai)</option>
                                    <option value="Victor VBS-66N">Victor VBS-66N (Kiểm soát cầu chuẩn)</option>
                                    <option value="Lining No.1">Lining No.1 (Âm thanh nổ vang cực đã)</option>
                                    <option value="Khách Tự Mang Dây">Khách Tự Mang Cước Riêng (Chỉ tính tiền công)</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold text-white-50 small">Số Ký Căng (Kg) <span class="text-danger">*</span></label>
                                <input type="number" step="0.5" name="soKyCangKg" required class="form-control rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" value="11.0">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold text-white-50 small">Kiểu Đan Dây</label>
                                <select name="kieuDan" class="form-select rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);">
                                    <option value="4 Nút Yonex">4 Nút Yonex Chuẩn Quốc Tế</option>
                                    <option value="2 Nút Cổ Điển">2 Nút Cổ Điển</option>
                                    <option value="Haribito Nhật Bản">Haribito Nhật Bản (Bảo vệ khung)</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold text-white-50 small">Kỹ Thuật Viên Đan</label>
                                <select name="kyThuatVien" class="form-select rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);">
                                    <option value="Nguyễn Văn Thợ Đan">Nguyễn Văn Thợ Đan (Kỹ thuật viên)</option>
                                    <c:forEach var="tech" items="${technicians}">
                                        <c:if test="${tech.hoTen != 'Nguyễn Văn Thợ Đan'}">
                                            <option value="${fn:escapeXml(tech.hoTen)}">${fn:escapeXml(tech.hoTen)}</option>
                                        </c:if>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold text-white-50 small">Giá Tiền Cước (VND)</label>
                                <input type="number" step="1000" name="giaCuoc" class="form-control rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" value="140000">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold text-white-50 small">Tiền Công Căng Máy Điện Tử (VND)</label>
                                <input type="number" step="1000" name="tienCong" class="form-control rounded-3 text-white" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" value="40000">
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-semibold text-white-50 small">Ghi Chú Vợt Khi Nhận</label>
                                <textarea name="ghiChu" class="form-control rounded-3 text-white" rows="2" style="background: #1e293b; border-color: rgba(255,255,255,0.2);" placeholder="Ghi chú vết trầy xước sẵn có của khung vợt trước khi đan..."></textarea>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-secondary border-opacity-50 p-3">
                        <button type="button" class="btn btn-secondary rounded-pill px-4" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-warning text-dark fw-bold rounded-pill px-4"><i class="bi bi-save me-1"></i>Lập Phiếu Đan</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <script>
        function openQuoteModal(id, custName, racket, strName, giaCuoc, tienCong) {
            document.getElementById('quoteModalTicketId').innerText = id;
            document.getElementById('quoteTicketIdInput').value = id;
            document.getElementById('quoteCustomerName').innerText = custName;
            document.getElementById('quoteRacketName').innerText = racket;
            document.getElementById('quoteStringName').innerText = strName;
            document.getElementById('quoteGiaCuocInput').value = giaCuoc && parseInt(giaCuoc) > 0 ? giaCuoc : 130000;
            document.getElementById('quoteTienCongInput').value = tienCong && parseInt(tienCong) > 0 ? tienCong : 30000;
            const modal = new bootstrap.Modal(document.getElementById('quoteModal'));
            modal.show();
        }
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
