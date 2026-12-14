<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty category ? 'Cập Nhật' : 'Thêm Mới'} Danh Mục - Badminton Shop Enterprise</title>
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
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1">
    
    <style>
        :root {
            --bs-primary: #059669;
            --bs-primary-rgb: 5, 150, 105;
            --primary-gradient: linear-gradient(135deg, #059669 0%, #10b981 100%);
            --success-gradient: linear-gradient(135deg, #10b981 0%, #059669 100%);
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
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0); }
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

        .form-control {
            border-radius: 18px;
            border: 2px solid var(--border-color);
            padding: 0.9rem 1.25rem;
            font-size: 0.98rem;
            font-weight: 600;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            background-color: #fdfdfd;
            color: #f8fafc;
        }

        .form-control:hover {
            border-color: #94a3b8;
            background-color: rgba(15, 23, 42, 0.9);
        }

        .form-control:focus {
            background-color: rgba(15, 23, 42, 0.9);
            border-color: #059669;
            box-shadow: 0 0 0 6px rgba(5, 150, 105, 0.15);
            transform: translateY(-2px);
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

        /* Form validation styling */
        .was-validated .form-control:valid {
            border-color: #10b981;
            background-image: none;
        }
        .was-validated .form-control:invalid {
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
                    <div class="page-header d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pb-3 mb-4">
                        <h1 class="h3 d-flex align-items-center gap-3 m-0">
                            <span class="icon-box"><i class="fa-solid fa-folder-tree"></i></span>
                            <div>
                                <span>${not empty category ? 'Sửa' : 'Thêm'} Danh Mục</span>
                                <div class="text-muted fs-6 fw-normal mt-1">Hệ thống quản lý nhóm ngành hàng cầu lông Badminton Shop</div>
                            </div>
                        </h1>
                        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary rounded-pill px-3 py-2">
                            <i class="fa-solid fa-arrow-left"></i> Quay lại danh sách
                        </a>
                    </div>
                    
                    <div class="card admin-glass-card admin-form-card shadow-sm border-0 mb-4 rounded-4 overflow-hidden w-100">
                        <div class="card-body p-4 p-md-5">
                            <form action="${pageContext.request.contextPath}/admin/categories" method="POST" class="needs-validation" novalidate id="categoryForm">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="maDanhMuc" value="${category.maDanhMuc}">
                                
                                <div class="mb-4">
                                    <label for="tenDanhMuc" class="form-label">
                                        <span>Tên Danh Mục <span class="text-danger">*</span></span>
                                        <span class="text-muted fw-normal lowercase fs-7">Tên nhóm ngành hàng hiển thị</span>
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text px-3  border-2 border-end-0 rounded-start-4 text-primary"><i class="fa-solid fa-tag"></i></span>
                                        <input type="text" class="form-control border-start-0 ps-2" id="tenDanhMuc" name="tenDanhMuc" value="${category.tenDanhMuc}" required placeholder="Ví dụ: Vợt Cầu Lông, Giày Cầu Lông...">
                                        <div class="invalid-feedback">Tên danh mục không được để trống.</div>
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label for="moTa" class="form-label">
                                        <span>Mô tả</span>
                                        <span class="text-muted fw-normal lowercase fs-7">Thông tin giới thiệu chi tiết</span>
                                    </label>
                                    <textarea class="form-control" id="moTa" name="moTa" rows="5" placeholder="Nhập mô tả chi tiết cho danh mục sản phẩm này...">${category.moTa}</textarea>
                                </div>
                                
                                <div class="d-flex gap-3 justify-content-end pt-4 border-top">
                                    <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary shadow-sm">
                                        <i class="fa-solid fa-arrow-left"></i> Hủy Bỏ
                                    </a>
                                    <button type="submit" class="btn btn-success shadow">
                                        <i class="fa-solid fa-floppy-disk"></i> Lưu Thông Tin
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
    <script src="${pageContext.request.contextPath}/assets/js/animations.js"></script>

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
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>