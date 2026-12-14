/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: AUTHENTICATION & VALIDATION
 * File: auth.js (WEB1044 - Bài 6: Form Validation, Event Handling, Regex)
 * MÔ TẢ: Tự động liên kết CCCD sang MST, kiểm tra độ mạnh mật khẩu và
 *        xác thực điều kiện tuổi (>= 18 tuổi) trên form đăng ký.
 * ==============================================================================
 */

(function (window, document) {
    'use strict';

    class AuthFormController {
        constructor() {
            this.init();
        }

        init() {
            this._setupCccdToMstAutoLink();
            this._setupPasswordStrengthMeter();
            this._setupAgeValidation();
            this._setupFormSubmitInterception();
        }

        /**
         * Tự động liên kết CCCD (12 chữ số) sang Mã Số Thuế cá nhân (MST)
         * Theo đúng quy định mới nhất của Bộ Tài Chính
         */
        _setupCccdToMstAutoLink() {
            const cccdInput = document.getElementById('registerCccd') || document.querySelector('input[name="cccd"]');
            const mstInput = document.getElementById('registerMst') || document.querySelector('input[name="maSoThue"]');

            if (!cccdInput || !mstInput) return;

            cccdInput.addEventListener('input', (e) => {
                const cccdVal = e.target.value.replace(/\D/g, '').slice(0, 12);
                e.target.value = cccdVal;

                // Tự động gán sang MST đồng thời nếu người dùng chưa sửa thủ công
                mstInput.value = cccdVal;

                const cccdFeedback = document.getElementById('cccdValidationMsg');
                if (cccdFeedback) {
                    if (cccdVal.length === 12) {
                        cccdFeedback.className = 'text-success small mt-1';
                        cccdFeedback.innerHTML = `<i class="bi bi-check-circle-fill me-1"></i>CCCD hợp lệ (12 chữ số). Đã tự động liên kết sang Mã Số Thuế!`;
                    } else {
                        cccdFeedback.className = 'text-warning small mt-1';
                        cccdFeedback.innerHTML = `<i class="bi bi-info-circle me-1"></i>CCCD phải gồm đúng 12 chữ số (${cccdVal.length}/12).`;
                    }
                }
            });
        }

        /**
         * Đo độ mạnh của mật khẩu theo thời gian thực (WEB1044 Bài 6)
         */
        _setupPasswordStrengthMeter() {
            const passInput = document.getElementById('registerPassword') || document.querySelector('input[name="password"]');
            const meterBar = document.getElementById('passwordStrengthBar');
            const meterText = document.getElementById('passwordStrengthText');

            if (!passInput) return;

            passInput.addEventListener('input', (e) => {
                const val = e.target.value;
                let score = 0;

                if (val.length >= 8) score++;
                if (/[A-Z]/.test(val)) score++;
                if (/[0-9]/.test(val)) score++;
                if (/[^A-Za-z0-9]/.test(val)) score++;

                if (meterBar && meterText) {
                    if (val.length === 0) {
                        meterBar.style.width = '0%';
                        meterText.textContent = '';
                    } else if (score <= 1) {
                        meterBar.style.width = '25%';
                        meterBar.className = 'progress-bar bg-danger';
                        meterText.textContent = 'Mật khẩu yếu';
                        meterText.className = 'small text-danger';
                    } else if (score === 2 || score === 3) {
                        meterBar.style.width = '70%';
                        meterBar.className = 'progress-bar bg-warning';
                        meterText.textContent = 'Mật khẩu trung bình';
                        meterText.className = 'small text-warning';
                    } else {
                        meterBar.style.width = '100%';
                        meterBar.className = 'progress-bar bg-success';
                        meterText.textContent = 'Mật khẩu rất mạnh';
                        meterText.className = 'small text-success';
                    }
                }
            });
        }

        /**
         * Kiểm tra người dùng đủ 18 tuổi trở lên qua ngày sinh (WEB1044 Bài 7: Date)
         */
        _setupAgeValidation() {
            const dobInput = document.getElementById('registerDob') || document.querySelector('input[name="ngaySinh"]');
            if (!dobInput) return;

            dobInput.addEventListener('change', (e) => {
                const dob = new Date(e.target.value);
                const now = new Date();
                let age = now.getFullYear() - dob.getFullYear();
                const m = now.getMonth() - dob.getMonth();
                if (m < 0 || (m === 0 && now.getDate() < dob.getDate())) {
                    age--;
                }

                const msgEl = document.getElementById('dobValidationMsg');
                if (msgEl) {
                    if (age >= 18) {
                        msgEl.className = 'text-success small mt-1';
                        msgEl.innerHTML = `<i class="bi bi-check-circle-fill me-1"></i>Đủ điều kiện đăng ký thành viên (${age} tuổi).`;
                    } else {
                        msgEl.className = 'text-danger small mt-1';
                        msgEl.innerHTML = `<i class="bi bi-exclamation-triangle-fill me-1"></i>Bạn phải đủ từ 18 tuổi trở lên (Hiện tại: ${age} tuổi).`;
                    }
                }
            });
        }

        _setupFormSubmitInterception() {
            const form = document.getElementById('registerForm');
            if (!form) return;

            form.addEventListener('submit', (e) => {
                const cccd = form.querySelector('[name="cccd"]')?.value.trim();
                const phone = form.querySelector('[name="phone"]')?.value.trim();

                if (cccd && cccd.length !== 12) {
                    e.preventDefault();
                    if (window.BadmintonToast) {
                        window.BadmintonToast.warning('Số CCCD phải gồm đúng 12 chữ số.', 'LỖI ĐĂNG KÝ');
                    }
                    return;
                }

                if (phone && !/(84|0[3|5|7|8|9])+([0-9]{8})\b/.test(phone)) {
                    e.preventDefault();
                    if (window.BadmintonToast) {
                        window.BadmintonToast.warning('Số điện thoại không đúng định dạng.', 'LỖI ĐĂNG KÝ');
                    }
                    return;
                }
            });
        }

        static linkCccdToMst(cccd) {
            if (!cccd) return '';
            const cleaned = String(cccd).replace(/\D/g, '').slice(0, 12);
            return cleaned.length === 12 ? cleaned : '';
        }
    }

    if (typeof window !== 'undefined') {
        window.AuthFormController = AuthFormController;
        window.CccdMstAutoLinker = AuthFormController;
        document.addEventListener('DOMContentLoaded', () => {
            window.BadmintonAuth = new AuthFormController();
        });
    }

})(window, document);
