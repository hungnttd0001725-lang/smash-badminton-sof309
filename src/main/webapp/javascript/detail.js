/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: PRODUCT DETAIL
 * File: detail.js (WEB1044 - Bài 5, 6, 7: DOM Gallery, Căng cước, Tính giá)
 * MÔ TẢ: Xử lý tương tác trang chi tiết vợt cầu lông: chọn số kg căng cước,
 *        chọn loại cước, chuyển ảnh thư viện và tính giá tức thì.
 * ==============================================================================
 */

(function (window, document) {
    'use strict';

    class ProductDetailManager {
        constructor() {
            this.basePrice = 0;
            this.stringPrice = 0;
            this.quantity = 1;
            this.maxStock = 99;
            this.init();
        }

        init() {
            this._parseInitialData();
            this._setupImageGallery();
            this._setupStringingSelector();
            this._setupQuantityControls();
            this._setupQuickBuy();
        }

        _parseInitialData() {
            const priceEl = document.getElementById('detailProductPrice') || document.querySelector('.product-detail-price');
            if (priceEl) {
                const raw = priceEl.getAttribute('data-base-price') || priceEl.textContent.replace(/[^\d]/g, '');
                this.basePrice = Number(raw) || 0;
            }

            const stockEl = document.getElementById('detailProductStock');
            if (stockEl) {
                this.maxStock = Number(stockEl.getAttribute('data-stock')) || 99;
            }
        }

        /**
         * Chuyển đổi ảnh thư viện sản phẩm khi click vào thumbnail (WEB1044 Bài 5 & 7)
         */
        _setupImageGallery() {
            const mainImg = document.getElementById('detailMainImage');
            const thumbnails = document.querySelectorAll('.gallery-thumb-item, [data-gallery-src]');

            thumbnails.forEach(thumb => {
                thumb.addEventListener('click', (e) => {
                    e.preventDefault();
                    const newSrc = thumb.getAttribute('data-gallery-src') || thumb.getAttribute('src');
                    if (mainImg && newSrc) {
                        mainImg.style.opacity = '0';
                        setTimeout(() => {
                            mainImg.src = newSrc;
                            mainImg.style.opacity = '1';
                        }, 150);
                    }

                    thumbnails.forEach(t => t.classList.remove('active', 'border-primary'));
                    thumb.classList.add('active', 'border-primary');
                });
            });

            // Click vào ảnh chính để mở Lightbox phóng to
            if (mainImg) {
                mainImg.addEventListener('click', () => {
                    if (window.BadmintonLightbox) {
                        window.BadmintonLightbox.openImage(mainImg.src, document.title);
                    }
                });
            }
        }

        /**
         * Bộ chọn mức căng cước (Tension) & Loại cước cầu lông (WEB1044 Bài 3 & 6)
         */
        _setupStringingSelector() {
            const stringTypeRadios = document.querySelectorAll('input[name="stringType"]');
            const tensionSelect = document.getElementById('stringTensionSelect');

            const updatePrice = () => {
                let extra = 0;
                const checkedString = document.querySelector('input[name="stringType"]:checked');
                if (checkedString) {
                    extra = Number(checkedString.getAttribute('data-fee')) || 0;
                }
                this.stringPrice = extra;
                this._renderCurrentPrice();
            };

            stringTypeRadios.forEach(r => r.addEventListener('change', updatePrice));
            if (tensionSelect) tensionSelect.addEventListener('change', updatePrice);
        }

        /**
         * Điều khiển tăng giảm số lượng mua hàng (Validation min 1 - max stock)
         */
        _setupQuantityControls() {
            const qtyInput = document.getElementById('detailQuantityInput');
            const btnMinus = document.getElementById('btnQtyMinus');
            const btnPlus = document.getElementById('btnQtyPlus');

            if (!qtyInput) return;

            if (btnMinus) {
                btnMinus.addEventListener('click', () => {
                    let val = Number(qtyInput.value) || 1;
                    if (val > 1) {
                        val--;
                        qtyInput.value = val;
                        this.quantity = val;
                        this._renderCurrentPrice();
                    }
                });
            }

            if (btnPlus) {
                btnPlus.addEventListener('click', () => {
                    let val = Number(qtyInput.value) || 1;
                    if (val < this.maxStock) {
                        val++;
                        qtyInput.value = val;
                        this.quantity = val;
                        this._renderCurrentPrice();
                    } else {
                        if (window.BadmintonToast) {
                            window.BadmintonToast.warning(`Chỉ còn ${this.maxStock} sản phẩm trong kho!`, 'TỒN KHO');
                        }
                    }
                });
            }

            qtyInput.addEventListener('change', () => {
                let val = Number(qtyInput.value);
                if (isNaN(val) || val < 1) val = 1;
                if (val > this.maxStock) val = this.maxStock;
                qtyInput.value = val;
                this.quantity = val;
                this._renderCurrentPrice();
            });
        }

        _renderCurrentPrice() {
            const totalUnitPrice = this.basePrice + this.stringPrice;
            const totalPrice = totalUnitPrice * this.quantity;

            const displayEl = document.getElementById('detailProductPrice');
            if (displayEl) {
                displayEl.textContent = new Intl.NumberFormat('vi-VN').format(totalPrice) + ' đồng';
            }
        }

        _setupQuickBuy() {
            const btnBuyNow = document.getElementById('btnBuyNow');
            if (!btnBuyNow) return;

            btnBuyNow.addEventListener('click', (e) => {
                e.preventDefault();
                const productId = btnBuyNow.getAttribute('data-product-id');
                const name = document.querySelector('.product-detail-title')?.textContent || 'Vợt Cầu Lông';
                const img = document.getElementById('detailMainImage')?.src || '';

                if (window.BadmintonCart) {
                    window.BadmintonCart.addItem({
                        id: productId,
                        name: name,
                        price: this.basePrice + this.stringPrice,
                        image: img,
                        quantity: this.quantity
                    });
                    setTimeout(() => {
                        window.location.href = '/checkout';
                    }, 400);
                }
            });
        }
    }

    if (typeof window !== 'undefined') {
        window.ProductDetailManager = ProductDetailManager;
        document.addEventListener('DOMContentLoaded', () => {
            window.BadmintonDetail = new ProductDetailManager();
        });
    }

})(window, document);
