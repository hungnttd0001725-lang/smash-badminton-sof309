/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: PRODUCT COMPARISON
 * File: compare.js (WEB1044 - Bài 2, 4, 5, 8: Array, Object, DOM, Storage)
 * MÔ TẢ: Xử lý chức năng so sánh thông số kỹ thuật vợt cầu lông (tối đa 3 vợt),
 *        phân tích lối đánh và làm nổi bật cây vợt vượt trội.
 * ==============================================================================
 */

(function (window, document) {
    'use strict';

    class ProductCompareController {
        constructor() {
            this.storageKey = 'smash_compare_list';
            this.items = this._loadCompareList();
            this.init();
        }

        init() {
            this._setupGlobalCompareTriggers();
            this._updateCompareBadge();
            this._renderCompareTable();
        }

        _loadCompareList() {
            if (window.BadmintonStorage) {
                return window.BadmintonStorage.get(this.storageKey) || [];
            }
            return [];
        }

        _saveCompareList() {
            if (window.BadmintonStorage) {
                window.BadmintonStorage.set(this.storageKey, this.items);
            }
            this._updateCompareBadge();
        }

        addProduct(product) {
            if (this.items.some(p => String(p.id) === String(product.id))) {
                if (window.BadmintonToast) {
                    window.BadmintonToast.info(`Sản phẩm "${product.name}" đã có trong danh sách so sánh.`, 'SO SÁNH');
                }
                return;
            }

            if (this.items.length >= 3) {
                if (window.BadmintonToast) {
                    window.BadmintonToast.warning('Bạn chỉ có thể so sánh tối đa 3 cây vợt cùng lúc!', 'GIỚI HẠN SO SÁNH');
                }
                return;
            }

            this.items.push(product);
            this._saveCompareList();

            if (window.BadmintonToast) {
                window.BadmintonToast.success(`Đã thêm "${product.name}" vào bảng so sánh!`, 'SO SÁNH VỢT');
            }
        }

        removeProduct(productId) {
            this.items = this.items.filter(p => String(p.id) !== String(productId));
            this._saveCompareList();
            this._renderCompareTable();

            if (window.BadmintonToast) {
                window.BadmintonToast.info('Đã xóa sản phẩm khỏi bảng so sánh.', 'SO SÁNH');
            }
        }

        clearAll() {
            this.items = [];
            this._saveCompareList();
            this._renderCompareTable();
        }

        _setupGlobalCompareTriggers() {
            document.addEventListener('click', (e) => {
                const btn = e.target.closest('[data-action="add-to-compare"], .btn-compare-action');
                if (!btn) return;

                e.preventDefault();
                const product = {
                    id: btn.getAttribute('data-product-id') || btn.getAttribute('data-id'),
                    name: btn.getAttribute('data-name') || 'Vợt Cầu Lông',
                    price: Number(btn.getAttribute('data-price')) || 0,
                    image: btn.getAttribute('data-image') || '/assets/images/badminton-default.png',
                    brand: btn.getAttribute('data-brand') || 'YONEX',
                    weight: btn.getAttribute('data-weight') || '4U (80-84g)',
                    balance: btn.getAttribute('data-balance') || 'Cân bằng',
                    stiffness: btn.getAttribute('data-stiffness') || 'Trung bình',
                    playStyle: btn.getAttribute('data-style') || 'Công thủ toàn diện'
                };

                this.addProduct(product);
            });
        }

        _updateCompareBadge() {
            const badges = document.querySelectorAll('.compare-count-badge, #compareBadge');
            badges.forEach(b => {
                b.textContent = this.items.length;
                b.style.display = this.items.length > 0 ? 'inline-flex' : 'none';
            });
        }

        _renderCompareTable() {
            const container = document.getElementById('compareTableContainer');
            if (!container) return;

            if (this.items.length === 0) {
                container.innerHTML = `
                    <div class="text-center py-5 text-muted">
                        <i class="bi bi-arrow-left-right fs-1 opacity-25"></i>
                        <h5 class="fw-bold mt-3 text-white">Chưa có sản phẩm nào trong bảng so sánh</h5>
                        <p class="small">Hãy chọn tối đa 3 cây vợt từ trang sản phẩm để so sánh thông số chi tiết.</p>
                        <a href="/products" class="btn btn-outline-primary rounded-pill px-4 mt-2">Duyệt sản phẩm</a>
                    </div>
                `;
                return;
            }

            let html = `
                <div class="table-responsive">
                    <table class="table table-dark table-bordered align-middle text-center">
                        <thead>
                            <tr>
                                <th style="width: 20%;" class="text-start">Thông số kỹ thuật</th>
                                ${this.items.map(p => `
                                    <th style="width: ${80 / this.items.length}%;">
                                        <button class="btn btn-sm btn-outline-danger float-end p-1 px-2 mb-2" onclick="window.BadmintonCompare.removeProduct('${p.id}')" title="Xóa">&times;</button>
                                        <img src="${p.image}" alt="${p.name}" class="img-fluid rounded mb-2" style="max-height: 120px;" />
                                        <div class="fw-bold text-white">${p.name}</div>
                                        <div class="text-success font-mono">${new Intl.NumberFormat('vi-VN').format(p.price)}đ</div>
                                    </th>
                                `).join('')}
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="text-start fw-bold text-info">Thương hiệu</td>
                                ${this.items.map(p => `<td><span class="badge bg-primary">${p.brand}</span></td>`).join('')}
                            </tr>
                            <tr>
                                <td class="text-start fw-bold text-info">Trọng lượng</td>
                                ${this.items.map(p => `<td>${p.weight}</td>`).join('')}
                            </tr>
                            <tr>
                                <td class="text-start fw-bold text-info">Điểm cân bằng</td>
                                ${this.items.map(p => `<td>${p.balance}</td>`).join('')}
                            </tr>
                            <tr>
                                <td class="text-start fw-bold text-info">Độ dẻo đũa vợt</td>
                                ${this.items.map(p => `<td>${p.stiffness}</td>`).join('')}
                            </tr>
                            <tr>
                                <td class="text-start fw-bold text-info">Lối đánh tối ưu</td>
                                ${this.items.map(p => `<td><span class="badge bg-warning text-dark">${p.playStyle}</span></td>`).join('')}
                            </tr>
                        </tbody>
                    </table>
                </div>
            `;
            container.innerHTML = html;
        }
    }

    if (typeof window !== 'undefined') {
        window.ProductCompareController = ProductCompareController;
        document.addEventListener('DOMContentLoaded', () => {
            window.BadmintonCompare = new ProductCompareController();
        });
    }

})(window, document);
