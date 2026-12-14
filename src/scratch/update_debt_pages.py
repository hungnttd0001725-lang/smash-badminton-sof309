import re

def update_debt_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    # Wrap tabs in <c:if test="${debtCount > 0}">
    tab_start = '<!-- TAB NAVIGATION -->'
    if tab_start in content and '<c:if test="${debtCount > 0}">\n                <!-- TAB NAVIGATION -->' not in content:
        # find the tab section
        pattern = r'(<!-- TAB NAVIGATION -->\s*<div class="d-flex align-items-center justify-content-between flex-wrap gap-3 mb-3">.*?</div>\s*</div>)'
        m = re.search(pattern, content, re.DOTALL)
        if m:
            old_tabs = m.group(1)
            new_tabs = f'<c:if test="${{debtCount > 0}}">\n                {old_tabs}\n                </c:if>'
            content = content.replace(old_tabs, new_tabs)

    # In <c:otherwise>, add collapsible paid history
    paid_block = '''
                            <c:if test="${not empty paidOrders}">
                                <div class="mt-4 pt-3 border-top w-100">
                                    <button class="btn btn-outline-success rounded-pill px-4 py-2 font-mono fw-semibold shadow-xs" type="button" data-bs-toggle="collapse" data-bs-target="#zeroDebtPaidHistoryCollapse" aria-expanded="false">
                                        <i class="bi bi-clock-history me-1.5"></i> Xem Lịch Sử ${fn:length(paidOrders)} Đơn Hàng Đã Quyết Toán &amp; Hóa Đơn VAT
                                    </button>
                                    <div class="collapse mt-3 text-start" id="zeroDebtPaidHistoryCollapse">
                                        <div class="card border shadow-xs rounded-4 overflow-hidden">
                                            <div class="table-responsive">
                                                <table class="table table-fintech mb-0">
                                                    <thead>
                                                        <tr>
                                                            <th style="width: 120px;" class="text-center">Mã Đơn</th>
                                                            <th style="width: 130px;" class="text-center">Ngày Đặt</th>
                                                            <th style="min-width: 240px;">Chi Tiết Sản Phẩm</th>
                                                            <th style="width: 160px;" class="text-end">Đã Quyết Toán</th>
                                                            <th style="width: 160px;" class="text-center">Trạng Thái</th>
                                                            <th style="width: 190px;" class="text-center">Thao Tác</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach var="dh" items="${paidOrders}">
                                                            <tr class="debt-row row-paid">
                                                                <td class="text-center" data-label="Mã Đơn">
                                                                    <a href="${pageContext.request.contextPath}/order-detail?id=${dh.maDonHang}" 
                                                                       class="badge font-mono px-3 py-1.5 rounded-pill text-decoration-none shadow-xs d-inline-flex align-items-center gap-1.5" 
                                                                       style="background: #ecfdf5; color: #047857; border: 1.5px solid #a7f3d0; font-size: 0.85rem; font-weight: 700;">
                                                                        <i class="bi bi-check-circle-fill"></i>#DH${dh.maDonHang}
                                                                    </a>
                                                                </td>
                                                                <td class="text-center" data-label="Ngày Đặt">
                                                                    <div class="d-flex flex-column align-items-center justify-content-center">
                                                                        <span class="text-dark fw-bold font-mono small d-flex align-items-center gap-1">
                                                                            <i class="bi bi-calendar3 text-success" style="font-size: 0.78rem;"></i>
                                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="dd/MM/yyyy" timeZone="Asia/Ho_Chi_Minh" />
                                                                        </span>
                                                                        <span class="text-muted font-mono" style="font-size: 0.74rem;">
                                                                            <i class="bi bi-clock text-muted" style="font-size: 0.72rem;"></i>
                                                                            <fmt:formatDate value="${dh.ngayDat}" pattern="HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                                                        </span>
                                                                    </div>
                                                                </td>
                                                                <td data-label="Sản Phẩm">
                                                                    <c:choose>
                                                                        <c:when test="${not empty orderDetailsMap[dh.maDonHang]}">
                                                                            <c:forEach var="item" items="${orderDetailsMap[dh.maDonHang]}">
                                                                                <div class="d-flex align-items-center gap-2">
                                                                                    <span class="fw-semibold text-dark small">${fn:escapeXml(item.tenSanPham)}</span>
                                                                                    <span class="text-muted font-mono small">x${item.soLuong}</span>
                                                                                </div>
                                                                            </c:forEach>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <span class="text-dark small">${not empty dh.ghiChu ? fn:escapeXml(dh.ghiChu) : 'Sản phẩm cầu lông'}</span>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>
                                                                <td class="text-end" data-label="Đã Quyết Toán">
                                                                    <span class="font-mono fw-bold text-success fs-6">
                                                                        <fmt:formatNumber value="${dh.tongTien}" type="number" groupingUsed="true" /> đồng
                                                                    </span>
                                                                </td>
                                                                <td class="text-center" data-label="Trạng Thái">
                                                                    <span class="badge-status-paid">
                                                                        <i class="bi bi-shield-check"></i> Đã thanh toán
                                                                    </span>
                                                                </td>
                                                                <td class="text-center" data-label="Thao Tác">
                                                                    <div class="d-flex align-items-center justify-content-center gap-2">
                                                                        <a href="${pageContext.request.contextPath}/order/invoice?id=${dh.maDonHang}" target="_blank" 
                                                                           class="btn btn-sm rounded-pill px-3 py-1 font-mono fw-bold d-inline-flex align-items-center gap-1" 
                                                                           style="background: #f5f3ff; color: #7c3aed; border: 1px solid #ddd6fe;" title="Xem Hóa đơn điện tử VAT">
                                                                            <i class="bi bi-file-earmark-text-fill"></i> Hóa Đơn
                                                                        </a>
                                                                    </div>
                                                                </td>
                                                            </tr>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
'''
    target_needle = '</div>\n                        </div>\n                    </c:otherwise>'
    target_needle_crlf = '</div>\r\n                        </div>\r\n                    </c:otherwise>'
    if target_needle_crlf in content:
        content = content.replace(target_needle_crlf, '</div>\r\n' + paid_block + '\r\n                        </div>\r\n                    </c:otherwise>')
    elif target_needle in content:
        content = content.replace(target_needle, '</div>\n' + paid_block + '\n                        </div>\n                    </c:otherwise>')

    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)
    print(f"Enhanced {filepath}")

update_debt_file('src/main/webapp/views/client/debt_v1.jsp')
update_debt_file('src/main/webapp/views/client/debt_v2.jsp')
