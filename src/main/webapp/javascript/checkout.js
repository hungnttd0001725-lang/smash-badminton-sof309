/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: CHECKOUT & PAYMENT
 * File: checkout.js (WEB1044 - Bài 3, 5, 6, 8: Tính toán, Form validation, VietQR)
 * MÔ TẢ: Xử lý quy trình thanh toán đặt hàng, tính phí vận chuyển theo khu vực,
 *        áp dụng voucher giảm giá và sinh mã thanh toán QR ngân hàng tự động.
 * ==============================================================================
 */

(function (window, document) {
    'use strict';

    class CheckoutController {
        constructor() {
            this.shippingFee = 30000;
            this.discountAmount = 0;
            this.appliedVoucher = null;
            this.init();
        }

        init() {
            this._setupShippingCalculation();
            this._setupVoucherSystem();
            this._setupPaymentMethodSwitch();
            this._setupFormValidation();
            this._updateOrderSummary();
        }

        /**
         * Tính toán phí vận chuyển dựa trên tổng tiền giỏ hàng (WEB1044 Bài 2 & 3)
         */
        _setupShippingCalculation() {
            const citySelect = document.getElementById('shippingProvince') || document.querySelector('[name="province"]');
            if (!citySelect) return;

            citySelect.addEventListener('change', () => {
                const subtotal = this._getSubtotal();
                // Miễn phí vận chuyển cho đơn hàng từ 1.000.000 đồng trở lên
                if (subtotal >= 1000000) {
                    this.shippingFee = 0;
                } else {
                    const isDaNang = citySelect.value.toLowerCase().includes('đà nẵng') || citySelect.value.toLowerCase().includes('da nang');
                    this.shippingFee = isDaNang ? 20000 : 35000;
                }
                this._updateOrderSummary();
            });
        }

        /**
         * Áp dụng mã giảm giá Flash Sale hoặc Voucher cá nhân
         */
        _setupVoucherSystem() {
            const applyBtn = document.getElementById('btnApplyVoucher');
            const voucherInput = document.getElementById('voucherInput');
            if (!applyBtn || !voucherInput) return;

            applyBtn.addEventListener('click', (e) => {
                e.preventDefault();
                const code = voucherInput.value.trim().toUpperCase();
                if (!code) {
                    if (window.BadmintonToast) window.BadmintonToast.warning('Vui lòng nhập mã voucher!', 'GIẢM GIÁ');
                    return;
                }

                // Kiểm tra mã Flash Sale từ hệ thống
                const flashConfig = window.BadmintonStorage ? window.BadmintonStorage.get('smash_flash_sale_config') : null;
                const subtotal = this._getSubtotal();

                if (flashConfig && flashConfig.active && flashConfig.voucherCode === code) {
                    this.discountAmount = Math.round(subtotal * (flashConfig.discountPercent / 100));
                    this.appliedVoucher = code;
                    if (window.BadmintonToast) {
                        window.BadmintonToast.success(`Đã áp dụng mã ${code}: Giảm ${flashConfig.discountPercent}%!`, 'VOUCHER FLASH SALE');
                    }
                } else if (code === 'FREESHIP') {
                    this.discountAmount = this.shippingFee;
                    this.appliedVoucher = code;
                    if (window.BadmintonToast) window.BadmintonToast.success('Đã áp dụng mã Miễn phí vận chuyển!', 'VOUCHER FREESHIP');
                } else if (code === 'VIP2026') {
                    this.discountAmount = 100000;
                    this.appliedVoucher = code;
                    if (window.BadmintonToast) window.BadmintonToast.success('Đã áp dụng mã VIP 2026: Giảm 100.000 đồng!', 'VOUCHER THÀNH CÔNG');
                } else {
                    if (window.BadmintonToast) window.BadmintonToast.error('Mã giảm giá không hợp lệ hoặc đã hết hạn.', 'VOUCHER THẤT BẠI');
                    return;
                }

                this._updateOrderSummary();
            });
        }

        /**
         * Chuyển đổi phương thức thanh toán & Hiển thị mã VietQR động
         */
        _setupPaymentMethodSwitch() {
            const paymentRadios = document.querySelectorAll('input[name="paymentMethod"]');
            const qrContainer = document.getElementById('vietQrPaymentBox');

            paymentRadios.forEach(radio => {
                radio.addEventListener('change', (e) => {
                    const method = e.target.value;
                    if (qrContainer) {
                        if (method === 'BANKING' || method === 'QR_CODE' || method === 'VIETQR') {
                            this._generateVietQR(qrContainer);
                            qrContainer.style.display = 'block';
                        } else {
                            qrContainer.style.display = 'none';
                        }
                    }
                });
            });
        }

        _generateVietQR(container) {
            const finalTotal = this._getFinalTotal();
            const orderRef = 'SMASH' + Math.floor(100000 + Math.random() * 900000);
            const bankId = 'MB'; // MB Bank
            const accountNo = '0914340309';
            const accountName = 'NGUYEN TIEN DAT';

            const qrUrl = `https://img.vietqr.io/image/${bankId}-${accountNo}-compact2.png?amount=${finalTotal}&addInfo=${encodeURIComponent(orderRef)}&accountName=${encodeURIComponent(accountName)}`;

            container.innerHTML = `
                <div class="p-3 my-3 rounded-4 text-center" style="background: rgba(15, 23, 42, 0.6); border: 1.5px solid #0284c7;">
                    <h6 class="fw-bold text-white mb-2"><i class="bi bi-qr-code-scan me-1 text-info"></i>Quét mã VietQR để thanh toán nhanh</h6>
                    <img src="${qrUrl}" alt="VietQR" class="img-fluid rounded-3 shadow mb-2" style="max-height: 220px;" />
                    <p class="text-muted small mb-1">Nội dung chuyển khoản: <strong class="text-warning font-mono">${orderRef}</strong></p>
                    <p class="text-success fw-bold font-mono mb-0">Số tiền: ${new Intl.NumberFormat('vi-VN').format(finalTotal)}đ</p>
                </div>
            `;
        }

        /**
         * Kiểm tra hợp lệ dữ liệu biểu mẫu thanh toán trước khi Submit (WEB1044 Bài 6)
         */
        _setupFormValidation() {
            const form = document.getElementById('checkoutForm');
            if (!form) return;

            form.addEventListener('submit', (e) => {
                const name = form.querySelector('[name="fullName"]')?.value.trim();
                const phone = form.querySelector('[name="phone"]')?.value.trim();
                const address = form.querySelector('[name="address"]')?.value.trim();

                const phoneRegex = /(84|0[3|5|7|8|9])+([0-9]{8})\b/;

                if (!name || name.length < 3) {
                    e.preventDefault();
                    if (window.BadmintonToast) window.BadmintonToast.warning('Vui lòng nhập họ và tên nhận hàng hợp lệ (từ 3 ký tự).', 'LỖI BIỂU MẪU');
                    return;
                }

                if (!phone || !phoneRegex.test(phone)) {
                    e.preventDefault();
                    if (window.BadmintonToast) window.BadmintonToast.warning('Số điện thoại không đúng định dạng (VD: 0914340309).', 'LỖI BIỂU MẪU');
                    return;
                }

                if (!address || address.length < 5) {
                    e.preventDefault();
                    if (window.BadmintonToast) window.BadmintonToast.warning('Vui lòng nhập địa chỉ giao hàng cụ thể.', 'LỖI BIỂU MẪU');
                    return;
                }
            });
        }

        _getSubtotal() {
            const subtotalEl = document.getElementById('checkoutSubtotal');
            if (subtotalEl) {
                const val = subtotalEl.textContent.replace(/[^\d]/g, '');
                return Number(val) || 0;
            }
            if (window.BadmintonCart) {
                return window.BadmintonCart.cart.getTotalAmount();
            }
            return 0;
        }

        _getFinalTotal() {
            const subtotal = this._getSubtotal();
            const total = Math.max(0, subtotal + this.shippingFee - this.discountAmount);
            return total;
        }

        _updateOrderSummary() {
            const shippingEl = document.getElementById('checkoutShippingFee');
            const discountEl = document.getElementById('checkoutDiscount');
            const totalEl = document.getElementById('checkoutFinalTotal');

            if (shippingEl) {
                shippingEl.textContent = this.shippingFee === 0 ? 'Miễn phí' : new Intl.NumberFormat('vi-VN').format(this.shippingFee) + ' đồng';
            }
            if (discountEl) {
                discountEl.textContent = '-' + new Intl.NumberFormat('vi-VN').format(this.discountAmount) + ' đồng';
            }
            if (totalEl) {
                totalEl.textContent = new Intl.NumberFormat('vi-VN').format(this._getFinalTotal()) + ' đồng';
            }
        }

        static generateVietQR(amount, ref, bankId = 'MB', accountNo = '0914340309', accountName = 'NGUYEN TIEN DAT') {
            return `https://img.vietqr.io/image/${bankId}-${accountNo}-compact2.png?amount=${amount}&addInfo=${encodeURIComponent(ref)}&accountName=${encodeURIComponent(accountName)}`;
        }
    }

    if (typeof window !== 'undefined') {
        window.CheckoutController = CheckoutController;
        window.CheckoutCalculator = CheckoutController;
        document.addEventListener('DOMContentLoaded', () => {
            window.BadmintonCheckout = new CheckoutController();
        });
    }

})(window, document);
