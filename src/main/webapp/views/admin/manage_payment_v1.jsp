<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Quản Lý Thanh Toán & Chuyển Khoản - Admin Badminton Shop</title>
                    <!-- Bootstrap 5.3.3 CSS -->
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <!-- Bootstrap Icons -->
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
                    <!-- Google Fonts Plus Jakarta Sans, Outfit, JetBrains Mono -->
                    <link
                        href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap"
                        rel="stylesheet">
                    <!-- SweetAlert2 for Elite Notifications -->
                    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
                    <link rel="stylesheet"
                        href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
                    <link rel="stylesheet"
                        href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1">

                    <style>
                        :root {
                            --bs-primary: #059669;
                            --bs-primary-rgb: 5, 150, 105;
                            --primary-gradient: linear-gradient(135deg, #059669 0%, #10b981 100%);
                            --dark-gradient: linear-gradient(135deg, #0f172a 0%, #064e3b 100%);
                            --card-glass: rgba(255, 255, 255, 0.95);
                            --border-color: #e2e8f0;
                            --bg-body: #f8fafc;
                        }

                        body {
                            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                            background-color: var(--bg-body);
                            color: #1e293b;
                            letter-spacing: -0.01em;
                            -webkit-font-smoothing: antialiased;
                        }

                        /* Badge Trạng Thái VIP Cải Tiến */
                        .badge-cho-xac-nhan {
                            background: #fef3c7;
                            color: #b45309;
                            border: 1px solid #fde68a;
                            box-shadow: 0 1px 3px rgba(217, 119, 6, 0.12);
                        }

                        .badge-da-thanh-toan {
                            background: #d1fae5;
                            color: #065f46;
                            border: 1px solid #a7f3d0;
                            box-shadow: 0 1px 3px rgba(5, 150, 105, 0.12);
                        }

                        .badge-tu-choi {
                            background: #fee2e2;
                            color: #991b1b;
                            border: 1px solid #fecaca;
                        }

                        .badge-cod {
                            background: #ede9fe;
                            color: #5b21b6;
                            border: 1px solid #ddd6fe;
                        }

                        .status-badge {
                            padding: 6px 13px;
                            border-radius: 20px;
                            font-size: 0.75rem;
                            font-weight: 700;
                            display: inline-flex;
                            align-items: center;
                            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.02);
                            white-space: nowrap;
                        }

                        .pulse-dot-amber {
                            width: 8px;
                            height: 8px;
                            background-color: #d97706;
                            border-radius: 50%;
                            display: inline-block;
                            margin-right: 6px;
                            box-shadow: 0 0 0 0 rgba(217, 119, 6, 0.7);
                            animation: pulseAmber 1.6s infinite cubic-bezier(0.66, 0, 0, 1);
                        }

                        /* Table Header High Contrast VIP */
                        #paymentTable thead th,
                        .admin-table-luxury thead th {
                            background: linear-gradient(135deg, #091222 0%, #111e38 50%, #1e293b 100%) !important;
                            color: #ffffff !important;
                            font-weight: 800 !important;
                            font-size: 0.76rem !important;
                            letter-spacing: 0.8px !important;
                            text-transform: uppercase !important;
                            padding: 1.1rem 1rem !important;
                            border-bottom: 2.5px solid #10b981 !important;
                            border-top: none !important;
                            text-shadow: 0 1px 2px rgba(0, 0, 0, 0.4) !important;
                            box-shadow: none !important;
                            vertical-align: middle !important;
                        }

                        /* Action Buttons */
                        .btn-action-approve {
                            background: linear-gradient(135deg, #059669 0%, #10b981 100%) !important;
                            color: #ffffff !important;
                            border: none !important;
                            box-shadow: 0 4px 14px rgba(5, 150, 105, 0.38) !important;
                            font-weight: 700 !important;
                            font-size: 0.82rem !important;
                            padding: 7px 16px !important;
                            border-radius: 50px !important;
                            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1) !important;
                            display: inline-flex !important;
                            align-items: center !important;
                            gap: 6px !important;
                            cursor: pointer !important;
                            text-decoration: none !important;
                        }

                        .btn-action-approve:hover {
                            transform: translateY(-2px) scale(1.03) !important;
                            box-shadow: 0 8px 22px rgba(5, 150, 105, 0.55) !important;
                            color: #ffffff !important;
                        }

                        .btn-action-approve:active {
                            transform: translateY(0) !important;
                        }

                        .btn-action-reject {
                            background: linear-gradient(135deg, #dc2626 0%, #ef4444 100%) !important;
                            color: #ffffff !important;
                            border: none !important;
                            box-shadow: 0 4px 14px rgba(220, 38, 38, 0.35) !important;
                            font-weight: 700 !important;
                            font-size: 0.82rem !important;
                            padding: 7px 14px !important;
                            border-radius: 50px !important;
                            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1) !important;
                            display: inline-flex !important;
                            align-items: center !important;
                            gap: 6px !important;
                            cursor: pointer !important;
                            text-decoration: none !important;
                        }

                        .btn-action-reject:hover {
                            transform: translateY(-2px) scale(1.03) !important;
                            box-shadow: 0 8px 20px rgba(220, 38, 38, 0.5) !important;
                            color: #ffffff !important;
                        }

                        .btn-action-reject:active {
                            transform: translateY(0) !important;
                        }
                    </style>
                </head>

                <body class="bg-light">
                    <div class="admin-shell">
                        <jsp:include page="/views/layout/sidebar_admin_v1.jsp" />

                        <div class="admin-main-wrap">
                            <jsp:include page="/views/layout/admin_header_v1.jsp" />

                            <main class="admin-main-content">
                                <!-- Tính toán số liệu thống kê KPI -->
                                <c:set var="totalPayments" value="${payments != null ? payments.size() : 0}" />
                                <c:set var="pendingCount" value="0" />
                                <c:set var="paidCount" value="0" />
                                <c:set var="rejectedCount" value="0" />
                                <c:set var="totalRevenue" value="0" />
                                <c:forEach var="item" items="${payments}">
                                    <c:choose>
                                        <c:when
                                            test="${item.trangThai == 'Cho xac nhan' || item.trangThai == 'Chờ xác nhận' || item.trangThai == 'PENDING'}">
                                            <c:set var="pendingCount" value="${pendingCount + 1}" />
                                        </c:when>
                                        <c:when
                                            test="${item.trangThai == 'Da thanh toan' || item.trangThai == 'Đã thanh toán' || item.trangThai == 'PAID'}">
                                            <c:set var="paidCount" value="${paidCount + 1}" />
                                            <c:set var="totalRevenue" value="${totalRevenue + item.tongTien}" />
                                        </c:when>
                                        <c:when
                                            test="${item.trangThai == 'Tu choi' || item.trangThai == 'Từ chối' || item.trangThai == 'REJECTED'}">
                                            <c:set var="rejectedCount" value="${rejectedCount + 1}" />
                                        </c:when>
                                    </c:choose>
                                </c:forEach>

                                <!-- VIP PRO 2026 Hero Banner -->
                                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4 p-4 p-lg-5 text-white overflow-hidden rounded-4 shadow-lg"
                                    style="background: linear-gradient(135deg, #091222 0%, #064e3b 50%, #047857 100%); border: 1px solid rgba(16, 185, 129, 0.35);">
                                    <div class="ambient-glow-orb-emerald"
                                        style="top: -120px; right: -60px; pointer-events: none;"></div>
                                    <div class="ambient-glow-orb-gold"
                                        style="bottom: -100px; left: 10%; pointer-events: none;"></div>
                                    <i class="bi bi-credit-card-2-front hero-ambient-icon position-absolute end-0 bottom-0 opacity-10"
                                        style="font-size: 14rem; transform: translate(15%, 25%); pointer-events: none;"></i>

                                    <div class="position-relative" style="z-index: 2;">
                                        <div class="d-flex align-items-center gap-2 mb-2 flex-wrap">
                                            <span class="vip-hologram-tag"><i
                                                    class="bi bi-shield-check me-1"></i>PAYMENT ENGINE V4</span>
                                            <span
                                                class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1 d-inline-flex align-items-center gap-1.5"
                                                style="background: rgba(16, 185, 129, 0.2); color: #34d399; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.35);">
                                                <span class="live-beacon-pulse"></span>
                                                BANKING &amp; COD
                                            </span>
                                        </div>
                                        <h2 class="admin-hero-title mb-1 fw-bold"
                                            style="color: #ffffff !important; font-size: 1.85rem; letter-spacing: -0.02em;">
                                            Quản Lý <span class="vip-shimmer-text-gold">Thanh Toán &amp; Chuyển
                                                Khoản</span>
                                        </h2>
                                        <p class="admin-hero-sub text-white-50 mb-0 max-w-700">
                                            Kiểm duyệt và đối soát ủy nhiệm chi ngân hàng, mã giao dịch trực tuyến và tự
                                            động phát hành hóa đơn tức thì.
                                        </p>
                                    </div>

                                    <div class="d-flex align-items-center gap-2 flex-wrap position-relative"
                                        style="z-index: 2;">
                                        <c:if test="${pendingCount > 0}">
                                            <span
                                                class="badge rounded-pill fw-bold shadow-sm font-mono px-3.5 py-2.5 d-inline-flex align-items-center gap-1.5"
                                                style="background: linear-gradient(135deg, #fef3c7, #fde68a); color: #92400e; border: 1px solid #f59e0b;">
                                                <span class="pulse-dot-amber"></span> Cần duyệt: ${pendingCount} giao
                                                dịch
                                            </span>
                                        </c:if>
                                        <a href="${pageContext.request.contextPath}/admin/orders"
                                            class="btn rounded-pill px-4 py-2.5 shadow-lg fw-bold text-dark d-inline-flex align-items-center gap-2 text-decoration-none"
                                            style="background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%); border: none;">
                                            <i class="bi bi-bag-check-fill fs-5"></i> Xem Đơn Hàng
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/dashboard"
                                            class="btn rounded-pill px-3.5 py-2.5 shadow-sm fw-bold text-white d-inline-flex align-items-center gap-2 text-decoration-none"
                                            style="background: rgba(255, 255, 255, 0.12); border: 1px solid rgba(255, 255, 255, 0.25); backdrop-filter: blur(8px);">
                                            <i class="bi bi-speedometer2"></i> Dashboard
                                        </a>
                                    </div>
                                </div>

                                <!-- KPI Metric Stats Row -->
                                <div class="row g-3 mb-4">
                                    <div class="col-6 col-xl-3">
                                        <div class="mini-stat-card mini-stat-cyan card p-4 h-100 border-0">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div>
                                                    <span class="fw-bold small text-uppercase"
                                                        style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Tổng
                                                        Giao Dịch</span>
                                                    <h3 class="fw-black mb-0 mt-1 font-mono" style="font-size: 2rem;">
                                                        ${totalPayments}</h3>
                                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Mọi
                                                        phương thức</span>
                                                </div>
                                                <div class="kpi-icon-bubble">
                                                    <i class="bi bi-receipt fs-4"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-6 col-xl-3">
                                        <div class="mini-stat-card mini-stat-gold card p-4 h-100 border-0">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div>
                                                    <span class="fw-bold small text-uppercase"
                                                        style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Chờ
                                                        Duyệt Đối Soát</span>
                                                    <h3 class="fw-black mb-0 mt-1 font-mono" style="font-size: 2rem;">
                                                        ${pendingCount}</h3>
                                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Cần
                                                        xác nhận ngay</span>
                                                </div>
                                                <div class="kpi-icon-bubble">
                                                    <i class="bi bi-hourglass-split fs-4"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-6 col-xl-3">
                                        <div class="mini-stat-card mini-stat-emerald card p-4 h-100 border-0">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div>
                                                    <span class="fw-bold small text-uppercase"
                                                        style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Đã
                                                        Thanh Toán</span>
                                                    <h3 class="fw-black mb-0 mt-1 font-mono" style="font-size: 2rem;">
                                                        ${paidCount}</h3>
                                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Xác
                                                        nhận thành công</span>
                                                </div>
                                                <div class="kpi-icon-bubble">
                                                    <i class="bi bi-check-circle-fill fs-4"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-6 col-xl-3">
                                        <div class="mini-stat-card mini-stat-indigo card p-4 h-100 border-0">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div>
                                                    <span class="fw-bold small text-uppercase"
                                                        style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Doanh
                                                        Thu Đã Thu</span>
                                                    <h4 class="fw-black mb-0 mt-1 font-mono"
                                                        style="font-size: 1.35rem;">
                                                        <fmt:formatNumber value="${totalRevenue}" type="currency"
                                                            currencySymbol=" đồng" maxFractionDigits="0" />
                                                    </h4>
                                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Tổng
                                                        thu nhập thực thu</span>
                                                </div>
                                                <div class="kpi-icon-bubble">
                                                    <i class="bi bi-cash-stack fs-4"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Alert Messages -->
                                <c:if test="${param.message == 'approved'}">
                                    <div
                                        class="alert alert-success alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center">
                                        <i class="bi bi-check-circle-fill fs-5 me-2.5 text-success"></i>
                                        <div>
                                            <div class="fw-bold">Xác nhận thanh toán thành công!</div>
                                            <div class="small">Đơn hàng đã được cập nhật sang trạng thái Đã thanh toán,
                                                tự động phát hành hóa đơn điện tử và gửi thông báo tới khách hàng.</div>
                                        </div>
                                        <button type="button" class="btn-close ms-auto"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                </c:if>
                                <c:if test="${param.message == 'rejected'}">
                                    <div
                                        class="alert alert-warning alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center">
                                        <i class="bi bi-x-circle-fill fs-5 me-2.5 text-warning"></i>
                                        <div>
                                            <div class="fw-bold">Đã từ chối giao dịch thanh toán.</div>
                                            <div class="small">Đơn hàng đã được đưa về trạng thái Chưa thanh toán và gửi
                                                thông báo cho khách hàng kiểm tra lại.</div>
                                        </div>
                                        <button type="button" class="btn-close ms-auto"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                </c:if>
                                <c:if test="${param.message == 'already_approved'}">
                                    <div
                                        class="alert alert-info alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center">
                                        <i class="bi bi-info-circle-fill fs-5 me-2.5 text-info"></i>
                                        <div>Giao dịch này đã được xác nhận thanh toán trước đó rồi.</div>
                                        <button type="button" class="btn-close ms-auto"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                </c:if>
                                <c:if test="${param.message == 'order_cancelled'}">
                                    <div
                                        class="alert alert-danger alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center">
                                        <i class="bi bi-slash-circle-fill fs-5 me-2.5 text-danger"></i>
                                        <div>Đơn hàng liên quan đã bị hủy, không thể duyệt thanh toán!</div>
                                        <button type="button" class="btn-close ms-auto"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                </c:if>
                                <c:if test="${param.message == 'invalid_transition'}">
                                    <div
                                        class="alert alert-danger alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center">
                                        <i class="bi bi-shield-x fs-5 me-2.5 text-danger"></i>
                                        <div>Thao tác không hợp lệ với trạng thái giao dịch hiện tại.</div>
                                        <button type="button" class="btn-close ms-auto"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                </c:if>
                                <c:if test="${param.message == 'error'}">
                                    <div
                                        class="alert alert-danger alert-dismissible fade show rounded-4 border-0 shadow-sm mb-4 d-flex align-items-center">
                                        <i class="bi bi-exclamation-triangle-fill fs-5 me-2.5 text-danger"></i>
                                        <div>Có lỗi xảy ra khi xử lý giao dịch. Vui lòng thử lại.</div>
                                        <button type="button" class="btn-close ms-auto"
                                            data-bs-dismiss="alert"></button>
                                    </div>
                                </c:if>

                                <!-- Filter bar -->
                                <div class="card admin-glass-card border-0 rounded-4 mb-4 shadow-sm">
                                    <div class="card-body p-4">
                                        <div class="row g-3">
                                            <div class="col-md-6">
                                                <div class="input-group">
                                                    <span
                                                        class="input-group-text bg-white border-end-0 rounded-start-pill ps-3"><i
                                                            class="bi bi-search text-muted"></i></span>
                                                    <input type="text" id="searchPayment"
                                                        class="form-control border-start-0 ps-0 rounded-end-pill"
                                                        placeholder="Tìm theo mã ĐH, mã TT, tên KH, email, mã GD...">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <select id="filterMethod" class="form-select rounded-pill">
                                                    <option value="">-- Phương thức TT --</option>
                                                    <option value="BANKING">Chuyển khoản</option>
                                                    <option value="COD">COD</option>
                                                </select>
                                            </div>
                                            <div class="col-md-3">
                                                <select id="filterStatus" class="form-select rounded-pill">
                                                    <option value="">-- Tất cả trạng thái --</option>
                                                    <option value="Cho xac nhan">Chờ xác nhận</option>
                                                    <option value="Da thanh toan">Đã thanh toán</option>
                                                    <option value="Tu choi">Từ chối</option>
                                                    <option value="COD">COD</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Payment Table -->
                                <div class="card admin-glass-card border-0 rounded-4 shadow-sm overflow-hidden mb-4">
                                    <div class="card-body p-0">
                                        <div class="table-responsive">
                                            <table class="table admin-table-luxury table-hover align-middle mb-0 w-100"
                                                id="paymentTable" style="min-width: 1040px;">
                                                <thead>
                                                    <tr>
                                                        <th class="py-3.5 ps-4 text-start font-mono text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:75px; white-space: nowrap !important;">
                                                            Mã TT</th>
                                                        <th class="py-3.5 text-start font-mono text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:90px; white-space: nowrap !important;">
                                                            Mã ĐH</th>
                                                        <th class="py-3.5 text-start text-uppercase"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; min-width:160px;">
                                                            Khách hàng</th>
                                                        <th class="py-3.5 text-center text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:130px; white-space: nowrap !important;">
                                                            Phương thức</th>
                                                        <th class="py-3.5 text-center font-mono text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:125px; white-space: nowrap !important;">
                                                            Mã GD</th>
                                                        <th class="py-3.5 text-end pe-3 font-mono text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:145px; white-space: nowrap !important;">
                                                            Số tiền</th>
                                                        <th class="py-3.5 text-center text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:130px; white-space: nowrap !important;">
                                                            Trạng thái TT</th>
                                                        <th class="py-3.5 text-center text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:125px; white-space: nowrap !important;">
                                                            Trạng thái ĐH</th>
                                                        <th class="py-3.5 text-center font-mono text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:135px; white-space: nowrap !important;">
                                                            Thời gian</th>
                                                        <th class="py-3.5 pe-4 text-end text-uppercase text-nowrap"
                                                            style="font-size:0.76rem; letter-spacing:0.8px; width:170px; white-space: nowrap !important;">
                                                            Hành động</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach var="p" items="${payments}">
                                                        <tr data-status="${p.trangThai}"
                                                            data-method="${p.phuongThucThanhToan}">
                                                            <td class="ps-4 fw-bold text-primary text-start font-mono">
                                                                #${p.maThanhToan}</td>
                                                            <td class="text-start font-mono">
                                                                <a href="${pageContext.request.contextPath}/admin/orders?id=${p.maDonHang}"
                                                                    class="text-decoration-none fw-bold"
                                                                    style="color: #059669;">
                                                                    #${p.maDonHang}
                                                                </a>
                                                            </td>
                                                            <td class="text-start">
                                                                <div class="d-flex align-items-center gap-2.5">
                                                                    <c:set var="payCustAvatar"
                                                                        value="${pageContext.request.contextPath}/assets/img/profile/${p.maNguoiDung > 0 ? p.maNguoiDung : 2}_datnguyen.jpg" />
                                                                    <c:set var="payFallback"
                                                                        value="https://ui-avatars.com/api/?name=${fn:escapeXml(p.tenKhachHang)}&background=059669&color=fff&bold=true" />
                                                                    <img src="${payCustAvatar}" width="34" height="34"
                                                                        class="rounded-circle shadow-xs flex-shrink-0"
                                                                        style="width: 34px !important; height: 34px !important; object-fit: cover !important;"
                                                                        alt="${fn:escapeXml(p.tenKhachHang)}"
                                                                        onerror="this.onerror=null;this.src='${payFallback}';">
                                                                    <div style="min-width: 0;">
                                                                        <div class="fw-bold text-dark text-truncate"
                                                                            style="font-size:0.88rem;"
                                                                            title="${fn:escapeXml(p.tenKhachHang)}">
                                                                            ${p.tenKhachHang}</div>
                                                                        <div class="text-muted text-truncate"
                                                                            style="font-size:0.75rem;"
                                                                            title="${fn:escapeXml(p.email)}">${p.email}
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                            <td class="text-center">
                                                                <c:choose>
                                                                    <c:when
                                                                        test="${p.phuongThucThanhToan == 'BANKING' || fn:containsIgnoreCase(p.phuongThucThanhToan, 'Chuyển khoản') || fn:containsIgnoreCase(p.phuongThucThanhToan, 'Bank')}">
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-1.5 fw-bold d-inline-flex align-items-center gap-1.5"
                                                                            style="background: rgba(14, 165, 233, 0.12); color: #0284c7; border: 1.5px solid rgba(14, 165, 233, 0.3); font-size: 0.78rem;">
                                                                            <i class="bi bi-bank2"></i>Chuyển khoản
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-1.5 fw-bold d-inline-flex align-items-center gap-1.5"
                                                                            style="background: rgba(100, 116, 139, 0.12); color: #475569; border: 1.5px solid rgba(100, 116, 139, 0.3); font-size: 0.78rem;">
                                                                            <i class="bi bi-cash-stack"></i>COD
                                                                        </span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="text-center font-mono">
                                                                <code
                                                                    class="px-2.5 py-1 rounded-pill border font-mono fw-bold"
                                                                    style="background: #f0fdf4; color: #047857; border-color: #a7f3d0 !important; font-size: 0.8rem;">${p.maGiaoDich}</code>
                                                            </td>
                                                            <td class="text-end pe-3 font-mono text-nowrap"
                                                                style="white-space: nowrap !important;">
                                                                <span class="fw-bold font-mono text-nowrap"
                                                                    style="color: #e11d48; font-size: 0.95rem;">
                                                                    <fmt:formatNumber value="${p.tongTien}"
                                                                        type="number" maxFractionDigits="0" />&nbsp;đồng
                                                                </span>
                                                            </td>
                                                            <td class="text-center text-nowrap"
                                                                style="white-space: nowrap !important;">
                                                                <c:choose>
                                                                    <c:when
                                                                        test="${p.trangThai == 'Cho xac nhan' || p.trangThai == 'Chờ xác nhận' || p.trangThai == 'PENDING'}">
                                                                        <span class="status-badge badge-cho-xac-nhan">
                                                                            <span class="pulse-dot-amber"></span>Chờ xác
                                                                            nhận
                                                                        </span>
                                                                    </c:when>
                                                                    <c:when
                                                                        test="${p.trangThai == 'Da thanh toan' || p.trangThai == 'Đã thanh toán' || p.trangThai == 'PAID'}">
                                                                        <span
                                                                            class="status-badge badge-da-thanh-toan"><i
                                                                                class="bi bi-check-circle-fill me-1"></i>Đã
                                                                            thanh toán</span>
                                                                    </c:when>
                                                                    <c:when
                                                                        test="${p.trangThai == 'Tu choi' || p.trangThai == 'Từ chối' || p.trangThai == 'REJECTED'}">
                                                                        <span class="status-badge badge-tu-choi"><i
                                                                                class="bi bi-x-circle-fill me-1"></i>Từ
                                                                            chối</span>
                                                                    </c:when>
                                                                    <c:when
                                                                        test="${p.phuongThucThanhToan == 'COD' || p.trangThai == 'COD'}">
                                                                        <span class="status-badge badge-cod"><i
                                                                                class="bi bi-cash-coin me-1"></i>COD</span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="status-badge badge-cod"><i
                                                                                class="bi bi-wallet2 me-1"></i>${p.trangThai}</span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="text-center text-nowrap"
                                                                style="white-space: nowrap !important;">
                                                                <span
                                                                    class="badge bg-light text-secondary border px-2 py-1"
                                                                    style="font-size: 0.78rem;">${p.trangThaiDonHang}</span>
                                                            </td>
                                                            <td class="text-center text-muted font-mono text-nowrap"
                                                                style="font-size:0.78rem; white-space: nowrap !important;">
                                                                <c:if test="${not empty p.thoiGianThanhToan}">
                                                                    ${p.thoiGianThanhToan.toString().substring(0,16)}
                                                                </c:if>
                                                            </td>
                                                            <td class="pe-4 text-end text-nowrap"
                                                                style="white-space: nowrap !important;">
                                                                <c:choose>
                                                                    <c:when
                                                                        test="${p.trangThai == 'Cho xac nhan' || p.trangThai == 'Chờ xác nhận' || p.trangThai == 'PENDING'}">
                                                                        <div
                                                                            class="d-flex gap-2 justify-content-end align-items-center">
                                                                            <!-- Nút Xác nhận đã thanh toán -->
                                                                            <form method="post"
                                                                                action="${pageContext.request.contextPath}/admin/payments"
                                                                                class="form-approve-payment m-0 d-inline">
                                                                                <input type="hidden" name="csrfToken"
                                                                                    value="${sessionScope.csrfToken}">
                                                                                <input type="hidden" name="action"
                                                                                    value="approve">
                                                                                <input type="hidden" name="maThanhToan"
                                                                                    value="${p.maThanhToan}">
                                                                                <button type="button"
                                                                                    class="btn btn-action-approve btn-sm rounded-pill px-3 py-1.5 fw-bold btn-confirm-approve text-nowrap d-inline-flex align-items-center"
                                                                                    data-code="${p.maThanhToan}"
                                                                                    data-order="${p.maDonHang}"
                                                                                    data-customer="${p.tenKhachHang}"
                                                                                    data-amount="<fmt:formatNumber value='${p.tongTien}' type='currency' currencySymbol=' đồng' maxFractionDigits='0'/>"
                                                                                    title="Xác nhận khách hàng đã thanh toán thành công">
                                                                                    <i
                                                                                        class="bi bi-check-circle-fill me-1.5"></i>Xác
                                                                                    nhận
                                                                                </button>
                                                                            </form>
                                                                            <!-- Nút Từ chối -->
                                                                            <form method="post"
                                                                                action="${pageContext.request.contextPath}/admin/payments"
                                                                                class="form-reject-payment m-0 d-inline">
                                                                                <input type="hidden" name="csrfToken"
                                                                                    value="${sessionScope.csrfToken}">
                                                                                <input type="hidden" name="action"
                                                                                    value="reject">
                                                                                <input type="hidden" name="maThanhToan"
                                                                                    value="${p.maThanhToan}">
                                                                                <button type="button"
                                                                                    class="btn btn-action-reject btn-sm rounded-pill px-2.5 py-1.5 fw-bold btn-confirm-reject text-nowrap d-inline-flex align-items-center"
                                                                                    data-code="${p.maThanhToan}"
                                                                                    data-order="${p.maDonHang}"
                                                                                    data-customer="${p.tenKhachHang}"
                                                                                    title="Từ chối ủy nhiệm chi / chưa nhận được tiền">
                                                                                    <i
                                                                                        class="bi bi-x-circle-fill me-1"></i>Từ
                                                                                    chối
                                                                                </button>
                                                                            </form>
                                                                        </div>
                                                                    </c:when>
                                                                    <c:when
                                                                        test="${p.trangThai == 'Da thanh toan' || p.trangThai == 'Đã thanh toán' || p.trangThai == 'PAID'}">
                                                                        <div
                                                                            class="d-flex gap-2 justify-content-end align-items-center">
                                                                            <span
                                                                                class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 rounded-pill px-2.5 py-1.5 fw-semibold"
                                                                                style="font-size:0.75rem;">
                                                                                <i
                                                                                    class="bi bi-patch-check-fill text-success me-1"></i>Đã
                                                                                tất toán
                                                                            </span>
                                                                            <a href="${pageContext.request.contextPath}/order/invoice?id=${p.maDonHang}"
                                                                                class="btn btn-sm btn-outline-success rounded-pill px-2.5 py-1 fw-bold text-nowrap"
                                                                                style="font-size:0.75rem;"
                                                                                title="Xem & In Hóa Đơn Điện Tử">
                                                                                <i class="bi bi-receipt me-1"></i>Hóa
                                                                                đơn
                                                                            </a>
                                                                        </div>
                                                                    </c:when>
                                                                    <c:when
                                                                        test="${p.trangThai == 'Tu choi' || p.trangThai == 'Từ chối' || p.trangThai == 'REJECTED'}">
                                                                        <span
                                                                            class="badge bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25 rounded-pill px-2.5 py-1.5 fw-semibold"
                                                                            style="font-size:0.75rem;">
                                                                            <i
                                                                                class="bi bi-x-circle-fill text-danger me-1"></i>Đã
                                                                            từ chối
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <div
                                                                            class="d-flex gap-1.5 justify-content-end align-items-center">
                                                                            <span
                                                                                class="badge bg-secondary bg-opacity-10 text-secondary border border-secondary border-opacity-25 rounded-pill px-2.5 py-1.5 fw-semibold"
                                                                                style="font-size:0.75rem;">
                                                                                <i class="bi bi-cash-coin me-1"></i>Thu
                                                                                COD
                                                                            </span>
                                                                            <a href="${pageContext.request.contextPath}/admin/orders?id=${p.maDonHang}"
                                                                                class="btn btn-sm btn-outline-secondary rounded-pill px-2 py-1 fw-bold text-nowrap"
                                                                                style="font-size:0.75rem;"
                                                                                title="Xem chi tiết đơn hàng">
                                                                                <i class="bi bi-eye"></i>
                                                                            </a>
                                                                        </div>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                    <c:if test="${empty payments}">
                                                        <tr>
                                                            <td colspan="10" class="py-5 text-muted text-center">
                                                                <div class="py-4">
                                                                    <i
                                                                        class="bi bi-inbox fs-1 d-block mb-3 text-secondary opacity-50"></i>
                                                                    <span class="fw-semibold">Chưa có giao dịch thanh
                                                                        toán nào trong hệ thống.</span>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </c:if>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                            </main>
                            <jsp:include page="/views/layout/footer_v1.jsp" />
                        </div>
                    </div>

                    <!-- Bootstrap 5.3.3 JS Bundle -->
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    <!-- SweetAlert2 JS -->
                    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
                    <script>
                        // Hàm chuẩn hóa chuỗi tiếng Việt để tìm kiếm không dấu / có dấu siêu mượt
                        function removeVietnameseTones(str) {
                            if (!str) return '';
                            return str.toString().toLowerCase()
                                .normalize('NFD')
                                .replace(/[\u0300-\u036f]/g, '')
                                .replace(/đ/g, 'd')
                                .replace(/Đ/g, 'd')
                                .trim();
                        }

                        // Bộ lọc trực tiếp (Live search & filter)
                        function applyFilter() {
                            const kw = removeVietnameseTones(document.getElementById('searchPayment').value);
                            const method = (document.getElementById('filterMethod').value || '').toUpperCase();
                            const statusVal = removeVietnameseTones(document.getElementById('filterStatus').value);

                            document.querySelectorAll('#paymentTable tbody tr[data-status]').forEach(row => {
                                const rowStatus = removeVietnameseTones(row.getAttribute('data-status') || '');
                                const rowMethod = (row.getAttribute('data-method') || '').toUpperCase();
                                const rowText = removeVietnameseTones(row.textContent);

                                // Tìm kiếm theo từ khóa
                                const matchKw = !kw || rowText.includes(kw);

                                // Lọc theo phương thức
                                const matchMethod = !method || rowMethod.includes(method) || (method === 'BANKING' && (rowMethod.includes('CHUYEN KHOAN') || rowMethod.includes('BANK')));

                                // Lọc theo trạng thái
                                let matchStatus = true;
                                if (statusVal) {
                                    matchStatus = rowStatus.includes(statusVal) || rowText.includes(statusVal);
                                }

                                row.style.display = (matchKw && matchMethod && matchStatus) ? '' : 'none';
                            });
                        }

                        document.getElementById('searchPayment').addEventListener('input', applyFilter);
                        document.getElementById('filterMethod').addEventListener('change', applyFilter);
                        document.getElementById('filterStatus').addEventListener('change', applyFilter);

                        // SweetAlert2 xác nhận Xác nhận thanh toán với giao diện VIP
                        document.querySelectorAll('.btn-confirm-approve').forEach(btn => {
                            btn.addEventListener('click', function (e) {
                                e.preventDefault();
                                const form = this.closest('form');
                                const orderId = this.getAttribute('data-order') || '';
                                const customer = this.getAttribute('data-customer') || 'Khách hàng';
                                const amount = this.getAttribute('data-amount') || '';

                                Swal.fire({
                                    title: 'Xác nhận đã thanh toán?',
                                    html: `
                    <div class="text-start px-2 py-1" style="font-size: 0.92rem; line-height: 1.6;">
                        <p class="mb-2">Bạn có chắc chắn muốn xác nhận đã nhận thanh toán cho đơn hàng <b>#` + orderId + `</b>?</p>
                        <div class="p-2.5 mb-3 rounded-3" style="background:#f1f5f9; border: 1px solid #e2e8f0;">
                            <div>👤 Khách hàng: <b>` + customer + `</b></div>
                            ` + (amount ? `<div class="mt-1 text-danger fw-bold">💰 Số tiền: ` + amount + `</div>` : ``) + `
                        </div>
                        <div class="alert alert-success bg-success bg-opacity-10 border-success border-opacity-25 text-success py-2 px-3 mb-0 small rounded-3">
                            <i class="bi bi-shield-check me-1"></i>Hệ thống sẽ cập nhật trạng thái đơn hàng sang <b>Đã thanh toán</b>, đồng thời tự động phát hành <b>Hóa đơn điện tử</b> và gửi thông báo tới khách hàng.
                        </div>
                    </div>
                `,
                                    icon: 'question',
                                    showCancelButton: true,
                                    confirmButtonColor: '#059669',
                                    cancelButtonColor: '#64748b',
                                    confirmButtonText: '<i class="bi bi-check-circle-fill me-1"></i>Xác nhận đã thanh toán',
                                    cancelButtonText: 'Hủy bỏ',
                                    customClass: {
                                        popup: 'rounded-4'
                                    }
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        form.submit();
                                    }
                                });
                            });
                        });

                        // SweetAlert2 xác nhận Từ chối thanh toán
                        document.querySelectorAll('.btn-confirm-reject').forEach(btn => {
                            btn.addEventListener('click', function (e) {
                                e.preventDefault();
                                const form = this.closest('form');
                                const orderId = this.getAttribute('data-order') || '';
                                const customer = this.getAttribute('data-customer') || 'Khách hàng';

                                Swal.fire({
                                    title: 'Từ chối giao dịch này?',
                                    html: `
                    <div class="text-start px-2 py-1" style="font-size: 0.92rem; line-height: 1.6;">
                        <p class="mb-2">Xác nhận từ chối ủy nhiệm chi chuyển khoản của đơn hàng <b>#` + orderId + `</b> (` + customer + `)?</p>
                        <div class="alert alert-warning bg-warning bg-opacity-10 border-warning border-opacity-25 text-dark py-2 px-3 mb-0 small rounded-3">
                            <i class="bi bi-exclamation-triangle-fill text-warning me-1"></i>Đơn hàng sẽ chuyển sang trạng thái <b>Chưa thanh toán</b> và khách hàng sẽ nhận được thông báo kiểm tra lại.
                        </div>
                    </div>
                `,
                                    icon: 'warning',
                                    showCancelButton: true,
                                    confirmButtonColor: '#ef4444',
                                    cancelButtonColor: '#64748b',
                                    confirmButtonText: '<i class="bi bi-x-circle-fill me-1"></i>Xác nhận từ chối',
                                    cancelButtonText: 'Hủy bỏ',
                                    customClass: {
                                        popup: 'rounded-4'
                                    }
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        form.submit();
                                    }
                                });
                            });
                        });
                    </script>
                    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
                </body>

                </html>