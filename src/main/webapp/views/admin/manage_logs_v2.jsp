<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Nhật Ký Hoạt Động (Audit Logs) - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1" />
    <style>
        :root {
            --primary-color: #0284c7;
            --bg-body: #f8fafc;
            --surface-color: #ffffff;
            --border-color: #e2e8f0;
            --radius-lg: 16px;
        }
        body {
            background-color: var(--bg-body);
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            color: #f8fafc;
        }
        .badge-table {
            font-weight: 700;
            font-size: 0.75rem;
            padding: 4px 10px;
            border-radius: 6px;
            text-transform: uppercase;
        }
        .table-sanpham { background: #e0f2fe; color: #0284c7; }
        .table-donhang { background: #ffedd5; color: #ea580c; }
        .table-thanhtoan { background: #dcfce7; color: #16a34a; }
        .table-nguoidung { background: #f3e8ff; color: #9333ea; }
        .table-default { background: rgba(15, 23, 42, 0.6); color: #475569; }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <div class="admin-shell">
        <!-- Sidebar -->
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

        <!-- Main Content Wrapper (Header on top, Content in middle, Footer at bottom) -->
        <div class="admin-main-wrap">
            <!-- Admin Top Header Info Bar -->
            <jsp:include page="/views/layout/admin_header_v2.jsp" />

            <!-- Main Content Container -->
            <main class="admin-main-content">
                <!-- VIP PRO 2026 Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden mb-4 p-4 p-lg-5 text-white">
                    <i class="bi bi-shield-check hero-ambient-icon position-absolute end-0 bottom-0 opacity-10" style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>
                    <div class="position-relative z-1">
                        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                            <div>
                                <div class="d-flex align-items-center gap-2 mb-2">
                                    <span class="vip-hologram-tag"><i class="bi bi-shield-lock-fill me-1"></i>SECURITY &amp; AUDIT</span>
                                    <span class="live-beacon-pulse"><span class="pulse-dot bg-success"></span>REALTIME TELEMETRY</span>
                                </div>
                                <h2 class="hero-title fw-black tracking-tight mb-2">
                                    Nhật Ký Hoạt Động &amp; <span class="vip-shimmer-text-gold">Audit Logs</span>
                                </h2>
                                <p class="hero-subtitle mb-0 text-white-50 max-w-700">
                                    Ghi nhận toàn vẹn lịch sử thao tác, truy vết thay đổi cơ sở dữ liệu và quản trị an toàn thông tin theo chuẩn Enterprise.
                                </p>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <a href="${pageContext.request.contextPath}/admin/logs?action=export&keyword=${fn:escapeXml(param.keyword)}&table=${fn:escapeXml(param.table)}&fromDate=${fn:escapeXml(param.fromDate)}&toDate=${fn:escapeXml(param.toDate)}"
                                   class="btn btn-outline-light rounded-pill px-4 py-2.5 shadow-sm fw-bold d-inline-flex align-items-center gap-2 backdrop-blur-md">
                                    <i class="bi bi-file-earmark-spreadsheet text-success fs-5"></i>Xuất File CSV
                                </a>
                                <button type="button" class="btn btn-outline-danger bg-dark text-white border border-secondary border-opacity-25 bg-opacity-10 text-white rounded-pill px-3.5 py-2.5 shadow-sm fw-bold d-inline-flex align-items-center gap-1.5" data-bs-toggle="modal" data-bs-target="#clearAllLogsModal">
                                    <i class="bi bi-trash3 text-danger"></i>Xóa toàn bộ
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Filter Card -->
                <div class="card admin-glass-card border-0 rounded-4 shadow-sm p-3.5 mb-4">
                    <form action="${pageContext.request.contextPath}/admin/logs" method="GET" class="row g-2.5 align-items-center m-0">
                        <div class="col-md-4">
                            <div class="input-group input-group-sm">
                                <span class="input-group-text  border-end-0 rounded-start-3"><i class="bi bi-search text-muted"></i></span>
                                <input type="text" name="keyword" class="form-control border-start-0 rounded-end-3" placeholder="Tìm kiếm hành động..." value="${fn:escapeXml(keyword)}" />
                            </div>
                        </div>
                        <div class="col-md-3">
                            <select name="table" class="form-select form-select-sm rounded-3">
                                <option value="">-- Tất cả bảng dữ liệu --</option>
                                <option value="san_pham" ${selectedTable == 'san_pham' ? 'selected' : ''}>Sản Phẩm (san_pham)</option>
                                <option value="don_hang" ${selectedTable == 'don_hang' ? 'selected' : ''}>Đơn Hàng (don_hang)</option>
                                <option value="thanh_toan" ${selectedTable == 'thanh_toan' ? 'selected' : ''}>Thanh Toán (thanh_toan)</option>
                                <option value="nguoi_dung" ${selectedTable == 'nguoi_dung' ? 'selected' : ''}>Người Dùng (nguoi_dung)</option>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <input type="date" name="fromDate" class="form-control form-control-sm rounded-3" value="${fn:escapeXml(fromDate)}" title="Từ ngày" />
                        </div>
                        <div class="col-md-2">
                            <input type="date" name="toDate" class="form-control form-control-sm rounded-3" value="${fn:escapeXml(toDate)}" title="Đến ngày" />
                        </div>
                        <div class="col-md-1">
                            <button type="submit" class="btn btn-sm btn-success rounded-pill w-100 fw-bold shadow-sm">Lọc</button>
                        </div>
                    </form>
                </div>

                <!-- Table Container -->
                <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4">
                    <div class="p-3.5 px-4 border-bottom d-flex justify-content-between align-items-center ">
                        <span class="text-white"><i class="bi bi-clock-history me-1.5 text-success"></i>Lịch Sử Ghi Nhận</span>
                        <span class="badge  text-secondary border px-3 py-1.5 rounded-pill shadow-sm font-mono">${totalLogs} bản ghi ghi nhận</span>
                    </div>

                    <div class="table-responsive">
                        <table class="table admin-table-luxury table-hover align-middle mb-0" style="min-width: 950px;">
                            <thead>
                                <tr>
                                    <th style="width: 100px; white-space: nowrap !important;" class="ps-4 text-start font-mono text-nowrap">Mã Log</th>
                                    <th style="width: 150px; white-space: nowrap !important;" class="text-start font-mono text-nowrap">Người Thực Hiện</th>
                                    <th style="width: 160px; white-space: nowrap !important;" class="text-center font-mono text-nowrap">Bảng Tác Động</th>
                                    <th style="min-width: 250px;" class="text-start">Chi Tiết Hành Động</th>
                                    <th style="width: 190px; white-space: nowrap !important;" class="text-center font-mono text-nowrap">Thời Gian</th>
                                    <th style="width: 90px; white-space: nowrap !important;" class="text-end pe-4 text-nowrap">Xóa</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty logs}">
                                        <tr>
                                            <td colspan="6" class="text-center py-5 text-muted">
                                                <i class="bi bi-inbox fs-2 d-block mb-2 text-secondary opacity-50"></i>
                                                Chưa có dữ liệu nhật ký hệ thống nào phù hợp.
                                            </td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="log" items="${logs}">
                                            <tr>
                                                <td class="ps-4 text-start font-mono fw-bold text-primary text-nowrap">#${log.maLog}</td>
                                                <td class="text-start font-mono text-nowrap">
                                                    <span class=" border px-2.5 py-1.5 rounded-pill font-mono text-nowrap text-white">
                                                        <c:choose>
                                                            <c:when test="${not empty log.maNguoiDung and log.maNguoiDung > 0}">
                                                                <i class="bi bi-person-circle me-1 text-secondary"></i>User #${log.maNguoiDung}
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="text-muted fst-italic"><i class="bi bi-cpu me-1 text-secondary"></i>Hệ thống</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                </td>
                                                <td class="text-center font-mono text-nowrap">
                                                    <c:choose>
                                                        <c:when test="${log.bangTacDong == 'san_pham'}"><span class="badge-table table-sanpham font-mono">${log.bangTacDong}</span></c:when>
                                                        <c:when test="${log.bangTacDong == 'don_hang'}"><span class="badge-table table-donhang font-mono">${log.bangTacDong}</span></c:when>
                                                        <c:when test="${log.bangTacDong == 'thanh_toan'}"><span class="badge-table table-thanhtoan font-mono">${log.bangTacDong}</span></c:when>
                                                        <c:when test="${log.bangTacDong == 'nguoi_dung'}"><span class="badge-table table-nguoidung font-mono">${log.bangTacDong}</span></c:when>
                                                        <c:otherwise><span class="badge-table table-default font-mono">${log.bangTacDong}</span></c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-start small fw-semibold text-dark">${fn:escapeXml(log.hanhDong)}</td>
                                                <td class="text-center small text-muted font-mono text-nowrap">
                                                    <i class="bi bi-clock me-1"></i><fmt:formatDate value="${log.thoiGian}" pattern="dd/MM/yyyy HH:mm:ss" />
                                                </td>
                                                <td class="text-end pe-4 text-nowrap">
                                                    <div class="d-flex justify-content-end text-nowrap">
                                                        <form action="${pageContext.request.contextPath}/admin/logs" method="POST" class="d-inline m-0" onsubmit="return confirm('Bạn có chắc chắn muốn xóa bản ghi log này?');">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                            <input type="hidden" name="action" value="delete" />
                                                            <input type="hidden" name="logId" value="${log.maLog}" />
                                                            <button type="submit" class="action-icon-btn btn-outline-danger shadow-sm" title="Xóa log">
                                                                <i class="bi bi-trash3-fill"></i>
                                                            </button>
                                                        </form>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <div class="p-3.5 border-top d-flex justify-content-center ">
                            <nav>
                                <ul class="pagination pagination-sm mb-0 gap-1">
                                    <c:if test="${currentPage > 1}">
                                        <li class="page-item">
                                            <a class="page-link rounded-2" href="${pageContext.request.contextPath}/admin/logs?page=${currentPage - 1}&keyword=${fn:escapeXml(keyword)}&table=${fn:escapeXml(selectedTable)}&fromDate=${fn:escapeXml(fromDate)}&toDate=${fn:escapeXml(toDate)}">&laquo;</a>
                                        </li>
                                    </c:if>
                                    <c:forEach begin="1" end="${totalPages}" var="p">
                                        <c:if test="${p >= currentPage - 2 && p <= currentPage + 2}">
                                            <li class="page-item ${p == currentPage ? 'active' : ''}">
                                                <a class="page-link rounded-2" href="${pageContext.request.contextPath}/admin/logs?page=${p}&keyword=${fn:escapeXml(keyword)}&table=${fn:escapeXml(selectedTable)}&fromDate=${fn:escapeXml(fromDate)}&toDate=${fn:escapeXml(toDate)}">${p}</a>
                                            </li>
                                        </c:if>
                                    </c:forEach>
                                    <c:if test="${currentPage < totalPages}">
                                        <li class="page-item">
                                            <a class="page-link rounded-2" href="${pageContext.request.contextPath}/admin/logs?page=${currentPage + 1}&keyword=${fn:escapeXml(keyword)}&table=${fn:escapeXml(selectedTable)}&fromDate=${fn:escapeXml(fromDate)}&toDate=${fn:escapeXml(toDate)}">&raquo;</a>
                                        </li>
                                    </c:if>
                                </ul>
                            </nav>
                        </div>
                    </c:if>
                </div>
            </main>

            <!-- Footer at bottom -->
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <!-- Modal Confirm Clear All Logs -->
    <div class="modal fade" id="clearAllLogsModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content modal-content-glass rounded-4 border-0 shadow-lg">
                <div class="modal-header border-bottom p-4">
                    <h5 class="modal-title fw-bold text-danger"><i class="bi bi-exclamation-triangle-fill me-2"></i>Xác Nhận Xóa Toàn Bộ Nhật Ký</h5>
                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <p class="text-secondary mb-0">Hành động này sẽ xóa vĩnh viễn toàn bộ lịch sử thao tác hệ thống và không thể khôi phục. Bạn có chắc chắn muốn tiếp tục?</p>
                </div>
                <div class="modal-footer border-top p-3">
                    <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Hủy</button>
                    <form action="${pageContext.request.contextPath}/admin/logs" method="POST">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                        <input type="hidden" name="action" value="clearAll" />
                        <button type="submit" class="btn btn-danger rounded-pill px-4">Xóa Tất Cả</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
