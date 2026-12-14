<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liên Hệ &amp; Flagship Showroom - BADMINTON SHOP</title>
    <meta name="description" content="Liên hệ hệ thống BADMINTON SHOP Đà Nẵng. Hotline tư vấn kỹ thuật chọn vợt và đan cước BWF: 0914 340 309. Địa chỉ: 498/6 Nguyễn Tri Phương, Đà Nẵng.">
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Montserrat:wght@500;600;700;800;900&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        :root {
            --brand-primary: #059669;
            --brand-gradient: linear-gradient(135deg, #059669 0%, #10b981 50%, #047857 100%);
        }

        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            width: 100%;
        }

        body {
            font-family: 'Inter', 'Roboto', system-ui, -apple-system, sans-serif;
            background: #060911;
            color: #1e293b;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        .main-wrapper {
            flex: 1 0 auto;
            width: 100% !important;
            max-width: 100% !important;
        }

        .hero-banner-full {
            background: linear-gradient(135deg, #064e3b 0%, #065f46 40%, #0f172a 100%);
            padding: 5rem 0 4rem;
            color: white;
            text-align: center;
            position: relative;
            box-shadow: 0 10px 40px rgba(5, 150, 105, 0.25);
            width: 100%;
        }

        .hero-banner-full::before {
            content: '';
            position: absolute;
            inset: 0;
            background: radial-gradient(circle at 50% 30%, rgba(16, 185, 129, 0.2) 0%, transparent 70%);
            pointer-events: none;
        }

        .hero-title {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: clamp(2rem, 4vw, 3.2rem);
            margin-bottom: 0.75rem;
        }

        .contact-card {
            background: rgba(15, 23, 42, 0.95);
            border: 1px solid #e2e8f0;
            border-radius: 1.5rem;
            padding: 2.25rem;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.04);
            height: 100%;
        }

        .contact-info-pill {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
            padding: 1.15rem;
            background: #060911;
            border: 1px solid #e2e8f0;
            border-radius: 1rem;
            margin-bottom: 1rem;
            transition: all 0.25s ease;
        }
        .contact-info-pill:hover {
            border-color: #10b981;
            background: rgba(15, 23, 42, 0.95);
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(5, 150, 105, 0.08);
        }
        .contact-icon-wrap {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            background: var(--brand-gradient);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            flex-shrink: 0;
        }

        .map-frame-box {
            border-radius: 1.25rem;
            overflow: hidden;
            border: 1px solid #e2e8f0;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.06);
            height: 320px;
        }
    </style>
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="main-wrapper">
        <!-- 100% Full-Width Hero Section -->
        <section class="hero-banner-full hero-fullscreen-sports">
            <div class="container-fluid container-fluid-px position-relative">
                <span class="badge rounded-pill px-3 py-1.5 fw-bold mb-3" style="background: rgba(255,255,255,0.15); border: 1px solid rgba(255,255,255,0.3); color: #a7f3d0;">
                    <i class="bi bi-geo-alt-fill text-warning me-1"></i> SHOWROOM &amp; XƯỞNG CĂNG CƯỚC CHUYÊN NGHIỆP TẠI ĐÀ NẴNG
                </span>
                <h1 class="hero-title">Liên Hệ Với BADMINTON SHOP</h1>
                <p class="fs-5 opacity-90 max-w-700 mx-auto text-light">
                    Kết nối với đội ngũ tư vấn viên kỹ thuật để được hỗ trợ đo thông số cổ tay, chọn dòng vợt và đặt lịch căng cước điện tử chuẩn BWF.
                </p>
            </div>
        </section>

        <!-- Main Content (100% Full Width) -->
        <section class="py-5">
            <div class="container-fluid container-fluid-px">
                <div class="row g-4">
                    <!-- Left: Contact Details & Google Maps -->
                    <div class="col-lg-5">
                        <div class="contact-card">
                            <h4 class="fw-bold text-dark mb-4 d-flex align-items-center gap-2">
                                <i class="bi bi-patch-check-fill text-success"></i> Thông Tin Showroom &amp; Doanh Nghiệp
                            </h4>

                            <!-- Address Pill -->
                            <div class="contact-info-pill">
                                <div class="contact-icon-wrap"><i class="bi bi-geo-alt-fill"></i></div>
                                <div>
                                    <div class="fw-bold text-dark">Trụ Sở &amp; Flagship Showroom Đà Nẵng</div>
                                    <div class="text-secondary small">498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành phố Đà Nẵng</div>
                                    <small class="text-muted d-block mt-1"><i class="bi bi-patch-check text-success"></i> MST: <strong>048209002281</strong> | Hotline: <a href="tel:0914340309" class="text-success fw-bold text-decoration-none">0914.340.309</a></small>
                                </div>
                            </div>

                            <!-- Hotline Pill -->
                            <div class="contact-info-pill">
                                <div class="contact-icon-wrap" style="background: linear-gradient(135deg, #2563eb, #1d4ed8);"><i class="bi bi-telephone-fill"></i></div>
                                <div>
                                    <div class="fw-bold text-dark">Hotline Tư Vấn Kỹ Thuật &amp; Đặt Hàng</div>
                                    <a href="tel:0914340309" class="text-dark fw-bold text-decoration-none fs-6">0914 340 309</a>
                                    <small class="text-muted d-block">(Hỗ trợ từ 8:00 – 22:00 tất cả các ngày trong tuần)</small>
                                </div>
                            </div>

                            <!-- Email Pill -->
                            <div class="contact-info-pill">
                                <div class="contact-icon-wrap" style="background: linear-gradient(135deg, #d97706, #b45309);"><i class="bi bi-envelope-fill"></i></div>
                                <div>
                                    <div class="fw-bold text-dark">Hòm Thư Điện Tử (Email)</div>
                                    <a href="mailto:datnguyen632009@gmail.com" class="text-secondary text-decoration-none small">datnguyen632009@gmail.com</a>
                                    <small class="text-muted d-block">Tiếp nhận phản hồi dịch vụ, bảo hành và đối tác đại lý</small>
                                </div>
                            </div>

                            <!-- Working Hours & Socials -->
                            <div class="contact-info-pill">
                                <div class="contact-icon-wrap" style="background: linear-gradient(135deg, #7c3aed, #6d28d9);"><i class="bi bi-clock-fill"></i></div>
                                <div>
                                    <div class="fw-bold text-dark">Thời Gian Mở Cửa</div>
                                    <div class="text-secondary small">8:00 – 22:00 (Thứ 2 – Chủ Nhật, mở cửa xuyên suốt Lễ, Tết)</div>
                                    <div class="d-flex align-items-center gap-2 mt-2">
                                        <a href="https://zalo.me/0914340309" target="_blank" rel="noopener noreferrer" class="btn btn-sm btn-outline-success rounded-pill px-3 py-1 fw-bold" style="font-size:0.75rem;">Zalo: 0914 340 309</a>
                                        <a href="https://www.facebook.com/datnttd01666" target="_blank" rel="noopener noreferrer" class="btn btn-sm btn-outline-primary rounded-circle" style="width:30px; height:30px; display:inline-flex; align-items:center; justify-content:center;"><i class="bi bi-facebook"></i></a>
                                        <a href="https://www.tiktok.com/@tdat632009" target="_blank" rel="noopener noreferrer" class="btn btn-sm btn-outline-dark rounded-circle" style="width:30px; height:30px; display:inline-flex; align-items:center; justify-content:center;"><i class="bi bi-tiktok"></i></a>
                                    </div>
                                </div>
                            </div>

                            <!-- Google Maps Embed -->
                            <div class="map-frame-box mt-3">
                                <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3834.120786524316!2d108.20454377583605!3d16.05923183970222!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x314219b69e5d4cb9%3A0xe5fe12361ec0558b!2zNDk4LzYgTmd1eeG7hW4gVHJpIFBoxrDGoW5nLCBIw7JhIEPGsOG7nW5nLCBI4bqjaSBDaMOidSwgxJDDoCBO4bq1bmcsIFZp4buHdCBOYW0!5e0!3m2!1svi!2s!4v1711200000000!5m2!1svi!2s" 
                                        width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                            </div>
                        </div>
                    </div>

                    <!-- Right: Interactive Contact Form -->
                    <div class="col-lg-7">
                        <div class="contact-card">
                            <h4 class="fw-bold text-dark mb-2 d-flex align-items-center gap-2">
                                <i class="bi bi-chat-left-text-fill text-primary"></i> Gửi Tin Nhắn Cho Chuyên Viên Kỹ Thuật
                            </h4>
                            <p class="text-secondary small mb-4">
                                Vui lòng điền thông tin bên dưới. Bộ phận CSKH và Kỹ thuật viên BADMINTON SHOP sẽ liên hệ lại qua điện thoại/Zalo trong vòng <strong>15 phút</strong>.
                            </p>

                            <c:if test="${not empty successMessage}">
                                <div class="alert alert-success border-0 bg-success-subtle text-success p-3 rounded-3 mb-3 d-flex align-items-center gap-2">
                                    <i class="bi bi-check-circle-fill fs-5"></i>
                                    <div>${fn:escapeXml(successMessage)}</div>
                                </div>
                            </c:if>

                            <c:if test="${not empty errorMessage}">
                                <div class="alert alert-danger border-0 bg-danger-subtle text-danger p-3 rounded-3 mb-3 d-flex align-items-center gap-2">
                                    <i class="bi bi-exclamation-triangle-fill fs-5"></i>
                                    <div>${fn:escapeXml(errorMessage)}</div>
                                </div>
                            </c:if>

                            <form action="${pageContext.request.contextPath}/contact" method="POST">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">

                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small text-dark">Họ và tên Quý khách <span class="text-danger">*</span></label>
                                        <input type="text" name="hoTen" class="form-control" placeholder="Ví dụ: Nguyễn Văn An" value="${fn:escapeXml(hoTen)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small text-dark">Số điện thoại liên hệ <span class="text-danger">*</span></label>
                                        <input type="tel" name="soDienThoai" class="form-control" placeholder="Ví dụ: 0914340309" value="${fn:escapeXml(soDienThoai)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small text-dark">Địa chỉ Email <span class="text-danger">*</span></label>
                                        <input type="email" name="email" class="form-control" placeholder="name@example.com" value="${fn:escapeXml(email)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small text-dark">Chủ đề cần hỗ trợ</label>
                                        <select name="chuDe" class="form-select">
                                            <option value="Tư vấn chọn vợt phù hợp với lối đánh" ${chuDe == 'Tư vấn chọn vợt phù hợp với lối đánh' ? 'selected' : ''}>Tư vấn chọn vợt phù hợp với lối đánh</option>
                                            <option value="Tư vấn đan cước máy điện tử BWF (số lbs/kg)" ${chuDe == 'Tư vấn đan cước máy điện tử BWF (số lbs/kg)' ? 'selected' : ''}>Tư vấn đan cước máy điện tử BWF (số lbs/kg)</option>
                                            <option value="Hỗ trợ bảo hành khung vợt / giày" ${chuDe == 'Hỗ trợ bảo hành khung vợt / giày' ? 'selected' : ''}>Hỗ trợ bảo hành khung vợt / giày</option>
                                            <option value="Yêu cầu xuất hóa đơn điện tử VAT" ${chuDe == 'Yêu cầu xuất hóa đơn điện tử VAT' ? 'selected' : ''}>Yêu cầu xuất hóa đơn điện tử VAT</option>
                                            <option value="Góp ý dịch vụ hoặc hợp tác đại lý" ${chuDe == 'Góp ý dịch vụ hoặc hợp tác đại lý' ? 'selected' : ''}>Góp ý dịch vụ hoặc hợp tác đại lý</option>
                                        </select>
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label fw-bold small text-dark">Nội dung chi tiết <span class="text-danger">*</span></label>
                                        <textarea name="noiDung" class="form-control" rows="5" placeholder="Nhập câu hỏi hoặc yêu cầu cụ thể (Ví dụ: Em chơi thiên công, lực tay khá thì nên đan Yonex 100ZZ bao nhiêu kg?)..." required>${fn:escapeXml(noiDung)}</textarea>
                                    </div>
                                    <div class="col-12 mt-4">
                                        <button type="submit" class="btn btn-emerald text-white rounded-pill px-4 py-2.5 fw-bold shadow-sm w-100">
                                            <i class="bi bi-send-fill me-1"></i> Gửi Tin Nhắn Cho Chuyên Viên Kỹ Thuật
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>