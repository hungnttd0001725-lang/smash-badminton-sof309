import re
import sys

def update_invoice_lookup_v1():
    path = 'src/main/webapp/views/client/invoice_lookup_v1.jsp'
    with open(path, 'r', encoding='utf-8') as f:
        text = f.read()

    # 1. Update MST Cluster 1 to add customer avatar
    old_c1 = """                                    <!-- Cluster 1: Customer Profile (Blue) -->
                                    <div class="col-lg-4">
                                        <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-blue">
                                            <div class="mst-cluster-title text-primary">
                                                <i class="bi bi-person-circle fs-5"></i> 1. Hồ Sơ Khách Hàng
                                            </div>
                                            <div class="d-flex flex-column gap-2 small">
                                                <div>
                                                    <span class="text-secondary d-block">Họ và tên:</span>
                                                    <strong
                                                        class="text-dark fs-6">${fn:escapeXml(fn:trim(fn:replace(mstOwner.hoTen, '(Khách Hàng)', '')))}</strong>
                                                </div>"""

    new_c1 = """                                    <!-- Cluster 1: Customer Profile (Blue) -->
                                    <div class="col-lg-4">
                                        <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-blue">
                                            <div class="mst-cluster-title text-primary d-flex justify-content-between align-items-center">
                                                <span><i class="bi bi-person-circle fs-5"></i> 1. Hồ Sơ Khách Hàng</span>
                                                <span class="badge d-inline-flex align-items-center gap-1 font-semibold" style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1px solid #a7f3d0 !important; font-size: 0.68rem; padding: 2px 8px; border-radius: 9999px;"><i class="bi bi-patch-check-fill text-success"></i>Chính chủ</span>
                                            </div>
                                            <!-- Avatar Khách hàng gắn liền tài khoản -->
                                            <div class="d-flex align-items-center gap-3 mb-3 pb-2.5 border-bottom border-primary-subtle">
                                                <c:set var="mstCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                                                <c:if test="${mstOwner != null and not empty mstOwner.hinhAnh and not fn:contains(mstOwner.avatarUrl, 'default-avatar')}">
                                                    <c:set var="mstCustAvatar" value="${fn:startsWith(mstOwner.avatarUrl, 'http') ? mstOwner.avatarUrl : pageContext.request.contextPath.concat('/').concat(mstOwner.avatarUrl)}" />
                                                </c:if>
                                                <img src="${mstCustAvatar}" class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0" width="50" height="50" style="width: 50px !important; height: 50px !important; object-fit: cover !important;" alt="${fn:escapeXml(mstOwner.hoTen)}" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                                                <div>
                                                    <strong class="text-dark fs-6 d-block">${fn:escapeXml(fn:trim(fn:replace(mstOwner.hoTen, '(Khách Hàng)', '')))}</strong>
                                                    <span class="badge bg-primary text-white font-mono px-2 py-0.5 rounded-pill" style="font-size: 0.7rem;">ID: #${mstOwner != null ? mstOwner.maNguoiDung : 2}</span>
                                                </div>
                                            </div>
                                            <div class="d-flex flex-column gap-2 small">
                                                <div>
                                                    <span class="text-secondary d-block">Họ và tên:</span>
                                                    <strong
                                                        class="text-dark fs-6">${fn:escapeXml(fn:trim(fn:replace(mstOwner.hoTen, '(Khách Hàng)', '')))}</strong>
                                                </div>"""

    if old_c1 in text:
        text = text.replace(old_c1, new_c1)
        print("SUCCESS: invoice_lookup_v1.jsp MST cluster 1 avatar added!")
    else:
        print("WARNING: old_c1 not found in invoice_lookup_v1.jsp")

    # 2. Update Table 1 in MST
    old_tbl1 = """                                            <c:forEach var="item" items="${not empty mstInvoiceItems ? mstInvoiceItems : hoaDon.chiTietList}" varStatus="status">
                                                <c:set var="itemDiscountPct" value="15" />
                                                <c:if test="${hoaDon.tienGiam != null && hoaDon.tongTienHang != null && hoaDon.tongTienHang > 0 && hoaDon.tienGiam > 0}">
                                                    <c:set var="itemDiscountPct" value="${Math.round((hoaDon.tienGiam * 100) / hoaDon.tongTienHang)}" />
                                                </c:if>
                                                <c:set var="discountedPrice" value="${item.donGia * (1 - (itemDiscountPct / 100.0))}" />
                                                <tr>
                                                    <td class="text-center text-muted fw-bold">${status.index + 1}</td>
                                                    <td class="text-center">
                                                        <img src="${pageContext.request.contextPath}/${item.hinhAnh}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-dark text-nowrap-item"
                                                            style="max-width: 280px;"
                                                            title="${fn:escapeXml(item.tenSanPhamSnapshot)}">
                                                            ${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span
                                                            class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                                    </td>
                                                    <td class="text-center fw-bold text-dark font-mono">${item.soLuong}</td>
                                                    <td class="text-end text-muted fw-medium font-mono text-decoration-line-through" style="font-size: 0.88rem;">
                                                        <fmt:formatNumber value="${item.donGia}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                    <td class="text-end font-mono">
                                                        <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                        <small class="d-block text-muted" style="font-size: 0.72rem;">(-${itemDiscountPct}%)</small>
                                                    </td>
                                                    <td class="text-end text-thanh-tien font-mono">
                                                        <fmt:formatNumber value="${item.thanhTien}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>"""

    new_tbl1 = """                                            <c:forEach var="item" items="${not empty mstInvoiceItems ? mstInvoiceItems : hoaDon.chiTietList}" varStatus="status">
                                                <c:set var="itemDiscountPct" value="0" />
                                                <c:if test="${hoaDon.tienGiam != null && hoaDon.tongTienHang != null && hoaDon.tongTienHang > 0 && hoaDon.tienGiam > 0}">
                                                    <c:set var="itemDiscountPct" value="${Math.round((hoaDon.tienGiam * 100.0) / hoaDon.tongTienHang)}" />
                                                </c:if>
                                                <c:choose>
                                                    <c:when test="${itemDiscountPct > 0}">
                                                        <c:set var="discountedPrice" value="${Math.round(item.donGia * (1.0 - (itemDiscountPct / 100.0)))}" />
                                                        <c:set var="itemLineTotal" value="${discountedPrice * item.soLuong}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="discountedPrice" value="${item.donGia}" />
                                                        <c:set var="itemLineTotal" value="${item.thanhTien != null ? item.thanhTien : (item.donGia * item.soLuong)}" />
                                                    </c:otherwise>
                                                </c:choose>
                                                <tr>
                                                    <td class="text-center text-muted fw-bold">${status.index + 1}</td>
                                                    <td class="text-center">
                                                        <img src="${pageContext.request.contextPath}/${item.hinhAnh}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-dark text-nowrap-item"
                                                            style="max-width: 280px;"
                                                            title="${fn:escapeXml(item.tenSanPhamSnapshot)}">
                                                            ${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span
                                                            class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                                    </td>
                                                    <td class="text-center fw-bold text-dark font-mono">${item.soLuong}</td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${itemDiscountPct}%</small>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end text-thanh-tien font-mono" style="white-space: nowrap; color: #dc2626;">
                                                        <fmt:formatNumber value="${itemLineTotal}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>"""

    # Replace first occurrence (Table 1)
    if old_tbl1 in text:
        text = text.replace(old_tbl1, new_tbl1, 1)
        print("SUCCESS: invoice_lookup_v1.jsp MST Table 1 updated!")
    else:
        print("WARNING: old_tbl1 not found in invoice_lookup_v1.jsp")

    # 3. Update Table 2 in MST: customerOrderItems
    new_tbl2 = """                                            <c:forEach var="item" items="${not empty customerOrderItems ? customerOrderItems : mstInvoiceItems}" varStatus="status">
                                                <c:set var="prodName" value="${not empty item.tenSanPham ? item.tenSanPham : item.tenSanPhamSnapshot}" />
                                                <c:set var="prodImg" value="${not empty item.anhSanPham ? item.anhSanPham : item.hinhAnh}" />
                                                <c:set var="prodPrice" value="${item.giaBan != null ? item.giaBan : item.donGia}" />
                                                <c:set var="prodCode" value="${not empty item.maSanPhamSnapshot ? item.maSanPhamSnapshot : String.format('SP%03d', item.maSanPham)}" />
                                                <c:set var="itemDiscountPct" value="0" />
                                                <c:if test="${item.thanhTien != null and prodPrice != null and (prodPrice * item.soLuong) > item.thanhTien}">
                                                    <c:set var="itemDiscountPct" value="${Math.round(((prodPrice * item.soLuong - item.thanhTien) * 100.0) / (prodPrice * item.soLuong))}" />
                                                </c:if>
                                                <c:choose>
                                                    <c:when test="${itemDiscountPct > 0}">
                                                        <c:set var="discountedPrice" value="${Math.round(item.thanhTien / item.soLuong)}" />
                                                        <c:set var="itemLineTotal" value="${item.thanhTien}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="discountedPrice" value="${prodPrice}" />
                                                        <c:set var="itemLineTotal" value="${prodPrice * item.soLuong}" />
                                                    </c:otherwise>
                                                </c:choose>
                                                <tr>
                                                    <td class="text-center text-muted fw-bold">${status.index + 1}</td>
                                                    <td class="text-center">
                                                        <img src="${pageContext.request.contextPath}/${prodImg}" alt="${fn:escapeXml(prodName)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-dark text-nowrap-item"
                                                            style="max-width: 280px;"
                                                            title="${fn:escapeXml(prodName)}">
                                                            ${fn:escapeXml(prodName)}</div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span
                                                            class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(prodCode)}</span>
                                                    </td>
                                                    <td class="text-center fw-bold text-dark font-mono">${item.soLuong}</td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${prodPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${prodPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${itemDiscountPct}%</small>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${prodPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end text-thanh-tien font-mono" style="white-space: nowrap; color: #dc2626;">
                                                        <fmt:formatNumber value="${itemLineTotal}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>"""

    # Replace second occurrence (Table 2)
    if old_tbl1 in text:
        text = text.replace(old_tbl1, new_tbl2, 1)
        print("SUCCESS: invoice_lookup_v1.jsp MST Table 2 updated!")
    else:
        print("WARNING: old_tbl1 (2nd occurrence) not found in invoice_lookup_v1.jsp")

    # 4. Update Single Code Customer Avatar
    old_code_avatar = """                                            <!-- Avatar Khách hàng gắn với ID -->
                                            <div class="d-flex align-items-center gap-3 mb-3 pb-2.5 border-bottom">
                                                <c:set var="lookCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/${hoaDon.maNguoiDung != null ? hoaDon.maNguoiDung : 2}_datnguyen.jpg" />
                                                <c:set var="lookCustFallback" value="https://ui-avatars.com/api/?name=${fn:escapeXml(hoaDon.tenKhachHang)}&background=059669&color=fff&bold=true" />
                                                <img src="${lookCustAvatar}" class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0" width="46" height="46" style="width: 46px !important; height: 46px !important; object-fit: cover !important;" alt="${fn:escapeXml(hoaDon.tenKhachHang)}" onerror="this.onerror=null;this.src='${lookCustFallback}';">
                                                <div>
                                                    <h6 class="mb-0 fw-bold text-dark">${fn:escapeXml(hoaDon.tenKhachHang)}</h6>
                                                    <span class="badge bg-primary text-white font-mono px-2 py-0.5 rounded-pill" style="font-size: 0.72rem;">Mã KH: ${fn:escapeXml(hoaDon.maKhachHang)}</span>
                                                    <span class="badge bg-success bg-opacity-10 text-success border border-success-subtle px-2 py-0.5 rounded-pill" style="font-size: 0.72rem;"><i class="bi bi-patch-check-fill me-1"></i>Tài khoản xác thực</span>
                                                </div>
                                            </div>"""

    new_code_avatar = """                                            <!-- Avatar Khách hàng gắn với ID -->
                                            <div class="d-flex align-items-center gap-3 mb-3 pb-2.5 border-bottom">
                                                <c:set var="lookCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                                                <c:if test="${invoiceCustomer != null and not empty invoiceCustomer.hinhAnh and not fn:contains(invoiceCustomer.avatarUrl, 'default-avatar')}">
                                                    <c:set var="lookCustAvatar" value="${fn:startsWith(invoiceCustomer.avatarUrl, 'http') ? invoiceCustomer.avatarUrl : pageContext.request.contextPath.concat('/').concat(invoiceCustomer.avatarUrl)}" />
                                                </c:if>
                                                <img src="${lookCustAvatar}" class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0" width="52" height="52" style="width: 52px !important; height: 52px !important; object-fit: cover !important;" alt="${fn:escapeXml(hoaDon.tenKhachHang)}" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                                                <div>
                                                    <h6 class="mb-0 fw-bold text-dark">${fn:escapeXml(hoaDon.tenKhachHang)}</h6>
                                                    <div class="d-flex align-items-center gap-1.5 mt-1">
                                                        <span class="badge bg-primary text-white font-mono px-2 py-0.5 rounded-pill" style="font-size: 0.72rem;">Mã KH: ${fn:escapeXml(hoaDon.maKhachHang)}</span>
                                                        <span class="badge d-inline-flex align-items-center gap-1 font-semibold" style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1.5px solid #a7f3d0 !important; font-size: 0.72rem; padding: 2px 8px; border-radius: 9999px;"><i class="bi bi-patch-check-fill text-success"></i>Tài khoản xác thực</span>
                                                    </div>
                                                </div>
                                            </div>"""

    if old_code_avatar in text:
        text = text.replace(old_code_avatar, new_code_avatar)
        print("SUCCESS: invoice_lookup_v1.jsp Single Code avatar updated!")
    else:
        print("WARNING: old_code_avatar not found in invoice_lookup_v1.jsp")

    # 5. Replace third occurrence of old_tbl1 (Single Code lookup table)
    if old_tbl1 in text:
        text = text.replace(old_tbl1, new_tbl1, 1)
        print("SUCCESS: invoice_lookup_v1.jsp Single Code Table updated!")
    else:
        print("WARNING: old_tbl1 (3rd occurrence) not found in invoice_lookup_v1.jsp")

    with open(path, 'w', encoding='utf-8') as f:
        f.write(text)

def update_invoice_lookup_v2():
    path = 'src/main/webapp/views/client/invoice_lookup_v2.jsp'
    with open(path, 'r', encoding='utf-8') as f:
        text = f.read()

    # 1. Update MST Cluster 1 Avatar
    old_c1_v2 = """                                                <!-- Avatar hình chữ nhật có 4 vết gấp nhỏ ở 4 góc gắn với từng tài khoản -->
                                                <div class="avatar-folded-rect-wrapper flex-shrink-0 align-self-center text-center" style="width: 85px; max-width: 85px;">
                                                    <c:set var="mstUserAvatar" value="${not empty mstOwner.avatarUrl ? (fn:startsWith(mstOwner.avatarUrl, 'http') ? mstOwner.avatarUrl : pageContext.request.contextPath.concat('/').concat(mstOwner.avatarUrl)) : pageContext.request.contextPath.concat('/assets/img/profile/default-avatar.svg')}" />
                                                    <div class="avatar-folded-rect sm" title="Avatar Hồ Sơ: ${fn:escapeXml(mstOwner.hoTen)}" style="width: 82px; height: 104px;">
                                                        <img src="${mstUserAvatar}" alt="avatar" style="width: 100%; height: 100%; object-fit: cover; display: block;" onerror="this.src='${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg'">
                                                    </div>
                                                    <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill mt-1.5 font-monospace" style="font-size:0.62rem;">
                                                        <i class="bi bi-shield-check"></i> CHÍNH CHỦ
                                                    </span>
                                                </div>"""

    new_c1_v2 = """                                                <!-- Avatar hình chữ nhật có 4 vết gấp nhỏ ở 4 góc gắn với từng tài khoản -->
                                                <div class="avatar-folded-rect-wrapper flex-shrink-0 align-self-center text-center" style="width: 85px; max-width: 85px;">
                                                    <c:set var="mstUserAvatar" value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                                                    <c:if test="${mstOwner != null and not empty mstOwner.hinhAnh and not fn:contains(mstOwner.avatarUrl, 'default-avatar')}">
                                                        <c:set var="mstUserAvatar" value="${fn:startsWith(mstOwner.avatarUrl, 'http') ? mstOwner.avatarUrl : pageContext.request.contextPath.concat('/').concat(mstOwner.avatarUrl)}" />
                                                    </c:if>
                                                    <div class="avatar-folded-rect sm" title="Avatar Hồ Sơ: ${fn:escapeXml(mstOwner.hoTen)}" style="width: 82px; height: 104px;">
                                                        <img src="${mstUserAvatar}" alt="avatar" style="width: 100%; height: 100%; object-fit: cover; display: block;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                                                    </div>
                                                    <span class="badge d-inline-flex align-items-center gap-1 font-semibold mt-1.5" style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1px solid #a7f3d0 !important; font-size: 0.65rem; padding: 2px 8px; border-radius: 9999px;">
                                                        <i class="bi bi-patch-check-fill text-success"></i> CHÍNH CHỦ
                                                    </span>
                                                </div>"""

    if old_c1_v2 in text:
        text = text.replace(old_c1_v2, new_c1_v2)
        print("SUCCESS: invoice_lookup_v2.jsp MST cluster 1 avatar updated!")
    else:
        print("WARNING: old_c1_v2 not found in invoice_lookup_v2.jsp")

    # 2. Update Table 1 in MST (invoice_lookup_v2)
    old_tbl_v2 = """                                            <c:forEach var="item" items="${not empty mstInvoiceItems ? mstInvoiceItems : hoaDon.chiTietList}" varStatus="status">
                                                <c:set var="itemDiscountPct" value="15" />
                                                <c:if test="${hoaDon.tienGiam != null && hoaDon.tongTienHang != null && hoaDon.tongTienHang > 0 && hoaDon.tienGiam > 0}">
                                                    <c:set var="itemDiscountPct" value="${Math.round((hoaDon.tienGiam * 100) / hoaDon.tongTienHang)}" />
                                                </c:if>
                                                <c:set var="discountedPrice" value="${item.donGia * (1 - (itemDiscountPct / 100.0))}" />
                                                <tr>
                                                    <td class="text-center text-muted fw-bold">${status.index + 1}</td>
                                                    <td class="text-center">
                                                        <c:set var="finalItemImgUrl" value="${pageContext.request.contextPath}/${item.hinhAnh}" />
                                                        <img src="${finalItemImgUrl}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-dark text-nowrap-item"
                                                            style="max-width: 280px;"
                                                            title="${fn:escapeXml(item.tenSanPhamSnapshot)}">
                                                            ${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span
                                                            class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                                    </td>
                                                    <td class="text-center fw-bold text-dark font-mono">${item.soLuong}</td>
                                                    <td class="text-end text-muted fw-medium font-mono text-decoration-line-through" style="font-size: 0.88rem;">
                                                        <fmt:formatNumber value="${item.donGia}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                    <td class="text-end font-mono">
                                                        <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                        <small class="d-block text-muted" style="font-size: 0.72rem;">(-${itemDiscountPct}%)</small>
                                                    </td>
                                                    <td class="text-end text-thanh-tien font-mono">
                                                        <fmt:formatNumber value="${item.thanhTien}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>"""

    new_tbl1_v2 = """                                            <c:forEach var="item" items="${not empty mstInvoiceItems ? mstInvoiceItems : hoaDon.chiTietList}" varStatus="status">
                                                <c:set var="itemDiscountPct" value="0" />
                                                <c:if test="${hoaDon.tienGiam != null && hoaDon.tongTienHang != null && hoaDon.tongTienHang > 0 && hoaDon.tienGiam > 0}">
                                                    <c:set var="itemDiscountPct" value="${Math.round((hoaDon.tienGiam * 100.0) / hoaDon.tongTienHang)}" />
                                                </c:if>
                                                <c:choose>
                                                    <c:when test="${itemDiscountPct > 0}">
                                                        <c:set var="discountedPrice" value="${Math.round(item.donGia * (1.0 - (itemDiscountPct / 100.0)))}" />
                                                        <c:set var="itemLineTotal" value="${discountedPrice * item.soLuong}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="discountedPrice" value="${item.donGia}" />
                                                        <c:set var="itemLineTotal" value="${item.thanhTien != null ? item.thanhTien : (item.donGia * item.soLuong)}" />
                                                    </c:otherwise>
                                                </c:choose>
                                                <tr>
                                                    <td class="text-center text-muted fw-bold">${status.index + 1}</td>
                                                    <td class="text-center">
                                                        <c:set var="finalItemImgUrl" value="${pageContext.request.contextPath}/${item.hinhAnh}" />
                                                        <img src="${finalItemImgUrl}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-dark text-nowrap-item"
                                                            style="max-width: 280px;"
                                                            title="${fn:escapeXml(item.tenSanPhamSnapshot)}">
                                                            ${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span
                                                            class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                                    </td>
                                                    <td class="text-center fw-bold text-dark font-mono">${item.soLuong}</td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${itemDiscountPct}%</small>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end text-thanh-tien font-mono" style="white-space: nowrap; color: #dc2626;">
                                                        <fmt:formatNumber value="${itemLineTotal}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>"""

    # Replace first occurrence (Table 1)
    if old_tbl_v2 in text:
        text = text.replace(old_tbl_v2, new_tbl1_v2, 1)
        print("SUCCESS: invoice_lookup_v2.jsp MST Table 1 updated!")
    else:
        print("WARNING: old_tbl_v2 not found in invoice_lookup_v2.jsp")

    # 3. Update Table 2 in MST (customerOrderItems)
    new_tbl2_v2 = """                                            <c:forEach var="item" items="${not empty customerOrderItems ? customerOrderItems : mstInvoiceItems}" varStatus="status">
                                                <c:set var="prodName" value="${not empty item.tenSanPham ? item.tenSanPham : item.tenSanPhamSnapshot}" />
                                                <c:set var="prodImg" value="${not empty item.anhSanPham ? item.anhSanPham : item.hinhAnh}" />
                                                <c:set var="prodPrice" value="${item.giaBan != null ? item.giaBan : item.donGia}" />
                                                <c:set var="prodCode" value="${not empty item.maSanPhamSnapshot ? item.maSanPhamSnapshot : String.format('SP%03d', item.maSanPham)}" />
                                                <c:set var="itemDiscountPct" value="0" />
                                                <c:if test="${item.thanhTien != null and prodPrice != null and (prodPrice * item.soLuong) > item.thanhTien}">
                                                    <c:set var="itemDiscountPct" value="${Math.round(((prodPrice * item.soLuong - item.thanhTien) * 100.0) / (prodPrice * item.soLuong))}" />
                                                </c:if>
                                                <c:choose>
                                                    <c:when test="${itemDiscountPct > 0}">
                                                        <c:set var="discountedPrice" value="${Math.round(item.thanhTien / item.soLuong)}" />
                                                        <c:set var="itemLineTotal" value="${item.thanhTien}" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="discountedPrice" value="${prodPrice}" />
                                                        <c:set var="itemLineTotal" value="${prodPrice * item.soLuong}" />
                                                    </c:otherwise>
                                                </c:choose>
                                                <tr>
                                                    <td class="text-center text-muted fw-bold">${status.index + 1}</td>
                                                    <td class="text-center">
                                                        <img src="${pageContext.request.contextPath}/${prodImg}" alt="${fn:escapeXml(prodName)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                    </td>
                                                    <td>
                                                        <div class="fw-bold text-dark text-nowrap-item"
                                                            style="max-width: 280px;"
                                                            title="${fn:escapeXml(prodName)}">
                                                            ${fn:escapeXml(prodName)}</div>
                                                    </td>
                                                    <td class="text-center">
                                                        <span
                                                            class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(prodCode)}</span>
                                                    </td>
                                                    <td class="text-center fw-bold text-dark font-mono">${item.soLuong}</td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${prodPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${prodPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${itemDiscountPct > 0}">
                                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${itemDiscountPct}%</small>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${prodPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end text-thanh-tien font-mono" style="white-space: nowrap; color: #dc2626;">
                                                        <fmt:formatNumber value="${itemLineTotal}" type="number"
                                                            groupingUsed="true" /> đồng
                                                    </td>
                                                </tr>
                                            </c:forEach>"""

    # Replace second occurrence (Table 2)
    if old_tbl_v2 in text:
        text = text.replace(old_tbl_v2, new_tbl2_v2, 1)
        print("SUCCESS: invoice_lookup_v2.jsp MST Table 2 updated!")
    else:
        print("WARNING: old_tbl_v2 (2nd occurrence) not found in invoice_lookup_v2.jsp")

    # 4. Update Single Code Customer Avatar
    old_code_av_v2 = """                                                <!-- Hình ảnh avatar hình chữ nhật có 4 vết gấp nhỏ ở 4 góc gắn với từng tài khoản -->
                                                <div class="avatar-folded-rect-wrapper flex-shrink-0 align-self-center align-self-sm-start text-center p-2 rounded-3 bg-dark text-white border border-secondary border-opacity-25 border border-primary-subtle shadow-sm" style="width: 135px; max-width: 135px;">
                                                    <c:set var="custAvatar" value="${not empty invoiceCustomer and not empty invoiceCustomer.avatarUrl ? (fn:startsWith(invoiceCustomer.avatarUrl, 'http') ? invoiceCustomer.avatarUrl : pageContext.request.contextPath.concat('/').concat(invoiceCustomer.avatarUrl)) : (not empty sessionScope.user.avatarUrl ? (fn:startsWith(sessionScope.user.avatarUrl, 'http') ? sessionScope.user.avatarUrl : pageContext.request.contextPath.concat('/').concat(sessionScope.user.avatarUrl)) : pageContext.request.contextPath.concat('/assets/img/profile/default-avatar.svg'))}" />
                                                    <div class="avatar-folded-rect md" title="Avatar Khách Hàng: ${fn:escapeXml(hoaDon.tenKhachHang)}" style="width: 115px; height: 145px;">
                                                        <img src="${custAvatar}" alt="avatar" style="width: 100%; height: 100%; object-fit: cover; display: block;" onerror="this.src='${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg'">
                                                    </div>
                                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill font-mono px-2 py-0.5 mt-1.5 fw-bold" style="font-size:0.68rem;">
                                                        ${fn:escapeXml(hoaDon.maKhachHang)}
                                                    </span>
                                                    <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill mt-1 font-monospace" style="font-size:0.62rem;">
                                                        <i class="bi bi-patch-check-fill"></i> TÀI KHOẢN VIP
                                                    </span>
                                                </div>"""

    new_code_av_v2 = """                                                <!-- Hình ảnh avatar hình chữ nhật có 4 vết gấp nhỏ ở 4 góc gắn với từng tài khoản -->
                                                <div class="avatar-folded-rect-wrapper flex-shrink-0 align-self-center align-self-sm-start text-center p-2 rounded-3 bg-dark text-white border border-secondary border-opacity-25 border border-primary-subtle shadow-sm" style="width: 135px; max-width: 135px;">
                                                    <c:set var="custAvatar" value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                                                    <c:if test="${invoiceCustomer != null and not empty invoiceCustomer.hinhAnh and not fn:contains(invoiceCustomer.avatarUrl, 'default-avatar')}">
                                                        <c:set var="custAvatar" value="${fn:startsWith(invoiceCustomer.avatarUrl, 'http') ? invoiceCustomer.avatarUrl : pageContext.request.contextPath.concat('/').concat(invoiceCustomer.avatarUrl)}" />
                                                    </c:if>
                                                    <div class="avatar-folded-rect md" title="Avatar Khách Hàng: ${fn:escapeXml(hoaDon.tenKhachHang)}" style="width: 115px; height: 145px;">
                                                        <img src="${custAvatar}" alt="avatar" style="width: 100%; height: 100%; object-fit: cover; display: block;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                                                    </div>
                                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill font-mono px-2 py-0.5 mt-1.5 fw-bold" style="font-size:0.68rem;">
                                                        ${fn:escapeXml(hoaDon.maKhachHang)}
                                                    </span>
                                                    <span class="badge d-inline-flex align-items-center gap-1 font-semibold mt-1" style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1px solid #a7f3d0 !important; font-size: 0.65rem; padding: 2px 8px; border-radius: 9999px;">
                                                        <i class="bi bi-patch-check-fill text-success"></i> TÀI KHOẢN VIP
                                                    </span>
                                                </div>"""

    if old_code_av_v2 in text:
        text = text.replace(old_code_av_v2, new_code_av_v2)
        print("SUCCESS: invoice_lookup_v2.jsp Single Code avatar updated!")
    else:
        print("WARNING: old_code_av_v2 not found in invoice_lookup_v2.jsp")

    # 5. Replace third occurrence of old_tbl_v2 (Single Code lookup table)
    if old_tbl_v2 in text:
        text = text.replace(old_tbl_v2, new_tbl1_v2, 1)
        print("SUCCESS: invoice_lookup_v2.jsp Single Code Table updated!")
    else:
        print("WARNING: old_tbl_v2 (3rd occurrence) not found in invoice_lookup_v2.jsp")

    with open(path, 'w', encoding='utf-8') as f:
        f.write(text)

update_invoice_lookup_v1()
update_invoice_lookup_v2()

