<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Liên Hệ - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1">
    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
        }
        
        /* Cấu hình Full Màn Hình */
        html, body {
            width: 100% !important;
            max-width: 100% !important;
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; 
            background-color: #060911; 
            color: #f8fafc; 
        }

        .heading-font { font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; }
        .font-mono { font-family: 'JetBrains Mono', monospace; }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <div class="admin-shell">
        <!-- Sidebar -->
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

        <div class="admin-main-wrap">
            <!-- Header -->
            <jsp:include page="/views/layout/admin_header_v2.jsp" />

            <main class="admin-main-content">
                <!-- VIP PRO 2026 Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden mb-4 p-4 p-lg-5 text-white">
                    <i class="bi bi-headset hero-ambient-icon position-absolute end-0 bottom-0 opacity-10" style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>
                    <div class="position-relative z-1">
                        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                            <div>
                                <div class="d-flex align-items-center gap-2 mb-2">
                                    <span class="vip-hologram-tag"><i class="bi bi-chat-heart-fill me-1"></i>CUSTOMER CARE 24/7</span>
                                    <span class="live-beacon-pulse"><span class="pulse-dot bg-success"></span>LIVE FEEDBACK</span>
                                </div>
                                <h2 class="hero-title fw-black tracking-tight mb-2">
                                    Quản Lý <span class="vip-shimmer-text-gold">Liên Hệ &amp; Phản Hồi</span>
                                </h2>
                                <p class="hero-subtitle mb-0 text-white-50 max-w-700">
                                    Theo dõi luồng hỗ trợ người dùng, kiểm duyệt thắc mắc và điều phối tư vấn khách hàng tốc độ cao.
                                </p>
                            </div>
                            <div class="d-flex align-items-center gap-3">
                                <button type="button" class="btn btn-outline-light rounded-pill px-4 py-2.5 shadow-sm fw-bold d-flex align-items-center gap-2 backdrop-blur-md" onclick="exportContactTable()">
                                    <i class="bi bi-file-earmark-excel fs-5 text-success"></i> Xuất Excel
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Thông báo (Alerts) -->
                <c:if test="${not empty sessionScope.successMessage}">
                    <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 border-0 mb-4" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i>${sessionScope.successMessage}
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="successMessage" scope="session"/>
                </c:if>
                <c:if test="${not empty sessionScope.errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show shadow-sm rounded-4 border-0 mb-4" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${sessionScope.errorMessage}
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="errorMessage" scope="session"/>
                </c:if>

                <!-- Thanh tìm kiếm và bộ lọc nhanh -->
                <div class="card admin-glass-card border-0 rounded-4 mb-4 w-100 shadow-sm">
                    <div class="card-body p-3">
                        <div class="row g-3 align-items-center">
                            <div class="col-md-7">
                                <div class="input-group">
                                    <span class="input-group-text  border-end-0 rounded-start-pill ps-3"><i class="bi bi-search text-muted"></i></span>
                                    <input type="text" id="searchContact" class="form-control border-start-0 rounded-end-pill ps-0" placeholder="Tìm kiếm theo tên khách hàng, email, SĐT, chủ đề...">
                                </div>
                            </div>
                            <div class="col-md-5">
                                <select id="filterStatus" class="form-select rounded-pill">
                                    <option value="">-- Tất cả trạng thái --</option>
                                    <option value="đã xử lý">Đã xử lý</option>
                                    <option value="chờ xử lý">Chờ xử lý</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Bảng dữ liệu liên hệ -->
                <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4 w-100">
                    <div class="table-responsive w-100">
                        <table class="table admin-table-luxury table-hover align-middle mb-0" id="contactTable" style="min-width: 1050px;">
                            <thead>
                                <tr>
                                    <th class="ps-4 text-start font-mono text-nowrap" style="width: 80px;">ID</th>
                                    <th class="text-start" style="min-width: 170px;">Khách Hàng</th>
                                    <th class="text-start" style="min-width: 180px;">Thông Tin Liên Hệ</th>
                                    <th class="text-start" style="min-width: 160px;">Chủ Đề</th>
                                    <th class="text-center font-mono text-nowrap" style="width: 160px;">Ngày Gửi</th>
                                    <th class="text-center text-nowrap" style="width: 140px;">Trạng Thái</th>
                                    <th class="pe-4 text-end text-nowrap" style="width: 100px;">Hành Động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listContact}" var="c">
                                    <tr>
                                        <td class="ps-4 text-start fw-bold text-primary font-mono text-nowrap">#${c.maLienHe}</td>
                                        <td class="text-start"><strong>${fn:escapeXml(c.hoTen)}</strong></td>
                                        <td class="text-start font-mono">
                                            <div class="small text-secondary">
                                                <div><i class="bi bi-envelope me-1 text-muted"></i> ${fn:escapeXml(c.email)}</div>
                                                <div><i class="bi bi-telephone me-1 text-muted"></i> ${fn:escapeXml(c.soDienThoai)}</div>
                                            </div>
                                        </td>
                                        <td class="text-start">
                                            <span class="badge bg-secondary-subtle text-secondary border px-2 py-1">${fn:escapeXml(c.chuDeCanHoTro)}</span>
                                        </td>
                                        <td class="text-center text-muted font-mono small text-nowrap"><fmt:formatDate value="${c.ngayTao}" pattern="dd/MM/yyyy HH:mm"/></td>
                                        <td class="text-center text-nowrap">
                                            <c:choose>
                                                <c:when test="${c.trangThai}">
                                                    <span class="badge bg-success-subtle text-success-emphasis rounded-pill px-3 py-1.5 fw-bold text-nowrap">Đã xử lý</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-warning-subtle text-warning-emphasis rounded-pill px-3 py-1.5 fw-bold text-nowrap">Chờ xử lý</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="pe-4 text-end text-nowrap">
                                            <button type="button" class="action-icon-btn btn-outline-primary shadow-sm" data-bs-toggle="modal" data-bs-target="#viewModal${c.maLienHe}" title="Xem chi tiết liên hệ">
                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </td>
                                    </tr>
                                        
                                        <!-- Modal View Contact -->
                                        <div class="modal fade" id="viewModal${c.maLienHe}" tabindex="-1" aria-hidden="true">
                                            <div class="modal-dialog modal-dialog-centered modal-lg">
                                                <div class="modal-content border-0 shadow-xxl rounded-4 text-start overflow-hidden">
                                                    <div class="modal-header bg-dark text-white px-4 py-3 align-items-center">
                                                        <div>
                                                            <h5 class="modal-title fw-bold mb-0">
                                                                <i class="bi bi-chat-left-text text-warning me-2"></i>Chi Tiết Liên Hệ <span class="text-warning">#${c.maLienHe}</span>
                                                            </h5>
                                                            <span class="text-white-50 small">Xem thông tin chi tiết và phản hồi từ khách hàng</span>
                                                        </div>
                                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                                    </div>
                                                    <div class="modal-body p-4 ">
                                                        <div class="row g-3 mb-3">
                                                            <div class="col-md-6">
                                                                <div class="p-3  rounded-3 shadow-sm h-100">
                                                                    <span class="text-muted small d-block mb-1">Khách hàng gửi</span>
                                                                    <h6 class="fw-bold text-white mb-2">${fn:escapeXml(c.hoTen)}</h6>
                                                                    <div class="small text-secondary">
                                                                        <div class="mb-1"><i class="bi bi-telephone text-success me-2"></i><strong>SĐT:</strong> ${fn:escapeXml(c.soDienThoai)}</div>
                                                                        <div><i class="bi bi-envelope text-primary me-2"></i><strong>Email:</strong> ${fn:escapeXml(c.email)}</div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="p-3  rounded-3 shadow-sm h-100">
                                                                    <span class="text-muted small d-block mb-1">Thông tin yêu cầu</span>
                                                                    <div class="mb-2"><strong>Chủ đề:</strong> <span class=" border text-white">${fn:escapeXml(c.chuDeCanHoTro)}</span></div>
                                                                    <div class="small text-muted"><strong>Thời gian:</strong> <fmt:formatDate value="${c.ngayTao}" pattern="dd/MM/yyyy HH:mm:ss"/></div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        
                                                        <div class="card border-0 shadow-sm rounded-3">
                                                            <div class="card-body p-3">
                                                                <span class="text-muted small d-block mb-2 font-monospace fw-bold uppercase">Nội dung chi tiết:</span>
                                                                <div class="p-3  rounded-3 text-secondary border" style="white-space: pre-wrap;">${fn:escapeXml(c.noiDungChiTiet)}</div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="modal-footer border-0  px-4 py-3 d-flex justify-content-between">
                                                        <div>
                                                            <c:choose>
                                                                <c:when test="${not c.trangThai}">
                                                                    <form action="${pageContext.request.contextPath}/admin/contacts" method="POST" class="d-inline">
                                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                                        <input type="hidden" name="action" value="updateStatus">
                                                                        <input type="hidden" name="id" value="${c.maLienHe}">
                                                                        <input type="hidden" name="status" value="true">
                                                                        <button type="submit" class="btn btn-success rounded-pill px-4 shadow-sm">
                                                                            <i class="bi bi-check2-circle me-1"></i> Đánh dấu Đã xử lý
                                                                        </button>
                                                                    </form>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <form action="${pageContext.request.contextPath}/admin/contacts" method="POST" class="d-inline">
                                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                                        <input type="hidden" name="action" value="updateStatus">
                                                                        <input type="hidden" name="id" value="${c.maLienHe}">
                                                                        <input type="hidden" name="status" value="false">
                                                                        <button type="submit" class="btn btn-outline-warning rounded-pill px-4 shadow-sm">
                                                                            <i class="bi bi-clock-history me-1"></i> Đánh dấu Chờ xử lý
                                                                        </button>
                                                                    </form>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                        <button type="button" class="btn btn-secondary rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </tbody>
                            </table>
                            
                            <c:if test="${empty listContact}">
                                <div class="text-center p-5 text-muted">
                                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                    <p class="mb-0">Chưa có liên hệ nào từ khách hàng.</p>
                                </div>
                            </c:if>
                    </div>
                    
                    <!-- Card Footer Information Bar -->
                    <div class="px-4 py-3 -subtle border-top d-flex justify-content-between align-items-center">
                        <span class="text-muted small fw-medium">
                            <i class="bi bi-headset text-success me-1"></i>Hệ thống chăm sóc khách hàng và phản hồi trực tuyến
                        </span>
                        <span class="badge  text-secondary border px-3 py-1.5 rounded-pill font-mono">
                            Tổng: ${listContact.size()} liên hệ
                        </span>
                    </div>
                </div>
            </main>
            
            <!-- Footer -->
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            // Sắp xếp danh sách theo ID giảm dần (mới nhất lên đầu)
            const tbody = document.querySelector("#contactTable tbody");
            if (tbody) {
                const rows = Array.from(tbody.querySelectorAll("tr"));
                rows.sort((rowA, rowB) => {
                    const idAElement = rowA.querySelector("td.fw-bold.text-primary");
                    const idBElement = rowB.querySelector("td.fw-bold.text-primary");
                    if (!idAElement || !idBElement) return 0;
                    const idA = parseInt(idAElement.textContent.replace("#", "").trim()) || 0;
                    const idB = parseInt(idBElement.textContent.replace("#", "").trim()) || 0;
                    return idB - idA;
                });
                rows.forEach(row => tbody.appendChild(row));
            }

            // Live Search & Filter Script
            const searchInput = document.getElementById("searchContact");
            const filterStatus = document.getElementById("filterStatus");
            const tableRows = document.querySelectorAll("#contactTable tbody tr");

            function filterContacts() {
                const keyword = searchInput ? searchInput.value.toLowerCase().trim() : "";
                const status = filterStatus ? filterStatus.value.toLowerCase() : "";
                
                tableRows.forEach(row => {
                    if(row.children.length === 1) return;
                    const textContent = row.textContent.toLowerCase();
                    const statusCell = row.querySelector("td:nth-child(6)").textContent.toLowerCase();
                    
                    const matchKeyword = textContent.includes(keyword);
                    const matchStatus = status === "" || statusCell.includes(status);
                    
                    row.style.display = (matchKeyword && matchStatus) ? "" : "none";
                });
            }

            if(searchInput) searchInput.addEventListener("input", filterContacts);
            if(filterStatus) filterStatus.addEventListener("change", filterContacts);
        });

        // Hàm hỗ trợ xuất Excel cơ bản từ bảng dữ liệu
        function exportContactTable() {
            let table = document.getElementById("contactTable");
            let html = table.outerHTML;
            let url = 'data:application/vnd.ms-excel,' + encodeURIComponent(html);
            let downloadLink = document.createElement("a");
            downloadLink.href = url;
            downloadLink.download = 'DanhSachLienHe_' + new Date().toISOString().slice(0,10) + '.xls';
            document.body.appendChild(downloadLink);
            downloadLink.click();
            document.body.removeChild(downloadLink);
        }
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>