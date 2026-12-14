with open('scratch/v1_single_cust_avatar_exact.txt', 'r', encoding='utf-8') as f:
    target = f.read()

replacement = """<div class="d-flex align-items-center gap-3 mb-3 pb-2.5 border-bottom">
                                                <c:set var="lookCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                                                <c:if test="${invoiceCustomer != null and not empty invoiceCustomer.hinhAnh and not fn:contains(invoiceCustomer.avatarUrl, 'default-avatar')}">
                                                    <c:set var="lookCustAvatar" value="${fn:startsWith(invoiceCustomer.avatarUrl, 'http') ? invoiceCustomer.avatarUrl : pageContext.request.contextPath.concat('/').concat(invoiceCustomer.avatarUrl)}" />
                                                </c:if>
                                                <img src="${lookCustAvatar}" class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0" width="52" height="52" style="width: 52px !important; height: 52px !important; object-fit: cover !important;" alt="${fn:escapeXml(hoaDon.tenKhachHang)}" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                                                <div>
                                                    <h6 class="mb-0 fw-bold text-dark">${fn:escapeXml(hoaDon.tenKhachHang)}</h6>
                                                    <div class="d-flex align-items-center gap-1.5 mt-1">
                                                        <span class="badge bg-primary text-white font-mono px-2 py-0.5 rounded-pill" style="font-size: 0.7rem;">ID: #${hoaDon.maNguoiDung != null ? hoaDon.maNguoiDung : 2}</span>
                                                        <span class="badge d-inline-flex align-items-center gap-1 font-semibold" style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1.5px solid #a7f3d0 !important; font-size: 0.72rem; padding: 2px 8px; border-radius: 9999px;"><i class="bi bi-patch-check-fill text-success"></i>Tài khoản xác thực</span>
                                                    </div>
                                                </div>
                                            </div>"""

path = 'src/main/webapp/views/client/invoice_lookup_v1.jsp'
with open(path, 'r', encoding='utf-8') as f:
    text = f.read()

if target in text:
    text = text.replace(target, replacement)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(text)
    print("SUCCESS: single code avatar replaced in invoice_lookup_v1.jsp!")
else:
    print("ERROR: target not found in invoice_lookup_v1.jsp")

