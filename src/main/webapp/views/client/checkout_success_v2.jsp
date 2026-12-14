<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Hàng Thành Công - Badminton Shop</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🏸</text></svg>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        @keyframes scaleIn {
            from { opacity: 0; transform: scale(0.95) translateY(10px); }
            to { opacity: 1; transform: scale(1) translateY(0); }
        }
        .animate-scale-in { animation: scaleIn 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards; }
        
        @keyframes checkmarkAnim {
            0% { transform: scale(0); }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }
        .success-icon-box { animation: checkmarkAnim 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards; }
        
        .success-card {
            border-radius: 1.25rem !important;
            box-shadow: 0 10px 30px -5px rgba(0, 0, 0, 0.08), 0 0 1px 1px rgba(0, 0, 0, 0.02) !important;
            border: 1px solid var(--border, #e2e8f0) !important;
            background: rgba(15, 23, 42, 0.95);
        }

        @media print {
            body * { visibility: hidden; }
            .printable-area, .printable-area * { visibility: visible; }
            .printable-area { position: absolute; left: 0; top: 0; width: 100%; box-shadow: none !important; border: none !important; }
            .no-print { display: none !important; }
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body celebration-page">
    <jsp:include page="/views/layout/header_v2.jsp" />

    <!-- Checkout Steps -->
    <div class="container-fluid container-fluid-px mt-5 mb-4 d-none d-md-block no-print">
        <div class="d-flex justify-content-center">
            <div class="d-flex align-items-center gap-0">
                <div class="text-center">
                    <div style="width:40px;height:40px;background:#10b981;border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1.1rem;margin:0 auto 0.5rem;">
                        <i class="bi bi-check"></i>
                    </div>
                    <small class="fw-bold text-success" style="font-size:0.78rem;">Giỏ Hàng</small>
                </div>
                <div style="width:80px;height:2px;background:#10b981;"></div>
                <div class="text-center">
                    <div style="width:40px;height:40px;background:#10b981;border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1.1rem;margin:0 auto 0.5rem;">
                        <i class="bi bi-check"></i>
                    </div>
                    <small class="fw-bold text-success" style="font-size:0.78rem;">Thanh Toán</small>
                </div>
                <div style="width:80px;height:2px;background:#10b981;"></div>
                <div class="text-center">
                    <div style="width:40px;height:40px;background:linear-gradient(135deg, #059669 0%, #047857 100%);border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1.1rem;margin:0 auto 0.5rem;box-shadow:0 4px 12px rgba(5,150,105,0.3);">
                        <i class="bi bi-check-lg"></i>
                    </div>
                    <small class="fw-bold text-success" style="font-size:0.78rem;">Hoàn Thành</small>
                </div>
            </div>
        </div>
    </div>

    <div class="container-fluid container-fluid-px mb-5 text-center animate-scale-in">
        <div class="card border-0 success-card mx-auto p-4 p-md-5 printable-area" style="max-width: 650px;">
            <div class="mb-4">
                <div class="success-icon-box" style="width:90px;height:90px;background:rgba(16,185,129,0.12);border-radius:50%;display:flex;align-items:center;justify-content:center;color:#10b981;font-size:3rem;margin:0 auto;">
                    <i class="bi bi-check-lg"></i>
                </div>
            </div>
            
            <h2 class="fw-bold mb-2 text-dark">ĐẶT HÀNG THÀNH CÔNG!</h2>
            <p class="text-muted small mb-4">Mã giao dịch xác nhận tại Badminton Shop</p>
            
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success d-inline-block fw-semibold mb-4 px-4 py-2 rounded-pill shadow-sm" style="font-size: 0.9rem;">
                    <i class="bi bi-patch-check-fill me-2"></i><c:out value="${successMessage}"/>
                </div>
            </c:if>
            
            <p class="text-muted mb-4 px-md-3" style="font-size:0.925rem;line-height:1.6;">
                Cảm ơn bạn đã tin tưởng và mua sắm dụng cụ cầu lông tại <strong class="text-dark">Badminton Shop</strong>.<br> 
                Đơn hàng của bạn đã được chuyển đến bộ phận kho và đang được chuẩn bị đóng gói.
            </p>
            
            <div class="p-3 mb-4 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border border-opacity-50 text-start">
                <div class="row g-3">
                    <div class="col-sm-6 border-end-sm">
                        <span class="text-muted d-block mb-1" style="font-size: 0.8rem;">Mã đơn hàng</span>
                        <div class="fw-bold font-monospace text-success fs-5">
                            #<c:out value="${not empty sessionScope.lastOrderId ? sessionScope.lastOrderId : '---'}"/>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <span class="text-muted d-block mb-1" style="font-size: 0.8rem;">Phương thức thanh toán</span>
                        <div class="fw-semibold text-dark" style="font-size: 0.95rem;">
                            <c:choose>
                                <c:when test="${not empty sessionScope.lastPaymentMethod}">
                                    <c:out value="${sessionScope.lastPaymentMethod}"/>
                                </c:when>
                                <c:otherwise>Thanh toán khi nhận hàng (COD)</c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
                <hr class="my-2 text-muted opacity-25">
                <div class="d-flex justify-content-between align-items-center pt-1" style="font-size: 0.825rem;">
                    <span class="text-muted"><i class="bi bi-truck me-1"></i> Dự kiến giao hàng:</span>
                    <span class="fw-bold text-success">2 - 3 ngày tới</span>
                </div>
            </div>
            
            <div class="d-flex flex-wrap justify-content-center gap-2 mt-2 no-print">
                <button onclick="window.print()" class="btn btn-outline-secondary rounded-pill px-3 py-2 fw-semibold" style="font-size: 0.9rem;">
                    <i class="bi bi-printer me-1"></i> In xác nhận
                </button>
                <a href="${pageContext.request.contextPath}/order-history" class="btn btn-outline-success rounded-pill px-4 py-2 fw-semibold" style="font-size: 0.9rem;">
                    <i class="bi bi-receipt me-1"></i> Quản Lý Đơn Hàng
                </a>
                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary rounded-pill px-4 py-2 fw-semibold shadow-sm" style="background:linear-gradient(135deg, #059669 0%, #047857 100%);border:none;font-size: 0.9rem;">
                    Tiếp Tục Mua Sắm <i class="bi bi-arrow-right ms-1"></i>
                </a>
            </div>
        </div>
    </div>

    <jsp:include page="/views/layout/footer_v2.jsp" />
    
    <!-- Thêm hiệu ứng pháo giấy chúc mừng (Canvas Confetti) -->
    <script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.6.0/dist/confetti.browser.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Kích hoạt hiệu ứng pháo giấy nhẹ khi tải trang thành công
            if (typeof confetti === 'function') {
                confetti({
                    particleCount: 80,
                    spread: 70,
                    origin: { y: 0.6 },
                    colors: ['#059669', '#10b981', '#f59e0b', '#047857']
                });
            }
        });
    </script>
    <!-- CYBER V2 REVOLUTION JAVASCRIPT ENGINE -->
    <script src="${pageContext.request.contextPath}/assets/js/cyber-v2-revolution.js" defer></script>
</body>
</html>