<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Báo Cáo Lãi/Lỗ (Financial P&amp;L) - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@500;600;700;800&family=JetBrains+Mono:wght@500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css" />
    <style>
        .pnl-hero {
            background: linear-gradient(135deg, #064e3b 0%, #0f172a 100%);
            color: #ffffff;
            border-radius: 20px;
        }
        .text-profit { color: #10b981; }
        .text-cogs { color: #ef4444; }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <div class="admin-shell">
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />
        <div class="admin-main-wrap">
            <jsp:include page="/views/layout/admin_header_v2.jsp" />

            <main class="admin-main-content">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
                    <div>
                        <div class="d-flex align-items-center gap-2 mb-1">
                            <span class="live-beacon-pulse"></span>
                            <span class="vip-hologram-tag">FINANCIAL APEX 2026</span>
                            <h4 class="fw-bold mb-0 text-white" style="letter-spacing: -0.02em;">
                                Báo Cáo Tài Chính Lãi / Lỗ <span class="vip-shimmer-text-emerald">(P&amp;L Statement)</span>
                            </h4>
                        </div>
                        <p class="text-muted mb-0 small">Phân tích lợi nhuận gộp, giá vốn hàng bán COGS (FIFO) và biên lợi nhuận ròng toàn hệ thống.</p>
                    </div>
                    <div class="d-flex gap-2">
                        <a href="${pageContext.request.contextPath}/admin/export?type=revenue" class="btn-vip-gold rounded-pill px-3 py-2 shadow-sm d-flex align-items-center gap-2">
                            <i class="bi bi-file-earmark-arrow-down"></i>
                            <span>Xuất Excel Báo Cáo</span>
                        </a>
                    </div>
                </div>

                <!-- P&L Hero Card VIP PRO -->
                <div class="card pnl-hero admin-hero-banner-vip border-beam-pro border-0 p-4 mb-4 shadow position-relative">
                    <div class="ambient-glow-orb-emerald" style="top: -100px; right: -40px;"></div>
                    <div class="ambient-glow-orb-gold" style="bottom: -80px; left: 5%;"></div>
                    <div class="row g-4 align-items-center position-relative" style="z-index: 2;">
                        <div class="col-md-4 border-end border-white-50 border-opacity-25">
                            <div class="text-white-50 small mb-1 fw-bold tracking-wider">TỔNG DOANH THU THUẦN (GROSS REVENUE)</div>
                            <div class="fs-2 fw-bold font-monospace text-profit text-nowrap">
                                <span class="counter-val" data-count="${grossRevenue}"><fmt:formatNumber value="${grossRevenue}" pattern="#,##0" /></span>&nbsp;đồng</div>
                            <div class="small text-white-50 mt-1">
                                Sản phẩm: <fmt:formatNumber value="${productRevenue}" pattern="#,##0" />&nbsp;đồng | Đan vợt: <fmt:formatNumber value="${stringingRevenue}" pattern="#,##0" />&nbsp;đồng
                            </div>
                        </div>

                        <div class="col-md-4 border-end border-white-50 border-opacity-25">
                            <div class="text-white-50 small mb-1 fw-bold tracking-wider">GIÁ VỐN HÀNG BÁN (COGS NHẬP KHO)</div>
                            <div class="fs-2 fw-bold font-monospace text-cogs text-nowrap">
                                <span class="counter-val" data-count="${totalCogs}"><fmt:formatNumber value="${totalCogs}" pattern="#,##0" /></span>&nbsp;đồng</div>
                            <div class="small text-white-50 mt-1">Từ các phiếu nhập kho nhà phân phối chính hãng</div>
                        </div>

                        <div class="col-md-4">
                            <div class="text-white-50 small mb-1 fw-bold tracking-wider">LỢI NHUẬN RÒNG (NET PROFIT)</div>
                            <div class="fs-2 fw-bold font-monospace ${netProfit >= 0 ? 'text-warning' : 'text-danger'} text-nowrap">
                                <span class="counter-val" data-count="${netProfit}"><fmt:formatNumber value="${netProfit}" pattern="#,##0" /></span>&nbsp;đồng</div>
                            <div class="small text-white-50 mt-1">
                                Biên lợi nhuận: <span class=" font-monospace fw-bold px-2.5 py-1 rounded-pill text-white"><fmt:formatNumber value="${profitMargin}" pattern="#,##0.0" />%</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- P&L Breakdown Table -->
                <div class="card border-0 rounded-4 shadow-sm mb-4 overflow-hidden admin-glass-card">
                    <div class="card-header" style="background: rgba(11, 18, 33, 0.95) !important; border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;" border-bottom p-3.5">
                        <h6 class="fw-bold mb-0 text-white"><i class="bi bi-calculator me-2 text-success"></i>Bảng Kê Chi Tiết Tài Chính &amp; Chi Phí Vận Hành</h6>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <tbody>
                                <tr>
                                    <td class="ps-4 fw-bold">1. Doanh thu bán sản phẩm cầu lông (Vợt, Giày, Áo, Phụ kiện)</td>
                                    <td class="text-end pe-4 fw-bold font-monospace text-success fs-6">
                                        +<fmt:formatNumber value="${productRevenue}" pattern="#,##0" />&nbsp;đồng
                                    </td>
                                </tr>
                                <tr>
                                    <td class="ps-4 fw-bold">2. Doanh thu dịch vụ đan vợt &amp; căng cước máy điện tử</td>
                                    <td class="text-end pe-4 fw-bold font-monospace text-success fs-6">
                                        +<fmt:formatNumber value="${stringingRevenue}" pattern="#,##0" />&nbsp;đồng
                                    </td>
                                </tr>
                                <tr class="table-light">
                                    <td class="ps-4 fw-bold text-dark">TỔNG DOANH THU HỢP NHẤT (A = 1 + 2)</td>
                                    <td class="text-end pe-4 fw-bold font-monospace text-dark fs-5">
                                        <fmt:formatNumber value="${grossRevenue}" pattern="#,##0" />&nbsp;đồng
                                    </td>
                                </tr>
                                <tr>
                                    <td class="ps-4 fw-bold">3. Giá vốn hàng bán COGS (Phiếu nhập kho FIFO từ đối tác)</td>
                                    <td class="text-end pe-4 fw-bold font-monospace text-danger fs-6">
                                        -<fmt:formatNumber value="${totalCogs}" pattern="#,##0" />&nbsp;đồng
                                    </td>
                                </tr>
                                <tr class="table-light">
                                    <td class="ps-4 fw-bold text-dark">LỢI NHUẬN GỘP (GROSS PROFIT = A - 3)</td>
                                    <td class="text-end pe-4 fw-bold font-monospace text-primary fs-5">
                                        <fmt:formatNumber value="${grossProfit}" pattern="#,##0" />&nbsp;đồng
                                    </td>
                                </tr>
                                <tr>
                                    <td class="ps-4 fw-bold text-secondary">4. Chi phí vận hành cửa hàng &amp; đóng gói ước tính (~10% doanh thu)</td>
                                    <td class="text-end pe-4 fw-bold font-monospace text-danger fs-6">
                                        -<fmt:formatNumber value="${estimatedOperatingExpense}" pattern="#,##0" />&nbsp;đồng
                                    </td>
                                </tr>
                                <tr class="table-success table-opacity-25">
                                    <td class="ps-4 fw-bold text-dark fs-6">LỢI NHUẬN RÒNG TRƯỚC THUẾ (NET PROFIT)</td>
                                    <td class="text-end pe-4 fw-bold font-monospace text-success fs-4">
                                        <fmt:formatNumber value="${netProfit}" pattern="#,##0" />&nbsp;đồng
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Recent Purchase Batches (COGS Source) -->
                <div class="card border-0 rounded-4 shadow-sm overflow-hidden">
                    <div class="card-header" style="background: rgba(11, 18, 33, 0.95) !important; border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;" border-bottom p-3 d-flex justify-content-between align-items-center">
                        <h6 class="fw-bold mb-0 text-white"><i class="bi bi-box-arrow-in-down me-2"></i>Lô Hàng Nhập Cấu Thành Giá Vốn (COGS Batches)</h6>
                        <a href="${pageContext.request.contextPath}/admin/inventory" class="btn btn-sm btn-light rounded-pill px-3">Xem quản lý kho hàng</a>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0" style="min-width: 850px;">
                            <thead style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.12); color: #cbd5e1;">
                                <tr>
                                    <th class="ps-4 text-nowrap" style="width: 150px; white-space: nowrap !important;">Mã Phiếu Nhập</th>
                                    <th style="min-width: 200px;">Nhà Phân Phối</th>
                                    <th class="text-nowrap" style="width: 170px; white-space: nowrap !important;">Ngày Giao</th>
                                    <th class="text-end text-nowrap" style="width: 180px; white-space: nowrap !important;">Giá Trị Nhập Hàng</th>
                                    <th class="text-center text-nowrap" style="width: 150px; white-space: nowrap !important;">Thanh Toán</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="rc" items="${recentReceipts}">
                                    <tr>
                                        <td class="ps-4 fw-bold font-monospace text-primary text-nowrap">#${rc.maPhieuNhap}</td>
                                        <td><span class="text-white">${fn:escapeXml(rc.tenNhaCungCap)}</span></td>
                                        <td class="text-nowrap"><span class="small text-muted font-monospace"><fmt:formatDate value="${rc.ngayNhap}" pattern="dd/MM/yyyy HH:mm" /></span></td>
                                        <td class="text-end fw-bold font-monospace text-dark text-nowrap">
                                            <fmt:formatNumber value="${rc.tongTienNhap}" pattern="#,##0" />&nbsp;đồng
                                        </td>
                                        <td class="text-center text-nowrap">
                                            <span class="badge ${rc.trangThaiThanhToan == 'DA_THANH_TOAN' ? 'bg-success-subtle text-success' : 'bg-warning-subtle text-warning'} rounded-pill px-3 py-1 text-nowrap">
                                                ${rc.trangThaiThanhToan}
                                            </span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </main>
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
