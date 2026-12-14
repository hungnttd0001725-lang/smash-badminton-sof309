<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Đơn Hàng #${order.maDonHang} - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
    :root {
        --primary-gradient: linear-gradient(135deg, #059669 0%, #10b981 100%);
        --surface-color: #ffffff;
        --bg-color: #f8fafc;
        --border-color: #e2e8f0;
        --text-main: #0f172a;
        --text-muted: #64748b;
    }

    body {
        font-family: system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        color: var(--text-main);
        background-color: var(--bg-color);
        letter-spacing: -0.01em;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(8px); }
        to { opacity: 1; transform: translateY(0); }
    }
    .animate-fade-in {
        animation: fadeIn 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards;
    }

    .card {
        border-radius: 1.25rem !important;
        box-shadow: 0 10px 30px -5px rgba(5, 150, 105, 0.05), 0 8px 10px -6px rgba(5, 150, 105, 0.02) !important;
        border: 1px solid rgba(226, 232, 240, 0.8) !important;
        background: var(--surface-color);
        transition: all 0.3s ease;
    }

    .card:hover {
        box-shadow: 0 15px 35px -5px rgba(5, 150, 105, 0.08), 0 10px 15px -5px rgba(5, 150, 105, 0.04) !important;
    }

    .card-header {
        background-color: var(--surface-color) !important;
        border-bottom: 1px solid var(--border-color) !important;
        border-top-left-radius: 1.25rem !important;
        border-top-right-radius: 1.25rem !important;
        padding: 1.25rem 1.5rem !important;
    }

    .table th {
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        background-color: #060911 !important;
        border-bottom: 2px solid var(--border-color);
        color: var(--text-muted);
        padding: 1rem 1.25rem;
    }

    .table td {
        vertical-align: middle;
        padding: 1.25rem;
        border-bottom: 1px solid var(--border-color);
    }

    .table tbody tr {
        transition: all 0.2s ease;
    }

    .table tbody tr:hover {
        background-color: rgba(5, 150, 105, 0.03);
    }

    .form-control {
        border-radius: 0.85rem !important;
        padding: 0.75rem 1rem;
        border-color: #cbd5e1;
        font-size: 0.925rem;
        transition: all 0.25s ease;
    }

    .form-control:focus {
        border-color: #059669;
        box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.15);
    }

    .btn {
        border-radius: 0.85rem !important;
        font-weight: 500;
        padding: 0.65rem 1.25rem;
        transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .btn-primary {
        background: var(--primary-gradient);
        border: none;
        box-shadow: 0 4px 14px rgba(5, 150, 105, 0.35);
    }

    .btn-primary:hover {
        background: linear-gradient(135deg, #047857 0%, #059669 100%);
        box-shadow: 0 6px 20px rgba(5, 150, 105, 0.45);
        transform: translateY(-1px);
    }

    .badge {
        font-weight: 600;
        letter-spacing: 0.02em;
        padding: 0.5em 1em;
        border-radius: 50rem !important;
    }

    .breadcrumb-item + .breadcrumb-item::before {
        content: "";
        font-family: "bootstrap-icons";
        font-size: 0.7rem;
        color: #94a3b8;
    }

    .tracking-steps {
        display: flex;
        justify-content: space-between;
        position: relative;
        margin: 1.5rem 0 1rem 0;
    }
    .tracking-steps::before {
        content: '';
        position: absolute;
        top: 20px;
        left: 10%;
        right: 10%;
        height: 3px;
        background-color: #e2e8f0;
        z-index: 1;
    }
    .tracking-step {
        position: relative;
        z-index: 2;
        text-align: center;
        flex: 1;
    }
    .tracking-step .step-icon {
        width: 42px;
        height: 42px;
        border-radius: 50%;
        background: rgba(15, 23, 42, 0.95);
        border: 2px solid #e2e8f0;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 8px auto;
        color: #94a3b8;
        font-size: 1rem;
        transition: all 0.3s ease;
    }
    .tracking-step.completed .step-icon {
        background: #10b981;
        border-color: #10b981;
        color: #fff;
        box-shadow: 0 0 0 5px rgba(16, 185, 129, 0.15);
    }
    .tracking-step.active .step-icon {
        background: #059669;
        border-color: #059669;
        color: #fff;
        box-shadow: 0 0 0 5px rgba(5, 150, 105, 0.2);
    }
    .tracking-step .step-title {
        font-size: 0.775rem;
        color: var(--text-muted);
        font-weight: 600;
    }
    .tracking-step.active .step-title, .tracking-step.completed .step-title {
        color: var(--text-main);
    }

    @media print {
        body { background-color: rgba(15, 23, 42, 0.95) !important; }
        header, footer, .breadcrumb, .btn, .modal, .alert { display: none !important; }
        .card { border: none !important; box-shadow: none !important; }
        .container { max-width: 100% !important; padding: 0 !important; margin: 0 !important; }
    }
</style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px mt-4 mb-5">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb bg-transparent p-0 align-items-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profile" class="text-decoration-none text-muted">Tài khoản</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/order-history" class="text-decoration-none text-muted">Lịch sử đơn hàng</a></li>
                <li class="breadcrumb-item active text-primary fw-semibold" aria-current="page">Đơn hàng #${order.maDonHang}</li>
            </ol>
        </nav>

        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <h3 class="fw-bold mb-1 text-dark"><i class="bi bi-receipt me-2 text-primary"></i>Chi Tiết Đơn Hàng <span class="text-primary">#${order.maDonHang}</span></h3>
                <p class="text-muted mb-0" style="font-size:0.875rem;">
                    Ngày đặt: <span class="fw-semibold text-dark"><fmt:formatDate value="${order.ngayDat}" pattern="dd/MM/yyyy HH:mm"/></span>
                </p>
            </div>
            <div class="d-flex gap-2 flex-wrap">
                <a href="${pageContext.request.contextPath}/order/invoice?id=${order.maDonHang}" class="btn btn-light border px-3 shadow-sm text-secondary">
                    <i class="bi bi-receipt me-1 text-primary"></i> Xem Hóa Đơn Điện Tử
                </a>
                <c:if test="${order.trangThaiDonHang == 'Hoàn thành'}">
                    <form action="${pageContext.request.contextPath}/cart" method="post" class="d-inline m-0">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="reorder">
                        <input type="hidden" name="id" value="${order.maDonHang}">
                        <button type="submit" class="btn btn-primary px-3 shadow-sm">
                            <i class="bi bi-arrow-repeat me-1"></i> Mua Lại
                        </button>
                    </form>
                </c:if>
                <a href="${pageContext.request.contextPath}/order-history" class="btn btn-outline-primary px-4 shadow-sm border">
                    <i class="bi bi-arrow-left me-1"></i> Quay Lại
                </a>
            </div>
        </div>

        <c:if test="${not empty sessionScope.successMessage}">
            <div class="alert alert-success border-0 bg-success-subtle text-success py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm" role="alert">
                <i class="bi bi-check-circle-fill fs-5 me-2 flex-shrink-0"></i>
                <div>${sessionScope.successMessage}</div>
                <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <c:remove var="successMessage" scope="session"/>
        </c:if>

        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="alert alert-danger border-0 bg-danger-subtle text-danger py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm" role="alert">
                <i class="bi bi-exclamation-triangle-fill fs-5 me-2 flex-shrink-0"></i>
                <div>${sessionScope.errorMessage}</div>
                <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <c:remove var="errorMessage" scope="session"/>
        </c:if>

        <!-- Trạng thái tiến trình đơn hàng (Timeline) nếu không phải đơn hủy -->
        <c:if test="${order.trangThaiDonHang != 'Đã hủy'}">
            <div class="card border-0 mb-4 p-3">
                <div class="tracking-steps">
                    <c:set var="stt" value="${order.trangThaiDonHang}" />
                    <div class="tracking-step ${stt == 'Chờ xác nhận' ? 'active' : 'completed'}">
                        <div class="step-icon"><i class="bi bi-clipboard-check"></i></div>
                        <div class="step-title">Chờ xác nhận</div>
                    </div>
                    <div class="tracking-step ${stt == 'Đang xử lý' ? 'active' : (stt == 'Đang giao hàng' || stt == 'Hoàn thành' ? 'completed' : '')}">
                        <div class="step-icon"><i class="bi bi-box-seam"></i></div>
                        <div class="step-title">Đang xử lý</div>
                    </div>
                    <div class="tracking-step ${stt == 'Đang giao hàng' ? 'active' : (stt == 'Hoàn thành' ? 'completed' : '')}">
                        <div class="step-icon"><i class="bi bi-truck"></i></div>
                        <div class="step-title">Đang giao</div>
                    </div>
                    <div class="tracking-step ${stt == 'Hoàn thành' ? 'completed' : ''}">
                        <div class="step-icon"><i class="bi bi-check-lg"></i></div>
                        <div class="step-title">Hoàn thành</div>
                    </div>
                </div>
            </div>
        </c:if>

        <div class="row g-4 animate-fade-in">
            <!-- Order Info & Shipping Info -->
            <div class="col-lg-4">
                <div class="card border-0 mb-4">
                    <div class="card-header bg-dark text-white border border-secondary border-opacity-25 d-flex justify-content-between align-items-center">
                        <h6 class="mb-0 fw-bold text-dark"><i class="bi bi-shield-check text-primary me-2"></i> Trạng Thái Đơn Hàng</h6>
                        <span class="badge bg-primary-subtle text-primary" style="font-size: 0.7rem;">Cập nhật mới</span>
                    </div>
                    <div class="card-body p-4">
                        <div class="d-flex align-items-center gap-3 mb-3">
                            <div class="fs-3 p-3 bg-dark text-white border border-secondary border-opacity-25 rounded-4 shadow-sm">
                                <c:choose>
                                    <c:when test="${order.trangThaiDonHang == 'Chờ xác nhận'}"><i class="bi bi-hourglass-split text-warning"></i></c:when>
                                    <c:when test="${order.trangThaiDonHang == 'Đang xử lý'}"><i class="bi bi-gear-fill text-info"></i></c:when>
                                    <c:when test="${order.trangThaiDonHang == 'Đang giao hàng'}"><i class="bi bi-truck text-primary"></i></c:when>
                                    <c:when test="${order.trangThaiDonHang == 'Hoàn thành'}"><i class="bi bi-check-circle-fill text-success"></i></c:when>
                                    <c:when test="${order.trangThaiDonHang == 'Đã hủy'}"><i class="bi bi-x-circle-fill text-danger"></i></c:when>
                                </c:choose>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1 text-dark">
                                    <c:choose>
                                        <c:when test="${order.trangThaiDonHang == 'Chờ xác nhận'}">
                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle">Chờ Xác Nhận</span>
                                        </c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Đang xử lý'}">
                                            <span class="badge bg-info-subtle text-info border border-info-subtle">Đang Xử Lý</span>
                                        </c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Đang giao hàng'}">
                                            <span class="badge bg-primary-subtle text-primary border border-primary-subtle">Đang Giao Hàng</span>
                                        </c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Hoàn thành'}">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle">Thành Công</span>
                                        </c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Đã hủy'}">
                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle">Đã Hủy</span>
                                        </c:when>
                                    </c:choose>
                                </h6>
                                <p class="text-muted mb-0 mt-2" style="font-size:0.825rem; line-height: 1.4;">
                                    <c:choose>
                                        <c:when test="${order.trangThaiDonHang == 'Chờ xác nhận'}">Đơn hàng đang chờ nhân viên kiểm tra và xác nhận.</c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Đang xử lý'}">Đơn hàng đang được đóng gói cẩn thận.</c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Đang giao hàng'}">Đơn hàng đang trên đường giao đến bạn.</c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Hoàn thành'}">Giao hàng thành công. Chúc bạn trải nghiệm sản phẩm tuyệt vời!</c:when>
                                        <c:when test="${order.trangThaiDonHang == 'Đã hủy'}">Đơn hàng đã được hủy theo yêu cầu.</c:when>
                                    </c:choose>
                                </p>
                            </div>
                        </div>

                        <div class="border-top pt-3 mt-3" style="font-size: 0.85rem;">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted"><i class="bi bi-box me-1"></i> Mã vận đơn:</span>
                                <span class="fw-semibold font-monospace text-primary">#SPX-${order.maDonHang}</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted"><i class="bi bi-truck me-1"></i> Vận chuyển:</span>
                                <span class="fw-semibold text-dark">Badminton Express</span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center mt-3 pt-2 border-top">
                                <span class="text-muted">Cần hỗ trợ đơn này?</span>
                                <a href="tel:19001234" class="btn btn-sm btn-outline-primary py-1 px-2" style="font-size: 0.75rem;"><i class="bi bi-headset me-1"></i> Liên hệ Shop</a>
                            </div>
                        </div>

                        <c:if test="${order.trangThaiDonHang == 'Đã hủy' && not empty order.lyDoHuy}">
                            <div class="alert alert-danger border-0 bg-danger-subtle text-danger mb-0 py-2 px-3 mt-3 rounded-3" style="font-size:0.85rem;">
                                <strong>Lý do hủy:</strong> <c:out value="${order.lyDoHuy}"/>
                            </div>
                        </c:if>
                    </div>
                </div>

                <div class="card border-0 mb-4">
                    <div class="card-header bg-dark text-white border border-secondary border-opacity-25">
                        <h6 class="mb-0 fw-bold text-dark"><i class="bi bi-geo-alt-fill text-danger me-2"></i> Thông Tin Giao Hàng</h6>
                    </div>
                    <div class="card-body p-4">
                        <ul class="list-unstyled mb-0" style="font-size:0.9rem; line-height: 1.7;">
                            <li class="mb-2"><strong class="text-muted d-inline-block" style="width:105px;">Người nhận:</strong> <span class="fw-semibold text-dark"><c:out value="${sessionScope.user.hoTen}"/></span></li>
                            <li class="mb-2"><strong class="text-muted d-inline-block" style="width:105px;">Điện thoại:</strong> <span class="text-dark"><c:out value="${order.soDienThoaiNhan}"/></span></li>
                            <li class="mb-2"><strong class="text-muted d-inline-block" style="width:105px;">Địa chỉ:</strong> <span class="text-dark"><c:out value="${order.diaChiGiaoHang}"/></span></li>
                            <c:if test="${not empty order.ghiChu}">
                                <li><strong class="text-muted d-inline-block" style="width:105px;">Ghi chú:</strong> <span class="fst-italic text-muted"><c:out value="${order.ghiChu}"/></span></li>
                            </c:if>
                        </ul>
                    </div>
                </div>

                <!-- Payment Info Card -->
                <div class="card border-0 mb-4">
                    <div class="card-header bg-dark text-white border border-secondary border-opacity-25 d-flex justify-content-between align-items-center">
                        <h6 class="mb-0 fw-bold text-dark"><i class="bi bi-credit-card-2-front-fill text-primary me-2"></i> Thông Tin Thanh Toán</h6>
                        <a href="${pageContext.request.contextPath}/payment-history" class="text-decoration-none text-primary" style="font-size: 0.775rem;">Lịch sử <i class="bi bi-arrow-right"></i></a>
                    </div>
                    <div class="card-body p-4">
                        <ul class="list-unstyled mb-0" style="font-size:0.9rem; line-height: 1.8;">
                            <li class="mb-2 d-flex justify-content-between align-items-center">
                                <span class="text-muted">Phương thức:</span>
                                <span class="fw-semibold text-dark">
                                    <c:choose>
                                        <c:when test="${order.phuongThucThanhToan == 'Chuyển khoản' || order.phuongThucThanhToan == 'Chuyển khoản QR' || order.phuongThucThanhToan == 'BANKING'}">
                                            <span class="badge bg-info-subtle text-info border border-info-subtle"><i class="bi bi-qr-code me-1"></i>Chuyển khoản QR</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary-subtle text-secondary border border-secondary-subtle"><i class="bi bi-truck me-1"></i>COD (Khi nhận hàng)</span>
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </li>
                            <li class="mb-2 d-flex justify-content-between align-items-center">
                                <span class="text-muted">Trạng thái TT:</span>
                                <span>
                                    <c:set var="ttThanhToan" value="${fn:toLowerCase(fn:trim(order.trangThaiThanhToan))}" />
                                    <c:set var="ttPayment" value="${fn:toLowerCase(fn:trim(payment.trangThai))}" />
                                    <c:choose>
                                        <%-- Mở rộng các từ khóa không dấu, tiếng Anh và check nếu có mã giao dịch từ admin --%>
                                        <c:when test="${fn:contains(ttThanhToan, 'da thanh toan') || fn:contains(ttThanhToan, 'paid') || fn:contains(ttThanhToan, 'completed') || ttThanhToan == '1' || fn:contains(ttPayment, 'da thanh toan') || fn:contains(ttPayment, 'paid') || not empty payment.maGiaoDich}">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle"><i class="bi bi-check-circle me-1"></i>Đã thanh toán</span>
                                        </c:when>
                                        <c:when test="${fn:contains(ttThanhToan, 'cho xac nhan') || fn:contains(ttPayment, 'cho xac nhan')}">
                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle"><i class="bi bi-clock me-1"></i>Chờ xác nhận</span>
                                        </c:when>
                                        <c:when test="${fn:contains(ttThanhToan, 'tu choi') || fn:contains(ttPayment, 'tu choi')}">
                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle"><i class="bi bi-x-circle me-1"></i>Từ chối</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-dark text-white border border-secondary border-opacity-25 text-muted border"><i class="bi bi-dash-circle me-1"></i>${not empty order.trangThaiThanhToan ? order.trangThaiThanhToan : 'Chưa thanh toán'}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </li>
                            <c:if test="${not empty payment}">
                                <c:if test="${not empty payment.maGiaoDich}">
                                    <li class="mb-2 d-flex justify-content-between align-items-center">
                                        <span class="text-muted">Mã giao dịch:</span>
                                        <span class="font-monospace text-dark fw-medium">${payment.maGiaoDich}</span>
                                    </li>
                                </c:if>
                                <c:if test="${not empty payment.thoiGianThanhToan}">
                                    <li class="d-flex justify-content-between align-items-center">
                                        <span class="text-muted">Thời gian TT:</span>
                                        <span class="text-muted" style="font-size:0.85rem;"><fmt:formatDate value="${payment.thoiGianThanhToan}" pattern="dd/MM/yyyy HH:mm"/></span>
                                    </li>
                                </c:if>
                            </c:if>
                        </ul>
                    </div>
                </div>
            </div>

            <!-- Order Details -->
            <div class="col-lg-8">
                
            <!-- Sổ Bộ Bảo Hành Khắc Laser Riêng Biệt Cho Đơn Hàng -->
            <c:if test="${not empty orderWarranties}">
                <div class="card border-0 mb-4 p-4 shadow-sm" style="background: linear-gradient(145deg, rgba(15, 23, 42, 0.95), rgba(10, 15, 28, 0.98)); border: 1px solid rgba(0, 245, 255, 0.3) !important; color: #ffffff;">
                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3 pb-2 border-bottom border-secondary">
                        <div>
                            <h6 class="fw-bold mb-1 text-white d-flex align-items-center gap-2">
                                <i class="bi bi-upc-scan text-info"></i> Mã Serial Khắc Laser Nón Vợt Đơn Hàng #DH${order.maDonHang}
                            </h6>
                            <p class="small mb-0 text-white-50">
                                Mỗi cây vợt được cấp 1 Mã Serial Laser độc bản gắn cố định để tra cứu và bảo hành điện tử chính hãng.
                            </p>
                        </div>
                        <a href="${pageContext.request.contextPath}/warranty/claim" class="btn btn-sm btn-outline-info rounded-pill px-3 fw-bold">
                            <i class="bi bi-shield-shaded me-1"></i>Tra Cứu &amp; Gửi Bảo Hành
                        </a>
                    </div>
                    <div class="row g-3">
                        <c:forEach var="wItem" items="${orderWarranties}">
                            <div class="col-md-6">
                                <div class="p-3 rounded-3" style="background: rgba(255,255,255,0.04); border: 1px solid rgba(0,245,255,0.25);">
                                    <div class="fw-bold text-white text-truncate mb-1">${fn:escapeXml(wItem.tenSanPham)}</div>
                                    <div class="small text-white-50 mb-2 font-mono" style="font-size: 0.78rem;">
                                        Mã định danh: <span class="text-info">${not empty wItem.maDinhDanhDH ? wItem.maDinhDanhDH : ('DH'.concat(wItem.maDonHang).concat('_').concat(wItem.tenSanPham))}</span>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="badge font-mono" style="background:#050b14; color:#00f5ff; border:1px solid rgba(0,245,255,0.4); font-size:0.85rem; padding: 5px 10px;">
                                            <i class="bi bi-qr-code me-1"></i>${wItem.serialVot}
                                        </span>
                                        <a href="${pageContext.request.contextPath}/warranty/claim?serial=${wItem.serialVot}" class="btn btn-sm btn-info rounded-pill px-3 py-1 fw-bold">
                                            Chọn Bảo Hành
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>

                <div class="card border-0 h-100">
                    <div class="card-header bg-dark text-white border border-secondary border-opacity-25 d-flex align-items-center justify-content-between">
                        <h6 class="mb-0 fw-bold text-dark"><i class="bi bi-bag-check-fill text-success me-2"></i> Sản Phẩm Đã Đặt</h6>
                        <span class="badge bg-dark text-white border border-secondary border-opacity-25 text-secondary border px-3 py-2 rounded-pill" style="font-size: 0.775rem;"><i class="bi bi-box-seam me-1"></i> Chi tiết đơn hàng</span>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0 text-nowrap">
                                <thead>
                                    <tr>
                                        <th class="ps-4 py-3">Sản phẩm</th>
                                        <th class="text-center py-3">Đơn giá</th>
                                        <th class="text-center py-3">Số lượng</th>
                                        <th class="pe-4 text-end py-3">Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="item" items="${orderDetails}">
                                        <tr>
                                            <td class="ps-4 py-3">
                                                <div class="d-flex align-items-center gap-3">
                                                    <div class="product-thumb-box flex-shrink-0" style="width:64px;height:64px;border-radius:14px;border:1.5px solid #e2e8f0;overflow:hidden;background: rgba(15, 23, 42, 0.95);display:flex;align-items:center;justify-content:center;box-shadow:0 2px 6px rgba(0,0,0,0.04);">
                                                        <c:choose>
                                                            <c:when test="${not empty item.anhSanPham}">
                                                                <c:choose>
                                                                    <c:when test="${fn:startsWith(item.anhSanPham, 'http://') || fn:startsWith(item.anhSanPham, 'https://')}">
                                                                        <img src="${fn:escapeXml(item.anhSanPham)}"
                                                                             style="width:100%;height:100%;object-fit:cover;"
                                                                             alt="${fn:escapeXml(item.tenSanPham)}"
                                                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                    </c:when>
                                                                    <c:when test="${fn:startsWith(item.anhSanPham, '/')}">
                                                                        <img src="${pageContext.request.contextPath}${fn:escapeXml(item.anhSanPham)}"
                                                                             style="width:100%;height:100%;object-fit:cover;"
                                                                             alt="${fn:escapeXml(item.tenSanPham)}"
                                                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <img src="${pageContext.request.contextPath}/${fn:escapeXml(item.anhSanPham)}"
                                                                             style="width:100%;height:100%;object-fit:cover;"
                                                                             alt="${fn:escapeXml(item.tenSanPham)}"
                                                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg"
                                                                     style="width:100%;height:100%;object-fit:cover;"
                                                                     alt="${fn:escapeXml(item.tenSanPham)}">
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                    <div>
                                                        <a href="${pageContext.request.contextPath}/product/detail?id=${item.maSanPham}"
                                                           class="fw-bold text-decoration-none text-dark d-block mb-1" style="font-size:0.9rem; white-space:normal; line-height: 1.4;">
                                                            ${fn:escapeXml(item.tenSanPham)}
                                                        </a>
                                                        <c:if test="${not empty orderWarranties}">
                                                            <c:forEach var="w" items="${orderWarranties}">
                                                                <c:if test="${w.maSanPham == item.maSanPham || fn:contains(w.tenSanPham, item.tenSanPham)}">
                                                                    <div class="mt-1 d-flex flex-wrap align-items-center gap-2">
                                                                        <span class="badge font-mono" style="background:#0b1120; color:#00f5ff; border: 1px solid rgba(0,245,255,0.4); font-size: 0.75rem;">
                                                                            <i class="bi bi-upc-scan me-1"></i>Laser: ${w.serialVot}
                                                                        </span>
                                                                        <a href="${pageContext.request.contextPath}/warranty/claim?serial=${w.serialVot}" class="badge bg-primary text-decoration-none" style="font-size: 0.72rem;">
                                                                            <i class="bi bi-shield-check me-1"></i>Bảo Hành
                                                                        </a>
                                                                    </div>
                                                                </c:if>
                                                            </c:forEach>
                                                        </c:if>
                                                        <c:if test="${not empty item.thuongHieu}">
                                                            <span class="badge" style="background:rgba(5,150,105,0.08);color:#059669;font-size:0.75rem;">
                                                                ${fn:escapeXml(item.thuongHieu)}
                                                            </span>
                                                        </c:if>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="text-center fw-semibold text-secondary">${item.giaBanFormatted}</td>
                                            <td class="text-center fw-semibold text-secondary">x${item.soLuong}</td>
                                            <td class="pe-4 text-end fw-bold text-danger">
                                                ${item.thanhTienFormatted}
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="card-footer bg-dark text-white border border-secondary border-opacity-25 border-top-0 p-4">
                        <div class="row align-items-center">
                            <div class="col-md-6 order-2 order-md-1">
                                <c:if test="${order.trangThaiDonHang == 'Chờ xác nhận'}">
                                    <button class="btn btn-outline-danger px-4 shadow-sm border" data-bs-toggle="modal" data-bs-target="#cancelModal">
                                        <i class="bi bi-x-circle me-1"></i> Yêu Cầu Hủy Đơn
                                    </button>
                                </c:if>
                            </div>
                            <div class="col-md-6 order-1 order-md-2 mb-3 mb-md-0">
                                <div class="d-flex justify-content-between mb-2" style="font-size:0.9rem;">
                                    <span class="text-muted">Tạm tính:</span>
                                    <span class="fw-semibold text-dark"><fmt:formatNumber value="${order.tongTien}" type="currency" currencySymbol=" đồng" maxFractionDigits="0"/></span>
                                </div>
                                <div class="d-flex justify-content-between mb-3" style="font-size:0.9rem;">
                                    <span class="text-muted">Phí vận chuyển:</span>
                                    <span class="fw-semibold text-success">Miễn phí</span>
                                </div>
                                <hr style="border-color:var(--border-color);">
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="fw-bold fs-6 text-dark">TỔNG CỘNG:</span>
                                    <span class="fw-bold fs-4 text-danger">
                                        <fmt:formatNumber value="${order.tongTien}" type="currency" currencySymbol=" đồng" maxFractionDigits="0"/>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />

    <!-- Cancel Order Modal -->
    <div class="modal fade" id="cancelModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg rounded-4">
                <form action="${pageContext.request.contextPath}/order-detail" method="POST">
    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <div class="modal-header border-bottom-0 pb-0 pt-4 px-4">
                        <h5 class="modal-title fw-bold text-dark">Hủy Đơn Hàng #${order.maDonHang}</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body py-3 px-4">
                        <input type="hidden" name="action" value="cancel">
                        <input type="hidden" name="id" value="${order.maDonHang}">
                        <div class="mb-3">
                            <label class="form-label text-secondary fw-semibold" style="font-size:0.875rem;">Lý do hủy đơn hàng <span class="text-danger">*</span></label>
                            <textarea class="form-control" name="reason" rows="3" required placeholder="Vui lòng cho chúng tôi biết lý do bạn muốn hủy đơn hàng này..."></textarea>
                        </div>
                        <div class="alert alert-warning border-0 bg-warning-subtle text-warning-emphasis mb-0 py-2 px-3 rounded-3" style="font-size:0.85rem;">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i> Lưu ý: Hành động này không thể hoàn tác sau khi xác nhận.
                        </div>
                    </div>
                    <div class="modal-footer border-top-0 pb-4 px-4 pt-0">
                        <button type="button" class="btn btn-light px-4 border" data-bs-dismiss="modal">Đóng</button>
                        <button type="submit" class="btn btn-danger px-4">Xác Nhận Hủy</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>