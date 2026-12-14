const fs = require('fs');
const path = require('path');

function updateOrderDetailFile(filePath, isV2) {
    if (!fs.existsSync(filePath)) {
        console.log('[SKIP] File not found: ' + filePath);
        return;
    }

    let code = fs.readFileSync(filePath, 'utf8');

    if (code.includes('orderWarranties')) {
        console.log('[INFO] Already updated: ' + filePath);
        return;
    }

    // Snippet hiển thị mã serial laser dưới tên sản phẩm
    const targetProductCell = '${fn:escapeXml(item.tenSanPham)}\n                                                        </a>';
    const targetProductCellCRLF = '${fn:escapeXml(item.tenSanPham)}\r\n                                                        </a>';
    
    const badgeSnippet = `
                                                        <c:if test="\${not empty orderWarranties}">
                                                            <c:forEach var="w" items="\${orderWarranties}">
                                                                <c:if test="\${w.maSanPham == item.maSanPham || fn:contains(w.tenSanPham, item.tenSanPham)}">
                                                                    <div class="mt-1 d-flex flex-wrap align-items-center gap-2">
                                                                        <span class="badge font-mono" style="background:#0b1120; color:#00f5ff; border: 1px solid rgba(0,245,255,0.4); font-size: 0.75rem;">
                                                                            <i class="bi bi-upc-scan me-1"></i>Laser: \${w.serialVot}
                                                                        </span>
                                                                        <a href="\${pageContext.request.contextPath}/warranty/claim?serial=\${w.serialVot}" class="badge bg-primary text-decoration-none" style="font-size: 0.72rem;">
                                                                            <i class="bi bi-shield-check me-1"></i>Bảo Hành
                                                                        </a>
                                                                    </div>
                                                                </c:if>
                                                            </c:forEach>
                                                        </c:if>`;

    if (code.includes('${fn:escapeXml(item.tenSanPham)}')) {
        code = code.replace(/(\$\{fn:escapeXml\(item\.tenSanPham\)\}\s*<\/a>)/, `$1${badgeSnippet}`);
    }

    // Thêm Card khối bảo hành điện tử laser riêng biệt của đơn hàng
    const cardWarrantyBox = `
            <!-- Sổ Bộ Bảo Hành Khắc Laser Riêng Biệt Cho Đơn Hàng -->
            <c:if test="\${not empty orderWarranties}">
                <div class="card border-0 mb-4 p-4 shadow-sm" style="${isV2 ? 'background: linear-gradient(145deg, rgba(15, 23, 42, 0.95), rgba(10, 15, 28, 0.98)); border: 1px solid rgba(0, 245, 255, 0.3) !important; color: #ffffff;' : 'background: #ffffff; border: 1px solid #e2e8f0;'}">
                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3 pb-2 border-bottom ${isV2 ? 'border-secondary' : ''}">
                        <div>
                            <h6 class="fw-bold mb-1 ${isV2 ? 'text-white' : 'text-dark'} d-flex align-items-center gap-2">
                                <i class="bi bi-upc-scan text-info"></i> Mã Serial Khắc Laser Nón Vợt Đơn Hàng #DH\${order.maDonHang}
                            </h6>
                            <p class="small mb-0 ${isV2 ? 'text-white-50' : 'text-muted'}">
                                Mỗi cây vợt được cấp 1 Mã Serial Laser độc bản gắn cố định để tra cứu và bảo hành điện tử chính hãng.
                            </p>
                        </div>
                        <a href="\${pageContext.request.contextPath}/warranty/claim" class="btn btn-sm ${isV2 ? 'btn-outline-info' : 'btn-primary'} rounded-pill px-3 fw-bold">
                            <i class="bi bi-shield-shaded me-1"></i>Tra Cứu &amp; Gửi Bảo Hành
                        </a>
                    </div>
                    <div class="row g-3">
                        <c:forEach var="wItem" items="\${orderWarranties}">
                            <div class="col-md-6">
                                <div class="p-3 rounded-3" style="${isV2 ? 'background: rgba(255,255,255,0.04); border: 1px solid rgba(0,245,255,0.25);' : 'background: #f8fafc; border: 1px solid #e2e8f0;'}">
                                    <div class="fw-bold ${isV2 ? 'text-white' : 'text-dark'} text-truncate mb-1">\${fn:escapeXml(wItem.tenSanPham)}</div>
                                    <div class="small ${isV2 ? 'text-white-50' : 'text-muted'} mb-2 font-mono" style="font-size: 0.78rem;">
                                        Mã định danh: <span class="text-info">\${not empty wItem.maDinhDanhDH ? wItem.maDinhDanhDH : ('DH'.concat(wItem.maDonHang).concat('_').concat(wItem.tenSanPham))}</span>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="badge font-mono" style="${isV2 ? 'background:#050b14; color:#00f5ff; border:1px solid rgba(0,245,255,0.4);' : 'background:#f1f5f9; color:#0284c7; border:1px solid #bae6fd;'} font-size:0.85rem; padding: 5px 10px;">
                                            <i class="bi bi-qr-code me-1"></i>\${wItem.serialVot}
                                        </span>
                                        <a href="\${pageContext.request.contextPath}/warranty/claim?serial=\${wItem.serialVot}" class="btn btn-sm ${isV2 ? 'btn-info' : 'btn-outline-primary'} rounded-pill px-3 py-1 fw-bold">
                                            Chọn Bảo Hành
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>
`;

    // Chèn trên khối sản phẩm
    const anchorCard = '<div class="card border-0 h-100">';
    if (code.includes(anchorCard)) {
        code = code.replace(anchorCard, cardWarrantyBox + '\n                ' + anchorCard);
    }

    fs.writeFileSync(filePath, code, 'utf8');
    console.log('[OK] Successfully updated ' + path.basename(filePath));
}

updateOrderDetailFile(path.join(__dirname, '../src/main/webapp/views/client/order_detail_v2.jsp'), true);
updateOrderDetailFile(path.join(__dirname, '../src/main/webapp/views/client/order_detail_v1.jsp'), false);
