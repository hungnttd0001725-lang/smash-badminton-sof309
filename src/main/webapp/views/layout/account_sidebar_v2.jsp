<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

            <%-- Account Sidebar V2 Component (Quản Lý Danh Tính & Hồ Sơ Cá Nhân VIP Cyber 2026) - Đồng bộ 100% với giao
                diện Profile VIP - Avatar vuông 4 góc gấp VIP (Folded Square) gắn mã định danh #KH - x - Thẻ Hội Viên
                VIP 2026 Titanium Pro Card - Menu điều hướng đầy đủ 100% chức năng + Showroom CSKH --%>

                <c:set var="currentUser" value="${not empty sessionScope.user ? sessionScope.user : profileUser}" />
                <c:set var="reqUri" value="${pageContext.request.requestURI}" />
                <c:set var="avatarSrc"
                    value="${not empty currentUser.avatarUrl ? (fn:startsWith(currentUser.avatarUrl, 'http') ? currentUser.avatarUrl : pageContext.request.contextPath.concat('/').concat(currentUser.avatarUrl)) : pageContext.request.contextPath.concat('/assets/img/profile/default-avatar.svg')}" />

                <style>
                    .cyber-sidebar-box {
                        background: linear-gradient(145deg, rgba(22, 34, 58, 0.95) 0%, rgba(15, 23, 42, 0.92) 100%) !important;
                        backdrop-filter: blur(24px);
                        -webkit-backdrop-filter: blur(24px);
                        border: 1px solid rgba(255, 255, 255, 0.16) !important;
                        border-radius: 22px !important;
                        box-shadow: 0 20px 45px -12px rgba(0, 0, 0, 0.45), 0 0 25px rgba(16, 185, 129, 0.08) !important;
                        overflow: hidden;
                        transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                        width: 100%;
                        color: #ffffff;
                    }

                    .cyber-sidebar-box:hover {
                        border-color: rgba(52, 211, 153, 0.45) !important;
                        box-shadow: 0 25px 55px -10px rgba(0, 0, 0, 0.6), 0 0 30px rgba(16, 185, 129, 0.18) !important;
                    }

                    .cyber-avatar-zone-sidebar {
                        position: relative;
                        width: 130px;
                        height: 130px;
                        margin: 0 auto 1rem auto;
                    }

                    .sidebar-avatar-cam-btn {
                        position: absolute;
                        bottom: 2px;
                        right: 2px;
                        width: 34px;
                        height: 34px;
                        border-radius: 50%;
                        background: #10b981;
                        color: #042f1a;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 0.95rem;
                        cursor: pointer;
                        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.5);
                        transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
                        z-index: 5;
                    }

                    .sidebar-avatar-cam-btn:hover {
                        transform: scale(1.15) rotate(10deg);
                        background: #4ade80;
                    }

                    .cyber-nav-item-sb {
                        display: flex;
                        align-items: center;
                        gap: 0.75rem;
                        padding: 0.85rem 1.15rem;
                        margin-bottom: 0.35rem;
                        border-radius: 0.85rem;
                        font-weight: 600;
                        font-size: 0.92rem;
                        color: #cbd5e1;
                        text-decoration: none;
                        transition: all 0.22s cubic-bezier(0.4, 0, 0.2, 1);
                        border: 1px solid transparent;
                        white-space: nowrap;
                    }

                    .cyber-nav-item-sb:hover {
                        background: rgba(34, 197, 94, 0.12);
                        color: #22c55e;
                        border-color: rgba(34, 197, 94, 0.3);
                        transform: translateX(4px);
                    }

                    .cyber-nav-item-sb.active {
                        background: linear-gradient(135deg, #10b981 0%, #059669 100%) !important;
                        color: #ffffff !important;
                        box-shadow: 0 8px 24px -4px rgba(16, 185, 129, 0.45) !important;
                        font-weight: 700;
                    }

                    .cyber-nav-item-sb.active i {
                        color: #ffffff !important;
                    }

                    .cyber-nav-item-sb.command-center {
                        background: rgba(239, 68, 68, 0.1);
                        color: #f87171;
                        border: 1px solid rgba(239, 68, 68, 0.25);
                    }

                    .cyber-nav-item-sb.command-center:hover {
                        background: rgba(239, 68, 68, 0.2);
                        color: #fca5a5;
                    }

                    .cyber-nav-item-sb.command-center.active {
                        background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%) !important;
                        color: #ffffff !important;
                    }

                    .cyber-nav-item-sb.logout {
                        color: #f87171;
                        margin-top: 0.5rem;
                        border-top: 1px dashed rgba(255, 255, 255, 0.12);
                        padding-top: 1rem;
                    }

                    .cyber-nav-item-sb.logout:hover {
                        background: rgba(239, 68, 68, 0.15);
                        color: #ef4444;
                    }
                </style>

                <div class="cyber-sidebar-box p-4 text-center mb-4">
                    <!-- Avatar vuông có 4 vết gấp góc gắn thẻ ID (Folded Square) -->
                    <div class="cyber-avatar-zone-sidebar">
                        <div class="avatar-folded-square-wrapper">
                            <div class="avatar-folded-square" style="width: 120px; height: 120px;">
                                <img src="${avatarSrc}" id="sidebarCyberAvatarImg" alt="${currentUser.hoTen}"
                                    onerror="this.src='${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg'">
                            </div>
                        </div>
                        <label for="quickAvatarInputV2" class="sidebar-avatar-cam-btn" title="Cập nhật ảnh đại diện">
                            <i class="bi bi-camera-fill"></i>
                        </label>
                    </div>

                    <!-- Form upload avatar ẩn -->
                    <form id="quickAvatarFormV2"
                        action="${pageContext.request.contextPath}/profile?action=updateAvatar&csrfToken=${sessionScope.csrfToken}"
                        method="post" enctype="multipart/form-data" style="display:none;">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="file" id="quickAvatarInputV2" name="avatar"
                            accept="image/png,image/jpeg,image/jpg,image/webp" onchange="this.form.submit();">
                    </form>

                    <h4 class="fw-bold text-white mb-1">
                        <c:out value="${currentUser.hoTen}" />
                    </h4>
                    <p class="text-muted mb-3" style="font-size: 0.875rem;">@
                        <c:out value="${not empty currentUser.username ? currentUser.username : 'khachhang'}" />
                    </p>

                    <!-- Thẻ Hội Viên VIP 2026 Titanium Pro Card (Đồng bộ Profile VIP) -->
                    <div class="vip-titanium-card p-3 rounded-4 mb-3 text-start position-relative overflow-hidden"
                        style="background: linear-gradient(135deg, rgba(20, 30, 48, 0.85) 0%, rgba(36, 59, 85, 0.9) 100%); 
                border: 1.5px solid rgba(56, 189, 248, 0.3); 
                box-shadow: 0 8px 24px rgba(0, 0, 0, 0.35), inset 0 1px 0 rgba(255, 255, 255, 0.15);">
                        <div class="d-flex justify-content-between align-items-center mb-2.5 pb-2 border-bottom"
                            style="border-color: rgba(255, 255, 255, 0.1) !important;">
                            <span class="text-info fw-bold small text-uppercase tracking-wider"
                                style="font-size: 0.72rem;">
                                <i class="bi bi-shield-shaded me-1"></i>Thẻ Hội Viên VIP 2026
                            </span>
                            <span class="badge"
                                style="background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%); color: #ffffff; font-weight: 800; font-size: 0.68rem; border-radius: 6px; padding: 2px 8px;">
                                <i class="bi bi-patch-check-fill me-1"></i>PRO
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="text-light small opacity-75">Cấp bậc:</span>
                            <span class="fw-bold text-warning"><i class="bi bi-gem me-1"></i>VIP Member</span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="text-light small opacity-75">Hạng thành viên:</span>
                            <span class="fw-bold text-info">
                                <c:out value="${not empty currentUser.vaiTro ? currentUser.vaiTro : 'Customer'}" />
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="text-light small opacity-75">Điểm tích lũy:</span>
                            <span class="fw-bold text-success"><i class="bi bi-stars me-1"></i>
                                <c:out value="${not empty currentUser.diemThuong ? currentUser.diemThuong : 0}" /> Điểm
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2 flex-nowrap"
                            style="white-space: nowrap;">
                            <span class="text-light small opacity-75 flex-shrink-0">Mã định danh:</span>
                            <span class="fw-bold font-monospace text-warning text-end ms-2 text-nowrap"
                                style="white-space: nowrap;">
                                <i class="bi bi-qr-code me-1"></i>#KH-<c:choose>
                                    <c:when test="${currentUser.maNguoiDung < 10}">0${currentUser.maNguoiDung}</c:when>
                                    <c:otherwise>${currentUser.maNguoiDung}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="text-light small opacity-75">Bảo mật tài khoản:</span>
                            <span class="badge"
                                style="background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(52, 211, 153, 0.4); border-radius: 6px; font-weight: 700; font-size: 0.7rem; padding: 3px 8px;">
                                <i class="bi bi-shield-fill-check me-1"></i>Đã xác thực
                            </span>
                        </div>
                    </div>

                    <!-- Full Functional Navigation Hub (Đồng bộ 100% đầy đủ chức năng) -->
                    <div class="cyber-nav-list text-start">
                        <c:if test="${currentUser.admin || sessionScope.user.admin || currentUser.vaiTro == 'Admin'}">
                            <a href="${pageContext.request.contextPath}/admin/dashboard"
                                class="cyber-nav-item-sb fw-bold mb-2"
                                style="background: rgba(14, 165, 233, 0.15); border: 1px solid rgba(14, 165, 233, 0.4); color: #38bdf8;">
                                <i class="bi bi-speedometer2 text-info"></i>
                                <span class="flex-grow-1">Quản Trị Viên (Admin)</span>
                                <span class="badge bg-primary text-white font-monospace"
                                    style="font-size:0.65rem;">ADMIN</span>
                            </a>
                        </c:if>
                        <a href="${pageContext.request.contextPath}/customer/dashboard"
                            class="cyber-nav-item-sb command-center ${fn:contains(reqUri, '/customer/dashboard') || fn:contains(reqUri, '/customer/command-center') ? 'active' : ''}">
                            <i class="bi bi-grid-1x2-fill text-primary"></i>
                            <span class="flex-grow-1">Tổng Quan Tài Khoản</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/profile"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/profile') ? 'active' : ''}">
                            <i class="bi bi-person-badge text-success"></i>
                            <span>Thông Tin Tài Khoản</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/order-history"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/order-history') || fn:contains(reqUri, '/order-detail') ? 'active' : ''}">
                            <i class="bi bi-bag-check text-primary"></i>
                            <span>Lịch Sử Đơn Hàng</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/stringing/booking"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/stringing') ? 'active' : ''}">
                            <i class="bi bi-tools text-secondary"></i>
                            <span>Đặt Lịch Căng Cước Đan Vợt</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/warranty/claim"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/warranty') ? 'active' : ''}">
                            <i class="bi bi-shield-check text-info"></i>
                            <span>Tra Cứu Bảo Hành</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/customer/debt"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/customer/debt') ? 'active' : ''}">
                            <i class="bi bi-wallet2 text-danger"></i>
                            <span>Ví &amp; Sổ Công Nợ</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/payment-history"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/payment-history') ? 'active' : ''}">
                            <i class="bi bi-credit-card text-info"></i>
                            <span>Lịch Sử Thanh Toán</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/invoice/lookup?type=mst${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/invoice/lookup') ? 'active' : ''}">
                            <i class="bi bi-receipt-cutoff text-primary"></i>
                            <span>Tra Cứu Hóa Đơn & MST</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/change-password"
                            class="cyber-nav-item-sb ${fn:contains(reqUri, '/change-password') ? 'active' : ''}">
                            <i class="bi bi-key text-warning"></i>
                            <span>Đổi Mật Khẩu</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/logout" class="cyber-nav-item-sb logout">
                            <i class="bi bi-box-arrow-right"></i>
                            <span>Đăng Xuất</span>
                        </a>
                    </div>
                </div>

                <!-- Showroom CSKH Info Box Đà Nẵng -->
                <div class="cyber-sidebar-box p-4 text-start">
                    <h6 class="fw-bold text-white mb-3 d-flex align-items-center">
                        <i class="bi bi-geo-alt-fill text-danger me-2"></i>Showroom CSKH Đà Nẵng
                    </h6>
                    <p class="small text-muted mb-2">
                        <i class="bi bi-pin-map text-success me-2"></i>498/6 Nguyễn Tri Phương, P. Hòa Cường, Q. Hải
                        Châu, TP. Đà Nẵng
                    </p>
                    <p class="small text-muted mb-2">
                        <i class="bi bi-telephone-outbound text-primary me-2"></i>Hotline: <a href="tel:0914340309"
                            class="text-decoration-none text-white fw-bold">0914.340.309</a>
                    </p>
                    <p class="small text-muted mb-0">
                        <i class="bi bi-clock-history text-warning me-2"></i>Mở cửa: 08:00 - 21:30 hàng ngày
                    </p>
                </div>