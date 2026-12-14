<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${fn:escapeXml(news.tieuDe)} - SMASH</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #060911; }
        .article-header {
            margin-bottom: 2rem;
            text-align: center;
        }
        .article-title {
            font-size: 2.2rem;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 1rem;
            line-height: 1.3;
        }
        .article-meta {
            color: #64748b;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }
        .article-cover {
            width: 100%;
            max-height: 500px;
            object-fit: cover;
            border-radius: 12px;
            margin-bottom: 3rem;
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
        }
        .article-content {
            font-size: 1.1rem;
            line-height: 1.8;
            color: #334155;
            background: rgba(15, 23, 42, 0.95);
            padding: 3rem;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            border: 1px solid #e2e8f0;
        }
        .article-content img {
            max-width: 100%;
            border-radius: 8px;
            margin: 1.5rem 0;
        }
        .article-content h2, .article-content h3 {
            font-weight: 700;
            color: #0f172a;
            margin-top: 2rem;
            margin-bottom: 1rem;
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <div class="container-fluid container-fluid-px mt-5 mb-5">
        <div class="row">
            <div class="col-lg-8 mx-auto">
                
                <nav aria-label="breadcrumb" class="mb-4">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted">Trang chủ</a></li>
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/news" class="text-decoration-none text-muted">Tin tức</a></li>
                        <li class="breadcrumb-item active text-primary fw-medium" aria-current="page">Chi tiết bài viết</li>
                    </ol>
                </nav>

                <div class="article-header">
                    <h1 class="article-title">${fn:escapeXml(news.tieuDe)}</h1>
                    <div class="article-meta">
                        <span><i class="bi bi-calendar3"></i> <fmt:formatDate value="${news.ngayDang}" pattern="dd/MM/yyyy HH:mm"/></span>
                        <span><i class="bi bi-person"></i> Tác giả: Admin</span>
                        <span><i class="bi bi-eye"></i> ${news.luotXem} lượt xem</span>
                    </div>
                </div>

                <c:if test="${not empty news.hinhAnh}">
                    <img src="${news.hinhAnh}" class="article-cover" alt="Cover Image">
                </c:if>

                <div class="article-content" style="white-space: pre-line;">
                    <c:out value="${news.noiDung}" />
                </div>
                
                <div class="text-center mt-5">
                    <a href="${pageContext.request.contextPath}/news" class="btn btn-outline-primary px-4 py-2 fw-semibold rounded-pill">
                        <i class="bi bi-arrow-left"></i> Quay lại danh sách tin
                    </a>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>
