/**
 * Quản lý lỗi tập trung & kiểm thực dữ liệu (Centralized AppError & Validation)
 * Tuân thủ chuẩn Antigravity Pro: Không nuốt lỗi, chuẩn hóa mã trạng thái và logging.
 */

class AppError extends Error {
    constructor(message, statusCode = 500, errorCode = 'INTERNAL_ERROR', details = []) {
        super(message);
        this.name = 'AppError';
        this.statusCode = statusCode;
        this.errorCode = errorCode;
        this.details = details;
        this.isOperational = true;
    }
}

const ErrorHandler = {
    handle(error, context = 'Hệ thống') {
        const errorObj = typeof error === 'string' ? { message: error } : (error || {});
        const statusCode = errorObj.statusCode || 500;
        const message = errorObj.message || 'Đã xảy ra lỗi không xác định.';
        const errorCode = errorObj.errorCode || 'UNKNOWN_ERROR';
        const details = errorObj.details || [];
        
        console.error(`[${context}] [${errorCode} - ${statusCode}]:`, message, details);

        if (typeof showToast === 'function') {
            showToast(message, statusCode >= 500 ? 'error' : 'warning');
        }

        return {
            success: false,
            error: {
                code: errorCode,
                message,
                details
            }
        };
    },

    formatSuccess(data) {
        return {
            success: true,
            data
        };
    }
};

if (typeof window !== 'undefined') {
    window.AppError = AppError;
    window.ErrorHandler = ErrorHandler;
}

if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        AppError,
        ErrorHandler,
        default: { AppError, ErrorHandler }
    };
}

