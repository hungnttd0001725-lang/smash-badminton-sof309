<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Admin Dashboard - Quản lý sản phẩm Badminton Shop">
    <title>Quản Lý Sản Phẩm - Admin Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" crossorigin="anonymous">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260930_v9">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
            --primary-gradient: linear-gradient(135deg, #059669 0%, #10b981 100%);
            --bg-body: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --border-card: #cbd5e1;
        }
        
        body { 
            background: var(--bg-body);
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; 
            color: var(--text-main);
            -webkit-font-smoothing: antialiased;
        }
        
        /* Hiệu ứng Modern Card cao cấp, viền tinh tế */
        .modern-card { 
            border: 1px solid var(--border-card);
            border-radius: 20px; 
            box-shadow: 0 10px 25px -5px rgba(15, 23, 42, 0.05), 0 8px 10px -6px rgba(15, 23, 42, 0.03);
            background: var(--card-bg); 
            transition: all 0.3s ease; 
            overflow: hidden; 
        }
        .modern-card:hover { 
            box-shadow: 0 20px 35px -10px rgba(79, 70, 229, 0.1), 0 10px 15px -5px rgba(15, 23, 42, 0.04);
            border-color: #94a3b8;
        }
        
        /* Form tìm kiếm & bộ lọc */
        .filter-container .form-control, .filter-container .form-select { 
            border-radius: 12px;
            border: 1.5px solid var(--border-color); 
            padding: 0.75rem 1rem; 
            font-size: 0.9rem; 
            background-color: #060911;
            color: var(--text-main);
            transition: all 0.2s ease;
        }
        .filter-container .form-control:focus, .filter-container .form-select:focus { 
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.12);
            border-color: var(--bs-primary); 
            background-color: rgba(15, 23, 42, 0.9);
        }

        /* Thẻ thống kê nhỏ */
        .mini-stat-card {
            border: 1px solid var(--border-card);
            border-radius: 20px;
            background: var(--card-bg);
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.03);
            transition: all 0.3s ease;
        }
        .mini-stat-card:hover {
            transform: translateY(-4px);
            border-color: #818cf8;
            box-shadow: 0 12px 24px -6px rgba(79, 70, 229, 0.12);
        }

        /* Bảng dữ liệu sản phẩm */
        .product-table th { 
            font-size: 0.75rem;
            font-weight: 700; 
            text-transform: uppercase; 
            letter-spacing: 0.05em; 
            color: #475569; 
            background: #060911; 
            border-bottom: 2px solid var(--border-color); 
            padding: 1rem 1.25rem;
        }
        .product-table td { 
            padding: 1.1rem 1.25rem;
            vertical-align: middle; 
            border-bottom: 1px solid #f1f5f9; 
            font-size: 0.9rem;
        }
        .product-table tbody tr { 
            transition: background-color 0.2s ease;
        }
        .product-table tbody tr:hover { 
            background-color: #060911; 
        }
        
        /* ── Hình ảnh sản phẩm hình vuông nhỏ gọn (Square Thumbnail 50x50) ── */
        .product-thumb-container {
            position: relative !important;
            width: 50px !important;
            height: 50px !important;
            min-width: 50px !important;
            max-width: 50px !important;
            min-height: 50px !important;
            max-height: 50px !important;
            aspect-ratio: 1 / 1 !important;
            flex: 0 0 50px !important;
            flex-shrink: 0 !important;
            border-radius: 10px !important;
            cursor: pointer !important;
            overflow: hidden !important;
            background: rgba(15, 23, 42, 0.9) !important;
            border: 1.5px solid #cbd5e1 !important;
            box-shadow: 0 2px 4px rgba(15, 23, 42, 0.06) !important;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            padding: 0 !important;
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1) !important;
        }
        .product-thumb-container:hover {
            border-color: #059669 !important;
            transform: scale(1.06) !important;
            box-shadow: 0 6px 14px rgba(5, 150, 105, 0.2) !important;
        }
        .product-thumb-container img,
        .product-thumb-container .product-img { 
            width: 100% !important;
            height: 100% !important; 
            max-width: 100% !important;
            max-height: 100% !important;
            border-radius: 8px !important; 
            object-fit: cover !important; 
            object-position: center center !important;
            border: none !important; 
            background: rgba(15, 23, 42, 0.9) !important;
            padding: 0 !important;
            box-shadow: none !important;
            display: block;
            transition: transform 0.2s ease !important;
        }
        .product-thumb-container img.d-none,
        .product-thumb-container .product-img.d-none,
        .product-thumb-container img:not([src]),
        .product-thumb-container img[src=""] {
            display: none !important;
            visibility: hidden !important;
        }
        .no-img-badge-box {
            width: 100% !important;
            height: 100% !important;
            border-radius: 8px !important;
            background: #060911 !important;
            border: 1.5px dashed #cbd5e1 !important;
            opacity: 0.85 !important;
            transition: all 0.2s ease !important;
            user-select: none !important;
            display: flex !important;
            flex-direction: column !important;
            align-items: center !important;
            justify-content: center !important;
            text-align: center !important;
        }
        .no-img-badge-box.d-none {
            display: none !important;
        }
        .product-thumb-container:hover .no-img-badge-box {
            opacity: 1 !important;
            border-color: #10b981 !important;
            background: #f0fdf4 !important;
        }
        .product-thumb-container:hover .no-img-badge-box i,
        .product-thumb-container:hover .no-img-badge-box span {
            color: #059669 !important;
        }
        .thumb-upload-overlay {
            position: absolute !important;
            top: 0 !important; left: 0 !important; right: 0 !important; bottom: 0 !important;
            background: rgba(15, 23, 42, 0.65) !important;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            opacity: 0 !important;
            transition: opacity 0.2s ease !important;
            border-radius: 8px !important;
            z-index: 2 !important;
        }
        .product-thumb-container:hover .thumb-upload-overlay {
            opacity: 1 !important;
        }
        .thumb-spinner-overlay {
            position: absolute !important;
            top: 0 !important; left: 0 !important; right: 0 !important; bottom: 0 !important;
            background: rgba(255, 255, 255, 0.92) !important;
            display: none !important;
            align-items: center !important;
            justify-content: center !important;
            border-radius: 8px !important;
            z-index: 10 !important;
        }
        .thumb-spinner-overlay.is-uploading {
            display: flex !important;
        }

        /* Drag & Drop row styles */
        .product-row-dropzone {
            transition: background-color 0.2s ease, outline 0.2s ease;
            position: relative;
        }
        .product-row-dropzone.drag-active {
            background-color: #ecfdf5 !important;
            outline: 2px dashed #059669 !important;
            outline-offset: -2px;
        }

        /* ── Thương hiệu chữ đẹp, rõ ràng, sang trọng (Brand Badge) ── */
        .brand-badge-modern {
            display: inline-flex !important;
            align-items: center !important;
            gap: 7px !important;
            padding: 5px 13px !important;
            background: rgba(15, 23, 42, 0.9) !important;
            border: 1.5px solid rgba(16, 185, 129, 0.5) !important;
            border-radius: 20px !important;
            box-shadow: 0 1px 3px rgba(5, 150, 105, 0.1) !important;
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1) !important;
            white-space: nowrap !important;
        }
        .brand-badge-modern:hover {
            border-color: #047857 !important;
            background: #ecfdf5 !important;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.2) !important;
            transform: translateY(-1px) !important;
        }
        .brand-dot {
            width: 8px !important;
            height: 8px !important;
            border-radius: 50% !important;
            background: #059669 !important;
            box-shadow: 0 0 0 2px rgba(5, 150, 105, 0.25) !important;
            flex-shrink: 0 !important;
        }
        .brand-text {
            font-size: 0.85rem !important;
            font-weight: 800 !important;
            color: #ffffff !important;
            letter-spacing: 0.3px !important;
        }
        .brand-badge-empty {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 10px;
            background: rgba(15, 23, 42, 0.6);
            border: 1px dashed #cbd5e1;
            border-radius: 8px;
            font-size: 0.76rem;
            font-weight: 500;
            color: #64748b;
        }
        [data-theme="dark"] .brand-badge-modern {
            background: #1e293b;
            border-color: #334155;
        }
        [data-theme="dark"] .brand-badge-modern .brand-text {
            color: #f1f5f9;
        }
        [data-theme="dark"] .brand-badge-modern:hover {
            background: rgba(16, 185, 129, 0.15);
            border-color: #10b981;
        }
        [data-theme="dark"] .brand-badge-empty {
            background: #0f172a;
            border-color: #334155;
            color: #94a3b8;
        }
        .drag-drop-banner {
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.12) 0%, rgba(6, 182, 212, 0.08) 100%) !important;
            border: 1px solid rgba(16, 185, 129, 0.35) !important;
            color: #f8fafc !important;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.35), inset 0 1px 0 rgba(255, 255, 255, 0.1) !important;
            border-radius: 14px;
            padding: 14px 20px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
        }
        
        /* Nút thao tác */
        .btn-action { 
            width: 36px;
            height: 36px; 
            border-radius: 10px; 
            display: inline-flex; 
            align-items: center; 
            justify-content: center; 
            transition: all 0.2s ease;
        }
        .btn-action:hover { 
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(15, 23, 42, 0.08);
        }

        /* Nhãn trạng thái */
        .badge-custom-active {
            background-color: #ecfdf5;
            color: #059669;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 0.4em 0.8em;
            border-radius: 8px;
        }
        .badge-custom-inactive {
            background-color: #0b1329;
            color: #64748b;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 0.4em 0.8em;
            border-radius: 8px;
        }
        .badge-custom-warning {
            background-color: #fee2e2;
            color: #dc2626;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 0.4em 0.8em;
            border-radius: 8px;
        }
        .badge-custom-success {
            background-color: #d1fae5;
            color: #059669;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 0.4em 0.8em;
            border-radius: 8px;
        }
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
                <!-- Apex 2026 VIP PRO Hero Banner -->
                <div class="admin-hero-banner admin-hero-banner-vip border-beam-pro position-relative overflow-hidden d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                    <div class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block pointer-events-none">
                        <i class="bi bi-box-seam" style="font-size: 8rem; color: #10b981; line-height: 0;"></i>
                    </div>
                    <div class="position-relative" style="z-index: 2;">
                        <div class="d-flex align-items-center gap-2 mb-2">
                            <span class="vip-hologram-tag">
                                <i class="bi bi-box-seam me-1"></i>Kho Hàng &amp; Sản Phẩm
                            </span>
                            <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1" style="background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.3);">
                                <span class="live-beacon-pulse me-1"></span>
                                Kiểm Soát Tồn Kho Realtime
                            </span>
                        </div>
                        <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                            Quản Lý <span class="vip-shimmer-text-gold">Sản Phẩm</span>
                        </h2>
                        <p class="admin-hero-sub text-white-50 mb-0">
                            Hệ thống kiểm soát kho hàng, cấu hình giá bán, phân loại vợt cầu lông và phụ kiện chuyên nghiệp.
                        </p>
                    </div>
                    <div class="d-flex align-items-center gap-2 position-relative" style="z-index: 2;">
                        <a href="${pageContext.request.contextPath}/admin/export?type=products" class="btn btn-outline-light rounded-pill px-3 py-2 fw-bold text-white shadow-sm" style="border-color: rgba(255,255,255,0.25); backdrop-filter: blur(10px);">
                            <i class="bi bi-file-earmark-excel text-success me-1"></i> Xuất Excel
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/products?action=add" class="btn btn-emerald-glow rounded-pill px-4 py-2 fw-bold shadow-lg text-white" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);">
                            <i class="bi bi-plus-lg me-1"></i> Thêm Sản Phẩm Mới
                        </a>
                    </div>
                </div>

                <div class="row g-3 mb-4">
                    <div class="col-xl-4 col-md-6">
                        <div class="mini-stat-card mini-stat-emerald card p-4 h-100 border-0">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <span class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Tổng Sản Phẩm</span>
                                    <h3 class="fw-black mb-0 mt-1" style="font-size: 2.2rem;" id="statTotalCount">0</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Mặt hàng trong kho</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-box-seam fs-3"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-md-6">
                        <div class="mini-stat-card mini-stat-cyan card p-4 h-100 border-0">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <span class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Đang Kinh Doanh</span>
                                    <h3 class="fw-black mb-0 mt-1" style="font-size: 2.2rem;" id="statActiveCount">0</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Đang hoạt động trên sàn</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-check-circle fs-3"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-md-12">
                        <div class="mini-stat-card mini-stat-crimson card p-4 h-100 border-0">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <span class="fw-bold text-uppercase" style="font-size: 0.72rem; letter-spacing: 0.06em; color: rgba(255,255,255,0.8);">Tồn Kho Thấp (&le; 5)</span>
                                    <h3 class="fw-black mb-0 mt-1" style="font-size: 2.2rem;" id="statLowStockCount">0</h3>
                                    <span style="font-size: 0.72rem; color: rgba(255,255,255,0.7);">Cần nhập thêm hàng gấp</span>
                                </div>
                                <div class="kpi-icon-bubble">
                                    <i class="bi bi-exclamation-triangle fs-3"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="modern-card card mb-4 filter-container border-0 admin-glass-card">
                    <div class="card-body p-4">
                        <div class="row g-3 align-items-center">
                            <div class="col-lg-5 col-md-6">
                                <div class="input-group">
                                    <span class="input-group-text  border-end-0 rounded-start-pill ps-3.5 text-muted border-color"><i class="bi bi-search"></i></span>
                                    <input type="text" id="searchProductKeyword" class="form-control border-start-0 ps-0" placeholder="Tìm kiếm theo Tên sản phẩm, Mã ID, Thương hiệu...">
                                </div>
                            </div>
                            <div class="col-lg-3 col-md-6">
                                <select id="filterStatus" class="form-select rounded-pill">
                                    <option value="">Tất cả trạng thái</option>
                                    <option value="Active">Đang Bán</option>
                                    <option value="Inactive">Ngừng Bán</option>
                                </select>
                            </div>
                            <div class="col-lg-4 col-md-12 d-flex gap-2 justify-content-lg-end">
                                <button type="button" class="btn btn-primary rounded-pill px-4 py-2 shadow-sm fw-semibold flex-grow-1 flex-lg-grow-0 text-white" id="btnApplyFilter" style="font-size: 0.875rem; background: var(--primary-gradient); border: none;">
                                    <i class="bi bi-funnel me-1"></i> Lọc Dữ Liệu
                                </button>
                                <button type="button" class="btn btn-outline-secondary rounded-pill px-4 py-2 fw-semibold flex-grow-1 flex-lg-grow-0" id="btnResetFilter" style="font-size: 0.875rem; border-color: rgba(255, 255, 255, 0.15); color: #cbd5e1; background: rgba(255, 255, 255, 0.06);">
                                    <i class="bi bi-arrow-counterclockwise me-1"></i> Đặt Lại
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Drag & Drop Instant Upload Notice -->
                <div class="drag-drop-banner shadow-sm">
                    <div class="d-flex align-items-center gap-3">
                        <div class="rounded-circle p-2 d-flex align-items-center justify-content-center shadow-sm" style="background: rgba(5, 150, 105, 0.15); color: #059669; width: 44px; height: 44px; flex-shrink: 0;">
                            <i class="bi bi-cloud-arrow-up-fill fs-5"></i>
                        </div>
                        <div>
                            <h6 class="mb-0 fw-bold text-white" style="font-size: 0.95rem;">Tự Động Lưu Ảnh Theo Danh Mục (Auto Folder Category)</h6>
                            <span class="text-muted fs-7">Kéo thả ảnh trực tiếp từ máy tính vào bất kỳ sản phẩm nào bên dưới. Hệ thống tự động phân loại lưu vào <code>assets/img/[Tên Danh Mục]/SP[ID]_[TênSP].png</code>.</span>
                        </div>
                    </div>
                    <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2 rounded-pill fw-bold text-nowrap">
                        <i class="bi bi-lightning-charge-fill me-1"></i>Kéo thả hoặc click ảnh
                    </span>
                </div>

                <div class="modern-card card mb-4 border-0 admin-glass-card overflow-hidden">
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0 product-table admin-table-luxury" id="productTable" style="min-width: 1060px;">
                                <thead>
                                     <tr>
                                         <th style="width: 80px; white-space: nowrap !important;" class="ps-4 text-start font-mono text-nowrap">ID</th>
                                         <th style="min-width: 280px;" class="text-start">Sản Phẩm</th>
                                         <th style="width: 170px; min-width: 160px; white-space: nowrap !important;" class="text-start text-nowrap">Thương Hiệu</th>
                                         <th style="width: 180px; min-width: 170px; white-space: nowrap !important;" class="text-end font-mono pe-3 text-nowrap">Giá Bán</th>
                                         <th style="width: 110px; min-width: 100px; white-space: nowrap !important;" class="text-center font-mono text-nowrap">Tồn Kho</th>
                                         <th style="width: 130px; min-width: 120px; white-space: nowrap !important;" class="text-center text-nowrap">Trạng Thái</th>
                                         <th style="width: 110px; min-width: 100px; white-space: nowrap !important;" class="text-end pe-4 text-nowrap">Thao tác</th>
                                     </tr>
                                </thead>
                                <tbody>
                                     <c:forEach var="p" items="${products}">
                                         <tr data-status="${empty p.trangThai ? 'Active' : p.trangThai}" data-stock="${p.soLuongTon}"
                                             class="product-row-dropzone"
                                             data-product-id="${p.maSanPham}"
                                             data-product-name="${fn:escapeXml(p.tenSanPham)}"
                                             data-category-name="${not empty p.tenDanhMuc ? fn:escapeXml(p.tenDanhMuc) : 'San_Pham'}">
                                             <td class="fw-bold ps-4 text-start font-mono text-primary text-nowrap" style="white-space: nowrap !important;">#${p.maSanPham}</td>
                                             <td class="text-start" style="vertical-align: middle;">
                                                 <div class="d-flex align-items-center" style="gap: 12px;">
                                                     <div class="product-thumb-container position-relative shadow-sm"
                                                         data-product-id="${p.maSanPham}"
                                                         data-category-name="${not empty p.tenDanhMuc ? fn:escapeXml(p.tenDanhMuc) : 'San_Pham'}"
                                                         onclick="triggerRowUpload(this.dataset.productId)"
                                                         title="Click hoặc kéo thả ảnh vào đây để tự động lưu vào assets/img/${not empty p.tenDanhMuc ? fn:escapeXml(p.tenDanhMuc) : 'San_Pham'}/"
                                                         style="width: 50px !important; height: 50px !important; min-width: 50px !important; max-width: 50px !important; min-height: 50px !important; max-height: 50px !important; flex: 0 0 50px !important; flex-shrink: 0 !important; aspect-ratio: 1 / 1 !important; border-radius: 10px !important; border: 1.5px solid rgba(255, 255, 255, 0.12) !important; background: rgba(15, 23, 42, 0.9) !important; overflow: hidden !important; display: flex !important; align-items: center !important; justify-content: center !important; padding: 0 !important; cursor: pointer !important; position: relative !important;">
                                                        <c:choose>
                                                            <c:when test="${empty p.anhChinh}">
                                                                <div class="no-img-badge-box" id="noimg-box-${p.maSanPham}">
                                                                    <i class="bi bi-image" style="font-size: 1.15rem; color: #94a3b8; line-height: 1;"></i>
                                                                    <span style="font-size: 0.62rem; font-weight: 800; color: #64748b; letter-spacing: 0.6px; margin-top: 2px;">NO IMG</span>
                                                                </div>
                                                                <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg'/%3E" class="product-img d-none" id="thumb-${p.maSanPham}" alt="" style="display: none !important;">
                                                            </c:when>
                                                            <c:when test="${fn:startsWith(p.anhChinh, 'http')}">
                                                                <img src="${p.anhChinh}" class="product-img" id="thumb-${p.maSanPham}" alt="" onerror="handleThumbError(this, '${p.maSanPham}')">
                                                                <div class="no-img-badge-box d-none" id="noimg-box-${p.maSanPham}">
                                                                    <i class="bi bi-image" style="font-size: 1.15rem; color: #94a3b8; line-height: 1;"></i>
                                                                    <span style="font-size: 0.62rem; font-weight: 800; color: #64748b; letter-spacing: 0.6px; margin-top: 2px;">NO IMG</span>
                                                                </div>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <c:set var="cleanImgPath" value="${fn:startsWith(p.anhChinh, '/') ? p.anhChinh : ('/' += p.anhChinh)}" />
                                                                <img src="${pageContext.request.contextPath}${fn:replace(cleanImgPath, ' ', '%20')}" class="product-img" id="thumb-${p.maSanPham}" alt="" onerror="handleThumbError(this, '${p.maSanPham}')">
                                                                <div class="no-img-badge-box d-none" id="noimg-box-${p.maSanPham}">
                                                                    <i class="bi bi-image" style="font-size: 1.15rem; color: #94a3b8; line-height: 1;"></i>
                                                                    <span style="font-size: 0.62rem; font-weight: 800; color: #64748b; letter-spacing: 0.6px; margin-top: 2px;">NO IMG</span>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                         <!-- Overlay camera icon -->
                                                         <div class="thumb-upload-overlay">
                                                             <i class="bi bi-camera-fill text-white fs-6"></i>
                                                         </div>
                                                         <!-- Uploading spinner -->
                                                         <div class="thumb-spinner-overlay d-none" id="spinner-${p.maSanPham}">
                                                             <div class="spinner-border spinner-border-sm text-primary" role="status"></div>
                                                         </div>
                                                     </div>
                                                     <div style="flex: 1 1 auto; min-width: 180px; max-width: 280px; overflow: hidden;">
                                                         <div class="fw-bold text-white text-truncate mb-1" style="font-size: 0.9rem; font-weight: 700; color: #ffffff !important; line-height: 1.3;" title="${fn:escapeXml(p.tenSanPham)}">${fn:escapeXml(p.tenSanPham)}</div>
                                                         <div class="d-flex align-items-center">
                                                             <span class="badge  text-secondary border fw-medium text-nowrap" style="font-size: 0.725rem; padding: 3px 8px; border-radius: 6px; display: inline-flex; align-items: center; gap: 4px; max-width: 100%; white-space: nowrap !important; overflow: hidden; text-overflow: ellipsis;">
                                                                 <i class="bi bi-folder2-open text-primary"></i>${not empty p.tenDanhMuc ? fn:escapeXml(p.tenDanhMuc) : ('Danh mục #' + p.maDanhMuc)}
                                                             </span>
                                                         </div>
                                                     </div>
                                                 </div>
                                             </td>
                                             <td class="text-start text-nowrap" style="vertical-align: middle; width: 170px; min-width: 160px; white-space: nowrap !important;">
                                                 <c:choose>
                                                     <c:when test="${not empty p.thuongHieu and p.thuongHieu != '-'}">
                                                         <span class="brand-badge-modern text-nowrap" style="display: inline-flex !important; align-items: center !important; gap: 7px !important; padding: 5px 13px !important; background: rgba(15, 23, 42, 0.9) !important; border: 1.5px solid rgba(16, 185, 129, 0.5) !important; border-radius: 20px !important; box-shadow: 0 1px 3px rgba(5, 150, 105, 0.1) !important; white-space: nowrap !important;">
                                                             <span class="brand-dot" style="width: 8px !important; height: 8px !important; border-radius: 50% !important; background: #059669 !important; box-shadow: 0 0 0 2px rgba(5, 150, 105, 0.25) !important; flex-shrink: 0 !important;"></span>
                                                             <span class="brand-text" style="font-size: 0.85rem !important; font-weight: 800 !important; color: #ffffff !important; letter-spacing: 0.3px !important;">${fn:escapeXml(p.thuongHieu)}</span>
                                                         </span>
                                                     </c:when>
                                                     <c:otherwise>
                                                         <span class="brand-badge-empty text-nowrap" style="display: inline-flex !important; align-items: center !important; gap: 4px !important; padding: 4px 10px !important; background: rgba(15, 23, 42, 0.6) !important; border: 1px dashed rgba(255, 255, 255, 0.15) !important; border-radius: 8px !important; font-size: 0.78rem !important; font-weight: 500 !important; color: #64748b !important; white-space: nowrap !important;">
                                                             <i class="bi bi-dash"></i>Chưa rõ
                                                         </span>
                                                     </c:otherwise>
                                                 </c:choose>
                                             </td>
                                             <td class="text-end fw-bold font-mono text-danger pe-3 text-nowrap" style="white-space: nowrap !important;">
                                                 <fmt:formatNumber value="${p.gia}" type="number" maxFractionDigits="0"/>&nbsp;đồng
                                             </td>
                                             <td class="text-center font-mono text-nowrap" style="white-space: nowrap !important;">
                                                 <c:choose>
                                                     <c:when test="${p.soLuongTon <= 5}">
                                                         <span class="badge badge-custom-warning rounded-pill text-nowrap" style="white-space: nowrap !important;">${p.soLuongTon} (Sắp hết)</span>
                                                     </c:when>
                                                     <c:otherwise>
                                                         <span class="badge badge-custom-success rounded-pill text-nowrap" style="white-space: nowrap !important;">${p.soLuongTon}</span>
                                                     </c:otherwise>
                                                 </c:choose>
                                             </td>
                                             <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                 <c:choose>
                                                     <c:when test="${p.trangThai == 'Active' || empty p.trangThai}">
                                                         <span class="badge badge-custom-active rounded-pill text-nowrap" style="white-space: nowrap !important;">Đang Bán</span>
                                                     </c:when>
                                                     <c:otherwise>
                                                         <span class="badge badge-custom-inactive rounded-pill text-nowrap" style="white-space: nowrap !important;">Ngừng Bán</span>
                                                     </c:otherwise>
                                                 </c:choose>
                                             </td>
                                             <td class="text-end pe-4 text-nowrap" style="white-space: nowrap !important;">
                                                 <div class="d-flex align-items-center justify-content-end gap-1.5">
                                                     <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.maSanPham}" class="action-icon-btn btn-outline-warning shadow-sm" title="Chỉnh sửa"><i class="bi bi-pencil-square"></i></a>
                                                     <c:choose>
                                                         <c:when test="${p.trangThai == 'Active' || empty p.trangThai}">
                                                             <form method="POST" action="${pageContext.request.contextPath}/admin/products" style="display:inline; margin:0;">
                                                                 <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                                 <input type="hidden" name="action" value="delete" />
                                                                 <input type="hidden" name="id" value="${p.maSanPham}" />
                                                                 <button type="submit" class="action-icon-btn btn-outline-danger shadow-sm" data-confirm="Bạn có chắc chắn muốn tạm ngưng bán sản phẩm này?" title="Ngừng bán"><i class="bi bi-eye-slash"></i></button>
                                                             </form>
                                                         </c:when>
                                                         <c:otherwise>
                                                             <form method="POST" action="${pageContext.request.contextPath}/admin/products" style="display:inline; margin:0;">
                                                                 <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                                                 <input type="hidden" name="action" value="activate" />
                                                                 <input type="hidden" name="id" value="${p.maSanPham}" />
                                                                 <button type="submit" class="action-icon-btn btn-outline-success shadow-sm" data-confirm="Bạn có chắc chắn muốn mở bán lại sản phẩm này?" title="Mở bán lại"><i class="bi bi-eye"></i></button>
                                                             </form>
                                                         </c:otherwise>
                                                     </c:choose>
                                                 </div>
                                             </td>
                                         </tr>
                                     </c:forEach>
                    
                                    <c:if test="${empty products}">
                                        <tr id="emptyRowGlobal">
                                            <td colspan="7" class="text-center text-muted py-5">
                                                <i class="bi bi-inbox fs-1 d-block mb-2 text-secondary opacity-50"></i>
                                                <span class="fw-medium">Chưa có sản phẩm nào trong hệ thống.</span>
                                            </td>
                                        </tr>
                                    </c:if>

                                    <tr id="searchNoResultRow" style="display: none;">
                                        <td colspan="7" class="text-center text-muted py-5">
                                            <i class="bi bi-search fs-1 d-block mb-2 text-secondary opacity-50"></i>
                                            <span class="fw-medium">Không tìm thấy sản phẩm phù hợp với từ khóa của bạn.</span>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
            
            <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const searchInput = document.getElementById("searchProductKeyword");
            const filterStatus = document.getElementById("filterStatus");
            const btnApply = document.getElementById("btnApplyFilter");
            const btnReset = document.getElementById("btnResetFilter");
            const tableRows = document.querySelectorAll("#productTable tbody tr:not(#emptyRowGlobal):not(#searchNoResultRow)");
            const noResultRow = document.getElementById("searchNoResultRow");

            // Cập nhật thống kê nhanh ban đầu
            function updateQuickStats() {
                let total = tableRows.length;
                let active = 0;
                let lowStock = 0;

                tableRows.forEach(row => {
                    let status = row.getAttribute("data-status");
                    let stock = parseInt(row.getAttribute("data-stock")) || 0;
                    if (status === "Active" || !status) active++;
                    if (stock <= 5) lowStock++;
                });
                const elTotal = document.getElementById("statTotalCount");
                const elActive = document.getElementById("statActiveCount");
                const elLow = document.getElementById("statLowStockCount");

                if(elTotal) elTotal.textContent = total;
                if(elActive) elActive.textContent = active;
                if(elLow) elLow.textContent = lowStock;
            }

            updateQuickStats();

            // Hàm lọc sản phẩm
            function filterProducts() {
                const keyword = searchInput ? searchInput.value.toLowerCase().trim() : "";
                const selectedStatus = filterStatus ? filterStatus.value : "";
                let visibleCount = 0;
                tableRows.forEach(row => {
                    const idCell = row.querySelector("td:nth-child(1)").textContent.toLowerCase();
                    const nameCell = row.querySelector("td:nth-child(2)").textContent.toLowerCase();
                    const brandCell = row.querySelector("td:nth-child(3)").textContent.toLowerCase();
                    const rowStatus = row.getAttribute("data-status");

                    const matchKeyword = nameCell.includes(keyword) || brandCell.includes(keyword) || idCell.includes(keyword);
                    const matchStatus = !selectedStatus || rowStatus === selectedStatus;

                    if (matchKeyword && matchStatus) {
                        row.style.display = "";
                        visibleCount++;
                    } else {
                        row.style.display = "none";
                    }
                });

                // Hiển thị hoặc ẩn thông báo không tìm thấy kết quả
                if (noResultRow) {
                    if (visibleCount === 0 && tableRows.length > 0) {
                        noResultRow.style.display = "";
                    } else {
                        noResultRow.style.display = "none";
                    }
                }
            }

            if(btnApply) btnApply.addEventListener("click", filterProducts);
            if(searchInput) {
                let debounceTimer;
                searchInput.addEventListener("input", function() {
                    clearTimeout(debounceTimer);
                    debounceTimer = setTimeout(filterProducts, 200);
                });
                searchInput.addEventListener("keypress", function(e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        filterProducts();
                    }
                });
            }
            
            if(filterStatus) filterStatus.addEventListener("change", filterProducts);
            if(btnReset) {
                btnReset.addEventListener("click", function() {
                    if(searchInput) searchInput.value = "";
                    if(filterStatus) filterStatus.value = "";
                    tableRows.forEach(row => row.style.display = "");
                    if(noResultRow) noResultRow.style.display = "none";
                });
            }

            // ── Xử lý ảnh lỗi / chưa có: hiển thị ngay badge NO IMG mờ rõ nét ──
            window.handleThumbError = function(imgEl, productId) {
                if (!imgEl) return;
                imgEl.classList.add('d-none');
                imgEl.style.setProperty('display', 'none', 'important');
                const box = document.getElementById('noimg-box-' + productId);
                if (box) {
                    box.classList.remove('d-none');
                }
            };

            // Quét kiểm tra tất cả ảnh khi DOM sẵn sàng: nếu ảnh không tải được -> chuyển sang badge NO IMG mờ rõ
            document.querySelectorAll('.product-thumb-container img.product-img').forEach(function(img) {
                if (img.complete && img.naturalWidth === 0 && !img.classList.contains('d-none')) {
                    const pid = img.id.replace('thumb-', '');
                    window.handleThumbError(img, pid);
                }
            });

            // ── Kéo thả ảnh trực tiếp vào sản phẩm trong bảng ──────────────────
            const csrfToken = '${sessionScope.csrfToken}';
            const contextPath = '${pageContext.request.contextPath}';

            const hiddenFileInput = document.createElement('input');
            hiddenFileInput.type = 'file';
            hiddenFileInput.accept = 'image/*';
            hiddenFileInput.style.display = 'none';
            document.body.appendChild(hiddenFileInput);
            let currentUploadProductId = null;

            window.triggerRowUpload = function(productId) {
                currentUploadProductId = productId;
                hiddenFileInput.value = '';
                hiddenFileInput.click();
            };

            hiddenFileInput.addEventListener('change', function() {
                if (this.files && this.files.length > 0 && currentUploadProductId) {
                    uploadProductImageDirect(currentUploadProductId, this.files[0]);
                }
            });

            // Ngăn chặn trình duyệt mở ảnh khi kéo thả
            window.addEventListener('dragover', function(e) { e.preventDefault(); }, false);
            window.addEventListener('drop', function(e) { e.preventDefault(); }, false);

            const dropTargets = document.querySelectorAll('.product-row-dropzone, .product-thumb-container');
            dropTargets.forEach(row => {
                const pId = row.getAttribute('data-product-id');
                const catName = row.getAttribute('data-category-name');

                row.addEventListener('dragover', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    row.classList.add('drag-active');
                });

                row.addEventListener('dragleave', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    row.classList.remove('drag-active');
                });

                row.addEventListener('drop', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    row.classList.remove('drag-active');
                    const files = e.dataTransfer.files;
                    if (files && files.length > 0) {
                        const file = files[0];
                        if (!file.type.startsWith('image/')) {
                            showQuickToast('Vui lòng kéo thả tệp hình ảnh (.jpg, .png, .webp)!', 'danger');
                            return;
                        }
                        uploadProductImageDirect(pId, file, catName);
                    }
                });
            });

            function uploadProductImageDirect(productId, file, catName) {
                const spinner = document.getElementById('spinner-' + productId);
                const thumb = document.getElementById('thumb-' + productId);
                if (spinner) {
                    spinner.classList.remove('d-none');
                    spinner.classList.add('is-uploading');
                }

                const fd = new FormData();
                fd.append('action', 'ajaxUploadImage');
                fd.append('id', productId);
                fd.append('csrfToken', csrfToken);
                fd.append('hinhAnh', file);

                fetch(contextPath + '/admin/products', {
                    method: 'POST',
                    body: fd
                })
                .then(res => res.json())
                .then(data => {
                    if (spinner) {
                        spinner.classList.remove('is-uploading');
                        spinner.classList.add('d-none');
                    }
                    if (data.success) {
                        var rawPath = data.imagePath || '';
                        var cleanPath = rawPath.startsWith('/') ? rawPath : ('/' + rawPath);
                        var encodedPath = cleanPath.split('/').map(function(s) {
                            return encodeURIComponent(s);
                        }).join('/');
                        if (thumb) {
                            thumb.src = contextPath + encodedPath + '?t=' + Date.now();
                            thumb.classList.remove('d-none');
                            thumb.style.display = 'block';
                        }
                        var noImgBox = document.getElementById('noimg-box-' + productId);
                        if (noImgBox) {
                            noImgBox.classList.add('d-none');
                        }
                        showQuickToast('✅ Đã lưu ảnh SP#' + productId + ' vào thư mục: assets/img/' + data.folderName + '/', 'success');
                    } else {
                        showQuickToast(data.message || 'Lỗi lưu ảnh!', 'danger');
                    }
                })
                .catch(err => {
                    if (spinner) {
                        spinner.classList.remove('is-uploading');
                        spinner.classList.add('d-none');
                    }
                    showQuickToast('Lỗi gửi file: ' + err.message, 'danger');
                });
            }

            function showQuickToast(msg, type) {
                const container = document.createElement('div');
                container.className = 'position-fixed bottom-0 end-0 p-3';
                container.style.zIndex = '99999';
                container.innerHTML = 
                    '<div class="toast show align-items-center text-white bg-' + type + ' border-0 shadow-lg rounded-4" role="alert">' +
                        '<div class="d-flex p-3 align-items-center">' +
                            '<div class="toast-body fw-bold fs-7">' + msg + '</div>' +
                            '<button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>' +
                        '</div>' +
                    '</div>';
                document.body.appendChild(container);
                setTimeout(() => { container.remove(); }, 5000);
            }
        });
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>