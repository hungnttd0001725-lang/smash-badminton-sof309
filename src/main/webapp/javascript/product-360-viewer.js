/**
 * ==============================================================================
 * ULTRA-SMOOTH 360-DEGREE INTERACTIVE PRODUCT VIEWER (DESKTOP & MOBILE TOUCH)
 * Architecture: Clean Component Architecture, Event-driven, rAF-optimized (60fps)
 * ==============================================================================
 */

class Product360Viewer {
    /**
     * @param {Object} options Configuration options
     * @param {HTMLElement|string} options.container Container element or selector
     * @param {string[]} options.images Array of image URLs representing 360 frames
     * @param {number} [options.sensitivity=12] Pixels of cursor move per frame shift
     * @param {boolean} [options.autoRotate=false] Auto spin when idle
     * @param {Function} [options.onFrameChange] Callback when frame changes
     */
    constructor(options) {
        this.container = typeof options.container === 'string' 
            ? document.querySelector(options.container) 
            : options.container;

        if (!this.container) {
            console.error('[Product360Viewer] Target container not found.');
            return;
        }

        this.images = Array.isArray(options.images) && options.images.length > 0 
            ? options.images 
            : this._generateFallbackFrames();
        
        this.totalFrames = this.images.length;
        this.currentFrame = 0;
        this.sensitivity = options.sensitivity || 10; // Pixel delta to advance 1 frame
        this.isInteracting = false;
        this.startX = 0;
        this.currentX = 0;
        this.loadedImages = [];
        this.isLoaded = false;
        this.rafId = null;

        this._initDOM();
        this._preloadImages();
        this._bindEvents();
    }

    /**
     * Fallback frame generator (synthetic demo angles using Canvas)
     */
    _generateFallbackFrames() {
        const frames = [];
        const frameCount = 36;
        for (let i = 0; i < frameCount; i++) {
            // Generate clean vector frames representing a rotating badminton racket
            const canvas = document.createElement('canvas');
            canvas.width = 400;
            canvas.height = 400;
            const ctx = canvas.getContext('2d');
            const angle = (i * 360 / frameCount) * Math.PI / 180;

            ctx.clearRect(0, 0, 400, 400);

            // Clean white luxury studio background
            ctx.fillStyle = '#ffffff';
            ctx.fillRect(0, 0, 400, 400);

            // Subtle drop shadow pedestal
            ctx.save();
            ctx.translate(200, 340);
            ctx.scale(1, 0.25);
            ctx.beginPath();
            ctx.arc(0, 0, 90, 0, Math.PI * 2);
            ctx.fillStyle = 'rgba(0, 0, 0, 0.08)';
            ctx.fill();
            ctx.restore();

            // Racket Graphic Rotated in 3D Perspective
            ctx.save();
            ctx.translate(200, 190);
            ctx.rotate(angle);

            // Racket Head
            ctx.beginPath();
            ctx.ellipse(0, -60, 45, 65, 0, 0, Math.PI * 2);
            ctx.lineWidth = 6;
            ctx.strokeStyle = '#0f172a';
            ctx.stroke();

            // Strings
            ctx.lineWidth = 1;
            ctx.strokeStyle = 'rgba(16, 185, 129, 0.4)';
            for (let s = -35; s <= 35; s += 10) {
                ctx.beginPath();
                ctx.moveTo(s, -120);
                ctx.lineTo(s, 0);
                ctx.stroke();
            }

            // Shaft & Handle
            ctx.beginPath();
            ctx.moveTo(0, 5);
            ctx.lineTo(0, 120);
            ctx.lineWidth = 5;
            ctx.strokeStyle = '#059669';
            ctx.stroke();

            // Grip
            ctx.beginPath();
            ctx.moveTo(0, 120);
            ctx.lineTo(0, 175);
            ctx.lineWidth = 10;
            ctx.strokeStyle = '#0b1120';
            ctx.stroke();

            ctx.restore();
            frames.push(canvas.toDataURL('image/png'));
        }
        return frames;
    }

    /**
     * Create viewer DOM structure
     */
    _initDOM() {
        this.container.classList.add('p360-container');
        this.container.innerHTML = `
            <div class="p360-stage">
                <div class="p360-loader" id="p360Loader">
                    <div class="p360-spinner"></div>
                    <span class="p360-loading-text">Đang tải góc xoay 360°...</span>
                </div>
                <img class="p360-display-img" src="${this.images[0]}" alt="360 Product View" draggable="false" />
                <div class="p360-badge">
                    <svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M21.5 2v6h-6M21.34 15.57a10 10 0 1 1-.57-8.38l5.67-5.67"/>
                    </svg>
                    <span>360° xoay tương tác</span>
                </div>
                <div class="p360-hint-bar">
                    <div class="p360-hint-pip" style="left: 0%;"></div>
                </div>
            </div>
        `;

        this.displayImg = this.container.querySelector('.p360-display-img');
        this.loader = this.container.querySelector('#p360Loader');
        this.hintPip = this.container.querySelector('.p360-hint-pip');
    }

    /**
     * Preload all frames for instant stutter-free playback
     */
    _preloadImages() {
        let loadedCount = 0;
        this.images.forEach((src, idx) => {
            const img = new Image();
            img.onload = () => {
                loadedCount++;
                if (loadedCount === this.totalFrames) {
                    this.isLoaded = true;
                    if (this.loader) {
                        this.loader.style.opacity = '0';
                        setTimeout(() => this.loader.remove(), 300);
                    }
                }
            };
            img.onerror = () => {
                loadedCount++;
                if (loadedCount === this.totalFrames) {
                    this.isLoaded = true;
                    if (this.loader) this.loader.remove();
                }
            };
            img.src = src;
            this.loadedImages[idx] = img;
        });
    }

    /**
     * Bind hover/mousemove for Desktop and touchmove for Mobile
     */
    _bindEvents() {
        const stage = this.container.querySelector('.p360-stage');

        // DESKTOP: Hover & Mouse Move
        stage.addEventListener('mouseenter', (e) => {
            this.isInteracting = true;
            this.startX = e.clientX;
        });

        stage.addEventListener('mousemove', (e) => {
            if (!this.isLoaded) return;
            // Calculate proportional frame based on mouse position inside container
            const rect = stage.getBoundingClientRect();
            const relX = Math.max(0, Math.min(e.clientX - rect.left, rect.width));
            const frameIdx = Math.floor((relX / rect.width) * this.totalFrames) % this.totalFrames;
            this._updateFrame(frameIdx);
        });

        stage.addEventListener('mouseleave', () => {
            this.isInteracting = false;
        });

        // MOBILE & TABLET: Touch Swipe
        stage.addEventListener('touchstart', (e) => {
            if (e.touches.length === 1) {
                this.isInteracting = true;
                this.startX = e.touches[0].clientX;
            }
        }, { passive: true });

        stage.addEventListener('touchmove', (e) => {
            if (!this.isInteracting || !this.isLoaded || e.touches.length !== 1) return;
            const currentX = e.touches[0].clientX;
            const deltaX = currentX - this.startX;

            if (Math.abs(deltaX) >= this.sensitivity) {
                const step = Math.sign(deltaX);
                const newFrame = (this.currentFrame - step + this.totalFrames) % this.totalFrames;
                this._updateFrame(newFrame);
                this.startX = currentX;
            }
        }, { passive: true });

        stage.addEventListener('touchend', () => {
            this.isInteracting = false;
        });
    }

    /**
     * Efficient frame update using rAF
     */
    _updateFrame(frameIndex) {
        if (this.currentFrame === frameIndex) return;
        this.currentFrame = frameIndex;

        if (this.rafId) cancelAnimationFrame(this.rafId);
        this.rafId = requestAnimationFrame(() => {
            if (this.displayImg && this.images[this.currentFrame]) {
                this.displayImg.src = this.images[this.currentFrame];
            }
            if (this.hintPip) {
                const percent = (this.currentFrame / (this.totalFrames - 1)) * 100;
                this.hintPip.style.left = `${percent}%`;
            }
        });
    }
}

// Global exposure
if (typeof window !== 'undefined') {
    window.Product360Viewer = Product360Viewer;
}
