/**
 * ==============================================================================
 * BADMINTON CYBER ENGINE 2026 - MODULAR JAVASCRIPT SYSTEM
 * FILE: main.js
 * MÔ TẢ: Khởi tạo toàn bộ ứng dụng, điều phối sự kiện liên module,
 *        nút chuyển đổi Mặt trời (V1) / Mặt trăng (V2) có thông báo JS,
 *        và hệ thống AI Chat Copilot kết nối API thời gian thực.
 * ==============================================================================
 */

(function (window, document) {
    'use strict';

    class BadmintonApp {
        constructor() {
            this.currentVersion = this._detectVersion();
            this.aiChatOpen = false;
        }

        init() {
            console.log(`[Badminton 2026] Initializing Modern JavaScript Engine on ${this.currentVersion}...`);
            this._setupThemeSwitcher();
            this._setupGlobalAddToCart();
            this._setupAIChatWidget();
            this._initSubModules();
            this._syncCartCounter();
            this._bindKeyboardShortcuts();
        }

        _detectVersion() {
            // Kiểm tra theo URL hoặc class trên thẻ body / html
            const path = window.location.pathname.toLowerCase();
            if (document.body.classList.contains('cyber-v2-theme') || 
                document.body.classList.contains('version-v2') ||
                path.includes('_v2') || 
                path.includes('/v2')) {
                return 'v2';
            }
            return 'v1';
        }

        /**
         * Xử lý nút bấm Mặt trời (☀️) / Mặt trăng (🌙) chuyển đổi V1 <-> V2
         */
        _setupThemeSwitcher() {
            const switchBtns = document.querySelectorAll('.theme-version-toggle-btn, [data-action="toggle-theme-version"]');
            
            switchBtns.forEach(btn => {
                btn.addEventListener('click', (e) => {
                    e.preventDefault();
                    this.toggleVersion();
                });
            });

            // Lắng nghe sự kiện qua EventBus nếu có
            if (window.BadmintonEventBus && window.BadmintonEvents) {
                window.BadmintonEventBus.subscribe(window.BadmintonEvents.THEME_CHANGED, (targetVersion) => {
                    this._applyVersionChange(targetVersion);
                });
            }
        }

        toggleVersion() {
            const isV2 = (this.currentVersion === 'v2');
            const targetVersion = isV2 ? 'v1' : 'v2';

            if (window.BadmintonSound) {
                window.BadmintonSound.playThemeToggle(!isV2);
            }

            if (targetVersion === 'v1') {
                if (window.BadmintonToast) {
                    window.BadmintonToast.day(
                        '🌅 Chuyển sang Phiên bản V1: Giao diện ban ngày thanh lịch, nền sáng thuần khiết!',
                        'CHẾ ĐỘ BAN NGÀY'
                    );
                }
            } else {
                if (window.BadmintonToast) {
                    window.BadmintonToast.night(
                        '🌙 Chuyển sang Phiên bản V2: Giao diện ban đêm Cyber đỉnh cao, hiệu ứng dạ quang 2026!',
                        'CHẾ ĐỘ BAN ĐÊM'
                    );
                }
            }

            // Lưu trạng thái vào storage
            if (window.BadmintonStorage) {
                window.BadmintonStorage.setVersionPreference(targetVersion);
            }

            // Chuyển hướng tới Servlet chuyển phiên bản sau khi người dùng thấy thông báo
            setTimeout(() => {
                const currentPath = window.location.pathname;
                const search = window.location.search;
                const returnUrl = encodeURIComponent(currentPath + search);
                const contextPath = window.location.pathname.startsWith('/badmintonshop.vn') ? '/badmintonshop.vn' : '';
                window.location.href = `${contextPath}/switch-version?v=${targetVersion}&returnUrl=${returnUrl}`;
            }, 650);
        }

        _applyVersionChange(targetVersion) {
            console.log(`[VersionSwitch] Switching to: ${targetVersion}`);
        }

        /**
         * Global Add-To-Cart listener cho tất cả nút mua hàng trên website
         */
        _setupGlobalAddToCart() {
            document.addEventListener('click', (e) => {
                const addBtn = e.target.closest('[data-action="add-to-cart"], .btn-add-cart-ajax, .btn-quick-buy');
                if (!addBtn) return;

                e.preventDefault();
                const productId = addBtn.getAttribute('data-product-id') || addBtn.getAttribute('data-id');
                const name = addBtn.getAttribute('data-product-name') || addBtn.getAttribute('data-name') || 'Sản phẩm Cầu Lông';
                const price = parseFloat(addBtn.getAttribute('data-product-price') || addBtn.getAttribute('data-price') || '0');
                const image = addBtn.getAttribute('data-product-image') || addBtn.getAttribute('data-image') || '/assets/images/badminton-default.png';

                if (productId && window.BadmintonCart) {
                    window.BadmintonCart.addItem({
                        id: productId,
                        name: name,
                        price: price,
                        image: image,
                        quantity: 1
                    });
                }
            });
        }

        /**
         * Nâng cấp AI Chat Copilot kết nối API toàn bộ website
         * Đồng bộ theo chuẩn Smash AI Copilot (ai_copilot_v1.jsp / ai_copilot_v2.jsp)
         * Loại bỏ hoàn toàn việc inject DOM thừa dưới footer gây khoảng hở trắng
         */
        _setupAIChatWidget() {
            // Loại bỏ hoàn toàn widget AI Copilot inject thừa ở đáy trang (nếu có)
            const strayWidget = document.getElementById('aiChatWidgetContainer');
            if (strayWidget && strayWidget.parentNode) {
                strayWidget.parentNode.removeChild(strayWidget);
            }

            // Giao diện đã có Smash AI Copilot chính thức (ai_copilot_v1.jsp / ai_copilot_v2.jsp)
            const officialWidget = document.getElementById('aiCopilotWidget');
            if (officialWidget) {
                return;
            }

            const chatTrigger = document.getElementById('aiChatTriggerBtn') || document.querySelector('.ai-floating-trigger');
            const chatContainer = document.getElementById('aiChatWidgetContainer');
            if (chatTrigger && chatContainer) {
                this._bindAIChatEvents(chatTrigger, chatContainer);
            }
        }

        _injectAIChatDOM() {
            // Đã loại bỏ hoàn toàn việc tự động inject widget dưới đáy footer
            // để bảo đảm footer nằm sát đáy 100% khi cuộn hết trang.
        }

        _bindAIChatEvents(triggerBtn, chatWindow) {
            const closeBtn = document.getElementById('aiChatCloseBtn');
            const form = document.getElementById('aiChatForm');
            const input = document.getElementById('aiChatQueryInput');
            const chips = document.querySelectorAll('.ai-chip-btn');

            triggerBtn.addEventListener('click', () => {
                this.aiChatOpen = !this.aiChatOpen;
                chatWindow.style.display = this.aiChatOpen ? 'flex' : 'none';
                if (this.aiChatOpen) {
                    if (input) input.focus();
                    if (window.BadmintonSound) window.BadmintonSound.playClick();
                }
            });

            if (closeBtn) {
                closeBtn.addEventListener('click', () => {
                    this.aiChatOpen = false;
                    chatWindow.style.display = 'none';
                });
            }

            chips.forEach(chip => {
                chip.addEventListener('click', (e) => {
                    const query = e.target.getAttribute('data-query');
                    if (query && input) {
                        input.value = query;
                        this._sendAIChatMessage(query);
                    }
                });
            });

            if (form) {
                form.addEventListener('submit', (e) => {
                    e.preventDefault();
                    const text = input.value.trim();
                    if (!text) return;
                    this._sendAIChatMessage(text);
                });
            }
        }

        async _sendAIChatMessage(messageText) {
            const stream = document.getElementById('aiChatMessageStream');
            const input = document.getElementById('aiChatQueryInput');
            if (input) input.value = '';

            this._appendChatMessage('user', messageText);

            const typingIndicatorId = 'aiTyping_' + Date.now();
            this._appendTypingIndicator(typingIndicatorId);

            const cartInstance = window.BadmintonCart || window.SmashCart;
            const liveCartCount = cartInstance?.cart?.getTotalCount 
                ? cartInstance.cart.getTotalCount() 
                : (typeof cartInstance?.getTotalQuantity === 'function' ? cartInstance.getTotalQuantity() : 0);

            const pageContext = {
                url: window.location.href,
                pathname: window.location.pathname,
                title: document.title,
                version: this.currentVersion,
                cartCount: liveCartCount
            };

            try {
                const contextPath = window.location.pathname.startsWith('/badmintonshop.vn') ? '/badmintonshop.vn' : '';
                // Gọi API backend
                let replyData = null;
                if (window.BadmintonApi) {
                    replyData = await window.BadmintonApi.askAICopilot(messageText, pageContext);
                } else {
                    // Fetch trực tiếp với contextPath chính xác
                    const res = await fetch(`${contextPath}/api/ai-copilot`, {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                        body: new URLSearchParams({
                            query: messageText,
                            pageTitle: pageContext.title,
                            currentPage: pageContext.pathname,
                            appVersion: pageContext.version
                        })
                    });
                    if (res.ok) {
                        replyData = await res.json();
                    }
                }

                // Xóa typing indicator
                const typingEl = document.getElementById(typingIndicatorId);
                if (typingEl) typingEl.remove();

                const answer = replyData && replyData.reply 
                    ? replyData.reply 
                    : '🏸 Hệ thống gợi ý: Bạn có thể tham khảo dòng vợt Apacs, Yonex hoặc Victor trong danh mục sản phẩm của shop!';

                this._appendChatMessage('bot', answer);

                if (window.BadmintonSound) {
                    window.BadmintonSound.playSuccess();
                }

            } catch (err) {
                console.error('[AIChat] Error calling API:', err);
                const typingEl = document.getElementById(typingIndicatorId);
                if (typingEl) typingEl.remove();

                this._appendChatMessage('bot', '⚠️ Hiện tại đang cập nhật dữ liệu AI trực tuyến. Bạn có thể duyệt tìm nhanh vợt bằng bộ lọc giá thanh kéo ở bên trái nhé!');
            }
        }

        _appendChatMessage(sender, content) {
            const stream = document.getElementById('aiChatMessageStream');
            if (!stream) return;

            const formatted = sender === 'bot' ? this._formatMarkdown(content) : this._escapeHtml(content);
            const msgEl = document.createElement('div');
            msgEl.className = `ai-msg ai-msg-${sender}`;
            msgEl.innerHTML = `<div class="ai-msg-bubble">${formatted}</div>`;
            stream.appendChild(msgEl);
            stream.scrollTop = stream.scrollHeight;
        }

        _formatMarkdown(text) {
            if (!text) return '';
            let html = text
                .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
                .replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
                .replace(/\*(.*?)\*/g, '<em>$1</em>')
                .replace(/^• (.*?)$/gm, '<div class="ai-list-bullet">🏸 $1</div>')
                .replace(/\n\n/g, '<br><br>')
                .replace(/\n/g, '<br>');
            return html;
        }

        _escapeHtml(text) {
            if (!text) return '';
            return text.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
        }

        _appendTypingIndicator(id) {
            const stream = document.getElementById('aiChatMessageStream');
            if (!stream) return;

            const typingEl = document.createElement('div');
            typingEl.id = id;
            typingEl.className = 'ai-msg ai-msg-bot ai-typing-wrapper';
            typingEl.innerHTML = `
                <div class="ai-msg-bubble ai-typing-dots">
                    <span></span><span></span><span></span>
                </div>
            `;
            stream.appendChild(typingEl);
            stream.scrollTop = stream.scrollHeight;
        }

        _initSubModules() {
            // Khởi tạo slider nếu tìm thấy container
            if (window.BadmintonPriceSlider) {
                const sliderContainers = document.querySelectorAll('#priceSliderContainer, .js-price-slider-box');
                sliderContainers.forEach(box => {
                    new window.BadmintonPriceSlider({
                        containerId: box.id,
                        initialMin: 200000,
                        initialMax: 6000000,
                        step: 200000,
                        onFilterApply: (criteria) => {
                            if (window.BadmintonToast) {
                                window.BadmintonToast.info(
                                    `Đang lọc vợt từ ${new Intl.NumberFormat('vi-VN').format(criteria.minPrice)} đồng đến ${new Intl.NumberFormat('vi-VN').format(criteria.maxPrice)} đồng`,
                                    'BỘ LỌC GIÁ'
                                );
                            }
                        }
                    });
                });
            }

            // Khởi tạo đếm ngược flash sale nếu có
            if (window.BadmintonCountdown) {
                if (typeof window.BadmintonCountdown.init === 'function') {
                    window.BadmintonCountdown.init();
                } else if (typeof window.BadmintonCountdown === 'function') {
                    if (!window.flashSaleTimer) {
                        window.flashSaleTimer = new window.BadmintonCountdown(".countdown-box");
                    } else if (typeof window.flashSaleTimer.init === 'function') {
                        window.flashSaleTimer.init();
                    }
                }
            }
        }

        _syncCartCounter() {
            const cartInstance = window.BadmintonCart || window.SmashCart;
            if (!cartInstance) return;
            const count = cartInstance.cart?.getTotalCount 
                ? cartInstance.cart.getTotalCount() 
                : (typeof cartInstance.getTotalQuantity === 'function' ? cartInstance.getTotalQuantity() : 0);
            const badges = document.querySelectorAll('.cart-badge, .header-cart-badge, #cartCountBadge, .cart-count');
            badges.forEach(badgeNode => {
                badgeNode.textContent = count;
                badgeNode.style.display = count > 0 ? 'inline-flex' : 'none';
            });
        }

        _bindKeyboardShortcuts() {
            document.addEventListener('keydown', (e) => {
                // Nhấn phím Alt + T để toggle theme nhanh
                if (e.altKey && (e.key === 't' || e.key === 'T')) {
                    e.preventDefault();
                    this.toggleVersion();
                }
            });
        }
    }

    // Auto-bootstrap khi DOM sẵn sàng
    document.addEventListener('DOMContentLoaded', () => {
        window.BadmintonApplication = new BadmintonApp();
        window.BadmintonApplication.init();
    });

})(window, document);
