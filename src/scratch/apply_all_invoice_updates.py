import re
import sys

def update_order_invoice_v1():
    path = 'src/main/webapp/views/client/order_invoice_v1.jsp'
    with open(path, 'r', encoding='utf-8') as f:
        text = f.read()

    # Replace Table Block
    start_tag = '<!-- Product Table -->'
    end_tag = '<!-- Summary & In Words -->'
    s_idx = text.find(start_tag)
    e_idx = text.find(end_tag)
    if s_idx != -1 and e_idx != -1:
        new_table_block = """<!-- Calculation of Real Voucher Discount -->
        <c:set var="hasVoucher" value="${(hoaDon != null and hoaDon.tienGiam != null and hoaDon.tienGiam > 0) or (order != null and order.maGiamGia != null and order.maGiamGia > 0) or (voucher != null)}" />
        <c:set var="discountPct" value="0" />
        <c:if test="${hasVoucher}">
            <c:choose>
                <c:when test="${hoaDon != null and hoaDon.tienGiam != null and hoaDon.tienGiam > 0 and hoaDon.tongTienHang != null and hoaDon.tongTienHang > 0}">
                    <c:set var="discountPct" value="${Math.round((hoaDon.tienGiam * 100.0) / hoaDon.tongTienHang)}" />
                </c:when>
                <c:when test="${voucher != null and voucher.loaiGiamGia == 1}">
                    <c:set var="discountPct" value="${voucher.giaTriGiam.intValue()}" />
                </c:when>
            </c:choose>
        </c:if>

        <!-- Product Table -->
        <div class="table-invoice-wrap">
            <table class="table-invoice">
                <thead>
                    <tr>
                        <th style="width: 50px;">STT</th>
                        <th style="width: 65px;">Hình Ảnh</th>
                        <th style="min-width: 220px; text-align: left;">Tên Hàng Hóa, Dịch Vụ</th>
                        <th style="width: 95px;">Mã SP</th>
                        <th style="width: 70px;">ĐVT</th>
                        <th style="width: 80px;">Số Lượng</th>
                        <th style="width: 135px; text-align: right;" class="text-end">Đơn Giá Gốc</th>
                        <th style="width: 175px; text-align: right;" class="text-end">
                            Giá Sau Giảm <c:if test="${hasVoucher and discountPct > 0}"><span class="badge bg-success-subtle text-success border border-success-subtle ms-1">(-${discountPct}%)</span></c:if>
                        </th>
                        <th style="width: 155px; text-align: right;" class="text-end">Thành Tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${hoaDon != null and not empty hoaDon.chiTietList}">
                            <c:forEach var="item" items="${hoaDon.chiTietList}" varStatus="st">
                                <c:choose>
                                    <c:when test="${hasVoucher and discountPct > 0}">
                                        <c:set var="discountedPrice" value="${Math.round(item.donGia * (1.0 - (discountPct / 100.0)))}" />
                                        <c:set var="lineTotal" value="${discountedPrice * item.soLuong}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="discountedPrice" value="${item.donGia}" />
                                        <c:set var="lineTotal" value="${item.donGia * item.soLuong}" />
                                    </c:otherwise>
                                </c:choose>
                                <tr>
                                    <td class="text-center text-muted fw-semibold">${st.index + 1}</td>
                                    <td class="text-center">
                                        <img src="${pageContext.request.contextPath}/${item.hinhAnh}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark">${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                    </td>
                                    <td class="text-center font-mono">
                                        <span class="badge bg-light text-primary border px-2 py-1 rounded-2">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                    </td>
                                    <td class="text-center text-muted">Cái</td>
                                    <td class="text-center fw-bold text-dark">${item.soLuong}</td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${discountPct}%</small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end fw-bold font-mono" style="white-space: nowrap; color: #dc2626; font-size: 0.98rem;">
                                        <fmt:formatNumber value="${lineTotal}" type="number" groupingUsed="true" /> đồng
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${items}" varStatus="st">
                                <c:choose>
                                    <c:when test="${hasVoucher and discountPct > 0}">
                                        <c:set var="discountedPrice" value="${Math.round(item.giaBan * (1.0 - (discountPct / 100.0)))}" />
                                        <c:set var="lineTotal" value="${discountedPrice * item.soLuong}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="discountedPrice" value="${item.giaBan}" />
                                        <c:set var="lineTotal" value="${item.giaBan * item.soLuong}" />
                                    </c:otherwise>
                                </c:choose>
                                <tr>
                                    <td class="text-center text-muted fw-semibold">${st.index + 1}</td>
                                    <td class="text-center">
                                        <img src="${pageContext.request.contextPath}/assets/img/product-1.png" alt="${fn:escapeXml(item.tenSanPham)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;">
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark">${fn:escapeXml(item.tenSanPham)}</div>
                                    </td>
                                    <td class="text-center font-mono">
                                        <span class="badge bg-light text-primary border px-2 py-1 rounded-2">SP${String.format("%03d", item.maSanPham)}</span>
                                    </td>
                                    <td class="text-center text-muted">Cái</td>
                                    <td class="text-center fw-bold text-dark">${item.soLuong}</td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${discountPct}%</small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end fw-bold font-mono" style="white-space: nowrap; color: #dc2626; font-size: 0.98rem;">
                                        <fmt:formatNumber value="${lineTotal}" type="number" groupingUsed="true" /> đồng
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>\n\n        """
        text = text[:s_idx] + new_table_block + text[e_idx:]
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
        print("SUCCESS: order_invoice_v1.jsp table updated!")
    else:
        print("ERROR: could not find table bounds in order_invoice_v1.jsp")

def update_order_invoice_v2():
    path = 'src/main/webapp/views/client/order_invoice_v2.jsp'
    with open(path, 'r', encoding='utf-8') as f:
        text = f.read()

    # 1. Update Avatar and Badge
    old_avatar = """            <!-- Avatar Khách hàng gắn với tài khoản ID Customer -->
            <div class="d-flex align-items-center gap-3 mb-3.5 p-3 bg-white rounded-4 border shadow-xs" style="border: 1.5px solid #bfdbfe !important;">
                <c:set var="invCustId" value="${hoaDon != null ? hoaDon.maNguoiDung : (customer != null ? customer.maNguoiDung : order.maNguoiDung)}" />
                <c:set var="invCustName" value="${hoaDon != null ? hoaDon.tenKhachHang : (customer != null ? customer.hoTen : 'Khách Hàng')}" />
                <c:set var="invCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/${invCustId != null ? invCustId : 2}_datnguyen.jpg" />
                <c:set var="invCustFallback" value="https://ui-avatars.com/api/?name=${fn:escapeXml(invCustName)}&background=059669&color=fff&bold=true" />
                <img src="${invCustAvatar}" class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0" width="56" height="56" style="width: 56px !important; height: 56px !important; object-fit: cover !important;" alt="${fn:escapeXml(invCustName)}" onerror="this.onerror=null;this.src='${invCustFallback}';">
                <div>
                    <h5 class="mb-0 fw-bold text-dark">${fn:escapeXml(invCustName)}</h5>
                    <div class="d-flex align-items-center gap-2 mt-1">
                        <span class="badge bg-primary text-white font-mono px-2.5 py-0.5 rounded-pill" style="font-size: 0.72rem;">Customer ID: #${invCustId != null ? invCustId : 2}</span>
                        <span class="badge bg-success bg-opacity-15 text-success border border-success border-opacity-30 px-2.5 py-0.5 rounded-pill fw-bold" style="font-size: 0.72rem;"><i class="bi bi-patch-check-fill me-1"></i>Tài khoản xác thực</span>
                    </div>
                </div>
            </div>"""

    new_avatar = """            <!-- Avatar Khách hàng gắn với tài khoản ID Customer -->
            <div class="d-flex align-items-center gap-3 mb-3.5 p-3 bg-white rounded-4 border shadow-xs" style="border: 1.5px solid #bfdbfe !important;">
                <c:set var="invCustId" value="${hoaDon != null ? hoaDon.maNguoiDung : (customer != null ? customer.maNguoiDung : order.maNguoiDung)}" />
                <c:set var="invCustName" value="${hoaDon != null ? hoaDon.tenKhachHang : (customer != null ? customer.hoTen : 'Nguyễn Tiến Đạt')}" />
                <c:set var="invCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                <c:if test="${customer != null and not empty customer.hinhAnh and not fn:contains(customer.avatarUrl, 'default-avatar')}">
                    <c:set var="invCustAvatar" value="${fn:startsWith(customer.avatarUrl, 'http') ? customer.avatarUrl : pageContext.request.contextPath.concat('/').concat(customer.avatarUrl)}" />
                </c:if>
                <img src="${invCustAvatar}" class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0" width="56" height="56" style="width: 56px !important; height: 56px !important; object-fit: cover !important;" alt="${fn:escapeXml(invCustName)}" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                <div>
                    <h5 class="mb-0 fw-bold text-dark">${fn:escapeXml(invCustName)}</h5>
                    <div class="d-flex align-items-center gap-2 mt-1">
                        <span class="badge bg-primary text-white font-mono px-2.5 py-0.5 rounded-pill" style="font-size: 0.72rem;">Customer ID: #${invCustId != null ? invCustId : 2}</span>
                        <span class="badge d-inline-flex align-items-center gap-1 font-semibold" style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1.5px solid #a7f3d0 !important; font-size: 0.75rem; padding: 4px 10px; border-radius: 9999px;"><i class="bi bi-patch-check-fill text-success"></i>Tài khoản xác thực</span>
                    </div>
                </div>
            </div>"""

    if old_avatar in text:
        text = text.replace(old_avatar, new_avatar)
        print("SUCCESS: order_invoice_v2.jsp avatar updated!")
    else:
        print("WARNING: old_avatar not found in order_invoice_v2.jsp")

    # 2. Replace Table Block
    start_tag = '<!-- Product Table -->'
    end_tag = '<!-- Summary & In Words -->'
    s_idx = text.find(start_tag)
    e_idx = text.find(end_tag)
    if s_idx != -1 and e_idx != -1:
        new_table_block = """<!-- Calculation of Real Voucher Discount -->
        <c:set var="hasVoucher" value="${(hoaDon != null and hoaDon.tienGiam != null and hoaDon.tienGiam > 0) or (order != null and order.maGiamGia != null and order.maGiamGia > 0) or (voucher != null)}" />
        <c:set var="discountPct" value="0" />
        <c:if test="${hasVoucher}">
            <c:choose>
                <c:when test="${hoaDon != null and hoaDon.tienGiam != null and hoaDon.tienGiam > 0 and hoaDon.tongTienHang != null and hoaDon.tongTienHang > 0}">
                    <c:set var="discountPct" value="${Math.round((hoaDon.tienGiam * 100.0) / hoaDon.tongTienHang)}" />
                </c:when>
                <c:when test="${voucher != null and voucher.loaiGiamGia == 1}">
                    <c:set var="discountPct" value="${voucher.giaTriGiam.intValue()}" />
                </c:when>
            </c:choose>
        </c:if>

        <!-- Product Table -->
        <div class="table-invoice-wrap">
            <table class="table-invoice">
                <thead>
                    <tr>
                        <th style="width: 50px;">STT</th>
                        <th style="width: 65px;">Hình Ảnh</th>
                        <th style="min-width: 200px; text-align: left;">Tên Hàng Hóa, Dịch Vụ</th>
                        <th style="width: 90px;">Mã SP</th>
                        <th style="width: 65px;">ĐVT</th>
                        <th style="width: 75px;">Số Lượng</th>
                        <th style="width: 125px; text-align: right;" class="text-end">Đơn Giá Gốc</th>
                        <th style="width: 155px; text-align: right;" class="text-end">
                            Giá Sau Giảm <c:if test="${hasVoucher and discountPct > 0}"><span class="badge bg-success-subtle text-success border border-success-subtle ms-1">(-${discountPct}%)</span></c:if>
                        </th>
                        <th style="width: 75px; text-align: center;" class="text-center">Thuế VAT</th>
                        <th style="width: 110px; text-align: right;" class="text-end">Tiền Thuế</th>
                        <th style="width: 145px; text-align: right;" class="text-end">Thành Tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${hoaDon != null and not empty hoaDon.chiTietList}">
                            <c:forEach var="item" items="${hoaDon.chiTietList}" varStatus="st">
                                <c:choose>
                                    <c:when test="${hasVoucher and discountPct > 0}">
                                        <c:set var="discountedPrice" value="${Math.round(item.donGia * (1.0 - (discountPct / 100.0)))}" />
                                        <c:set var="lineTotal" value="${discountedPrice * item.soLuong}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="discountedPrice" value="${item.donGia}" />
                                        <c:set var="lineTotal" value="${item.donGia * item.soLuong}" />
                                    </c:otherwise>
                                </c:choose>
                                <c:set var="finalItemImgUrl" value="${pageContext.request.contextPath}/${item.hinhAnh}" />
                                <tr>
                                    <td class="text-center text-muted fw-semibold">${st.index + 1}</td>
                                    <td class="text-center">
                                        <img src="${finalItemImgUrl}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark">${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                    </td>
                                    <td class="text-center font-mono">
                                        <span class="badge bg-light text-primary border px-2 py-1 rounded-2">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                    </td>
                                    <td class="text-center text-muted">Cái</td>
                                    <td class="text-center fw-bold text-dark">${item.soLuong}</td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${discountPct}%</small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center font-mono text-secondary small">${not empty item.thueSuatVat ? item.thueSuatVat : '8%'}</td>
                                    <td class="text-end font-mono text-muted small" style="white-space: nowrap;">
                                        <fmt:formatNumber value="${item.tienThueVat != null ? item.tienThueVat : (lineTotal * 8) / 108}" type="number" groupingUsed="true" /> đồng
                                    </td>
                                    <td class="text-end fw-bold font-mono" style="white-space: nowrap; color: #dc2626; font-size: 0.98rem;">
                                        <fmt:formatNumber value="${lineTotal}" type="number" groupingUsed="true" /> đồng
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${items}" varStatus="st">
                                <c:choose>
                                    <c:when test="${hasVoucher and discountPct > 0}">
                                        <c:set var="discountedPrice" value="${Math.round(item.giaBan * (1.0 - (discountPct / 100.0)))}" />
                                        <c:set var="lineTotal" value="${discountedPrice * item.soLuong}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="discountedPrice" value="${item.giaBan}" />
                                        <c:set var="lineTotal" value="${item.giaBan * item.soLuong}" />
                                    </c:otherwise>
                                </c:choose>
                                <c:set var="finalItemImgUrl" value="${pageContext.request.contextPath}/assets/img/product-1.png" />
                                <tr>
                                    <td class="text-center text-muted fw-semibold">${st.index + 1}</td>
                                    <td class="text-center">
                                        <img src="${finalItemImgUrl}" alt="${fn:escapeXml(item.tenSanPham)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;">
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark">${fn:escapeXml(item.tenSanPham)}</div>
                                    </td>
                                    <td class="text-center font-mono">
                                        <span class="badge bg-light text-primary border px-2 py-1 rounded-2">SP${String.format("%03d", item.maSanPham)}</span>
                                    </td>
                                    <td class="text-center text-muted">Cái</td>
                                    <td class="text-center fw-bold text-dark">${item.soLuong}</td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true" /> đồng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${discountPct}%</small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.giaBan}" type="number" groupingUsed="true" /> đồng</span>
                                                <small class="badge bg-light text-secondary border ms-1" style="font-size: 0.72rem;">Không áp mã</small>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center font-mono text-secondary small">8%</td>
                                    <td class="text-end font-mono text-muted small" style="white-space: nowrap;">
                                        <fmt:formatNumber value="${(lineTotal * 8) / 108}" type="number" groupingUsed="true" /> đồng
                                    </td>
                                    <td class="text-end fw-bold font-mono" style="white-space: nowrap; color: #dc2626; font-size: 0.98rem;">
                                        <fmt:formatNumber value="${lineTotal}" type="number" groupingUsed="true" /> đồng
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>\n\n        """
        text = text[:s_idx] + new_table_block + text[e_idx:]
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
        print("SUCCESS: order_invoice_v2.jsp table updated!")
    else:
        print("ERROR: could not find table bounds in order_invoice_v2.jsp")

update_order_invoice_v1()
update_order_invoice_v2()

