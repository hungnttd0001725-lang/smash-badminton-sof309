<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh Toán - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml"
        href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    
    <style>
        :root {
            --primary-color: #059669;
            --primary-hover: #047857;
            --primary-light: #ecfdf5;
            --danger-color: #ef4444;
            --bg-app: #f8fafc;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --card-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.01);
        }

        body {
            font-family: 'Inter', system-ui, sans-serif;
            color: var(--text-main);
            background-color: var(--bg-app);
            background-image: radial-gradient(circle at top right, #f0fdf4, transparent 40%);
            letter-spacing: -0.01em;
            line-height: 1.5;
        }

        /* Tùy chỉnh Form Input */
        .input-group {
            border-radius: 1rem;
            border: 1px solid #cbd5e1;
            background: rgba(15, 23, 42, 0.95);
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        .input-group:focus-within {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.15);
        }

        .input-group-text {
            background: transparent;
            border: none;
            color: var(--text-muted);
            padding-right: 0;
        }

        .form-control {
            border: none;
            box-shadow: none !important;
            padding: 0.8rem 1rem;
            font-weight: 500;
        }

        /* Tùy chỉnh Card */
        .card {
            border-radius: 1.25rem;
            border: none;
            box-shadow: var(--card-shadow);
            background: rgba(15, 23, 42, 0.95);
            margin-bottom: 1.5rem;
        }

        .card-header-custom {
            padding: 1.5rem 1.5rem 1rem;
            background: transparent;
            border-bottom: 1px solid #f1f5f9;
        }

        /* Phương thức thanh toán */
        .payment-method-card {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1.25rem;
            border: 2px solid rgba(255, 255, 255, 0.12);
            border-radius: 1rem;
            cursor: pointer;
            transition: all 0.25s ease;
            background: rgba(15, 23, 42, 0.95);
            color: #ffffff !important;
        }

        .payment-method-card .fw-bold {
            color: #ffffff !important;
            font-size: 1.05rem !important;
        }

        .payment-method-card .text-muted {
            color: #94a3b8 !important;
        }

        .payment-method-card:hover {
            border-color: #38bdf8;
            background: rgba(30, 41, 59, 0.95);
            transform: translateY(-2px);
        }

        .payment-method-card.selected {
            border-color: #10b981 !important;
            background: linear-gradient(135deg, rgba(6, 182, 212, 0.18) 0%, rgba(16, 185, 129, 0.25) 100%) !important;
            box-shadow: 0 0 25px rgba(16, 185, 129, 0.35) !important;
        }

        .payment-method-card.selected .fw-bold {
            color: #34d399 !important;
            text-shadow: 0 0 10px rgba(52, 211, 153, 0.5);
        }

        .payment-method-card.selected .text-muted {
            color: #e2e8f0 !important;
        }

        .icon-box {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        /* Khu vực VietQR */
        #bankingBox {
            max-height: 0;
            overflow: hidden;
            opacity: 0;
            transition: all 0.5s cubic-bezier(0.4, 0, 0.2, 1);
        }

        #bankingBox.open {
            max-height: 1000px;
            opacity: 1;
            margin-top: 1rem;
        }

        .qr-receipt-wrapper {
            background: rgba(15, 23, 42, 0.95);
            border: 1px dashed #cbd5e1;
            border-radius: 1rem;
            padding: 1.5rem;
            position: relative;
        }

        .qr-receipt-wrapper::before, .qr-receipt-wrapper::after {
            content: '';
            position: absolute;
            top: 50%;
            width: 20px;
            height: 20px;
            background: var(--bg-app);
            border-radius: 50%;
            transform: translateY(-50%);
            z-index: 1;
        }

        .qr-receipt-wrapper::before { left: -10px; border-right: 1px dashed #cbd5e1; }
        .qr-receipt-wrapper::after { right: -10px; border-left: 1px dashed #cbd5e1; }

        .bank-info-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px dashed #e2e8f0;
        }
        .bank-info-row:last-child { border-bottom: none; }

        .bank-info-label {
            color: var(--text-muted);
            font-size: 0.85rem;
        }

        .bank-info-value {
            font-weight: 600;
            color: var(--text-main);
            text-align: right;
        }

        .btn-copy {
            background: #0b1329;
            color: var(--primary-color);
            border: none;
            border-radius: 0.5rem;
            padding: 0.25rem 0.75rem;
            font-size: 0.75rem;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
            margin-left: 10px;
        }
        .btn-copy:hover { background: #e2e8f0; }

        /* Nút Đặt hàng */
        .btn-checkout {
            background: linear-gradient(135deg, var(--danger-color), #be123c);
            color: white;
            border: none;
            border-radius: 1rem;
            padding: 1rem;
            font-weight: 700;
            font-size: 1.1rem;
            letter-spacing: 0.5px;
            box-shadow: 0 10px 20px -5px rgba(239, 68, 68, 0.4);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-checkout:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 25px -5px rgba(239, 68, 68, 0.5);
        }

        /* Order Item */
        .order-item-img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 12px;
            border: 1px solid #f1f5f9;
        }

        /* Toast thông báo */
        .copy-toast {
            position: fixed;
            bottom: 2rem; 
            right: 2rem; 
            z-index: 1050;
            background: #1e293b; 
            color: #fff;
            padding: 1rem 1.5rem; 
            border-radius: 1rem;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.2);
            display: flex; 
            align-items: center; gap: 0.5rem;
            opacity: 0; 
            transform: translateY(20px);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            pointer-events: none;
        }
        .copy-toast.show { opacity: 1; transform: translateY(0); }

        /* Toast Voucher 5 Giây Thông Minh */
        .coupon-toast-5s {
            position: fixed;
            top: 28px;
            right: 28px;
            z-index: 999999;
            background: rgba(15, 23, 42, 0.96);
            border: 1.5px solid #10b981;
            border-radius: 16px;
            padding: 1rem 1.25rem 0.75rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6), 0 0 25px rgba(16, 185, 129, 0.35);
            backdrop-filter: blur(16px);
            color: #ffffff;
            min-width: 340px;
            max-width: 460px;
            animation: slideInToast 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }
        @keyframes slideInToast {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        .toast-progress-bar {
            width: 100%;
            height: 4px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 999px;
            margin-top: 10px;
            overflow: hidden;
        }
        .toast-progress-fill {
            height: 100%;
            width: 100%;
            background: linear-gradient(90deg, #10b981, #38bdf8);
            animation: toastCountdown 5s linear forwards;
        }
        @keyframes toastCountdown {
            from { width: 100%; }
            to { width: 0%; }
        }
        .btn-close-toast {
            background: transparent;
            border: none;
            color: #94a3b8;
            font-size: 1.25rem;
            cursor: pointer;
            padding: 0 0.25rem;
            line-height: 1;
            transition: color 0.2s;
        }
        .btn-close-toast:hover { color: #ffffff; }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>

<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <!-- Checkout Steps -->
    <div class="container-fluid container-fluid-px mt-4 mb-3 d-none d-md-block">
        <div class="d-flex justify-content-center">
            <div class="d-flex align-items-center gap-0">
                <a href="${pageContext.request.contextPath}/cart" class="text-center text-decoration-none">
                    <div style="width:38px;height:38px;background:#10b981;border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1.05rem;margin:0 auto 0.4rem;">
                        <i class="bi bi-check"></i>
                    </div>
                    <small class="fw-bold text-success" style="font-size:0.78rem;">Giỏ Hàng</small>
                </a>
                <div style="width:80px;height:2px;background:#10b981;"></div>
                <div class="text-center">
                    <div style="width:38px;height:38px;background:linear-gradient(135deg, #059669 0%, #047857 100%);border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1rem;margin:0 auto 0.4rem;box-shadow:0 4px 12px rgba(5,150,105,0.35);">
                        2
                    </div>
                    <small class="fw-bold text-primary" style="font-size:0.78rem;">Thanh Toán</small>
                </div>
                <div style="width:80px;height:2px;background:#e2e8f0;"></div>
                <div class="text-center">
                    <div style="width:38px;height:38px;background: #0b1329;border:1px solid #cbd5e1;border-radius:50%;display:flex;align-items:center;justify-content:center;color:#94a3b8;font-weight:700;font-size:1rem;margin:0 auto 0.4rem;">
                        3
                    </div>
                    <small class="fw-bold text-muted" style="font-size:0.78rem;">Hoàn Thành</small>
                </div>
            </div>
        </div>
    </div>

    <div class="container-fluid container-fluid-px mt-3 mb-5">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/cart" class="text-decoration-none text-muted">Giỏ hàng</a></li>
                <li class="breadcrumb-item active fw-bold" style="color: var(--primary-color);" aria-current="page">Thanh toán</li>
            </ol>
        </nav>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger d-flex align-items-center gap-3 rounded-4 shadow-sm mb-4 border-0 p-3" style="background-color: #fef2f2; color: #991b1b; border-left: 4px solid #ef4444 !important;" role="alert">
                <i class="bi bi-exclamation-triangle-fill fs-4 flex-shrink-0 text-danger"></i>
                <div class="fw-semibold"><c:out value="${errorMessage}"/></div>
            </div>
        </c:if>
        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="alert alert-danger d-flex align-items-center gap-3 rounded-4 shadow-sm mb-4 border-0 p-3" style="background-color: #fef2f2; color: #991b1b; border-left: 4px solid #ef4444 !important;" role="alert">
                <i class="bi bi-exclamation-triangle-fill fs-4 flex-shrink-0 text-danger"></i>
                <div class="fw-semibold"><c:out value="${sessionScope.errorMessage}"/></div>
            </div>
            <c:remove var="errorMessage" scope="session"/>
        </c:if>

        <form action="${pageContext.request.contextPath}/checkout" method="POST" onsubmit="return validateCheckout()">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="checkoutToken" value="${sessionScope.checkoutToken}">
            <input type="hidden" name="idempotencyKey" value="<%= java.util.UUID.randomUUID().toString() %>">
            <div class="row g-4">
                
                <!-- CỘT TRÁI: THÔNG TIN GIAO HÀNG & THANH TOÁN -->
                <div class="col-lg-7 col-xxl-8">
                    
                    <!-- Box 1: Thông tin giao hàng -->
                    <div class="card">
                        <div class="card-header-custom d-flex align-items-center gap-3">
                            <div class="icon-box bg-danger bg-opacity-10 text-danger">
                                <i class="bi bi-geo-alt-fill"></i>
                            </div>
                            <h5 class="mb-0 fw-bold">Thông tin nhận hàng</h5>
                        </div>
                        <div class="card-body p-4 pt-3">
                            <div class="mb-3">
                                <label class="form-label text-muted fw-semibold small">Họ và tên <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text ps-3"><i class="bi bi-person text-muted"></i></span>
                                    <input type="text" class="form-control" name="fullName" value="<c:out value='${sessionScope.user.hoTen}'/>" required placeholder="Nhập họ tên đầy đủ">
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-12">
                                    <label class="form-label text-muted fw-semibold small">Số điện thoại <span class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text ps-3"><i class="bi bi-telephone text-muted"></i></span>
                                        <input type="text" class="form-control" id="phone" name="phone" value="<c:out value='${sessionScope.user.soDienThoai}'/>" required placeholder="Ví dụ: 0912345678">
                                    </div>
                                </div>
                            </div>
                            <div class="row g-2 mb-3">
                                <div class="col-md-4">
                                    <label class="form-label text-muted fw-semibold small">Tỉnh / Thành phố <span class="text-danger">*</span></label>
                                    <select class="form-select border rounded-3 py-2" id="checkoutProvince">
                                        <option value="">-- Chọn Tỉnh / Thành phố (34 mới nhất) --</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted fw-semibold small">Quận / Huyện <span class="text-danger">*</span></label>
                                    <select class="form-select border rounded-3 py-2" id="checkoutDistrict" disabled>
                                        <option value="">-- Chọn Quận / Huyện --</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted fw-semibold small">Phường / Xã / Đặc khu <span class="text-danger">*</span></label>
                                    <select class="form-select border rounded-3 py-2" id="checkoutWard" disabled>
                                        <option value="">-- Chọn Phường / Xã / Đặc khu --</option>
                                    </select>
                                </div>
                            </div>
                            <div class="mb-2">
                                <label class="form-label text-muted fw-semibold small">Số nhà, tên đường chi tiết <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text ps-3 align-items-center border bg-dark text-white border border-secondary border-opacity-25"><i class="bi bi-geo-alt text-muted"></i></span>
                                    <input type="text" class="form-control border rounded-end-3 py-2" id="checkoutDetailAddress" placeholder="Ví dụ: Số 25, ngõ 102 Hoàng Đạo Thúy">
                                </div>
                            </div>
                            <!-- Thông tin xuất hóa đơn VAT (Mã số thuế) -->
                            <div class="mt-3 pt-3 border-top">
                                <div class="d-flex align-items-center justify-content-between mb-2">
                                    <label class="form-label text-muted fw-semibold small mb-0 d-flex align-items-center gap-1.5">
                                        <i class="bi bi-receipt-cutoff text-primary"></i>
                                        <span>Thông tin xuất Hóa Đơn VAT (Mã Số Thuế)</span>
                                    </label>
                                    <span class="badge bg-dark text-white border border-secondary border-opacity-25 text-secondary border font-mono px-2 py-0.5" style="font-size: 0.72rem;">Tùy chọn</span>
                                </div>
                                <div class="input-group">
                                    <span class="input-group-text ps-3"><i class="bi bi-building text-muted"></i></span>
                                    <input type="text" class="form-control font-mono" id="maSoThue" name="maSoThue" 
                                           value="<c:out value='${sessionScope.user.maSoThue}'/>" 
                                           placeholder="Nhập Mã số thuế cá nhân / doanh nghiệp (nếu có)">
                                </div>
                                <small class="text-muted mt-1 d-block" style="font-size: 0.76rem;">
                                    Hóa đơn bán hàng điện tử sẽ ghi nhận MST này để phục vụ kê khai và tra cứu thuế hợp lệ.
                                </small>
                            </div>
                            <!-- Hidden input lưu địa chỉ hoàn chỉnh đã đồng bộ tự động -->
                            <input type="hidden" id="checkoutFullAddress" name="address" value="<c:out value='${sessionScope.user.diaChi}'/>" required>
                        </div>
                    </div>

                    <!-- Box 2: Phương thức thanh toán -->
                    <div class="card">
                        <div class="card-header-custom d-flex align-items-center gap-3">
                            <div class="icon-box bg-primary bg-opacity-10 text-primary">
                                <i class="bi bi-wallet2"></i>
                            </div>
                            <h5 class="mb-0 fw-bold">Phương thức thanh toán</h5>
                        </div>
                        <div class="card-body p-4 pt-3">
                            <div class="d-flex flex-column gap-3">
                                
                                <!-- COD -->
                                <label class="payment-method-card" id="codLabel" onclick="selectPayment('COD')">
                                    <input type="radio" name="paymentMethod" value="COD" class="form-check-input mt-0 fs-5">
                                    <div class="icon-box bg-success bg-opacity-10 text-success">
                                        <i class="bi bi-cash-stack"></i>
                                    </div>
                                    <div class="flex-grow-1">
                                        <div class="fw-bold fs-6">Thanh toán khi nhận hàng</div>
                                        <div class="text-muted small">Kiểm tra hàng trước khi thanh toán (COD)</div>
                                    </div>
                                </label>

                                <!-- BANKING -->
                                <div>
                                    <label class="payment-method-card selected" id="bankingLabel" onclick="selectPayment('BANKING')">
                                        <input type="radio" name="paymentMethod" value="BANKING" id="radioBanking" checked class="form-check-input mt-0 fs-5">
                                        <div class="icon-box bg-primary bg-opacity-10 text-primary">
                                            <i class="bi bi-qr-code-scan"></i>
                                        </div>
                                        <div class="flex-grow-1">
                                            <div class="fw-bold fs-6">Chuyển khoản VietQR</div>
                                            <div class="text-muted small">Thanh toán nhanh qua ứng dụng ngân hàng</div>
                                        </div>
                                        <span class="badge rounded-pill px-3 py-1.5" style="background: rgba(16, 185, 129, 0.2) !important; color: #34d399 !important; border: 1px solid rgba(16,185,129,0.35); font-weight: 700;">Khuyên dùng</span>
                                    </label>

                                    <!-- Khu vực thông báo Chuyển khoản Công Nợ -->
                                    <div id="bankingBox" class="open">
                                        <div class="alert alert-info border-0 rounded-4 p-3 mt-3 d-flex align-items-start gap-3 shadow-sm" style="background: rgba(14, 165, 233, 0.08); border: 1px dashed rgba(14, 165, 233, 0.35) !important;">
                                            <div class="rounded-circle p-2 bg-primary bg-opacity-10 text-primary d-flex align-items-center justify-content-center flex-shrink-0" style="width: 40px; height: 40px;">
                                                <i class="bi bi-wallet2 fs-5 text-primary"></i>
                                            </div>
                                            <div>
                                                <h6 class="fw-bold text-white mb-1"><i class="bi bi-wallet2 text-info me-1.5"></i>Ghi nhận vào mục Công Nợ Khách Hàng</h6>
                                                <p class="small mb-0 text-white-50" style="line-height: 1.5;">
                                                    Sau khi Quý khách bấm <strong class="text-white">"Xác Nhận Đặt Hàng VIP"</strong>, đơn hàng sẽ được ghi nhận vào mục <strong class="text-info">Công Nợ Khách Hàng</strong>. Hệ thống sẽ tự động chuyển Quý khách đến trang <strong class="text-info">Công Nợ</strong> để quét mã VietQR chính xác và bấm xác nhận thanh toán.
                                                </p>
                                                <div class="mt-2 small fw-semibold" style="color: #34d399 !important;">
                                                    <i class="bi bi-shield-check me-1"></i>Khi Ban Quản Trị duyệt thanh toán, khoản công nợ sẽ tự động xóa sạch và xuất hóa đơn điện tử.
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- CỘT PHẢI: TÓM TẮT ĐƠN HÀNG -->
                <div class="col-lg-5 col-xxl-4">
                    <div class="card sticky-top" style="top: 2rem;">
                        <div class="card-header-custom">
                            <h5 class="mb-0 fw-bold">Tóm tắt đơn hàng</h5>
                        </div>
                        <div class="card-body p-0">
                            <!-- Danh sách sản phẩm -->
                            <div class="p-4" style="max-height: 350px; overflow-y: auto;">
                                <c:forEach var="item" items="${sessionScope.cart}">
                                    <div class="d-flex justify-content-between align-items-center mb-3 pb-3 border-bottom border-light">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="position-relative">
                                                <c:choose>
                                                    <c:when test="${not empty item.product.anhChinh}">
                                                        <c:choose>
                                                            <c:when test="${fn:startsWith(item.product.anhChinh, 'http://') || fn:startsWith(item.product.anhChinh, 'https://')}">
                                                                <img src="${fn:escapeXml(item.product.anhChinh)}" class="order-item-img" alt="${fn:escapeXml(item.product.tenSanPham)}" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                            </c:when>
                                                            <c:when test="${fn:startsWith(item.product.anhChinh, '/')}">
                                                                <img src="${pageContext.request.contextPath}${fn:escapeXml(item.product.anhChinh)}" class="order-item-img" alt="${fn:escapeXml(item.product.tenSanPham)}" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                            </c:when>
                                                            <c:otherwise>
                                                                <img src="${pageContext.request.contextPath}/${fn:escapeXml(item.product.anhChinh)}" class="order-item-img" alt="${fn:escapeXml(item.product.tenSanPham)}" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/assets/img/no-product-image.svg';">
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <img src="${pageContext.request.contextPath}/assets/img/no-product-image.svg" class="order-item-img" alt="${fn:escapeXml(item.product.tenSanPham)}">
                                                    </c:otherwise>
                                                </c:choose>
                                                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-secondary border border-light">
                                                    ${item.quantity}
                                                </span>
                                            </div>
                                            <div>
                                                <div class="fw-semibold text-white text-truncate" style="max-width: 180px; font-size: 0.9rem;">
                                                    ${fn:escapeXml(item.product.tenSanPham)}
                                                </div>
                                            </div>
                                        </div>
                                        <div class="fw-bold font-mono" style="color: #38bdf8;">
                                            <fmt:formatNumber value="${item.product.gia * item.quantity}" type="number" groupingUsed="true" /> đồng
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            
                            <!-- Khung nhập mã giảm giá / Flash Sale -->
                            <div class="p-3.5 rounded-3 mb-2 mx-3 mt-3 border border-secondary border-opacity-25" style="background: rgba(15, 23, 42, 0.75);">
                                <label class="form-label text-white fw-bold small mb-2 d-flex align-items-center justify-content-between">
                                    <span><i class="bi bi-ticket-perforated-fill text-danger me-1.5"></i>Mã Ưu Đãi / Voucher Giảm Giá</span>
                                    <span class="badge bg-success bg-opacity-20 text-success border border-success border-opacity-25" style="font-size: 0.7rem;">Chiết Khấu Liền</span>
                                </label>
                                <div class="input-group">
                                    <input type="text" class="form-control text-uppercase fw-bold font-monospace bg-dark text-white border-secondary" 
                                           name="couponCode" id="couponCodeInput" 
                                           placeholder="Nhập mã (VD: FLASH50, SALE30)" value="${param.couponCode}"
                                           onkeydown="if(event.key==='Enter'){event.preventDefault(); applyCouponCode();}">
                                    <button type="button" class="btn btn-success fw-bold px-3 d-flex align-items-center gap-1.5 shadow-sm" id="btnApplyCoupon" onclick="applyCouponCode()">
                                        <i class="bi bi-check2-circle"></i>
                                        <span>Áp Dụng</span>
                                    </button>
                                </div>
                                <div class="form-text small text-white-50 mt-1.5" style="font-size: 0.74rem;">
                                    <i class="bi bi-shield-check text-success me-1"></i>Hệ thống tự động trừ tiền chiết khấu ngay sau khi áp dụng.
                                </div>
                            </div>

                            <!-- ============================================================
                                 VIP 2026 FEATURE 4: VIP CHECKOUT LOUNGE
                                 ============================================================ -->
                            <div class="vip-lounge-card mx-3 my-3" style="padding:24px;">
                                <!-- Header badge -->
                                <div class="d-flex align-items-center gap-2 mb-3">
                                    <div style="width:36px;height:36px;border-radius:10px;background:linear-gradient(135deg,#f59e0b,#d97706);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                                        <i class="bi bi-gem text-white" style="font-size:1rem;"></i>
                                    </div>
                                    <div>
                                        <div style="font-size:0.62rem;font-weight:700;letter-spacing:2px;color:#f59e0b;text-transform:uppercase;">VIP 2026 EXCLUSIVE</div>
                                        <div style="font-size:0.88rem;font-weight:800;color:#fff;line-height:1.1;">VIP Checkout Lounge</div>
                                    </div>
                                    <div class="ms-auto d-flex gap-1">
                                        <i class="bi bi-star-fill text-warning" style="font-size:0.65rem;"></i>
                                        <i class="bi bi-star-fill text-warning" style="font-size:0.65rem;"></i>
                                        <i class="bi bi-star-fill text-warning" style="font-size:0.65rem;"></i>
                                    </div>
                                </div>

                                <!-- VIP Card -->
                                <div class="vip-member-foil-card mb-3">
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <div>
                                            <div style="font-size:0.6rem;letter-spacing:2px;color:#94a3b8;text-transform:uppercase;">Thành Viên VIP</div>
                                            <div style="font-size:1.05rem;font-weight:800;color:#fff;" id="vipCardName">
                                                <c:choose>
                                                    <c:when test="${not empty sessionScope.user.hoTen}">${fn:escapeXml(sessionScope.user.hoTen)}</c:when>
                                                    <c:otherwise>Quý Khách VIP</c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                        <div style="width:40px;height:40px;border-radius:10px;background:linear-gradient(135deg,#f59e0b,#d97706);display:flex;align-items:center;justify-content:center;">
                                            <i class="bi bi-award-fill text-white fs-5"></i>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center mt-2">
                                        <div style="font-size:0.75rem;color:#64748b;letter-spacing:3px;">•••• •••• ••••</div>
                                        <div style="font-size:0.65rem;color:#f59e0b;font-weight:700;letter-spacing:1px;">PLATINUM</div>
                                    </div>
                                </div>

                                <!-- Gift Selection -->
                                <div style="font-size:0.72rem;font-weight:700;color:#94a3b8;text-transform:uppercase;letter-spacing:1px;margin-bottom:8px;">
                                    <i class="bi bi-gift-fill text-warning me-1"></i>Chọn quà kèm đơn:
                                </div>
                                <div class="vip-gift-selector" style="grid-template-columns: 1fr 1fr;">
                                    <div class="vip-gift-item selected" id="giftWrap" onclick="toggleGift('giftWrap')">
                                        <i class="bi bi-box-seam" style="color:#f59e0b;font-size:1.2rem;flex-shrink:0;"></i>
                                        <div>
                                            <div style="font-size:0.78rem;font-weight:700;color:#fff;">Hộp quà cao cấp</div>
                                            <div style="font-size:0.65rem;color:#64748b;">Đóng gói premium</div>
                                        </div>
                                    </div>
                                    <div class="vip-gift-item" id="giftCard" onclick="toggleGift('giftCard')">
                                        <i class="bi bi-envelope-heart" style="color:#a78bfa;font-size:1.2rem;flex-shrink:0;"></i>
                                        <div>
                                            <div style="font-size:0.78rem;font-weight:700;color:#fff;">Thiệp chúc mừng</div>
                                            <div style="font-size:0.65rem;color:#64748b;">Kèm lời nhắn</div>
                                        </div>
                                    </div>
                                    <div class="vip-gift-item" id="giftString" onclick="toggleGift('giftString')">
                                        <i class="bi bi-tools" style="color:#10b981;font-size:1.2rem;flex-shrink:0;"></i>
                                        <div>
                                            <div style="font-size:0.78rem;font-weight:700;color:#fff;">Căng cước miễn phí</div>
                                            <div style="font-size:0.65rem;color:#64748b;">24h sau nhận hàng</div>
                                        </div>
                                    </div>
                                    <div class="vip-gift-item" id="giftInsure" onclick="toggleGift('giftInsure')">
                                        <i class="bi bi-shield-fill-check" style="color:#38bdf8;font-size:1.2rem;flex-shrink:0;"></i>
                                        <div>
                                            <div style="font-size:0.78rem;font-weight:700;color:#fff;">Bảo hành VIP 1 năm</div>
                                            <div style="font-size:0.65rem;color:#64748b;">Đổi mới 30 ngày</div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Trust badges -->
                                <div class="d-flex justify-content-between mt-3 pt-2" style="border-top: 1px solid rgba(255,255,255,0.07);">
                                    <div class="text-center">
                                        <i class="bi bi-shield-lock-fill" style="color:#10b981;font-size:1rem;display:block;"></i>
                                        <span style="font-size:0.6rem;color:#64748b;display:block;margin-top:2px;">Bảo mật SSL</span>
                                    </div>
                                    <div class="text-center">
                                        <i class="bi bi-truck" style="color:#38bdf8;font-size:1rem;display:block;"></i>
                                        <span style="font-size:0.6rem;color:#64748b;display:block;margin-top:2px;">Giao hàng nhanh</span>
                                    </div>
                                    <div class="text-center">
                                        <i class="bi bi-arrow-repeat" style="color:#a78bfa;font-size:1rem;display:block;"></i>
                                        <span style="font-size:0.6rem;color:#64748b;display:block;margin-top:2px;">Đổi trả 30 ngày</span>
                                    </div>
                                    <div class="text-center">
                                        <i class="bi bi-headset" style="color:#f59e0b;font-size:1rem;display:block;"></i>
                                        <span style="font-size:0.6rem;color:#64748b;display:block;margin-top:2px;">Hỗ trợ 24/7</span>
                                    </div>
                                </div>
                            </div>

                            <!-- Tổng tiền -->
                            <div class="p-4 bg-dark text-white border border-secondary border-opacity-25 rounded-bottom-4">
                                <div class="d-flex justify-content-between mb-2 small text-white-50">
                                    <span>Tạm tính (<span id="checkoutItemCount">${fn:length(sessionScope.cart)}</span> sản phẩm):</span>
                                    <span class="fw-semibold text-white font-mono" id="checkoutSubtotalDisplay">${sessionScope.totalCartPriceFormatted}</span>
                                </div>
                                <div class="d-flex justify-content-between mb-2 small text-white-50">
                                    <span>Phí vận chuyển:</span>
                                    <span class="fw-semibold text-success font-mono">Miễn phí</span>
                                </div>
                                <!-- Dòng Giảm Giá Voucher (hiển thị khi áp dụng mã thành công) -->
                                <div id="checkoutDiscountRow" class="d-flex justify-content-between mb-2 small" style="display: none !important; color: #34d399;">
                                    <span class="d-flex align-items-center gap-1">
                                        <i class="bi bi-tag-fill text-warning"></i>
                                        <span>Chiết khấu mã <strong id="appliedCodeDisplay" class="font-mono text-uppercase text-warning"></strong> (<span id="discountPercentDisplay">0</span>%):</span>
                                    </span>
                                    <span class="fw-bold font-mono" id="discountAmountDisplay">-0 đồng</span>
                                </div>
                                <hr class="border-secondary opacity-25 my-3">
                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <span class="fw-bold text-white fs-6">TỔNG CỘNG:</span>
                                    <span class="fw-black fs-2 text-emerald font-mono" id="checkoutGrandTotalDisplay" style="white-space: nowrap; color: #10b981;">${sessionScope.totalCartPriceFormatted}</span>
                                </div>
                                
                                <button type="submit" class="btn-metallic-checkout w-100">
                                    <i class="bi bi-gem"></i>
                                    <span>Xác Nhận Đặt Hàng VIP</span>
                                    <i class="bi bi-arrow-right-circle-fill"></i>
                                </button>
                            </div>

                        </div>
                    </div>
                </div>

            </div>
        </form>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Toast Component -->
    <div class="copy-toast" id="copyToast">
        <i class="bi bi-check-circle-fill text-success fs-5"></i>
        <span id="toastMsg" class="fw-medium"></span>
    </div>

    <!-- Toast Thông Báo Voucher 5 Giây Thông Minh -->
    <div id="couponToast5s" class="coupon-toast-5s" style="display: none;">
        <div class="d-flex align-items-start justify-content-between gap-3">
            <div class="d-flex align-items-start gap-2.5">
                <div style="width: 38px; height: 38px; border-radius: 10px; background: rgba(16, 185, 129, 0.2); color: #10b981; display: flex; align-items: center; justify-content: center; font-size: 1.25rem; flex-shrink: 0; border: 1px solid rgba(16,185,129,0.35);">
                    <i class="bi bi-tag-fill"></i>
                </div>
                <div>
                    <div class="fw-bold text-white fs-6 mb-1" id="couponToastTitle">Áp Dụng Mã Thành Công! (5 giây)</div>
                    <div class="text-white-50 small" id="couponToastBody" style="line-height: 1.45;"></div>
                </div>
            </div>
            <button type="button" class="btn-close-toast" onclick="hideCouponToast5s()" aria-label="Đóng">&times;</button>
        </div>
        <div class="toast-progress-bar">
            <div class="toast-progress-fill" id="couponToastProgress"></div>
        </div>
    </div>

    <script>
        // XỬ LÝ ÁP DỤNG MÃ KHUYẾN MÃI VOUCHER VỚI THÔNG BÁO 5 GIÂY & CÔNG THỨC: tiền gốc * (1 - số %)
        let couponToastTimer = null;
        function showCouponToast5s(title, message, isSuccess = true) {
            const toast = document.getElementById('couponToast5s');
            const titleEl = document.getElementById('couponToastTitle');
            const bodyEl = document.getElementById('couponToastBody');
            const fill = document.getElementById('couponToastProgress');
            if (!toast) return;

            if (couponToastTimer) clearTimeout(couponToastTimer);

            if (titleEl) titleEl.innerHTML = title;
            if (bodyEl) bodyEl.innerHTML = message;

            toast.style.display = 'block';

            if (fill) {
                fill.style.animation = 'none';
                fill.offsetHeight; // trigger reflow
                fill.style.animation = 'toastCountdown 5s linear forwards';
            }

            // Đúng 5 giây (5000ms) sẽ tự động đóng thông báo
            couponToastTimer = setTimeout(() => {
                hideCouponToast5s();
            }, 5000);
        }

        function hideCouponToast5s() {
            const toast = document.getElementById('couponToast5s');
            if (toast) {
                toast.style.animation = 'slideOutToast 0.3s cubic-bezier(0.16, 1, 0.3, 1) forwards';
                setTimeout(() => {
                    toast.style.display = 'none';
                    toast.style.animation = '';
                }, 300);
            }
        }

        function applyCouponCode() {
            const input = document.getElementById('couponCodeInput');
            if (!input) return;
            const rawCode = input.value.trim().toUpperCase();
            if (!rawCode) {
                showCouponToast5s('⚠️ Thông Báo Voucher', 'Vui lòng nhập mã khuyến mãi để nhận ưu đãi!', false);
                input.focus();
                return;
            }

            // 1. Lấy tiền gốc giỏ hàng (subtotal)
            let subtotal = 0;
            const subtotalEl = document.getElementById('checkoutSubtotalDisplay');
            if (subtotalEl) {
                subtotal = parseInt(subtotalEl.innerText.replace(/[^\d]/g, ''), 10);
            }
            if (!subtotal || isNaN(subtotal) || subtotal <= 0) {
                subtotal = <c:out value="${sessionScope.totalCartPrice != null ? sessionScope.totalCartPrice : 0}"/>;
            }
            if (!subtotal || isNaN(subtotal) || subtotal <= 0) {
                subtotal = 3300000; // Giá trị dự phòng
            }

            // 2. Xác định số % giảm giá
            let percent = 0;
            // Kiểm tra mã Flash Sale Admin từ localStorage
            const flashActive = localStorage.getItem('flash_sale_active') === 'true';
            const flashVoucher = localStorage.getItem('flash_sale_voucher');
            const flashPercent = parseInt(localStorage.getItem('flash_sale_percent'), 10);

            if (flashActive && flashVoucher && rawCode === flashVoucher.toUpperCase() && !isNaN(flashPercent) && flashPercent > 0) {
                percent = flashPercent;
            } else {
                // Parse số trong mã (VD: FLASH50 -> 50%, SALE30 -> 30%, VIP20 -> 20%)
                const match = rawCode.match(/\d+/);
                if (match) {
                    percent = parseInt(match[0], 10);
                    if (percent > 90) percent = 90;
                    if (percent < 5) percent = 5;
                } else if (rawCode === 'FREESHIP' || rawCode === 'VIP' || rawCode === 'BADMINTON') {
                    percent = 15;
                } else if (rawCode === 'CYBER' || rawCode === 'ADMIN' || rawCode === 'SUMMER') {
                    percent = 20;
                } else {
                    percent = 10;
                }
            }

            // 3. CÔNG THỨC: tiền gốc * (1 - số %)
            const ratio = 1 - (percent / 100);
            const newGrandTotal = Math.round(subtotal * ratio);
            const discountAmount = subtotal - newGrandTotal;

            const formatVN = (num) => new Intl.NumberFormat('vi-VN').format(num) + ' đồng';

            // 4. Trừ thẳng vào tổng giỏ hàng & Cập nhật UI
            const discountRow = document.getElementById('checkoutDiscountRow');
            const appliedCodeDisplay = document.getElementById('appliedCodeDisplay');
            const discountPercentDisplay = document.getElementById('discountPercentDisplay');
            const discountAmountDisplay = document.getElementById('discountAmountDisplay');
            const grandTotalDisplay = document.getElementById('checkoutGrandTotalDisplay');

            if (discountRow) discountRow.style.setProperty('display', 'flex', 'important');
            if (appliedCodeDisplay) appliedCodeDisplay.innerText = rawCode;
            if (discountPercentDisplay) discountPercentDisplay.innerText = percent;
            if (discountAmountDisplay) discountAmountDisplay.innerText = '-' + formatVN(discountAmount);
            if (grandTotalDisplay) {
                grandTotalDisplay.innerText = formatVN(newGrandTotal);
                grandTotalDisplay.style.color = '#10b981';
            }

            // Lưu vào hidden inputs để backend nhận nếu submit form
            let hiddenDiscount = document.getElementById('hiddenDiscountPercent');
            if (!hiddenDiscount) {
                hiddenDiscount = document.createElement('input');
                hiddenDiscount.type = 'hidden';
                hiddenDiscount.id = 'hiddenDiscountPercent';
                hiddenDiscount.name = 'discountPercent';
                document.getElementById('checkoutForm')?.appendChild(hiddenDiscount);
            }
            hiddenDiscount.value = percent;

            let hiddenAmount = document.getElementById('hiddenDiscountAmount');
            if (!hiddenAmount) {
                hiddenAmount = document.createElement('input');
                hiddenAmount.type = 'hidden';
                hiddenAmount.id = 'hiddenDiscountAmount';
                hiddenAmount.name = 'discountAmount';
                document.getElementById('checkoutForm')?.appendChild(hiddenAmount);
            }
            hiddenAmount.value = discountAmount;

            // Đồng bộ sessionStorage
            sessionStorage.setItem('badminton_applied_coupon', JSON.stringify({
                code: rawCode,
                percent: percent,
                discountAmount: discountAmount,
                newGrandTotal: newGrandTotal
            }));

            // 5. HIỂN THỊ THÔNG BÁO ĐÚNG 5 GIÂY
            showCouponToast5s(
                '🎉 Áp Dụng Mã Ưu Đãi Thành Công! (5 giây)',
                'Mã <strong>' + rawCode + '</strong> đã kích hoạt: Chiết khấu <strong>' + percent + '%</strong> (-' + formatVN(discountAmount) + ').<br>Tổng thanh toán mới đã trừ thẳng: <strong class="text-success">' + formatVN(newGrandTotal) + '</strong>'
            );
        }

        // Tự động khôi phục mã ưu đãi nếu trước đó đã áp dụng
        document.addEventListener('DOMContentLoaded', function() {
            try {
                const saved = sessionStorage.getItem('badminton_applied_coupon');
                if (saved) {
                    const data = JSON.parse(saved);
                    const input = document.getElementById('couponCodeInput');
                    if (input && data.code) {
                        input.value = data.code;
                        applyCouponCode();
                    }
                }
            } catch(e) {}
        });

        // Cấu hình ngân hàng (dành cho ghi chú hoặc hiển thị nếu cần)
        const BANK_ID = 'MB';
        const ACCOUNT_NO = '0914340309';

        // Đổi phương thức thanh toán UI
        function selectPayment(method) {
            const bankingBox = document.getElementById('bankingBox');
            const bankingLabel = document.getElementById('bankingLabel');
            const codLabel = document.getElementById('codLabel');

            if (method === 'BANKING') {
                document.getElementById('radioBanking').checked = true;
                bankingBox.classList.add('open');
                bankingLabel.classList.add('selected');
                codLabel.classList.remove('selected');
            } else {
                document.getElementById('radioBanking').checked = false;
                bankingBox.classList.remove('open');
                bankingLabel.classList.remove('selected');
                codLabel.classList.add('selected');
                document.querySelector('input[value="COD"]').checked = true;
            }
        }

        // Copy Clipboard
        function copyText(text, message) {
            if (!text) return;
            navigator.clipboard.writeText(text).then(() => showToast(message)).catch(() => {
                const el = document.createElement('textarea');
                el.value = text;
                document.body.appendChild(el);
                el.select();
                document.execCommand('copy');
                document.body.removeChild(el);
                showToast(message);
            });
        }

        // Hiển thị Toast mượt mà
        function showToast(msg) {
            const toast = document.getElementById('copyToast');
            document.getElementById('toastMsg').innerText = msg;
            toast.classList.add('show');
            setTimeout(() => toast.classList.remove('show'), 5000);
        }

        // Form Validate
        function validateCheckout() {
            const phone = document.getElementById('phone').value.trim();
            if (!/^0\d{9,10}$/.test(phone)) {
                showToast('⚠️ Vui lòng nhập số điện thoại hợp lệ (10-11 số bắt đầu bằng 0).');
                document.getElementById('phone').focus();
                return false;
            }
            const addr = document.getElementById('checkoutFullAddress').value.trim();
            if (!addr) {
                showToast('⚠️ Vui lòng chọn đầy đủ Tỉnh/Thành, Phường/Xã và nhập địa chỉ!');
                return false;
            }
            return true;
        }
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/vietnam-address.js"></script>
    <script>
        (function() {
            function initCheckoutAddress() {
                if (window.VietnamAddress) {
                    window.contextPath = '${pageContext.request.contextPath}';
                    var initAddr = document.getElementById('checkoutFullAddress') ? document.getElementById('checkoutFullAddress').value : '<c:out value="${sessionScope.user.diaChi}" escapeXml="false"/>';
                    VietnamAddress.init({
                        provinceSelect: 'checkoutProvince',
                        districtSelect: 'checkoutDistrict',
                        wardSelect: 'checkoutWard',
                        detailInput: 'checkoutDetailAddress',
                        fullAddressInput: 'checkoutFullAddress',
                        initialFullAddress: initAddr
                    });
                }
            }
            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', initCheckoutAddress);
            } else {
                initCheckoutAddress();
            }
        })();
    </script>
    <script>
        // VIP Checkout Lounge - Gift toggle interaction
        function toggleGift(id) {
            const el = document.getElementById(id);
            if (el) el.classList.toggle('selected');
        }
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>