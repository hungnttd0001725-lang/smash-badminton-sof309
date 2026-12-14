<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<title>Customer 360° — BadmintonShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css" />
<style>
:root{
  --primary:#059669;
  --primary-hover:#047857;
  --accent:#10b981;
  --success:#10b981;
  --danger:#ef4444;
  --bg:#f8fafc;
  --surface:#ffffff;
  --surface2:#f1f5f9;
  --surface3:#e2e8f0;
  --text:#0f172a;
  --muted:#64748b;
  --border:#e2e8f0;
}
body{background: #060911;color:#0f172a;font-family:'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;margin:0;-webkit-font-smoothing:antialiased;}

.page-title{font-size:1.75rem;font-weight:800;color:#0f172a;letter-spacing:-0.03em;margin:0;}
.page-sub{color:var(--muted);font-size:.875rem;margin-top:.25rem;}

/* Search Card */
.search-card{background:var(--surface);border:1px solid var(--border);border-radius:20px;padding:1.75rem;margin-bottom:2rem;box-shadow:0 4px 20px -2px rgba(15,23,42,.05);}
.fc{background: rgba(15, 23, 42, 0.95);border:1.5px solid #cbd5e1;color:var(--text);border-radius:12px;padding:.75rem 1.1rem;width:100%;transition:all .2s;font-size:0.9rem;}
.fc:focus{outline:none;border-color:var(--primary);box-shadow:0 0 0 3px rgba(5,150,105,.15);}
.fc::placeholder{color:var(--muted);}
.sel{background: rgba(15, 23, 42, 0.95);border:1.5px solid #cbd5e1;color:var(--text);border-radius:12px;padding:.75rem 1rem;width:100%;transition:all .2s;font-size:0.9rem;}
.sel:focus{outline:none;border-color:var(--primary);box-shadow:0 0 0 3px rgba(5,150,105,.15);}
.sel option{background: rgba(15, 23, 42, 0.95);color:var(--text);}
.btn-go{background:linear-gradient(135deg,#059669,#047857);border:none;color:#fff;font-weight:700;padding:.75rem 1.5rem;border-radius:12px;cursor:pointer;width:100%;display:flex;align-items:center;justify-content:center;gap:.5rem;transition:all .2s;font-size:0.9rem;}
.btn-go:hover{transform:translateY(-1px);box-shadow:0 8px 25px rgba(5,150,105,.35);color:#fff;}

/* Alert */
.alert-err{border-radius:14px;padding:1rem 1.25rem;background:#fef2f2;border:1px solid #fecaca;color:#dc2626;display:flex;align-items:center;gap:.75rem;margin-bottom:1.75rem;font-weight:600;}

/* Profile Card */
.profile-card{background: rgba(15, 23, 42, 0.95);border:1px solid var(--border);border-radius:20px;padding:2rem;margin-bottom:1.75rem;box-shadow:0 4px 20px -2px rgba(15,23,42,.05);}
.avatar{width:76px;height:76px;border-radius:50%;background:linear-gradient(135deg,#059669,#10b981);display:flex;align-items:center;justify-content:center;font-size:1.85rem;font-weight:900;color:#fff;flex-shrink:0;box-shadow:0 0 0 4px rgba(5,150,105,.15);}
.pname{font-size:1.45rem;font-weight:800;color:#0f172a;}
.pid{font-family:'JetBrains Mono',monospace;font-size:.82rem;color:#059669;margin-top:.2rem;}
.badge-role{background: #0b1329;border:1px solid #cbd5e1;color:#475569;padding:.25rem .75rem;border-radius:20px;font-size:.75rem;font-weight:700;}
.badge-ok{background:#ecfdf5;border:1px solid #a7f3d0;color:#059669;padding:.25rem .75rem;border-radius:20px;font-size:.75rem;font-weight:700;}
.badge-lock{background:#fef2f2;border:1px solid #fecaca;color:#dc2626;padding:.25rem .75rem;border-radius:20px;font-size:.75rem;font-weight:700;}
.inforow{display:flex;align-items:flex-start;gap:.65rem;color:#475569;font-size:.88rem;margin-top:.55rem;}
.inforow i{color:#059669;width:18px;text-align:center;margin-top:2px;}
.mst-badge{font-family:'JetBrains Mono',monospace;background: rgba(245, 158, 11, 0.12);border:1px solid #fde68a;color:#d97706;padding:.25rem .75rem;border-radius:8px;font-size:.88rem;font-weight:700;}

/* Stats Grid */
.sgrid{display:grid;grid-template-columns:repeat(5,1fr);gap:1.1rem;margin-bottom:1.75rem;}
@media(max-width:1200px){.sgrid{grid-template-columns:repeat(3,1fr);}}
@media(max-width:768px){.sgrid{grid-template-columns:repeat(2,1fr);}}
.scard{background: rgba(15, 23, 42, 0.95);border:1px solid var(--border);border-radius:18px;padding:1.35rem 1rem;text-align:center;position:relative;overflow:hidden;transition:all .25s ease;box-shadow:0 4px 15px -2px rgba(15,23,42,.04);}
.scard:hover{transform:translateY(-3px);box-shadow:0 12px 25px -4px rgba(15,23,42,.08);border-color:#cbd5e1;}
.scard::after{content:"";position:absolute;bottom:0;left:0;right:0;height:4px;border-radius:0 0 16px 16px;}
.scard.bl::after{background:linear-gradient(90deg,#059669,#10b981);}
.scard.gr::after{background:linear-gradient(90deg,#10b981,#34d399);}
.scard.rd::after{background:linear-gradient(90deg,#ef4444,#f87171);}
.scard.am::after{background:linear-gradient(90deg,#f59e0b,#fbbf24);}
.scard.cy::after{background:linear-gradient(90deg,#06b6d4,#22d3ee);}
.sval{font-size:1.6rem;font-weight:900;letter-spacing:-.03em;color:#0f172a;}
.sval.sm{font-size:1.2rem;}
.slbl{font-size:.72rem;color:var(--muted);font-weight:700;margin-top:.35rem;text-transform:uppercase;letter-spacing:.05em;}

/* Section Card */
.sc{background: rgba(15, 23, 42, 0.95);border:1px solid var(--border);border-radius:20px;margin-bottom:1.75rem;overflow:hidden;box-shadow:0 4px 20px -2px rgba(15,23,42,.05);}
.sh{padding:1.2rem 1.6rem;border-bottom:1px solid var(--border);display:flex;align-items:center;justify-content:space-between;background: #060911;}
.st{font-size:1.05rem;font-weight:800;display:flex;align-items:center;gap:.65rem;color:#0f172a;}

/* Table */
.td{width:100%;border-collapse:collapse;font-size:.88rem;}
.td thead tr{background: #060911;}
.td th{padding:.85rem 1.1rem;text-align:left;font-size:.74rem;text-transform:uppercase;color:#475569;font-weight:700;letter-spacing:.04em;border-bottom:2px solid #e2e8f0;}
.td td{padding:1rem 1.1rem;border-bottom:1px solid #f1f5f9;vertical-align:middle;color:#1e293b;}
.td tbody tr:hover{background: #060911;}
.td tbody tr:last-child td{border-bottom:none;}
.mono{font-family:'JetBrains Mono',monospace;font-size:.82rem;}
.bv{background:#ecfdf5;color:#059669;border:1px solid #a7f3d0;padding:.25rem .7rem;border-radius:20px;font-size:.74rem;font-weight:700;}
.bh{background:#fef2f2;color:#dc2626;border:1px solid #fecaca;padding:.25rem .7rem;border-radius:20px;font-size:.74rem;font-weight:700;}
.tn{color:#d97706;font-weight:700;}
.tr{color:#dc2626;font-weight:700;}
.rk{width:28px;height:28px;border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-size:.78rem;font-weight:800;}
.r1{background:linear-gradient(135deg,#f59e0b,#d97706);color:#fff;}
.r2{background:linear-gradient(135deg,#9ca3af,#6b7280);color:#fff;}
.r3{background:linear-gradient(135deg,#cd7c3a,#92400e);color:#fff;}
.rn{background: #0b1329;color:#64748b;border:1px solid #e2e8f0;}

/* Search Result List */
.ri{display:flex;align-items:center;gap:1.1rem;padding:1.1rem 1.5rem;border-bottom:1px solid var(--border);text-decoration:none;color:inherit;transition:background .15s;}
.ri:hover{background:rgba(5,150,105,.05);}
.ri:last-child{border-bottom:none;}
.ra{width:44px;height:44px;border-radius:50%;background:linear-gradient(135deg,#059669,#10b981);display:flex;align-items:center;justify-content:center;font-weight:800;color:#fff;font-size:1rem;flex-shrink:0;}

/* Contribution Grid */
.contrib-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:1rem;padding:1.5rem;}
@media(max-width:1100px){.contrib-grid{grid-template-columns:repeat(2,1fr);}}
@media(max-width:600px){.contrib-grid{grid-template-columns:1fr;}}
.contrib-box{background: #060911;border:1px solid var(--border);border-radius:16px;padding:1.15rem;display:flex;align-items:center;gap:1rem;}
.contrib-icon{width:46px;height:46px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:1.35rem;flex-shrink:0;}
.contrib-val{font-size:1.15rem;font-weight:800;color:#0f172a;}
.contrib-lbl{font-size:.74rem;color:var(--muted);font-weight:600;margin-top:.15rem;text-transform:uppercase;letter-spacing:.04em;}

/* Accordion */
.acc .accordion-button{background: #060911;color:#0f172a;font-size:.9rem;font-weight:700;border:none;box-shadow:none;padding:1rem 1.4rem;}
.acc .accordion-button:not(.collapsed){background:rgba(5,150,105,.08);color:#059669;}
.acc .accordion-body{background: rgba(15, 23, 42, 0.95);padding:1.4rem;}
.acc .accordion-item{background: rgba(15, 23, 42, 0.95);border:1px solid var(--border)!important;border-radius:14px!important;margin-bottom:.75rem;overflow:hidden;}

/* Empty State */
.emp{text-align:center;padding:3.5rem 1.5rem;color:var(--muted);}
/* Info Table */
.itbl{width:100%;border-collapse:collapse;font-size:.88rem;}
.itbl td{padding:.75rem 1.1rem;border-bottom:1px solid #f1f5f9;vertical-align:top;}
.itbl td:first-child{color:#64748b;font-weight:600;width:40%;white-space:nowrap;}
.itbl tr:last-child td{border-bottom:none;}
</style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <div class="admin-shell">
        <!-- Sidebar Admin -->
        <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

        <!-- Main Content Wrapper (Header top, Content middle, Footer bottom) -->
        <div class="admin-main-wrap">
            <!-- Admin Top Header Info Bar -->
            <jsp:include page="/views/layout/admin_header_v2.jsp" />

            <!-- Main Content Container -->
            <main class="admin-main-content">

                <%-- Header Title & Action --%>
                <div class="d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3">
                    <div>
                        <h4 class="page-title"><i class="bi bi-person-lines-fill text-success me-2"></i>Customer 360°</h4>
                        <div class="page-sub">Tra cứu hồ sơ khách hàng toàn diện — Mã Số Thuế (MST), lịch sử hóa đơn, sản phẩm đã mua và đóng góp giá trị</div>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/customer360" class="btn btn-sm btn-outline-secondary rounded-pill px-3.5 py-2 fw-semibold d-inline-flex align-items-center gap-1.5 shadow-sm ">
                        <i class="bi bi-arrow-counterclockwise"></i>Tra cứu mới
                    </a>
                </div>


<%-- Search Card --%>
<div class="search-card">
  <div style="font-size:.95rem;font-weight:700;color:#059669;margin-bottom:1.1rem;display:flex;align-items:center;gap:.55rem;">
    <i class="bi bi-search"></i> Tra cứu khách hàng theo tiêu chí
  </div>
  <form method="get" action="${pageContext.request.contextPath}/admin/customer360" class="row g-3 align-items-end" id="searchForm">
    <div class="col-lg-3 col-md-4">
      <label class="form-label" style="color:var(--muted);font-size:.78rem;font-weight:600;text-transform:uppercase;letter-spacing:.04em;">Tiêu chí tra cứu</label>
      <select name="searchBy" id="searchBy" class="sel">
        <option value="mst"  <c:if test="${searchBy=='mst'||empty searchBy}">selected</c:if>>Mã số thuế (MST - Tra cứu chính xác)</option>
        <option value="name" <c:if test="${searchBy=='name'}">selected</c:if>>Tên / Email / SĐT / CCCD</option>
        <option value="id"   <c:if test="${searchBy=='id'}">selected</c:if>>Mã khách hàng (ID)</option>
      </select>
    </div>
    <div class="col-lg-7 col-md-5">
      <label class="form-label" style="color:var(--muted);font-size:.78rem;font-weight:600;text-transform:uppercase;letter-spacing:.04em;">Từ khóa tìm kiếm</label>
      <input type="text" name="keyword" id="keyword" value="${fn:escapeXml(keyword)}"
             placeholder="Nhập chính xác Mã Số Thuế (VD: 0312345678), Tên, SĐT, Email..."
             class="fc" autocomplete="off" autofocus>
    </div>
    <div class="col-lg-2 col-md-3">
      <button type="submit" class="btn-go" id="btnSearch">
        <i class="bi bi-search"></i> Tra cứu
      </button>
    </div>
  </form>
</div>

<%-- Error Alert --%>
<c:if test="${not empty errorMsg}">
  <div class="alert-err"><i class="bi bi-exclamation-circle-fill fs-5"></i><span>${fn:escapeXml(errorMsg)}</span></div>
</c:if>

<%-- Multiple search results list --%>
<c:if test="${not empty searchResults}">
  <div class="sc">
    <div class="sh">
      <div class="st"><i class="bi bi-people text-primary"></i> Chọn khách hàng từ kết quả tìm kiếm</div>
      <span class="badge" style="background:rgba(99,102,241,.18);color:#a5b4fc;font-size:.8rem;">${fn:length(searchResults)} kết quả</span>
    </div>
    <c:forEach var="u" items="${searchResults}">
      <a href="${pageContext.request.contextPath}/admin/customer360?searchBy=id&keyword=${u.maNguoiDung}" class="ri">
        <div class="ra">${fn:substring(fn:toUpperCase(u.hoTen),0,1)}</div>
        <div class="flex-grow-1">
          <div class="fw-semibold" style="color:var(--text);font-size:.95rem;">${fn:escapeXml(u.hoTen)}</div>
          <div style="font-size:.8rem;color:var(--muted);margin-top:.2rem;">
            ${fn:escapeXml(u.email)}&nbsp;&middot;&nbsp;${fn:escapeXml(u.soDienThoai)}
            <c:if test="${not empty u.maSoThue}">&nbsp;&middot;&nbsp;MST: <span class="mst-badge">${fn:escapeXml(u.maSoThue)}</span></c:if>
          </div>
        </div>
        <span class="mono" style="color:#818cf8;font-weight:700;">${u.maKhachHang}</span>
        <i class="bi bi-chevron-right text-muted ms-2"></i>
      </a>
    </c:forEach>
  </div>
</c:if>

<%-- Customer 360 Full Profile View --%>
<c:if test="${not empty customer}">

<%-- 1. THÔNG TIN KHÁCH HÀNG --%>
<div class="profile-card">
  <div class="d-flex align-items-start gap-4 flex-wrap">
    <c:set var="c360Avatar" value="" />
    <c:choose>
        <c:when test="${not empty customer.hinhAnh}">
            <c:set var="c360Avatar" value="${fn:startsWith(customer.hinhAnh, 'http') ? customer.hinhAnh : pageContext.request.contextPath.concat('/').concat(customer.hinhAnh)}" />
        </c:when>
        <c:when test="${not empty customer.avatarUrl and not fn:endsWith(customer.avatarUrl, 'default-avatar.svg')}">
            <c:set var="c360Avatar" value="${fn:startsWith(customer.avatarUrl, 'http') ? customer.avatarUrl : pageContext.request.contextPath.concat('/').concat(customer.avatarUrl)}" />
        </c:when>
        <c:when test="${not empty customer.username}">
            <c:set var="c360Avatar" value="${pageContext.request.contextPath}/assets/img/profile/${customer.maNguoiDung}_${customer.username}.jpg" />
        </c:when>
    </c:choose>
    <c:choose>
        <c:when test="${not empty c360Avatar}">
            <img src="${c360Avatar}" class="avatar" style="width: 76px; height: 76px; object-fit: cover; border-radius: 50%; box-shadow: 0 0 0 4px rgba(5,150,105,.15);" alt="${fn:escapeXml(customer.hoTen)}" onerror="this.style.display='none';this.nextElementSibling.style.display='flex';">
            <div class="avatar" style="display: none;">${fn:substring(fn:toUpperCase(customer.hoTen),0,1)}</div>
        </c:when>
        <c:otherwise>
            <div class="avatar">${fn:substring(fn:toUpperCase(customer.hoTen),0,1)}</div>
        </c:otherwise>
    </c:choose>
    <div class="flex-grow-1 min-w-0">
      <div class="d-flex align-items-center gap-2 flex-wrap mb-1">
        <div class="pname">${fn:escapeXml(customer.hoTen)}</div>
        <span class="badge-role">${fn:escapeXml(customer.vaiTro)}</span>
        <c:choose>
          <c:when test="${customer.diemThuong >= 100000}"><span class="badge rounded-pill px-2.5 py-1" style="background:#059669;color:#fff;font-size:0.8rem;">💎 Hạng Kim Cương</span></c:when>
          <c:when test="${customer.diemThuong >= 60000}"><span class="badge rounded-pill px-2.5 py-1" style="background:#d97706;color:#fff;font-size:0.8rem;">🥇 Hạng Vàng</span></c:when>
          <c:when test="${customer.diemThuong >= 30000}"><span class="badge rounded-pill px-2.5 py-1" style="background:#4f46e5;color:#fff;font-size:0.8rem;">🔷 Hạng Titan</span></c:when>
          <c:when test="${customer.diemThuong >= 15000}"><span class="badge rounded-pill px-2.5 py-1" style="background:#0284c7;color:#fff;font-size:0.8rem;">🥈 Hạng Bạc</span></c:when>
          <c:otherwise><span class="badge rounded-pill px-2.5 py-1" style="background:#64748b;color:#fff;font-size:0.8rem;">🥉 Hạng Đồng</span></c:otherwise>
        </c:choose>
        <c:choose>
          <c:when test="${customer.trangThai=='Active'}">
            <span class="badge-ok"><i class="bi bi-check-circle-fill me-1"></i>Hoạt động</span>
          </c:when>
          <c:otherwise>
            <span class="badge-lock"><i class="bi bi-lock-fill me-1"></i>Đã khóa</span>
          </c:otherwise>
        </c:choose>
      </div>
      <div class="pid">${fn:escapeXml(customer.maKhachHang)}&nbsp;&middot;&nbsp;ID Hệ thống: #${customer.maNguoiDung}</div>
      <div class="row mt-3 g-2">
        <div class="col-md-6">
          <div class="inforow"><i class="bi bi-envelope-fill"></i><span>Email: <strong>${fn:escapeXml(customer.email)}</strong></span></div>
          <div class="inforow"><i class="bi bi-telephone-fill"></i><span>SĐT: <strong>${fn:escapeXml(customer.soDienThoai)}</strong></span></div>
          <c:if test="${not empty customer.diaChi}">
            <div class="inforow"><i class="bi bi-geo-alt-fill"></i><span>Địa chỉ: <strong>${fn:escapeXml(customer.diaChi)}</strong></span></div>
          </c:if>
        </div>
        <div class="col-md-6">
          <div class="inforow">
            <i class="bi bi-building-fill" style="color:#f59e0b;"></i>
            <span>Mã Số Thuế:
              <c:choose>
                <c:when test="${not empty customer.maSoThue}">
                  <span class="mst-badge">${fn:escapeXml(customer.maSoThue)}</span>
                </c:when>
                <c:otherwise>
                  <span class="text-muted fst-italic">Chưa cập nhật</span>
                </c:otherwise>
              </c:choose>
            </span>
          </div>
          <c:if test="${not empty customer.cccd}">
            <div class="inforow"><i class="bi bi-person-vcard-fill"></i><span>CCCD: <strong>${fn:escapeXml(customer.cccd)}</strong></span></div>
          </c:if>
          <c:if test="${not empty customer.ngayTao}">
            <div class="inforow"><i class="bi bi-calendar3"></i><span>Ngày tạo tài khoản: <strong><fmt:formatDate value="${customer.ngayTao}" pattern="dd/MM/yyyy HH:mm:ss"/></strong></span></div>
          </c:if>
          <div class="inforow"><i class="bi bi-star-fill" style="color:#f59e0b;"></i><span>Điểm thưởng tích lũy: <strong style="color:#fbbf24;">${customer.diemThuong}</strong> điểm</span></div>
        </div>
      </div>
    </div>
    <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-sm"
       style="background:rgba(99,102,241,.18);border:1px solid rgba(99,102,241,.35);color:#a5b4fc;border-radius:8px;padding:.5rem 1rem;text-decoration:none;white-space:nowrap;">
      <i class="bi bi-pencil-fill me-1"></i>Quản lý tài khoản
    </a>
  </div>
</div>

<%-- 2. TỔNG QUAN CUSTOMER 360° (Cards VIP PRO) --%>
<div class="sgrid">
  <div class="scard bl vip-pro-card">
    <div style="font-size:1.6rem;margin-bottom:.4rem;">🧾</div>
    <div class="sval"><span class="counter-val" data-count="${tongHoaDon}">${tongHoaDon}</span></div>
    <div class="slbl">Tổng số hóa đơn</div>
  </div>
  <div class="scard cy vip-pro-card">
    <div style="font-size:1.6rem;margin-bottom:.4rem;">📦</div>
    <div class="sval"><span class="counter-val" data-count="${tongDonHang}">${tongDonHang}</span></div>
    <div class="slbl">Tổng số đơn hàng</div>
  </div>
  <div class="scard gr vip-pro-card">
    <div style="font-size:1.6rem;margin-bottom:.4rem;">🏸</div>
    <div class="sval"><span class="counter-val" data-count="${tongSanPhamDistinct}">${tongSanPhamDistinct}</span></div>
    <div class="slbl">Sản phẩm đã mua (loại)</div>
  </div>
  <div class="scard cy vip-pro-card">
    <div style="font-size:1.6rem;margin-bottom:.4rem;">🔢</div>
    <div class="sval"><span class="counter-val" data-count="${tongSanPhamMua}">${tongSanPhamMua}</span></div>
    <div class="slbl">Tổng số lượng SP</div>
  </div>
  <div class="scard am vip-pro-card">
    <div style="font-size:1.6rem;margin-bottom:.4rem;">💰</div>
    <div class="sval sm"><span class="counter-val" data-count="${tongThanhToan}" data-suffix=" đồng"><fmt:formatNumber value="${tongThanhToan}" pattern="#,###"/> đồng</span></div>
    <div class="slbl">Đã thanh toán</div>
  </div>
</div>

<%-- 3. ĐÓNG GÓP / GIÁ TRỊ KHÁCH HÀNG CHO WEBSITE --%>
<div class="sc">
  <div class="sh">
    <div class="st"><i class="bi bi-trophy-fill text-warning"></i> Đóng góp & Giá trị khách hàng cho Website</div>
    <span class="badge" style="background:rgba(245,158,11,.15);color:#fbbf24;font-size:.8rem;">Thống kê thực tế từ DB</span>
  </div>
  <div class="contrib-grid">
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(99,102,241,.15);color:#818cf8;"><i class="bi bi-cash-stack"></i></div>
      <div>
        <div class="contrib-val"><fmt:formatNumber value="${tongTienHang}" pattern="#,###"/> đồng</div>
        <div class="contrib-lbl">Tổng giá trị mua hàng</div>
      </div>
    </div>
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(160,185,129,.15);color:#34d399;"><i class="bi bi-wallet2"></i></div>
      <div>
        <div class="contrib-val" style="color:#34d399;"><fmt:formatNumber value="${tongThanhToan}" pattern="#,###"/> đồng</div>
        <div class="contrib-lbl">Tổng tiền đã thanh toán</div>
      </div>
    </div>
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(239,68,68,.15);color:#f87171;"><i class="bi bi-tag-fill"></i></div>
      <div>
        <div class="contrib-val" style="color:#f87171;">− <fmt:formatNumber value="${tongTienGiam}" pattern="#,###"/> đồng</div>
        <div class="contrib-lbl">Tổng giảm giá đã dùng</div>
      </div>
    </div>
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(6,182,212,.15);color:#22d3ee;"><i class="bi bi-truck"></i></div>
      <div>
        <div class="contrib-val"><fmt:formatNumber value="${tongPhiVanChuyen}" pattern="#,###"/> đồng</div>
        <div class="contrib-lbl">Tổng phí vận chuyển</div>
      </div>
    </div>
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(245,158,11,.15);color:#fbbf24;"><i class="bi bi-bag-check-fill"></i></div>
      <div>
        <div class="contrib-val">${tongDonHopLe} lần</div>
        <div class="contrib-lbl">Số lần mua hàng thành công</div>
      </div>
    </div>
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(168,85,247,.15);color:#c084fc;"><i class="bi bi-award-fill"></i></div>
      <div>
        <div class="contrib-val">${customer.diemThuong} điểm</div>
        <div class="contrib-lbl">Điểm thưởng hiện tại</div>
      </div>
    </div>
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(59,130,246,.15);color:#60a5fa;"><i class="bi bi-calendar-check"></i></div>
      <div>
        <div class="contrib-val" style="font-size:.95rem;">
          <c:choose>
            <c:when test="${not empty ngayMuaDauTien}"><fmt:formatDate value="${ngayMuaDauTien}" pattern="dd/MM/yyyy HH:mm:ss"/></c:when>
            <c:otherwise>Chưa có</c:otherwise>
          </c:choose>
        </div>
        <div class="contrib-lbl">Ngày mua đầu tiên</div>
      </div>
    </div>
    <div class="contrib-box">
      <div class="contrib-icon" style="background:rgba(236,72,153,.15);color:#f472b6;"><i class="bi bi-clock-history"></i></div>
      <div>
        <div class="contrib-val" style="font-size:.95rem;">
          <c:choose>
            <c:when test="${not empty ngayMuaGanNhat}"><fmt:formatDate value="${ngayMuaGanNhat}" pattern="dd/MM/yyyy HH:mm:ss"/></c:when>
            <c:otherwise>Chưa có</c:otherwise>
          </c:choose>
        </div>
        <div class="contrib-lbl">Ngày mua gần nhất</div>
      </div>
    </div>
  </div>
</div>

<%-- 4. TỔNG QUAN TÀI CHÍNH CHI TIẾT --%>
<div class="sc">
  <div class="sh">
    <div class="st"><i class="bi bi-calculator-fill text-warning"></i> Tổng quan tài chính (chỉ tính đơn hợp lệ)</div>
  </div>
  <div class="p-3 table-responsive">
    <table class="itbl">
      <tr><td>Tổng tiền hàng (chưa trừ giảm giá):</td>
          <td class="fw-semibold"><fmt:formatNumber value="${tongTienHang}" pattern="#,###"/> đồng</td></tr>
      <tr><td>Tổng giảm giá / chiết khấu:</td>
          <td style="color:#f87171;font-weight:600;">− <fmt:formatNumber value="${tongTienGiam}" pattern="#,###"/> đồng</td></tr>
      <tr><td>Tổng phí vận chuyển:</td>
          <td><fmt:formatNumber value="${tongPhiVanChuyen}" pattern="#,###"/> đồng</td></tr>
      <tr style="background:rgba(5,150,105,.07);">
        <td class="fw-bold" style="color:#059669;font-size:.95rem;">TỔNG KHÁCH ĐÃ THANH TOÁN:</td>
        <td class="fw-bold tn" style="font-size:1.15rem;"><fmt:formatNumber value="${tongThanhToan}" pattern="#,###"/> đồng</td>
      </tr>
    </table>
  </div>
</div>

<%-- 5. TOÀN BỘ DANH SÁCH SẢN PHẨM ĐÃ MUA (Gộp trùng chuẩn xác) --%>
<c:if test="${not empty sanPhamList}">
<div class="sc">
  <div class="sh">
    <div class="st"><i class="bi bi-box-seam-fill text-primary"></i> Toàn bộ sản phẩm đã mua (Tổng hợp từ tất cả hóa đơn)</div>
    <span class="badge" style="background:rgba(16,185,129,.15);color:#34d399;font-size:.8rem;">${fn:length(sanPhamList)} sản phẩm khác nhau</span>
  </div>
  <div style="overflow-x:auto;">
  <table class="td" style="min-width: 850px;">
    <thead><tr>
      <th style="width:48px;" class="text-nowrap">STT</th>
      <th style="width:110px;" class="text-nowrap">Mã SP</th>
      <th style="min-width:240px;">Tên sản phẩm (Snapshot hóa đơn)</th>
      <th class="text-center text-nowrap" style="width:100px;">ĐVT</th>
      <th class="text-center text-nowrap" style="width:110px;">Tổng số lượng</th>
      <th class="text-end text-nowrap" style="width:150px;">Đơn giá snapshot</th>
      <th class="text-end text-nowrap" style="width:160px;">Tổng thành tiền</th>
    </tr></thead>
    <tbody>
      <c:forEach var="entry" items="${sanPhamList}" varStatus="vs">
      <tr>
        <td class="text-center text-nowrap">
          <c:choose>
            <c:when test="${vs.index==0}"><span class="rk r1">1</span></c:when>
            <c:when test="${vs.index==1}"><span class="rk r2">2</span></c:when>
            <c:when test="${vs.index==2}"><span class="rk r3">3</span></c:when>
            <c:otherwise><span class="rk rn">${vs.index+1}</span></c:otherwise>
          </c:choose>
        </td>
        <td class="text-nowrap"><span class="mono" style="color:#4f46e5;font-weight:700;">${fn:escapeXml(entry.value[4])}</span></td>
        <td class="fw-semibold">${fn:escapeXml(entry.value[3])}</td>
        <td class="text-center text-nowrap" style="color:var(--muted);">${fn:escapeXml(entry.value[5])}</td>
        <td class="text-center text-nowrap">
          <span class="badge" style="background:#eef2ff;color:#4338ca;border:1px solid #c7d2fe;padding:.3rem .8rem;border-radius:20px;font-weight:700;">${entry.value[0]}</span>
        </td>
        <td class="text-end text-nowrap" style="color:var(--muted);"><fmt:formatNumber value="${entry.value[2]}" pattern="#,###"/>&nbsp;đồng</td>
        <td class="text-end tn text-nowrap"><fmt:formatNumber value="${entry.value[1]}" pattern="#,###"/>&nbsp;đồng</td>
      </tr>
      </c:forEach>
      <%-- Summary Footer --%>
      <tr class="total-row" style="background:#eef2ff;font-weight:700;">
        <td colspan="4" class="text-end text-nowrap" style="color:#4338ca;">TỔNG CỘNG SẢN PHẨM:</td>
        <td class="text-center text-nowrap" style="color:#4338ca;font-weight:800;">${tongSanPhamMua}</td>
        <td></td>
        <td class="text-end tn text-nowrap" style="font-size:1rem;"><fmt:formatNumber value="${tongTienHang}" pattern="#,###"/>&nbsp;đồng</td>
      </tr>
      <tr class="total-row" style="background:rgba(239,68,68,.06);">
        <td colspan="6" class="text-end text-nowrap" style="color:#f87171;">Tổng chiết khấu / giảm giá:</td>
        <td class="text-end text-nowrap" style="color:#f87171;font-weight:700;">− <fmt:formatNumber value="${tongTienGiam}" pattern="#,###"/>&nbsp;đồng</td>
      </tr>
      <tr class="total-row" style="background:rgba(16,185,129,.06);">
        <td colspan="6" class="text-end text-nowrap" style="color:#34d399;">Tổng phí vận chuyển:</td>
        <td class="text-end text-nowrap" style="color:#34d399;font-weight:700;"><fmt:formatNumber value="${tongPhiVanChuyen}" pattern="#,###"/>&nbsp;đồng</td>
      </tr>
      <tr class="total-row" style="background:#ecfdf5;font-size:.95rem;">
        <td colspan="6" class="text-end text-nowrap" style="color:#059669;font-weight:900;">TỔNG KHÁCH ĐÃ THANH TOÁN (HỢP LỆ):</td>
        <td class="text-end tn text-nowrap" style="font-size:1.15rem;font-weight:900;"><fmt:formatNumber value="${tongThanhToan}" pattern="#,###"/>&nbsp;đồng</td>
      </tr>
    </tbody>
  </table>
  </div>
</div>
</c:if>

<%-- 6. LỊCH SỬ HÓA ĐƠN ĐIỆN TỬ --%>
<div class="sc">
  <div class="sh">
    <div class="st"><i class="bi bi-receipt-cutoff text-warning"></i> Lịch sử hóa đơn điện tử (${fn:length(hoaDons)} hóa đơn)</div>
    <span class="badge" style="background:rgba(245,158,11,.15);color:#fcd34d;font-size:.8rem;">Toàn bộ lịch sử</span>
  </div>
  <c:choose>
    <c:when test="${empty hoaDons}">
      <div class="emp"><i class="bi bi-receipt d-block mb-2" style="font-size:2.8rem;opacity:.3;"></i>Khách hàng chưa có hóa đơn nào</div>
    </c:when>
    <c:otherwise>
    <div class="accordion acc p-3" id="invAcc">
      <c:forEach var="hd" items="${hoaDons}" varStatus="vs">
      <div class="accordion-item">
        <h2 class="accordion-header">
          <button class="accordion-button ${vs.index > 0 ? 'collapsed' : ''}" type="button"
                  data-bs-toggle="collapse" data-bs-target="#inv${hd.maHoaDon}" aria-expanded="${vs.index==0}">
            <div class="d-flex align-items-center gap-3 w-100 flex-wrap">
              <span class="mono" style="color:#4f46e5;font-weight:800;background:#eef2ff;padding:.15rem .55rem;border-radius:6px;border:1px solid #c7d2fe;">${fn:escapeXml(hd.soHoaDon)}</span>
              <span style="font-size:.8rem;color:var(--muted);">
                <i class="bi bi-clock me-1"></i><fmt:formatDate value="${hd.ngayLap}" pattern="dd/MM/yyyy HH:mm:ss"/>
              </span>
              <span style="font-size:.8rem;color:var(--muted);"><i class="bi bi-box me-1"></i>Đơn hàng: #${hd.maDonHang}</span>
              <span class="badge" style="background:#eef2ff;color:#3730a3;border:1px solid #c7d2fe;font-size:.8rem;font-weight:600;">
                <i class="bi bi-person-fill me-1" style="color:#4f46e5;"></i>${fn:escapeXml(not empty hd.tenKhachHang ? hd.tenKhachHang : customer.hoTen)}
              </span>
              <c:choose>
                <c:when test="${fn:containsIgnoreCase(hd.trangThai,'hủy') || fn:containsIgnoreCase(hd.trangThai,'huy')}">
                  <span class="bh ms-auto me-2 text-nowrap">${fn:escapeXml(hd.trangThai)}</span>
                  <span class="tr text-nowrap"><fmt:formatNumber value="${hd.tongThanhToan}" pattern="#,###"/>&nbsp;đồng</span>
                </c:when>
                <c:otherwise>
                  <span class="bv ms-auto me-2 text-nowrap">${fn:escapeXml(hd.trangThai)}</span>
                  <span class="tn text-nowrap"><fmt:formatNumber value="${hd.tongThanhToan}" pattern="#,###"/>&nbsp;đồng</span>
                </c:otherwise>
              </c:choose>
            </div>
          </button>
        </h2>
        <div id="inv${hd.maHoaDon}" class="accordion-collapse collapse ${vs.index==0?'show':''}">
          <div class="accordion-body">
            <%-- Meta info --%>
            <div class="row g-3 mb-3" style="font-size:.84rem;">
              <div class="col-sm-6 col-md-3">
                <div style="color:var(--muted);">Khách hàng (Snapshot)</div>
                <div class="fw-bold" style="color:#0f172a;"><i class="bi bi-person-circle text-info me-1"></i>${fn:escapeXml(not empty hd.tenKhachHang ? hd.tenKhachHang : customer.hoTen)}</div>
              </div>
              <div class="col-sm-6 col-md-3">
                <div style="color:var(--muted);">Mã tra cứu hóa đơn</div>
                <div class="mono" style="color:#4f46e5;font-weight:800;background:#eef2ff;display:inline-block;padding:.1rem .45rem;border-radius:6px;border:1px solid #c7d2fe;">${fn:escapeXml(hd.maTraCuu)}</div>
              </div>
              <div class="col-sm-6 col-md-3">
                <div style="color:var(--muted);">Số hóa đơn / Mẫu số</div>
                <div class="mono">${fn:escapeXml(hd.soHoaDon)} / ${fn:escapeXml(hd.mauSo)}</div>
              </div>
              <div class="col-sm-6 col-md-3">
                <div style="color:var(--muted);">Phương thức thanh toán</div>
                <div class="fw-semibold">${fn:escapeXml(hd.phuongThucThanhToan)}</div>
              </div>
              <c:if test="${not empty hd.maSoThueKhachHang}">
              <div class="col-sm-6 col-md-3">
                <div style="color:var(--muted);">MST mua hàng snapshot</div>
                <div><span class="mst-badge">${fn:escapeXml(hd.maSoThueKhachHang)}</span></div>
              </div>
              </c:if>
              <c:if test="${not empty hd.soDienThoaiKhachHang or not empty hd.diaChiKhachHang}">
              <div class="col-12 mt-1" style="color:var(--muted);font-size:.8rem;">
                <c:if test="${not empty hd.soDienThoaiKhachHang}">
                  <span class="me-3"><i class="bi bi-telephone me-1 text-success"></i>${fn:escapeXml(hd.soDienThoaiKhachHang)}</span>
                </c:if>
                <c:if test="${not empty hd.diaChiKhachHang}">
                  <span><i class="bi bi-geo-alt me-1 text-warning"></i>${fn:escapeXml(hd.diaChiKhachHang)}</span>
                </c:if>
              </div>
              </c:if>
            </div>
            <%-- Financial breakdown --%>
            <div class="row g-2 mb-3 p-2" style="background:rgba(255,255,255,.02);border-radius:8px;font-size:.84rem;">
              <div class="col-sm-3">
                <div style="color:var(--muted);">Tiền hàng:</div>
                <div class="fw-semibold text-nowrap"><fmt:formatNumber value="${hd.tongTienHang}" pattern="#,###"/>&nbsp;đồng</div>
              </div>
              <div class="col-sm-3">
                <div style="color:var(--muted);">Giảm giá:</div>
                <div style="color:#f87171;font-weight:600;" class="text-nowrap">− <fmt:formatNumber value="${hd.tienGiam}" pattern="#,###"/>&nbsp;đồng</div>
              </div>
              <div class="col-sm-3">
                <div style="color:var(--muted);">Phí ship:</div>
                <div class="text-nowrap"><fmt:formatNumber value="${hd.phiVanChuyen}" pattern="#,###"/>&nbsp;đồng</div>
              </div>
              <div class="col-sm-3">
                <div style="color:var(--muted);">Tổng thanh toán:</div>
                <div class="fw-bold tn text-nowrap" style="font-size:.95rem;"><fmt:formatNumber value="${hd.tongThanhToan}" pattern="#,###"/>&nbsp;đồng</div>
              </div>
            </div>
            <%-- Line items --%>
            <c:if test="${not empty hd.chiTietList}">
            <div style="overflow-x:auto;">
            <table class="td" style="font-size:.84rem; min-width: 650px;">
              <thead><tr>
                <th style="width:110px;" class="text-nowrap">Mã SP</th>
                <th style="min-width:200px;">Sản phẩm (Snapshot thời điểm mua)</th>
                <th class="text-center text-nowrap" style="width:90px;">Số lượng</th>
                <th class="text-end text-nowrap" style="width:140px;">Đơn giá</th>
                <th class="text-end text-nowrap" style="width:150px;">Thành tiền</th>
              </tr></thead>
              <tbody>
                <c:forEach var="item" items="${hd.chiTietList}">
                <tr>
                  <td class="mono text-nowrap" style="color:#4f46e5;font-weight:700;">${fn:escapeXml(item.maSanPhamSnapshot)}</td>
                  <td class="fw-semibold">${fn:escapeXml(item.tenSanPhamSnapshot)}</td>
                  <td class="text-center text-nowrap">${item.soLuong}</td>
                  <td class="text-end text-nowrap" style="color:var(--muted);"><fmt:formatNumber value="${item.donGia}" pattern="#,###"/>&nbsp;đồng</td>
                  <td class="text-end tn text-nowrap"><fmt:formatNumber value="${item.thanhTien}" pattern="#,###"/>&nbsp;đồng</td>
                </tr>
                </c:forEach>
              </tbody>
            </table>
            </div>
            </c:if>
            <%-- Invoice action buttons --%>
            <div class="d-flex justify-content-between align-items-center mt-3 flex-wrap gap-2">
              <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/order/invoice?id=${hd.maDonHang}"
                   style="background:#eef2ff;border:1px solid #c7d2fe;color:#4338ca;border-radius:8px;padding:.4rem .9rem;text-decoration:none;font-size:.84rem;font-weight:600;">
                  <i class="bi bi-printer-fill me-1"></i>In / Xuất PDF Hóa đơn
                </a>
                <a href="${pageContext.request.contextPath}/admin/orders?id=${hd.maDonHang}"
                   style="background:rgba(255,255,255,.06);border:1px solid rgba(255,255,255,.1);color:var(--text);border-radius:8px;padding:.4rem .9rem;text-decoration:none;font-size:.84rem;">
                  <i class="bi bi-box-arrow-up-right me-1"></i>Xem đơn hàng
                </a>
              </div>
              <div class="fw-bold tn text-nowrap" style="font-size:.95rem;">Tổng hóa đơn: <fmt:formatNumber value="${hd.tongThanhToan}" pattern="#,###"/>&nbsp;đồng</div>
            </div>
          </div>
        </div>
      </div>
      </c:forEach>
    </div>
    </c:otherwise>
  </c:choose>
</div>

</c:if><%-- end customer --%>

<%-- Initial Empty State --%>
<c:if test="${empty customer && empty searchResults && empty errorMsg && empty keyword}">
<div class="sc">
  <div class="emp" style="padding:4.5rem 2rem;">
    <i class="bi bi-person-lines-fill d-block mb-3"
       style="font-size:4.2rem;background:linear-gradient(135deg,#059669,#10b981);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;"></i>
    <h3 class="fw-bold" style="color:var(--text);">Tra cứu Customer 360° theo Mã Số Thuế</h3>
    <p class="mt-2" style="max-width:500px;margin:.6rem auto 0;color:var(--muted);font-size:.92rem;">
      Nhập chính xác Mã Số Thuế (MST) của khách hàng để hiển thị toàn diện: thông tin khách hàng, tổng hợp tài chính, toàn bộ hóa đơn điện tử và danh sách sản phẩm đã mua.
    </p>
    <div class="mt-3 d-flex justify-content-center gap-3 flex-wrap" style="font-size:.85rem;color:var(--muted);">
      <span><i class="bi bi-building-fill me-1" style="color:#f59e0b;"></i>Tra cứu theo MST</span>
      <span>&middot;</span>
      <span><i class="bi bi-person-fill me-1" style="color:#059669;"></i>Tìm theo Tên/Email</span>
      <span>&middot;</span>
      <span><i class="bi bi-telephone-fill me-1" style="color:#06b6d4;"></i>Tìm theo SĐT</span>
      <span>&middot;</span>
      <span><i class="bi bi-fingerprint me-1" style="color:#10b981;"></i>Tìm theo CCCD</span>
    </div>
  </div>
</div>
</c:if>

            </main>

            <!-- Footer at bottom -->
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
<script>
document.getElementById('keyword').focus();
document.getElementById('searchForm').addEventListener('submit', function() {
  var btn = document.getElementById('btnSearch');
  btn.disabled = true;
  btn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span> Đang tra cứu...';
});
</script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
