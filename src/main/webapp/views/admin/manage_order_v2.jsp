<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Đơn Hàng - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3.3 & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <!-- Custom Admin CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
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
        <!-- Sidebar -->
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

        <!-- Main Content Wrapper -->
        <div class="admin-main-wrap">
            <!-- Header -->
            <jsp:include page="/views/layout/admin_header_v2.jsp" />
            
            <!-- Main View Container -->
            <main class="admin-main-content">
                <!-- Apex 4.0 Hero Banner VIP PRO 2026 -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative d-flex justify-content-between align-items-center flex-wrap gap-3">
                    <div class="ambient-glow-orb-emerald" style="top: -120px; right: -60px;"></div>
                    <div class="ambient-glow-orb-gold" style="bottom: -100px; left: 10%;"></div>
                    <div class="position-relative" style="z-index: 2;">
                        <div class="d-flex align-items-center gap-2 mb-1">
                            <span class="vip-hologram-tag">
                                <span class="live-beacon-pulse"></span>
                                <span>ORDER LOGISTICS APEX 2026</span>
                            </span>
                            <span class="badge-pulse badge-pulse-success">
                                <span class="pulse-dot"></span>
                                <span>Hỗ Trợ 1-Click Chốt Đơn Tức Thì</span>
                            </span>
                        </div>
                        <h2 class="admin-hero-title mb-1 text-white fw-bold">
                            Quản Lý Đơn Hàng <span class="vip-shimmer-text-gold">(Orders &amp; Logistics)</span>
                        </h2>
                        <p class="admin-hero-sub text-white-50">
                            Theo dõi quy trình xử lý đơn hàng, hỗ trợ 1-click hoàn tất và đồng bộ doanh thu CSDL thời gian thực.
                        </p>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn-apex-outline" onclick="exportOrderTable()">
                            <i class="bi bi-file-earmark-excel"></i> Xuất File Excel
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn-apex-primary">
                            <i class="bi bi-speedometer2"></i> Dashboard
                        </a>
                    </div>
                </div>

                <!-- KPI Metric Stats Row -->
                <c:set var="totalOrders" value="${orders != null ? orders.size() : 0}" />
                <c:set var="pendingOrders" value="0" />
                <c:set var="processingOrders" value="0" />
                <c:set var="completedOrders" value="0" />
                <c:forEach var="ord" items="${orders}">
                    <c:if test="${ord.trangThaiDonHang == 'Chờ xác nhận'}"><c:set var="pendingOrders" value="${pendingOrders + 1}" /></c:if>
                    <c:if test="${ord.trangThaiDonHang == 'Đang xử lý'}"><c:set var="processingOrders" value="${processingOrders + 1}" /></c:if>
                    <c:if test="${ord.trangThaiDonHang == 'Hoàn thành'}"><c:set var="completedOrders" value="${completedOrders + 1}" /></c:if>
                </c:forEach>

                <div class="row g-3 mb-4 w-100">
                    <div class="col-xl-3 col-sm-6">
                        <div class="mini-stat-card mini-stat-emerald card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="fw-bold small text-uppercase" style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Tổng Số Đơn</span>
                                    <h3 class="fw-black mb-0 mt-1 font-mono" style="font-size: 2rem;">${totalOrders}</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Tất cả đơn hàng</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-bag-fill fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-sm-6">
                        <div class="mini-stat-card mini-stat-gold card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="fw-bold small text-uppercase" style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Chờ Xác Nhận</span>
                                    <h3 class="fw-black mb-0 mt-1 font-mono" style="font-size: 2rem;">${pendingOrders}</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Cần xử lý ngay</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-hourglass-split fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-sm-6">
                        <div class="mini-stat-card mini-stat-cyan card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="fw-bold small text-uppercase" style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Đang Xử Lý</span>
                                    <h3 class="fw-black mb-0 mt-1 font-mono" style="font-size: 2rem;">${processingOrders}</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Đang đóng gói & vận chuyển</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-gear-wide-connected fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-sm-6">
                        <div class="mini-stat-card mini-stat-indigo card p-4 h-100 border-0">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="fw-bold small text-uppercase" style="letter-spacing: 0.06em; font-size: 0.72rem; color: rgba(255,255,255,0.8);">Đã Hoàn Thành</span>
                                    <h3 class="fw-black mb-0 mt-1 font-mono" style="font-size: 2rem;">${completedOrders}</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Giao hàng thành công</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-check-circle-fill fs-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Search and Filter Card -->
                <div class="card-apex p-3.5 mb-4 w-100">
                    <div class="row g-3 align-items-center">
                        <div class="col-md-7">
                            <div class="input-group shadow-sm" style="border-radius: 9999px; overflow: hidden;">
                                <span class="input-group-text  border-end-0 ps-3.5 text-muted"><i class="bi bi-search"></i></span>
                                <input type="text" id="searchOrder" class="form-control border-start-0 ps-0 shadow-none" placeholder="Tìm kiếm nhanh theo mã đơn, khách hàng, số điện thoại...">
                            </div>
                        </div>
                        <div class="col-md-5">
                            <select id="filterStatus" class="form-select rounded-pill shadow-sm">
                                <option value="">-- Tất cả trạng thái đơn hàng --</option>
                                <option value="Chờ xác nhận">⏳ Chờ xác nhận</option>
                                <option value="Đang xử lý">⚙️ Đang xử lý</option>
                                <option value="Đang giao">🚚 Đang giao hàng</option>
                                <option value="Hoàn thành">✅ Hoàn thành</option>
                                <option value="Đã hủy">❌ Đã hủy</option>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- Alert Messages -->
                <c:if test="${param.message == 'status_updated'}">
                    <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 border-0 mb-4 d-flex align-items-center" role="alert" style="background: #ecfdf5; color: #065f46; border-left: 5px solid #059669 !important;">
                        <i class="bi bi-check-circle-fill me-2 fs-5 text-success"></i>
                        <div>Cập nhật trạng thái đơn hàng thành công! Điểm thưởng và thông báo đã được đồng bộ.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${param.error == 'status_update_failed'}">
                    <div class="alert alert-danger alert-dismissible fade show shadow-sm rounded-4 border-0 mb-4 d-flex align-items-center" role="alert" style="background: #fef2f2; color: #991b1b; border-left: 5px solid #ef4444 !important;">
                        <i class="bi bi-exclamation-triangle-fill me-2 fs-5 text-danger"></i>
                        <div>Không thể cập nhật trạng thái đơn hàng! Vui lòng kiểm tra tính hợp lệ của quy trình.</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Orders Table Card (Full Width) -->
                <div class="card-apex mb-4 shadow-sm w-100 overflow-hidden">
                    <div class="table-responsive w-100">
                        <table class="table table-hover align-middle mb-0 table-apex w-100" id="orderTable" style="min-width: 1000px;">
                            <thead>
                                <tr>
                                    <th class="ps-4 text-start font-mono text-nowrap" style="width: 95px; white-space: nowrap !important;">Mã Đơn</th>
                                    <th class="text-start" style="min-width: 200px;">Khách Hàng</th>
                                    <th class="text-center font-mono text-nowrap" style="width: 150px; white-space: nowrap !important;">Ngày Đặt</th>
                                    <th class="text-end font-mono text-nowrap" style="width: 165px; min-width: 155px; white-space: nowrap !important;">Tổng Tiền</th>
                                    <th class="text-center text-nowrap" style="width: 145px; white-space: nowrap !important;">Trạng Thái</th>
                                    <th class="pe-4 text-end text-nowrap" style="width: 250px; min-width: 230px; white-space: nowrap !important;">Thao Tác &amp; Chuyển Trạng Thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="o" items="${orders}">
                                    <tr>
                                        <td class="fw-bold text-primary ps-4 text-start font-mono text-nowrap" style="white-space: nowrap !important;">#${o.maDonHang}</td>
                                        <td class="text-start">
                                            <c:set var="custObj" value="${userMap[o.maNguoiDung]}" />
                                            <c:set var="custName" value="${not empty custObj ? custObj.hoTen : (not empty userNames[o.maNguoiDung] ? userNames[o.maNguoiDung] : 'Khách vãng lai')}" />
                                            <c:set var="custAvatar" value="" />
                                            <c:choose>
                                                <c:when test="${not empty custObj and not empty custObj.hinhAnh}">
                                                    <c:set var="custAvatar" value="${fn:startsWith(custObj.hinhAnh, 'http') ? custObj.hinhAnh : pageContext.request.contextPath.concat('/').concat(custObj.hinhAnh)}" />
                                                </c:when>
                                                <c:when test="${not empty custObj and not empty custObj.avatarUrl and not fn:endsWith(custObj.avatarUrl, 'default-avatar.svg')}">
                                                    <c:set var="custAvatar" value="${fn:startsWith(custObj.avatarUrl, 'http') ? custObj.avatarUrl : pageContext.request.contextPath.concat('/').concat(custObj.avatarUrl)}" />
                                                </c:when>
                                            </c:choose>
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="position-relative flex-shrink-0" style="width: 36px; height: 36px;">
                                                    <c:choose>
                                                        <c:when test="${not empty custAvatar}">
                                                            <img src="${custAvatar}" alt="${fn:escapeXml(custName)}" class="rounded-circle border border-secondary shadow-xs" style="width: 36px; height: 36px; object-fit: cover;" onerror="this.style.display='none';this.nextElementSibling.style.display='flex';">
                                                            <div class="rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold justify-content-center align-items-center shadow-xs" style="width: 36px; height: 36px; font-size: 13px; display: none;">${fn:substring(custName, 0, 1)}</div>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div class="rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold d-flex justify-content-center align-items-center shadow-xs" style="width: 36px; height: 36px; font-size: 13px;">${fn:substring(custName, 0, 1)}</div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div class="min-w-0">
                                                    <span class="d-block text-truncate text-white fw-bold" style="max-width: 170px;" title="${fn:escapeXml(custName)}">${custName}</span>
                                                    <span class="text-white-50 small font-mono" style="font-size: 0.72rem;">User ID: #${o.maNguoiDung}</span>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="text-center text-muted small font-mono text-nowrap" style="white-space: nowrap !important;">
                                            <fmt:formatDate value="${o.ngayDat}" pattern="dd/MM/yyyy HH:mm"/>
                                        </td>
                                        <td class="text-end text-danger fw-bold font-mono text-nowrap" style="white-space: nowrap !important;">
                                            <fmt:formatNumber value="${o.tongTien}" type="currency" currencySymbol=" đồng" maxFractionDigits="0"/>
                                        </td>
                                        <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                            <c:choose>
                                                <c:when test="${o.trangThaiDonHang == 'Chờ xác nhận'}"><span class="badge bg-warning-subtle text-warning-emphasis px-3 py-2 rounded-pill fw-bold font-mono text-nowrap" style="white-space: nowrap !important;"><i class="bi bi-clock-history me-1"></i>Chờ xác nhận</span></c:when>
                                                <c:when test="${o.trangThaiDonHang == 'Đang xử lý'}"><span class="badge bg-info-subtle text-info-emphasis px-3 py-2 rounded-pill fw-bold font-mono text-nowrap" style="white-space: nowrap !important;"><i class="bi bi-gear-fill me-1"></i>Đang xử lý</span></c:when>
                                                <c:when test="${o.trangThaiDonHang == 'Đang giao hàng'}"><span class="badge bg-primary-subtle text-primary-emphasis px-3 py-2 rounded-pill fw-bold font-mono text-nowrap" style="white-space: nowrap !important;"><i class="bi bi-truck me-1"></i>Đang giao</span></c:when>
                                                <c:when test="${o.trangThaiDonHang == 'Hoàn thành'}"><span class="badge bg-success-subtle text-success-emphasis px-3 py-2 rounded-pill fw-bold font-mono text-nowrap" style="white-space: nowrap !important;"><i class="bi bi-check-circle-fill me-1"></i>Hoàn thành</span></c:when>
                                                <c:when test="${o.trangThaiDonHang == 'Đã hủy'}"><span class="badge bg-danger-subtle text-danger-emphasis px-3 py-2 rounded-pill fw-bold font-mono text-nowrap" style="white-space: nowrap !important;"><i class="bi bi-x-circle-fill me-1"></i>Đã hủy</span></c:when>
                                                <c:otherwise><span class="badge bg-secondary-subtle text-secondary-emphasis px-3 py-2 rounded-pill fw-bold font-mono text-nowrap" style="white-space: nowrap !important;">${o.trangThaiDonHang}</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="pe-4 text-end text-nowrap" style="white-space: nowrap !important;">
                                            <form action="${pageContext.request.contextPath}/admin/orders" method="POST" class="d-inline-flex justify-content-end align-items-center gap-1.5 m-0 flex-nowrap">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="updateStatus">
                                                <input type="hidden" name="id" value="${o.maDonHang}">
                                                
                                                <c:choose>
                                                    <c:when test="${o.trangThaiDonHang == 'Chờ xác nhận'}">
                                                        <select name="status" class="form-select form-select-sm rounded-pill shadow-none fw-semibold border-secondary-subtle" style="width: auto; min-width: 130px; font-size: 0.82rem;">
                                                            <option value="Chờ xác nhận" selected>⏳ Chờ xác nhận</option>
                                                            <option value="Đang xử lý">⚙️ Đang xử lý</option>
                                                            <option value="Đã hủy">❌ Đã hủy</option>
                                                        </select>
                                                        <button type="submit" class="btn btn-sm btn-outline-secondary rounded-pill px-2.5 py-1 shadow-sm fw-semibold" title="Lưu trạng thái chọn" style="font-size: 0.82rem;">
                                                            <i class="bi bi-check2"></i> Lưu
                                                        </button>
                                                    </c:when>
                                                    <c:when test="${o.trangThaiDonHang == 'Đang xử lý'}">
                                                        <select name="status" class="form-select form-select-sm rounded-pill shadow-none fw-semibold border-secondary-subtle" style="width: auto; min-width: 130px; font-size: 0.82rem;">
                                                            <option value="Đang xử lý" selected>⚙️ Đang xử lý</option>
                                                            <option value="Đang giao hàng">🚚 Đang giao hàng</option>
                                                            <option value="Hoàn thành">✅ Hoàn thành</option>
                                                            <option value="Đã hủy">❌ Đã hủy</option>
                                                        </select>
                                                        <button type="submit" class="btn btn-sm btn-success rounded-pill px-2.5 py-1 shadow-sm fw-semibold" title="Lưu trạng thái chọn" style="font-size: 0.82rem; background: #059669; border-color: #059669;">
                                                            <i class="bi bi-check2"></i> Lưu
                                                        </button>
                                                    </c:when>
                                                    <c:when test="${o.trangThaiDonHang == 'Đang giao hàng'}">
                                                        <select name="status" class="form-select form-select-sm rounded-pill shadow-none fw-semibold border-secondary-subtle" style="width: auto; min-width: 130px; font-size: 0.82rem;">
                                                            <option value="Đang giao hàng" selected>🚚 Đang giao hàng</option>
                                                            <option value="Hoàn thành">✅ Hoàn thành</option>
                                                            <option value="Đã hủy">❌ Đã hủy</option>
                                                        </select>
                                                        <button type="submit" class="btn btn-sm btn-success rounded-pill px-2.5 py-1 shadow-sm fw-semibold" title="Lưu trạng thái chọn" style="font-size: 0.82rem; background: #059669; border-color: #059669;">
                                                            <i class="bi bi-check2"></i> Lưu
                                                        </button>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge  text-muted border rounded-pill px-2.5 py-1.5 font-mono" style="font-size: 0.75rem;" title="Đơn hàng đã chốt trạng thái"><i class="bi bi-lock-fill"></i> Đã chốt</span>
                                                    </c:otherwise>
                                                </c:choose>
                                                
                                                <a href="${pageContext.request.contextPath}/admin/orders/invoice?id=${o.maDonHang}" class="action-icon-btn btn-outline-secondary" title="In Hóa Đơn"><i class="bi bi-printer"></i></a>
                                                <a href="${pageContext.request.contextPath}/admin/orders?action=viewDetail&id=${o.maDonHang}" class="action-icon-btn btn-outline-primary" title="Xem Chi Tiết"><i class="bi bi-eye"></i></a>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty orders}">
                                    <tr>
                                        <td colspan="6" class="text-center text-muted p-5">
                                            <i class="bi bi-inbox fs-1 d-block mb-2 text-secondary opacity-50"></i>
                                            Chưa có đơn hàng nào trong hệ thống.
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                    
                    <!-- Card Footer Information Bar -->
                    <div class="px-4 py-3 -subtle border-top d-flex justify-content-between align-items-center flex-wrap gap-2">
                        <span class="text-muted small fw-medium">
                            <i class="bi bi-shield-check text-success me-1"></i>Dữ liệu đơn hàng đồng bộ theo thời gian thực với hệ thống bán lẻ
                        </span>
                        <span class="badge  text-secondary border px-3 py-1.5 rounded-pill font-mono" id="orderCountBadge">
                            Tổng: ${orders.size()} đơn hàng
                        </span>
                    </div>
                </div>
            </main>
            
            <!-- Footer -->
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <!-- Modal Chi Tiết Đơn Hàng -->
    <c:if test="${not empty orderDetail}">
        <div class="modal fade" id="orderDetailModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-xl">
                <div class="modal-content shadow-lg text-start">
                    
                    <!-- Modal Header -->
                    <div class="modal-header bg-dark text-white px-4 py-3 align-items-center">
                        <div>
                            <h5 class="modal-title fw-bold mb-0">
                                <i class="bi bi-shield-check text-warning me-2"></i>Chi Tiết Đơn Hàng <span class="text-warning">#${orderDetail.maDonHang}</span>
                            </h5>
                            <span class="text-white-50 small">Quản lý và kiểm duyệt thông tin đơn hàng chi tiết</span>
                        </div>
                        <button type="button" class="btn-close btn-close-white shadow-none" data-bs-dismiss="modal" onclick="window.location.href='${pageContext.request.contextPath}/admin/orders'"></button>
                    </div>
                    
                    <!-- Modal Body -->
                    <div class="modal-body p-4 ">
                        
                        <!-- 1. Thanh trạng thái & Tóm tắt nhanh -->
                        <div class="card shadow-sm mb-4 ">
                            <div class="card-body p-3 px-4 d-flex flex-wrap justify-content-between align-items-center gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="bg-primary-subtle text-primary p-3 rounded-4 fs-4 d-flex align-items-center justify-content-center" style="width: 55px; height: 55px;">
                                        <i class="bi bi-receipt-cutoff"></i>
                                    </div>
                                    <div>
                                        <span class="text-muted small d-block">Trạng Thái Đơn Hàng Hiện Tại</span>
                                        <div class="mt-1">
                                            <c:choose>
                                                <c:when test="${orderDetail.trangThaiDonHang == 'Chờ xác nhận'}"><span class="badge bg-warning-subtle text-warning-emphasis px-3 py-2 rounded-pill fw-bold"><i class="bi bi-clock-history me-1"></i> Chờ xác nhận</span></c:when>
                                                <c:when test="${orderDetail.trangThaiDonHang == 'Đang xử lý'}"><span class="badge bg-info-subtle text-info-emphasis px-3 py-2 rounded-pill fw-bold"><i class="bi bi-gear-fill me-1"></i> Đang xử lý</span></c:when>
                                                <c:when test="${orderDetail.trangThaiDonHang == 'Đang giao hàng'}"><span class="badge bg-primary-subtle text-primary-emphasis px-3 py-2 rounded-pill fw-bold"><i class="bi bi-truck me-1"></i> Đang giao hàng</span></c:when>
                                                <c:when test="${orderDetail.trangThaiDonHang == 'Hoàn thành'}"><span class="badge bg-success-subtle text-success-emphasis px-3 py-2 rounded-pill fw-bold"><i class="bi bi-check-circle-fill me-1"></i> Hoàn thành</span></c:when>
                                                <c:when test="${orderDetail.trangThaiDonHang == 'Đã hủy'}"><span class="badge bg-danger-subtle text-danger-emphasis px-3 py-2 rounded-pill fw-bold"><i class="bi bi-x-circle-fill me-1"></i> Đã hủy</span></c:when>
                                                <c:otherwise><span class="badge bg-secondary-subtle text-secondary-emphasis px-3 py-2 rounded-pill fw-bold">${orderDetail.trangThaiDonHang}</span></c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                                <div class="text-end">
                                    <span class="text-muted small d-block">Tổng Giá Trị Thanh Toán</span>
                                    <span class="text-danger fw-bold fs-4">
                                        <fmt:formatNumber value="${orderDetail.tongTien}" type="currency" currencySymbol=" đồng" maxFractionDigits="0"/>
                                    </span>
                                </div>
                            </div>
                        </div>

                        <!-- 2. Hàng thông tin -->
                        <div class="row g-4">
                            <!-- Cột trái: Hồ Sơ Khách Hàng -->
                            <div class="col-lg-4">
                                <div class="card shadow-sm h-100">
                                    <div class="card-body p-4 d-flex flex-column justify-content-between">
                                        <div>
                                            <div class="d-flex align-items-center justify-content-between pb-3 mb-3 border-bottom">
                                                <h6 class="fw-bold mb-0 text-white">
                                                    <i class="bi bi-person-badge text-primary me-2"></i>Khách Hàng
                                                </h6>
                                                <span class="badge ${not empty customerInfo ? 'bg-success-subtle text-success-emphasis' : 'bg-warning-subtle text-warning-emphasis'} px-2 py-1 rounded-pill small">
                                                    ${not empty customerInfo ? 'Thành viên' : 'Vãng lai'}
                                                </span>
                                            </div>

                                            <div class="d-flex align-items-center mb-3 p-3  rounded-3">
                                                <div class="bg-primary text-white rounded-circle d-flex align-items-center justify-content-center fw-bold me-3 shadow-sm flex-shrink-0" style="width: 42px; height: 42px; font-size: 1rem;">
                                                    <c:choose>
                                                        <c:when test="${not empty customerInfo and not empty customerInfo.hoTen}">
                                                            ${customerInfo.hoTen.substring(0, 1).toUpperCase()}
                                                        </c:when>
                                                        <c:otherwise>KV</c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div class="overflow-hidden">
                                                    <h6 class="fw-bold text-white mb-0 text-truncate">
                                                        <c:choose>
                                                            <c:when test="${not empty customerInfo}">${customerInfo.hoTen}</c:when>
                                                            <c:otherwise>Khách vãng lai</c:otherwise>
                                                        </c:choose>
                                                    </h6>
                                                    <span class="text-muted small font-monospace">ID: #${orderDetail.maNguoiDung}</span>
                                                </div>
                                            </div>

                                            <div class="vstack gap-2 small">
                                                <div class="d-flex align-items-start text-dark">
                                                    <span class="text-muted me-2"><i class="bi bi-telephone text-success"></i></span>
                                                    <div>
                                                        <span class="text-muted d-block" style="font-size: 0.75rem;">Số điện thoại nhận</span>
                                                        <span class="fw-semibold font-monospace">
                                                            ${not empty orderDetail.soDienThoaiNhan ? orderDetail.soDienThoaiNhan : (not empty customerInfo ? customerInfo.soDienThoai : 'N/A')}
                                                        </span>
                                                    </div>
                                                </div>
                                                <div class="d-flex align-items-start text-dark">
                                                    <span class="text-muted me-2"><i class="bi bi-geo-alt text-danger"></i></span>
                                                    <div>
                                                        <span class="text-muted d-block" style="font-size: 0.75rem;">Địa chỉ giao hàng</span>
                                                        <span class="fw-medium text-secondary">
                                                            ${not empty orderDetail.diaChiGiaoHang ? orderDetail.diaChiGiaoHang : (not empty customerInfo ? customerInfo.diaChi : 'N/A')}
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Cột giữa: Thông Tin Đơn Hàng -->
                            <div class="col-lg-4">
                                <div class="card shadow-sm h-100">
                                    <div class="card-body p-4">
                                        <h6 class="fw-bold mb-3 text-white pb-2 border-bottom">
                                            <i class="bi bi-info-circle text-primary me-2"></i>Chi Tiết Giao Dịch
                                        </h6>
                                        <div class="mb-3">
                                            <span class="text-muted small d-block">Mã đơn hàng hệ thống</span>
                                            <span class="fw-bold text-primary font-monospace">#${orderDetail.maDonHang}</span>
                                        </div>
                                        <div class="mb-3">
                                            <span class="text-muted small d-block">Thời gian tạo đơn</span>
                                            <span class="text-white"><fmt:formatDate value="${orderDetail.ngayDat}" pattern="dd/MM/yyyy HH:mm:ss"/></span>
                                        </div>
                                        <div class="mb-2">
                                            <span class="text-muted small d-block">Hình thức thanh toán</span>
                                            <span class=" border mt-1 px-2 py-1 text-white">${not empty orderDetail.phuongThucThanhToan ? orderDetail.phuongThucThanhToan : 'Thanh toán khi nhận hàng (COD)'}</span>
                                        </div>
                                        <div class="mb-0">
                                            <span class="text-muted small d-block">Trạng thái thanh toán</span>
                                            <span class="badge ${orderDetail.trangThaiThanhToan == 'Đã thanh toán' ? 'bg-success-subtle text-success-emphasis' : 'bg-warning-subtle text-warning-emphasis'} border mt-1 px-2 py-1">${not empty orderDetail.trangThaiThanhToan ? orderDetail.trangThaiThanhToan : 'Chưa thanh toán'}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Cột phải: Cập Nhật Trạng Thái trong Modal -->
                            <div class="col-lg-4">
                                <div class="card shadow-sm h-100 ">
                                    <div class="card-body p-4 d-flex flex-column justify-content-between">
                                        <div>
                                            <h6 class="fw-bold mb-3 text-white pb-2 border-bottom">
                                                <i class="bi bi-sliders text-primary me-2"></i>Thao Tác Trạng Thái
                                            </h6>
                                            <p class="text-muted small mb-3">Thay đổi trạng thái quy trình đơn hàng nhanh chóng.</p>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/admin/orders" method="POST" class="d-flex gap-2 align-items-center">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="updateStatus">
                                            <input type="hidden" name="id" value="${orderDetail.maDonHang}">
                                            
                                            <div class="mb-0 flex-grow-1">
                                                <select name="status" class="form-select shadow-none">
                                                    <option value="Chờ xác nhận" ${orderDetail.trangThaiDonHang == 'Chờ xác nhận' ? 'selected' : ''}>Chờ xác nhận</option>
                                                    <option value="Đang xử lý" ${orderDetail.trangThaiDonHang == 'Đang xử lý' ? 'selected' : ''}>Đang xử lý</option>
                                                    <option value="Đang giao hàng" ${orderDetail.trangThaiDonHang == 'Đang giao hàng' ? 'selected' : ''}>Đang giao hàng</option>
                                                    <option value="Hoàn thành" ${orderDetail.trangThaiDonHang == 'Hoàn thành' ? 'selected' : ''}>Hoàn thành</option>
                                                    <option value="Đã hủy" ${orderDetail.trangThaiDonHang == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                                                </select>
                                            </div>
                                            
                                            <!-- Ẩn nút lưu trong Modal nếu đơn hàng đã Hoàn thành hoặc Đã hủy -->
                                            <c:if test="${orderDetail.trangThaiDonHang != 'Hoàn thành' && orderDetail.trangThaiDonHang != 'Đã hủy'}">
                                                <button type="submit" class="btn btn-success px-3 py-2 text-nowrap" title="Xác nhận lưu thay đổi">
                                                    <i class="bi bi-check-lg me-1"></i> Lưu
                                                </button>
                                            </c:if>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- 3. Danh sách sản phẩm mua trong đơn hàng -->
                        <div class="card shadow-sm mt-4">
                            <div class="card-body p-4">
                                <h6 class="fw-bold mb-3 text-white pb-2 border-bottom d-flex align-items-center justify-content-between">
                                    <span><i class="bi bi-box-seam text-primary me-2"></i>Danh Sách Sản Phẩm</span>
                                    <span class="badge bg-primary-subtle text-primary fs-7"><c:out value="${orderDetailsList.size()}"/> sản phẩm</span>
                                </h6>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle mb-0">
                                        <thead class="table-light text-uppercase fs-7 text-secondary">
                                            <tr>
                                                <th class="py-2.5 text-center ps-3" style="width: 60px;">STT</th>
                                                <th class="py-2.5 text-start">Sản Phẩm</th>
                                                <th class="py-2.5 text-end">Đơn Giá</th>
                                                <th class="py-2.5 text-center">Số Lượng</th>
                                                <th class="py-2.5 text-end pe-4">Thành Tiền</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="item" items="${orderDetailsList}" varStatus="status">
                                                <tr>
                                                    <td class="text-muted fw-semibold text-center ps-3">${status.index + 1}</td>
                                                    <td class="text-start">
                                                        <div class="d-flex align-items-center">
                                                            <c:choose>
                                                                <c:when test="${not empty item.anhSanPham}">
                                                                    <c:choose>
                                                                        <c:when test="${fn:startsWith(item.anhSanPham, 'http://') || fn:startsWith(item.anhSanPham, 'https://')}">
                                                                            <img src="${fn:escapeXml(item.anhSanPham)}" width="50" height="50" class="me-3 rounded-3 object-fit-cover border shadow-sm" alt="Product" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                        </c:when>
                                                                        <c:when test="${fn:startsWith(item.anhSanPham, '/')}">
                                                                            <img src="${pageContext.request.contextPath}${fn:escapeXml(item.anhSanPham)}" width="50" height="50" class="me-3 rounded-3 object-fit-cover border shadow-sm" alt="Product" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <img src="${pageContext.request.contextPath}/${fn:escapeXml(item.anhSanPham)}" width="50" height="50" class="me-3 rounded-3 object-fit-cover border shadow-sm" alt="Product" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" width="50" height="50" class="me-3 rounded-3 object-fit-cover border shadow-sm" alt="Product">
                                                                </c:otherwise>
                                                            </c:choose>
                                                            <div>
                                                                <span class=" d-block text-white">${item.tenSanPham}</span>
                                                                <span class="text-muted small font-mono">Mã: #${item.maSanPham}</span>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td class="text-end font-mono text-secondary"><fmt:formatNumber value="${item.giaBan}" type="currency" currencySymbol=" đồng" maxFractionDigits="0"/></td>
                                                    <td class="text-center font-mono"><span class=" border px-2.5 py-1 fw-bold text-white">${item.soLuong}</span></td>
                                                    <td class="fw-bold text-danger text-end pe-4 font-mono"><fmt:formatNumber value="${item.giaBan * item.soLuong}" type="currency" currencySymbol=" đồng" maxFractionDigits="0"/></td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty orderDetailsList}">
                                                <tr>
                                                    <td colspan="5" class="text-muted py-4">Không có thông tin chi tiết sản phẩm cho đơn hàng này.</td>
                                                </tr>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                    </div>
                    
                    <!-- Modal Footer -->
                    <div class="modal-footer  px-4 py-3">
                        <button type="button" class="btn btn-secondary px-4 rounded-pill py-2" data-bs-dismiss="modal" onclick="window.location.href='${pageContext.request.contextPath}/admin/orders'">
                            <i class="bi bi-x-lg me-1"></i> Đóng
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            // 1. Tự động bật Modal Chi Tiết nếu tồn tại dữ liệu orderDetail
            const modalElement = document.getElementById('orderDetailModal');
            if (modalElement) {
                const detailModal = new bootstrap.Modal(modalElement);
                detailModal.show();
            }

            // 2. Sắp xếp các dòng đơn hàng theo mã đơn giảm dần
            const tbody = document.querySelector("#orderTable tbody");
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

            // 3. Live Search & Filter Script
            const searchInput = document.getElementById("searchOrder");
            const filterStatus = document.getElementById("filterStatus");
            const tableRows = document.querySelectorAll("#orderTable tbody tr");

            function filterOrders() {
                const keyword = searchInput ? searchInput.value.toLowerCase().trim() : "";
                const status = filterStatus ? filterStatus.value.toLowerCase() : "";
                
                tableRows.forEach(row => {
                    if(row.children.length === 1) return;
                    const textContent = row.textContent.toLowerCase();
                    const statusCell = row.querySelector("td:nth-child(5)").textContent.toLowerCase();
                    
                    const matchKeyword = textContent.includes(keyword);
                    const matchStatus = status === "" || statusCell.includes(status);
                    
                    row.style.display = (matchKeyword && matchStatus) ? "" : "none";
                });
            }

            if(searchInput) searchInput.addEventListener("input", filterOrders);
            if(filterStatus) filterStatus.addEventListener("change", filterOrders);
        });

        // 4. Hàm hỗ trợ xuất Excel cơ bản từ bảng dữ liệu
        function exportOrderTable() {
            let table = document.getElementById("orderTable");
            let html = table.outerHTML;
            let url = 'data:application/vnd.ms-excel,' + encodeURIComponent(html);
            let downloadLink = document.createElement("a");
            downloadLink.href = url;
            downloadLink.download = 'DanhSachDonHang_' + new Date().toISOString().slice(0,10) + '.xls';
            document.body.appendChild(downloadLink);
            downloadLink.click();
            document.body.removeChild(downloadLink);
        }
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>