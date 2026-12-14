/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: SMART SEARCH
 * File: smart-search.js
 * Tìm kiếm thông minh có đệm Debounce, lưu lịch sử tìm kiếm, gợi ý tự động
 * và tô sáng từ khóa khớp (WEB1044 Bài 2, 5, 6, 7, 8).
 * ==============================================================================
 */

class SmartSearchController {
    constructor(options = {}) {
        this.inputSelector = options.inputSelector || '#searchQuery, #headerSearchInput, [name="q"]';
        this.resultsContainerId = options.resultsContainerId || 'liveSearchResultsBox';
        this.storageKey = 'smash_recent_search_queries';
        this.maxRecent = 6;
        this.debounceTime = options.debounceTime || 250;
        this.recentSearches = this.loadRecentSearches();
        this.timer = null;

        this.init();
    }

    init() {
        if (typeof document === 'undefined') return;
        this.bindEvents();
    }

    loadRecentSearches() {
        try {
            if (typeof localStorage !== 'undefined') {
                const raw = localStorage.getItem(this.storageKey);
                if (raw) {
                    const parsed = JSON.parse(raw);
                    if (Array.isArray(parsed)) return parsed;
                }
            }
        } catch (e) {
            console.warn('[SmartSearch] Lỗi truy xuất lịch sử tìm kiếm từ localStorage:', e.message);
        }
        return ['Yonex Astrox 100ZZ', 'Li-Ning Aeronaut 9000C', 'Victor Thruster Ryuga', 'Vợt Cầu Lông Dưới 2 Triệu'];
    }

    saveRecentSearches() {
        try {
            if (typeof localStorage !== 'undefined') {
                localStorage.setItem(this.storageKey, JSON.stringify(this.recentSearches));
            }
        } catch (e) {
            console.warn('[SmartSearch] Lỗi lưu lịch sử tìm kiếm vào localStorage:', e.message);
        }
    }

    addRecentQuery(query) {
        const clean = String(query || '').trim();
        if (!clean) return;

        // Lọc bỏ từ trùng bằng filter() và thêm lên đầu bằng unshift() (Web1044 Bài 2)
        this.recentSearches = this.recentSearches.filter(q => q.toLowerCase() !== clean.toLowerCase());
        this.recentSearches.unshift(clean);

        if (this.recentSearches.length > this.maxRecent) {
            this.recentSearches = this.recentSearches.slice(0, this.maxRecent);
        }
        this.saveRecentSearches();
    }

    bindEvents() {
        const inputs = document.querySelectorAll(this.inputSelector);
        inputs.forEach(input => {
            input.addEventListener('input', (e) => {
                clearTimeout(this.timer);
                const keyword = e.target.value.trim();

                this.timer = setTimeout(() => {
                    this.executeSearch(keyword, input);
                }, this.debounceTime);
            });

            input.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    this.addRecentQuery(input.value);
                }
            });
        });
    }

    executeSearch(keyword, inputElement) {
        if (!keyword) {
            this.hideDropdown();
            return;
        }

        const productCards = document.querySelectorAll('.product-item-col, .col-sm-6.col-md-4, .product-card-wrap');
        const matches = [];

        productCards.forEach(col => {
            const nameEl = col.querySelector('h6, .product-title, .fw-bold');
            const name = nameEl ? nameEl.innerText : '';
            if (name.toLowerCase().includes(keyword.toLowerCase())) {
                matches.push({
                    name,
                    element: col
                });
            }
        });

        this.renderDropdown(matches, keyword, inputElement);
    }

    highlightKeyword(text, keyword) {
        if (!keyword) return text;
        const regex = new RegExp(`(${keyword.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')})`, 'gi');
        return text.replace(regex, '<span class="text-warning fw-bold bg-warning-subtle px-1 rounded">$1</span>');
    }

    renderDropdown(matches, keyword, inputElement) {
        let box = document.getElementById(this.resultsContainerId);
        if (!box) {
            box = document.createElement('div');
            box.id = this.resultsContainerId;
            box.className = 'live-search-dropdown shadow-lg rounded-4 p-3 border';
            box.style.cssText = `
                position: absolute;
                top: 100%;
                left: 0;
                right: 0;
                z-index: 9999;
                background: #0f172a;
                color: #ffffff;
                border-color: rgba(255, 255, 255, 0.15);
                max-height: 380px;
                overflow-y: auto;
            `;
            const parent = inputElement.parentElement;
            if (parent) {
                parent.style.position = 'relative';
                parent.appendChild(box);
            }
        }

        if (matches.length === 0) {
            box.innerHTML = `
                <div class="text-center py-3 text-muted small">
                    <i class="bi bi-search me-1"></i> Không tìm thấy vợt phù hợp với "<strong>${keyword}</strong>"
                </div>
            `;
            box.style.display = 'block';
            return;
        }

        const itemsHtml = matches.slice(0, 5).map(m => `
            <div class="d-flex align-items-center justify-content-between p-2 rounded-3 hover-bg-dark border-bottom border-secondary border-opacity-25" style="cursor: pointer;">
                <div>
                    <div class="fw-bold text-white small">${this.highlightKeyword(m.name, keyword)}</div>
                </div>
                <i class="bi bi-arrow-right text-info"></i>
            </div>
        `).join('');

        box.innerHTML = itemsHtml;
        box.style.display = 'block';
    }

    hideDropdown() {
        const box = document.getElementById(this.resultsContainerId);
        if (box) box.style.display = 'none';
    }
}

if (typeof window !== 'undefined') {
    window.SmartSearchController = SmartSearchController;
    document.addEventListener('DOMContentLoaded', () => {
        window.SmashSmartSearch = new SmartSearchController();
    });
}

if (typeof module !== 'undefined' && module.exports) {
    SmartSearchController.SmartSearchController = SmartSearchController;
    SmartSearchController.default = SmartSearchController;
    module.exports = SmartSearchController;
}
