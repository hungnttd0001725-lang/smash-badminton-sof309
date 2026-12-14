/**
 * CYBER V2 REVOLUTION JAVASCRIPT ENGINE (2026 EDITION)
 * High-performance interactive UI: 3D tilt, live search, CSV exporter, cyber toast, synthetic audio.
 */
(function(window, document) {
    'use strict';

    // 1. Cyber Audio Synthesizer (Zero External Audio Files)
    const CyberAudio = {
        ctx: null,
        init() {
            if (!this.ctx && (window.AudioContext || window.webkitAudioContext)) {
                this.ctx = new (window.AudioContext || window.webkitAudioContext)();
            }
        },
        playBlip(freq = 880, duration = 0.08) {
            try {
                this.init();
                if (!this.ctx) return;
                if (this.ctx.state === 'suspended') this.ctx.resume();
                const osc = this.ctx.createOscillator();
                const gain = this.ctx.createGain();
                osc.type = 'sine';
                osc.frequency.setValueAtTime(freq, this.ctx.currentTime);
                gain.gain.setValueAtTime(0.04, this.ctx.currentTime);
                gain.gain.exponentialRampToValueAtTime(0.0001, this.ctx.currentTime + duration);
                osc.connect(gain);
                gain.connect(this.ctx.destination);
                osc.start();
                osc.stop(this.ctx.currentTime + duration);
            } catch (e) {
                // Audio context muted or blocked
            }
        }
    };

    // 2. Cyber Toast Notification Engine
    const CyberToast = {
        container: null,
        getContainer() {
            if (!this.container) {
                this.container = document.createElement('div');
                this.container.id = 'cyber-toast-host';
                this.container.style.cssText = 'position:fixed;bottom:24px;right:24px;z-index:99999;display:flex;flex-direction:column;gap:12px;pointer-events:none;';
                document.body.appendChild(this.container);
            }
            return this.container;
        },
        show(message, type = 'success', duration = 5000) {
            CyberAudio.playBlip(type === 'success' ? 980 : 440);
            const host = this.getContainer();
            const toast = document.createElement('div');
            const isSuccess = type === 'success';
            const icon = isSuccess ? 'bi-check-circle-fill' : 'bi-exclamation-triangle-fill';
            const bgBorder = isSuccess 
                ? 'background:rgba(6,78,59,0.95);border:1px solid #22c55e;color:#f0fdf4;' 
                : 'background:rgba(127,29,29,0.95);border:1px solid #ef4444;color:#fef2f2;';

            toast.style.cssText = `${bgBorder}padding:14px 20px;border-radius:14px;backdrop-filter:blur(16px);box-shadow:0 12px 30px rgba(0,0,0,0.5);display:flex;align-items:center;gap:12px;font-size:0.92rem;font-weight:600;min-width:280px;max-width:420px;pointer-events:auto;transform:translateY(20px);opacity:0;transition:all 0.3s cubic-bezier(0.16,1,0.3,1);`;
            toast.innerHTML = `<i class="bi ${icon} fs-5" style="color:${isSuccess ? '#22c55e' : '#ef4444'};"></i><span>${message}</span>`;
            host.appendChild(toast);

            requestAnimationFrame(() => {
                toast.style.transform = 'translateY(0)';
                toast.style.opacity = '1';
            });

            setTimeout(() => {
                toast.style.transform = 'translateY(15px)';
                toast.style.opacity = '0';
                setTimeout(() => toast.remove(), 350);
            }, duration);
        },
        success(msg) { this.show(msg, 'success'); },
        error(msg) { this.show(msg, 'error'); }
    };

    // 3. Interactive 3D Card Tilt Engine
    function init3DTilt() {
        const cards = document.querySelectorAll('.cyber-card, .tilt-effect');
        cards.forEach(card => {
            card.addEventListener('mousemove', e => {
                const rect = card.getBoundingClientRect();
                const x = e.clientX - rect.left;
                const y = e.clientY - rect.top;
                const centerX = rect.width / 2;
                const centerY = rect.height / 2;
                const rotateX = ((y - centerY) / centerY) * -6;
                const rotateY = ((x - centerX) / centerX) * 6;
                card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) translateY(-4px)`;
            });
            card.addEventListener('mouseleave', () => {
                card.style.transform = 'perspective(1000px) rotateX(0deg) rotateY(0deg) translateY(0)';
            });
        });
    }

    // 4. Instant Real-Time Table Live Search & Filter
    function initLiveTableSearch() {
        const searchInputs = document.querySelectorAll('[data-cyber-search]');
        searchInputs.forEach(input => {
            const tableId = input.getAttribute('data-cyber-search');
            const table = document.getElementById(tableId);
            if (!table) return;

            input.addEventListener('input', e => {
                const term = e.target.value.toLowerCase().trim();
                const rows = table.querySelectorAll('tbody tr');
                let count = 0;
                rows.forEach(row => {
                    const text = row.innerText.toLowerCase();
                    const match = text.includes(term);
                    row.style.display = match ? '' : 'none';
                    if (match) count++;
                });

                const badge = document.querySelector(`[data-cyber-count="${tableId}"]`);
                if (badge) badge.innerText = count + ' kết quả';
            });
        });
    }

    // 5. Genuine CSV Exporter Engine with UTF-8 BOM
    function exportTableToCSV(tableId, filename = 'badmintonshop_report.csv') {
        const table = document.getElementById(tableId);
        if (!table) return;

        let csv = '\uFEFF'; // UTF-8 BOM for Microsoft Excel
        const rows = table.querySelectorAll('tr');

        rows.forEach(row => {
            const cols = row.querySelectorAll('th, td');
            const rowData = [];
            cols.forEach(col => {
                // Ignore action buttons or non-text elements
                if (!col.classList.contains('no-export')) {
                    let text = col.innerText.replace(/"/g, '""').trim();
                    rowData.push(`"${text}"`);
                }
            });
            if (rowData.length > 0) {
                csv += rowData.join(',') + '\r\n';
            }
        });

        const blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = filename;
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
        CyberToast.success('Đã xuất file báo cáo CSV UTF-8 thành công!');
    }

    // 6. Dynamic Cursor Spotlight Glass Engine (Linear & Apple Vision Pro level)
    function initCyberSpotlight() {
        const spotlightElements = document.querySelectorAll('.cyber-spotlight, .claim-form-cyber, .cert-card-cyber, .search-cyber-panel, .racket-laser-card, .vip-product-card, .product-card-mk, .product-card-custom, .figma-kpi-card, .cyber-rule-card');
        spotlightElements.forEach(el => {
            el.addEventListener('mousemove', e => {
                const rect = el.getBoundingClientRect();
                const x = e.clientX - rect.left;
                const y = e.clientY - rect.top;
                el.style.setProperty('--mouse-x', `${x}px`);
                el.style.setProperty('--mouse-y', `${y}px`);
            });
        });
    }

    // Export Global API
    window.CyberToast = CyberToast;
    window.CyberAudio = CyberAudio;
    window.exportTableToCSV = exportTableToCSV;
    window.initCyberSpotlight = initCyberSpotlight;

    // DOM Ready Initialization
    document.addEventListener('DOMContentLoaded', () => {
        init3DTilt();
        initLiveTableSearch();
        initCyberSpotlight();

        // Sound trigger for capsule switches
        document.querySelectorAll('.version-switcher-capsule a, .btn-neon-emerald, .btn-neon-cyan, .quick-sample-pill').forEach(btn => {
            btn.addEventListener('click', () => CyberAudio.playBlip(1200));
        });
    });

})(window, document);
