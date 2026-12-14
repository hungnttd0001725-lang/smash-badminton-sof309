<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Lại Mật Khẩu - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <!-- Google Fonts Inter / Plus Jakarta Sans -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --primary-color: #059669;
            --primary-gradient: linear-gradient(135deg, #059669 0%, #047857 50%, #10b981 100%);
            --primary-hover: #047857;
            --bg-body: #0f172a; 
            --bg-gradient: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --card-bg: rgba(255, 255, 255, 0.95);
            --success-color: #10b981;
        }

        /* Đảm bảo html và body chiếm trọn màn hình theo chiều dọc */
        html, body {
            height: 100%;
            margin: 0;
        }

        body {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            background: var(--bg-gradient);
            color: var(--text-main);
            display: flex;
            flex-direction: column;
            -webkit-font-smoothing: antialiased;
            position: relative;
        }

        .main-auth-container {
            flex: 1 0 auto; /* Giúp vùng chứa co giãn tự động đẩy Footer xuống đáy */
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 3rem 1.25rem;
            position: relative;
            overflow: hidden;
        }

        /* Hiệu ứng nền trang trí chuyển động màu sắc lung linh phía sau */
        .main-auth-container::before, .main-auth-container::after {
            content: '';
            position: absolute;
            width: 450px;
            height: 450px;
            border-radius: 50%;
            filter: blur(80px);
            z-index: 0;
            opacity: 0.5;
            animation: floatBubble 10s infinite alternate ease-in-out;
            pointer-events: none;
        }
        .main-auth-container::before {
            background: rgba(5, 150, 105, 0.12);
            top: -10%;
            left: -10%;
        }
        .main-auth-container::after {
            background: rgba(16, 185, 129, 0.08);
            bottom: -10%;
            right: -10%;
            animation-delay: -5s;
        }

        @keyframes floatBubble {
            0% { transform: translateY(0) scale(1); }
            100% { transform: translateY(30px) scale(1.1); }
        }

        /* Đảm bảo footer không bị bóp méo */
        footer, .footer {
            flex-shrink: 0;
        }

        .auth-card {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.8);
            border-radius: 2rem;
            box-shadow: 0 20px 40px -15px rgba(15, 23, 42, 0.1), 0 0 0 1px rgba(255, 255, 255, 0.8) inset;
            max-width: 480px;
            width: 100%;
            position: relative;
            z-index: 1;
            transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
            animation: cardEntrance 0.7s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }

        @keyframes cardEntrance {
            from {
                opacity: 0;
                transform: translateY(25px) scale(0.97);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        .auth-card:hover {
            box-shadow: 0 30px 60px -15px rgba(5, 150, 105, 0.18), 0 0 0 1px rgba(255, 255, 255, 1) inset;
            transform: translateY(-5px);
        }

        .icon-box {
            width: 85px;
            height: 85px;
            background: var(--primary-gradient);
            color: #ffffff;
            border-radius: 1.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.2rem;
            margin: 0 auto 1.75rem;
            box-shadow: 0 12px 25px rgba(5, 150, 105, 0.35);
            transform: rotate(-5deg);
            transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .auth-card:hover .icon-box {
            transform: rotate(0deg) scale(1.08);
        }

        .form-label {
            font-size: 0.78rem;
            letter-spacing: 0.8px;
            font-weight: 700;
            color: var(--text-muted);
            margin-bottom: 0.5rem;
        }

        .form-control {
            background-color: transparent;
            padding: 0.85rem 1.1rem;
            font-size: 0.95rem;
            border: none;
            box-shadow: none;
            color: var(--text-main);
            font-weight: 500;
        }

        .form-control:focus {
            background-color: transparent;
            box-shadow: none;
            color: var(--text-main);
        }

        .input-group {
            border-radius: 1rem;
            overflow: hidden;
            border: 1.5px solid var(--border-color);
            background-color: #060911;
            transition: all 0.3s ease;
        }

        .input-group:focus-within {
            box-shadow: 0 0 0 4px rgba(5, 150, 105, 0.15);
            border-color: var(--primary-color);
            background-color: rgba(15, 23, 42, 0.95);
        }

        .input-group.is-valid-group {
            border-color: var(--success-color) !important;
            background-color: #f0fdf4 !important;
        }
        .input-group.is-valid-group .input-group-text:first-child {
            color: var(--success-color) !important;
        }

        .input-group-text {
            background-color: transparent;
            border: none;
            color: var(--text-muted);
            padding-left: 1.1rem;
            padding-right: 1.1rem;
            transition: all 0.3s ease;
        }

        .input-group:focus-within .input-group-text {
            color: var(--primary-color);
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20%, 60% { transform: translateX(-6px); }
            40%, 80% { transform: translateX(6px); }
        }

        .is-invalid-shake {
            animation: shake 0.4s ease-in-out;
            border-color: #ef4444 !important;
            background-color: #fef2f2 !important;
        }

        .password-requirements {
            display: flex;
            gap: 0.4rem;
            flex-wrap: wrap;
            margin-top: 0.6rem;
        }

        .requirement-pill {
            font-size: 0.72rem;
            padding: 0.25rem 0.65rem;
            border-radius: 50rem;
            background-color: #0b1329;
            color: var(--text-muted);
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.3rem;
            font-weight: 500;
        }

        .requirement-pill.valid {
            background-color: #d1fae5;
            color: #065f46;
            transform: scale(1.02);
        }

        .btn-primary-custom {
            background: var(--primary-gradient);
            border: none;
            padding: 0.95rem 1.5rem;
            font-weight: 700;
            font-size: 1rem;
            letter-spacing: 0.3px;
            border-radius: 1rem;
            box-shadow: 0 10px 22px rgba(5, 150, 105, 0.35);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
            overflow: hidden;
        }

        .btn-primary-custom::after {
            content: '';
            position: absolute;
            top: 0; left: -100%; width: 100%; height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: 0.6s;
        }

        .btn-primary-custom:hover::after {
            left: 100%;
        }

        .btn-primary-custom:hover {
            box-shadow: 0 15px 30px rgba(5, 150, 105, 0.45);
            transform: translateY(-2px);
            filter: brightness(1.05);
        }

        .btn-primary-custom:active {
            transform: translateY(0);
        }

        .btn-primary-custom:disabled {
            background: #cbd5e1;
            box-shadow: none;
            transform: none;
            opacity: 0.7;
        }

        .alert {
            border-radius: 1rem;
            font-size: 0.9rem;
            border: none;
            animation: fadeIn 0.4s ease-out forwards;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-5px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .generate-pass-btn {
            font-size: 0.75rem;
            color: var(--primary-color);
            background: rgba(5, 150, 105, 0.1);
            border: 1px solid rgba(5, 150, 105, 0.2);
            padding: 0.25rem 0.7rem;
            border-radius: 8px;
            font-weight: 700;
            transition: all 0.25s ease;
        }
        .generate-pass-btn:hover {
            background: var(--primary-color);
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.3);
        }

        .progress {
            background-color: #e2e8f0;
            overflow: hidden;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="main-auth-container">
        <div class="auth-card p-4 p-md-5">
            <div class="text-center mb-4">
                <div class="icon-box">
                    <i class="bi bi-shield-lock-fill"></i>
                </div>
                <h3 class="fw-extrabold mb-2 text-dark" style="letter-spacing: -0.5px; font-weight: 800;">Tạo Mật Khẩu Mới</h3>
                <p class="text-muted mb-0" style="font-size: 0.92rem; line-height: 1.6;">
                    Vui lòng nhập mật khẩu mới bảo mật hơn cho tài khoản Badminton Shop của bạn.
                </p>
            </div>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger d-flex align-items-center mb-4 shadow-sm" style="background-color: #fef2f2; color: #991b1b; border-left: 4px solid #ef4444;">
                    <i class="bi bi-exclamation-triangle-fill fs-5 me-2 flex-shrink-0"></i>
                    <div><c:out value="${errorMessage}"/></div>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/reset-password" method="POST" id="resetPasswordForm">
    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <input type="hidden" name="token" value="<c:out value='${token}'/>">
                
                <div class="mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-1">
                        <label for="newPassword" class="form-label text-uppercase mb-0">
                            MẬT KHẨU MỚI <span class="text-danger">*</span>
                        </label>
                        <button type="button" class="generate-pass-btn" id="generateBtn" title="Tự động tạo mật khẩu mạnh">
                            <i class="bi bi-magic me-1"></i> Tự sinh mật khẩu
                        </button>
                    </div>
                    
                    <div class="input-group mt-2" id="groupNewPassword">
                        <span class="input-group-text"><i class="bi bi-lock"></i></span>
                        <input type="password" class="form-control form-control-lg" id="newPassword" name="newPassword" required placeholder="••••••••" autocomplete="new-password">
                        <span class="input-group-text" style="cursor:pointer;" onclick="togglePassword('newPassword', this)">
                            <i class="bi bi-eye-slash"></i>
                        </span>
                    </div>
                    
                    <div id="spaceWarning" class="text-warning mt-1 fw-medium" style="font-size: 0.78rem; display: none;">
                        <i class="bi bi-exclamation-triangle"></i> Lưu ý: Mật khẩu không nên chứa khoảng trắng ở đầu hoặc cuối.
                    </div>

                    <div class="password-strength-container mt-2">
                        <div class="progress mb-2" style="height: 6px; border-radius: 10px;">
                            <div id="strengthBar" class="progress-bar" role="progressbar" style="width: 0%; transition: width 0.4s ease, background-color 0.4s ease;"></div>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <small id="strengthText" class="text-muted fw-bold" style="font-size: 0.75rem;"></small>
                        </div>
                        <div class="password-requirements">
                            <span id="req-length" class="requirement-pill"><i class="bi bi-circle"></i> Tối thiểu 6 ký tự</span>
                            <span id="req-case" class="requirement-pill"><i class="bi bi-circle"></i> Chữ hoa & số</span>
                            <span id="req-special" class="requirement-pill"><i class="bi bi-circle"></i> Ký tự đặc biệt</span>
                        </div>
                    </div>
                </div>
                
                <div class="mb-4">
                    <label for="confirmPassword" class="form-label text-uppercase">
                        XÁC NHẬN MẬT KHẨU <span class="text-danger">*</span>
                    </label>
                    <div class="input-group" id="groupConfirmPassword">
                        <span class="input-group-text"><i class="bi bi-lock-fill"></i></span>
                        <input type="password" class="form-control form-control-lg" id="confirmPassword" name="confirmPassword" required placeholder="••••••••" autocomplete="new-password">
                        <span class="input-group-text" style="cursor:pointer;" onclick="togglePassword('confirmPassword', this)">
                            <i class="bi bi-eye-slash"></i>
                        </span>
                    </div>
                    <div id="matchError" class="text-danger mt-1 fw-medium" style="font-size: 0.8rem; display: none;">
                        <i class="bi bi-exclamation-circle"></i> Mật khẩu xác nhận không khớp.
                    </div>
                    <div id="matchSuccess" class="text-success mt-1 fw-medium" style="font-size: 0.8rem; display: none;">
                        <i class="bi bi-check-circle-fill"></i> Mật khẩu khớp hoàn hảo!
                    </div>
                </div>
                
                <button type="submit" class="btn btn-primary-custom btn-lg w-100 text-white fw-bold mb-3" id="submitBtn" disabled>
                    <span id="btnText"><i class="bi bi-check-circle-fill me-2"></i> Đặt Lại Mật Khẩu</span>
                    <span id="btnSpinner" class="d-none">
                        <span class="spinner-border spinner-border-sm me-2" role="status" aria-hidden="true"></span>
                        Đang xử lý...
                    </span>
                </button>

                <div class="text-center mt-3">
                    <a href="${pageContext.request.contextPath}/login" class="text-decoration-none text-muted fw-semibold" style="font-size: 0.88rem; transition: color 0.2s;">
                        <i class="bi bi-arrow-left me-1"></i> Quay lại trang đăng nhập
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- Nhúng Footer hoàn chỉnh vào chân trang -->
    <jsp:include page="/views/layout/footer_v2.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function togglePassword(inputId, iconElement) {
            const input = document.getElementById(inputId);
            const icon = iconElement.querySelector('i');
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            } else {
                input.type = 'password';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            }
        }

        document.addEventListener("DOMContentLoaded", function () {
            const newPassword = document.getElementById("newPassword");
            const groupNewPassword = document.getElementById("groupNewPassword");
            const confirmPassword = document.getElementById("confirmPassword");
            const groupConfirmPassword = document.getElementById("groupConfirmPassword");
            const matchError = document.getElementById("matchError");
            const matchSuccess = document.getElementById("matchSuccess");
            const spaceWarning = document.getElementById("spaceWarning");
            const submitBtn = document.getElementById("submitBtn");
            const strengthBar = document.getElementById("strengthBar");
            const strengthText = document.getElementById("strengthText");
            const generateBtn = document.getElementById("generateBtn");

            const reqLength = document.getElementById("req-length");
            const reqCase = document.getElementById("req-case");
            const reqSpecial = document.getElementById("req-special");

            if (generateBtn) {
                generateBtn.addEventListener("click", function () {
                    const chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#$!%*?&";
                    let generated = "";
                    generated += "A" + Math.floor(Math.random() * 9) + "@";
                    for (let i = 0; i < 7; i++) {
                        generated += chars.charAt(Math.floor(Math.random() * chars.length));
                    }
                    newPassword.value = generated;
                    confirmPassword.value = generated;
                    
                    newPassword.dispatchEvent(new Event('input'));
                    confirmPassword.dispatchEvent(new Event('input'));
                    
                    generateBtn.innerHTML = '<i class="bi bi-check2 me-1"></i> Đã tạo!';
                    setTimeout(() => {
                        generateBtn.innerHTML = '<i class="bi bi-magic me-1"></i> Tự sinh mật khẩu';
                    }, 1500);
                });
            }

            function updateRequirement(element, isValid) {
                const icon = element.querySelector("i");
                if (isValid) {
                    element.classList.add("valid");
                    icon.className = "bi bi-check-circle-fill text-success";
                } else {
                    element.classList.remove("valid");
                    icon.className = "bi bi-circle";
                }
            }

            function validateFormState() {
                const pass = newPassword.value;
                const confirmPass = confirmPassword.value;
                
                let isLengthValid = pass.length >= 6;
                let isCaseValid = /[A-Z]/.test(pass) && /[0-9]/.test(pass);
                let isSpecialValid = /[^A-Za-z0-9]/.test(pass);

                updateRequirement(reqLength, isLengthValid);
                updateRequirement(reqCase, isCaseValid);
                updateRequirement(reqSpecial, isSpecialValid);

                if (pass.startsWith(" ") || pass.endsWith(" ")) {
                    spaceWarning.style.display = "block";
                } else {
                    spaceWarning.style.display = "none";
                }

                let isMatch = confirmPass && pass === confirmPass;
                let isMismatch = confirmPass && pass !== confirmPass;

                if (isMismatch) {
                    matchError.style.display = "block";
                    matchSuccess.style.display = "none";
                    groupConfirmPassword.classList.add("is-invalid-shake");
                    groupConfirmPassword.classList.remove("is-valid-group");
                    setTimeout(() => groupConfirmPassword.classList.remove("is-invalid-shake"), 400);
                } else if (isMatch) {
                    matchError.style.display = "none";
                    matchSuccess.style.display = "block";
                    groupConfirmPassword.classList.remove("is-invalid-shake");
                    groupConfirmPassword.classList.add("is-valid-group");
                } else {
                    matchError.style.display = "none";
                    matchSuccess.style.display = "none";
                    groupConfirmPassword.classList.remove("is-invalid-shake", "is-valid-group");
                }

                if (isLengthValid && isCaseValid && isSpecialValid) {
                    groupNewPassword.classList.add("is-valid-group");
                } else {
                    groupNewPassword.classList.remove("is-valid-group");
                }

                if (isLengthValid && isMatch && isCaseValid && isSpecialValid) {
                    submitBtn.removeAttribute("disabled");
                } else {
                    submitBtn.setAttribute("disabled", "true");
                }
            }

            if (newPassword) {
                newPassword.addEventListener("input", function () {
                    const val = this.value;
                    let strength = 0;
                    
                    if (val.length >= 6) strength += 33;
                    if (/[A-Z]/.test(val) && /[0-9]/.test(val)) strength += 34;
                    if (/[^A-Za-z0-9]/.test(val)) strength += 33;

                    strengthBar.style.width = strength + "%";
                    if (strength <= 33) {
                        strengthBar.className = "progress-bar bg-danger";
                        strengthText.textContent = "Độ mạnh: Yếu";
                        strengthText.className = "text-danger fw-bold";
                    } else if (strength <= 67) {
                        strengthBar.className = "progress-bar bg-warning";
                        strengthText.textContent = "Độ mạnh: Trung bình";
                        strengthText.className = "text-warning fw-bold";
                    } else {
                        strengthBar.className = "progress-bar bg-success";
                        strengthText.textContent = "Độ mạnh: Mạnh";
                        strengthText.className = "text-success fw-bold";
                    }

                    if (val.length === 0) {
                        strengthBar.style.width = "0%";
                        strengthText.textContent = "";
                    }

                    validateFormState();
                });
            }

            if (confirmPassword) {
                confirmPassword.addEventListener("input", validateFormState);
            }

            const form = document.getElementById("resetPasswordForm");
            if (form) {
                let isSubmitted = false;
                form.addEventListener("submit", function (e) {
                    const pass = newPassword.value;
                    const confirmPass = confirmPassword.value;
                    if (pass !== confirmPass || pass.length < 6) {
                        e.preventDefault();
                        return;
                    }

                    if (isSubmitted) {
                        e.preventDefault();
                        return;
                    }
                    isSubmitted = true;
                    
                    submitBtn.setAttribute("disabled", "true");
                    document.getElementById("btnText").classList.add("d-none");
                    document.getElementById("btnSpinner").classList.remove("d-none");
                });
            }
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>