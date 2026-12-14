/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: VALIDATOR
 * File: validator.js
 * Kiểm tra tính hợp lệ dữ liệu biểu mẫu (CCCD, MST, SĐT, Email, Tuổi >= 18, Pass).
 * ==============================================================================
 */

class FormValidator {
    /**
     * Xác thực CCCD 12 chữ số
     */
    static isValidCCCD(cccd) {
        if (!cccd) return false;
        const clean = String(cccd).trim();
        return /^[0-9]{12}$/.test(clean);
    }

    /**
     * Xác thực Mã Số Thuế:
     * - Cá nhân: 12 chữ số (theo CCCD - Đề án 06)
     * - Doanh nghiệp: 10 chữ số
     * - Chi nhánh: 13 hoặc 14 ký tự (VD: 0312345678-001)
     */
    static isValidTaxCode(taxCode) {
        if (!taxCode || String(taxCode).trim() === '') return true; // Tùy chọn nếu không nhập
        const clean = String(taxCode).trim();
        return /^[0-9A-Za-z-]{10,14}$/.test(clean);
    }

    /**
     * Xác thực số điện thoại di động Việt Nam
     */
    static isValidPhone(phone) {
        if (!phone) return false;
        const clean = String(phone).trim().replace(/[\s.-]/g, '');
        return /^(0|\+84)(3[2-9]|5[2689]|7[06-9]|8[1-9]|9[0-9])[0-9]{7}$/.test(clean);
    }

    /**
     * Xác thực định dạng Email
     */
    static isValidEmail(email) {
        if (!email) return false;
        const clean = String(email).trim();
        const re = /^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$/;
        return re.test(clean);
    }

    /**
     * Xác thực tuổi yêu cầu tối thiểu 18 tuổi
     * @param {string|Date} dobInput - Chuỗi ngày sinh dạng yyyy-mm-dd
     * @returns {{isValid: boolean, age: number, message: string}}
     */
    static checkAge18Plus(dobInput) {
        if (!dobInput) {
            return { isValid: false, age: 0, message: 'Vui lòng chọn ngày, tháng, năm sinh.' };
        }
        const birthDate = new Date(dobInput);
        if (isNaN(birthDate.getTime())) {
            return { isValid: false, age: 0, message: 'Ngày sinh không đúng định dạng.' };
        }

        const today = new Date();
        let age = today.getFullYear() - birthDate.getFullYear();
        const monthDiff = today.getMonth() - birthDate.getMonth();
        if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
            age--;
        }

        if (age < 18) {
            return {
                isValid: false,
                age: age,
                message: `Bạn hiện tại ${age} tuổi. Hệ thống yêu cầu thành viên phải đủ từ 18 tuổi trở lên.`
            };
        }

        return {
            isValid: true,
            age: age,
            message: `Xác nhận: ${age} tuổi (Đủ điều kiện đăng ký thành viên).`
        };
    }

    /**
     * Đánh giá độ mạnh mật khẩu (0 - 100%)
     */
    static checkPasswordStrength(password) {
        if (!password) return { score: 0, label: 'Chưa nhập', isValid: false };
        let score = 0;
        if (password.length >= 8) score += 25;
        if (/[A-Z]/.test(password)) score += 25;
        if (/[0-9]/.test(password)) score += 25;
        if (/[^A-Za-z0-9]/.test(password)) score += 25;

        let label = 'Yếu';
        if (score >= 75) label = 'Rất mạnh';
        else if (score >= 50) label = 'Khá';
        else if (score >= 25) label = 'Trung bình';

        return {
            score,
            label,
            isValid: score >= 50 && password.length >= 8
        };
    }
}

if (typeof window !== 'undefined') {
    window.SmashValidator = FormValidator;
    window.BadmintonValidator = FormValidator;
    window.FormValidator = FormValidator;
}

if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        FormValidator,
        default: FormValidator
    };
}
