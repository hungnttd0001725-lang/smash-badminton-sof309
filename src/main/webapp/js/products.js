/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: PRODUCTS
 * File: products.js
 * Quản lý logic lọc sản phẩm thời gian thực, đồng bộ giao diện V1 và V2.
 * ==============================================================================
 */

class ProductFilterController {
    constructor() {
        const CriteriaClass = window.SmashModels?.FilterCriteria || Object;
        this.criteria = new CriteriaClass();
        this.priceSlider = null;
        this.init();
    }

    init() {
        this.initPriceSlider();
        this.bindFilterForm();
        this.bindQuickSearch();
        this.bindSortControls();
    }

    bindSortControls() {
        const sortSelect = document.getElementById('productSortSelect') || document.querySelector('select[name="sort"]');
        if (!sortSelect) return;

        sortSelect.addEventListener('change', (e) => {
            const mode = e.target.value;
            this.sortDOMProducts(mode);
        });
    }

    /**
     * Sắp xếp danh sách sản phẩm trên DOM sử dụng Array.prototype.sort() (WEB1044 Bài 2)
     */
    sortDOMProducts(mode = 'price-asc') {
        const container = document.querySelector('.product-grid-container, #productListContainer, .row.g-4');
        if (!container) return;

        const cols = Array.from(container.querySelectorAll('.product-item-col, .col-sm-6.col-md-4'));
        if (cols.length === 0) return;

        cols.sort((a, b) => {
            const priceA = Number(a.getAttribute('data-price')) || 0;
            const priceB = Number(b.getAttribute('data-price')) || 0;
            const nameA = (a.querySelector('h6, .product-title')?.innerText || '').toLowerCase();
            const nameB = (b.querySelector('h6, .product-title')?.innerText || '').toLowerCase();

            switch (mode) {
                case 'price-asc':
                case 'price_low_high':
                    return priceA - priceB;
                case 'price-desc':
                case 'price_high_low':
                    return priceB - priceA;
                case 'name-asc':
                    return nameA.localeCompare(nameB);
                case 'name-desc':
                    return nameB.localeCompare(nameA);
                default:
                    return 0;
            }
        });

        cols.forEach(col => container.appendChild(col));
    }

    initPriceSlider() {
        const sliderContainer = document.getElementById('priceSliderContainer');
        if (!sliderContainer) return;

        const sliderEl = document.getElementById('cyberPriceRangeSlider');
        const dynamicMin = sliderEl ? (Number(sliderEl.min) || 200000) : 200000;
        const dynamicMax = sliderEl ? (Number(sliderEl.max) || 6000000) : 6000000;

        // Khởi tạo thanh trượt theo giá trị thực tế Min - Max từ CSDL
        this.priceSlider = new window.PriceRangeSlider({
            containerId: 'priceSliderContainer',
            minPrice: dynamicMin,
            maxPrice: dynamicMax,
            step: 50000,
            onChange: (min, max) => {
                this.criteria.minPrice = min;
                this.criteria.maxPrice = max;
                this.filterDOMProducts();
            },
            onReset: () => {
                this.resetAllFilters();
            }
        });
    }

    bindFilterForm() {
        const filterForm = document.getElementById('productFilterForm') || document.querySelector('form[action*="products"]');
        if (!filterForm) return;

        // Bắt sự kiện chọn Thương hiệu & Loại vợt
        filterForm.querySelectorAll('input[name="brand"]').forEach(radio => {
            radio.addEventListener('change', (e) => {
                this.criteria.brand = e.target.value;
                this.filterDOMProducts();
            });
        });

        filterForm.querySelectorAll('input[name="loaiVot"]').forEach(radio => {
            radio.addEventListener('change', (e) => {
                this.criteria.racketType = e.target.value;
                this.filterDOMProducts();
            });
        });

        // Bắt sự kiện radio giá (nếu có)
        filterForm.querySelectorAll('input[name="price"]').forEach(radio => {
            radio.addEventListener('change', (e) => {
                const val = e.target.value;
                if (val.includes('-')) {
                    const parts = val.split('-');
                    this.criteria.minPrice = Number(parts[0]);
                    this.criteria.maxPrice = Number(parts[1]);
                } else if (val.endsWith('+')) {
                    this.criteria.minPrice = Number(val.replace('+', ''));
                    this.criteria.maxPrice = 10000000;
                }
                this.filterDOMProducts();
            });
        });
    }

    bindQuickSearch() {
        const searchInput = document.getElementById('searchQuery') 
                         || document.getElementById('productSearchInput')
                         || document.querySelector('input[name="q"]');
        if (!searchInput) return;

        let debounceTimer;
        searchInput.addEventListener('input', (e) => {
            clearTimeout(debounceTimer);
            debounceTimer = setTimeout(() => {
                this.criteria.keyword = e.target.value.trim().toLowerCase();
                this.filterDOMProducts();
            }, 250);
        });
    }

    /**
     * Lọc nhanh các thẻ sản phẩm hiện diện trên DOM mà không cần reload trang
     */
    filterDOMProducts() {
        const productItems = document.querySelectorAll('.product-item-col, .col-sm-6.col-md-4, .product-card-wrap');
        let visibleCount = 0;

        productItems.forEach(col => {
            const card = col.querySelector('.product-card-custom') || col;
            const nameEl = col.querySelector('h6, .product-title, .fw-bold');
            const priceEl = col.querySelector('.text-success, .text-danger, .product-price');
            const brandEl = col.querySelector('.badge');

            const name = nameEl ? nameEl.innerText.toLowerCase() : '';
            const brand = (col.getAttribute('data-brand') || (brandEl ? brandEl.innerText : '')).toLowerCase();
            
            // Trích xuất giá số
            let price = Number(col.getAttribute('data-price')) || 0;
            if (!price && priceEl) {
                const numStr = priceEl.innerText.replace(/[^\d]/g, '');
                price = Number(numStr) || 0;
            }

            let matches = true;

            // Kiểm tra theo khoảng giá thanh trượt
            if (price > 0) {
                if (price < this.criteria.minPrice || price > this.criteria.maxPrice) {
                    matches = false;
                }
            }

            // Kiểm tra thương hiệu
            if (this.criteria.brand && this.criteria.brand !== '') {
                if (!brand.includes(this.criteria.brand.toLowerCase())) {
                    matches = false;
                }
            }

            // Kiểm tra từ khóa
            if (this.criteria.keyword && this.criteria.keyword !== '') {
                if (!name.includes(this.criteria.keyword)) {
                    matches = false;
                }
            }

            if (matches) {
                col.style.display = '';
                visibleCount++;
            } else {
                col.style.display = 'none';
            }
        });

        // Cập nhật text số lượng sản phẩm hiển thị
        const counterEl = document.querySelector('.total-product-count, #filterResultCount');
        if (counterEl) {
            counterEl.innerText = `${visibleCount} sản phẩm`;
        }

        if (window.SmashEvents) {
            window.SmashEvents.emit(window.SYSTEM_EVENTS.FILTER_APPLIED, {
                visibleCount,
                criteria: this.criteria
            });
        }
    }

    resetAllFilters() {
        const CriteriaClass = window.SmashModels?.FilterCriteria || Object;
        this.criteria = new CriteriaClass();

        document.querySelectorAll('input[type="radio"]:checked').forEach(radio => radio.checked = false);

        document.querySelectorAll('.product-item-col, .col-sm-6.col-md-4').forEach(col => {
            col.style.display = '';
        });

        if (window.SmashRenderer) {
            window.SmashRenderer.showToast({
                title: 'Đặt lại bộ lọc',
                message: 'Đã hiển thị lại toàn bộ sản phẩm trong hệ thống!',
                type: 'info'
            });
        }
    }
}

if (typeof window !== 'undefined') {
    document.addEventListener('DOMContentLoaded', () => {
        const filterCtrl = new ProductFilterController();
        window.SmashProductFilter = filterCtrl;
        window.BadmintonProductFilter = filterCtrl;
    });
}
