<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch Sử Thanh Toán - Badminton Shop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    
    <style>
        :root {
            --primary-color: #059669;
            --primary-hover: #047857;
            --primary-light: #d1fae5;
            --accent-gradient: linear-gradient(135deg, #059669 0%, #047857 100%);
            --surface-color: #ffffff;
            --bg-app: #f8fafc;
            --border-color: #e2e8f0;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --card-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.01);
        }

        body { 
            font-family: 'Inter', system-ui, sans-serif; 
            color: var(--text-main); 
            background-color: var(--bg-app); 
            background-image: radial-gradient(circle at top right, #eef2ff, transparent 40%);
            letter-spacing: -0.01em; 
            line-height: 1.5;
        }

        @keyframes fadeIn { 
            from { opacity: 0; transform: translateY(10px); } 
            to { opacity: 1; transform: translateY(0); } 
        }
        .animate-fade-in { animation: fadeIn 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards; }
        
        .card { 
            border-radius: 1.25rem !important; 
            box-shadow: var(--card-shadow) !important; 
            border: none !important; 
            background: var(--surface-color); 
            transition: all 0.3s ease; 
        }
        .card-header { 
            background-color: var(--surface-color) !important; 
            border-bottom: 1px solid #f1f5f9 !important; 
            border-top-left-radius: 1.25rem !important; 
            border-top-right-radius: 1.25rem !important; 
            padding: 1.5rem !important; 
        }
        
        .account-sidebar .list-group-item { 
            border: none; 
            padding: 0.9rem 1.25rem; 
            margin-bottom: 0.4rem; 
            border-radius: 1rem !important; 
            font-weight: 500; 
            color: var(--text-muted); 
            transition: all 0.2s ease; 
        }
        .account-sidebar .list-group-item:hover { 
            background-color: var(--primary-light); 
            color: var(--primary-color); 
            transform: translateX(4px); 
        }
        .account-sidebar .list-group-item.active { 
            background: var(--accent-gradient); 
            color: white; 
            box-shadow: 0 8px 20px -4px rgba(5, 150, 105, 0.35); 
        }
        
        .stat-card { 
            background: rgba(15, 23, 42, 0.95); 
            border: 1px solid #f1f5f9; 
            border-radius: 1.25rem; 
            padding: 1.25rem 1.5rem; 
            display: flex; 
            align-items: center; 
            gap: 1.25rem; 
            transition: all 0.25s ease; 
            box-shadow: var(--card-shadow); 
            height: 100%; 
        }
        .stat-card:hover { 
            transform: translateY(-3px); 
            box-shadow: 0 15px 30px -5px rgba(5, 150, 105, 0.15); 
            border-color: #a7f3d0; 
        }
        .stat-icon { 
            width: 48px; 
            height: 48px; 
            border-radius: 1rem; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            font-size: 1.4rem; 
            flex-shrink: 0; 
        }
        
        .table { vertical-align: middle; white-space: nowrap; }
        .table thead th { 
            background-color: #060911; 
            text-transform: uppercase; 
            font-size: 0.72rem; 
            letter-spacing: 0.05em; 
            color: var(--text-muted); 
            border-bottom: 1px solid var(--border-color); 
            padding: 1rem 1.1rem; 
            font-weight: 700; 
        }
        .table tbody tr { transition: all 0.2s ease; }
        .table tbody tr:hover { background-color: rgba(79, 70, 229, 0.02); }
        .table td { padding: 1.1rem; border-color: #f1f5f9; font-size: 0.88rem; }
        
        .btn { border-radius: 0.75rem !important; font-weight: 600; transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1); }
        .btn-outline-primary { border-color: #cbd5e1; color: var(--text-main); background: transparent; }
        .btn-outline-primary:hover { background: var(--accent-gradient); border-color: transparent; color: white; box-shadow: 0 6px 15px -3px rgba(79, 70, 229, 0.3); transform: translateY(-2px); }
        
        /* Cố định nhóm nút thao tác tuyệt đối nằm trên 1 dòng ngang, chống rớt chữ */
        .action-btns {
            display: inline-flex;
            gap: 0.4rem;
            align-items: center;
        }
        .action-btns .btn {
            font-size: 0.8rem;
            padding: 0.4rem 0.8rem;
            white-space: nowrap;
            line-height: 1.2;
        }

        .badge { font-weight: 600; letter-spacing: 0.01em; padding: 0.5em 1em; border-radius: 50rem !important; }
        .method-badge { display: inline-flex; align-items: center; gap: 0.4rem; font-size: 0.78rem; font-weight: 600; padding: 0.45em 1em; border-radius: 50rem; }
        .method-banking { background: #d1fae5; color: #047857; border: 1px solid #a7f3d0; }
        .method-cod      { background: rgba(245, 158, 11, 0.12); color: #b45309; border: 1px solid #fde68a; }
        .status-paid    { background: #f0fdf4; color: #15803d; border: 1px solid #bbf7d0; }
        .status-pending { background: rgba(245, 158, 11, 0.12); color: #b45309; border: 1px solid #fde68a; }
        .status-failed  { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; }
        .status-other   { background: #060911; color: #475569; border: 1px solid #e2e8f0; }
        
        .filter-chip { 
            font-size: 0.825rem; 
            padding: 0.35rem 0.9rem; 
            border-radius: 50rem; 
            border: 1px solid var(--border-color); 
            background: rgba(15, 23, 42, 0.95); 
            color: var(--text-muted); 
            cursor: pointer; 
            transition: all 0.2s; 
            font-weight: 500;
        }
        .filter-chip:hover, .filter-chip.active { 
            background: var(--primary-color); 
            color: #fff; 
            border-color: var(--primary-color); 
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }

        .search-box { 
            background: #060911; 
            border-radius: 50rem; 
            padding: 0.35rem 1rem; 
            border: 1px solid var(--border-color); 
            transition: all 0.25s ease; 
        }
        .search-box:focus-within { 
            background: rgba(15, 23, 42, 0.95); 
            border-color: var(--primary-color); 
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1); 
        }
        .search-box input { background: transparent !important; border: none !important; box-shadow: none !important; font-size: 0.85rem; color: var(--text-main); }
        
        .date-filter-wrapper input { font-size: 0.825rem; border-radius: 0.75rem; border-color: var(--border-color); padding: 0.35rem 0.75rem; }
        .pagination .page-item .page-link { border-radius: 0.75rem; margin: 0 3px; border: 1px solid var(--border-color); color: var(--text-main); font-weight: 500; }
        .pagination .page-item.active .page-link { background: var(--accent-gradient); border-color: transparent; color: white; box-shadow: 0 4px 12px rgba(79, 70, 229, 0.25); }

        #copyToast {
            position: fixed; bottom: 25px; right: 25px; z-index: 1080;
            background: #1e293b; color: #fff; padding: 10px 20px; border-radius: 0.75rem;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2); display: none; font-size: 0.875rem;
        }

        /* Reactive Dismiss Transition (Phần 3) */
        .row-approved-flash {
            background-color: rgba(6, 78, 59, 0.45) !important;
            border-color: #34d399 !important;
            transition: background-color 0.4s ease, border-color 0.4s ease;
        }
        .row-approved-flash td {
            background-color: rgba(6, 78, 59, 0.45) !important;
        }
        .row-dismiss-active {
            opacity: 0 !important;
            transform: translateX(35px) !important;
            max-height: 0 !important;
            padding-top: 0 !important;
            padding-bottom: 0 !important;
            margin: 0 !important;
            overflow: hidden !important;
            transition: all 0.5s cubic-bezier(0.4, 0, 0.2, 1) !important;
        }

        /* Counter bump animation */
        @keyframes countBump {
            0% { transform: scale(1); }
            50% { transform: scale(1.18); color: #34d399; }
            100% { transform: scale(1); }
        }
        .animate-bump {
            animation: countBump 0.5s cubic-bezier(0.4, 0, 0.2, 1);
        }

        /* Modern Empty State */
        .empty-payment-card {
            background: rgba(15, 23, 42, 0.75);
            border: 2px dashed rgba(52, 211, 153, 0.35);
            border-radius: 1.5rem;
            padding: 3.5rem 2rem;
            text-align: center;
            box-shadow: 0 4px 20px -2px rgba(0, 0, 0, 0.2);
            margin: 1.5rem;
            transition: all 0.3s ease;
        }
        .btn-approve-pay {
            border-color: #10b981;
            color: #34d399;
            font-size: 0.78rem;
            padding: 0.35rem 0.75rem;
            border-radius: 0.65rem !important;
            background: rgba(6, 78, 59, 0.3);
        }
        .btn-approve-pay:hover {
            background: #10b981;
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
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
                <li class="breadcrumb-item active fw-semibold" style="color: var(--primary-color);" aria-current="page">Lịch sử thanh toán</li>
            </ol>
        </nav>

        <div class="row g-4 animate-fade-in">
            <!-- Sidebar tài khoản -->
            <div class="col-lg-4 col-xl-3 col-xxl-3">
                <jsp:include page="/views/layout/account_sidebar_v2.jsp" />
            </div>

            <!-- Nội dung chính -->
            <div class="col-lg-8 col-xl-9 col-xxl-9">
                <!-- Thống kê -->
                <c:if test="${not empty payments}">
                    <div class="row g-3 mb-4">
                        <div class="col-md-4">
                            <div class="stat-card">
                                <div class="stat-icon bg-primary bg-opacity-10 text-primary"><i class="bi bi-wallet2"></i></div>
                                <div>
                                    <span class="text-muted d-block small fw-medium">Tổng tiền đã thanh toán</span>
                                    <h5 class="fw-bold mb-0 text-dark" id="totalPaidAmount">0 đồng</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="stat-card">
                                <div class="stat-icon bg-success bg-opacity-10 text-success"><i class="bi bi-check2-all"></i></div>
                                <div>
                                    <span class="text-muted d-block small fw-medium">Giao dịch thành công</span>
                                    <h5 class="fw-bold mb-0 text-success" id="successCount">0</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="stat-card">
                                <div class="stat-icon bg-warning bg-opacity-10 text-warning"><i class="bi bi-shield-fill-check"></i></div>
                                <div>
                                    <span class="text-muted d-block small fw-medium">Hệ thống bảo mật</span>
                                    <h6 class="fw-bold mb-0 text-dark mt-1">Đã bảo mật 100%</h6>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:if>

                <div class="card border-0 overflow-hidden">
                    <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-3">
                        <div>
                            <h4 class="mb-1 fw-bold text-dark"><i class="bi bi-credit-card-2-front me-2 text-primary"></i>Lịch Sử Thanh Toán</h4>
                            <p class="text-muted mb-0" style="font-size:0.875rem;">Quản lý toàn bộ giao dịch và trạng thái dòng tiền của bạn</p>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <button type="button" id="exportCsvBtn" class="btn btn-outline-primary btn-sm px-3 py-2 d-flex align-items-center gap-1" title="Xuất dữ liệu Excel">
                                <i class="bi bi-file-earmark-excel"></i> <span class="d-none d-sm-inline">Xuất Excel</span>
                            </button>
                            <button onclick="window.print()" class="btn btn-outline-primary btn-sm px-3 py-2 d-flex align-items-center gap-1" title="In trang">
                                <i class="bi bi-printer"></i> <span class="d-none d-sm-inline">In báo cáo</span>
                            </button>
                            <div class="search-box d-flex align-items-center" style="width:200px;">
                                <i class="bi bi-search text-muted me-2"></i>
                                <input type="text" id="paymentSearchInput" class="form-control" placeholder="Tìm kiếm...">
                            </div>
                        </div>
                    </div>

                    <!-- Bộ lọc -->
                    <c:if test="${not empty payments}">
                        <div class="px-4 pt-3 pb-3 bg-dark text-white border border-secondary border-opacity-25 border-bottom filter-container d-flex flex-wrap justify-content-between align-items-center gap-3">
                            <div class="d-flex flex-wrap gap-2 align-items-center">
                                <span class="text-muted fw-semibold small me-1">Bộ lọc:</span>
                                <button type="button" class="filter-chip active" data-filter="all">Tất cả <span class="badge bg-secondary rounded-pill ms-1" id="filterCountAll" style="font-size: 0.68rem; padding: 0.2em 0.6em;">0</span></button>
                                <button type="button" class="filter-chip" data-filter="Da thanh toán">Đã thanh toán <span class="badge bg-success rounded-pill ms-1" id="filterCountPaid" style="font-size: 0.68rem; padding: 0.2em 0.6em;">0</span></button>
                                <button type="button" class="filter-chip" data-filter="Cho xac nhan">Chờ xác nhận <span class="badge bg-warning text-dark rounded-pill ms-1" id="filterCountPending" style="font-size: 0.68rem; padding: 0.2em 0.6em;">0</span></button>
                                <button type="button" class="filter-chip" data-filter="BANKING">Chuyển khoản <span class="badge bg-info text-dark rounded-pill ms-1" id="filterCountBanking" style="font-size: 0.68rem; padding: 0.2em 0.6em;">0</span></button>
                                <button type="button" class="filter-chip" data-filter="COD">COD <span class="badge bg-secondary rounded-pill ms-1" id="filterCountCod" style="font-size: 0.68rem; padding: 0.2em 0.6em;">0</span></button>
                            </div>
                            <div class="date-filter-wrapper d-flex align-items-center gap-2">
                                <input type="date" id="filterDateFrom" class="form-control form-control-sm" title="Từ ngày">
                                <span class="text-muted">-</span>
                                <input type="date" id="filterDateTo" class="form-control form-control-sm" title="Đến ngày">
                            </div>
                        </div>
                    </c:if>

                    <div class="card-body p-0">
                        <c:if test="${empty payments}">
                            <div class="text-center py-5 my-4">
                                <div class="mb-3 text-muted opacity-50" style="font-size:4rem;"><i class="bi bi-receipt"></i></div>
                                <h5 class="fw-bold mb-2 text-dark">Chưa có giao dịch thanh toán nào</h5>
                                <p class="text-muted mb-4" style="font-size:0.9rem;">Hãy mua sắm và trải nghiệm dịch vụ của chúng tôi ngay hôm nay!</p>
                                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary px-4 py-2.5 fw-semibold shadow-sm" style="background:var(--accent-gradient);border:none;"><i class="bi bi-bag-plus me-2"></i>Khám Phá Ngay</a>
                            </div>
                        </c:if>

                        <c:if test="${not empty payments}">
                            <div class="table-responsive" id="paymentTableWrap">
                                <table class="table mb-0" id="paymentTable">
                                    <thead>
                                        <tr>
                                            <th class="ps-4">Mã GD</th>
                                            <th>Đơn Hàng</th>
                                            <th>Phương Thức</th>
                                            <th class="text-end">Số Tiền</th>
                                            <th class="text-center">Trạng Thái</th>
                                            <th>Thời Gian</th>
                                            <th class="pe-4 text-end">Thao Tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="p" items="${payments}">
                                        <tr class="payment-row" data-status="${p.trangThai}" data-method="${p.phuongThucThanhToan}" data-date="<fmt:formatDate value="${p.thoiGianThanhToan}" pattern="yyyy-MM-dd"/>" data-raw-amount="${p.tongTien}">
                                            <td class="ps-4">
                                                <div class="fw-bold font-monospace text-dark payment-id" style="cursor:pointer;" onclick="copyToClipboard('#TT-${p.maThanhToan}')" title="Click để copy mã">
                                                    #TT-${p.maThanhToan} <i class="bi bi-clipboard text-muted ms-1" style="font-size:0.75rem;"></i>
                                                </div>
                                                <c:if test="${not empty p.maGiaoDich}"><div class="text-muted small" style="font-size:0.72rem;">Ref: <span class="font-monospace">${p.maGiaoDich}</span></div></c:if>
                                            </td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/order-detail?id=${p.maDonHang}" class="fw-semibold text-decoration-none text-primary"><i class="bi bi-box-seam me-1" style="font-size:0.8rem;"></i>#${p.maDonHang}</a>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${p.phuongThucThanhToan == 'Chuyen khoan' || p.phuongThucThanhToan == 'BANKING' || p.phuongThucThanhToan == 'QR'}">
                                                        <span class="method-badge method-banking"><i class="bi bi-qr-code-scan"></i> Chuyển khoản QR</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="method-badge method-cod"><i class="bi bi-truck"></i> COD (Khi nhận)</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end fw-bold text-danger">
                                                <fmt:formatNumber value="${p.tongTien}" type="number" groupingUsed="true"/> đồng
                                            </td>
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${p.trangThai == 'Da thanh toán'}"><span class="badge method-badge status-paid"><i class="bi bi-check-circle-fill"></i> Đã thanh toán</span></c:when>
                                                    <c:when test="${p.trangThai == 'Cho xac nhan'}"><span class="badge method-badge status-pending"><i class="bi bi-clock-history"></i> Chờ xác nhận</span></c:when>
                                                    <c:when test="${p.trangThai == 'Tu choi'}"><span class="badge method-badge status-failed"><i class="bi bi-x-circle-fill"></i> Từ chối</span></c:when>
                                                    <c:otherwise><span class="badge method-badge status-other"><i class="bi bi-circle-fill" style="font-size:0.5rem;"></i> ${p.trangThai}</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <div class="fw-semibold text-dark" style="font-size:0.85rem;"><fmt:formatDate value="${p.thoiGianThanhToan}" pattern="dd/MM/yyyy"/></div>
                                                <div class="text-muted" style="font-size:0.75rem;"><fmt:formatDate value="${p.thoiGianThanhToan}" pattern="HH:mm"/></div>
                                            </td>
                                            <td class="pe-4 text-end">
                                                <!-- Nhóm nút thao tác tối ưu thẳng hàng, chữ "đồng" và "Chi tiết" hoàn hảo -->
                                                <div class="action-btns">
                                                    <button type="button" class="btn btn-outline-success btn-approve-pay" 
                                                            onclick="dismissApprovedPayment(this.closest('tr'))" 
                                                            title="Duyệt giao dịch tức thì (Admin / Kiểm thử)">
                                                        <i class="bi bi-check2-circle"></i> <span>Duyệt</span>
                                                    </button>
                                                    <button type="button" class="btn btn-outline-primary quick-view-btn" 
                                                            data-id="#TT-${p.maThanhToan}" 
                                                            data-order="${p.maDonHang}" 
                                                            data-amount="<fmt:formatNumber value="${p.tongTien}" type="number" groupingUsed="true"/> đồng"
                                                            data-status="${p.trangThai}"
                                                            data-method="${p.phuongThucThanhToan}"
                                                            data-time="<fmt:formatDate value="${p.thoiGianThanhToan}" pattern="dd/MM/yyyy HH:mm"/>"
                                                            title="Xem nhanh">
                                                        <i class="bi bi-eye"></i>
                                                    </button>
                                                    <a href="${pageContext.request.contextPath}/order-detail?id=${p.maDonHang}" class="btn btn-outline-primary" title="Chi tiết đơn hàng">
                                                        Chi tiết <i class="bi bi-chevron-right ms-1" style="font-size:0.7rem;"></i>
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>

                            <!-- Khung Empty State Chuẩn Hiện Đại Khi Danh Sách Về 0 Dòng (Phần 3) -->
                            <div id="emptyPaymentState" class="empty-payment-card" style="display: none;">
                                <div class="mb-3 mx-auto d-flex align-items-center justify-content-center" 
                                     style="width: 76px; height: 76px; border-radius: 50%; background: rgba(6, 78, 59, 0.4); color: #34d399; font-size: 2.2rem; border: 1px solid rgba(52, 211, 153, 0.35); box-shadow: 0 4px 15px rgba(16, 185, 129, 0.15);">
                                    <i class="bi bi-wallet2"></i>
                                </div>
                                <h5 class="fw-bold text-white mb-2">Không có giao dịch nào cần xử lý</h5>
                                <p class="text-cyber-body mb-4 small" style="max-width: 440px; margin: 0 auto; line-height: 1.6; color: #94a3b8;">
                                    Tất cả các khoản thanh toán đã được Admin đối soát và phê duyệt hoàn tất.
                                </p>
                                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary px-4 py-2.5 fw-semibold shadow-sm rounded-xl" style="background: var(--accent-gradient); border: none;">
                                    <i class="bi bi-cart-plus me-1.5"></i> Tiếp Tục Mua Sắm
                                </a>
                            </div>

                            <!-- Trạng thái không tìm thấy -->
                            <div id="noPaymentResult" class="text-center py-5 my-3" style="display:none;">
                                <div class="mb-2 text-muted opacity-50" style="font-size:3rem;"><i class="bi bi-search"></i></div>
                                <h6 class="fw-bold text-dark">Không tìm thấy giao dịch phù hợp</h6>
                                <p class="text-muted mb-3" style="font-size:0.85rem;">Vui lòng thử thay đổi từ khóa hoặc bộ lọc thời gian.</p>
                                <button type="button" id="resetPaymentSearch" class="btn btn-sm btn-outline-primary px-3">Xóa bộ lọc</button>
                            </div>

                            <!-- Phân trang -->
                            <div class="px-4 py-3 bg-dark text-white border border-secondary border-opacity-25 border-top d-flex flex-wrap justify-content-between align-items-center pagination-container">
                                <span class="text-muted small" id="paginationInfo">Hiển thị giao dịch</span>
                                <nav aria-label="Page navigation">
                                    <ul class="pagination pagination-sm mb-0" id="tablePagination"></ul>
                                </nav>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Xem Nhanh -->
    <div class="modal fade" id="quickViewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg" style="border-radius: 1.25rem;">
                <div class="modal-header border-bottom px-4 py-3">
                    <h5 class="modal-title fw-bold text-dark"><i class="bi bi-receipt me-2 text-primary"></i>Chi Tiết Giao Dịch</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="text-center mb-4">
                        <div class="display-6 fw-bold text-primary mb-1" id="modalAmount">0 đồng</div>
                        <span class="badge" id="modalStatusBadge">Trạng thái</span>
                    </div>
                    <ul class="list-group list-group-flush small">
                        <li class="list-group-item d-flex justify-content-between px-0">
                            <span class="text-muted">Mã giao dịch:</span>
                            <span class="fw-bold font-monospace" id="modalTxId">#TT-0</span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between px-0">
                            <span class="text-muted">Mã đơn hàng:</span>
                            <span class="fw-bold text-primary" id="modalOrderId">#0</span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between px-0">
                            <span class="text-muted">Phương thức thanh toán:</span>
                            <span class="fw-semibold" id="modalMethod">COD</span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between px-0">
                            <span class="text-muted">Thời gian giao dịch:</span>
                            <span class="fw-medium" id="modalTime">--/--/----</span>
                        </li>
                    </ul>
                </div>
                <div class="modal-footer border-top px-4 py-3">
                    <button type="button" class="btn btn-outline-primary btn-sm px-4" data-bs-dismiss="modal">Đóng</button>
                    <a href="#" id="modalDetailLink" class="btn btn-primary btn-sm px-4" style="background:var(--accent-gradient);border:none;">Xem đơn hàng</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Toast thông báo -->
    <div id="copyToast"><i class="bi bi-check-circle-fill text-success me-2"></i>Đã sao chép mã thành công!</div>
    
    <jsp:include page="/views/layout/footer_v2.jsp" />
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    function copyToClipboard(text) {
        navigator.clipboard.writeText(text).then(function() {
            var toast = document.getElementById('copyToast');
            toast.style.display = 'block';
            setTimeout(function() { toast.style.display = 'none'; }, 2000);
        });
    }

    var activeModalRow = null;

    function animateCounter(el, start, end, formatCurrency) {
        if (!el) return;
        var duration = 400;
        var startTime = performance.now();
        el.classList.add('animate-bump');
        setTimeout(function() { el.classList.remove('animate-bump'); }, 500);

        function updateNumber(currentTime) {
            var elapsed = currentTime - startTime;
            var progress = Math.min(elapsed / duration, 1);
            var current = Math.round(start + (end - start) * progress);
            if (formatCurrency) {
                el.innerText = new Intl.NumberFormat('vi-VN').format(current) + ' đồng';
            } else {
                el.innerText = current;
            }
            if (progress < 1) {
                requestAnimationFrame(updateNumber);
            }
        }
        requestAnimationFrame(updateNumber);
    }

    document.addEventListener('DOMContentLoaded', function() {
        var table = document.getElementById('paymentTable');
        if (!table) return;
        var tbody = table.querySelector('tbody');
        var rows = Array.from(tbody.querySelectorAll('tr.payment-row'));
        var searchInput = document.getElementById('paymentSearchInput');
        var dateFromInput = document.getElementById('filterDateFrom');
        var dateToInput = document.getElementById('filterDateTo');
        var noResult = document.getElementById('noPaymentResult');
        var tableWrap = document.getElementById('paymentTableWrap');
        var resetBtn = document.getElementById('resetPaymentSearch');
        var filterChips = document.querySelectorAll('.filter-chip');
        var currentFilter = 'all';
        
        var rowsPerPage = 5;
        var currentPage = 1;
        
        function updateStats(filteredRows) {
            var totalSum = 0;
            var successCount = 0;
            filteredRows.forEach(function(r) {
                var rawAmt = parseFloat(r.getAttribute('data-raw-amount')) || 0;
                totalSum += rawAmt;
                if (r.getAttribute('data-status') === 'Da thanh toán') {
                    successCount++;
                }
            });
            var totalPaidEl = document.getElementById('totalPaidAmount');
            var successCountEl = document.getElementById('successCount');
            if (totalPaidEl) {
                totalPaidEl.innerText = new Intl.NumberFormat('vi-VN').format(totalSum) + ' đồng';
            }
            if (successCountEl) {
                successCountEl.innerText = successCount;
            }
        }
        
        rows.sort(function(a,b) {
            var idA = parseInt(a.querySelector('.payment-id').innerText.replace(/\D/g,'')) || 0;
            var idB = parseInt(b.querySelector('.payment-id').innerText.replace(/\D/g,'')) || 0;
            return idB - idA;
        });
        rows.forEach(function(r) { tbody.appendChild(r); });
        
        function getFilteredRows() {
            var kw = searchInput ? searchInput.value.toLowerCase().trim() : '';
            var dFrom = dateFromInput ? dateFromInput.value : '';
            var dTo = dateToInput ? dateToInput.value : '';
            
            return rows.filter(function(row) {
                var textMatch = row.innerText.toLowerCase().includes(kw);
                var statusAttr = row.getAttribute('data-status');
                var methodAttr = row.getAttribute('data-method');
                var rowDate = row.getAttribute('data-date');
                
                var filterMatch = true;
                if (currentFilter !== 'all') {
                    if (currentFilter === 'BANKING') {
                        filterMatch = (methodAttr === 'Chuyen khoan' || methodAttr === 'BANKING' || methodAttr === 'QR');
                    } else if (currentFilter === 'COD') {
                        filterMatch = (methodAttr === 'COD' || (methodAttr !== 'Chuyen khoan' && methodAttr !== 'BANKING' && methodAttr !== 'QR'));
                    } else {
                        filterMatch = (statusAttr === currentFilter);
                    }
                }
                
                var dateMatch = true;
                if (dFrom && rowDate < dFrom) dateMatch = false;
                if (dTo && rowDate > dTo) dateMatch = false;
                
                return textMatch && filterMatch && dateMatch;
            });
        }
        
        function renderTable() {
            var filtered = getFilteredRows();
            updateStats(filtered);
            
            var totalPages = Math.ceil(filtered.length / rowsPerPage) || 1;
            if (currentPage > totalPages) currentPage = totalPages;
            
            rows.forEach(function(r) { r.style.display = 'none'; });
            
            var start = (currentPage - 1) * rowsPerPage;
            var end = start + rowsPerPage;
            var visibleRows = filtered.slice(start, end);
            
            visibleRows.forEach(function(r) { r.style.display = ''; });
            
            if (filtered.length === 0) {
                if (noResult) noResult.style.display = 'block';
                if (tableWrap) tableWrap.style.display = 'none';
            } else {
                if (noResult) noResult.style.display = 'none';
                if (tableWrap) tableWrap.style.display = 'block';
            }
            
            renderPagination(filtered.length, totalPages);
        }
        
        function renderPagination(totalItems, totalPages) {
            var paginationEl = document.getElementById('tablePagination');
            var infoEl = document.getElementById('paginationInfo');
            if (!paginationEl) return;
            
            if (totalItems === 0) {
                paginationEl.innerHTML = '';
                if (infoEl) infoEl.innerText = 'Không có kết quả';
                return;
            }
            
            var startItem = (currentPage - 1) * rowsPerPage + 1;
            var endItem = Math.min(currentPage * rowsPerPage, totalItems);
            if (infoEl) infoEl.innerText = 'Hiển thị ' + startItem + ' - ' + endItem + ' trong tổng số ' + totalItems + ' giao dịch';
            
            var html = '';
            html += '<li class="page-item ' + (currentPage === 1 ? 'disabled' : '') + '"><a class="page-link" href="#" data-page="' + (currentPage - 1) + '"><i class="bi bi-chevron-left"></i></a></li>';
            
            for (var i = 1; i <= totalPages; i++) {
                if (i === 1 || i === totalPages || (i >= currentPage - 1 && i <= currentPage + 1)) {
                    html += '<li class="page-item ' + (i === currentPage ? 'active' : '') + '"><a class="page-link" href="#" data-page="' + i + '">' + i + '</a></li>';
                } else if (i === currentPage - 2 || i === currentPage + 2) {
                    html += '<li class="page-item disabled"><span class="page-link border-0">...</span></li>';
                }
            }
            
            html += '<li class="page-item ' + (currentPage === totalPages ? 'disabled' : '') + '"><a class="page-link" href="#" data-page="' + (currentPage + 1) + '"><i class="bi bi-chevron-right"></i></a></li>';
            paginationEl.innerHTML = html;
            
            paginationEl.querySelectorAll('.page-link').forEach(function(link) {
                link.addEventListener('click', function(e) {
                    e.preventDefault();
                    var p = parseInt(this.getAttribute('data-page'));
                    if (p && !isNaN(p)) {
                        currentPage = p;
                        renderTable();
                    }
                });
            });
        }
        
        if (searchInput) searchInput.addEventListener('input', function() { currentPage = 1; renderTable(); });
        if (dateFromInput) dateFromInput.addEventListener('change', function() { currentPage = 1; renderTable(); });
        if (dateToInput) dateToInput.addEventListener('change', function() { currentPage = 1; renderTable(); });
        
        filterChips.forEach(function(chip) {
            chip.addEventListener('click', function() {
                filterChips.forEach(c => c.classList.remove('active'));
                this.classList.add('active');
                currentFilter = this.getAttribute('data-filter');
                currentPage = 1;
                renderTable();
            });
        });
        
        if (resetBtn) resetBtn.addEventListener('click', function() { 
            if(searchInput) searchInput.value = ''; 
            if(dateFromInput) dateFromInput.value = '';
            if(dateToInput) dateToInput.value = '';
            currentFilter = 'all';
            filterChips.forEach(c => c.classList.remove('active'));
            if(filterChips.length > 0) filterChips[0].classList.add('active');
            currentPage = 1;
            renderTable(); 
        });
        
        var exportBtn = document.getElementById('exportCsvBtn');
        if (exportBtn) {
            exportBtn.addEventListener('click', function() {
                var filtered = getFilteredRows();
                var csv = ['"Ma GD","Ma Don Hang","Phuong Thuc","So Tien","Trang Thai","Thoi Gian"'];
                filtered.forEach(function(r) {
                    var cols = r.querySelectorAll('td');
                    var txId = cols[0].innerText.trim().split('\n')[0];
                    var orderId = cols[1].innerText.trim();
                    var method = cols[2].innerText.trim();
                    var amount = cols[3].innerText.trim();
                    var status = cols[4].innerText.trim();
                    var time = cols[5].innerText.trim().replace('\n', ' ');
                    csv.push('"' + [txId, orderId, method, amount, status, time].join('","') + '"');
                });
                var blob = new Blob(["\uFEFF" + csv.join('\n')], { type: 'text/csv;charset=utf-8;' });
                var url = URL.createObjectURL(blob);
                var a = document.createElement('a');
                a.href = url;
                a.download = 'lich-su-thanh-toan-' + new Date().toISOString().slice(0,10) + '.csv';
                document.body.appendChild(a);
                a.click();
                document.body.removeChild(a);
            });
        }
        
        document.querySelectorAll('.quick-view-btn').forEach(function(btn) {
            btn.addEventListener('click', function() {
                var txId = this.getAttribute('data-id');
                var orderId = this.getAttribute('data-order');
                var amount = this.getAttribute('data-amount');
                var status = this.getAttribute('data-status');
                var method = this.getAttribute('data-method');
                var time = this.getAttribute('data-time');
                
                document.getElementById('modalTxId').innerText = txId;
                document.getElementById('modalOrderId').innerText = '#' + orderId;
                document.getElementById('modalAmount').innerText = amount;
                document.getElementById('modalTime').innerText = time;
                document.getElementById('modalMethod').innerText = (method === 'Chuyen khoan' || method === 'BANKING' || method === 'QR') ? 'Chuyển khoản QR' : 'COD (Khi nhận hàng)';
                
                var badgeEl = document.getElementById('modalStatusBadge');
                badgeEl.className = 'badge method-badge';
                if (status === 'Da thanh toán') {
                    badgeEl.className += ' status-paid';
                    badgeEl.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i> Đã thanh toán';
                } else if (status === 'Cho xac nhan') {
                    badgeEl.className += ' status-pending';
                    badgeEl.innerHTML = '<i class="bi bi-clock-history me-1"></i> Chờ xác nhận';
                } else {
                    badgeEl.className += ' status-failed';
                    badgeEl.innerHTML = '<i class="bi bi-x-circle-fill me-1"></i> ' + status;
                }
                
                activeModalRow = this.closest('tr');
                document.getElementById('modalDetailLink').href = '${pageContext.request.contextPath}/order-detail?id=' + orderId;
                
                var modal = new bootstrap.Modal(document.getElementById('quickViewModal'));
                modal.show();
            });
        });
        
        renderTable();
    });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>