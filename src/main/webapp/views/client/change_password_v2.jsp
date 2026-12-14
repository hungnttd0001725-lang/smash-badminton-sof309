<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đổi Mật Khẩu - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 100%);
            --surface-color: #ffffff;
            --bg-color: #f8fafc;
            --border-color: #f1f5f9;
            --text-main: #0f172a;
            --text-muted: #64748b;
        }

        body {
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            color: var(--text-main);
            background-color: var(--bg-color);
            letter-spacing: -0.01em;
        }

        /* Glassmorphism Card & Smooth Shadows */
        .card {
            border-radius: 1.5rem !important;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.05) !important;
            border: 1px solid rgba(226, 232, 240, 0.8) !important;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(12px);
            transition: transform 0.3s ease;
        }

        .card-header {
            background-color: transparent !important;
            border-bottom: 1px solid var(--border-color) !important;
            padding: 1.75rem 2rem !important;
        }

        /* Sidebar hiện đại với hiệu ứng Glass/Hover mượt mà */
        .account-sidebar .list-group-item {
            border: none;
            padding: 0.85rem 1.25rem;
            margin-bottom: 0.5rem;
            border-radius: 1rem !important;
            font-weight: 500;
            color: var(--text-muted);
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .account-sidebar .list-group-item:hover {
            background-color: rgba(5, 150, 105, 0.06);
            color: #059669;
            transform: translateX(6px);
        }

        .account-sidebar .list-group-item.active {
            background: var(--primary-gradient);
            color: white;
            box-shadow: 0 10px 20px -5px rgba(5, 150, 105, 0.4);
        }

        /* Modern Inputs & Floating Focus */
        .form-control {
            border-radius: 1rem !important;
            padding: 0.8rem 1.1rem;
            border-color: #cbd5e1;
            font-size: 0.925rem;
            transition: all 0.25s ease;
        }

        .form-control:focus {
            border-color: #059669;
            box-shadow: 0 0 0 5px rgba(5, 150, 105, 0.12);
        }

        .input-group {
            border-radius: 1rem !important;
            overflow: hidden;
            border: 1px solid #cbd5e1;
            transition: all 0.25s ease;
        }

        .input-group:focus-within {
            border-color: #059669;
            box-shadow: 0 0 0 5px rgba(5, 150, 105, 0.12);
        }

        .input-group .form-control {
            border: none !important;
            box-shadow: none !important;
        }

        .input-group-text {
            background-color: #060911;
            border: none;
            color: var(--text-muted);
            padding-left: 1.25rem;
            padding-right: 1.25rem;
        }

        /* Buttons Style */
        .btn {
            border-radius: 1rem !important;
            font-weight: 600;
            padding: 0.8rem 1.75rem;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .btn-primary {
            background: var(--primary-gradient);
            border: none;
            box-shadow: 0 6px 15px rgba(5, 150, 105, 0.3);
        }

        .btn-primary:hover {
            box-shadow: 0 10px 25px rgba(5, 150, 105, 0.45);
            transform: translateY(-2px);
        }

        /* Badge Style */
        .badge {
            font-weight: 600;
            letter-spacing: 0.02em;
            padding: 0.6em 1.2em;
            border-radius: 50rem !important;
        }

        /* Breadcrumb Modern */
        .breadcrumb-item + .breadcrumb-item::before {
            content: "";
            font-family: "bootstrap-icons";
            font-size: 0.7rem;
            color: #94a3b8;
        }

        /* Password Strength Meter Indicator */
        .password-strength-bar {
            height: 4px;
            border-radius: 2px;
            transition: all 0.3s ease;
            background-color: #e2e8f0;
        }

        /* Hiệu ứng nâng cấp cho Cục Lời khuyên bảo mật */
        .security-tip-box {
            background: linear-gradient(135deg, #f0fdf4 0%, #ecfdf5 100%);
            border: 1px solid rgba(5, 150, 105, 0.2);
            border-radius: 1.25rem;
            transition: all 0.35s cubic-bezier(0.4, 0, 0.2, 1);
        }
        .security-tip-box:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 30px -10px rgba(5, 150, 105, 0.2);
            border-color: rgba(5, 150, 105, 0.35);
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
                <li class="breadcrumb-item active text-primary fw-semibold" aria-current="page">Đổi mật khẩu</li>
            </ol>
        </nav>

        <div class="row g-4 animate-fade-in">
            <!-- SIDEBAR -->
            <div class="col-lg-4 col-xl-3 col-xxl-3">
                <jsp:include page="/views/layout/account_sidebar_v2.jsp" />
            </div>

            <!-- MAIN CONTENT -->
            <div class="col-lg-8 col-xl-9 col-xxl-9">
                <div class="card border-0 overflow-hidden">
                    <div class="card-header">
                        <h4 class="mb-1 fw-bold text-dark"><i class="bi bi-shield-lock me-2 text-primary"></i>Đổi Mật Khẩu</h4>
                        <p class="text-muted mb-0" style="font-size: 0.875rem;">Cập nhật mật khẩu định kỳ giúp tăng cường lớp bảo mật cho tài khoản của bạn</p>
                    </div>
                    <div class="card-body p-4 p-md-5">
                        <c:if test="${not empty successMessage}">
                            <div class="alert alert-success border-0 bg-success-subtle text-success py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm">
                                <i class="bi bi-check-circle-fill fs-5 me-2 flex-shrink-0"></i>
                                <div><c:out value="${successMessage}"/></div>
                            </div>
                        </c:if>
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger border-0 bg-danger-subtle text-danger py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm">
                                <i class="bi bi-exclamation-triangle-fill fs-5 me-2 flex-shrink-0"></i>
                                <div><c:out value="${errorMessage}"/></div>
                            </div>
                        </c:if>

                        <div class="row align-items-center g-4">
                            <div class="col-lg-7">
                                <form action="${pageContext.request.contextPath}/change-password" method="POST" id="pwForm" novalidate>
    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                    <div class="mb-3">
                                        <label for="currentPassword" class="form-label fw-semibold text-secondary" style="font-size:0.8rem; letter-spacing:0.04em;">
                                            MẬT KHẨU HIỆN TẠI <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                            <input type="password" class="form-control" id="currentPassword" name="currentPassword" placeholder="Nhập mật khẩu hiện tại" required>
                                            <button class="input-group-text bg-dark text-white border border-secondary border-opacity-25 text-muted" type="button" onclick="togglePw('currentPassword','eye1')" style="cursor:pointer;">
                                                <i class="bi bi-eye" id="eye1"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="newPassword" class="form-label fw-semibold text-secondary" style="font-size:0.8rem; letter-spacing:0.04em;">
                                            MẬT KHẨU MỚI <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-key"></i></span>
                                            <input type="password" class="form-control" id="newPassword" name="newPassword" placeholder="Nhập mật khẩu mới (tối thiểu 6 ký tự)" required minlength="6" oninput="checkStrength(this.value)">
                                            <button class="input-group-text bg-dark text-white border border-secondary border-opacity-25 text-muted" type="button" onclick="togglePw('newPassword','eye2')" style="cursor:pointer;">
                                                <i class="bi bi-eye" id="eye2"></i>
                                            </button>
                                        </div>
                                        <!-- Dynamic Strength Meter -->
                                        <div class="mt-2">
                                            <div class="row g-1 mb-1">
                                                <div class="col"><div id="strength-1" class="password-strength-bar"></div></div>
                                                <div class="col"><div id="strength-2" class="password-strength-bar"></div></div>
                                                <div class="col"><div id="strength-3" class="password-strength-bar"></div></div>
                                                <div class="col"><div id="strength-4" class="password-strength-bar"></div></div>
                                            </div>
                                            <div class="d-flex justify-content-between align-items-center">
                                                <small id="strengthText" class="text-muted" style="font-size: 0.75rem;">Độ mạnh: Trống</small>
                                                <small class="text-muted" style="font-size: 0.75rem;">Tối thiểu 6 ký tự</small>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mb-4">
                                        <label for="confirmNewPassword" class="form-label fw-semibold text-secondary" style="font-size:0.8rem; letter-spacing:0.04em;">
                                            XÁC NHẬN MẬT KHẨU MỚI <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-key-fill"></i></span>
                                            <input type="password" class="form-control" id="confirmNewPassword" name="confirmNewPassword" placeholder="Nhập lại mật khẩu mới" required minlength="6">
                                            <button class="input-group-text bg-dark text-white border border-secondary border-opacity-25 text-muted" type="button" onclick="togglePw('confirmNewPassword','eye3')" style="cursor:pointer;">
                                                <i class="bi bi-eye" id="eye3"></i>
                                            </button>
                                        </div>
                                        <div class="invalid-feedback" id="pwError">Mật khẩu xác nhận không khớp với mật khẩu mới!</div>
                                    </div>
                                    
                                    <button type="submit" class="btn btn-primary w-100 shadow-sm py-3">
                                        <i class="bi bi-check2-circle me-2 fs-5 align-middle"></i> Cập Nhật Mật Khẩu Mới
                                    </button>
                                </form>
                            </div>

                            <!-- CỤC LỜI KHUYÊN BẢO MẬT ĐÃ ĐƯỢC NÂNG CẤP GIAO DIỆN & HIỆU ỨNG -->
                            <div class="col-lg-5 d-none d-lg-flex flex-column align-items-center justify-content-center text-center p-4 border-start">
                                <div class="security-tip-box p-4 w-100 h-100 d-flex flex-column align-items-center justify-content-center">
                                    <div class="p-3 rounded-circle text-white mb-3 shadow-lg" style="font-size: 2.5rem; width: 85px; height: 85px; display: flex; align-items: center; justify-content: center; background: linear-gradient(135deg, #059669 0%, #047857 100%); box-shadow: 0 10px 20px -5px rgba(5,150,105,0.4) !important;">
                                        <i class="bi bi-shield-check"></i>
                                    </div>
                                    <h6 class="fw-bold text-success mb-2">Lời khuyên bảo mật</h6>
                                    <p class="text-muted mb-0" style="font-size:0.85rem; line-height: 1.6;">
                                        Sử dụng kết hợp chữ hoa, chữ thường, số và ký tự đặc biệt để tài khoản Badminton Shop của bạn luôn được an toàn tuyệt đối.
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function togglePw(inputId, iconId) {
            const input = document.getElementById(inputId);
            const icon = document.getElementById(iconId);
            if (input.type === 'password') {
                input.type = 'text';
                icon.className = 'bi bi-eye-slash';
            } else {
                input.type = 'password';
                icon.className = 'bi bi-eye';
            }
        }

        function checkStrength(password) {
            const bars = [
                document.getElementById('strength-1'),
                document.getElementById('strength-2'),
                document.getElementById('strength-3'),
                document.getElementById('strength-4')
            ];
            const text = document.getElementById('strengthText');
            
            let score = 0;
            if (password.length >= 6) score++;
            if (/[A-Z]/.test(password)) score++;
            if (/[0-9]/.test(password)) score++;
            if (/[^A-Za-z0-9]/.test(password)) score++;

            const colors = ['#ef4444', '#f59e0b', '#3b82f6', '#10b981'];
            const labels = ['Trống', 'Yếu', 'Trung bình', 'Khá mạnh', 'Rất mạnh'];

            bars.forEach((bar, index) => {
                if (index < score && password.length > 0) {
                    bar.style.backgroundColor = colors[score - 1];
                } else {
                    bar.style.backgroundColor = '#e2e8f0';
                }
            });

            text.textContent = 'Độ mạnh: ' + (password.length === 0 ? 'Trống' : labels[score]);
            if(score > 0) {
                text.style.color = colors[score - 1];
            } else {
                text.style.color = '#64748b';
            }
        }

        document.getElementById('pwForm').addEventListener('submit', function(e) {
            const pw = document.getElementById('newPassword').value;
            const cpw = document.getElementById('confirmNewPassword').value;
            const cpwInput = document.getElementById('confirmNewPassword');
            
            if (pw !== cpw) {
                e.preventDefault();
                cpwInput.classList.add('is-invalid');
            } else {
                cpwInput.classList.remove('is-invalid');
            }
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>