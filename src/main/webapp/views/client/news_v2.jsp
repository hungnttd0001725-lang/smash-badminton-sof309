<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tin Tức &amp; Kiến Thức Cầu Lông - BADMINTON SHOP</title>
    <meta name="description" content="Chuyên mục tin tức cầu lông, cẩm nang chọn vợt, hướng dẫn căng cước máy điện tử chuẩn BWF và cập nhật các giải đấu đỉnh cao từ BADMINTON SHOP.">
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

        .news-card-pro {
            background: rgba(15, 23, 42, 0.95);
            border-radius: 1.25rem;
            overflow: hidden;
            border: 1px solid #e2e8f0;
            box-shadow: 0 8px 24px rgba(15, 23, 42, 0.05);
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        .news-card-pro:hover {
            transform: translateY(-8px);
            border-color: #10b981;
            box-shadow: 0 18px 36px rgba(5, 150, 105, 0.15);
        }

        .news-img-wrap {
            position: relative;
            height: 220px;
            overflow: hidden;
            background: #0f172a;
        }
        .news-img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .news-card-pro:hover .news-img-wrap img {
            transform: scale(1.08);
        }

        .news-body-content {
            padding: 1.75rem;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }

        .news-meta-row {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 0.8rem;
            color: #64748b;
            margin-bottom: 0.75rem;
        }

        .news-title-link {
            font-family: 'Montserrat', sans-serif;
            font-size: 1.2rem;
            font-weight: 800;
            color: #0f172a;
            text-decoration: none;
            margin-bottom: 0.75rem;
            line-height: 1.45;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            transition: color 0.2s;
        }
        .news-title-link:hover {
            color: #059669;
        }

        .news-summary-text {
            font-size: 0.92rem;
            color: #475569;
            line-height: 1.65;
            margin-bottom: 1.5rem;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .btn-read-pro {
            margin-top: auto;
            color: #059669;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 0.9rem;
            transition: gap 0.25s;
        }
        .btn-read-pro:hover {
            gap: 10px;
            color: #047857;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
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
                    <i class="bi bi-newspaper text-warning me-1"></i> BẢN TIN &amp; CẨM NANG CẦU LÔNG CHUYÊN NGHIỆP
                </span>
                <h1 class="hero-title">Tin Tức &amp; Kiến Thức Cầu Lông</h1>
                <p class="fs-5 opacity-90 max-w-700 mx-auto text-light">
                    Kỹ thuật phát lực cổ tay, bí quyết lựa chọn độ dẻo thân vợt, cẩm nang căng cước BWF và tin tức thể thao đỉnh cao từ BADMINTON SHOP.
                </p>
            </div>
        </section>

        <!-- News Grid (100% Full Width) -->
        <section class="py-5">
            <div class="container-fluid container-fluid-px">
                <c:choose>
                    <c:when test="${empty newsList}">
                        <div class="text-center py-5">
                            <i class="bi bi-newspaper text-muted" style="font-size: 4rem;"></i>
                            <h4 class="mt-3 text-muted fw-bold">Hiện chưa có bài viết mới.</h4>
                            <p class="text-muted small">Vui lòng quay lại sau để cập nhật các bài viết kỹ thuật mới nhất từ chúng tôi.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                            <c:forEach var="item" items="${newsList}">
                                <div class="col">
                                    <div class="news-card-pro">
                                        <div class="news-img-wrap">
                                            <a href="${pageContext.request.contextPath}/news?id=${item.maTinTuc}">
                                                <img src="${not empty item.hinhAnh && !fn:contains(item.hinhAnh, 'placehold.co') ? item.hinhAnh : 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?q=80&w=1200&auto=format&fit=crop'}"
                                                     alt="${fn:escapeXml(item.tieuDe)}">
                                            </a>
                                            <span class="badge bg-emerald text-white position-absolute top-0 start-0 m-3 px-2.5 py-1 rounded-pill small fw-bold">
                                                CẨM NANG BWF
                                            </span>
                                        </div>
                                        <div class="news-body-content">
                                            <div class="news-meta-row">
                                                <span><i class="bi bi-calendar3 me-1 text-success"></i><fmt:formatDate value="${item.ngayDang}" pattern="dd/MM/yyyy" /></span>
                                                <span><i class="bi bi-person-fill me-1 text-primary"></i>KTV Chuyên Môn</span>
                                                <span><i class="bi bi-eye-fill me-1 text-warning"></i>${item.luotXem}</span>
                                            </div>
                                            <a href="${pageContext.request.contextPath}/news?id=${item.maTinTuc}" class="news-title-link">
                                                ${fn:escapeXml(item.tieuDe)}
                                            </a>
                                            <div class="news-summary-text">
                                                ${item.noiDung.replaceAll("<[^>]*>", "").substring(0, Math.min(160, item.noiDung.replaceAll("<[^>]*>", "").length()))}...
                                            </div>
                                            <a href="${pageContext.request.contextPath}/news?id=${item.maTinTuc}" class="btn-read-pro">
                                                Đọc Bài Viết Chi Tiết <i class="bi bi-arrow-right"></i>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>