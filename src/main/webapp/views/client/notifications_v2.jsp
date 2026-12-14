<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Trung Tâm Thông Báo - BADMINTON SHOP</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Ctext y='.9em' font-size='90'%3E%F0%9F%94%94%3C/text%3E%3C/svg%3E" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/components.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css" />
    <style>
        :root {
            --primary: #059669;
            --primary-dark: #0f172a;
            --surface: #ffffff;
            --bg-body: #f8fafc;
            --border: #e2e8f0;
            --text-main: #0f172a;
            --text-muted: #64748b;
        }

        body {
            background-color: var(--bg-body);
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            color: var(--text-main);
        }

        .heading-font {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
        }

        /* Gmail-style Inbox Card */
        .inbox-card {
            background: var(--surface);
            border-radius: 20px;
            box-shadow: 0 15px 35px -10px rgba(15, 23, 42, 0.07), 0 0 0 1px rgba(255, 255, 255, 0.8) inset;
            border: 1px solid var(--border);
            overflow: hidden;
        }

        .inbox-toolbar {
            padding: 14px 20px;
            background: rgba(15, 23, 42, 0.95);
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
        }

        /* Gmail-style Horizontal Single Row */
        .mail-row {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            border-bottom: 1px solid #f1f5f9;
            background-color: rgba(15, 23, 42, 0.95);
            cursor: pointer;
            transition: all 0.18s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
            text-decoration: none !important;
            color: inherit;
        }

        .mail-row:last-child {
            border-bottom: none;
        }

        .mail-row:hover {
            background-color: #060911;
            box-shadow: inset 3px 0 0 var(--primary);
        }

        .mail-row.unread {
            background-color: #ecfdf5;
            font-weight: 600;
        }

        .mail-row.unread:hover {
            background-color: #d1fae5;
        }

        /* Status Dot Indicator */
        .mail-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #cbd5e1;
            flex-shrink: 0;
            margin-right: 12px;
            transition: transform 0.2s ease;
        }

        .mail-row.unread .mail-dot {
            background-color: #059669;
            box-shadow: 0 0 8px rgba(5, 150, 105, 0.6);
            transform: scale(1.2);
        }

        /* Category Badge */
        .mail-badge {
            font-size: 0.72rem;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 20px;
            flex-shrink: 0;
            width: 90px;
            text-align: center;
            margin-right: 14px;
        }

        .badge-invoice {
            background-color: #ecfdf5;
            color: #059669;
            border: 1px solid #a7f3d0;
        }

        .badge-order {
            background-color: #e0f2fe;
            color: #0284c7;
            border: 1px solid #bae6fd;
        }

        .badge-payment {
            background-color: #dcfce7;
            color: #16a34a;
            border: 1px solid #bbf7d0;
        }

        .badge-promotion {
            background-color: #fef3c7;
            color: #d97706;
            border: 1px solid #fde68a;
        }

        .badge-system {
            background-color: #0b1329;
            color: #64748b;
            border: 1px solid #e2e8f0;
        }

        /* Subject & Snippet (Horizontal 1 line ellipsis) */
        .mail-content {
            flex-grow: 1;
            min-width: 0;
            display: flex;
            align-items: center;
            gap: 8px;
            overflow: hidden;
            white-space: nowrap;
        }

        .mail-subject {
            color: #0f172a;
            font-size: 0.9rem;
            flex-shrink: 0;
            max-width: 280px;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .mail-row.unread .mail-subject {
            font-weight: 700;
            color: #0f172a;
        }

        .mail-snippet {
            color: #64748b;
            font-size: 0.85rem;
            font-weight: 400;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            flex-grow: 1;
        }

        /* Hover Actions & Date */
        .mail-actions {
            display: none;
            align-items: center;
            gap: 6px;
            flex-shrink: 0;
            margin-left: 12px;
        }

        .mail-row:hover .mail-actions {
            display: flex;
        }

        .mail-date {
            font-size: 0.78rem;
            color: #94a3b8;
            flex-shrink: 0;
            min-width: 85px;
            text-align: right;
            margin-left: 14px;
        }

        .mail-row:hover .mail-date {
            display: none;
        }

        .mail-action-btn {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            width: 32px;
            height: 32px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #64748b;
            font-size: 0.85rem;
            transition: all 0.15s ease;
        }

        .mail-action-btn:hover {
            background: #0b1329;
            color: #0f172a;
            border-color: #cbd5e1;
        }

        .mail-action-btn.btn-delete:hover {
            background: #fee2e2;
            color: #ef4444;
            border-color: #fca5a5;
        }

        @media (max-width: 576px) {
            .mail-row {
                flex-wrap: wrap;
                padding: 10px 14px;
                gap: 6px;
            }
            .mail-badge {
                width: auto;
                padding: 2px 8px;
                margin-right: 6px;
            }
            .mail-content {
                width: 100%;
                order: 3;
                margin-top: 4px;
            }
            .mail-date {
                min-width: auto;
                margin-left: auto;
            }
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px py-5">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb bg-transparent p-0 mb-0">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted">Trang chủ</a></li>
                <li class="breadcrumb-item active text-primary fw-semibold" aria-current="page">Hộp thư thông báo</li>
            </ol>
        </nav>

        <!-- Page Header -->
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
            <div>
                <h2 class="heading-font fw-bold mb-1 text-dark">
                    <i class="bi bi-inbox-fill text-primary me-2"></i>Hộp Thư Thông Báo
                </h2>
                <p class="text-muted mb-0 small">Theo dõi hóa đơn điện tử, trạng thái đơn hàng và các cập nhật chính sách hệ thống.</p>
            </div>
            <div class="d-flex gap-2 align-items-center">
                <c:if test="${unreadCount > 0}">
                    <form action="${pageContext.request.contextPath}/notifications" method="POST" class="d-inline">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                        <input type="hidden" name="action" value="read-all" />
                        <button type="submit" class="btn btn-outline-primary rounded-pill btn-sm px-3 shadow-sm fw-semibold">
                            <i class="bi bi-check2-all me-1"></i>Đánh dấu tất cả đã đọc
                        </button>
                    </form>
                </c:if>
            </div>
        </div>

        <!-- Inbox Container -->
        <div class="inbox-card">
            <!-- Toolbar -->
            <div class="inbox-toolbar">
                <div class="d-flex align-items-center gap-2">
                    <span class="heading-font fw-bold text-dark fs-6">
                        <i class="bi bi-envelope-paper text-primary me-1"></i> Tất cả thông báo
                    </span>
                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill px-2.5 py-1">
                        ${unreadCount} chưa đọc / ${fn:length(notifications)} tin
                    </span>
                </div>
                <div class="text-muted small">
                    Nhấp vào dòng thông báo để xem chi tiết hoặc hóa đơn tương ứng
                </div>
            </div>

            <!-- Message List -->
            <c:choose>
                <c:when test="${empty notifications}">
                    <div class="text-center py-5">
                        <i class="bi bi-inbox text-muted" style="font-size: 3.5rem; opacity: 0.4;"></i>
                        <h5 class="heading-font fw-bold text-dark mt-3">Hộp thư trống!</h5>
                        <p class="text-muted small">Bạn hiện tại chưa có thông báo nào từ hệ thống BADMINTON SHOP.</p>
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-primary rounded-pill px-4 mt-2 fw-semibold">
                            <i class="bi bi-bag-plus me-1"></i> Khám Phá Sản Phẩm
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="mail-list">
                        <c:forEach var="tb" items="${notifications}">
                            <div class="mail-row ${!tb.daDoc ? 'unread' : ''}" 
                                 data-link="${fn:escapeXml(tb.lienKet)}"
                                 onclick="handleRowClick(event, this)">
                                
                                <!-- Dot -->
                                <span class="mail-dot" title="${!tb.daDoc ? 'Chưa đọc' : 'Đã đọc'}"></span>

                                <!-- Badge -->
                                <span class="mail-badge ${tb.loaiThongBao == 'INVOICE' ? 'badge-invoice' : (tb.loaiThongBao == 'PAYMENT' ? 'badge-payment' : (tb.loaiThongBao == 'PROMOTION' ? 'badge-promotion' : (tb.loaiThongBao == 'SYSTEM' ? 'badge-system' : 'badge-order')))}">
                                    <c:choose>
                                        <c:when test="${tb.loaiThongBao == 'INVOICE'}"><i class="bi bi-receipt me-1"></i>Hóa đơn</c:when>
                                        <c:when test="${tb.loaiThongBao == 'PAYMENT'}"><i class="bi bi-credit-card me-1"></i>Thanh toán</c:when>
                                        <c:when test="${tb.loaiThongBao == 'PROMOTION'}"><i class="bi bi-tag me-1"></i>Ưu đãi</c:when>
                                        <c:when test="${tb.loaiThongBao == 'SYSTEM'}"><i class="bi bi-info-circle me-1"></i>Hệ thống</c:when>
                                        <c:otherwise><i class="bi bi-box-seam me-1"></i>Đơn hàng</c:otherwise>
                                    </c:choose>
                                </span>

                                <!-- Content: Subject + 1-Line Snippet -->
                                <div class="mail-content">
                                    <span class="mail-subject">${fn:escapeXml(tb.tieuDe)}</span>
                                    <span class="mail-snippet">— ${fn:escapeXml(tb.noiDung)}</span>
                                </div>

                                <!-- Date (Hidden on Hover) -->
                                <div class="mail-date">
                                    <fmt:formatDate value="${tb.ngayTao}" pattern="dd/MM HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                </div>

                                <!-- Hover Action Buttons (Visible on Hover) -->
                                <div class="mail-actions" onclick="event.stopPropagation();">
                                    <button type="button" class="mail-action-btn" title="Xem chi tiết nội dung" 
                                            onclick="showMailDetail(this)"
                                            data-title="${fn:escapeXml(tb.tieuDe)}"
                                            data-content="${fn:escapeXml(tb.noiDung)}"
                                            data-link="${fn:escapeXml(tb.lienKet)}">
                                        <i class="bi bi-eye"></i>
                                    </button>
                                    <c:if test="${not empty tb.lienKet}">
                                        <a href="${fn:escapeXml(tb.lienKet)}" class="mail-action-btn text-decoration-none" title="Mở liên kết trực tiếp">
                                            <i class="bi bi-box-arrow-up-right"></i>
                                        </a>
                                    </c:if>
                                    <c:if test="${!tb.daDoc}">
                                        <form action="${pageContext.request.contextPath}/notifications" method="POST" class="d-inline m-0">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                            <input type="hidden" name="action" value="read" />
                                            <input type="hidden" name="id" value="${tb.maThongBao}" />
                                            <button type="submit" class="mail-action-btn" title="Đánh dấu đã đọc">
                                                <i class="bi bi-check2"></i>
                                            </button>
                                        </form>
                                    </c:if>
                                    <form action="${pageContext.request.contextPath}/notifications" method="POST" class="d-inline m-0">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                        <input type="hidden" name="action" value="delete" />
                                        <input type="hidden" name="id" value="${tb.maThongBao}" />
                                        <button type="submit" class="mail-action-btn btn-delete" title="Xóa thông báo" data-confirm="Bạn có chắc muốn xóa thông báo này?">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </form>
                                </div>

                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- MODAL CHI TIẾT THƯ THÔNG BÁO / HÓA ĐƠN ĐIỆN TỬ -->
    <div class="modal fade" id="mailModal" tabindex="-1" aria-labelledby="mailModalTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header px-4 py-3 bg-dark text-white rounded-top-4 border-bottom">
                    <div class="d-flex align-items-center gap-2">
                        <i class="bi bi-envelope-paper-fill text-warning fs-4"></i>
                        <h5 class="modal-title fw-bold font-tech mb-0" id="mailModalTitle">Chi Tiết Thông Báo</h5>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="p-3 bg-dark text-white border border-secondary border-opacity-25 rounded-4 border mb-4">
                        <div id="mailModalContent" style="white-space: pre-wrap; font-family: inherit; font-size: 0.95rem; line-height: 1.7; margin-bottom: 0; color: #0f172a;"></div>
                    </div>
                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                        <div class="small text-muted">
                            <i class="bi bi-shield-check text-success me-1"></i>Hệ thống phát hành hóa đơn điện tử BADMINTON SHOP
                        </div>
                        <div class="d-flex gap-2 flex-wrap">
                            <a id="mailPdfBtn" href="#" class="btn btn-danger rounded-pill px-4 fw-bold font-tech shadow-sm" style="display: none;">
                                <i class="bi bi-file-earmark-pdf-fill me-1.5"></i> Tải File Hóa Đơn (PDF)
                            </a>
                            <a id="mailPortalBtn" href="#" class="btn btn-primary rounded-pill px-4 fw-bold font-tech" style="display: none;">
                                <i class="bi bi-box-arrow-up-right me-1.5"></i> Mở Trang Tra Cứu
                            </a>
                            <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function handleRowClick(e, rowEl) {
            // Do not navigate if clicking inside form, button or action links
            if (e.target.closest('button') || e.target.closest('a') || e.target.closest('form')) {
                return;
            }
            const link = rowEl ? (rowEl.getAttribute('data-link') || '') : '';
            if (link && link.trim() !== '') {
                window.location.href = link;
            }
        }

        function formatMailContent(rawContent) {
            if (!rawContent) return { html: '', pdfUrl: '', portalUrl: '', orderUrl: '' };

            let pdfUrl = '';
            let portalUrl = '';
            let orderUrl = '';

            // Match Markdown link: [Click tại đây để tải PDF về máy] (url)
            const mdPdfMatch = rawContent.match(/\[Click[^\]]*\]\s*\(([^)]+)\)/i);
            if (mdPdfMatch && mdPdfMatch[1]) {
                pdfUrl = mdPdfMatch[1].trim();
            } else {
                const rawPdfMatch = rawContent.match(/(?:tải hóa đơn PDF:?\s*)(\/[^\s\n]+)/i);
                if (rawPdfMatch && rawPdfMatch[1]) {
                    pdfUrl = rawPdfMatch[1].trim();
                }
            }

            // Match Portal URL
            const portalMatch = rawContent.match(/(\/[^\s\n]*\/invoice\/lookup[^\s\n]*)/i) || rawContent.match(/(?:portal tra cứu hóa đơn:?\s*)(\/[^\s\n]+)/i);
            if (portalMatch && portalMatch[1]) {
                portalUrl = portalMatch[1].trim();
            }

            // Match Order Detail URL
            const orderMatch = rawContent.match(/(\/[^\s\n]*\/order-detail[^\s\n]*)/i) || rawContent.match(/(?:Xem đơn hàng:?\s*)(\/[^\s\n]+)/i);
            if (orderMatch && orderMatch[1]) {
                orderUrl = orderMatch[1].trim();
            }

            // Ensure autoprint=true on pdfUrl so clicking it immediately opens print / Save as PDF
            if (pdfUrl && !pdfUrl.includes('autoprint=')) {
                pdfUrl += (pdfUrl.includes('?') ? '&' : '?') + 'autoprint=true';
            }

            // Clean lines from text
            let cleanText = rawContent;
            // Remove markdown pdf line
            cleanText = cleanText.replace(/^[ \t]*-?[ \t]*Để tải hóa đơn PDF:[^\n]*\n?/gim, '');
            // Remove standalone [Click tại đây để tải PDF về máy] (...) line
            cleanText = cleanText.replace(/\[Click[^\]]*\]\s*\([^)]*\)\s*\n?/gi, '');
            // Remove xem đơn hàng line
            cleanText = cleanText.replace(/^[ \t]*-?[ \t]*Xem đơn hàng:[^\n]*\n?/gim, '');
            // Remove raw portal URL line from body text to avoid ugly long string
            cleanText = cleanText.replace(/(?:vui lòng truy cập địa chỉ trang portal tra cứu hóa đơn:?)\s*\/[^\s\n]+/gi, 'vui lòng nhấn nút Tra Cứu bên dưới.');

            // Escape text to HTML
            const tempDiv = document.createElement('div');
            tempDiv.innerText = cleanText.trim();
            let safeHtml = tempDiv.innerHTML;

            // Rich styling for headings / highlights
            safeHtml = safeHtml.replace(/(Kính gửi Quý khách hàng\s*:[^\n<]+)/gi, '<strong class="text-primary">$1</strong>');
            safeHtml = safeHtml.replace(/(➔\s*Tổng thanh toán\s*:[^\n<]+)/gi, '<span class="badge bg-danger fs-6 px-3 py-1.5 my-1 text-wrap d-inline-block shadow-sm">$1</span>');
            safeHtml = safeHtml.replace(/([0-9]+\.\s*Hóa đơn của khách hàng có:)/gi, '<strong class="text-dark d-block mt-2 mb-1">$1</strong>');
            safeHtml = safeHtml.replace(/(Chi tiết các sản phẩm:)/gi, '<strong class="text-dark d-block mt-2 mb-1">$1</strong>');

            // Generate Buttons UI Box
            let actionButtonsHtml = '';
            if (pdfUrl || portalUrl || orderUrl) {
                actionButtonsHtml = '<div class="mt-4 p-3 bg-dark text-white border border-secondary border-opacity-25 rounded-3 border shadow-sm">' +
                    '<div class="fw-bold text-dark mb-2 d-flex align-items-center gap-2" style="font-size: 0.9rem;">' +
                        '<i class="bi bi-lightning-charge-fill text-warning fs-5"></i> Thao Tác Hóa Đơn & Đơn Hàng:' +
                    '</div>' +
                    '<div class="d-flex flex-wrap gap-2 pt-1">' +
                        (pdfUrl ? '<a href="' + pdfUrl + '" class="btn btn-danger btn-sm rounded-pill px-3 py-2 fw-bold shadow-sm d-inline-flex align-items-center gap-1.5"><i class="bi bi-file-earmark-pdf-fill fs-6"></i> Tải File Hóa Đơn Thật (PDF)</a>' : '') +
                        (portalUrl ? '<a href="' + portalUrl + '" class="btn btn-primary btn-sm rounded-pill px-3 py-2 fw-bold shadow-sm d-inline-flex align-items-center gap-1.5"><i class="bi bi-search fs-6"></i> Tra Cứu Hóa Đơn Trực Tuyến</a>' : '') +
                        (orderUrl ? '<a href="' + orderUrl + '" class="btn btn-outline-dark btn-sm rounded-pill px-3 py-2 fw-semibold d-inline-flex align-items-center gap-1.5"><i class="bi bi-box-seam fs-6"></i> Xem Đơn Hàng Chi Tiết</a>' : '') +
                    '</div>' +
                '</div>';
            }

            return {
                html: safeHtml + actionButtonsHtml,
                pdfUrl: pdfUrl,
                portalUrl: portalUrl,
                orderUrl: orderUrl
            };
        }

        function showMailDetail(btn) {
            const title = btn.getAttribute('data-title') || 'Thông Báo';
            const content = btn.getAttribute('data-content') || '';
            const link = btn.getAttribute('data-link') || '';

            document.getElementById('mailModalTitle').innerText = title;

            const formatted = formatMailContent(content);
            document.getElementById('mailModalContent').innerHTML = formatted.html;

            const pdfBtn = document.getElementById('mailPdfBtn');
            if (formatted.pdfUrl) {
                pdfBtn.href = formatted.pdfUrl;
                pdfBtn.style.display = 'inline-flex';
            } else if (link && link.includes('/order/invoice')) {
                pdfBtn.href = link + (link.includes('?') ? '&' : '?') + 'autoprint=true';
                pdfBtn.style.display = 'inline-flex';
            } else {
                pdfBtn.style.display = 'none';
            }

            const portalBtn = document.getElementById('mailPortalBtn');
            const finalPortalUrl = formatted.portalUrl || (link && !link.includes('/order/invoice') ? link : '');
            if (finalPortalUrl && finalPortalUrl.trim() !== '') {
                portalBtn.href = finalPortalUrl;
                portalBtn.style.display = 'inline-flex';
            } else {
                portalBtn.style.display = 'none';
            }

            const modal = new bootstrap.Modal(document.getElementById('mailModal'));
            modal.show();
        }
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
