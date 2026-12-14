<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!-- SMASH AI COPILOT COMPONENT (LUXURY ATHLETIC TECH 2026) -->
        <div id="aiCopilotWidget" class="no-print">
            <!-- Floating Trigger Button -->
            <button id="aiCopilotTrigger" type="button" class="ai-copilot-btn shadow-lg"
                onclick="toggleSmashAICopilot(event)" aria-label="Mở Trợ lý AI Cầu Lông">
                <span class="ai-pulse-ring"></span>
                <div class="ai-btn-inner">
                    <i class="bi bi-robot fs-4"></i>
                </div>
                <span class="ai-trigger-label d-none d-md-inline-block">Hỏi AI Copilot</span>
                <span class="online-indicator-dot"></span>
            </button>

            <!-- Chat Window Container -->
            <div id="aiCopilotDrawer" class="ai-copilot-window shadow-2xl">
                <!-- Header -->
                <div class="ai-window-header d-flex align-items-center justify-content-between p-3 border-bottom">
                    <div class="d-flex align-items-center gap-2.5">
                        <div class="ai-avatar-box">
                            <i class="bi bi-lightning-charge-fill text-warning"></i>
                        </div>
                        <div>
                            <h6 class="mb-0 fw-bold text-white d-flex align-items-center gap-1.5"
                                style="font-size: 0.95rem;">
                                Smash AI Copilot 2026
                                <span
                                    class="badge bg-emerald-500 bg-opacity-25 text-emerald-300 border border-emerald-400 border-opacity-50 py-0.5 px-2 rounded-pill small"
                                    style="font-size: 0.68rem;">Trực tuyến</span>
                            </h6>
                            <small class="text-white-50" style="font-size: 0.72rem;">Chuyên gia tư vấn vợt &amp; Hướng
                                dẫn quy trình</small>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-1">
                        <button type="button" class="btn btn-sm text-white-50 btn-icon-round" id="aiCopilotClear"
                            title="Xóa lịch sử hội thoại">
                            <i class="bi bi-arrow-counterclockwise"></i>
                        </button>
                        <button type="button" class="btn btn-sm text-white btn-icon-round" id="aiCopilotClose"
                            onclick="closeSmashAICopilot(event)" title="Đóng">
                            <i class="bi bi-x-lg"></i>
                        </button>
                    </div>
                </div>

                <!-- Messages Body -->
                <div id="aiCopilotMessages" class="ai-messages-body p-3">
                    <div class="ai-message-row bot-row">
                        <div class="ai-msg-avatar">
                            <i class="bi bi-robot"></i>
                        </div>
                        <div class="ai-msg-bubble">
                            <p class="mb-1">Xin chào <strong>${not empty sessionScope.user.hoTen ?
                                    sessionScope.user.hoTen : 'bạn'}</strong>! 👋</p>
                            <p class="mb-0">Tôi là <strong>Smash AI Copilot</strong>. Tôi có thể tư vấn dòng vợt hợp
                                tay, hướng dẫn mức căng cước BWF, tra cứu bảo hành Laser FRS hoặc đối soát hóa đơn VAT.
                                Bạn cần hỗ trợ gì hôm nay?</p>
                        </div>
                    </div>
                </div>

                <!-- Quick Suggestions Chips (Bộ Gợi Ý Chạm 1-Chạm) -->
                <div id="aiCopilotSuggestions" class="ai-suggestions-container px-3 py-2 border-top">
                    <button type="button" class="ai-chip" data-query="Tư vấn vợt hợp tay cho tôi">🏸 Gợi ý vợt hợp
                        tay</button>
                    <button type="button" class="ai-chip" data-query="Tra cứu bảo hành laser FRS">🔍 Tra cứu bảo hành
                        laser</button>
                    <button type="button" class="ai-chip" data-query="Kiểm tra công nợ và hóa đơn">💳 Kiểm tra nợ &amp;
                        Hóa đơn</button>
                    <button type="button" class="ai-chip" data-query="Đặt lịch căng cước lấy ngay">⚡ Đặt lịch căng cước
                        lấy ngay</button>
                </div>

                <!-- Input Box Footer -->
                <div class="ai-window-footer p-2.5 border-top bg-slate-900">
                    <form id="aiCopilotForm" class="d-flex align-items-center gap-2 m-0" onsubmit="return false;">
                        <input type="text" id="aiCopilotInput" class="form-control ai-input-field"
                            placeholder="Nhập câu hỏi (Ví dụ: tư vấn vợt, bảo hành, đơn #1...)" autocomplete="off"
                            maxlength="300" />
                        <button type="submit" id="aiCopilotSendBtn" class="btn btn-primary ai-send-btn"
                            aria-label="Gửi câu hỏi">
                            <i class="bi bi-send-fill"></i>
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <style>
            /* CSS Styling cho Smash AI Copilot - Luxury Athletic Tech 2026 */
            #aiCopilotWidget {
                position: fixed !important;
                bottom: 24px !important;
                right: 24px !important;
                z-index: 99999 !important;
                pointer-events: auto !important;
                font-family: inherit;
                display: block !important;
                visibility: visible !important;
            }

            .ai-copilot-btn {
                position: relative;
                display: flex;
                align-items: center;
                gap: 10px;
                background: linear-gradient(135deg, #059669 0%, #047857 50%, #0f172a 100%);
                color: #ffffff;
                border: 2px solid rgba(255, 255, 255, 0.4);
                border-radius: 9999px;
                padding: 10px 18px 10px 12px;
                cursor: pointer;
                box-shadow: 0 10px 25px -3px rgba(5, 150, 105, 0.5), 0 4px 6px -2px rgba(5, 150, 105, 0.2);
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            }

            .ai-copilot-btn:hover {
                transform: translateY(-3px) scale(1.03);
                box-shadow: 0 16px 32px -4px rgba(5, 150, 105, 0.6);
            }

            .ai-btn-inner {
                width: 40px;
                height: 40px;
                background: rgba(255, 255, 255, 0.15);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                backdrop-filter: blur(4px);
            }

            .ai-trigger-label {
                font-size: 0.92rem;
                font-weight: 800;
                letter-spacing: 0.2px;
            }

            .online-indicator-dot {
                width: 8px;
                height: 8px;
                border-radius: 50%;
                background-color: #34d399;
                box-shadow: 0 0 10px #34d399;
                animation: pingDot 2s cubic-bezier(0, 0, 0.2, 1) infinite;
            }

            @keyframes pingDot {

                0%,
                100% {
                    opacity: 1;
                    transform: scale(1);
                }

                50% {
                    opacity: 0.4;
                    transform: scale(1.3);
                }
            }

            .ai-pulse-ring {
                position: absolute;
                inset: -4px;
                border-radius: 9999px;
                border: 2px solid #38bdf8;
                animation: aiPulse 2.2s cubic-bezier(0.4, 0, 0.6, 1) infinite;
                pointer-events: none;
                opacity: 0.75;
            }

            @keyframes aiPulse {
                0% {
                    transform: scale(0.95);
                    opacity: 0.8;
                }

                50% {
                    transform: scale(1.1);
                    opacity: 0;
                }

                100% {
                    transform: scale(0.95);
                    opacity: 0;
                }
            }

            /* Chat Window Box */
            .ai-copilot-window {
                display: none;
                position: absolute;
                bottom: calc(100% + 16px);
                right: 0;
                width: 410px;
                max-width: calc(100vw - 32px);
                height: 580px;
                max-height: calc(100vh - 120px);
                background: #0f172a;
                border-radius: 24px;
                overflow: hidden;
                flex-direction: column;
                border: 1px solid rgba(255, 255, 255, 0.15);
                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.35);
                backdrop-filter: blur(16px);
                animation: windowSlideIn 0.3s cubic-bezier(0.16, 1, 0.3, 1) forwards;
            }

            .ai-copilot-window.active {
                display: flex !important;
            }

            @keyframes windowSlideIn {
                from {
                    opacity: 0;
                    transform: translateY(20px) scale(0.96);
                }

                to {
                    opacity: 1;
                    transform: translateY(0) scale(1);
                }
            }

            .ai-window-header {
                background: linear-gradient(135deg, #022c22 0%, #064e3b 50%, #0f172a 100%);
                color: #ffffff;
            }

            .ai-avatar-box {
                width: 36px;
                height: 36px;
                border-radius: 10px;
                background: rgba(255, 255, 255, 0.12);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.2rem;
                box-shadow: 0 0 12px rgba(16, 185, 129, 0.4);
            }

            .btn-icon-round {
                width: 32px;
                height: 32px;
                border-radius: 50%;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                transition: all 0.2s;
                background: transparent;
                border: none;
            }

            .btn-icon-round:hover {
                background: rgba(255, 255, 255, 0.15);
                color: #ffffff;
            }

            .ai-messages-body {
                flex: 1;
                overflow-y: auto;
                background: #0b1120;
                display: flex;
                flex-direction: column;
                gap: 12px;
            }

            .ai-message-row {
                display: flex;
                gap: 10px;
                max-width: 90%;
            }

            .bot-row {
                align-self: flex-start;
            }

            .user-row {
                align-self: flex-end;
                flex-direction: row-reverse;
            }

            .ai-msg-avatar {
                width: 30px;
                height: 30px;
                border-radius: 50%;
                background: #059669;
                color: #ffffff;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 0.9rem;
                flex-shrink: 0;
            }

            .ai-msg-bubble {
                padding: 10px 14px;
                border-radius: 16px;
                font-size: 0.88rem;
                line-height: 1.5;
                position: relative;
                word-break: break-word;
            }

            .bot-row .ai-msg-bubble {
                background: #1e293b;
                color: #f1f5f9;
                border: 1px solid #334155;
                border-top-left-radius: 4px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
            }

            .user-row .ai-msg-bubble {
                background: linear-gradient(135deg, #059669 0%, #047857 100%);
                color: #ffffff;
                border-top-right-radius: 4px;
            }

            /* Stepper UI Styles */
            .ai-stepper-box {
                margin-top: 10px;
                padding: 12px;
                border-radius: 14px;
                background: rgba(15, 23, 42, 0.8);
                border: 1px solid rgba(52, 211, 153, 0.2);
            }

            .ai-step-item {
                display: flex;
                align-items: flex-start;
                gap: 10px;
                margin-bottom: 8px;
                font-size: 0.82rem;
            }

            .ai-step-item:last-child {
                margin-bottom: 0;
            }

            .ai-step-num {
                width: 22px;
                height: 22px;
                border-radius: 50%;
                background: #10b981;
                color: #ffffff;
                font-weight: 800;
                font-size: 0.72rem;
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
                margin-top: 2px;
            }

            /* Action Card Styles */
            .ai-action-card {
                margin-top: 10px;
                padding: 12px;
                border-radius: 14px;
                background: rgba(30, 41, 59, 0.9);
                border: 1.5px solid rgba(52, 211, 153, 0.3);
                transition: all 0.25s ease;
                cursor: pointer;
                text-decoration: none;
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 10px;
            }

            .ai-action-card:hover {
                border-color: #10b981;
                background: rgba(6, 78, 59, 0.3);
                transform: translateY(-1.5px);
                box-shadow: 0 4px 14px rgba(16, 185, 129, 0.18);
            }

            .action-card-btn {
                background: #0f172a;
                color: #ffffff;
                font-size: 0.75rem;
                font-weight: 700;
                padding: 6px 12px;
                border-radius: 10px;
                border: none;
                white-space: nowrap;
                transition: all 0.2s;
            }

            .ai-action-card:hover .action-card-btn {
                background: #059669;
                color: #ffffff;
            }

            /* Chips */
            .ai-suggestions-container {
                display: flex;
                gap: 6px;
                overflow-x: auto;
                white-space: nowrap;
                background: #0f172a;
                scrollbar-width: none;
            }

            .ai-suggestions-container::-webkit-scrollbar {
                display: none;
            }

            .ai-chip {
                background: #1e293b;
                color: #cbd5e1;
                border: 1px solid #334155;
                border-radius: 9999px;
                padding: 5px 12px;
                font-size: 0.76rem;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.2s;
                flex-shrink: 0;
            }

            .ai-chip:hover {
                background: #059669;
                color: #ffffff;
                border-color: #059669;
            }

            /* Input */
            .ai-input-field {
                border-radius: 9999px;
                padding: 8px 16px;
                font-size: 0.88rem;
                background: #1e293b;
                color: #ffffff;
                border: 1.5px solid #334155;
            }

            .ai-input-field:focus {
                background: #0f172a;
                border-color: #059669;
                box-shadow: 0 0 0 3px rgba(5, 150, 105, 0.2);
                color: #ffffff;
            }

            .ai-send-btn {
                width: 38px;
                height: 38px;
                border-radius: 50%;
                padding: 0;
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
                background: #059669;
                border: none;
                color: #ffffff;
            }

            /* Target element glow animation */
            .ai-highlight-glow {
                animation: highlightGlow 2.5s ease-out;
            }

            @keyframes highlightGlow {
                0% {
                    box-shadow: 0 0 0 4px #10b981;
                }

                50% {
                    box-shadow: 0 0 25px rgba(16, 185, 129, 0.6);
                }

                100% {
                    box-shadow: none;
                }
            }

            @media (max-width: 576px) {
                #aiCopilotWidget {
                    bottom: 16px;
                    right: 16px;
                }

                .ai-copilot-window {
                    position: fixed;
                    bottom: 0;
                    right: 0;
                    left: 0;
                    width: 100%;
                    height: 82vh;
                    max-width: 100%;
                    border-radius: 20px 20px 0 0;
                }
            }
        </style>

        <script>
            window.toggleSmashAICopilot = function (e) {
                if (e && e.preventDefault) {
                    e.preventDefault();
                    e.stopPropagation();
                }
                var drawer = document.getElementById('aiCopilotDrawer');
                if (!drawer) return;
                var isOpening = !drawer.classList.contains('active');
                if (isOpening) {
                    drawer.classList.add('active');
                    drawer.style.display = 'flex';
                    var input = document.getElementById('aiCopilotInput');
                    if (input) setTimeout(function () { input.focus(); }, 150);
                } else {
                    drawer.classList.remove('active');
                    drawer.style.display = 'none';
                }
            };

            window.closeSmashAICopilot = function (e) {
                if (e && e.preventDefault) {
                    e.preventDefault();
                    e.stopPropagation();
                }
                var drawer = document.getElementById('aiCopilotDrawer');
                if (drawer) {
                    drawer.classList.remove('active');
                    drawer.style.display = 'none';
                }
            };

            document.addEventListener('click', function (e) {
                var widget = document.getElementById('aiCopilotWidget');
                var drawer = document.getElementById('aiCopilotDrawer');
                if (drawer && drawer.classList.contains('active') && widget && !widget.contains(e.target)) {
                    drawer.classList.remove('active');
                    drawer.style.display = 'none';
                }
            });

            (function () {
                const trigger = document.getElementById('aiCopilotTrigger');
                const drawer = document.getElementById('aiCopilotDrawer');
                const closeBtn = document.getElementById('aiCopilotClose');
                const clearBtn = document.getElementById('aiCopilotClear');
                const messages = document.getElementById('aiCopilotMessages');
                const suggestions = document.getElementById('aiCopilotSuggestions');
                const input = document.getElementById('aiCopilotInput');
                const form = document.getElementById('aiCopilotForm');

                const API_URL = '${pageContext.request.contextPath}/api/ai-copilot';

                if (trigger && drawer) {
                    trigger.addEventListener('click', function (e) {
                        window.toggleSmashAICopilot(e);
                    });
                }

                if (closeBtn && drawer) {
                    closeBtn.addEventListener('click', function (e) {
                        window.closeSmashAICopilot(e);
                    });
                }

                if (clearBtn && messages) {
                    clearBtn.addEventListener('click', function () {
                        messages.innerHTML = '<div class="ai-message-row bot-row">'
                            + '<div class="ai-msg-avatar"><i class="bi bi-robot"></i></div>'
                            + '<div class="ai-msg-bubble">'
                            + '<p class="mb-0">Đã làm mới cuộc hội thoại và ngữ cảnh! Bạn muốn tư vấn sản phẩm, tìm kiếm vợt hay hướng dẫn gì?</p>'
                            + '</div>'
                            + '</div>';
                    });
                }

                if (suggestions) {
                    suggestions.addEventListener('click', function (e) {
                        const chip = e.target.closest('.ai-chip');
                        if (chip) {
                            const query = chip.dataset.query || chip.innerText.trim();
                            sendMessage(query);
                        }
                    });
                }

                if (form && input) {
                    form.addEventListener('submit', function (e) {
                        e.preventDefault();
                        const text = input.value.trim();
                        if (text) {
                            sendMessage(text);
                            input.value = '';
                        }
                    });
                }

                function getPageContext() {
                    const path = window.location.pathname;
                    const search = window.location.search;
                    const full = path + search;
                    const urlParams = new URLSearchParams(search);
                    let entityId = urlParams.get('id') || '';
                    let entityType = '';

                    if (path.indexOf('/product/detail') !== -1) {
                        entityType = 'PRODUCT';
                    } else if (path.indexOf('/order/detail') !== -1 || path.indexOf('/order/invoice') !== -1) {
                        entityType = 'ORDER';
                    }

                    return {
                        currentPage: full,
                        pageTitle: document.title,
                        entityId: entityId,
                        entityType: entityType
                    };
                }

                function sendMessage(text) {
                    appendUserMessage(text);
                    showTypingIndicator();

                    const ctx = getPageContext();
                    const payload = new URLSearchParams();
                    payload.append('query', text);
                    payload.append('currentPage', ctx.currentPage);
                    payload.append('pageTitle', ctx.pageTitle);
                    if (ctx.entityId) payload.append('entityId', ctx.entityId);
                    if (ctx.entityType) payload.append('entityType', ctx.entityType);

                    const csrfInput = document.querySelector('input[name="csrfToken"]');
                    if (csrfInput && csrfInput.value) {
                        payload.append('csrfToken', csrfInput.value);
                    }

                    fetch(API_URL, {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8'
                        },
                        body: payload.toString()
                    })
                        .then(function (res) {
                            if (!res.ok) {
                                throw new Error('Server returned ' + res.status);
                            }
                            return res.json();
                        })
                        .then(function (data) {
                            removeTypingIndicator();
                            appendBotMessage(data.reply, data.actionUrl, data.actionLabel, data.actionType, data.steps, data.actionCards);
                            if (data.suggestions && data.suggestions.length > 0) {
                                renderSuggestions(data.suggestions);
                            }
                        })
                        .catch(function (err) {
                            removeTypingIndicator();
                            appendBotMessage('Xin lỗi, hiện tại tôi đang gặp chút gián đoạn kết nối. Vui lòng thử lại sau giây lát!');
                        });
                }

                function appendUserMessage(text) {
                    if (!messages) return;
                    const div = document.createElement('div');
                    div.className = 'ai-message-row user-row';
                    div.innerHTML = '<div class="ai-msg-bubble"><p class="mb-0">' + escapeHtml(text) + '</p></div>';
                    messages.appendChild(div);
                    scrollToBottom();
                }

                window.handleCardClick = function (url) {
                    if (!url) return;
                    if (drawer) drawer.classList.remove('active');
                    if (url.indexOf('#') === 0) {
                        const el = document.querySelector(url);
                        if (el) {
                            el.scrollIntoView({ behavior: 'smooth', block: 'center' });
                            el.classList.add('ai-highlight-glow');
                            setTimeout(function () { el.classList.remove('ai-highlight-glow'); }, 2500);
                        }
                    } else {
                        window.location.href = url;
                    }
                };

                function appendBotMessage(reply, actionUrl, actionLabel, actionType, steps, actionCards) {
                    if (!messages) return;
                    const div = document.createElement('div');
                    div.className = 'ai-message-row bot-row';

                    let formatted = formatMarkdown(reply);
                    let stepperHtml = '';
                    if (steps && steps.length > 0) {
                        let stepsItems = '';
                        for (let i = 0; i < steps.length; i++) {
                            stepsItems += '<div class="ai-step-item">'
                                + '<span class="ai-step-num">' + (i + 1) + '</span>'
                                + '<span style="line-height: 1.4;">' + escapeHtml(steps[i]) + '</span>'
                                + '</div>';
                        }
                        stepperHtml = '<div class="ai-stepper-box">'
                            + '<div class="d-flex align-items-center justify-content-between mb-2">'
                            + '<span class="text-xs font-bold text-uppercase tracking-wider" style="font-size: 0.72rem; color: #10b981;"><i class="bi bi-list-check me-1"></i> Lộ trình thực hiện</span>'
                            + '<span class="badge bg-emerald-100 text-emerald-800 font-bold" style="font-size: 9px; padding: 2px 6px;">100% Hoàn thành</span>'
                            + '</div>'
                            + '<div class="progress mb-2" style="height: 3px; background: rgba(0,0,0,0.08); border-radius: 999px;">'
                            + '<div class="progress-bar bg-success" style="width: 100%;"></div>'
                            + '</div>'
                            + '<div>' + stepsItems + '</div>'
                            + '</div>';
                    }

                    let actionCardsHtml = '';
                    if (actionCards && actionCards.length > 0) {
                        for (let j = 0; j < actionCards.length; j++) {
                            let c = actionCards[j];
                            let iconClass = c.icon ? c.icon : 'bi-arrow-right-circle';
                            let badgeText = c.badge ? c.badge : 'Gợi ý';
                            let descText = c.description ? c.description : '';
                            let ctaText = c.ctaText ? c.ctaText : 'Xem ngay ➔';
                            actionCardsHtml += '<div class="ai-action-card" onclick="handleCardClick(\'' + escapeHtml(c.url || '') + '\')">'
                                + '<div class="d-flex align-items-center gap-2">'
                                + '<div class="rounded-circle p-2 d-flex align-items-center justify-content-center" style="background: rgba(16, 185, 129, 0.15); width: 32px; height: 32px;">'
                                + '<i class="bi ' + escapeHtml(iconClass) + ' text-success fs-6"></i>'
                                + '</div>'
                                + '<div>'
                                + '<div class="d-flex align-items-center gap-1.5">'
                                + '<strong style="font-size: 0.82rem;">' + escapeHtml(c.title || '') + '</strong>'
                                + '<span class="badge bg-light text-dark border" style="font-size: 8px;">' + escapeHtml(badgeText) + '</span>'
                                + '</div>'
                                + '<small class="text-muted d-block" style="font-size: 0.72rem;">' + escapeHtml(descText) + '</small>'
                                + '</div>'
                                + '</div>'
                                + '<button type="button" class="action-card-btn">' + escapeHtml(ctaText) + '</button>'
                                + '</div>';
                        }
                    } else if (actionUrl && actionLabel) {
                        actionCardsHtml = '<div class="ai-action-card" onclick="handleCardClick(\'' + escapeHtml(actionUrl) + '\')">'
                            + '<div class="d-flex align-items-center gap-2">'
                            + '<div class="rounded-circle p-2 d-flex align-items-center justify-content-center" style="background: rgba(16, 185, 129, 0.15); width: 32px; height: 32px;">'
                            + '<i class="bi bi-box-arrow-up-right text-success fs-6"></i>'
                            + '</div>'
                            + '<div>'
                            + '<strong style="font-size: 0.82rem;">' + escapeHtml(actionLabel) + '</strong>'
                            + '<small class="text-muted d-block" style="font-size: 0.72rem;">Chuyển hướng đến tính năng tương ứng</small>'
                            + '</div>'
                            + '</div>'
                            + '<button type="button" class="action-card-btn">Mở ngay ➔</button>'
                            + '</div>';
                    }

                    div.innerHTML = '<div class="ai-msg-avatar"><i class="bi bi-robot"></i></div>'
                        + '<div class="ai-msg-bubble">'
                        + formatted
                        + stepperHtml
                        + actionCardsHtml
                        + '</div>';
                    messages.appendChild(div);
                    scrollToBottom();
                }

                function renderSuggestions(list) {
                    if (!suggestions) return;
                    suggestions.innerHTML = '';
                    for (let k = 0; k < list.length; k++) {
                        const btn = document.createElement('button');
                        btn.type = 'button';
                        btn.className = 'ai-chip';
                        btn.dataset.query = list[k];
                        btn.textContent = list[k];
                        suggestions.appendChild(btn);
                    }
                }

                function showTypingIndicator() {
                    if (!messages) return;
                    const div = document.createElement('div');
                    div.id = 'aiTypingIndicator';
                    div.className = 'ai-message-row bot-row';
                    div.innerHTML = '<div class="ai-msg-avatar"><i class="bi bi-robot"></i></div>'
                        + '<div class="ai-msg-bubble text-muted small fst-italic">'
                        + '<span class="spinner-grow spinner-grow-sm me-1" style="width: 8px; height: 8px;"></span> Smash Copilot đang suy nghĩ...'
                        + '</div>';
                    messages.appendChild(div);
                    scrollToBottom();
                }

                function removeTypingIndicator() {
                    const el = document.getElementById('aiTypingIndicator');
                    if (el) el.remove();
                }

                function scrollToBottom() {
                    if (messages) {
                        messages.scrollTop = messages.scrollHeight;
                    }
                }

                function escapeHtml(text) {
                    if (!text) return '';
                    const d = document.createElement('div');
                    d.textContent = text;
                    return d.innerHTML;
                }

                function formatMarkdown(text) {
                    if (!text) return '';
                    let escaped = escapeHtml(text);
                    escaped = escaped.replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>');
                    escaped = escaped.replace(/(^|[^*])\*([^*]+)\*(?!\*)/g, '$1<em>$2</em>');
                    escaped = escaped.replace(/\n/g, '<br>');
                    return '<p class="mb-0">' + escaped + '</p>';
                }
            })();
        </script>
        <!-- END SMASH AI COPILOT COMPONENT -->