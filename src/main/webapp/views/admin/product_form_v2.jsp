<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>${not empty product ? 'Cập Nhật' : 'Thêm Mới'} Sản Phẩm - Badminton Shop Enterprise</title>
                <!-- Bootstrap 5.3.3 CSS -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <!-- Bootstrap Icons & FontAwesome -->
                <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
                <!-- Google Fonts Outfit & Plus Jakarta Sans & JetBrains Mono -->
                <link rel="preconnect" href="https://fonts.googleapis.com" />
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
                <!-- SweetAlert2 for Elite Notifications -->
                <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
                <!-- Admin Canonical Modern CSS -->
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">

                <style>
                    :root {
                        --bs-primary: #059669;
                        --bs-primary-rgb: 5, 150, 105;
                        --primary-gradient: linear-gradient(135deg, #059669 0%, #10b981 100%);
                        --accent-gradient: linear-gradient(135deg, #06b6d4 0%, #3b82f6 100%);
                        --success-gradient: linear-gradient(135deg, #10b981 0%, #059669 100%);
                        --danger-gradient: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
                        --dark-gradient: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
                        --card-glass: rgba(255, 255, 255, 0.99);
                        --border-color: #cbd5e1;
                        --bg-body: #f8fafc;
                    }

                    body {
                        font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                        background-color: var(--bg-body);
                        color: #1e293b;
                        letter-spacing: -0.01em;
                    }

                    /* Main Container Layout */
                    main {
                        animation: fadeIn 0.5s cubic-bezier(0.165, 0.84, 0.44, 1);
                    }

                    @keyframes fadeIn {
                        from {
                            opacity: 0;
                            transform: translateY(15px);
                        }

                        to {
                            opacity: 1;
                            transform: translateY(0);
                        }
                    }

                    /* Card Phong cách Enterprise Modern Glassmorphism VIP */
                    .card {
                        border: 1px solid rgba(226, 232, 240, 0.9);
                        border-radius: 32px;
                        box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.08), 0 0 0 1px rgba(255, 255, 255, 0.8) inset;
                        background: var(--card-glass);
                        backdrop-filter: blur(16px);
                        transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
                    }

                    .card:hover {
                        box-shadow: 0 35px 70px -15px rgba(79, 70, 229, 0.12), 0 0 0 1px rgba(255, 255, 255, 1) inset;
                    }

                    /* Form Controls chuẩn UX/UI Cấp độ Tối Thượng */
                    .form-label {
                        font-weight: 700;
                        font-size: 0.84rem;
                        color: #334155;
                        margin-bottom: 0.6rem;
                        text-transform: uppercase;
                        letter-spacing: 0.8px;
                        display: flex;
                        align-items: center;
                        justify-content: space-between;
                    }

                    .form-control,
                    .form-select {
                        border-radius: 18px;
                        border: 2px solid var(--border-color);
                        padding: 0.9rem 1.25rem;
                        font-size: 0.98rem;
                        font-weight: 600;
                        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                        background-color: #fdfdfd;
                        color: #f8fafc;
                    }

                    .form-control:hover,
                    .form-select:hover {
                        border-color: #94a3b8;
                        background-color: rgba(15, 23, 42, 0.9);
                    }

                    .form-control:focus,
                    .form-select:focus {
                        background-color: rgba(15, 23, 42, 0.9);
                        border-color: #059669;
                        box-shadow: 0 0 0 6px rgba(5, 150, 105, 0.15);
                        transform: translateY(-2px);
                    }

                    /* Khối thông số kỹ thuật VIP */
                    .specs-section {
                        background: linear-gradient(135deg, rgba(248, 250, 252, 0.95) 0%, rgba(241, 245, 249, 0.9) 100%) !important;
                        border-radius: 24px !important;
                        border: 1px solid rgba(203, 213, 225, 0.8) !important;
                        box-shadow: inset 0 2px 8px rgba(0, 0, 0, 0.02);
                        position: relative;
                        overflow: hidden;
                    }

                    .specs-section::before {
                        content: '';
                        position: absolute;
                        top: 0;
                        left: 0;
                        width: 8px;
                        height: 100%;
                        background: var(--primary-gradient);
                    }

                    /* Tiêu đề trang VIP Badge */
                    .page-header {
                        border-bottom: 2px solid #e2e8f0 !important;
                    }

                    .page-header h1 {
                        font-weight: 800;
                        letter-spacing: -0.8px;
                        color: #f8fafc;
                        font-size: 1.85rem;
                    }

                    /* Buttons Đẳng Cấp Doanh Nghiệp VIP */
                    .btn {
                        font-weight: 700;
                        padding: 0.9rem 2.4rem;
                        border-radius: 18px;
                        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                        display: inline-flex;
                        align-items: center;
                        justify-content: center;
                        gap: 12px;
                        font-size: 0.98rem;
                        letter-spacing: 0.4px;
                    }

                    .btn-success {
                        background: var(--success-gradient);
                        border: none;
                        box-shadow: 0 10px 30px rgba(16, 185, 129, 0.4);
                        color: #ffffff;
                    }

                    .btn-success:hover {
                        background: linear-gradient(135deg, #059669 0%, #047857 100%);
                        transform: translateY(-3px);
                        box-shadow: 0 15px 35px rgba(16, 185, 129, 0.55);
                    }

                    .btn-secondary {
                        background: linear-gradient(135deg, #64748b 0%, #475569 100%);
                        border: none;
                        box-shadow: 0 10px 30px rgba(100, 116, 139, 0.3);
                        color: #ffffff;
                    }

                    .btn-secondary:hover {
                        background: linear-gradient(135deg, #475569 0%, #334155 100%);
                        transform: translateY(-3px);
                        box-shadow: 0 15px 35px rgba(100, 116, 139, 0.45);
                    }

                    /* Icon Box Highlights */
                    .icon-box {
                        width: 56px;
                        height: 56px;
                        display: inline-flex;
                        align-items: center;
                        justify-content: center;
                        background: rgba(5, 150, 105, 0.12);
                        color: #059669;
                        border-radius: 18px;
                        box-shadow: 0 10px 25px rgba(5, 150, 105, 0.15);
                        font-size: 1.35rem;
                    }

                    /* Live Preview & Image Upload Dropzone */
                    .upload-dropzone {
                        border: 2px dashed #cbd5e1;
                        border-radius: 20px;
                        background: #060911;
                        padding: 30px;
                        text-align: center;
                        transition: all 0.3s ease;
                        cursor: pointer;
                    }

                    .upload-dropzone:hover {
                        border-color: #059669;
                        background: #f0fdf4;
                    }

                    /* Form validation styling */
                    .was-validated .form-control:valid,
                    .form-control.is-valid {
                        border-color: #10b981;
                        background-image: none;
                    }

                    .was-validated .form-control:invalid,
                    .form-control.is-invalid {
                        border-color: #ef4444;
                        background-image: none;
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
                                            <i class="bi bi-box-seam me-1"></i>Sản Phẩm &amp; Cấu Hình
                                        </span>
                                        <span class="badge rounded-pill fw-bold text-uppercase px-2.5 py-1" style="background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.72rem; letter-spacing: 0.05em; border: 1px solid rgba(16, 185, 129, 0.3);">
                                            <span class="live-beacon-pulse me-1"></span>
                                            Thông Số &amp; Định Giá Enterprise v4.0
                                        </span>
                                    </div>
                                    <h2 class="admin-hero-title mb-1 fw-extrabold text-white">
                                        <span>${not empty product ? 'Cập Nhật Thông Tin' : 'Thêm Mới'}</span> <span class="vip-shimmer-text-gold">Sản Phẩm</span>
                                    </h2>
                                    <p class="admin-hero-sub text-white-50 mb-0">
                                        Hệ thống quản lý thông số kỹ thuật, giá bán và kho hàng chuẩn Enterprise v4.0.
                                    </p>
                                </div>
                                <div class="d-flex align-items-center gap-2 position-relative" style="z-index: 2;">
                                    <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline-light rounded-pill px-4 py-2.5 fw-bold text-white shadow-sm" style="border-color: rgba(255,255,255,0.25); backdrop-filter: blur(10px);">
                                        <i class="bi bi-arrow-left me-1"></i> Quay Lại
                                    </a>
                                </div>
                            </div>

                            <div class="card shadow-sm border-0 mb-5 rounded-4 overflow-hidden w-100 admin-glass-card">
                                <div class="card-body p-4 p-md-5">
                                    <form action="${pageContext.request.contextPath}/admin/products" method="POST"
                                        enctype="multipart/form-data" class="needs-validation" novalidate="novalidate"
                                        id="productForm">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                        <input type="hidden" name="maSanPham" value="${product.maSanPham}">
                                        <input type="hidden" name="savedImagePath" id="savedImagePath"
                                            value="${product.anhChinh}">

                                        <div class="mb-4">
                                            <label for="maDanhMuc" class="form-label">
                                                <span>Danh Mục Sản Phẩm <span class="text-danger">*</span></span>
                                                <span class="text-muted fw-normal lowercase fs-7">Phân loại ngành hàng
                                                    vợt / phụ kiện</span>
                                            </label>
                                            <div class="input-group">
                                                <span
                                                    class="input-group-text px-3  border-2 border-end-0 rounded-start-4 text-primary"><i
                                                        class="fa-solid fa-folder-tree"></i></span>
                                                <select class="form-select border-start-0 ps-2" id="maDanhMuc"
                                                    name="maDanhMuc" required="required">
                                                    <option value="">-- Lựa chọn danh mục tương ứng --</option>
                                                    <c:forEach var="c" items="${categories}">
                                                        <option value="${c.maDanhMuc}" ${product.maDanhMuc==c.maDanhMuc
                                                            ? 'selected="selected"' : '' }>${c.tenDanhMuc}</option>
                                                    </c:forEach>
                                                </select>
                                                <div class="invalid-feedback">Vui lòng chọn danh mục hợp lệ cho sản
                                                    phẩm.</div>
                                            </div>
                                        </div>

                                        <div class="mb-4">
                                            <label for="tenSanPham" class="form-label">
                                                <span>Tên Sản Phẩm <span class="text-danger">*</span></span>
                                                <span class="text-muted fw-normal lowercase fs-7">Tên thương mại chính
                                                    thức</span>
                                            </label>
                                            <div class="input-group">
                                                <span
                                                    class="input-group-text px-3  border-2 border-end-0 rounded-start-4 text-primary"><i
                                                        class="fa-solid fa-signature"></i></span>
                                                <input type="text" class="form-control border-start-0 ps-2"
                                                    id="tenSanPham" name="tenSanPham" value="${product.tenSanPham}"
                                                    required="required"
                                                    placeholder="Ví dụ: Vợt Cầu Lông Yonex Astrox 100ZZ Kurenai...">
                                                <div class="invalid-feedback">Tên sản phẩm không được để trống.</div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-md-6 mb-4">
                                                <label for="gia" class="form-label">
                                                    <span>Giá Bán Niêm Yết (đồng) <span
                                                            class="text-danger">*</span></span>
                                                </label>
                                                <div class="input-group">
                                                    <span
                                                        class="input-group-text px-3  border-2 border-end-0 rounded-start-4 text-success fw-bold">đồng</span>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control border-start-0 ps-2" id="gia" name="gia"
                                                        value="${product.gia != null ? product.gia.toBigInteger() : ''}" required="required" placeholder="Nhập giá tiền (ví dụ: 1650000)...">
                                                    <div class="invalid-feedback">Vui lòng nhập giá bán hợp lệ (lớn hơn
                                                        hoặc bằng 0).</div>
                                                </div>
                                            </div>
                                            <div class="col-md-6 mb-4">
                                                <label for="soLuongTon" class="form-label">
                                                    <span>Số Lượng Tồn Kho <span class="text-danger">*</span></span>
                                                </label>
                                                <div class="input-group">
                                                    <span
                                                        class="input-group-text px-3  border-2 border-end-0 rounded-start-4 text-info"><i
                                                            class="fa-solid fa-warehouse"></i></span>
                                                    <input type="number" min="0" step="1"
                                                        class="form-control border-start-0 ps-2" id="soLuongTon"
                                                        name="soLuongTon" value="${product.soLuongTon != null ? product.soLuongTon : 0}" required="required"
                                                        placeholder="Tổng số lượng tồn hệ thống...">
                                                    <div class="invalid-feedback">Vui lòng nhập số lượng tồn kho.</div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="mb-4">
                                            <div class="d-flex justify-content-between align-items-center mb-1 flex-wrap gap-2">
                                                <label for="hinhAnh" class="form-label mb-0 fw-bold">
                                                    <span>Hình Ảnh Sản Phẩm</span>
                                                    <span class="text-muted fw-normal lowercase fs-7">Tải lên file ảnh minh họa (.jpg, .png, .webp)</span>
                                                </label>
                                                <span class="badge  text-primary border rounded-pill px-3 py-1.5 fs-7 shadow-sm" id="targetFolderBadge">
                                                    <i class="bi bi-folder-fill me-1 text-primary"></i>Thư mục lưu tự động: <strong id="targetFolderSpan">assets/img/San_Pham/</strong>
                                                </span>
                                            </div>
                                            <div class="upload-dropzone p-3" id="dropzone" style="cursor:pointer;">
                                                <div id="dropzone-content">
                                                    <i class="fa-solid fa-cloud-arrow-up fs-2 text-primary mb-2"></i>
                                                    <p class="mb-0 text-muted">Click để chọn ảnh hoặc kéo thả vào đây</p>
                                                </div>
                                                <img id="previewImg" src="" alt="Preview" class="d-none rounded shadow"
                                                    style="max-height:180px; max-width:100%; object-fit:contain; margin-top:8px;">
                                                <input type="file" class="form-control d-none" id="hinhAnh"
                                                    name="hinhAnh" accept="image/*">
                                                <div id="fileName" class="mt-2 fw-bold text-success fs-7"></div>
                                            </div>
                                            <div class="mt-3 d-flex align-items-center gap-3" id="currentImgBox">
                                                <span class="text-muted fw-bold fs-7">Ảnh hiện tại:</span>
                                                <c:choose>
                                                    <c:when test="${empty product.anhChinh}">
                                                        <div class="d-flex flex-column align-items-center justify-content-center rounded p-2" id="currentNoImg" style="width: 70px; height: 70px; background: #060911; border: 1.5px dashed #cbd5e1; opacity: 0.85; flex-shrink: 0;">
                                                            <i class="bi bi-image text-secondary fs-5" style="color: #94a3b8 !important;"></i>
                                                            <span style="font-size: 0.65rem; font-weight: 800; color: #64748b; margin-top: 2px;">NO IMG</span>
                                                        </div>
                                                        <img id="currentImg" src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg'/%3E" alt=""
                                                            class="d-none rounded shadow-sm"
                                                            style="max-height: 80px; width: auto; object-fit: contain; border: 1px solid #e2e8f0; display: none !important;">
                                                    </c:when>
                                                    <c:when test="${fn:startsWith(product.anhChinh, 'http')}">
                                                        <img id="currentImg" src="${product.anhChinh}"
                                                            alt="" class="rounded shadow-sm"
                                                            style="max-height: 80px; width: auto; object-fit: contain; border: 1px solid #e2e8f0;"
                                                            onerror="this.classList.add('d-none'); this.style.setProperty('display', 'none', 'important'); var b=document.getElementById('currentNoImg'); if(b) b.classList.remove('d-none');">
                                                        <div class="d-none d-flex flex-column align-items-center justify-content-center rounded p-2" id="currentNoImg" style="width: 70px; height: 70px; background: #060911; border: 1.5px dashed #cbd5e1; opacity: 0.85; flex-shrink: 0;">
                                                            <i class="bi bi-image text-secondary fs-5" style="color: #94a3b8 !important;"></i>
                                                            <span style="font-size: 0.65rem; font-weight: 800; color: #64748b; margin-top: 2px;">NO IMG</span>
                                                        </div>
                                                    </c:when>
                                                    <c:when test="${fn:startsWith(product.anhChinh, '/')}">
                                                        <img id="currentImg"
                                                            src="${pageContext.request.contextPath}${fn:replace(product.anhChinh, ' ', '%20')}"
                                                            alt="" class="rounded shadow-sm"
                                                            style="max-height: 80px; width: auto; object-fit: contain; border: 1px solid #e2e8f0;"
                                                            onerror="this.classList.add('d-none'); this.style.setProperty('display', 'none', 'important'); var b=document.getElementById('currentNoImg'); if(b) b.classList.remove('d-none');">
                                                        <div class="d-none d-flex flex-column align-items-center justify-content-center rounded p-2" id="currentNoImg" style="width: 70px; height: 70px; background: #060911; border: 1.5px dashed #cbd5e1; opacity: 0.85; flex-shrink: 0;">
                                                            <i class="bi bi-image text-secondary fs-5" style="color: #94a3b8 !important;"></i>
                                                            <span style="font-size: 0.65rem; font-weight: 800; color: #64748b; margin-top: 2px;">NO IMG</span>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="imgPathForm" value="${fn:startsWith(product.anhChinh, 'assets/') ? ('/' += product.anhChinh) : ('/assets/img/' += product.anhChinh)}" />
                                                        <img id="currentImg"
                                                            src="${pageContext.request.contextPath}${fn:replace(imgPathForm, ' ', '%20')}"
                                                            alt="" class="rounded shadow-sm"
                                                            style="max-height: 80px; width: auto; object-fit: contain; border: 1px solid #e2e8f0;"
                                                            onerror="this.classList.add('d-none'); this.style.setProperty('display', 'none', 'important'); var b=document.getElementById('currentNoImg'); if(b) b.classList.remove('d-none');">
                                                        <div class="d-none d-flex flex-column align-items-center justify-content-center rounded p-2" id="currentNoImg" style="width: 70px; height: 70px; background: #060911; border: 1.5px dashed #cbd5e1; opacity: 0.85; flex-shrink: 0;">
                                                            <i class="bi bi-image text-secondary fs-5" style="color: #94a3b8 !important;"></i>
                                                            <span style="font-size: 0.65rem; font-weight: 800; color: #64748b; margin-top: 2px;">NO IMG</span>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>

                                        <div class="row specs-section p-4 p-md-4 mb-4">
                                            <div class="col-12 mb-3">
                                                <h6 class="fw-bold text-white d-flex align-items-center gap-2 m-0">
                                                    <i class="fa-solid fa-sliders text-primary"></i> Thông Số Kỹ Thuật
                                                    (Tùy Chọn Chuyên Sâu)
                                                </h6>
                                            </div>
                                            <div class="col-md-4 mb-4">
                                                <label for="thuongHieu" class="form-label">Thương Hiệu</label>
                                                <input type="text" class="form-control" id="thuongHieu"
                                                    name="thuongHieu" value="${product.thuongHieu}"
                                                    placeholder="Yonex, Victor, Lining...">
                                            </div>
                                            <div class="col-md-4 mb-4">
                                                <label for="loaiVot" class="form-label">Loại Vợt</label>
                                                <input type="text" class="form-control" id="loaiVot" name="loaiVot"
                                                    value="${product.loaiVot}"
                                                    placeholder="Tấn công, Phòng thủ, Toàn diện...">
                                            </div>
                                            <div class="col-md-4 mb-4">
                                                <label for="doCung" class="form-label">Độ Cứng Thân Vợt</label>
                                                <input type="text" class="form-control" id="doCung" name="doCung"
                                                    value="${product.doCung}" placeholder="Cứng, Trung bình, Dẻo...">
                                            </div>
                                            <div class="col-md-4 mb-3">
                                                <label for="chatLieu" class="form-label">Chất Liệu Khung</label>
                                                <input type="text" class="form-control" id="chatLieu" name="chatLieu"
                                                    value="${product.chatLieu}"
                                                    placeholder="HM Graphite / NANOMETRIC...">
                                            </div>
                                            <div class="col-md-4 mb-3">
                                                <label for="trongLuong" class="form-label">Trọng Lượng & Cán</label>
                                                <input type="text" class="form-control" id="trongLuong"
                                                    name="trongLuong" value="${product.trongLuong}"
                                                    placeholder="4U (Ave.83g) G5...">
                                            </div>
                                            <div class="col-md-4 mb-3">
                                                <label for="trangThai" class="form-label">Trạng Thái Hệ Thống</label>
                                                <select class="form-select" id="trangThai" name="trangThai">
                                                    <option value="Active" ${product.trangThai=='Active' || empty
                                                        product ? 'selected="selected"' : '' }>🟢 Active (Hiển thị bán)</option>
                                                    <option value="Inactive" ${product.trangThai=='Inactive'
                                                        ? 'selected="selected"' : '' }>🔴 Inactive (Tạm ẩn)</option>
                                                </select>
                                            </div>
                                        </div>

                                        <div class="mb-4">
                                            <label for="moTa" class="form-label fw-bold">Mô Tả Chi Tiết Sản Phẩm</label>
                                            <textarea class="form-control" id="moTa" name="moTa" rows="4"
                                                placeholder="Nhập chi tiết thông số công nghệ, cảm giác đánh, đối tượng người chơi phù hợp...">${product.moTa}</textarea>
                                        </div>

                                        <div class="mb-4">
                                            <label for="dacTinhThucChien" class="form-label fw-bold" style="color: #10b981;">
                                                <i class="fa-solid fa-bolt me-1"></i> Mô Tả &amp; Đặc Tính Thực Chiến (Từ Database):
                                            </label>
                                            <textarea class="form-control" id="dacTinhThucChien" name="dacTinhThucChien" rows="4"
                                                style="border-left: 4px solid #10b981; background: rgba(15, 23, 42, 0.7); color: #f8fafc;"
                                                placeholder="Nhập 3 câu kỹ thuật thực chiến chuyên sâu (1: Khung & khí động học; 2: Lối đánh & smash uy lực; 3: Chống rung & nổ cầu giòn tan)...">${product.dacTinhThucChien}</textarea>
                                            <div class="form-text text-muted" style="font-size: 0.82rem;">
                                                <i class="fa-solid fa-circle-info text-emerald me-1"></i> Dữ liệu đặc tính thực chiến 3 câu chuẩn mực kết nối trực tiếp với cột CSDL <code>SAN_PHAM.DacTinhThucChien</code>.
                                            </div>
                                        </div>

                                        <div class="d-flex gap-3 justify-content-end pt-4 border-top">
                                            <a href="${pageContext.request.contextPath}/admin/products"
                                                class="btn btn-secondary shadow-sm">
                                                <i class="fa-solid fa-arrow-left"></i> Quay Lại
                                            </a>
                                            <button type="submit" class="btn btn-success shadow">
                                                <i class="fa-solid fa-floppy-disk"></i> Lưu Thông Tin sản phẩm
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </main>
                        <jsp:include page="/views/layout/footer_v2.jsp" />
                    </div>
                </div>

                <!-- Bootstrap 5.3.3 JS Bundle -->
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                <!-- SweetAlert2 JS -->
                <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

                <script>
                    // Kích hoạt Bootstrap 5 validation nâng cao
                    (function () {
                        'use strict'
                        const forms = document.querySelectorAll('.needs-validation');
                        Array.from(forms).forEach(form => {
                            form.addEventListener('submit', event => {
                                if (!form.checkValidity()) {
                                    event.preventDefault();
                                    event.stopPropagation();
                                    Swal.fire({
                                        icon: 'error',
                                        title: 'Dữ liệu chưa hợp lệ!',
                                        text: 'Vui lòng kiểm tra lại các trường bắt buộc có dấu (*).',
                                        confirmButtonColor: '#059669'
                                    });
                                }
                                form.classList.add('was-validated');
                            }, false);
                        });
                    })();

                    // ── Xử lý kéo thả + live preview ảnh sản phẩm ──────────────────────────
                    var dropzone = document.getElementById('dropzone');
                    var fileInput = document.getElementById('hinhAnh');
                    var previewImg = document.getElementById('previewImg');
                    var dropContent = document.getElementById('dropzone-content');
                    var fileNameDisp = document.getElementById('fileName');
                    var currentImgBox = document.getElementById('currentImgBox');
                    var currentImg = document.getElementById('currentImg');

                    // ── Cập nhật badge thư mục đích theo danh mục được chọn ───────────
                    var catSelect = document.getElementById('maDanhMuc');
                    var targetFolderSpan = document.getElementById('targetFolderSpan');
                    function updateTargetFolderDisplay() {
                        if (catSelect && targetFolderSpan) {
                            var selOption = catSelect.options[catSelect.selectedIndex];
                            var catName = selOption ? selOption.text : 'San_Pham';
                            // Bỏ ID nếu có dạng #1 - Tên
                            catName = catName.replace(/^#\d+\s*[-:]\s*/, '').trim();
                            targetFolderSpan.textContent = 'assets/img/' + catName + '/';
                        }
                    }
                    if (catSelect) {
                        catSelect.addEventListener('change', updateTargetFolderDisplay);
                        updateTargetFolderDisplay();
                    }

                    function showPreview(file) {
                        if (!file || !file.type.startsWith('image/')) return;
                        var reader = new FileReader();
                        reader.onload = function (ev) {
                            // Hiện ảnh preview trong dropzone
                            if (previewImg) {
                                previewImg.src = ev.target.result;
                                previewImg.classList.remove('d-none');
                            }
                            // Ẩn icon upload, thay bằng text nhỏ
                            if (dropContent) dropContent.style.display = 'none';
                            // Tên file + thư mục đích
                            var destFolder = targetFolderSpan ? targetFolderSpan.textContent : 'assets/img/';
                            if (fileNameDisp) {
                                fileNameDisp.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i> ' + file.name + 
                                    ' <span class="badge bg-success-subtle text-success border border-success ms-2">Tự động lưu vào ' + destFolder + '</span>';
                            }
                            // Cập nhật "Ảnh hiện tại" để admin thấy trước
                            if (currentImg) {
                                currentImg.src = ev.target.result;
                                currentImg.classList.remove('d-none');
                                currentImg.style.display = 'block';
                            }
                            var curNoImg = document.getElementById('currentNoImg');
                            if (curNoImg) curNoImg.classList.add('d-none');
                            if (currentImgBox) currentImgBox.style.display = 'flex';
                        };
                        reader.readAsDataURL(file);
                    }

                    if (dropzone && fileInput) {
                        dropzone.addEventListener('click', function (e) {
                            if (e.target !== fileInput) {
                                fileInput.click();
                            }
                        });

                        dropzone.addEventListener('dragover', function (e) {
                            e.preventDefault();
                            dropzone.style.borderColor = '#059669';
                            dropzone.style.background = '#ecfdf5';
                        });

                        dropzone.addEventListener('dragleave', function (e) {
                            e.preventDefault();
                            dropzone.style.borderColor = '#cbd5e1';
                            dropzone.style.background = '#f8fafc';
                        });

                        dropzone.addEventListener('drop', function (e) {
                            e.preventDefault();
                            e.stopPropagation();
                            dropzone.style.borderColor = '#22c55e';
                            dropzone.style.background = '#f0fdf4';
                            var files = e.dataTransfer.files;
                            if (files && files.length > 0) {
                                // Gán file vào input để form submit được
                                var dt = new DataTransfer();
                                dt.items.add(files[0]);
                                fileInput.files = dt.files;
                                showPreview(files[0]);
                            }
                        });

                        // Khi chọn file qua click
                        fileInput.addEventListener('change', function () {
                            if (this.files && this.files.length > 0) {
                                showPreview(this.files[0]);
                                dropzone.style.borderColor = '#22c55e';
                                dropzone.style.background = '#f0fdf4';
                            }
                        });
                    }
                </script>
                <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>
                <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>

            </html>