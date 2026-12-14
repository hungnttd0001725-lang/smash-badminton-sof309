<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BadmintonShop Executive Intelligence (React V2) - Bento Hub</title>
    
    <!-- Bootstrap 5 CSS & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Google Fonts: Inter, Outfit & JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@500;600;700&family=Outfit:wght@600;700;800;900&display=swap" rel="stylesheet">
    
    <!-- React 18 & ReactDOM & Babel for in-browser JSX (jsdelivr CDN) -->
    <script src="https://cdn.jsdelivr.net/npm/react@18.2.0/umd/react.production.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/react-dom@18.2.0/umd/react-dom.production.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@babel/standalone@7.24.0/babel.min.js"></script>
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.2/dist/chart.umd.min.js"></script>

    <style>
        :root {
            --react-sidebar-width: 275px;
            --react-sidebar-collapsed-width: 82px;
            --react-bg-sidebar: #090d16;
            --react-bg-sidebar-hover: rgba(255, 255, 255, 0.06);
            --react-bg-sidebar-active: linear-gradient(135deg, rgba(14, 165, 233, 0.25) 0%, rgba(2, 132, 199, 0.15) 100%);
            --react-border-sidebar: rgba(255, 255, 255, 0.08);
            --react-primary: #0ea5e9;
            --react-primary-dark: #0284c7;
            --react-emerald: #059669;
            --react-emerald-glow: #10b981;
            --react-cyan: #06b6d4;
            --react-warning: #f59e0b;
            --react-danger: #ef4444;
            --react-surface: #ffffff;
            --react-canvas: #f8fafc;
            --react-card-border: #e2e8f0;
            --react-text-main: #0f172a;
            --react-text-muted: #64748b;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--react-canvas);
            color: var(--react-text-main);
            overflow-x: hidden;
            min-height: 100vh;
        }

        /* React Admin Shell */
        .react-shell {
            display: flex;
            min-height: 100vh;
            width: 100%;
        }

        /* Left-hand React Sidebar */
        .react-sidebar {
            width: var(--react-sidebar-width);
            background: var(--react-bg-sidebar);
            border-right: 1px solid var(--react-border-sidebar);
            display: flex;
            flex-direction: column;
            position: fixed;
            top: 0;
            bottom: 0;
            left: 0;
            z-index: 1050;
            transition: width 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            overflow: hidden;
        }

        .react-sidebar.collapsed {
            width: var(--react-sidebar-collapsed-width);
        }

        .react-sidebar-header {
            padding: 1.25rem 1rem;
            border-bottom: 1px solid var(--react-border-sidebar);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .react-brand-title {
            font-family: 'Outfit', sans-serif;
            font-weight: 800;
            font-size: 1.15rem;
            color: #ffffff;
            letter-spacing: -0.3px;
            display: flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
        }

        .react-brand-badge {
            background: linear-gradient(135deg, #059669 0%, #10b981 100%);
            color: #ffffff;
            font-size: 0.65rem;
            font-weight: 800;
            padding: 2px 7px;
            border-radius: 9999px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .react-sidebar-nav {
            flex: 1;
            overflow-y: auto;
            padding: 1rem 0.75rem;
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .react-nav-label {
            font-size: 0.68rem;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 0.75rem 0.65rem 0.35rem;
            white-space: nowrap;
        }

        .react-nav-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 0.7rem 0.85rem;
            border-radius: 12px;
            color: #cbd5e1;
            font-size: 0.86rem;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
            border: 1px solid transparent;
            user-select: none;
            position: relative;
        }

        .react-nav-item:hover {
            background: var(--react-bg-sidebar-hover);
            color: #ffffff;
            transform: translateX(2px);
        }

        .react-nav-item.active {
            background: linear-gradient(135deg, rgba(5, 150, 105, 0.25) 0%, rgba(16, 185, 129, 0.15) 100%);
            color: #34d399;
            border-color: rgba(52, 211, 153, 0.35);
            box-shadow: 0 4px 15px rgba(5, 150, 105, 0.2);
        }

        .react-nav-item i {
            font-size: 1.15rem;
            flex-shrink: 0;
            width: 24px;
            text-align: center;
        }

        .react-sidebar-footer {
            padding: 1rem;
            border-top: 1px solid var(--react-border-sidebar);
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: rgba(0, 0, 0, 0.25);
        }

        /* Right-hand Content Area */
        .react-main {
            flex: 1;
            margin-left: var(--react-sidebar-width);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: var(--react-canvas);
            transition: margin-left 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .sidebar-collapsed .react-main {
            margin-left: var(--react-sidebar-collapsed-width);
        }

        /* Top Executive Header */
        .react-topbar {
            height: 70px;
            background: rgba(15, 23, 42, 0.9);
            border-bottom: 1px solid var(--react-card-border);
            padding: 0 1.75rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 1020;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
        }

        /* Bento Grid System (2026 Trend) */
        .bento-grid {
            display: grid;
            grid-template-columns: repeat(12, 1fr);
            gap: 1.25rem;
        }

        .bento-12 { grid-column: span 12; }
        .bento-11 { grid-column: span 11; }
        .bento-10 { grid-column: span 10; }
        .bento-9  { grid-column: span 9; }
        .bento-8  { grid-column: span 8; }
        .bento-7  { grid-column: span 7; }
        .bento-6  { grid-column: span 6; }
        .bento-5  { grid-column: span 5; }
        .bento-4  { grid-column: span 4; }
        .bento-3  { grid-column: span 3; }
        .bento-2  { grid-column: span 2; }
        .bento-1  { grid-column: span 1; }

        @media (max-width: 1200px) {
            .bento-1, .bento-2, .bento-3, .bento-4, .bento-5, .bento-6,
            .bento-7, .bento-8, .bento-9, .bento-10, .bento-11 {
                grid-column: span 12 !important;
            }
        }

        /* Footer Alignment on React Admin V2 Page */
        .bs-footer {
            margin-left: var(--react-sidebar-width) !important;
            width: calc(100% - var(--react-sidebar-width)) !important;
            transition: margin-left 0.25s cubic-bezier(0.4, 0, 0.2, 1), width 0.25s cubic-bezier(0.4, 0, 0.2, 1) !important;
            box-sizing: border-box !important;
        }

        .sidebar-collapsed ~ .bs-footer,
        .react-shell.sidebar-collapsed ~ .bs-footer,
        body.sidebar-is-collapsed .bs-footer {
            margin-left: var(--react-sidebar-collapsed-width) !important;
            width: calc(100% - var(--react-sidebar-collapsed-width)) !important;
        }

        @media (max-width: 991px) {
            .bs-footer,
            body.sidebar-is-collapsed .bs-footer {
                margin-left: 0 !important;
                width: 100% !important;
            }
        }

        /* Hide stray lightbox or indicators */
        #globalProductLightboxModal:not(.active) {
            display: none !important;
        }
        .global-lightbox-footer {
            display: none !important;
        }

        /* Bento Glass Cards */
        .bento-card {
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid var(--react-card-border);
            border-radius: 20px;
            padding: 1.35rem;
            box-shadow: 0 4px 20px -3px rgba(15, 23, 42, 0.04);
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
            overflow: hidden;
            min-width: 0;
        }

        .bento-card:hover {
            box-shadow: 0 12px 30px -5px rgba(15, 23, 42, 0.08);
            border-color: #cbd5e1;
        }

        .bento-card-interactive:hover {
            transform: translateY(-2px);
            border-color: var(--react-emerald);
        }

        /* Modern Typography Utilities */
        .font-outfit { font-family: 'Outfit', sans-serif; }
        .font-mono { font-family: 'JetBrains Mono', monospace; }
        .fs-7 { font-size: 0.85rem; }
        .fs-8 { font-size: 0.75rem; }

        /* Metric Pill */
        .metric-badge {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 10px;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 700;
        }

        /* Range Slider Luxury */
        .custom-range {
            accent-color: #059669;
            height: 6px;
            border-radius: 5px;
            cursor: pointer;
        }

        /* Command Palette Modal */
        .command-palette-backdrop {
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(15, 23, 42, 0.65);
            backdrop-filter: blur(6px);
            z-index: 2000;
            display: flex;
            align-items: flex-start;
            justify-content: center;
            padding-top: 10vh;
        }

        .command-palette-modal {
            width: 100%;
            max-width: 600px;
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid #cbd5e1;
            border-radius: 18px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.25);
            overflow: hidden;
            animation: modalFadeIn 0.2s ease-out;
        }

        @keyframes modalFadeIn {
            from { opacity: 0; transform: translateY(-10px) scale(0.98); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        /* Detail Modal Styles */
        .modal-backdrop-custom {
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(15, 23, 42, 0.65);
            backdrop-filter: blur(6px);
            z-index: 2050;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1.5rem;
        }

        .modal-card-custom {
            width: 100%;
            max-width: 640px;
            max-height: 90vh;
            background: rgba(15, 23, 42, 0.9);
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.3);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            animation: modalFadeIn 0.2s ease-out;
        }

        .modal-header-custom {
            padding: 1.25rem 1.5rem;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .modal-body-custom {
            padding: 1.5rem;
            overflow-y: auto;
        }

        .modal-footer-custom {
            padding: 1rem 1.5rem;
            border-top: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 0.75rem;
            background: #060911;
        }

        /* Sweet Spot SVG Animation */
        .sweet-spot-pulse {
            animation: sweetSpotGlow 2.5s infinite alternate ease-in-out;
        }

        @keyframes sweetSpotGlow {
            from { opacity: 0.6; filter: drop-shadow(0 0 5px #10b981); }
            to { opacity: 0.95; filter: drop-shadow(0 0 16px #34d399); }
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">

<!-- React Root Mount Point -->
<div id="react-admin-root"></div>
<jsp:include page="/views/layout/footer_v2.jsp" />

<!-- REAL DATABASE STATE ISLAND (100% Query from SQL Server, ZERO Mock Data, ZERO Syntax Error) -->
<script type="text/plain" id="serverStateData">
{
    "contextPath": "${pageContext.request.contextPath}",
    "user": {
        "hoTen": "${not empty sessionScope.user.hoTen ? fn:escapeXml(sessionScope.user.hoTen) : 'Quản Trị Viên'}",
        "vaiTro": "${not empty sessionScope.user.vaiTro ? fn:escapeXml(sessionScope.user.vaiTro) : 'Admin'}"
    },
    "stats": {
        "totalRevenue": ${not empty stats.TongDoanhThu ? stats.TongDoanhThu : 0},
        "totalOrders": ${not empty stats.TongDonHang ? stats.TongDonHang : 0},
        "completedOrders": ${not empty stats.DonHoanThanh ? stats.DonHoanThanh : 0},
        "pendingOrders": ${not empty stats.DonChoXacNhan ? stats.DonChoXacNhan : 0},
        "processingOrders": ${not empty stats.DonDangXuLy ? stats.DonDangXuLy : 0},
        "shippingOrders": ${not empty stats.DonDangGiao ? stats.DonDangGiao : 0},
        "cancelledOrders": ${not empty stats.DonDaHuy ? stats.DonDaHuy : 0},
        "averageOrderValue": ${not empty stats.GiaTriDonTrungBinh ? stats.GiaTriDonTrungBinh : 0},
        "newCustomers": ${not empty stats.TongKhachHangMoi ? stats.TongKhachHangMoi : 0},
        "totalProducts": ${not empty stats.TongSanPham ? stats.TongSanPham : 0},
        "lowStockCount": ${not empty stats.SoLuongTonThap ? stats.SoLuongTonThap : 0}
    },
    "recentOrders": [
        <c:forEach var="o" items="${recentOrders}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "id": ${o.MaDonHang},
                "customer": "${fn:escapeXml(o.KhachHang)}",
                "amount": ${o.TongTien},
                "status": "${fn:escapeXml(o.TrangThaiDonHang)}",
                "paymentMethod": "${fn:escapeXml(o.PhuongThucThanhToan)}",
                "paymentStatus": "${fn:escapeXml(o.TrangThaiThanhToan)}",
                "date": "${o.NgayDat}"
            }
        </c:forEach>
    ],
    "topProducts": [
        <c:forEach var="tp" items="${topProducts}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "id": ${tp.MaSanPham},
                "name": "${fn:escapeXml(tp.TenSanPham)}",
                "price": ${tp.Gia},
                "totalSold": ${tp.TongBan},
                "revenue": ${tp.DoanhThu}
            }
        </c:forEach>
    ],
    "lowStockProducts": [
        <c:forEach var="lp" items="${lowStockProducts}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "id": ${lp.MaSanPham},
                "name": "${fn:escapeXml(lp.TenSanPham)}",
                "price": ${lp.Gia},
                "stock": ${lp.SoLuongTon},
                "brand": "${fn:escapeXml(lp.ThuongHieu)}"
            }
        </c:forEach>
    ],
    "revenueTimeline": [
        <c:forEach var="r" items="${revenueOverTime}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "timeLabel": "${r.ThoiGian}",
                "revenue": ${r.DoanhThu}
            }
        </c:forEach>
    ],
    "paymentStats": [
        <c:forEach var="pm" items="${paymentStats}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "method": "${fn:escapeXml(pm.PhuongThuc)}",
                "count": ${pm.SoDon},
                "total": ${pm.TongGiaTri},
                "paidCount": ${pm.SoDonDaThanhToan}
            }
        </c:forEach>
    ],
    "couponStats": {
        "ordersWithCoupon": ${not empty couponStats.SoDonCoCoupon ? couponStats.SoDonCoCoupon : 0},
        "totalDiscount": ${not empty couponStats.TongTienGiam ? couponStats.TongTienGiam : 0},
        "usedCouponsCount": ${not empty couponStats.SoMaDaDung ? couponStats.SoMaDaDung : 0}
    },
    "invoiceStats": {
        "totalInvoices": ${not empty invoiceStats.TongHoaDon ? invoiceStats.TongHoaDon : 0},
        "totalAmount": ${not empty invoiceStats.TongGiaTriHoaDon ? invoiceStats.TongGiaTriHoaDon : 0},
        "issuedCount": ${not empty invoiceStats.DaPhatHanh ? invoiceStats.DaPhatHanh : 0}
    },
    "categories": [
        <c:forEach var="c" items="${categories}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "id": ${c.maDanhMuc},
                "name": "${fn:escapeXml(c.tenDanhMuc)}",
                "description": "${fn:escapeXml(c.moTa)}"
            }
        </c:forEach>
    ],
    "allProducts": [
        <c:forEach var="p" items="${allProducts}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "id": ${p.maSanPham},
                "name": "${fn:escapeXml(p.tenSanPham)}",
                "category": "${fn:escapeXml(p.tenDanhMuc)}",
                "categoryId": ${p.maDanhMuc},
                "price": ${p.giaAsDouble},
                "stock": ${p.soLuongTon},
                "brand": "${fn:escapeXml(p.thuongHieu)}",
                "racketType": "${fn:escapeXml(p.loaiVot)}",
                "stiffness": "${fn:escapeXml(p.doCung)}",
                "weight": "${fn:escapeXml(p.trongLuong)}",
                "status": "${fn:escapeXml(p.trangThai != null ? p.trangThai : 'Active')}",
                "image": "${fn:escapeXml(p.anhChinh)}"
            }
        </c:forEach>
    ],
    "allUsers": [
        <c:forEach var="u" items="${allUsers}" varStatus="st">
            <c:if test="${not st.first}">,</c:if>
            {
                "id": ${u.maNguoiDung},
                "name": "${fn:escapeXml(u.hoTen)}",
                "email": "${fn:escapeXml(u.email)}",
                "phone": "${fn:escapeXml(u.soDienThoai)}",
                "address": "${fn:escapeXml(u.diaChi)}",
                "role": "${fn:escapeXml(u.vaiTro)}",
                "points": ${u.diemThuong != null ? u.diemThuong : 0},
                "status": "${fn:escapeXml(u.trangThai != null ? u.trangThai : 'Active')}"
            }
        </c:forEach>
    ]
}
</script>

<!-- Clean State Parser (Vanilla JS, 0 IDE errors) -->
<script>
    (function() {
        var el = document.getElementById("serverStateData");
        try {
            window.SERVER_DATA = el ? JSON.parse(el.textContent) : {};
        } catch (e) {
            window.SERVER_DATA = {};
        }
        if (!window.SERVER_DATA.stats) window.SERVER_DATA.stats = {};
        if (!window.SERVER_DATA.recentOrders) window.SERVER_DATA.recentOrders = [];
        if (!window.SERVER_DATA.topProducts) window.SERVER_DATA.topProducts = [];
        if (!window.SERVER_DATA.lowStockProducts) window.SERVER_DATA.lowStockProducts = [];
        if (!window.SERVER_DATA.revenueTimeline) window.SERVER_DATA.revenueTimeline = [];
        if (!window.SERVER_DATA.paymentStats) window.SERVER_DATA.paymentStats = [];
        if (!window.SERVER_DATA.couponStats) window.SERVER_DATA.couponStats = {};
        if (!window.SERVER_DATA.invoiceStats) window.SERVER_DATA.invoiceStats = {};
        if (!window.SERVER_DATA.categories) window.SERVER_DATA.categories = [];
        if (!window.SERVER_DATA.allProducts) window.SERVER_DATA.allProducts = [];
        if (!window.SERVER_DATA.allUsers) window.SERVER_DATA.allUsers = [];
    })();
</script>

<!-- REACT 18 APPLICATION BUNDLE (Pure ECMAScript, 0 IDE syntax errors, instant browser execution) -->
<script src="${pageContext.request.contextPath}/assets/js/dashboard_v2_react.js"></script>

    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
