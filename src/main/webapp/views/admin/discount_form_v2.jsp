<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty discount ? 'Cập Nhật' : 'Tạo'} Chương Trình Ưu Đãi - Badminton Shop Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-modern.css?v=20260923_v5">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css?v=20260924_v1">
    <style>
        :root {
            --ocean-blue: #0284c7;
            --ocean-glow: rgba(14, 165, 233, 0.22);
            --cyan-accent: #06b6d4;
            --flash-orange: #ea580c;
        }
        body {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            background: #060911;
            color: #f8fafc;
        }
        /* Program Switcher Tabs */
        .program-selector {
            background: #e2e8f0;
            border-radius: 1rem;
            padding: 6px;
            display: flex;
            gap: 6px;
            margin-bottom: 1.75rem;
        }
        .program-tab-btn {
            flex: 1;
            padding: 12px 18px;
            border-radius: 0.75rem;
            border: none;
            font-weight: 700;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            color: #64748b;
            background: transparent;
        }
        .program-tab-btn:hover {
            color: #0284c7;
            background: var(--ocean-glow);
            box-shadow: 0 4px 14px var(--ocean-glow);
        }
        .program-tab-btn.active-giamgia {
            background: rgba(15, 23, 42, 0.9);
            color: #0284c7;
            box-shadow: 0 4px 15px rgba(2, 132, 199, 0.15);
        }
        .program-tab-btn.active-flashsale {
            background: linear-gradient(135deg, #ea580c 0%, #dc2626 100%);
            color: #ffffff;
            box-shadow: 0 6px 20px rgba(234, 88, 12, 0.35);
        }

        /* Card styling */
        .glass-form-card {
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid #e2e8f0;
            border-radius: 1.25rem;
            box-shadow: 0 10px 30px -10px rgba(15, 23, 42, 0.06);
            transition: all 0.3s ease;
        }

        /* Time Picker Box */
        .time-picker-card {
            background: #060911;
            border: 1px solid #cbd5e1;
            border-radius: 1rem;
            padding: 1.25rem;
            margin-bottom: 1rem;
            position: relative;
        }
        .time-picker-card.start-box {
            border-left: 4px solid #0284c7;
        }
        .time-picker-card.end-box {
            border-left: 4px solid #dc2626;
        }

        /* Preset Chips */
        .preset-chip {
            padding: 4px 10px;
            font-size: 0.75rem;
            font-weight: 600;
            border-radius: 20px;
            border: 1px solid #cbd5e1;
            background: rgba(15, 23, 42, 0.9);
            color: #475569;
            cursor: pointer;
            transition: all 0.2s;
        }
        .preset-chip:hover {
            border-color: #0284c7;
            color: #0284c7;
            background: var(--ocean-glow);
        }

        /* Live Countdown Preview */
        .live-preview-box {
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
            border-radius: 1rem;
            padding: 1.25rem;
            color: #ffffff;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 1.5rem;
        }
        .preview-timer-digits {
            font-family: 'JetBrains Mono', monospace;
            font-size: 1.8rem;
            font-weight: 700;
            color: #38bdf8;
            letter-spacing: 2px;
            text-shadow: 0 0 12px rgba(56, 189, 248, 0.6);
        }
        .ocean-hover-glow {
            transition: all 0.25s ease;
        }
        .ocean-hover-glow:hover {
            border-color: #38bdf8 !important;
            box-shadow: 0 0 15px var(--ocean-glow) !important;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
<div class="admin-shell">
    <!-- Sidebar Admin -->
    <jsp:include page="/views/layout/sidebar_admin_v2.jsp" />

    <div class="admin-main-wrap">
        <!-- Header Admin -->
        <jsp:include page="/views/layout/admin_header_v2.jsp" />

        <main class="admin-main-content">
        <!-- Top Bar / Hero VIP PRO 2026 -->
        <div class="admin-page-hero d-flex justify-content-between align-items-center mb-4">
            <div>
                <a href="${pageContext.request.contextPath}/admin/discounts" class="text-decoration-none text-muted small fw-bold d-inline-flex align-items-center gap-1 mb-1 ocean-hover-glow px-2 py-1 rounded">
                    <i class="bi bi-arrow-left"></i> Quay lại danh sách
                </a>
                <h2 class="hero-title mb-1 d-flex align-items-center gap-2">
                    <span class="hero-icon-ambient"><i class="bi bi-ticket-perforated-fill text-warning"></i></span>
                    <c:choose>
                        <c:when test="${not empty discount}">
                            ${discount.flashSale ? '⚡ Cập Nhật Flash Sale' : '💰 Cập Nhật Mã Giảm Giá'} #${discount.maGiamGia}
                        </c:when>
                        <c:otherwise>Tạo Chương Trình Ưu Đãi Mới</c:otherwise>
                    </c:choose>
                </h2>
                <p class="hero-desc mb-0">Cấu hình tham số khuyến mãi, chiết khấu và sự kiện Flash Sale đếm ngược thời gian thực</p>
            </div>
            <div class="d-flex align-items-center gap-2">
                <span class="system-status-beacon">
                    <span class="system-status-dot"></span>
                    PROMO ENGINE READY
                </span>
                <span class="badge-hologram-vip">
                    <i class="bi bi-shield-check me-1"></i> VIP PRO 2026
                </span>
            </div>
        </div>

        <div class="glass-form-card admin-glass-card admin-form-card border-beam-pro p-4">
            <!-- Tabs chọn loại chương trình -->
            <div class="program-selector">
                <button type="button" class="program-tab-btn" id="tabGiamGia" onclick="switchProgram('GIAM_GIA')">
                    <i class="bi bi-tag-fill fs-5"></i>
                    <span>💰 1. MÃ GIẢM GIÁ</span>
                </button>
                <button type="button" class="program-tab-btn" id="tabFlashSale" onclick="switchProgram('FLASH_SALE')">
                    <i class="bi bi-lightning-charge-fill fs-5"></i>
                    <span>⚡ 2. FLASH SALE ĐẾM NGƯỢC</span>
                </button>
            </div>

            <!-- Form Chính -->
            <form action="${pageContext.request.contextPath}/admin/discounts/${not empty discount ? 'edit' : 'add'}" method="POST" id="discountForm" onsubmit="return validateFormSubmit()">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <input type="hidden" name="programType" id="programTypeInput" value="${discount != null && discount.flashSale ? 'FLASH_SALE' : 'GIAM_GIA'}">
                <c:if test="${not empty discount}">
                    <input type="hidden" name="maGiamGia" value="${discount.maGiamGia}">
                </c:if>

                <!-- KHỐI 1: THÔNG TIN MÃ VÀ CHIẾT KHẤU CHUNG -->
                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <label for="maCode" class="form-label fw-bold text-slate-700">Mã Code <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text  text-primary font-monospace fw-bold"><i class="bi bi-qr-code"></i></span>
                            <input type="text" class="form-control font-monospace text-uppercase fw-bold ocean-hover-glow" id="maCode" name="maCode" 
                                   value="${discount.maCode}" required placeholder="VD: FLASHSALE50, TET2026" maxlength="50">
                        </div>
                        <div class="form-text small text-muted">Mã khách hàng sẽ nhập khi thanh toán.</div>
                    </div>

                    <div class="col-md-6">
                        <label for="soLuongDung" class="form-label fw-bold text-slate-700">Số Lượng Lượt Dùng <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text "><i class="bi bi-people-fill text-muted"></i></span>
                            <input type="number" class="form-control fw-bold ocean-hover-glow" id="soLuongDung" name="soLuongDung" 
                                   value="${discount != null ? discount.soLuongDung : 100}" required min="1" max="999999">
                        </div>
                        <div class="form-text small text-muted">Hệ thống sẽ trừ tự động khi có khách đặt thành công.</div>
                    </div>
                </div>

                <div class="row g-3 mb-4">
                    <div class="col-md-6">
                        <label for="loaiGiamGia" class="form-label fw-bold text-slate-700">Hình Thức Chiết Khấu</label>
                        <select class="form-select fw-semibold ocean-hover-glow" id="loaiGiamGia" name="loaiGiamGia" required onchange="handleDiscountTypeChange()">
                            <option value="0" ${discount != null && discount.loaiGiamGia == 0 ? 'selected' : ''}>💵 Giảm theo Số Tiền Cố Định (đồng)</option>
                            <option value="1" ${discount != null && discount.loaiGiamGia == 1 ? 'selected' : ''}>📈 Giảm theo Phần Trăm (%)</option>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label for="giaTriGiam" class="form-label fw-bold text-slate-700" id="giaTriGiamLabel">Giá Trị Giảm</label>
                        <div class="input-group">
                            <input type="number" class="form-control fw-bold fs-5 ocean-hover-glow" id="giaTriGiam" name="giaTriGiam" 
                                   value="<fmt:formatNumber value='${discount.giaTriGiam}' pattern='#' />" required min="1">
                            <span class="input-group-text  fw-bold text-danger" id="unitBadge">đồng</span>
                        </div>
                    </div>
                </div>

                <!-- ==============================================
                     KHỐI 2A: GIAO DIỆN MÃ GIẢM GIÁ TRUYỀN THỐNG
                     ============================================== -->
                <div id="sectionGiamGia" style="display: none;">
                    <div class="time-picker-card start-box">
                        <h6 class="fw-bold text-primary mb-2"><i class="bi bi-calendar-event me-2"></i>Thời Hạn Áp Dụng Mã Giảm Giá</h6>
                        <label for="ngayHetHan" class="form-label text-muted small fw-semibold">Ngày & Giờ Hết Hạn</label>
                        <fmt:formatDate value="${discount.ngayHetHan}" pattern="yyyy-MM-dd'T'HH:mm" var="formattedLegacyDate"/>
                        <input type="datetime-local" class="form-control ocean-hover-glow" id="ngayHetHan" name="ngayHetHan" 
                               value="${formattedLegacyDate}">
                        <div class="form-text small text-muted mt-2">Giữ nguyên cơ chế giảm giá tiêu chuẩn: mã có hiệu lực ngay và hết hạn theo thời điểm trên.</div>
                    </div>
                </div>

                <!-- ==============================================
                     KHỐI 2B: GIAO DIỆN FLASH SALE ĐẾM NGƯỢC VIP PRO 2026
                     ============================================== -->
                <div id="sectionFlashSale" style="display: none;">
                    
                    <!-- Box Bắt Đầu -->
                    <div class="time-picker-card start-box">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <h6 class="fw-bold text-primary mb-0 d-flex align-items-center gap-2">
                                <i class="bi bi-play-circle-fill fs-5"></i> 1. Thời Gian Bắt Đầu Flash Sale
                            </h6>
                            <div class="d-flex gap-1">
                                <span class="preset-chip" onclick="setStartTimePreset('NOW')">Bắt đầu ngay</span>
                                <span class="preset-chip" onclick="setStartTimePreset('PLUS_1H')">+1 Giờ</span>
                                <span class="preset-chip" onclick="setStartTimePreset('TOMORROW_08')">8h Sáng Mai</span>
                            </div>
                        </div>

                        <div class="row g-2 align-items-center">
                            <div class="col-md-5">
                                <label class="small text-muted fw-semibold">Chọn Ngày Bắt Đầu</label>
                                <input type="date" class="form-control fw-bold ocean-hover-glow" id="fsStartDate" name="startDate">
                            </div>
                            <div class="col-md-3 col-6">
                                <label class="small text-muted fw-semibold">Giờ (00–23)</label>
                                <select class="form-select fw-bold font-monospace ocean-hover-glow" id="fsStartHour" name="startHour">
                                    <c:forEach var="h" begin="0" end="23">
                                        <option value="${h}">${h < 10 ? '0' : ''}${h} : 00</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4 col-6">
                                <label class="small text-muted fw-semibold">Phút (00–59)</label>
                                <select class="form-select fw-bold font-monospace ocean-hover-glow" id="fsStartMinute" name="startMinute">
                                    <c:forEach var="m" begin="0" end="59">
                                        <option value="${m}">${m < 10 ? '0' : ''}${m} phút</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Box Kết Thúc -->
                    <div class="time-picker-card end-box">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <h6 class="fw-bold text-danger mb-0 d-flex align-items-center gap-2">
                                <i class="bi bi-stop-circle-fill fs-5"></i> 2. Thời Gian Kết Thúc Flash Sale
                            </h6>
                            <div class="d-flex gap-1 flex-wrap">
                                <span class="preset-chip" onclick="setDurationPreset(1)">+1 Giờ</span>
                                <span class="preset-chip" onclick="setDurationPreset(2)">+2 Giờ</span>
                                <span class="preset-chip" onclick="setDurationPreset(6)">+6 Giờ</span>
                                <span class="preset-chip" onclick="setDurationPreset(24)">+24 Giờ</span>
                                <span class="preset-chip" onclick="setDurationPreset(72)">+3 Ngày</span>
                            </div>
                        </div>

                        <div class="row g-2 align-items-center">
                            <div class="col-md-5">
                                <label class="small text-muted fw-semibold">Chọn Ngày Kết Thúc</label>
                                <input type="date" class="form-control fw-bold ocean-hover-glow" id="fsEndDate" name="endDate">
                            </div>
                            <div class="col-md-3 col-6">
                                <label class="small text-muted fw-semibold">Giờ (00–23)</label>
                                <select class="form-select fw-bold font-monospace ocean-hover-glow" id="fsEndHour" name="endHour">
                                    <c:forEach var="h" begin="0" end="23">
                                        <option value="${h}">${h < 10 ? '0' : ''}${h} : 00</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4 col-6">
                                <label class="small text-muted fw-semibold">Phút (00–59)</label>
                                <select class="form-select fw-bold font-monospace ocean-hover-glow" id="fsEndMinute" name="endMinute">
                                    <c:forEach var="m" begin="0" end="59">
                                        <option value="${m}">${m < 10 ? '0' : ''}${m} phút</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Live Countdown & Status Preview Box -->
                    <div class="live-preview-box">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="small text-white-50 text-uppercase fw-bold">
                                <i class="bi bi-broadcast me-1 text-danger"></i> Live Preview Countdown (Mô phỏng thời gian thực)
                            </span>
                            <span id="previewStatusBadge" class="badge bg-secondary px-3 py-1 rounded-pill fw-bold">Đang tính...</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between flex-wrap gap-2">
                            <div>
                                <div class="small text-white-50">Đồng hồ đếm ngược:</div>
                                <div class="preview-timer-digits" id="previewTimerDisplay">00 : 00 : 00</div>
                            </div>
                            <div class="text-end">
                                <div class="small text-white-50" id="previewHelperText">Hiệu lực khi khách hàng săn deal</div>
                                <div class="small text-warning fw-semibold" id="validationWarningMsg"></div>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- Nút Submit -->
                <div class="mt-4 pt-2">
                    <button type="submit" id="btnSubmitForm" class="btn btn-primary btn-lg w-100 fw-bold py-3 shadow-lg d-flex align-items-center justify-content-center gap-2">
                        <i class="bi bi-check2-circle fs-4"></i>
                        <span id="btnSubmitText">Lưu Chương Trình</span>
                    </button>
                </div>
            </form>
            </div>
        </main>
        <jsp:include page="/views/layout/footer_v2.jsp" />
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Khởi tạo trạng thái ban đầu
        let currentProgram = "${discount != null && discount.flashSale ? 'FLASH_SALE' : 'GIAM_GIA'}";

        function switchProgram(type) {
            currentProgram = type;
            document.getElementById('programTypeInput').value = type;

            const tabGiamGia = document.getElementById('tabGiamGia');
            const tabFlashSale = document.getElementById('tabFlashSale');
            const secGiamGia = document.getElementById('sectionGiamGia');
            const secFlashSale = document.getElementById('sectionFlashSale');
            const btnSubmit = document.getElementById('btnSubmitForm');
            const btnText = document.getElementById('btnSubmitText');

            if (type === 'FLASH_SALE') {
                tabFlashSale.className = 'program-tab-btn active-flashsale';
                tabGiamGia.className = 'program-tab-btn';
                secFlashSale.style.display = 'block';
                secGiamGia.style.display = 'none';
                btnSubmit.className = 'btn btn-danger btn-lg w-100 fw-bold py-3 shadow-lg d-flex align-items-center justify-content-center gap-2';
                btnText.innerText = "⚡ Lưu & Kích Hoạt Flash Sale";
                document.getElementById('ngayHetHan').removeAttribute('required');
                updatePreviewCountdown();
            } else {
                tabGiamGia.className = 'program-tab-btn active-giamgia';
                tabFlashSale.className = 'program-tab-btn';
                secGiamGia.style.display = 'block';
                secFlashSale.style.display = 'none';
                btnSubmit.className = 'btn btn-primary btn-lg w-100 fw-bold py-3 shadow-lg d-flex align-items-center justify-content-center gap-2';
                btnText.innerText = "💰 Lưu Mã Giảm Giá";
                document.getElementById('ngayHetHan').setAttribute('required', 'required');
            }
        }

        function handleDiscountTypeChange() {
            const loai = document.getElementById('loaiGiamGia').value;
            const badge = document.getElementById('unitBadge');
            const label = document.getElementById('giaTriGiamLabel');
            const input = document.getElementById('giaTriGiam');
            if (loai === '1') {
                badge.innerText = '%';
                label.innerText = 'Phần Trăm Giảm (%)';
                input.max = 100;
            } else {
                badge.innerText = 'đồng';
                label.innerText = 'Số Tiền Giảm (đồng)';
                input.removeAttribute('max');
            }
        }

        // Helpers format 2 chữ số
        const pad2 = n => String(n).padStart(2, '0');
        const formatDateForInput = d => `\${d.getFullYear()}-\${pad2(d.getMonth() + 1)}-\${pad2(d.getDate())}`;

        // Thiết lập preset Bắt đầu
        function setStartTimePreset(type) {
            const now = new Date();
            let target = new Date(now);
            if (type === 'PLUS_1H') {
                target.setHours(target.getHours() + 1);
            } else if (type === 'TOMORROW_08') {
                target.setDate(target.getDate() + 1);
                target.setHours(8, 0, 0, 0);
            }
            document.getElementById('fsStartDate').value = formatDateForInput(target);
            document.getElementById('fsStartHour').value = target.getHours();
            document.getElementById('fsStartMinute').value = target.getMinutes();
            updatePreviewCountdown();
        }

        // Thiết lập preset Thời lượng kết thúc (tính từ thời điểm bắt đầu)
        function setDurationPreset(hoursAdd) {
            const sDate = document.getElementById('fsStartDate').value;
            const sHour = parseInt(document.getElementById('fsStartHour').value) || 0;
            const sMin = parseInt(document.getElementById('fsStartMinute').value) || 0;
            if (!sDate) {
                if (window.showToast) {
                    window.showToast("Vui lòng chọn ngày bắt đầu trước!", "warning");
                }
                return;
            }
            const [y, m, d] = sDate.split('-').map(Number);
            const startD = new Date(y, m - 1, d, sHour, sMin, 0);
            const endD = new Date(startD.getTime() + hoursAdd * 3600 * 1000);

            document.getElementById('fsEndDate').value = formatDateForInput(endD);
            document.getElementById('fsEndHour').value = endD.getHours();
            document.getElementById('fsEndMinute').value = endD.getMinutes();
            updatePreviewCountdown();
        }

        // Tính toán & hiển thị Countdown Live Preview
        function calculateFlashDates() {
            const sDate = document.getElementById('fsStartDate').value;
            const sHour = parseInt(document.getElementById('fsStartHour').value) || 0;
            const sMin = parseInt(document.getElementById('fsStartMinute').value) || 0;

            const eDate = document.getElementById('fsEndDate').value;
            const eHour = parseInt(document.getElementById('fsEndHour').value) || 0;
            const eMin = parseInt(document.getElementById('fsEndMinute').value) || 0;

            if (!sDate || !eDate) return null;
            const [sy, sm, sd] = sDate.split('-').map(Number);
            const start = new Date(sy, sm - 1, sd, sHour, sMin, 0);

            const [ey, em, ed] = eDate.split('-').map(Number);
            const end = new Date(ey, em - 1, ed, eHour, eMin, 0);

            return { start, end };
        }

        function updatePreviewCountdown() {
            if (currentProgram !== 'FLASH_SALE') return;
            const dates = calculateFlashDates();
            const timerDisplay = document.getElementById('previewTimerDisplay');
            const badge = document.getElementById('previewStatusBadge');
            const warn = document.getElementById('validationWarningMsg');
            const btn = document.getElementById('btnSubmitForm');

            if (!dates) {
                timerDisplay.innerText = "-- : -- : --";
                badge.className = "badge bg-secondary px-3 py-1 rounded-pill";
                badge.innerText = "Chưa đủ thông tin ngày giờ";
                warn.innerText = "";
                btn.disabled = false;
                return;
            }

            const now = new Date();
            // Chặn: Thời gian kết thúc phải sau thời gian bắt đầu
            if (dates.end <= dates.start) {
                timerDisplay.innerText = "00 : 00 : 00";
                badge.className = "badge bg-danger px-3 py-1 rounded-pill";
                badge.innerText = "⚠️ LỖI THỜI GIAN";
                warn.innerText = "Thời gian kết thúc phải sau thời gian bắt đầu!";
                btn.disabled = true;
                return;
            }

            warn.innerText = "";
            btn.disabled = false;

            if (now < dates.start) {
                // Chưa bắt đầu
                badge.className = "badge bg-warning text-dark px-3 py-1 rounded-pill fw-bold";
                badge.innerText = "🕒 Chưa bắt đầu (Sắp diễn ra)";
                const diff = Math.floor((dates.start - now) / 1000);
                timerDisplay.innerText = formatDuration(diff);
                document.getElementById('previewHelperText').innerText = "Đếm ngược đến lúc MỞ BÁN Flash Sale:";
            } else if (now >= dates.start && now < dates.end) {
                // Đang diễn ra
                badge.className = "badge bg-success px-3 py-1 rounded-pill fw-bold";
                badge.innerText = "⚡ Đang diễn ra";
                const diff = Math.floor((dates.end - now) / 1000);
                timerDisplay.innerText = formatDuration(diff);
                document.getElementById('previewHelperText').innerText = "Đếm ngược đến lúc KẾT THÚC Flash Sale:";
            } else {
                // Đã kết thúc
                badge.className = "badge bg-dark text-white-50 px-3 py-1 rounded-pill";
                badge.innerText = "❌ Đã kết thúc";
                timerDisplay.innerText = "00 : 00 : 00";
                document.getElementById('previewHelperText').innerText = "Flash Sale đã hết hiệu lực.";
            }
        }

        function formatDuration(totalSec) {
            if (totalSec < 0) totalSec = 0;
            const h = Math.floor(totalSec / 3600);
            const m = Math.floor((totalSec % 3600) / 60);
            const s = totalSec % 60;
            return `\${pad2(h)} : \${pad2(m)} : \${pad2(s)}`;
        }

        // Validate Form Submit
        function validateFormSubmit() {
            if (currentProgram === 'FLASH_SALE') {
                const dates = calculateFlashDates();
                if (!dates) {
                    if (window.showToast) {
                        window.showToast("Vui lòng chọn đầy đủ ngày, giờ, phút cho Flash Sale!", "warning");
                    }
                    return false;
                }
                if (dates.end <= dates.start) {
                    if (window.showToast) {
                        window.showToast("Lỗi: Thời gian kết thúc Flash Sale phải sau thời gian bắt đầu!", "error");
                    }
                    return false;
                }
            }
            return true;
        }

        // Khởi tạo mặc định khi load trang
        document.addEventListener('DOMContentLoaded', () => {
            handleDiscountTypeChange();

            // Gắn event listener cập nhật preview ngay khi người dùng chọn bất kỳ select / input nào
            ['fsStartDate', 'fsStartHour', 'fsStartMinute', 'fsEndDate', 'fsEndHour', 'fsEndMinute'].forEach(id => {
                const el = document.getElementById(id);
                if (el) {
                    el.addEventListener('change', updatePreviewCountdown);
                    el.addEventListener('input', updatePreviewCountdown);
                }
            });

            // Set giá trị mặc định cho Flash Sale nếu đang tạo mới hoặc chỉnh sửa
            const now = new Date();
            if (!document.getElementById('fsStartDate').value) {
                document.getElementById('fsStartDate').value = formatDateForInput(now);
                document.getElementById('fsStartHour').value = now.getHours();
                document.getElementById('fsStartMinute').value = now.getMinutes();

                // Mặc định kết thúc sau 2 giờ
                const endDefault = new Date(now.getTime() + 2 * 3600 * 1000);
                document.getElementById('fsEndDate').value = formatDateForInput(endDefault);
                document.getElementById('fsEndHour').value = endDefault.getHours();
                document.getElementById('fsEndMinute').value = endDefault.getMinutes();
            }

            switchProgram(currentProgram);
            setInterval(updatePreviewCountdown, 1000);
        });
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/animations.js?v=20260924_v1"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
