<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Kho Hiệu Ứng UI/UX & Animation Website | SMASH VIP 2026</title>
                    <!-- Bootstrap & Icons -->
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
                    <link
                        href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Fira+Code:wght@500;700&display=swap"
                        rel="stylesheet">
                    <!-- Framework Styles -->
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/animations.css">
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/components.css">
                    <!-- 100% Core Effects CSS -->
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css">
                </head>

                <body class="cyber-body">

                    <!-- Header Navigation Bar V2 -->
                    <jsp:include page="/views/layout/header_v2.jsp" />

                    <!-- Main Effects Showcase Container -->
                    <main class="effects-showcase-wrapper">
                        <div class="container-xl">

                            <!-- Hero Header -->
                            <div class="effects-header-hero">
                                <div class="effects-badge-pill">
                                    <i class="bi bi-stars"></i> Thư Viện Hiệu Ứng UI/UX & Animation 2026 (V2 Edition)
                                </div>
                                <h1 class="effects-hero-title">
                                    Bộ Sưu Tập Hiệu Ứng Website Hiện Đại &amp; Tương Tác Cao
                                </h1>
                                <p class="effects-hero-subtitle">
                                    Tổng hợp các chuyển động mượt mà, tối ưu CSS3 thuần và JavaScript tương tác thực tế
                                    từ WiWeb &amp; Uiverse. Tích hợp trực tiếp chuẩn Java Web JSP/Servlet.
                                </p>

                                <!-- Interactive Typewriter Box -->
                                <div class="mt-3">
                                    <div class="eff-typewriter-box">
                                        <span class="eff-typewriter-text"></span>
                                    </div>
                                </div>
                            </div>

                            <!-- Category Filter Tabs -->
                            <div class="effects-filter-container">
                                <button type="button" class="effects-filter-btn active" data-filter="all">
                                    <i class="bi bi-grid-fill"></i> Tất Cả Hiệu Ứng
                                </button>
                                <button type="button" class="effects-filter-btn" data-filter="buttons">
                                    <i class="bi bi-cursor-fill"></i> Nút Bấm (Buttons)
                                </button>
                                <button type="button" class="effects-filter-btn" data-filter="loaders">
                                    <i class="bi bi-arrow-repeat"></i> Tải Trang (Loaders)
                                </button>
                                <button type="button" class="effects-filter-btn" data-filter="switches">
                                    <i class="bi bi-toggles"></i> Công Tắc (Switches)
                                </button>
                                <button type="button" class="effects-filter-btn" data-filter="cards">
                                    <i class="bi bi-card-heading"></i> Thẻ 3D &amp; Flip
                                </button>
                                <button type="button" class="effects-filter-btn" data-filter="inputs">
                                    <i class="bi bi-input-cursor-text"></i> Biểu Mẫu (Forms)
                                </button>
                                <button type="button" class="effects-filter-btn" data-filter="text">
                                    <i class="bi bi-fonts"></i> Chữ &amp; Nền Động
                                </button>
                            </div>

                            <!-- ============================================================== -->
                            <!-- NHÓM 1: CÁC HIỆU ỨNG NÚT BẤM (BUTTONS) -->
                            <!-- ============================================================== -->
                            <section class="effects-category-section" data-category="buttons">
                                <div class="effects-section-title">
                                    <i class="bi bi-cursor-fill"></i> Nhóm 1: Hiệu Ứng Nút Bấm (Button Animations)
                                </div>
                                <div class="effects-grid-container">

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtnGlow" class="eff-btn-glow">
                                                <i class="bi bi-lightning-charge-fill text-warning"></i> Viền Neon
                                                Rainbow
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Shiny Neon Border</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnGlow" data-name="Nút Viền Neon" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnGlow" data-name="Nút Viền Neon" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtnCyber" class="eff-btn-cyber">
                                                CYBER SMASH
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Cyberpunk Cut Corner</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnCyber" data-name="Nút Cyberpunk Glitch" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnCyber" data-name="Nút Cyberpunk Glitch" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtnLiquid" class="eff-btn-liquid">
                                                Lượn Sóng Nước
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Liquid Wave Fill</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnLiquid" data-name="Nút Lượn Sóng" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnLiquid" data-name="Nút Lượn Sóng" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtn3DPush" class="eff-btn-3d-push">
                                                <i class="bi bi-arrow-down-circle-fill me-1"></i> Bấm Dập Nổi 3D
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Mechanical 3D Tactile</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtn3DPush" data-name="Nút Cơ Học 3D" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtn3DPush" data-name="Nút Cơ Học 3D" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtnShimmer" class="eff-btn-shimmer">
                                                <i class="bi bi-gem me-1"></i> Ánh Kim Quét Sáng
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Shimmer Light Sweep</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnShimmer" data-name="Nút Quét Sáng" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnShimmer" data-name="Nút Quét Sáng" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtnGlass" class="eff-btn-glass">
                                                <i class="bi bi-droplet-half text-primary"></i> Kính Mờ Frosted
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Frosted Glass Acrylic</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnGlass" data-name="Nút Kính Mờ" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnGlass" data-name="Nút Kính Mờ" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtnPlane" class="eff-btn-plane">
                                                <span>Gửi Tin Nhắn</span>
                                                <i class="bi bi-send-fill ms-1"></i>
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Flying Paper Plane</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnPlane" data-name="Nút Máy Bay Giấy" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnPlane" data-name="Nút Máy Bay Giấy" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <button type="button" id="demoBtnPixel" class="eff-btn-pixel">
                                                START GAME
                                            </button>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Retro 8-Bit Arcade</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnPixel" data-name="Nút Pixel Arcade" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnPixel" data-name="Nút Pixel Arcade" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                </div>
                            </section>

                            <!-- ============================================================== -->
                            <!-- NHÓM 2: HIỆU ỨNG TẢI TRANG (LOADERS & SPINNERS) -->
                            <!-- ============================================================== -->
                            <section class="effects-category-section" data-category="loaders">
                                <div class="effects-section-title">
                                    <i class="bi bi-arrow-repeat"></i> Nhóm 2: Hiệu Ứng Tải Trang &amp; Chờ (Loaders
                                    &amp; Spinners)
                                </div>
                                <div class="effects-grid-container">

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div id="demoLoaderDNA" class="eff-loader-dna">
                                                <span></span><span></span><span></span><span></span><span></span><span></span>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">3D DNA Helix Spinner</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderDNA" data-name="Loader DNA Helix" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderDNA" data-name="Loader DNA Helix" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div id="demoLoaderInfinity" class="eff-loader-infinity"></div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Dual Orbit Infinity</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderInfinity" data-name="Loader Infinity" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderInfinity" data-name="Loader Infinity" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div id="demoLoaderBadminton" class="eff-loader-shuttlecock">
                                                <div class="eff-shuttlecock-icon">
                                                    <i class="bi bi-trophy-fill"></i>
                                                </div>
                                                <div class="eff-shuttlecock-shadow"></div>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Badminton Bouncing Smash</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderBadminton" data-name="Loader Cầu Lông Smash" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderBadminton" data-name="Loader Cầu Lông Smash" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div id="demoLoaderRing" class="eff-loader-liquid-ring"></div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Liquid Conic Glass Ring</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderRing" data-name="Loader Conic Ring" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderRing" data-name="Loader Conic Ring" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div id="demoLoaderRadar" class="eff-loader-radar"></div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Radar Pulse Scanner</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderRadar" data-name="Loader Radar" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderRadar" data-name="Loader Radar" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div id="demoLoaderDotsWave" class="eff-loader-dots-wave">
                                                <span></span><span></span><span></span>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Bouncing Dots Wave</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderDotsWave" data-name="Loader 3 Chấm Sóng" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderDotsWave" data-name="Loader 3 Chấm Sóng" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div id="demoLoaderCube" class="eff-loader-cube-wrap">
                                                <div class="eff-loader-cube"></div>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">3D Isometric Rolling Cube</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderCube" data-name="Loader Lập Phương 3D" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderCube" data-name="Loader Lập Phương 3D" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                </div>
                            </section>

                            <!-- ============================================================== -->
                            <!-- NHÓM 3: CÔNG TẮC & SWITCH (SWITCHES & TOGGLES) -->
                            <!-- ============================================================== -->
                            <section class="effects-category-section" data-category="switches">
                                <div class="effects-section-title">
                                    <i class="bi bi-toggles"></i> Nhóm 3: Hiệu Ứng Công Tắc &amp; Chuyển Mạch (Switches
                                    &amp; Toggles)
                                </div>
                                <div class="effects-grid-container">

                                    <div class="effects-item-card" id="dayNightTargetCard">
                                        <div class="effects-stage flex-column gap-2">
                                            <label class="eff-toggle-daynight" id="demoDayNightBox">
                                                <input type="checkbox" id="demoDayNightToggle">
                                                <span class="eff-toggle-slider"></span>
                                            </label>
                                            <small class="text-muted fw-bold">Gạt để đổi Ngày / Đêm</small>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Day / Night Sun-Moon</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoDayNightBox" data-name="Công Tắc Ngày Đêm" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoDayNightBox" data-name="Công Tắc Ngày Đêm" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage flex-column gap-2">
                                            <label class="eff-toggle-skeuo" id="demoSkeuoBox">
                                                <input type="checkbox" checked>
                                                <div class="eff-toggle-skeuo-track">
                                                    <div class="eff-toggle-skeuo-thumb"></div>
                                                </div>
                                            </label>
                                            <small class="text-muted fw-bold">3D Metallic Inset</small>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">3D Skeuomorphic Metal</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoSkeuoBox" data-name="Công Tắc 3D Kim Loại" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoSkeuoBox" data-name="Công Tắc 3D Kim Loại" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage flex-column gap-2">
                                            <label class="eff-toggle-jelly-wrap" id="demoJellyBox">
                                                <input type="checkbox" checked>
                                                <div class="eff-toggle-jelly-track">
                                                    <div class="eff-toggle-jelly-thumb"></div>
                                                </div>
                                            </label>
                                            <small class="text-muted fw-bold">Jelly Squeeze Elastic</small>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Elastic Jelly Bounce</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoJellyBox" data-name="Công Tắc Thạch Co Giãn" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoJellyBox" data-name="Công Tắc Thạch Co Giãn" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage flex-column gap-2">
                                            <label class="eff-toggle-ios-wrap" id="demoIosBox">
                                                <input type="checkbox" checked>
                                                <span class="eff-toggle-ios-slider"></span>
                                            </label>
                                            <small class="text-muted fw-bold">iOS Fluid Motion</small>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Apple iOS Fluid Toggle</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoIosBox" data-name="Công Tắc Apple iOS" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoIosBox" data-name="Công Tắc Apple iOS" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                </div>
                            </section>

                            <!-- ============================================================== -->
                            <!-- NHÓM 4: THẺ 3D & CHIỀU SÂU (3D CARDS & FLIP) -->
                            <!-- ============================================================== -->
                            <section class="effects-category-section" data-category="cards">
                                <div class="effects-section-title">
                                    <i class="bi bi-card-heading"></i> Nhóm 4: Hiệu Ứng Thẻ 3D &amp; Chiều Sâu (3D Cards
                                    &amp; Flip)
                                </div>
                                <div class="effects-grid-container">

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-card-3d-tilt" id="demo3DTiltCard">
                                                <div class="eff-card-3d-content">
                                                    <span class="eff-card-3d-badge">CARBON VIP</span>
                                                    <div class="eff-card-3d-title">Yonex Astrox 99 Pro</div>
                                                    <div class="text-white-50 small">Khắc Laser Nón Vợt 2026</div>
                                                    <div class="text-warning fw-bold mt-2">4.150.000 đồng</div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">3D Holographic Tilt</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demo3DTiltCard" data-name="Thẻ 3D Holographic" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demo3DTiltCard" data-name="Thẻ 3D Holographic" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-card-flip-wrap" id="demoFlipCard">
                                                <div class="eff-card-flip-inner">
                                                    <div class="eff-card-flip-front">
                                                        <i class="bi bi-award-fill fs-2 mb-2 text-warning"></i>
                                                        <div class="fw-bold fs-6">Apacs Z-Ziggler</div>
                                                        <small class="text-light">Rê chuột để lật thông số</small>
                                                    </div>
                                                    <div class="eff-card-flip-back">
                                                        <div class="fw-bold text-info mb-1">THÔNG SỐ PRO</div>
                                                        <div class="small">Trọng lượng: 4U (85g)</div>
                                                        <div class="small">Điểm cân bằng: 290mm</div>
                                                        <div class="small text-warning">Sức căng tối đa: 38 LBS</div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Two-Sided 3D Flip Card</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoFlipCard" data-name="Thẻ Lật 2 Mặt 3D" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoFlipCard" data-name="Thẻ Lật 2 Mặt 3D" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-card-glass-ambient" id="demoGlassBlobCard">
                                                <div class="eff-card-ambient-blob"></div>
                                                <div class="fw-bold fs-6 text-dark mb-1">Thẻ Kính Mờ Đa Tầng</div>
                                                <div class="text-muted small">Hiệu ứng khúc xạ ánh sáng với bóng mờ
                                                    chuyển động bồng bềnh.</div>
                                                <div class="badge bg-primary text-white mt-3">VIP Glass Acrylic</div>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Glassmorphism Ambient Card</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoGlassBlobCard" data-name="Thẻ Kính Mờ Acrylic" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoGlassBlobCard" data-name="Thẻ Kính Mờ Acrylic" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-card-spotlight" id="demoSpotlightCard">
                                                <div class="fw-bold fs-6 text-info mb-1">Spotlight Chiếu Điểm</div>
                                                <div class="text-white-50 small">Rê chuột xung quanh để thấy vệt sáng
                                                    đèn pin chiếu theo vị trí con trỏ.</div>
                                                <div class="mt-2 text-warning fw-bold">Dynamic Lighting</div>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Interactive Spotlight Card</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoSpotlightCard" data-name="Thẻ Đèn Rọi Spotlight" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoSpotlightCard" data-name="Thẻ Đèn Rọi Spotlight" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                </div>
                            </section>

                            <!-- ============================================================== -->
                            <!-- NHÓM 5: BIỂU MẪU & NHẬP LIỆU (FORMS & INPUTS) -->
                            <!-- ============================================================== -->
                            <section class="effects-category-section" data-category="inputs">
                                <div class="effects-section-title">
                                    <i class="bi bi-input-cursor-text"></i> Nhóm 5: Hiệu Ứng Biểu Mẫu &amp; Nhập Liệu
                                    (Inputs &amp; Checkboxes)
                                </div>
                                <div class="effects-grid-container">

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-input-group" id="demoFloatingInput">
                                                <input type="text" class="eff-input-floating" placeholder=" " required
                                                    id="serialDemoInput">
                                                <label for="serialDemoInput" class="eff-input-label">Mã Serial Vợt
                                                    Laser</label>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Material Fluid Floating Label</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoFloatingInput" data-name="Input Nhãn Bay" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoFloatingInput" data-name="Input Nhãn Bay" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <label class="eff-checkbox-wrap" id="demoSvgCheck">
                                                <input type="checkbox" checked>
                                                <span class="eff-custom-check">
                                                    <svg viewBox="0 0 12 10">
                                                        <polyline points="1.5 6 4.5 9 10.5 1"></polyline>
                                                    </svg>
                                                </span>
                                                <span>Cấp Bảo Hành VIP</span>
                                            </label>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Animated SVG Checkmark</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoSvgCheck" data-name="Checkbox SVG Vẽ Nét" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoSvgCheck" data-name="Checkbox SVG Vẽ Nét" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-password-box" id="demoPasswordPeek">
                                                <input type="password" class="eff-password-input" value="Laser2026@Pass"
                                                    placeholder="Nhập mật khẩu...">
                                                <button type="button" class="eff-password-eye-btn"
                                                    title="Hiện/ẩn mật khẩu">
                                                    <i class="bi bi-eye"></i>
                                                </button>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Password Peek Eye Morph</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoPasswordPeek" data-name="Ô Mật Khẩu Ẩn Hiện" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoPasswordPeek" data-name="Ô Mật Khẩu Ẩn Hiện" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-search-box" id="demoSearchCapsule">
                                                <input type="text" class="eff-search-input"
                                                    placeholder="Tìm vợt, cước...">
                                                <i class="bi bi-search eff-search-icon"></i>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Expandable Capsule Search</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoSearchCapsule" data-name="Thanh Tìm Kiếm Bung Rộng" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoSearchCapsule" data-name="Thanh Tìm Kiếm Bung Rộng" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                </div>
                            </section>

                            <!-- ============================================================== -->
                            <!-- NHÓM 6: CHỮ & NỀN ĐỘNG (TEXT & DYNAMIC EFFECTS) -->
                            <!-- ============================================================== -->
                            <section class="effects-category-section" data-category="text">
                                <div class="effects-section-title">
                                    <i class="bi bi-fonts"></i> Nhóm 6: Hiệu Ứng Chữ &amp; Nền Động (Text &amp; Dynamic
                                    Backgrounds)
                                </div>
                                <div class="effects-grid-container">

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-text-glitch" data-text="BADMINTON" id="demoTextGlitch">
                                                BADMINTON
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">RGB Channel Split Glitch</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoTextGlitch" data-name="Chữ Glitch RGB" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoTextGlitch" data-name="Chữ Glitch RGB" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-text-gold" id="demoTextGold">
                                                VIP CHAMPION
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">Metallic Gold Gradient Shimmer</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoTextGold" data-name="Chữ Ánh Kim Shimmer" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoTextGold" data-name="Chữ Ánh Kim Shimmer" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card" style="background: #0f172a;">
                                        <div class="effects-stage">
                                            <div class="eff-text-flicker" id="demoTextFlicker">
                                                SMASH 2026
                                            </div>
                                        </div>
                                        <div class="effects-card-footer" style="border-top-color: #334155;">
                                            <span class="effects-card-name text-white-50">Electric Neon Sign
                                                Flicker</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoTextFlicker" data-name="Chữ Neon Chập Điện" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoTextFlicker" data-name="Chữ Neon Chập Điện" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    <div class="effects-item-card">
                                        <div class="effects-stage">
                                            <div class="eff-text-3d-shadow" id="demoText3DShadow">
                                                BADMINTON
                                            </div>
                                        </div>
                                        <div class="effects-card-footer">
                                            <span class="effects-card-name">3D Layered Extrusion Shadow</span>
                                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoText3DShadow" data-name="Chữ 3D Đổ Bóng Khối" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoText3DShadow" data-name="Chữ 3D Đổ Bóng Khối" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                                        </div>
                                    </div>

                                    
                    <!-- W1. Next Button Sequential Arrows -->
                    <div class="effects-item-card" data-category="buttons">
                        <div class="effects-card-badge">WiWeb #1</div>
                        <div class="effects-stage">
                            <button type="button" class="eff-btn-next-arrow" id="demoBtnNextArrow">
                                <span>Tiếp Tục</span>
                                <div class="eff-arrow-wrap">
                                    <i class="bi bi-chevron-right"></i>
                                    <i class="bi bi-chevron-right"></i>
                                    <i class="bi bi-chevron-right"></i>
                                </div>
                            </button>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Next Button Sequential Arrows</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnNextArrow" data-name="Nút Mũi Tên Tuần Tự" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnNextArrow" data-name="Nút Mũi Tên Tuần Tự" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- W2. Slant Fill Hover Button -->
                    <div class="effects-item-card" data-category="buttons">
                        <div class="effects-card-badge">WiWeb #2</div>
                        <div class="effects-stage">
                            <button type="button" class="eff-btn-hover-fill" id="demoBtnHoverFill">
                                <span>Rê Chuột Tràn Màu</span>
                            </button>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Slant Fill Hover Button</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoBtnHoverFill" data-name="Nút Tràn Màu Cạnh Nghiêng" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoBtnHoverFill" data-name="Nút Tràn Màu Cạnh Nghiêng" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- W3. Three-Body Gravitational Orbital Loader -->
                    <div class="effects-item-card" data-category="loaders">
                        <div class="effects-card-badge">WiWeb #3</div>
                        <div class="effects-stage">
                            <div class="eff-loader-three-body" id="demoLoaderThreeBody">
                                <div class="eff-three-body-dot"></div>
                                <div class="eff-three-body-dot"></div>
                                <div class="eff-three-body-dot"></div>
                            </div>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Three-Body Orbital Gravity Loader</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderThreeBody" data-name="Tải Trang Ba Vật Thể Quỹ Đạo" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderThreeBody" data-name="Tải Trang Ba Vật Thể Quỹ Đạo" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- W4. Minimalist Pastel Pill Loader -->
                    <div class="effects-item-card" data-category="loaders">
                        <div class="effects-card-badge">WiWeb #4</div>
                        <div class="effects-stage">
                            <div class="eff-loader-minimal-pill" id="demoLoaderMinimalPill">
                                <div class="eff-minimal-pill-track">
                                    <div class="eff-minimal-pill-bar"></div>
                                </div>
                                <div class="eff-minimal-pill-text">Loading</div>
                            </div>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Minimalist Pastel Pill Loader</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoLoaderMinimalPill" data-name="Thanh Tiến Trình Viên Thuốc Tối Giản" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoLoaderMinimalPill" data-name="Thanh Tiến Trình Viên Thuốc Tối Giản" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- W5. Hamburger to X Animated Toggle -->
                    <div class="effects-item-card" data-category="switches">
                        <div class="effects-card-badge">WiWeb #5</div>
                        <div class="effects-stage">
                            <button type="button" class="eff-toggle-hamburger-x" id="demoToggleHamburger">
                                <span></span>
                                <span></span>
                                <span></span>
                            </button>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Hamburger to X Morphing Toggle</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoToggleHamburger" data-name="Nút Menu Biến Hình Dấu X" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoToggleHamburger" data-name="Nút Menu Biến Hình Dấu X" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- W6. Love Checked Heart Checkbox -->
                    <div class="effects-item-card" data-category="inputs">
                        <div class="effects-card-badge">WiWeb #6</div>
                        <div class="effects-stage">
                            <label class="eff-checkbox-heart" id="demoCheckboxHeart">
                                <input type="checkbox" checked>
                                <div class="eff-heart-box">
                                    <i class="bi bi-heart-fill"></i>
                                </div>
                                <span>Yêu thích vợt</span>
                            </label>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Love Checked Heart Checkbox</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoCheckboxHeart" data-name="Hộp Kiểm Trái Tim Tương Tác" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoCheckboxHeart" data-name="Hộp Kiểm Trái Tim Tương Tác" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- W7. Premium Card with Diagonal Corner Ribbon -->
                    <div class="effects-item-card" data-category="cards">
                        <div class="effects-card-badge">WiWeb #7</div>
                        <div class="effects-stage">
                            <div class="eff-card-ribbon-badge p-3 rounded-3 text-center border" id="demoCardRibbon" style="width: 220px; background: #fff;">
                                <div class="eff-corner-ribbon">VIP HOT</div>
                                <i class="bi bi-award-fill text-warning fs-1 mb-2"></i>
                                <div class="fw-bold text-dark fs-6">Vợt Apacs Pro</div>
                                <small class="text-muted">Chính hãng 100% FRS</small>
                            </div>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Premium Ribbon Corner Card</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoCardRibbon" data-name="Thẻ Dải Băng Góc Chéo Cao Cấp" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoCardRibbon" data-name="Thẻ Dải Băng Góc Chéo Cao Cấp" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- W8. Liquid Wave Background Card -->
                    <div class="effects-item-card" data-category="cards">
                        <div class="effects-card-badge">WiWeb #8</div>
                        <div class="effects-stage">
                            <div class="eff-card-wave-liquid p-3 text-center position-relative" id="demoCardWave" style="width: 220px; height: 130px;">
                                <svg class="eff-card-wave-svg" viewBox="0 0 500 150" preserveAspectRatio="none">
                                    <path d="M0.00,49.98 C149.99,150.00 349.81,-49.98 500.00,49.98 L500.00,150.00 L0.00,150.00 Z" style="stroke: none; fill: #0284c7;"></path>
                                </svg>
                                <svg class="eff-card-wave-svg wave-back" viewBox="0 0 500 150" preserveAspectRatio="none">
                                    <path d="M0.00,49.98 C149.99,150.00 271.49,-49.98 500.00,49.98 L500.00,150.00 L0.00,150.00 Z" style="stroke: none; fill: #38bdf8;"></path>
                                </svg>
                                <div class="position-relative" style="z-index: 2;">
                                    <div class="fw-bold text-cyan">Liquid Wave UI</div>
                                    <small class="text-white-50">Sóng biển động</small>
                                </div>
                            </div>
                        </div>
                        <div class="effects-card-footer">
                            <span class="effects-card-name">Liquid Wave Background Card</span>
                            <div class="effects-card-actions">
                                <button type="button" class="effects-view-code-btn" data-target="demoCardWave" data-name="Thẻ Sóng Nước Chuyển Động" title="Xem chi tiết mã nguồn HTML & CSS">
                                    <i class="bi bi-code-slash"></i> Xem Code
                                </button>
                                <button type="button" class="effects-copy-btn" data-target="demoCardWave" data-name="Thẻ Sóng Nước Chuyển Động" title="Sao chép toàn bộ HTML & CSS">
                                    <i class="bi bi-clipboard-check"></i> Copy HTML+CSS
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="effects-item-card" style="grid-column: 1 / -1;">
                                        <div class="w-100 position-relative"
                                            style="height: 180px; border-radius: 12px; overflow: hidden; background: #0f172a;">
                                            <canvas id="effectsParticleCanvas"
                                                style="width: 100%; height: 100%; display: block;"></canvas>
                                            <div class="position-absolute top-50 start-50 translate-middle text-center text-white pointer-events-none"
                                                style="pointer-events: none;">
                                                <div class="fw-bold fs-5">Mạng Lưới Hạt Tương Tác Chuột (Constellation
                                                    Mesh)</div>
                                                <small class="text-white-50">Rê chuột vào khung để quan sát lực tương
                                                    tác vật lý giữa các hạt liên kết</small>
                                            </div>
                                        </div>
                                        <div class="effects-card-footer mt-3">
                                            <span class="effects-card-name">Interactive Floating Particles Mesh</span>
                                            <small class="text-muted fw-semibold">Xử lý Canvas 60fps hiệu năng
                                                cao</small>
                                        </div>
                                    </div>

                                </div>
                            </section>

                        </div>
                    </main>

                    
    <!-- Modal Xem & Tùy Chọn Mã Nguồn HTML + CSS (Code Inspector 2026) -->
    <div class="modal fade" id="effectsCodeModal" tabindex="-1" aria-labelledby="effectsCodeModalTitle" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="effectsCodeModalTitle">
                        <i class="bi bi-code-square"></i> Mã Nguồn Hiệu Ứng
                    </h5>
                    <button type="button" class="btn-close-modal" data-bs-dismiss="modal" aria-label="Đóng">
                        <i class="bi bi-x-lg"></i>
                    </button>
                </div>
                <div class="eff-modal-nav-bar">
                    <div class="eff-code-tabs">
                        <button type="button" class="eff-tab-btn active" data-tab="combined">
                            <i class="bi bi-file-earmark-code"></i> Trọn bộ (HTML &amp; CSS)
                        </button>
                        <button type="button" class="eff-tab-btn" data-tab="html">
                            <i class="bi bi-filetype-html"></i> HTML Thuần
                        </button>
                        <button type="button" class="eff-tab-btn" data-tab="css">
                            <i class="bi bi-filetype-css"></i> CSS Riêng biệt
                        </button>
                    </div>
                    <div class="eff-code-top-actions">
                        <button type="button" class="eff-btn-download-demo" id="effModalDownloadBtn" title="Tải file HTML chạy độc lập">
                            <i class="bi bi-download"></i> Tải Demo (.html)
                        </button>
                        <button type="button" class="eff-btn-copy-tab" id="effModalCopyBtn">
                            <i class="bi bi-clipboard"></i> Sao Chép Tab Hiện Tại
                        </button>
                    </div>
                </div>
                <div class="eff-code-editor-body">
                    <pre class="eff-code-pre"><code id="effModalCodeDisplay"></code></pre>
                </div>
                <div class="eff-code-info-bar">
                    <span><i class="bi bi-info-circle me-1"></i> Mã nguồn chuẩn hóa 100% độc lập, tích hợp sẵn vào dự án hoặc chạy ngay trên trình duyệt.</span>
                    <span class="badge-ready">READY TO RUN</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Floating Copy Toast Notification -->
                    <div id="effectsToast" class="eff-toast-toast">
                        <i class="bi bi-check-circle-fill text-success fs-5"></i>
                        <span class="eff-toast-msg">Đã sao chép mã nguồn vào Clipboard!</span>
                    </div>

                    <!-- Footer V2 -->
                    <jsp:include page="/views/layout/footer_v2.jsp" />

                    <!-- Bootstrap Bundle JS -->
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    <!-- 100% Core Effects JS Controller -->
                    <script src="${pageContext.request.contextPath}/assets/js/effects.js"></script>

                </body>

                </html>