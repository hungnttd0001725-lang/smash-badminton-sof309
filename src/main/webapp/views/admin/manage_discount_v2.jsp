<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Ưu Đãi & Flash Sale - Admin Badminton Shop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --ocean-blue: #0284c7;
            --ocean-glow: rgba(14, 165, 233, 0.18);
            --cyan-accent: #06b6d4;
        }
        body { font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; background: #060911; color: #f8fafc; }
        
        .admin-table thead th { 
            font-size: 0.75rem; 
            font-weight: 700; 
            text-transform: uppercase; 
            letter-spacing: 0.5px; 
            color: #64748b; 
            background: #060911; 
            border-bottom: 2px solid #e2e8f0; 
            padding: 0.875rem 1rem; 
        }
        .admin-table tbody td { 
            padding: 1rem; 
            vertical-align: middle; 
            font-size: 0.9rem; 
            color: #334155; 
            border-bottom: 1px solid #f1f5f9; 
            transition: all 0.2s ease;
        }
        .admin-table tbody tr {
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .admin-table tbody tr:hover { 
            background-color: rgba(14, 165, 233, 0.05); 
            box-shadow: inset 4px 0 0 #0284c7;
        }
        
        .card-container { 
            background: rgba(15, 23, 42, 0.95); 
            border-radius: 16px; 
            box-shadow: 0 4px 20px -4px rgba(15, 23, 42, 0.05); 
            border: 1px solid #e2e8f0; 
        }
        
        /* Badges */
        .badge-program-coupon {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.78rem;
            font-weight: 700;
            background: #f0fdf4;
            color: #15803d;
            border: 1px solid #bbf7d0;
        }
        .badge-program-flash {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.78rem;
            font-weight: 700;
            background: rgba(249, 115, 22, 0.12);
            color: #c2410c;
            border: 1px solid #ffedd5;
            box-shadow: 0 2px 8px rgba(234, 88, 12, 0.15);
        }
        .badge-status-upcoming {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            background: #fef9c3;
            color: #854d0e;
            border: 1px solid #fef08a;
        }
        .badge-status-running {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            background: #dcfce7;
            color: #16a34a;
            border: 1px solid #86efac;
            animation: pulseRunning 2s infinite ease-in-out;
        }
        @keyframes pulseRunning {
            0%, 100% { box-shadow: 0 0 0 0 rgba(22, 163, 74, 0.4); }
            50% { box-shadow: 0 0 0 5px rgba(22, 163, 74, 0); }
        }
        .badge-status-ended {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            background: rgba(15, 23, 42, 0.6);
            color: #64748b;
            border: 1px solid #e2e8f0;
        }

        .code-tag { 
            font-family: 'JetBrains Mono', monospace; 
            font-size: 0.9rem; 
            font-weight: 700; 
            color: #0284c7; 
            background: #f0f9ff; 
            border: 1px solid #bae6fd;
            padding: 4px 10px; 
            border-radius: 8px; 
            letter-spacing: 0.5px; 
        }

        .table-countdown-live {
            font-family: 'JetBrains Mono', monospace;
            font-size: 0.8rem;
            font-weight: 700;
            color: #ea580c;
            background: rgba(249, 115, 22, 0.12);
            padding: 2px 6px;
            border-radius: 4px;
            display: inline-block;
            margin-top: 2px;
        }

        /* Hover Action Buttons với màu xanh biển mờ */
        .btn-action-edit {
            background: #f0f9ff;
            color: #0284c7;
            border: 1px solid #bae6fd;
            border-radius: 8px;
            width: 34px;
            height: 34px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.25s ease;
        }
        .btn-action-edit:hover {
            background: #0284c7;
            color: #ffffff;
            box-shadow: 0 4px 12px var(--ocean-glow);
            transform: translateY(-2px);
        }
        .btn-action-del {
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            border-radius: 8px;
            width: 34px;
            height: 34px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.25s ease;
        }
        .btn-action-del:hover {
            background: #dc2626;
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(220, 38, 38, 0.25);
            transform: translateY(-2px);
        }

        .btn-add-program {
            background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%);
            color: white;
            border: none;
            border-radius: 10px;
            box-shadow: 0 6px 18px var(--ocean-glow);
            transition: all 0.25s ease;
        }
        .btn-add-program:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(2, 132, 199, 0.35);
            color: white;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
<div class="admin-shell">
    <!-- Sidebar Admin -->
    <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

    <div class="admin-main-wrap">
        <!-- Header Admin -->
        <jsp:include page="/views/layout/admin_header_v2.jsp" />

        <main class="admin-main-content">
            <!-- Apex 2026 VIP PRO Hero Banner -->
            <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                <div class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block pointer-events-none">
                    <i class="bi bi-tag-fill" style="font-size: 8rem; color: #10b981; line-height: 0;"></i>
                </div>
                <div class="position-relative" style="z-index: 2;">
                    <div class="d-flex align-items-center gap-2 mb-2">
                        <span class="vip-hologram-tag">
                            <i class="bi bi-lightning-charge-fill me-1"></i>Chiến Dịch Khuyến Mãi
                        </span>
                        <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1" style="background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.3);">
                            <span class="live-beacon-pulse me-1"></span>
                            Flash Sale &amp; Coupon Engine Realtime
                        </span>
                    </div>
                    <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                        Quản Lý <span class="vip-shimmer-text-gold">Mã Giảm Giá &amp; Flash Sale</span>
                    </h2>
                    <p class="admin-hero-sub text-white-50 mb-0">
                        Thiết lập chương trình khuyến mãi, voucher độc quyền và Flash Sale đếm ngược 24/7.
                    </p>
                </div>
                <div class="d-flex gap-2 position-relative" style="z-index: 2;">
                    <a href="${pageContext.request.contextPath}/admin/discounts/add"
                       class="btn btn-emerald-glow rounded-pill px-4 py-2.5 fw-bold shadow-lg text-white"
                       style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);">
                        <i class="bi bi-plus-circle-fill me-1"></i> Tạo Chương Trình Mới
                    </a>
                </div>
            </div>

            <!-- Alerts -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm rounded-3">
                    <i class="bi bi-check-circle-fill me-2"></i><c:out value="${successMessage}"/>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <c:remove var="successMessage" scope="session"/>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm rounded-3">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${errorMessage}"/>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <c:remove var="errorMessage" scope="session"/>
            </c:if>

            <!-- Table Card -->
            <div class="card-container overflow-hidden admin-glass-card mb-4">
                <div class="table-responsive">
                    <table class="table admin-table admin-table-luxury mb-0" style="min-width: 1050px;">
                        <thead>
                            <tr>
                                <th class="ps-4 text-start font-mono text-nowrap" style="width: 120px; min-width: 110px; white-space: nowrap !important;">Mã Code</th>
                                <th class="text-start text-nowrap" style="width: 160px; min-width: 150px; white-space: nowrap !important;">Loại Chương Trình</th>
                                <th class="text-end font-mono pe-3 text-nowrap" style="width: 150px; min-width: 140px; white-space: nowrap !important;">Mức Giảm</th>
                                <th class="text-center" style="min-width: 250px;">Thời Gian Hiệu Lực / Countdown</th>
                                <th class="text-center font-mono text-nowrap" style="width: 120px; min-width: 110px; white-space: nowrap !important;">Lượt Dùng</th>
                                <th class="text-center text-nowrap" style="width: 140px; min-width: 130px; white-space: nowrap !important;">Trạng Thái</th>
                                <th class="pe-4 text-end text-nowrap" style="width: 120px; min-width: 110px; white-space: nowrap !important;">Thao Tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <jsp:useBean id="now" class="java.util.Date" />
                            <c:forEach var="discount" items="${discounts}">
                                <tr>
                                    <td class="ps-4 text-start font-mono text-nowrap" style="white-space: nowrap !important;">
                                        <span class="code-tag">${discount.maCode}</span>
                                        <div class="small text-muted font-mono" style="font-size: 0.72rem;">ID: #${discount.maGiamGia}</div>
                                    </td>
                                    <td class="text-start text-nowrap" style="white-space: nowrap !important;">
                                        <c:choose>
                                            <c:when test="${discount.flashSale}">
                                                <span class="badge-program-flash">
                                                    <i class="bi bi-lightning-charge-fill"></i> ⚡ Flash Sale
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-program-coupon">
                                                    <i class="bi bi-tag-fill"></i> 💰 Mã Giảm Giá
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end font-mono pe-3 fw-bold fs-6 text-nowrap" style="color: #f8fafc; white-space: nowrap !important;">
                                        <c:choose>
                                            <c:when test="${discount.loaiGiamGia == 1}">
                                                <span class="text-danger">-<fmt:formatNumber value="${discount.giaTriGiam}" type="number" maxFractionDigits="0"/>%</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-danger">-<fmt:formatNumber value="${discount.giaTriGiam}" type="number" maxFractionDigits="0"/>&nbsp;đồng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center">
                                        <c:choose>
                                            <c:when test="${discount.flashSale}">
                                                <div class="fw-semibold text-slate-700" style="font-size: 0.82rem;">
                                                    <i class="bi bi-clock-history text-muted me-1"></i>
                                                    <fmt:formatDate value="${discount.ngayBatDau}" pattern="dd/MM HH:mm"/>
                                                    <i class="bi bi-arrow-right text-muted mx-1"></i>
                                                    <fmt:formatDate value="${discount.ngayHetHan}" pattern="dd/MM HH:mm"/>
                                                </div>
                                                <!-- Live Row Countdown Holder -->
                                                <div class="table-countdown-live" 
                                                     data-start="${discount.ngayBatDau != null ? discount.ngayBatDau.time : 0}" 
                                                     data-end="${discount.ngayHetHan != null ? discount.ngayHetHan.time : 0}">
                                                    <i class="bi bi-hourglass-split me-1"></i>Đang tính...
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="text-muted" style="font-size: 0.85rem;">
                                                    Hết hạn: <strong class="text-dark"><fmt:formatDate value="${discount.ngayHetHan}" pattern="dd/MM/yyyy HH:mm"/></strong>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center font-mono text-nowrap" style="white-space: nowrap !important;">
                                        <div class="fw-bold font-mono">${discount.soLuongDung}</div>
                                        <div class="small text-muted" style="font-size: 0.72rem;">lượt còn lại</div>
                                    </td>
                                    <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                        <c:choose>
                                            <c:when test="${discount.flashSale}">
                                                <c:choose>
                                                    <c:when test="${not empty discount.ngayBatDau && now.time < discount.ngayBatDau.time}">
                                                        <span class="badge-status-upcoming">
                                                            <i class="bi bi-clock-fill" style="font-size: 0.5rem;"></i> Chưa bắt đầu
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${discount.soLuongDung > 0 && (empty discount.ngayHetHan || discount.ngayHetHan.time > now.time)}">
                                                        <span class="badge-status-running">
                                                            <i class="bi bi-lightning-fill" style="font-size: 0.5rem;"></i> Đang diễn ra
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge-status-ended">
                                                            <i class="bi bi-x-circle-fill" style="font-size: 0.5rem;"></i> Đã kết thúc
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>
                                                <c:choose>
                                                    <c:when test="${discount.soLuongDung > 0 && (empty discount.ngayHetHan || discount.ngayHetHan.time > now.time)}">
                                                        <span class="badge-status-running">
                                                            <i class="bi bi-check-circle-fill" style="font-size: 0.5rem;"></i> Hoạt động
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge-status-ended">
                                                            <i class="bi bi-x-circle-fill" style="font-size: 0.5rem;"></i> Hết hạn / Lượt
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="pe-4 text-end text-nowrap" style="white-space: nowrap !important;">
                                        <div class="d-flex justify-content-end gap-2">
                                            <a href="${pageContext.request.contextPath}/admin/discounts/edit?code=${discount.maCode}"
                                               class="action-icon-btn btn-outline-warning" title="Chỉnh sửa">
                                                <i class="bi bi-pencil-fill"></i>
                                            </a>
                                            <form method="POST" action="${pageContext.request.contextPath}/admin/discounts" style="display:inline; margin:0;"
                                                  onsubmit="return confirm('Bạn có chắc chắn muốn xóa chương trình này?');">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                <input type="hidden" name="action" value="delete" />
                                                <input type="hidden" name="id" value="${discount.maGiamGia}" />
                                                <button type="submit" class="action-icon-btn btn-outline-danger" title="Xóa">
                                                    <i class="bi bi-trash3-fill"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty discounts}">
                                <tr>
                                    <td colspan="7" class="text-center py-5 text-muted">
                                        <i class="bi bi-ticket-perforated fs-1 d-block mb-2 text-primary opacity-50"></i>
                                        Chưa có mã giảm giá hoặc Flash Sale nào được tạo.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>

        <jsp:include page="/views/layout/footer_v2.jsp" />
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Live Countdown cho từng dòng Flash Sale trên bảng
    function updateRowTimers() {
        const now = new Date().getTime();
        document.querySelectorAll('.table-countdown-live').forEach(el => {
            const start = parseInt(el.getAttribute('data-start')) || 0;
            const end = parseInt(el.getAttribute('data-end')) || 0;

            if (start > now) {
                const diff = Math.floor((start - now) / 1000);
                el.innerHTML = '<i class="bi bi-play-circle text-warning me-1"></i>Bắt đầu sau: ' + formatRowDuration(diff);
                el.style.color = '#b45309';
                el.style.background = '#fefce8';
            } else if (now >= start && now < end) {
                const diff = Math.floor((end - now) / 1000);
                el.innerHTML = '<i class="bi bi-lightning-charge-fill text-danger me-1"></i>Còn lại: ' + formatRowDuration(diff);
                el.style.color = '#c2410c';
                el.style.background = '#fff7ed';
            } else {
                el.innerHTML = '<i class="bi bi-check2 text-muted me-1"></i>Đã hết giờ';
                el.style.color = '#64748b';
                el.style.background = '#f1f5f9';
            }
        });
    }

    function formatRowDuration(sec) {
        if (sec <= 0) return "00:00:00";
        const h = Math.floor(sec / 3600);
        const m = Math.floor((sec % 3600) / 60);
        const s = sec % 60;
        const pad = n => String(n).padStart(2, '0');
        return pad(h) + ':' + pad(m) + ':' + pad(s);
    }

    document.addEventListener('DOMContentLoaded', () => {
        updateRowTimers();
        setInterval(updateRowTimers, 1000);
    });
</script>
<script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
