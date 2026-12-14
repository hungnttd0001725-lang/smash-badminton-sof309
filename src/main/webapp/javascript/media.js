/**
 * ==============================================================================
 * BADMINTON CYBER ENGINE 2026 - MODULAR JAVASCRIPT SYSTEM
 * FILE: media.js
 * MÔ TẢ: Xử lý hiệu ứng âm thanh tương tác (Web Audio Synth), xem ảnh phóng to (Lightbox)
 *        và trình phát video/modal media cho toàn bộ sản phẩm V1 & V2.
 * ==============================================================================
 */

(function (window) {
    'use strict';

    class SoundFXController {
        constructor() {
            this.audioCtx = null;
            this.enabled = true;
            this._initAudioContext();
        }

        _initAudioContext() {
            try {
                const AudioContextClass = window.AudioContext || window.webkitAudioContext;
                if (AudioContextClass) {
                    this.audioCtx = new AudioContextClass();
                }
            } catch (e) {
                console.warn('[SoundFX] Web Audio not supported in this browser.', e);
            }
        }

        _ensureContextActive() {
            if (this.audioCtx && this.audioCtx.state === 'suspended') {
                this.audioCtx.resume();
            }
        }

        playTone(freq, type = 'sine', duration = 0.12, gainValue = 0.1) {
            if (!this.enabled || !this.audioCtx) return;
            try {
                this._ensureContextActive();
                const osc = this.audioCtx.createOscillator();
                const gain = this.audioCtx.createGain();

                osc.type = type;
                osc.frequency.setValueAtTime(freq, this.audioCtx.currentTime);

                gain.gain.setValueAtTime(gainValue, this.audioCtx.currentTime);
                gain.gain.exponentialRampToValueAtTime(0.0001, this.audioCtx.currentTime + duration);

                osc.connect(gain);
                gain.connect(this.audioCtx.destination);

                osc.start();
                osc.stop(this.audioCtx.currentTime + duration);
            } catch (err) {
                // Ignore audio context error if user has not interacted
            }
        }

        playClick() {
            this.playTone(800, 'triangle', 0.05, 0.05);
        }

        playSuccess() {
            if (!this.enabled || !this.audioCtx) return;
            try {
                this._ensureContextActive();
                const now = this.audioCtx.currentTime;
                const osc1 = this.audioCtx.createOscillator();
                const osc2 = this.audioCtx.createOscillator();
                const gain = this.audioCtx.createGain();

                osc1.type = 'sine';
                osc2.type = 'sine';
                osc1.frequency.setValueAtTime(523.25, now); // C5
                osc2.frequency.setValueAtTime(659.25, now + 0.08); // E5

                gain.gain.setValueAtTime(0.08, now);
                gain.gain.exponentialRampToValueAtTime(0.0001, now + 0.25);

                osc1.connect(gain);
                osc2.connect(gain);
                gain.connect(this.audioCtx.destination);

                osc1.start(now);
                osc1.stop(now + 0.15);
                osc2.start(now + 0.08);
                osc2.stop(now + 0.25);
            } catch (e) {}
        }

        playThemeToggle(isDark) {
            if (!this.enabled || !this.audioCtx) return;
            try {
                this._ensureContextActive();
                const now = this.audioCtx.currentTime;
                const osc = this.audioCtx.createOscillator();
                const gain = this.audioCtx.createGain();

                osc.type = 'sine';
                const startFreq = isDark ? 400 : 700;
                const endFreq = isDark ? 700 : 400;

                osc.frequency.setValueAtTime(startFreq, now);
                osc.frequency.exponentialRampToValueAtTime(endFreq, now + 0.18);

                gain.gain.setValueAtTime(0.09, now);
                gain.gain.exponentialRampToValueAtTime(0.0001, now + 0.2);

                osc.connect(gain);
                gain.connect(this.audioCtx.destination);

                osc.start(now);
                osc.stop(now + 0.2);
            } catch (e) {}
        }
    }

    class MediaLightbox {
        constructor() {
            this.modalEl = null;
            this._createModalDOM();
        }

        _createModalDOM() {
            if (document.getElementById('cyberLightboxModal')) {
                this.modalEl = document.getElementById('cyberLightboxModal');
                return;
            }

            const modal = document.createElement('div');
            modal.id = 'cyberLightboxModal';
            modal.className = 'cyber-lightbox-backdrop';
            modal.style.display = 'none';
            modal.innerHTML = `
                <div class="cyber-lightbox-content">
                    <button class="cyber-lightbox-close" aria-label="Close">&times;</button>
                    <div class="cyber-lightbox-body">
                        <img id="cyberLightboxImg" src="" alt="Badminton Product Zoom" />
                        <h4 id="cyberLightboxTitle" class="cyber-lightbox-caption"></h4>
                    </div>
                </div>
            `;
            document.body.appendChild(modal);
            this.modalEl = modal;

            const closeBtn = modal.querySelector('.cyber-lightbox-close');
            if (closeBtn) {
                closeBtn.addEventListener('click', () => this.close());
            }
            modal.addEventListener('click', (e) => {
                if (e.target === modal) this.close();
            });

            document.addEventListener('keydown', (e) => {
                if (e.key === 'Escape' && this.modalEl.style.display === 'flex') {
                    this.close();
                }
            });
        }

        openImage(src, title = '') {
            if (!this.modalEl) this._createModalDOM();
            const img = document.getElementById('cyberLightboxImg');
            const titleEl = document.getElementById('cyberLightboxTitle');
            if (img) img.src = src;
            if (titleEl) titleEl.textContent = title;
            this.modalEl.style.display = 'flex';
            document.body.style.overflow = 'hidden';
        }

        close() {
            if (this.modalEl) {
                this.modalEl.style.display = 'none';
                document.body.style.overflow = '';
            }
        }
    }

    // Expose Global
    window.BadmintonSound = new SoundFXController();
    window.BadmintonLightbox = new MediaLightbox();

})(window);
