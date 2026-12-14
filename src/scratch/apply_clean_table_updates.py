import re

def update_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    # Replacement block template
    def make_block(items_expr):
        return f'''<c:forEach var="item" items="{items_expr}" varStatus="status">
                                                <tr>
                                                    <td class="text-center text-muted fw-bold">${{status.index + 1}}</td>
                                                    <td class="text-center">
                                                        <c:set var="finalItemImgUrl" value="${{pageContext.request.contextPath}}/${{item.hinhAnh}}" />
                                                        <img src="${{finalItemImgUrl}}" alt="${{fn:escapeXml(item.tenSanPhamSnapshot)}}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${{pageContext.request.contextPath}}/assets/img/product-1.png';">
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-dark text-nowrap-item"
                                                            style="max-width: 280px;"
                                                            title="${{fn:escapeXml(item.tenSanPhamSnapshot)}}">
                                                            ${{fn:escapeXml(item.tenSanPhamSnapshot)}}</div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span
                                                            class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${{fn:escapeXml(item.maSanPhamSnapshot)}}</span>
                                                    </td>
                                                    <td class="text-center fw-bold text-dark font-mono">${{item.soLuong}}</td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${{item.phanTramGiam > 0}}">
                                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${{item.donGia}}" pattern="#,##0" /> đồng</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${{item.donGia}}" pattern="#,##0" /> đồng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${{item.phanTramGiam > 0}}">
                                                                <span class="fw-bold text-success"><fmt:formatNumber value="${{item.giaSauGiam}}" pattern="#,##0" /> đồng</span>
                                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${{item.phanTramGiam}}%</small>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${{item.donGia}}" pattern="#,##0" /> đồng</span>
                                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end text-thanh-tien font-mono" style="white-space: nowrap; color: #dc2626;">
                                                        <fmt:formatNumber value="${{item.thanhTien}}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>'''

    pattern2 = re.compile(
        r'<c:forEach var="item" items="\${not empty customerOrderItems \? customerOrderItems : mstInvoiceItems}" varStatus="status">.*?</c:forEach>',
        re.DOTALL
    )
    pattern1 = re.compile(
        r'<c:forEach var="item" items="\${not empty mstInvoiceItems \? mstInvoiceItems : hoaDon\.chiTietList}" varStatus="status">.*?</c:forEach>',
        re.DOTALL
    )

    content, count2 = pattern2.subn(make_block('${not empty customerOrderItems ? customerOrderItems : mstInvoiceItems}'), content)
    print(f"{filepath} - Pattern 2 replaced: {count2}")

    content, count1 = pattern1.subn(make_block('${not empty mstInvoiceItems ? mstInvoiceItems : hoaDon.chiTietList}'), content)
    print(f"{filepath} - Pattern 1 replaced: {count1}")

    with open(filepath, 'w', encoding='utf-8', newline='') as f:
        f.write(content)

update_file('src/main/webapp/views/client/invoice_lookup_v1.jsp')
update_file('src/main/webapp/views/client/invoice_lookup_v2.jsp')
print("Done updating lookup JSPs with finalItemImgUrl.")
