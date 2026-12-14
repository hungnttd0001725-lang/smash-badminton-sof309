<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:if test="${empty adminUnreadCount}">
    <c:set var="adminUnreadCount" value="0" scope="request" />
</c:if>

<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/modern-experience.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
<script id="admin-engine-marker">
    (function() {
        if (typeof document !== 'undefined') {
            document.documentElement.classList.add('cyber-admin-mode');
            if (document.body) document.body.classList.add('cyber-admin-mode');
        }
    })();
</script>
<style id="admin-global-fullscreen-engine">
    html:has(.admin-shell),
    body:has(.admin-shell),
    html.cyber-admin-mode,
    body.cyber-admin-mode {
        margin: 0 !important;
        padding: 0 !important;
        overflow: hidden !important;
        max-width: 100vw !important;
        width: 100% !important;
        height: 100vh !important;
        max-height: 100vh !important;
        background: #060911 !important;
        color: #f8fafc !important;
    }
    .admin-shell {
        display: flex !important;
        width: 100% !important;
        max-width: 100vw !important;
        height: 100vh !important;
        max-height: 100vh !important;
        background: #060911 !important;
        position: relative !important;
        margin: 0 !important;
        padding: 0 !important;
        overflow: hidden !important;
    }
    @media (min-width: 992px) {
        .admin-sidebar {
            position: fixed !important;
            top: 0 !important;
            bottom: 0 !important;
            left: 0 !important;
            width: 260px !important;
            min-width: 260px !important;
            max-width: 260px !important;
            height: 100vh !important;
            max-height: 100vh !important;
            overflow-y: auto !important;
            overflow-x: hidden !important;
            overscroll-behavior: contain !important;
            overscroll-behavior-y: contain !important;
            z-index: 1040 !important;
            padding: 0 !important;
            margin: 0 !important;
            box-shadow: 4px 0 25px rgba(0, 0, 0, 0.45) !important;
        }
        .admin-main-wrap {
            margin-left: 260px !important;
            width: calc(100% - 260px) !important;
            max-width: calc(100% - 260px) !important;
            min-width: 0 !important;
            height: 100vh !important;
            max-height: 100vh !important;
            display: flex !important;
            flex-direction: column !important;
            background: #060911 !important;
            overflow-y: auto !important;
            overflow-x: hidden !important;
            overscroll-behavior: contain !important;
            overscroll-behavior-y: contain !important;
            margin-top: 0 !important;
            margin-right: 0 !important;
            margin-bottom: 0 !important;
            padding: 0 !important;
            box-sizing: border-box !important;
            scroll-behavior: smooth;
        }
    }
    @media (max-width: 991.98px) {
        html, body {
            overflow-y: auto !important;
            height: auto !important;
            max-height: none !important;
        }
        .admin-shell {
            height: auto !important;
            max-height: none !important;
            overflow-y: visible !important;
            display: block !important;
        }
        .admin-sidebar {
            position: fixed !important;
            left: -280px !important;
            top: 0 !important;
            bottom: 0 !important;
            width: 260px !important;
            height: 100vh !important;
            overflow-y: auto !important;
            overflow-x: hidden !important;
            overscroll-behavior: contain !important;
            overscroll-behavior-y: contain !important;
            z-index: 1060 !important;
            transition: left 0.3s ease !important;
            padding: 0 !important;
            margin: 0 !important;
            box-shadow: 8px 0 30px rgba(0, 0, 0, 0.65) !important;
        }
        .admin-sidebar.show {
            left: 0 !important;
        }
        .admin-main-wrap {
            margin-left: 0 !important;
            width: 100% !important;
            max-width: 100% !important;
            min-width: 0 !important;
            display: flex !important;
            flex-direction: column !important;
            min-height: 100vh !important;
            height: auto !important;
            max-height: none !important;
            background: #060911 !important;
            overflow-y: visible !important;
            overflow-x: hidden !important;
            margin: 0 !important;
            padding: 0 !important;
            box-sizing: border-box !important;
        }
    }
    .admin-main-content {
        flex: 1 0 auto !important;
        width: 100% !important;
        min-width: 0 !important;
        max-width: 100% !important;
        padding: 1.5rem 2rem !important;
        box-sizing: border-box !important;
        background: transparent !important;
    }
    @media (max-width: 767.98px) {
        .admin-main-content {
            padding: 1rem !important;
        }
    }
    .admin-main-wrap > .bs-footer {
        margin-top: auto !important;
        width: 100% !important;
        min-width: 0 !important;
        display: block !important;
    }
    .container, .container-fluid, .container-sm, .container-md, .container-lg, .container-xl, .container-xxl,
    [class*="container"]:not(.modal-dialog):not(.modal-content):not(.dropdown-menu):not(.tooltip):not(.popover) {
        width: 100% !important;
        max-width: 100% !important;
        box-sizing: border-box !important;
    }
    /* ========================================================
       VIP ADMIN HEADER & CONTROLS LUXURY DARK CYBER UPGRADE
       ======================================================== */
    .navbar-admin-vip {
        background: rgba(11, 18, 33, 0.96) !important;
        backdrop-filter: blur(24px) !important;
        -webkit-backdrop-filter: blur(24px) !important;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
        box-shadow: 0 4px 25px rgba(0, 0, 0, 0.5) !important;
    }
    .version-switcher-capsule {
        display: inline-flex !important;
        align-items: center !important;
        background: #0b1329 !important;
        border: 1.5px solid rgba(16, 185, 129, 0.4) !important;
        border-radius: 9999px !important;
        padding: 3px 5px !important;
        gap: 3px !important;
        box-shadow: 0 4px 14px rgba(0, 0, 0, 0.4) !important;
    }
    .version-switcher-capsule a.capsule-btn {
        display: inline-flex !important;
        align-items: center !important;
        gap: 6px !important;
        padding: 0.35rem 0.95rem !important;
        border-radius: 9999px !important;
        font-size: 0.76rem !important;
        font-weight: 700 !important;
        letter-spacing: 0.3px !important;
        text-decoration: none !important;
        color: #94a3b8 !important;
        background: transparent !important;
        border: none !important;
        transition: all 0.22s cubic-bezier(0.16, 1, 0.3, 1) !important;
    }
    .version-switcher-capsule a.capsule-btn:hover {
        color: #ffffff !important;
        background: rgba(255, 255, 255, 0.12) !important;
        text-decoration: none !important;
    }
    .version-switcher-capsule a.capsule-btn.active {
        background: linear-gradient(135deg, #10b981 0%, #059669 100%) !important;
        color: #ffffff !important;
        font-weight: 800 !important;
        box-shadow: 0 2px 10px rgba(16, 185, 129, 0.5) !important;
        text-decoration: none !important;
    }
    .admin-bell-btn {
        position: relative !important;
        display: inline-flex !important;
        align-items: center !important;
        justify-content: center !important;
        width: 38px !important;
        height: 38px !important;
        border-radius: 50% !important;
        background: rgba(15, 23, 42, 0.85) !important;
        border: 1px solid rgba(255, 255, 255, 0.15) !important;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.3) !important;
        color: #fbbf24 !important;
        transition: all 0.2s ease !important;
        cursor: pointer !important;
        padding: 0 !important;
    }
    .admin-bell-btn:hover {
        background: rgba(30, 41, 59, 0.95) !important;
        border-color: rgba(245, 158, 11, 0.5) !important;
        box-shadow: 0 0 15px rgba(245, 158, 11, 0.3) !important;
        transform: translateY(-1px) !important;
    }
    .admin-bell-badge {
        position: absolute !important;
        top: -4px !important;
        right: -6px !important;
        background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%) !important;
        color: #ffffff !important;
        font-size: 0.65rem !important;
        font-weight: 800 !important;
        padding: 0.2rem 0.45rem !important;
        border-radius: 9999px !important;
        border: 2px solid #0b1329 !important;
        box-shadow: 0 2px 8px rgba(220, 38, 38, 0.6) !important;
        line-height: 1 !important;
    }

    /* Cyber Glass Dropdowns */
    .dropdown-menu-glass-vip {
        background: rgba(15, 23, 42, 0.96) !important;
        border: 1px solid rgba(255, 255, 255, 0.12) !important;
        border-radius: 16px !important;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.6), 0 0 20px rgba(16, 185, 129, 0.1) !important;
        backdrop-filter: blur(24px) !important;
        color: #f8fafc !important;
    }
    .dropdown-menu-glass-vip .dropdown-item {
        color: #cbd5e1 !important;
        transition: all 0.2s ease;
    }
    .dropdown-menu-glass-vip .dropdown-item:hover {
        background: rgba(255, 255, 255, 0.08) !important;
        color: #34d399 !important;
    }
    .dropdown-menu-glass-vip .dropdown-divider {
        border-color: rgba(255, 255, 255, 0.1) !important;
    }
    .notif-item-box {
        font-size: 0.82rem !important;
    }
    .notif-item-unread {
        background: rgba(16, 185, 129, 0.08) !important;
        border-color: rgba(16, 185, 129, 0.3) !important;
    }
    .notif-item-read {
        background: rgba(255, 255, 255, 0.03) !important;
        border-color: rgba(255, 255, 255, 0.08) !important;
    }
</style>

<nav class="navbar navbar-admin-vip border-bottom px-3 px-md-4 py-2.5" style="position: sticky !important; top: 0 !important; z-index: 1025 !important;">
    <div class="d-flex align-items-center gap-3">
        <button class="btn btn-sm btn-outline-secondary d-inline-block d-lg-none rounded-3" id="sidebarToggle" type="button" aria-label="Toggle Sidebar">
            <i class="bi bi-list fs-5"></i>
        </button>
        <div class="d-flex align-items-center gap-2">
            <div class="brand-logo-square-badge shadow-sm" style="width:38px;height:38px;min-width:38px;font-size:1.15rem;border-radius:10px;background:linear-gradient(135deg,#059669,#10b981);color:#fff;display:flex;align-items:center;justify-content:center;">
                <i class="bi bi-lightning-charge-fill"></i>
            </div>
            <span class="system-status-beacon" style="display:inline-flex;align-items:center;gap:6px;background:rgba(16,185,129,0.12);border:1px solid rgba(16,185,129,0.3);border-radius:9999px;padding:4px 12px;font-size:0.78rem;color:#34d399 !important;">
                <span class="system-status-dot" style="width:8px;height:8px;border-radius:50%;background:#10b981;box-shadow:0 0 8px #10b981;"></span>
                <span class="fw-bold">VIP ADMIN PANEL &bull; APEX 4.0</span>
            </span>
            <span class="text-muted small fw-semibold d-none d-lg-inline">
                / BadmintonShop <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2.5 py-1" style="font-size:0.68rem;letter-spacing:0.4px;">ENTERPRISE 2026</span>
            </span>
        </div>
    </div>

    <div class="ms-auto d-flex align-items-center gap-2 gap-md-2.5">
        <!-- Quick Action Dropdown -->
        <div class="dropdown d-none d-sm-block">
            <button class="btn btn-sm rounded-pill px-3 py-1.5 shadow-sm text-white fw-semibold d-inline-flex align-items-center gap-1.5" type="button" data-bs-toggle="dropdown" aria-expanded="false" style="font-size: 0.82rem; background: rgba(15, 23, 42, 0.85); border: 1px solid rgba(255, 255, 255, 0.15);">
                <i class="bi bi-plus-circle-fill text-success"></i>
                <span>Tạo Nhanh</span>
                <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i>
            </button>
            <ul class="dropdown-menu dropdown-menu-end dropdown-menu-glass-vip shadow-lg border-0 mt-2" style="min-width: 220px;">
                <li>
                    <a class="dropdown-menu-item dropdown-item rounded-3 py-2 d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/admin/products?action=add">
                        <i class="bi bi-box-seam text-primary"></i>
                        <span>Thêm sản phẩm mới</span>
                    </a>
                </li>
                <li>
                    <a class="dropdown-menu-item dropdown-item rounded-3 py-2 d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/admin/discounts/add">
                        <i class="bi bi-ticket-perforated text-warning"></i>
                        <span>Tạo mã giảm giá</span>
                    </a>
                </li>
                <li>
                    <a class="dropdown-menu-item dropdown-item rounded-3 py-2 d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/admin/news?action=add">
                        <i class="bi bi-newspaper text-info"></i>
                        <span>Đăng tin tức mới</span>
                    </a>
                </li>
                <li><hr class="dropdown-divider my-1"></li>
                <li>
                    <a class="dropdown-menu-item dropdown-item rounded-3 py-2 d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/admin/export?type=revenue">
                        <i class="bi bi-file-earmark-spreadsheet text-success"></i>
                        <span>Xuất báo cáo Excel</span>
                    </a>
                </li>
            </ul>
        </div>

        <!-- Notification Bell for Admin -->
        <div class="dropdown">
            <button class="admin-bell-btn" type="button" data-bs-toggle="dropdown" aria-expanded="false" title="Thông báo hệ thống">
                <i class="bi bi-bell-fill text-warning fs-6"></i>
                <c:if test="${adminUnreadCount > 0}">
                    <span class="admin-bell-badge">${adminUnreadCount}</span>
                </c:if>
            </button>
            <div class="dropdown-menu dropdown-menu-end dropdown-menu-glass-vip shadow-lg border-0 mt-2" style="width: 380px; max-height: 480px; overflow-y: auto;">
                <div class="px-3.5 py-3 border-bottom d-flex justify-content-between align-items-center" style="background: rgba(11, 18, 33, 0.98); border-color: rgba(255, 255, 255, 0.1) !important;">
                    <span class="fw-bold text-white small"><i class="bi bi-bell-fill text-warning me-1.5"></i>Thông Báo Cần Duyệt</span>
                    <c:if test="${adminUnreadCount > 0}">
                        <span class="badge bg-danger rounded-pill">${adminUnreadCount} mới</span>
                    </c:if>
                </div>
                <div class="p-2" style="background: rgba(15, 23, 42, 0.98);">
                    <c:choose>
                        <c:when test="${not empty adminNotifications}">
                            <c:forEach var="notif" items="${adminNotifications}">
                                <div class="p-2.5 mb-2 rounded-3 border notif-item-box ${notif.daDoc ? 'notif-item-read' : 'notif-item-unread'}">
                                    <div class="d-flex justify-content-between align-items-start mb-1">
                                        <span class="badge ${notif.loaiThongBao == 'PAYMENT' ? 'bg-warning text-dark' : 'bg-info text-white'} rounded-pill" style="font-size: 0.65rem;">
                                            ${notif.loaiThongBao == 'PAYMENT' ? 'Xác nhận chuyển khoản' : notif.loaiThongBao}
                                        </span>
                                        <small class="text-white-50" style="font-size: 0.7rem;">
                                            <fmt:formatDate value="${notif.ngayTao}" pattern="HH:mm dd/MM" />
                                        </small>
                                    </div>
                                    <div class="fw-bold text-white mb-1" style="font-size: 0.84rem;">${fn:escapeXml(notif.tieuDe)}</div>
                                    <p class="text-white-50 mb-2" style="font-size: 0.78rem; line-height: 1.45; white-space: normal;">
                                        ${fn:escapeXml(notif.noiDung)}
                                    </p>
                                    <c:if test="${not empty notif.lienKet}">
                                        <a href="${notif.lienKet}" class="btn btn-sm btn-success py-1 px-3 rounded-pill fw-semibold w-100 d-inline-flex align-items-center justify-content-center gap-1" style="font-size: 0.75rem;">
                                            <i class="bi bi-check2-circle"></i> Đến Trang Duyệt Thanh Toán
                                        </a>
                                    </c:if>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-4 text-white-50">
                                <i class="bi bi-bell-slash fs-3 d-block mb-1 text-secondary opacity-50"></i>
                                <span class="small">Chưa có thông báo chuyển khoản nào</span>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="p-2 border-top text-center" style="background: rgba(11, 18, 33, 0.98); border-color: rgba(255, 255, 255, 0.1) !important;">
                    <a href="${pageContext.request.contextPath}/admin/payments" class="text-decoration-none small fw-bold text-info">
                        Xem tất cả thanh toán <i class="bi bi-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
        </div>

        <!-- Admin Version Switcher Capsule -->
        <div class="version-switcher-capsule me-2">
            <a href="${pageContext.request.contextPath}/switch-version?v=v1&redirect=${pageContext.request.contextPath}/admin/dashboard" class="capsule-btn ${sessionScope.SITE_VERSION != 'v2' ? 'active' : ''}">
                <i class="bi bi-lightning-charge-fill text-warning"></i> <span>V1 Classic</span>
            </a>
            <a href="${pageContext.request.contextPath}/switch-version?v=v2&redirect=${pageContext.request.contextPath}/admin/dashboard" class="capsule-btn ${sessionScope.SITE_VERSION == 'v2' ? 'active' : ''}">
                <i class="bi bi-rocket-takeoff-fill text-info"></i> <span>V2 Cyber</span>
            </a>
        </div>

        <!-- User profile pill VIP PRO -->
        <div class="d-flex align-items-center gap-2 rounded-pill px-3 py-1 shadow-sm" style="background: rgba(15, 23, 42, 0.85) !important; border: 1.5px solid rgba(16, 185, 129, 0.45) !important;">
            <div class="position-relative d-inline-flex align-items-center">
                <c:set var="admAvatar" value="" />
                <c:choose>
                    <c:when test="${not empty sessionScope.user.hinhAnh}">
                        <c:set var="admAvatar" value="${fn:startsWith(sessionScope.user.hinhAnh, 'http') ? sessionScope.user.hinhAnh : pageContext.request.contextPath.concat('/').concat(sessionScope.user.hinhAnh)}" />
                    </c:when>
                    <c:when test="${not empty sessionScope.user.avatarUrl and not fn:endsWith(sessionScope.user.avatarUrl, 'default-avatar.svg')}">
                        <c:set var="admAvatar" value="${fn:startsWith(sessionScope.user.avatarUrl, 'http') ? sessionScope.user.avatarUrl : pageContext.request.contextPath.concat('/').concat(sessionScope.user.avatarUrl)}" />
                    </c:when>
                    <c:when test="${not empty sessionScope.user.username}">
                        <c:set var="admAvatar" value="${pageContext.request.contextPath}/assets/img/profile/${sessionScope.user.maNguoiDung}_${sessionScope.user.username}.jpg" />
                    </c:when>
                </c:choose>
                <c:set var="admFallback" value="https://ui-avatars.com/api/?name=${fn:escapeXml(sessionScope.user.hoTen)}&background=059669&color=fff&bold=true" />
                <div class="avatar-circle rounded-circle overflow-hidden shadow-xs" style="width:26px;height:26px;border:1.5px solid #10b981;">
                    <img src="${not empty admAvatar ? admAvatar : admFallback}"
                         class="avatar-img rounded-circle"
                         style="width: 100% !important; height: 100% !important; object-fit: cover !important; aspect-ratio: 1/1 !important;"
                         alt="avatar"
                         onerror="this.onerror=null;this.src='${admFallback}';">
                </div>
                <span class="position-absolute bottom-0 end-0 bg-success border border-white rounded-circle" style="width: 8px; height: 8px;"></span>
            </div>
            <div class="d-flex flex-column" style="line-height: 1.1;">
                <span class="small text-white fw-bold text-truncate" style="max-width: 120px; font-size: 0.8rem;">
                    <c:out value="${not empty sessionScope.user.hoTen ? sessionScope.user.hoTen : 'Admin'}"/>
                </span>
                <span class="text-success fw-bold font-monospace" style="font-size: 0.62rem; letter-spacing: 0.5px;">ADMIN PRO</span>
            </div>
        </div>

        <a href="${pageContext.request.contextPath}/admin/dashboard"
           class="btn btn-sm rounded-pill px-3 py-1 shadow-sm fw-semibold text-white d-none d-md-inline-flex align-items-center" style="font-size:0.82rem; background: rgba(15, 23, 42, 0.85); border: 1px solid rgba(255, 255, 255, 0.15);">
            <i class="bi bi-speedometer2 text-success me-1"></i>Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/logout"
           class="btn btn-sm btn-outline-danger rounded-pill px-3 py-1 shadow-sm fw-semibold d-inline-flex align-items-center" style="font-size:0.82rem;"
           onclick="return confirm('Bạn có chắc muốn đăng xuất khỏi hệ thống quản trị?');">
            <i class="bi bi-box-arrow-right me-1"></i><span class="d-none d-sm-inline">Đăng xuất</span>
        </a>
    </div>
</nav>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        const toggleBtn = document.getElementById('sidebarToggle');
        const sidebar = document.querySelector('.admin-sidebar');
        const backdrop = document.getElementById('sidebarBackdrop');
        if (toggleBtn && sidebar) {
            toggleBtn.addEventListener('click', function(e) {
                e.stopPropagation();
                sidebar.classList.toggle('show');
                if (backdrop) backdrop.classList.toggle('show');
            });
        }
        if (backdrop && sidebar) {
            backdrop.addEventListener('click', function() {
                sidebar.classList.remove('show');
                backdrop.classList.remove('show');
            });
        }
    });
</script>
