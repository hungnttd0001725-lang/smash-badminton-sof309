<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Điểm Thưởng - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3.3 & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <!-- Custom Admin CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1">
    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
        }
        body { 
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; 
            background-color: #060911; 
            color: #f8fafc; 
        }
        .heading-font { font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; }
        .font-mono { font-family: 'JetBrains Mono', monospace; }
        .card-apex { 
            background: rgba(15, 23, 42, 0.9); 
            border: 1px solid #e2e8f0; 
            border-radius: 20px; 
            box-shadow: 0 10px 25px -5px rgba(15, 23, 42, 0.04); 
            overflow: hidden; 
        }
        .table-apex th { 
            font-size: 0.76rem; 
            font-weight: 700; 
            text-transform: uppercase; 
            letter-spacing: 0.05em; 
            color: #64748b; 
            background: #060911; 
            border-bottom: 2px solid #e2e8f0; 
            padding: 1rem 1.25rem; 
        }
        .table-apex td { 
            padding: 1.1rem 1.25rem; 
            vertical-align: middle; 
            border-bottom: 1px solid #f1f5f9; 
            font-size: 0.9rem; 
        }
        .table-apex tbody tr:hover { background-color: #060911; }
        .modal-content { border-radius: 1.25rem !important; overflow: hidden; border: none; }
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
                <!-- VIP PRO 2026 Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden mb-4 p-4 p-lg-5 text-white">
                    <i class="bi bi-trophy-fill hero-ambient-icon position-absolute end-0 bottom-0 opacity-10" style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>
                    <div class="position-relative z-1">
                        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                            <div>
                                <div class="d-flex align-items-center gap-2 mb-2">
                                    <span class="vip-hologram-tag"><i class="bi bi-gem me-1"></i>VIP CLUB &amp; LOYALTY</span>
                                    <span class="live-beacon-pulse"><span class="pulse-dot bg-success"></span>AUTO SYNC</span>
                                </div>
                                <h2 class="hero-title fw-black tracking-tight mb-2">
                                    Quản Lý <span class="vip-shimmer-text-gold">Điểm Thưởng &amp; Hạng VIP</span>
                                </h2>
                                <p class="hero-subtitle mb-0 text-white-50 max-w-700">
                                    Hệ thống Loyalty Points tự động quy đổi từ đơn hàng thành công, kích hoạt ưu đãi thăng hạng thành viên VIP Club.
                                </p>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <form action="${pageContext.request.contextPath}/admin/rewards" method="post" style="display:inline;">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                    <input type="hidden" name="action" value="sync">
                                    <button type="submit" class="btn btn-warning rounded-pill px-4 py-2.5 shadow-lg fw-bold text-dark d-flex align-items-center gap-2" title="Đồng bộ điểm tất cả khách hàng từ doanh số đơn hoàn thành">
                                        <i class="bi bi-arrow-repeat fs-5"></i> Đồng Bộ Toàn Bộ Điểm
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search Card -->
                <div class="card admin-glass-card border-0 rounded-4 shadow-sm p-4 mb-4">
                    <div class="row g-3 align-items-center">
                        <div class="col-md-8">
                            <div class="input-group">
                                <span class="input-group-text  border-end-0 rounded-start-pill ps-3.5 text-muted border-secondary-subtle"><i class="bi bi-search"></i></span>
                                <input type="text" id="searchReward" class="form-control border-start-0 ps-0 rounded-end-pill shadow-none" placeholder="Tìm kiếm nhanh theo tên khách hàng, email, ID...">
                            </div>
                        </div>
                        <div class="col-md-4">
                            <select id="filterTier" class="form-select rounded-pill shadow-none">
                                <option value="">-- Tất cả thứ hạng VIP --</option>
                                <option value="Kim Cương">💎 Kim Cương</option>
                                <option value="Vàng">🥇 Vàng</option>
                                <option value="Titan">🔷 Titan</option>
                                <option value="Bạc">🥈 Bạc</option>
                                <option value="Đồng">🥉 Đồng</option>
                            </select>
                        </div>
                    </div>
                </div>

                <c:if test="${param.message == 'success'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 shadow-sm border-0 mb-4" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i> Cập nhật điểm thưởng khách hàng thành công!
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${param.message == 'synced'}">
                    <div class="alert alert-success alert-dismissible fade show rounded-4 shadow-sm border-0 mb-4" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i> Đồng bộ điểm tích lũy &amp; Hạng VIP thành công từ các đơn hàng Hoàn thành!
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${not empty param.error}">
                    <div class="alert alert-danger alert-dismissible fade show rounded-4 shadow-sm border-0 mb-4" role="alert">
                        <i class="bi bi-exclamation-circle-fill me-2"></i> Thao tác thất bại hoặc có lỗi xảy ra!
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4">
                    <div class="table-responsive">
                        <table class="table admin-table-luxury table-hover align-middle mb-0" id="rewardTable" style="min-width: 900px;">
                            <thead>
                                <tr>
                                    <th class="ps-4 text-start font-mono text-nowrap" style="width: 80px;">ID</th>
                                    <th class="text-start" style="min-width: 180px;">Khách Hàng</th>
                                    <th class="text-start font-mono" style="min-width: 180px;">Email</th>
                                    <th class="text-center text-nowrap" style="width: 140px;">Hạng VIP</th>
                                    <th class="text-end font-mono pe-3 text-nowrap" style="width: 160px;">Điểm Tích Lũy</th>
                                    <th class="pe-4 text-end text-nowrap" style="width: 120px;">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty users}">
                                        <tr><td colspan="6" class="text-center py-5 text-muted">Chưa có khách hàng nào trong hệ thống.</td></tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="item" items="${users}">
                                            <tr data-tier="<c:choose><c:when test='${item.diemThuong >= 100000}'>Kim Cương</c:when><c:when test='${item.diemThuong >= 60000}'>Vàng</c:when><c:when test='${item.diemThuong >= 30000}'>Titan</c:when><c:when test='${item.diemThuong >= 15000}'>Bạc</c:when><c:otherwise>Đồng</c:otherwise></c:choose>">
                                                <td class="ps-4 text-start font-mono fw-bold text-primary text-nowrap">#${item.maNguoiDung}</td>
                                                <td class="text-start fw-bold text-dark">${fn:escapeXml(item.hoTen)}</td>
                                                <td class="text-start text-muted font-mono small">${fn:escapeXml(item.email)}</td>
                                                <td class="text-center text-nowrap">
                                                    <c:choose>
                                                        <c:when test="${item.diemThuong >= 100000}"><span class="badge bg-success text-white rounded-pill px-3 py-1.5 fw-bold text-nowrap">💎 Kim Cương</span></c:when>
                                                        <c:when test="${item.diemThuong >= 60000}"><span class=" rounded-pill px-3 py-1.5 fw-bold text-nowrap text-white">🥇 Vàng</span></c:when>
                                                        <c:when test="${item.diemThuong >= 30000}"><span class="badge bg-primary text-white rounded-pill px-3 py-1.5 fw-bold text-nowrap">🔷 Titan</span></c:when>
                                                        <c:when test="${item.diemThuong >= 15000}"><span class=" rounded-pill px-3 py-1.5 fw-bold text-nowrap text-white">🥈 Bạc</span></c:when>
                                                        <c:otherwise><span class="badge bg-secondary text-white rounded-pill px-3 py-1.5 fw-bold text-nowrap">🥉 Đồng</span></c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end font-mono pe-3 text-nowrap">
                                                    <span class="badge bg-warning-subtle text-warning-emphasis border border-warning-subtle px-3 py-2 rounded-pill fw-bold font-mono text-nowrap" style="font-size: 0.88rem;">
                                                        <i class="bi bi-coin me-1"></i> <fmt:formatNumber value="${item.diemThuong}" pattern="#,###"/> pts
                                                    </span>
                                                </td>
                                                <td class="pe-4 text-end text-nowrap">
                                                    <div class="d-inline-flex gap-1.5 justify-content-end align-items-center text-nowrap">
                                                        <form action="${pageContext.request.contextPath}/admin/rewards" method="post" style="display:inline; margin:0;">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="sync">
                                                            <input type="hidden" name="userId" value="${item.maNguoiDung}">
                                                            <button type="submit" class="action-icon-btn btn-outline-success shadow-sm" title="Đồng bộ điểm đơn hàng hoàn thành">
                                                                <i class="bi bi-arrow-repeat"></i>
                                                            </button>
                                                        </form>
                                                        <button type="button" class="action-icon-btn btn-outline-primary shadow-sm" 
                                                                data-bs-toggle="modal" data-bs-target="#updatePointsModal"
                                                                data-userid="${item.maNguoiDung}"
                                                                data-username="${fn:escapeXml(item.hoTen)}"
                                                                data-currentpoints="${item.diemThuong}"
                                                                title="Điều chỉnh điểm thưởng">
                                                            <i class="bi bi-pencil-square"></i>
                                                        </button>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                    
                    <div class="px-4 py-3 -subtle border-top d-flex justify-content-between align-items-center">
                        <span class="text-muted small fw-medium"><i class="bi bi-trophy text-warning me-1"></i>Chương trình tích điểm hội viên Badminton VIP Club</span>
                        <span class="badge  text-secondary border px-3 py-1.5 rounded-pill font-mono">
                            Tổng: ${users.size()} khách hàng
                        </span>
                    </div>
                </div>
            </main>
            
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <!-- Modal for updating points -->
    <div class="modal fade" id="updatePointsModal" tabindex="-1" aria-labelledby="updatePointsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content modal-content-glass shadow-lg rounded-4 border-0">
                <div class="modal-header bg-dark text-white px-4 py-3 align-items-center">
                    <div>
                        <h5 class="modal-title fw-bold mb-0">
                            <i class="bi bi-coin text-warning me-2"></i>Điều Chỉnh Điểm Thưởng
                        </h5>
                        <span class="text-white-50 small">Cộng hoặc trừ điểm thành viên thủ công</span>
                    </div>
                    <button type="button" class="btn-close btn-close-white shadow-none" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/rewards" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <div class="modal-body p-4 ">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="userId" id="modalUserId">
                        
                        <div class="mb-3">
                            <label class="form-label text-muted small text-uppercase fw-bold">Khách Hàng</label>
                            <input type="text" class="form-control  rounded-3 fw-bold" id="modalUserName" readonly>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label text-muted small text-uppercase fw-bold">Điểm Hiện Tại</label>
                            <input type="text" class="form-control  font-mono rounded-3" id="modalCurrentPoints" readonly>
                        </div>
                        
                        <div class="mb-2">
                            <label class="form-label fw-bold">Số điểm thay đổi (+ hoặc -) <span class="text-danger">*</span></label>
                            <input type="number" class="form-control font-mono rounded-3" name="points" placeholder="Ví dụ: 100 đồngể cộng, -50 đồngể trừ" required>
                            <div class="form-text small text-muted">Nhập số nguyên dương để cộng điểm, số âm để trừ điểm.</div>
                        </div>
                    </div>
                    <div class="modal-footer  px-4 py-3 border-0">
                        <button type="button" class="btn btn-secondary rounded-pill px-4" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary rounded-pill px-4 text-white">Xác Nhận Lưu</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <script>
        const updatePointsModal = document.getElementById('updatePointsModal');
        if (updatePointsModal) {
            updatePointsModal.addEventListener('show.bs.modal', event => {
                const button = event.relatedTarget;
                const userId = button.getAttribute('data-userid');
                const userName = button.getAttribute('data-username');
                const currentPoints = button.getAttribute('data-currentpoints');

                updatePointsModal.querySelector('#modalUserId').value = userId;
                updatePointsModal.querySelector('#modalUserName').value = userName;
                updatePointsModal.querySelector('#modalCurrentPoints').value = currentPoints;
                updatePointsModal.querySelector('input[name="points"]').value = '';
            });
        }

        // Live Search & Filter
        document.addEventListener("DOMContentLoaded", function() {
            const searchInput = document.getElementById("searchReward");
            const filterTier = document.getElementById("filterTier");
            const rows = document.querySelectorAll("#rewardTable tbody tr");

            function filterTable() {
                const kw = searchInput ? searchInput.value.toLowerCase().trim() : "";
                const tier = filterTier ? filterTier.value : "";

                rows.forEach(row => {
                    if (row.children.length === 1) return;
                    const text = row.textContent.toLowerCase();
                    const rowTier = row.getAttribute("data-tier");

                    const matchKw = !kw || text.includes(kw);
                    const matchTier = !tier || rowTier === tier;

                    row.style.display = (matchKw && matchTier) ? "" : "none";
                });
            }

            if (searchInput) searchInput.addEventListener("input", filterTable);
            if (filterTier) filterTier.addEventListener("change", filterTable);
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
