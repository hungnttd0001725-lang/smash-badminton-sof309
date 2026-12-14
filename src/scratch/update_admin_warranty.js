const fs = require('fs');
const path = require('path');

function updateAdminWarrantyFile(filePath, isV2) {
    if (!fs.existsSync(filePath)) {
        console.log('[SKIP] File not found: ' + filePath);
        return;
    }

    let code = fs.readFileSync(filePath, 'utf8');

    // Nâng cấp cột Tên Sản Phẩm Vợt
    const targetProductCol = `<td>
                                                    <div class="fw-semibold text-dark">\${fn:escapeXml(w.tenSanPham)}</div>
                                                    <div class="small text-muted">Thời hạn: \${w.thoiHanThang} tháng</div>
                                                </td>`;

    const newProductCol = `<td>
                                                    <div class="fw-semibold text-dark">\${fn:escapeXml(w.tenSanPham)}</div>
                                                    <div class="small font-mono text-primary" style="font-size:0.78rem;">
                                                        \${not empty w.maDinhDanhDH ? w.maDinhDanhDH : ('DH'.concat(w.maDonHang).concat('_').concat(w.tenSanPham))}
                                                    </div>
                                                    <div class="small text-muted">Thời hạn: \${w.thoiHanThang} tháng</div>
                                                </td>`;

    if (code.includes(targetProductCol)) {
        code = code.replace(targetProductCol, newProductCol);
    }

    // Nâng cấp cột Mã Đơn / Khách
    const targetOrderCol = `<td class="text-nowrap" style="white-space: nowrap !important;">
                                                    <div class="font-monospace small">Đơn #\${w.maDonHang}</div>
                                                    <div class="text-secondary small">Mã KH: \${w.maKhachHang}</div>
                                                </td>`;

    const newOrderCol = `<td class="text-nowrap" style="white-space: nowrap !important;">
                                                    <div class="font-monospace small fw-bold text-primary">#DH\${w.maDonHang}</div>
                                                    <div class="text-dark small fw-semibold">\${not empty w.hoTenKhachHang ? fn:escapeXml(w.hoTenKhachHang) : ('Mã KH: '.concat(w.maKhachHang))}</div>
                                                    <c:if test="\${not empty w.soDienThoai}">
                                                        <div class="text-muted small font-mono">\${w.soDienThoai}</div>
                                                    </c:if>
                                                </td>`;

    if (code.includes(targetOrderCol)) {
        code = code.replace(targetOrderCol, newOrderCol);
    }

    // Nâng cấp cột Kết Quả Thẩm Định & Lý Do Hư Hỏng
    const targetAssessCol = `<td>
                                                    <c:choose>
                                                        <c:when test="\${not empty w.ketQuaThamDinh}">
                                                            <span class="small text-dark">\${fn:escapeXml(w.ketQuaThamDinh)}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="small text-muted fst-italic">Chưa có khiếu nại</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>`;

    const newAssessCol = `<td>
                                                    <c:if test="\${not empty w.lyDoBaoHanh}">
                                                        <div class="p-1.5 rounded-2 bg-light border mb-1 small text-dark" style="font-size:0.8rem; max-width: 260px; white-space: normal;">
                                                            <strong class="text-danger"><i class="bi bi-chat-left-dots me-1"></i>KH báo:</strong> \${fn:escapeXml(w.lyDoBaoHanh)}
                                                        </div>
                                                    </c:if>
                                                    <c:choose>
                                                        <c:when test="\${not empty w.ketQuaThamDinh}">
                                                            <div class="small text-success fw-semibold"><i class="bi bi-shield-check me-1"></i>\${fn:escapeXml(w.ketQuaThamDinh)}</div>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="small text-muted fst-italic">Chưa lập biên bản</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>`;

    if (code.includes(targetAssessCol)) {
        code = code.replace(targetAssessCol, newAssessCol);
    }

    fs.writeFileSync(filePath, code, 'utf8');
    console.log('[OK] Successfully upgraded ' + path.basename(filePath));
}

updateAdminWarrantyFile(path.join(__dirname, '../src/main/webapp/views/admin/manage_warranty_v2.jsp'), true);
updateAdminWarrantyFile(path.join(__dirname, '../src/main/webapp/views/admin/manage_warranty_v1.jsp'), false);
