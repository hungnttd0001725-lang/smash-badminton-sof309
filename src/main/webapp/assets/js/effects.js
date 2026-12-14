/**
 * ==============================================================================
 * BỘ ĐIỀU KHIỂN HIỆU ỨNG TƯƠNG TÁC (EFFECTS CONTROLLER ES6) - PHIÊN BẢN 2026
 * Quản lý tương tác 3D Tilt, Spotlight, Ripple click, Typewriter, Password Peek,
 * Trích xuất chuẩn xác HTML + CSS, Code Inspector Modal & Download Standalone Demo
 * Chuẩn JavaScript Clean Code cho hệ thống Java Web MVC Smash Badminton
 * ==============================================================================
 */

(function () {
    'use strict';

    let cachedCssText = '';

    /**
     * Tải trước và bộ đệm nội dung tệp effects.css để trích xuất nhanh CSS tương ứng
     */
    async function preloadEffectsCss() {
        try {
            const linkEl = document.querySelector('link[href*="effects.css"]');
            const cssUrl = linkEl ? linkEl.href : (window.location.origin + '/badmintonshop.vn/assets/css/effects.css');
            const res = await fetch(cssUrl);
            if (res.ok) {
                cachedCssText = await res.text();
            }
        } catch (e) {
            // Sẽ fallback sang duyệt document.styleSheets nếu fetch bị chặn
        }
    }

    /**
     * Phân tách mã CSS thành các khối rule và @keyframes độc lập
     */
    function parseCssBlocks(css) {
        const blocks = [];
        let i = 0;
        const len = css.length;

        while (i < len) {
            if (css[i] === '/' && css[i + 1] === '*') {
                const endComment = css.indexOf('*/', i + 2);
                i = (endComment === -1) ? len : endComment + 2;
                continue;
            }

            const openBrace = css.indexOf('{', i);
            if (openBrace === -1) break;

            const header = css.slice(i, openBrace).trim();
            let depth = 1;
            let j = openBrace + 1;

            while (j < len && depth > 0) {
                if (css[j] === '/' && css[j + 1] === '*') {
                    const endC = css.indexOf('*/', j + 2);
                    j = (endC === -1) ? len : endC + 2;
                    continue;
                }
                if (css[j] === '{') depth++;
                else if (css[j] === '}') depth--;
                j++;
            }

            const body = css.slice(openBrace + 1, j - 1).trim();
            const raw = css.slice(i, j).trim();

            if (header.startsWith('@keyframes')) {
                const kfName = header.replace(/^@keyframes\s+/, '').trim();
                blocks.push({ type: 'keyframes', name: kfName, header, body, raw });
            } else if (header && !header.startsWith('@media')) {
                blocks.push({ type: 'rule', selector: header, body, raw });
            }

            i = j;
        }
        return blocks;
    }

    /**
     * Trích xuất các rule CSS từ document.styleSheets khi fetch không khả dụng
     */
    function extractFromStyleSheets(classNames) {
        const rules = [];
        try {
            for (const sheet of document.styleSheets) {
                let cssRules;
                try {
                    cssRules = sheet.cssRules || sheet.rules;
                } catch (e) {
                    continue;
                }
                if (!cssRules) continue;
                for (const r of cssRules) {
                    if (r.selectorText) {
                        const matches = Array.from(classNames).some(cls => r.selectorText.includes('.' + cls));
                        if (matches) rules.push(r.cssText);
                    } else if (r.type === CSSRule.KEYFRAMES_RULE) {
                        rules.push(r.cssText);
                    }
                }
            }
        } catch (e) { }
        return rules.join('\n\n');
    }

    /**
     * Thu thập toàn bộ class liên quan đến hiệu ứng từ phần tử và các phần tử con
     */
    function collectEffectClasses(targetEl) {
        const classNames = new Set();
        function scan(node) {
            if (node.nodeType === 1) {
                node.classList.forEach(cls => {
                    if (cls.startsWith('eff-') || cls.startsWith('effects-')) {
                        classNames.add(cls);
                    }
                });
                for (let i = 0; i < node.children.length; i++) {
                    scan(node.children[i]);
                }
            }
        }
        scan(targetEl);
        return classNames;
    }

    /**
     * Trích xuất trọn vẹn HTML và CSS tương thích 100% của phần tử hiệu ứng
     */
    function extractSnippetForElement(targetEl, effectName) {
        const classNames = collectEffectClasses(targetEl);
        let matchedCss = '';
        const matchedKeyframeNames = new Set();

        if (cachedCssText) {
            const blocks = parseCssBlocks(cachedCssText);
            const collectedRules = [];
            const keyframeBlocks = new Map();

            blocks.forEach(block => {
                if (block.type === 'keyframes') {
                    keyframeBlocks.set(block.name, block.raw);
                } else if (block.type === 'rule') {
                    const hasMatch = Array.from(classNames).some(cls => block.selector.includes('.' + cls));
                    if (hasMatch) {
                        collectedRules.push(block.raw);
                        const animMatch = block.body.match(/animation(?:-name)?\s*:\s*([^;]+)/i);
                        if (animMatch) {
                            const animVal = animMatch[1];
                            keyframeBlocks.forEach((_, kfName) => {
                                if (animVal.includes(kfName)) {
                                    matchedKeyframeNames.add(kfName);
                                }
                            });
                        }
                    }
                }
            });

            keyframeBlocks.forEach((raw, kfName) => {
                if (collectedRules.some(r => r.includes(kfName))) {
                    matchedKeyframeNames.add(kfName);
                }
            });

            const cssParts = [...collectedRules];
            matchedKeyframeNames.forEach(kfName => {
                const kf = keyframeBlocks.get(kfName);
                if (kf && !cssParts.includes(kf)) {
                    cssParts.push(kf);
                }
            });
            matchedCss = cssParts.join('\n\n');
        }

        if (!matchedCss) {
            matchedCss = extractFromStyleSheets(classNames);
        }

        const clone = targetEl.cloneNode(true);
        const cleanHtml = clone.outerHTML.trim();

        const combined = `<!-- ========================================================
     HIỆU ỨNG: ${effectName || 'Smash Badminton UI/UX 2026'}
     Bản quyền mã nguồn: Smash Badminton Web System
     ======================================================== -->
<!-- 1. CẤU TRÚC HTML -->
${cleanHtml}

<!-- 2. ĐỊNH DẠNG CSS (Nhúng vào thẻ <style> hoặc tệp .css) -->
<style>
${matchedCss || '/* Vui lòng nhúng assets/css/effects.css để áp dụng đầy đủ */'}
</style>`;

        return {
            html: cleanHtml,
            css: matchedCss || '/* Vui lòng liên kết assets/css/effects.css */',
            combined: combined
        };
    }

    /**
     * Sao chép văn bản an toàn vào Clipboard
     */
    async function copyToClipboard(text) {
        if (navigator.clipboard && navigator.clipboard.writeText) {
            try {
                await navigator.clipboard.writeText(text);
                return true;
            } catch (err) { }
        }
        const textarea = document.createElement('textarea');
        textarea.value = text;
        textarea.style.position = 'fixed';
        textarea.style.left = '-9999px';
        textarea.style.top = '-9999px';
        document.body.appendChild(textarea);
        textarea.select();
        const success = document.execCommand('copy');
        document.body.removeChild(textarea);
        return success;
    }

    /**
     * Hiển thị thông báo Toast nổi
     */
    function showToast(message) {
        const toast = document.getElementById('effectsToast');
        if (!toast) return;
        const msgEl = toast.querySelector('.eff-toast-msg');
        if (msgEl) msgEl.textContent = message;
        toast.classList.add('show');

        setTimeout(() => {
            toast.classList.remove('show');
        }, 3200);
    }

    // ── 1. KHỞI TẠO HIỆU ỨNG 3D TILT CHO THẺ (3D HOLOGRAPHIC TILT) ──
    function init3DTiltCards() {
        const tiltCards = document.querySelectorAll('.eff-card-3d-tilt');
        if (!tiltCards.length) return;

        tiltCards.forEach(card => {
            card.addEventListener('mousemove', e => {
                const rect = card.getBoundingClientRect();
                const x = e.clientX - rect.left;
                const y = e.clientY - rect.top;

                const centerX = rect.width / 2;
                const centerY = rect.height / 2;

                const rotateX = ((y - centerY) / centerY) * -15;
                const rotateY = ((x - centerX) / centerX) * 15;

                card.style.transform = `perspective(1000px) rotateX(${rotateX.toFixed(2)}deg) rotateY(${rotateY.toFixed(2)}deg) scale3d(1.04, 1.04, 1.04)`;
            });

            card.addEventListener('mouseleave', () => {
                card.style.transform = 'perspective(1000px) rotateX(0deg) rotateY(0deg) scale3d(1, 1, 1)';
            });
        });
    }

    // ── 2. HIỆU ỨNG GỢN SÓNG KHI CLICK NÚT (RIPPLE EFFECT) ──
    function initRippleButtons() {
        const rippleBtns = document.querySelectorAll('.eff-btn-liquid, .eff-btn-glow, .eff-btn-shimmer, .eff-btn-glass, .eff-btn-plane');
        rippleBtns.forEach(btn => {
            btn.addEventListener('click', function (e) {
                const circle = document.createElement('span');
                const diameter = Math.max(btn.clientWidth, btn.clientHeight);
                const radius = diameter / 2;

                const rect = btn.getBoundingClientRect();
                circle.style.width = circle.style.height = `${diameter}px`;
                circle.style.left = `${e.clientX - rect.left - radius}px`;
                circle.style.top = `${e.clientY - rect.top - radius}px`;
                circle.style.position = 'absolute';
                circle.style.borderRadius = '50%';
                circle.style.background = 'rgba(255, 255, 255, 0.4)';
                circle.style.transform = 'scale(0)';
                circle.style.animation = 'eff-ripple-anim 0.6s linear';
                circle.style.pointerEvents = 'none';

                const ripple = btn.querySelector('.eff-ripple-span');
                if (ripple) ripple.remove();

                circle.classList.add('eff-ripple-span');
                btn.appendChild(circle);

                setTimeout(() => {
                    circle.remove();
                }, 600);
            });
        });

        if (!document.getElementById('eff-ripple-style')) {
            const style = document.createElement('style');
            style.id = 'eff-ripple-style';
            style.textContent = `
                @keyframes eff-ripple-anim {
                    to {
                        transform: scale(3.5);
                        opacity: 0;
                    }
                }
            `;
            document.head.appendChild(style);
        }
    }

    // ── 3. HIỆU ỨNG ĐÁNH MÁY CHUYỂN ĐỔI CHỮ (TYPEWRITER TERMINAL) ──
    function initTypewriter() {
        const typewriterEl = document.querySelector('.eff-typewriter-text');
        if (!typewriterEl) return;

        const words = [
            "Đỉnh Cao Công Nghệ Cầu Lông",
            "Vợt Khắc Laser Chính Hãng",
            "Bảo Hành Điện Tử Laser 2026",
            "Hiệu Ứng UI/UX Hiện Đại",
            "Tốc Độ Smash Vượt Trội"
        ];

        let wordIndex = 0;
        let charIndex = 0;
        let isDeleting = false;
        let typeSpeed = 90;

        function type() {
            const currentWord = words[wordIndex];

            if (isDeleting) {
                typewriterEl.textContent = currentWord.substring(0, charIndex - 1);
                charIndex--;
                typeSpeed = 45;
            } else {
                typewriterEl.textContent = currentWord.substring(0, charIndex + 1);
                charIndex++;
                typeSpeed = 90;
            }

            if (!isDeleting && charIndex === currentWord.length) {
                typeSpeed = 1600;
                isDeleting = true;
            } else if (isDeleting && charIndex === 0) {
                isDeleting = false;
                wordIndex = (wordIndex + 1) % words.length;
                typeSpeed = 400;
            }

            setTimeout(type, typeSpeed);
        }

        type();
    }

    // ── 4. BỘ LỌC DANH MỤC HIỆU ỨNG (CATEGORY FILTER TABS) ──
    function initCategoryFilter() {
        const filterPills = document.querySelectorAll('.eff-filter-pill');
        const sections = document.querySelectorAll('.effects-category-section');

        if (!filterPills.length || !sections.length) return;

        filterPills.forEach(pill => {
            pill.addEventListener('click', () => {
                filterPills.forEach(p => p.classList.remove('active'));
                pill.classList.add('active');

                const filter = pill.getAttribute('data-filter');

                sections.forEach(section => {
                    if (filter === 'all' || section.getAttribute('data-category') === filter) {
                        section.style.display = 'block';
                        section.style.opacity = '0';
                        section.style.transform = 'translateY(15px)';
                        setTimeout(() => {
                            section.style.transition = 'opacity 0.4s ease, transform 0.4s ease';
                            section.style.opacity = '1';
                            section.style.transform = 'translateY(0)';
                        }, 20);
                    } else {
                        section.style.display = 'none';
                    }
                });
            });
        });
    }

    // ── 5. HỆ THỐNG SAO CHÉP MÃ NGUỒN ĐẦY ĐỦ HTML & CSS ──
    function initCodeCopy() {
        const copyBtns = document.querySelectorAll('.effects-copy-btn');
        if (!copyBtns.length) return;

        copyBtns.forEach(btn => {
            btn.addEventListener('click', async () => {
                const targetId = btn.getAttribute('data-target');
                const effectName = btn.getAttribute('data-name') || 'Hiệu ứng';
                const targetEl = document.getElementById(targetId);

                if (!targetEl) return;

                const snippet = extractSnippetForElement(targetEl, effectName);
                await copyToClipboard(snippet.combined);

                showToast(`✓ Đã sao chép trọn vẹn HTML & CSS của [${effectName}]!`);
            });
        });
    }

    // ── 6. HỘP THOẠI XEM & TÙY CHỌN MÃ NGUỒN (CODE INSPECTOR MODAL & DOWNLOAD) ──
    function initCodeInspectorModal() {
        const viewBtns = document.querySelectorAll('.effects-view-code-btn');
        const modalEl = document.getElementById('effectsCodeModal');
        if (!viewBtns.length || !modalEl) return;

        const codeDisplay = document.getElementById('effModalCodeDisplay');
        const modalTitle = document.getElementById('effectsCodeModalTitle');
        const tabBtns = modalEl.querySelectorAll('.eff-tab-btn');
        const copyTabBtn = document.getElementById('effModalCopyBtn');
        const downloadBtn = document.getElementById('effModalDownloadBtn');

        let currentSnippet = null;
        let currentEffectName = '';
        let currentActiveTab = 'combined';

        function renderTab(tabKey) {
            currentActiveTab = tabKey;
            tabBtns.forEach(b => {
                if (b.getAttribute('data-tab') === tabKey) {
                    b.classList.add('active');
                } else {
                    b.classList.remove('active');
                }
            });

            if (!currentSnippet) return;
            if (tabKey === 'combined') {
                codeDisplay.textContent = currentSnippet.combined;
            } else if (tabKey === 'html') {
                codeDisplay.textContent = currentSnippet.html;
            } else if (tabKey === 'css') {
                codeDisplay.textContent = currentSnippet.css;
            }
        }

        tabBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                renderTab(btn.getAttribute('data-tab'));
            });
        });

        if (copyTabBtn) {
            copyTabBtn.addEventListener('click', async () => {
                if (!currentSnippet) return;
                let textToCopy = currentSnippet.combined;
                if (currentActiveTab === 'html') textToCopy = currentSnippet.html;
                if (currentActiveTab === 'css') textToCopy = currentSnippet.css;

                await copyToClipboard(textToCopy);
                const originalHtml = copyTabBtn.innerHTML;
                copyTabBtn.innerHTML = '<i class="bi bi-check2-all"></i> Đã Sao Chép!';
                setTimeout(() => {
                    copyTabBtn.innerHTML = originalHtml;
                }, 2000);
                showToast(`✓ Đã sao chép tab [${currentActiveTab.toUpperCase()}] vào Clipboard!`);
            });
        }

        if (downloadBtn) {
            downloadBtn.addEventListener('click', () => {
                if (!currentSnippet) return;
                const fullHtmlDoc = `<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demo Hiệu Ứng - ${currentEffectName}</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            padding: 2rem;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #0f172a;
            color: #f8fafc;
            font-family: 'Plus Jakarta Sans', system-ui, sans-serif;
        }
        .demo-canvas-wrap {
            padding: 3rem;
            background: #1e293b;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #334155;
        }
${currentSnippet.css}
    </style>
</head>
<body>
    <div class="demo-canvas-wrap">
        ${currentSnippet.html}
    </div>
</body>
</html>`;

                const blob = new Blob([fullHtmlDoc], { type: 'text/html;charset=utf-8' });
                const blobUrl = URL.createObjectURL(blob);
                const a = document.createElement('a');
                a.href = blobUrl;
                const safeName = currentEffectName.toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/(^-|-$)/g, '') || 'hieu-ung';
                a.download = `smash-effect-${safeName}.html`;
                document.body.appendChild(a);
                a.click();
                document.body.removeChild(a);
                URL.revokeObjectURL(blobUrl);
                showToast(`✓ Đã tải xuống file demo [${currentEffectName}.html]!`);
            });
        }

        viewBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                const targetId = btn.getAttribute('data-target');
                const effectName = btn.getAttribute('data-name') || 'Hiệu ứng';
                const targetEl = document.getElementById(targetId);

                if (!targetEl) return;

                currentEffectName = effectName;
                currentSnippet = extractSnippetForElement(targetEl, effectName);

                if (modalTitle) {
                    modalTitle.innerHTML = `<i class="bi bi-code-square text-info me-2"></i> Mã Nguồn: ${effectName}`;
                }

                renderTab('combined');

                if (window.bootstrap && bootstrap.Modal) {
                    const modal = bootstrap.Modal.getOrCreateInstance(modalEl);
                    modal.show();
                } else {
                    modalEl.style.display = 'block';
                    modalEl.classList.add('show');
                }
            });
        });
    }

    // ── 7. ĐỒNG BỘ CÔNG TẮC NGÀY/ĐÊM VỚI THẺ PREVIEW (DAY/NIGHT PREVIEW) ──
    function initDayNightSwitch() {
        const dayNightInput = document.getElementById('demoDayNightToggle');
        const dayNightCard = document.getElementById('dayNightTargetCard');

        if (!dayNightInput || !dayNightCard) return;

        dayNightInput.addEventListener('change', () => {
            if (dayNightInput.checked) {
                dayNightCard.style.background = '#0f172a';
                dayNightCard.style.color = '#ffffff';
                dayNightCard.style.borderColor = '#334155';
            } else {
                dayNightCard.style.background = '#ffffff';
                dayNightCard.style.color = '#1e293b';
                dayNightCard.style.borderColor = 'rgba(226, 232, 240, 0.8)';
            }
        });
    }

    // ── 8. CANVAS NỀN HẠT TƯƠNG TÁC CON TRỎ CHUỘT (PARTICLES MESH) ──
    function initInteractiveCanvas() {
        const canvas = document.getElementById('effectsParticleCanvas');
        if (!canvas) return;

        const ctx = canvas.getContext('2d');
        let width = canvas.width = canvas.offsetWidth;
        let height = canvas.height = canvas.offsetHeight;

        window.addEventListener('resize', () => {
            if (canvas.offsetWidth && canvas.offsetHeight) {
                width = canvas.width = canvas.offsetWidth;
                height = canvas.height = canvas.offsetHeight;
            }
        });

        const particles = [];
        const particleCount = 28;

        for (let i = 0; i < particleCount; i++) {
            particles.push({
                x: Math.random() * width,
                y: Math.random() * height,
                vx: (Math.random() - 0.5) * 1.2,
                vy: (Math.random() - 0.5) * 1.2,
                radius: Math.random() * 2.5 + 1.5,
                color: i % 2 === 0 ? '#0284c7' : '#f97316'
            });
        }

        let mouse = { x: null, y: null };
        canvas.addEventListener('mousemove', e => {
            const rect = canvas.getBoundingClientRect();
            mouse.x = e.clientX - rect.left;
            mouse.y = e.clientY - rect.top;
        });

        canvas.addEventListener('mouseleave', () => {
            mouse.x = null;
            mouse.y = null;
        });

        function animate() {
            ctx.clearRect(0, 0, width, height);

            particles.forEach((p, idx) => {
                p.x += p.vx;
                p.y += p.vy;

                if (p.x < 0 || p.x > width) p.vx *= -1;
                if (p.y < 0 || p.y > height) p.vy *= -1;

                if (mouse.x !== null && mouse.y !== null) {
                    const dx = mouse.x - p.x;
                    const dy = mouse.y - p.y;
                    const dist = Math.sqrt(dx * dx + dy * dy);
                    if (dist < 80) {
                        p.x -= dx * 0.02;
                        p.y -= dy * 0.02;
                    }
                }

                ctx.beginPath();
                ctx.arc(p.x, p.y, p.radius, 0, Math.PI * 2);
                ctx.fillStyle = p.color;
                ctx.fill();

                for (let j = idx + 1; j < particles.length; j++) {
                    const p2 = particles[j];
                    const dx = p.x - p2.x;
                    const dy = p.y - p2.y;
                    const dist = Math.sqrt(dx * dx + dy * dy);

                    if (dist < 90) {
                        ctx.beginPath();
                        ctx.strokeStyle = `rgba(2, 132, 199, ${1 - dist / 90 * 0.8})`;
                        ctx.lineWidth = 0.6;
                        ctx.moveTo(p.x, p.y);
                        ctx.lineTo(p2.x, p2.y);
                        ctx.stroke();
                    }
                }
            });

            requestAnimationFrame(animate);
        }

        animate();
    }

    // ── 9. THẺ RỌI ĐÈN PIN THEO CHUỘT (SPOTLIGHT CARD MOUSE TRACKING) ──
    function initSpotlightCards() {
        const spotlightCards = document.querySelectorAll('.eff-card-spotlight');
        spotlightCards.forEach(card => {
            card.addEventListener('mousemove', e => {
                const rect = card.getBoundingClientRect();
                const x = e.clientX - rect.left;
                const y = e.clientY - rect.top;
                card.style.setProperty('--mouse-x', `${x}px`);
                card.style.setProperty('--mouse-y', `${y}px`);
            });
        });
    }

    // ── 10. Ô MẬT KHẨU CÓ MẮT ĐÓNG MỞ (PASSWORD PEEK TOGGLE) ──
    function initPasswordEyeToggles() {
        const eyeBtns = document.querySelectorAll('.eff-password-eye-btn');
        eyeBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                const input = btn.closest('.eff-password-box').querySelector('.eff-password-input');
                const icon = btn.querySelector('i');
                if (!input || !icon) return;

                if (input.type === 'password') {
                    input.type = 'text';
                    icon.classList.remove('bi-eye');
                    icon.classList.add('bi-eye-slash');
                } else {
                    input.type = 'password';
                    icon.classList.remove('bi-eye-slash');
                    icon.classList.add('bi-eye');
                }
            });
        });
    }

    // ── 11. NÚT HAMBURGER CHUYỂN DẤU X (ANIMATED HAMBURGER TO X) ──
    function initHamburgerToggles() {
        const toggles = document.querySelectorAll('.eff-toggle-hamburger-x');
        toggles.forEach(toggle => {
            toggle.addEventListener('click', () => {
                toggle.classList.toggle('active');
            });
        });
    }

    // ── TỰ ĐỘNG KHỞI TẠO TẤT CẢ KHI DOM SẴN SÀNG ──
    document.addEventListener('DOMContentLoaded', () => {
        preloadEffectsCss();
        init3DTiltCards();
        initRippleButtons();
        initTypewriter();
        initCategoryFilter();
        initCodeCopy();
        initCodeInspectorModal();
        initDayNightSwitch();
        initInteractiveCanvas();
        initSpotlightCards();
        initPasswordEyeToggles();
        initHamburgerToggles();
    });

})();
