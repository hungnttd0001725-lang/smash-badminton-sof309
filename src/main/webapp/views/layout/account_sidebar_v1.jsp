<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

            <%-- Account Sidebar V1 Component (Quản Lý Danh Tính & Hồ Sơ Cá Nhân VIP Luxury SaaS Standard) - Đồng bộ
                100% với phiên bản V2: Avatar vuông nếp gấp 4 góc, Thẻ VIP 2026, 9 chức năng menu --%>

                <c:set var="currentUser" value="${not empty sessionScope.user ? sessionScope.user : profileUser}" />
                <c:set var="reqUri" value="${pageContext.request.requestURI}" />
                <c:set var="avatarSrc"
                    value="${not empty currentUser.avatarUrl ? (fn:startsWith(currentUser.avatarUrl, 'http') ? currentUser.avatarUrl : pageContext.request.contextPath.concat('/').concat(currentUser.avatarUrl)) : pageContext.request.contextPath.concat('/assets/img/profile/default-avatar.svg')}" />

                <style>
                    .account-sidebar-v1-box {
                        min-width: 275px;
                        border-radius: 1.25rem !important;
                        box-shadow: 0 10px 30px -5px rgba(0, 0, 0, 0.05), 0 0 1px 1px rgba(0, 0, 0, 0.03) !important;
                        background: #ffffff;
                        border: 1px solid #e2e8f0 !important;
                        overflow: hidden;
                        transition: all 0.3s ease;
                        width: 100%;
                        color: #0f172a;
                    }

                    .account-sidebar-v1-box:hover {
                        box-shadow: 0 15px 35px -5px rgba(5, 150, 105, 0.1), 0 0 1px 1px rgba(5, 150, 105, 0.1) !important;
                        border-color: #a7f3d0 !important;
                    }

                    .v1-avatar-zone-sidebar {
                        position: relative;
                        width: 120px;
                        height: 120px;
                        margin: 0 auto 1.25rem auto;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                    }

                    .v1-avatar-zone-sidebar .avatar-folded-square-wrapper {
                        position: relative;
                        width: 110px;
                        height: 110px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        filter: drop-shadow(0 6px 16px rgba(5, 150, 105, 0.25));
                    }

                    .v1-avatar-zone-sidebar .avatar-folded-square {
                        width: 110px !important;
                        height: 110px !important;
                        max-width: 110px !important;
                        max-height: 110px !important;
                        position: relative;
                        padding: 3px;
                        background: linear-gradient(135deg, #059669 0%, #10b981 50%, #0284c7 100%);
                        clip-path: polygon(14px 0%, calc(100% - 14px) 0%, 100% 14px, 100% calc(100% - 14px), calc(100% - 14px) 100%, 14px 100%, 0% calc(100% - 14px), 0% 14px);
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        overflow: hidden !important;
                        border-radius: 12px;
                    }

                    .v1-avatar-zone-sidebar .avatar-folded-square img {
                        width: 100% !important;
                        height: 100% !important;
                        max-width: 100% !important;
                        max-height: 100% !important;
                        object-fit: cover !important;
                        display: block !important;
                        clip-path: polygon(12px 0%, calc(100% - 12px) 0%, 100% 12px, 100% calc(100% - 12px), calc(100% - 12px) 100%, 12px 100%, 0% calc(100% - 12px), 0% 12px);
                        background: #f1f5f9;
                        transition: transform 0.3s ease;
                    }

                    .v1-avatar-zone-sidebar:hover .avatar-folded-square img {
                        transform: scale(1.08);
                    }

                    .v1-avatar-cam-btn {
                        position: absolute;
                        bottom: 0px;
                        right: 0px;
                        width: 34px;
                        height: 34px;
                        border-radius: 50%;
                        background: #059669;
                        color: #ffffff;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 0.9rem;
                        cursor: pointer;
                        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
                        border: 2.5px solid #ffffff;
                        transition: all 0.2s ease;
                        z-index: 10;
                    }

                    .v1-avatar-cam-btn:hover {
                        transform: scale(1.1);
                        background: #047857;
                    }

                    .v1-nav-item-sb {
                        display: flex;
                        align-items: center;
                        gap: 0.75rem;
                        padding: 0.85rem 1.15rem;
                        margin-bottom: 0.35rem;
                        border-radius: 0.85rem;
                        font-weight: 600;
                        font-size: 0.92rem;
                        color: #475569;
                        text-decoration: none;
                        transition: all 0.22s cubic-bezier(0.4, 0, 0.2, 1);
                        border: 1px solid transparent;
                        white-space: nowrap;
                    }

                    .v1-nav-item-sb:hover {
                        background-color: rgba(5, 150, 105, 0.08);
                        color: #059669;
                        transform: translateX(4px);
                    }

                    .v1-nav-item-sb.active {
                        background: linear-gradient(135deg, #059669 0%, #047857 100%) !important;
                        color: #ffffff !important;
                        box-shadow: 0 8px 20px -4px rgba(5, 150, 105, 0.45) !important;
                        font-weight: 700;
                    }

                    .v1-nav-item-sb.active i {
                        color: #ffffff !important;
                    }

                    .v1-nav-item-sb.command-center {
                        background: rgba(239, 68, 68, 0.06);
                        color: #dc2626;
                        border: 1px solid rgba(239, 68, 68, 0.15);
                    }

                    .v1-nav-item-sb.command-center:hover {
                        background: rgba(239, 68, 68, 0.12);
                        color: #b91c1c;
                    }

                    .v1-nav-item-sb.command-center.active {
                        background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%) !important;
                        color: #ffffff !important;
                    }

                    .v1-nav-item-sb.admin-link {
                        background: rgba(14, 165, 233, 0.08);
                        color: #0284c7;
                        border: 1px solid rgba(14, 165, 233, 0.25);
                    }

                    .v1-nav-item-sb.admin-link:hover {
                        background: rgba(14, 165, 233, 0.16);
                        color: #0369a1;
                    }

                    .v1-nav-item-sb.logout {
                        color: #ef4444;
                        margin-top: 0.5rem;
                        border-top: 1px dashed #e2e8f0;
                        padding-top: 1rem;
                    }

                    .v1-nav-item-sb.logout:hover {
                        background-color: rgba(239, 68, 68, 0.08);
                        color: #dc2626;
                    }

                    .email-display-text {
                        max-width: 260px;
                        margin: 0 auto;
                        overflow: hidden;
                        text-overflow: ellipsis;
                        white-space: nowrap;
                    }

                    .vip-titanium-card {
                        transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
                    }

                    .vip-titanium-card:hover {
                        transform: translateY(-3px) scale(1.01);
                        box-shadow: 0 16px 36px -4px rgba(0, 0, 0, 0.6), 0 0 20px rgba(56, 189, 248, 0.25) !important;
                        border-color: rgba(56, 189, 248, 0.4) !important;
                    }
                </style>

                <div class="account-sidebar-v1-box p-4 text-center mb-4">
                    <!-- Avatar vuông có nếp gấp 4 góc (Folded Square) -->
                    <div class="v1-avatar-zone-sidebar">
                        <div class="avatar-folded-square-wrapper">
                            <div class="avatar-folded-square" style="width: 110px; height: 110px; overflow: hidden;">
                                <img src="${avatarSrc}" id="sidebarV1AvatarImg" alt="${currentUser.hoTen}"
                                    style="width: 100%; height: 100%; max-width: 110px; max-height: 110px; object-fit: cover; display: block;"
                                    onerror="this.src='${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg'">
                            </div>
                        </div>
                        <label for="quickAvatarInputV1" class="v1-avatar-cam-btn" title="Cập nhật ảnh đại diện">
                            <i class="bi bi-camera-fill"></i>
                        </label>
                    </div>

                    <!-- Form upload avatar ẩn -->
                    <form id="quickAvatarFormV1"
                        action="${pageContext.request.contextPath}/profile?action=updateAvatar&csrfToken=${sessionScope.csrfToken}"
                        method="post" enctype="multipart/form-data" style="display:none;">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="file" id="quickAvatarInputV1" name="avatar"
                            accept="image/png,image/jpeg,image/jpg,image/webp" onchange="this.form.submit();">
                    </form>

                    <h4 class="user-name px-2 text-wrap fw-bold text-dark mb-1">
                        <c:out
                            value="${not empty currentUser.hoTenDisplay ? currentUser.hoTenDisplay : fn:replace(currentUser.hoTen, '(Khách Hàng)', '')}" />
                    </h4>
                    <p class="text-muted mb-2 email-display-text" style="font-size: 0.85rem;"><i
                            class="bi bi-envelope me-1 text-primary"></i>
                        <c:out value="${currentUser.email}" />
                    </p>
                    <p class="text-muted mb-3" style="font-size: 0.875rem;">@
                        <c:out value="${not empty currentUser.username ? currentUser.username : 'khachhang'}" />
                    </p>

                    <!-- Thẻ Hội Viên VIP 2026 Titanium Pro Card (Phong cách Credit Card Luxury Dark Sapphire / Metallic) -->
                    <div class="vip-titanium-card p-3.5 rounded-4 mb-3 text-start position-relative overflow-hidden eff-btn-shimmer"
                        style="background: linear-gradient(135deg, #090d16 0%, #1e293b 50%, #0f172a 100%); 
                border: 1px solid rgba(255, 255, 255, 0.15); 
                box-shadow: 0 12px 28px -6px rgba(0, 0, 0, 0.45), inset 0 1px 0 rgba(255, 255, 255, 0.2);
                border-radius: 1.25rem;">
                        <div class="d-flex justify-content-between align-items-center mb-2.5 pb-2 border-bottom"
                            style="border-color: rgba(255, 255, 255, 0.12) !important;">
                            <div class="d-flex align-items-center gap-1.5">
                                <i class="bi bi-cpu-fill fs-6" style="color: #38bdf8;"></i>
                                <span class="text-white font-mono fw-bold text-uppercase tracking-wider"
                                    style="font-size: 0.75rem; letter-spacing: 0.8px;">
                                    Thẻ Hội Viên VIP 2026
                                </span>
                            </div>
                            <span class="badge"
                                style="background: linear-gradient(135deg, #38bdf8 0%, #0284c7 100%); color: #ffffff; font-weight: 800; font-size: 0.65rem; border-radius: 6px; padding: 2px 8px; letter-spacing: 0.5px;">
                                PRO
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="small" style="color: #94a3b8; font-size: 0.8rem;">Cấp bậc:</span>
                            <span class="font-mono text-white fw-bold" style="font-size: 0.85rem;"><i
                                    class="bi bi-award-fill me-1" style="color: #cbd5e1;"></i>VIP Member</span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="small" style="color: #94a3b8; font-size: 0.8rem;">Hạng thành viên:</span>
                            <span class="font-mono text-white fw-bold" style="font-size: 0.85rem;">
                                <c:out value="${not empty currentUser.vaiTro ? currentUser.vaiTro : 'Customer'}" />
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="small" style="color: #94a3b8; font-size: 0.8rem;">Điểm tích lũy:</span>
                            <span class="font-mono text-white fw-bold" style="font-size: 0.85rem;">
                                <c:out value="${not empty currentUser.diemThuong ? currentUser.diemThuong : 0}" /> Điểm
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-2 flex-nowrap"
                            style="white-space: nowrap;">
                            <span class="small flex-shrink-0" style="color: #94a3b8; font-size: 0.8rem;">Mã định
                                danh:</span>
                            <span class="font-mono text-white fw-bold text-end ms-2 text-nowrap"
                                style="font-size: 0.85rem; letter-spacing: 0.5px;">
                                Mã KH: KH-<c:choose>
                                    <c:when test="${currentUser.maNguoiDung < 10}">0${currentUser.maNguoiDung}</c:when>
                                    <c:otherwise>${currentUser.maNguoiDung}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center pt-1 border-top"
                            style="border-color: rgba(255, 255, 255, 0.08) !important;">
                            <span class="small" style="color: #94a3b8; font-size: 0.78rem;">Bảo mật tài khoản:</span>
                            <span class="font-mono fw-semibold" style="color: #34d399; font-size: 0.75rem;">
                                <i class="bi bi-shield-fill-check me-1"></i>Đã xác thực
                            </span>
                        </div>
                    </div>

                    <!-- Danh sách Menu điều hướng đầy đủ tính năng -->
                    <div class="nav-list text-start p-0">
                        <c:if test="${currentUser.admin || sessionScope.user.admin || currentUser.vaiTro == 'Admin'}">
                            <a href="${pageContext.request.contextPath}/admin/dashboard"
                                class="v1-nav-item-sb admin-link fw-bold mb-2">
                                <i class="bi bi-speedometer2 text-info"></i>
                                <span class="flex-grow-1">Quản Trị Viên (Admin)</span>
                                <span class="badge bg-primary text-white font-monospace"
                                    style="font-size:0.65rem;">ADMIN</span>
                            </a>
                        </c:if>
                        <a href="${pageContext.request.contextPath}/customer/dashboard"
                            class="v1-nav-item-sb command-center ${fn:contains(reqUri, '/customer/dashboard') || fn:contains(reqUri, '/customer/command-center') ? 'active' : ''}">
                            <i class="bi bi-grid-1x2-fill text-primary"></i>
                            <span class="flex-grow-1">Tổng Quan Tài Khoản</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/profile"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/profile') ? 'active' : ''}">
                            <i class="bi bi-person-badge text-success"></i>
                            <span>Hồ Sơ Cá Nhân</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/order-history"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/order-history') || fn:contains(reqUri, '/order-detail') ? 'active' : ''}">
                            <i class="bi bi-bag-check text-primary"></i>
                            <span>Đơn Hàng Của Tôi</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/stringing/booking"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/stringing') ? 'active' : ''}">
                            <i class="bi bi-tools text-secondary"></i>
                            <span>Đặt Lịch Căng Cước Đan Vợt</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/warranty/claim"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/warranty') ? 'active' : ''}">
                            <i class="bi bi-shield-check text-info"></i>
                            <span>Bảo Hành Serial Laser</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/customer/debt"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/customer/debt') ? 'active' : ''}">
                            <i class="bi bi-wallet2 text-danger"></i>
                            <span>Quản Lý Công Nợ</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/payment-history"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/payment-history') ? 'active' : ''}">
                            <i class="bi bi-credit-card text-info"></i>
                            <span>Lịch Sử Thanh Toán</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/invoice/lookup?type=mst${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/invoice/lookup') ? 'active' : ''}">
                            <i class="bi bi-receipt-cutoff text-primary"></i>
                            <span>Tra Cứu Hóa Đơn & MST</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/change-password"
                            class="v1-nav-item-sb ${fn:contains(reqUri, '/change-password') ? 'active' : ''}">
                            <i class="bi bi-key text-warning"></i>
                            <span>Đổi Mật Khẩu</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/logout" class="v1-nav-item-sb logout">
                            <i class="bi bi-box-arrow-right"></i>
                            <span>Đăng Xuất</span>
                        </a>
                    </div>
                </div>

                <!-- Showroom CSKH Info Box Đà Nẵng (V1) -->
                <div class="account-sidebar-v1-box p-4 text-start">
                    <h6 class="fw-bold text-dark mb-3 d-flex align-items-center">
                        <i class="bi bi-geo-alt-fill text-danger me-2"></i>Showroom CSKH Đà Nẵng
                    </h6>
                    <p class="small text-muted mb-2">
                        <i class="bi bi-pin-map text-success me-2"></i>498/6 Nguyễn Tri Phương, P. Hòa Cường, Q. Hải
                        Châu, TP. Đà Nẵng
                    </p>
                    <p class="small text-muted mb-2">
                        <i class="bi bi-telephone-outbound text-primary me-2"></i>Hotline: <a href="tel:0914340309"
                            class="text-decoration-none text-dark fw-bold">0914.340.309</a>
                    </p>
                    <p class="small text-muted mb-0">
                        <i class="bi bi-clock-history text-warning me-2"></i>Mở cửa: 08:00 - 21:30 hàng ngày
                    </p>
                </div>