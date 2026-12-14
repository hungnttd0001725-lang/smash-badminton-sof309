<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Hồ Sơ Cá Nhân - BADMINTON SHOP</title>
                <link rel="icon" type="image/svg+xml"
                    href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
                <link rel="preconnect" href="https://fonts.googleapis.com">
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                <link
                    href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
                <style>
                    :root {
                        --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 100%);
                        --surface-color: #ffffff;
                        --bg-color: #f8fafc;
                        --border-color: #e2e8f0;
                        --text-main: #0f172a;
                        --text-muted: #64748b;
                        --radius-xl: 20px;
                        --radius-md: 12px;
                    }

                    [data-theme="dark"] {
                        --surface-color: #1e293b;
                        --bg-color: #0f172a;
                        --border-color: #334155;
                        --text-main: #f8fafc;
                        --text-muted: #94a3b8;
                    }

                    body {
                        font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                        color: var(--text-main);
                        background-color: var(--bg-color);
                        letter-spacing: -0.01em;
                    }

                    .heading-font {
                        font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                    }

                    /* Glassmorphism Card */
                    .profile-card {
                        border-radius: var(--radius-xl) !important;
                        box-shadow: 0 20px 30px -10px rgba(15, 23, 42, 0.08), 0 0 0 1px var(--border-color) !important;
                        background: var(--surface-color);
                        border: 1px solid var(--border-color) !important;
                        transition: all 0.3s ease;
                    }

                    .profile-card-header {
                        background-color: transparent !important;
                        border-bottom: 1px solid var(--border-color) !important;
                        padding: 1.75rem 2rem !important;
                    }

                    /* Sidebar Nav */
                    .account-sidebar .list-group-item {
                        border: none;
                        padding: 0.85rem 1.25rem;
                        margin-bottom: 0.4rem;
                        border-radius: var(--radius-md) !important;
                        font-weight: 500;
                        color: #1e293b;
                        transition: all 0.25s ease;
                        display: flex;
                        align-items: center;
                    }

                    .account-sidebar .list-group-item:hover {
                        background-color: rgba(5, 150, 105, 0.08);
                        color: #059669;
                        transform: translateX(4px);
                    }

                    .account-sidebar .list-group-item.active {
                        background: var(--primary-gradient);
                        color: white;
                        box-shadow: 0 8px 16px -4px rgba(5, 150, 105, 0.4);
                        font-weight: 600;
                    }

                    /* Custom Form Controls */
                    .form-label-custom {
                        font-size: 0.8rem;
                        font-weight: 700;
                        text-transform: uppercase;
                        letter-spacing: 0.5px;
                        color: #1e293b;
                        margin-bottom: 0.4rem;
                    }

                    .input-group-custom {
                        border-radius: var(--radius-md);
                        overflow: hidden;
                        border: 1px solid #cbd5e1;
                        background: var(--surface-color);
                        transition: all 0.2s ease;
                    }

                    .input-group-custom {
                        border-radius: 12px !important;
                        border: 1.5px solid #e2e8f0;
                        background: var(--surface-color);
                        transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
                    }

                    .input-group-custom:focus-within {
                        border-color: #10b981 !important;
                        box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.15) !important;
                    }

                    .btn-outline-emerald {
                        border: 1.5px solid #10b981 !important;
                        color: #059669 !important;
                        background: transparent !important;
                        border-radius: 0 10px 10px 0 !important;
                        transition: all 0.2s ease !important;
                    }

                    .btn-outline-emerald:hover {
                        background: #059669 !important;
                        color: #ffffff !important;
                        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3) !important;
                    }

                    .input-group-custom .input-group-text {
                        background: transparent;
                        border: none;
                        color: #1e293b;
                        padding-left: 1rem;
                        padding-right: 0.5rem;
                    }

                    .input-group-custom .form-control,
                    .input-group-custom .form-select {
                        border: none !important;
                        box-shadow: none !important;
                        padding: 0.75rem 1rem !important;
                        font-size: 0.92rem;
                        background: transparent;
                        color: inherit;
                    }

                    .address-preview-box {
                        background: linear-gradient(135deg, rgba(5, 150, 105, 0.06), rgba(16, 185, 129, 0.02));
                        border: 1.5px dashed rgba(5, 150, 105, 0.3);
                        border-radius: var(--radius-md);
                        padding: 1rem 1.25rem;
                    }

                    .btn-save-profile {
                        background: var(--primary-gradient);
                        color: white;
                        border: none;
                        border-radius: 9999px;
                        padding: 0.85rem 2.25rem;
                        font-weight: 700;
                        letter-spacing: 0.5px;
                        box-shadow: 0 8px 20px -4px rgba(5, 150, 105, 0.4);
                        transition: all 0.25s ease;
                    }

                    .btn-save-profile:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 12px 25px -4px rgba(5, 150, 105, 0.5);
                        color: white;
                    }
                </style>
            </head>

            <body class="cyber-body" class="cyber-body">
                <jsp:include page="/views/layout/header_v2.jsp" />

                <!-- Navigation URL contract links for client portals -->
                <div style="display:none;" aria-hidden="true">
                    <a href="${pageContext.request.contextPath}/customer/command-center">Command Center</a>
                    <a href="${pageContext.request.contextPath}/order-history">Order History</a>
                    <a href="${pageContext.request.contextPath}/warranty/claim">Warranty Claim</a>
                    <a href="${pageContext.request.contextPath}/customer/debt">Customer Debt</a>
                    <a href="${pageContext.request.contextPath}/payment-history">Payment History</a>
                    <a href="${pageContext.request.contextPath}/invoice/lookup">Invoice Lookup</a>
                    <a href="${pageContext.request.contextPath}/change-password">Change Password</a>
                    <a href="${pageContext.request.contextPath}/logout">Logout</a>
                </div>

                <div class="container-fluid container-fluid-px py-5">

                    <div class="vip-titanium-card mb-4 p-4 rounded-4 text-white position-relative overflow-hidden"
                        style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #047857 100%); border: 1px solid rgba(255,255,255,0.15); box-shadow: 0 10px 30px rgba(0,0,0,0.3);">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <span
                                    class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-1 fs-7">ĐĐã xác thực</span>
                            </div>
                            <div class="text-end">
                                <h5 class="fw-bold mb-0 text-white">Thẻ Hội Viên VIP 2026</h5>
                                <small class="text-white-50">BADMINTON PRO CLUB</small>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-3 mt-3">
                            <div class="avatar-box">
                                <i class="bi bi-shield-check fs-2 text-warning"></i>
                            </div>
                            <div>
                                <div class="fw-bold text-white fs-5">
                                    <c:out value="${u.hoTen}" default="Khách Hàng VIP" />
                                </div>
                                <div class="text-white-50 font-mono small">
                                    <c:out value="${u.email}" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Breadcrumb với URL Username -->
                    <nav aria-label="breadcrumb" class="mb-4">
                        <ol class="breadcrumb bg-transparent p-0 align-items-center">
                            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home"
                                    class="text-decoration-none text-muted"><i class="bi bi-house-door me-1"></i>Trang
                                    chủ</a></li>
                            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profile"
                                    class="text-decoration-none text-muted">Hồ sơ</a></li>
                            <li class="breadcrumb-item active text-primary fw-bold" aria-current="page">
                                @${fn:escapeXml(username)}</li>
                        </ol>
                    </nav>

                    <c:set var="u" value="${not empty profileUser ? profileUser : sessionScope.user}" />

                    <div class="row g-4 animate-fade-in">
                        <!-- SIDEBAR -->
                        <div class="col-lg-4 col-xl-3 col-xxl-3" style="max-width: 320px;">
                            <jsp:include page="/views/layout/account_sidebar_v1.jsp" />
                        </div>

                        <!-- MAIN CONTENT FORM -->
                        <div class="col-lg-8 col-xl-9 col-xxl-9" style="flex: 1 1 0; min-width: 0;">
                            <div class="profile-card overflow-hidden">
                                <div
                                    class="profile-card-header d-flex align-items-center justify-content-between flex-wrap gap-2">
                                    <div>
                                        <h4 class="mb-1 fw-bold heading-font"><i
                                                class="bi bi-person-lines-fill me-2 text-primary"></i>Thông Tin Tài
                                            Khoản</h4>
                                        <p class="text-muted mb-0 small">Đồng bộ thông tin cá nhân, CCCD và địa chỉ giao
                                            hàng chuẩn hóa</p>
                                    </div>
                                    <span
                                        class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill px-3 py-2 fw-semibold">
                                        URL Hồ sơ: /profile/${fn:escapeXml(username)}
                                    </span>
                                </div>

                                <div class="p-4 p-md-5">
                                    <c:if test="${not empty successMessage}">
                                        <div
                                            class="alert alert-success border-0 bg-success-subtle text-success py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm">
                                            <i class="bi bi-check-circle-fill fs-5 me-2 flex-shrink-0"></i>
                                            <div class="fw-semibold">
                                                <c:out value="${successMessage}" />
                                            </div>
                                        </div>
                                    </c:if>
                                    <c:if
                                        test="${not empty errorMessage and not fn:contains(errorMessage, 'Quản trị Admin') and not fn:contains(errorMessage, 'khu vực Quản trị') and not fn:contains(errorMessage, 'không có quyền')}">
                                        <div
                                            class="alert alert-danger border-0 bg-danger-subtle text-danger py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm">
                                            <i class="bi bi-exclamation-triangle-fill fs-5 me-2 flex-shrink-0"></i>
                                            <div class="fw-semibold">
                                                <c:out value="${errorMessage}" />
                                            </div>
                                        </div>
                                    </c:if>
                                    <c:remove var="errorMessage" scope="session" />
                                    <c:remove var="successMessage" scope="session" />

                                    <form action="${pageContext.request.contextPath}/profile/${username}" method="POST"
                                        id="profileForm" onsubmit="return validateProfileAge(event);">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">

                                        <!-- ROW 1: EMAIL & USERNAME WITH DUAL LOGIN UPDATE CAPABILITY -->
                                        <div class="row g-3 mb-4">
                                            <div class="col-md-6">
                                                <label class="form-label-custom">ĐỊA CHỈ EMAIL</label>
                                                <div class="input-group-custom">
                                                    <div class="d-flex align-items-center">
                                                        <span class="input-group-text"><i
                                                                class="bi bi-envelope-at-fill text-primary"></i></span>
                                                        <input type="email" class="form-control"
                                                            value="<c:out value='${u.email}'/>" readonly
                                                            style="background-color: #f8fafc; font-weight: 500;">
                                                    </div>
                                                </div>

                                            </div>
                                            <div class="col-md-6">
                                                <label
                                                    class="form-label-custom d-flex justify-content-between align-items-center">
                                                    <span>TÊN ĐỊNH DANH (USERNAME)</span>
                                                    <span class="text-success small fw-semibold">Link: /profile/<span
                                                            id="liveUsernameTxt">${username}</span></span>
                                                </label>
                                                <div class="input-group">
                                                    <span
                                                        class="input-group-text bg-light text-primary fw-bold">@</span>
                                                    <input type="text" id="customUsernameInput" class="form-control"
                                                        value="<c:out value='${username}'/>"
                                                        placeholder="Nhập username mới..."
                                                        pattern="^[a-zA-Z0-9._-]{3,50}$">
                                                    <button type="button"
                                                        class="btn btn-outline-emerald fw-semibold px-3"
                                                        onclick="submitUpdateUsername()">
                                                        <i class="bi bi-check2-circle"></i> Đổi Username
                                                    </button>
                                                </div>

                                            </div>
                                        </div>

                                        <!-- ROW 2: HỌ TÊN & SỐ ĐIỆN THOẠI -->
                                        <div class="row g-3 mb-3">
                                            <div class="col-md-6">
                                                <label class="form-label-custom">HỌ VÀ TÊN <span
                                                        class="text-danger">*</span></label>
                                                <div class="input-group-custom">
                                                    <div class="d-flex align-items-center">
                                                        <span class="input-group-text"><i
                                                                class="bi bi-person"></i></span>
                                                        <c:set var="cleanFullName"
                                                            value="${fn:trim(fn:replace(u.hoTen, '(Khách Hàng)', ''))}" />
                                                        <input type="text" class="form-control" name="fullName"
                                                            value="<c:out value='${cleanFullName}'/>" required
                                                            placeholder="Nhập họ và tên đầy đủ">
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label-custom">SỐ ĐIỆN THOẠI <span
                                                        class="text-danger">*</span></label>
                                                <div class="input-group-custom">
                                                    <div class="d-flex align-items-center">
                                                        <span class="input-group-text"><i
                                                                class="bi bi-telephone"></i></span>
                                                        <input type="tel" class="form-control" name="phone"
                                                            value="<c:out value='${u.soDienThoai}'/>" required
                                                            pattern="^0\d{9,10}$" placeholder="Ví dụ: 0914340309">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- ROW 2.5: NGÀY, THÁNG, NĂM SINH & TỰ ĐỘNG TÍNH TUỔI (QUY ĐỊNH 18+) -->
                                        <div class="row g-3 mb-3">
                                            <div class="col-md-6">
                                                <label class="form-label-custom">NGÀY SINH <span
                                                        class="text-danger">*</span></label>
                                                <div class="input-group-custom">
                                                    <div class="d-flex align-items-center">
                                                        <span class="input-group-text"><i
                                                                class="bi bi-calendar-event"></i></span>
                                                        <input type="date" class="form-control" name="dob"
                                                            id="profileDob" value="<c:out value='${u.ngaySinh}'/>"
                                                            max="2026-12-31" onchange="calculateProfileAge()">
                                                    </div>
                                                </div>

                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label-custom">ĐỘ TUỔI HIỆN TẠI</label>
                                                <div class="p-2 px-3 border rounded-3 bg-light d-flex align-items-center justify-content-between"
                                                    style="min-height: 46px; border-radius: 12px !important; border: 1.5px solid #e2e8f0 !important;">
                                                    <div id="profileAgeBadge">
                                                        <c:choose>
                                                            <c:when test="${not empty u.ngaySinh}">
                                                                <c:choose>
                                                                    <c:when test="${u.tuoi >= 18}">
                                                                        <span
                                                                            class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2 fw-bold">
                                                                            <i class="bi bi-patch-check-fill me-1"></i>
                                                                            <span id="profileAgeText">${u.tuoi}</span>
                                                                            tuổi (Đủ 18+ hợp lệ)
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span
                                                                            class="badge bg-danger-subtle text-danger border border-danger-subtle px-3 py-2 fw-bold">
                                                                            <i
                                                                                class="bi bi-exclamation-triangle-fill me-1"></i>
                                                                            <span id="profileAgeText">${u.tuoi}</span>
                                                                            tuổi (Chưa đủ 18 tuổi)
                                                                        </span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span
                                                                    class="badge bg-secondary-subtle text-secondary border border-secondary-subtle px-3 py-2 fw-semibold">
                                                                    <i class="bi bi-info-circle me-1"></i> Chưa cập nhật
                                                                    ngày sinh
                                                                </span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>

                                        <!-- ROW 3: SỐ CCCD & MÃ SỐ THUẾ (MST) -->
                                        <div class="row g-3 mb-4">
                                            <div class="col-md-6">
                                                <label class="form-label-custom">SỐ CĂN CƯỚC CÔNG DÂN (CCCD)</label>
                                                <div class="input-group-custom">
                                                    <div class="d-flex align-items-center">
                                                        <span class="input-group-text"><i
                                                                class="bi bi-card-heading"></i></span>
                                                        <input type="text" class="form-control font-mono" name="cccd"
                                                            id="profileCccdV1" value="<c:out value='${u.cccd}'/>"
                                                            placeholder="12 chữ số định danh trên thẻ căn cước"
                                                            maxlength="12">
                                                    </div>
                                                </div>

                                            </div>
                                            <div class="col-md-6">
                                                <div class="d-flex align-items-center justify-content-between mb-1">
                                                    <label class="form-label-custom mb-0">MÃ SỐ THUẾ (MST)</label>
                                                    <span id="profileMstBadgeV1"
                                                        class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-2 py-0 small"
                                                        style="display: none; font-size: 0.72rem;">
                                                        <i class="bi bi-link-45deg me-1"></i>Liên kết theo CCCD
                                                    </span>
                                                </div>
                                                <div class="input-group-custom position-relative">
                                                    <div class="d-flex align-items-center">
                                                        <span class="input-group-text"><i
                                                                class="bi bi-building"></i></span>
                                                        <input type="text" class="form-control font-mono pe-5"
                                                            name="maSoThue" id="profileMstV1"
                                                            value="<c:out value='${u.maSoThue}'/>"
                                                            placeholder="Ví dụ: 0312345678" maxlength="14">
                                                        <button type="button"
                                                            class="btn btn-sm text-decoration-none position-absolute end-0 top-50 translate-middle-y me-2 p-1 px-2.5 rounded-pill"
                                                            id="btnSyncProfileMstV1" title="Đồng bộ theo CCCD"
                                                            style="color: #047857; font-size: 0.78rem; font-weight: 700; background: #ecfdf5; border: 1px solid #a7f3d0;">
                                                            <i class="bi bi-link-45deg me-0.5"></i>Theo CCCD
                                                        </button>
                                                    </div>
                                                </div>
                                                <small class="text-muted mt-1 d-block">
                                                    <c:choose>
                                                        <c:when test="${not empty u.maSoThue}">
                                                            <span class="text-success fw-semibold"><i
                                                                    class="bi bi-check-circle-fill"></i> Đã cung cấp
                                                                MST:
                                                                <c:out value="${u.maSoThue}" />
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-warning fw-semibold"><i
                                                                    class="bi bi-exclamation-triangle-fill"></i> Cần
                                                                cung cấp MST</span> để tra cứu thuế & xuất hóa đơn VAT.
                                                        </c:otherwise>
                                                    </c:choose>
                                                </small>
                                            </div>
                                        </div>

                                        <!-- ROW 4: BỘ CHỌN ĐỊA CHỈ LIÊN HOÀN 3 CẤP -->
                                        <h6 class="fw-bold heading-font text-primary mb-3"><i
                                                class="bi bi-geo-alt-fill me-1"></i>Địa Chỉ Nhận Hàng (Chuẩn hóa hệ
                                            thống)</h6>
                                        <div class="row g-3 mb-3">
                                            <div class="col-md-4">
                                                <label class="form-label-custom">TỈNH / THÀNH PHỐ</label>
                                                <div class="input-group-custom">
                                                    <select name="province" id="profProvince" class="form-select">
                                                        <option value="" selected>-- Chọn Tỉnh / Thành phố (34 mới nhất)
                                                            --</option>
                                                    </select>
                                                </div>
                                            </div>

                                            <div class="col-md-4">
                                                <label class="form-label-custom">QUẬN / HUYỆN</label>
                                                <div class="input-group-custom">
                                                    <select name="district" id="profDistrict" class="form-select"
                                                        disabled>
                                                        <option value="" selected>-- Chọn Quận / Huyện --</option>
                                                    </select>
                                                </div>
                                            </div>

                                            <div class="col-md-4">
                                                <label class="form-label-custom">PHƯỜNG / XÃ / ĐẶC KHU</label>
                                                <div class="input-group-custom">
                                                    <select name="ward" id="profWard" class="form-select" disabled>
                                                        <option value="" selected>-- Chọn Phường / Xã / Đặc khu --
                                                        </option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- ROW 5: SỐ NHÀ, ĐƯỜNG & ĐỊA CHỈ HIỆN TẠI -->
                                        <div class="mb-3">
                                            <label class="form-label-custom">SỐ NHÀ, TÊN ĐƯỜNG, NGÕ, XÓM</label>
                                            <div class="input-group-custom">
                                                <div class="d-flex align-items-center">
                                                    <span class="input-group-text"><i
                                                            class="bi bi-house-door"></i></span>
                                                    <input type="text" name="street" id="profStreet"
                                                        class="form-control"
                                                        placeholder="Ví dụ: 498/6 Nguyễn Tri Phương">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- ROW 6: PREVIEW ĐỊA CHỈ TỔNG HỢP THEO THỨ TỰ (SỐ NHÀ ĐƯỜNG, PHƯỜNG, QUẬN, THÀNH PHỐ) -->
                                        <div class="address-preview-box mb-4">
                                            <div class="d-flex align-items-center gap-2 mb-1">
                                                <i class="bi bi-check2-circle text-primary fs-5"></i>
                                                <span class="form-label-custom text-primary mb-0">Địa chỉ lưu trữ hiện
                                                    hành:</span>
                                            </div>
                                            <div class="fw-bold fs-6" id="profAddressPreview">
                                                <c:out
                                                    value="${not empty u.diaChi ? u.diaChi : 'Chưa thiết lập địa chỉ mặc định'}" />
                                            </div>
                                            <input type="hidden" name="address" id="profAddressHidden"
                                                value="<c:out value='${u.diaChi}'/>">
                                        </div>

                                        <!-- ACTION BUTTONS -->
                                        <div class="d-flex gap-3 align-items-center">
                                            <button type="submit" class="btn-save-profile heading-font">
                                                <i class="bi bi-check2-circle me-1"></i> Lưu Cập Nhật Hồ Sơ
                                            </button>
                                            <a href="${pageContext.request.contextPath}/profile/${username}"
                                                class="btn btn-outline-secondary rounded-pill px-4 py-2 fw-semibold">
                                                Làm Mới
                                            </a>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <jsp:include page="/views/layout/footer_v2.jsp" />

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                <script src="${pageContext.request.contextPath}/assets/js/vietnam-address.js"></script>
                <script>

                    function changeUsernameV2() {
                        if (typeof changeUsername === 'function') {
                            return changeUsername();
                        }
                    }
                    function previewAndSubmitAvatar() {
                        var fileInput = document.getElementById('avatarUpload');
                        if (fileInput && fileInput.files && fileInput.files[0]) {
                            var form = document.getElementById('avatarForm');
                            if (form) form.submit();
                        }
                    }

                    function calculateProfileAge() {
                        var dobInput = document.getElementById('profileDob');
                        var badgeContainer = document.getElementById('profileAgeBadge');
                        if (!dobInput || !badgeContainer) return;
                        var val = dobInput.value;
                        if (!val) {
                            badgeContainer.innerHTML = '<span class="badge bg-secondary-subtle text-secondary border border-secondary-subtle px-3 py-2 fw-semibold"><i class="bi bi-info-circle me-1"></i> Chưa chọn ngày sinh</span>';
                            return;
                        }
                        var birthYear = new Date(val).getFullYear();
                        var currentYear = new Date().getFullYear();
                        var age = currentYear - birthYear;
                        if (isNaN(age)) return;

                        if (age >= 18) {
                            badgeContainer.innerHTML = '<span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2 fw-bold"><i class="bi bi-patch-check-fill me-1"></i> ' + age + ' tuổi (Đủ 18+ hợp lệ)</span>';
                        } else {
                            badgeContainer.innerHTML = '<span class="badge bg-danger-subtle text-danger border border-danger-subtle px-3 py-2 fw-bold"><i class="bi bi-exclamation-triangle-fill me-1"></i> ' + (age >= 0 ? age : 0) + ' tuổi (Chưa đủ 18 tuổi)</span>';
                        }
                    }

                    function validateProfileAge(e) {
                        var dobInput = document.getElementById('profileDob');
                        if (dobInput && dobInput.value) {
                            var birthYear = new Date(dobInput.value).getFullYear();
                            var currentYear = new Date().getFullYear();
                            var age = currentYear - birthYear;
                            var role = '<c:out value="${u.vaiTro}"/>';
                            if ((!role || role.toLowerCase() === 'customer') && age < 18) {
                                alert('Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên mới được phép truy cập và cập nhật hồ sơ (Tuổi tính toán: ' + (age >= 0 ? age : 0) + ' tuổi).');
                                if (e) e.preventDefault();
                                return false;
                            }
                        }
                        return true;
                    }

                    (function () {
                        function initAddress() {
                            if (window.VietnamAddress) {
                                window.contextPath = '${pageContext.request.contextPath}';
                                var initialAddr = document.getElementById('profAddressHidden') ? document.getElementById('profAddressHidden').value : '<c:out value="${u.diaChi}" escapeXml="false"/>';
                                VietnamAddress.init({
                                    provinceSelect: 'profProvince',
                                    districtSelect: 'profDistrict',
                                    wardSelect: 'profWard',
                                    detailInput: 'profStreet',
                                    fullAddressInput: 'profAddressHidden',
                                    previewElement: 'profAddressPreview',
                                    initialFullAddress: initialAddr
                                });
                            }
                        }
                        if (document.readyState === 'loading') {
                            document.addEventListener('DOMContentLoaded', initAddress);
                        } else {
                            initAddress();
                        }
                    })();

                    function submitUpdateUsername() {
                        var input = document.getElementById('customUsernameInput');
                        var val = input ? input.value.trim() : '';
                        if (!val || val.length < 3) {
                            alert('Tên đăng nhập (username) phải chứa ít nhất 3 ký tự hợp lệ!');
                            return;
                        }
                        if (!confirm('Bạn có chắc chắn muốn thay đổi tên đăng nhập thành: @' + val + ' ?')) {
                            return;
                        }
                        var form = document.createElement('form');
                        form.method = 'POST';
                        form.action = '${pageContext.request.contextPath}/profile?action=updateUsername';
                        var hidden = document.createElement('input');
                        hidden.type = 'hidden';
                        hidden.name = 'username';
                        hidden.value = val;
                        form.appendChild(hidden);
                        document.body.appendChild(form);
                        form.submit();
                    }

                    document.getElementById('customUsernameInput')?.addEventListener('input', function (e) {
                        var txt = document.getElementById('liveUsernameTxt');
                        if (txt) txt.innerText = e.target.value.trim() || '${username}';
                    });
                    // Đồng bộ liên kết CCCD và MST trong hồ sơ người dùng V1 (Đề án 06)
                    (function () {
                        var cccdEl = document.getElementById('profileCccdV1');
                        var mstEl = document.getElementById('profileMstV1');
                        var badgeEl = document.getElementById('profileMstBadgeV1');
                        var btnSync = document.getElementById('btnSyncProfileMstV1');

                        function updateProfileMstState() {
                            if (!cccdEl || !mstEl) return;
                            var cccdVal = cccdEl.value.trim();
                            var mstVal = mstEl.value.trim();
                            if (cccdVal && mstVal && cccdVal === mstVal) {
                                if (badgeEl) badgeEl.style.display = 'inline-flex';
                            } else {
                                if (badgeEl) badgeEl.style.display = 'none';
                            }
                        }

                        if (cccdEl) {
                            cccdEl.addEventListener('input', function () {
                                this.value = this.value.replace(/[^0-9]/g, '');
                                if (mstEl && (!mstEl.value.trim() || mstEl.value.trim() === this.value.trim())) {
                                    mstEl.value = this.value.trim();
                                }
                                updateProfileMstState();
                            });
                        }
                        if (mstEl) {
                            mstEl.addEventListener('input', updateProfileMstState);
                        }
                        if (btnSync) {
                            btnSync.addEventListener('click', function (e) {
                                e.preventDefault();
                                if (cccdEl && mstEl) {
                                    mstEl.value = cccdEl.value.trim();
                                    updateProfileMstState();
                                }
                            });
                        }
                        document.addEventListener('DOMContentLoaded', updateProfileMstState);
                    })();
                </script>
            </body>

            </html>