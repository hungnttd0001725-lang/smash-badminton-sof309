const fs = require('fs');

// ==========================================
// 1. UPDATE MANAGE_WARRANTY_V2.JSP
// ==========================================
function updateManageWarrantyV2() {
    let content = fs.readFileSync('src/main/webapp/views/admin/manage_warranty_v2.jsp', 'utf8');

    // Turn off autocomplete on search form and input
    const oldFormRegex = /<form action="\${pageContext\.request\.contextPath}\/admin\/warranty" method="GET" class="row g-2 align-items-center"[^>]*>[\s\S]*?<input type="text"[\s\S]*?name="serial"[\s\S]*?id="techWarrantySearchInputV2"[\s\S]*?>/;
    const newFormPart = `<form action="\${pageContext.request.contextPath}/admin/warranty" method="GET" class="row g-2 align-items-center" id="techSearchFormV2" autocomplete="off">
                                            <div class="col-md-9">
                                                <div class="input-group input-group-lg">
                                                    <span class="input-group-text border-end-0 rounded-start-pill text-info"
                                                        style="background: rgba(11, 18, 33, 0.95); border-color: rgba(56, 189, 248, 0.3);"><i
                                                            class="bi bi-upc-scan"></i></span>
                                                    <input type="text" name="serial" id="techWarrantySearchInputV2"
                                                        value="\${fn:escapeXml(param.serial)}"
                                                        class="form-control border-start-0 rounded-end-pill font-monospace fs-6 text-white"
                                                        style="background: rgba(11, 18, 33, 0.95); border-color: rgba(56, 189, 248, 0.3);"
                                                        placeholder="Gõ mã BH0001, APAC595, DH1, tên khách hàng hoặc SĐT để tra cứu thời hạn tức thì..."
                                                        autocomplete="one-time-code"
                                                        autocorrect="off"
                                                        autocapitalize="off"
                                                        spellcheck="false"
                                                        data-lpignore="true"
                                                        onkeyup="instantFilterWarrantyTableV2(this.value)">`;

    content = content.replace(oldFormRegex, newFormPart);

    // Replace table section
    const startMarker = '<!-- BẢNG DANH SÁCH BẢO HÀNH CUNG CẤP ĐẦY ĐỦ 2 MÃ -->';
    const endMarker = '</main>';
    const startIndex = content.indexOf(startMarker);
    const endIndex = content.indexOf(endMarker);

    if (startIndex !== -1 && endIndex !== -1) {
        const replacementTable = `<!-- BẢNG DANH SÁCH BẢO HÀNH GỘP THEO ĐƠN HÀNG (ORDER-CENTRIC V2) -->
                                <div class="card border-0 rounded-4 shadow-sm overflow-hidden admin-glass-card mb-4"
                                    style="background: rgba(15, 23, 42, 0.85); border: 1px solid rgba(56, 189, 248, 0.25) !important;">
                                    <div class="card-header p-3 d-flex justify-content-between align-items-center flex-wrap gap-2"
                                        style="background: rgba(11, 18, 33, 0.95) !important; border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;">
                                        <div class="d-flex align-items-center gap-2">
                                            <h6 class="fw-bold mb-0 text-white"><i
                                                    class="bi bi-shield-lock-fill text-info me-2"></i>Sổ Bộ Bảo Hành Theo Đơn Hàng (\${not empty uniqueOrdersCount ? uniqueOrdersCount : fn:length(orderWarrantiesMap)})</h6>
                                            <span class="badge px-2 py-1 font-monospace small"
                                                style="background: rgba(255,255,255,0.05); color: #38bdf8; border: 1px solid rgba(56,189,248,0.3);">
                                                \${fn:length(warranties)} Cây Vợt Khắc Laser
                                            </span>
                                        </div>
                                        <div class="d-flex gap-2 flex-wrap">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle px-2.5 py-1.5 rounded-pill"><i
                                                    class="bi bi-check-circle me-1"></i>Đổi mới / Hiệu lực: \${activeCount}</span>
                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle px-2.5 py-1.5 rounded-pill"><i
                                                    class="bi bi-hourglass-split me-1"></i>Gửi hãng giám định: \${processingCount}</span>
                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1.5 rounded-pill"><i
                                                    class="bi bi-shield-x me-1"></i>Từ chối va chạm: \${rejectedCount}</span>
                                        </div>
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-hover align-middle mb-0 admin-table-luxury"
                                            id="adminWarrantyTableV2" style="min-width: 1050px;">
                                            <thead style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.12); color: #cbd5e1;">
                                                <tr>
                                                    <th class="ps-4 text-center text-nowrap" style="width: 120px; min-width: 110px; white-space: nowrap !important;">MÃ ĐƠN</th>
                                                    <th class="text-start" style="min-width: 220px;">KHÁCH HÀNG &amp; SĐT</th>
                                                    <th style="min-width: 280px;">SẢN PHẨM &amp; SỐ LƯỢNG</th>
                                                    <th class="text-end text-nowrap" style="width: 160px; min-width: 150px; white-space: nowrap !important;">TỔNG TIỀN &amp; NGÀY MUA</th>
                                                    <th class="text-center text-nowrap" style="width: 160px; min-width: 150px; white-space: nowrap !important;">TRẠNG THÁI CHUNG</th>
                                                    <th class="text-center pe-4 text-nowrap" style="width: 220px; min-width: 210px; white-space: nowrap !important;">THAO TÁC BẢO HÀNH</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:choose>
                                                    <c:when test="\${not empty orderWarrantiesMap}">
                                                        <c:forEach var="entry" items="\${orderWarrantiesMap}">
                                                            <c:set var="orderId" value="\${entry.key}" />
                                                            <c:set var="orderRackets" value="\${entry.value}" />
                                                            <c:set var="orderObj" value="\${orderMap[orderId]}" />
                                                            <c:set var="firstRacket" value="\${orderRackets[0]}" />

                                                            <!-- Resolve Customer Info & Avatar -->
                                                            <c:set var="custObj" value="\${orderObj != null ? userMap[orderObj.maNguoiDung] : userMap[firstRacket.maKhachHang]}" />
                                                            <c:set var="custName" value="\${not empty custObj ? custObj.hoTen : (not empty firstRacket.hoTenKhachHang ? firstRacket.hoTenKhachHang : 'Khách hàng')}" />
                                                            <c:set var="custPhone" value="\${not empty custObj and not empty custObj.soDienThoai ? custObj.soDienThoai : firstRacket.soDienThoai}" />
                                                            <c:set var="custAvatar" value="" />
                                                            <c:choose>
                                                                <c:when test="\${not empty custObj and not empty custObj.hinhAnh}">
                                                                    <c:set var="custAvatar" value="\${fn:startsWith(custObj.hinhAnh, 'http') ? custObj.hinhAnh : pageContext.request.contextPath.concat('/').concat(custObj.hinhAnh)}" />
                                                                </c:when>
                                                                <c:when test="\${not empty custObj and not empty custObj.avatarUrl and not fn:endsWith(custObj.avatarUrl, 'default-avatar.svg')}">
                                                                    <c:set var="custAvatar" value="\${fn:startsWith(custObj.avatarUrl, 'http') ? custObj.avatarUrl : pageContext.request.contextPath.concat('/').concat(custObj.avatarUrl)}" />
                                                                </c:when>
                                                            </c:choose>

                                                            <!-- Check Overall Status for Order -->
                                                            <c:set var="hasProcessing" value="false" />
                                                            <c:set var="hasRejected" value="false" />
                                                            <c:forEach var="rk" items="\${orderRackets}">
                                                                <c:if test="\${rk.trangThai == 'DANG_XU_LY'}">
                                                                    <c:set var="hasProcessing" value="true" />
                                                                </c:if>
                                                                <c:if test="\${rk.trangThai == 'TU_CHOI_DO_VA_CHAM' || rk.trangThai == 'TU_CHOI_BAO_HANH'}">
                                                                    <c:set var="hasRejected" value="true" />
                                                                </c:if>
                                                            </c:forEach>

                                                            <!-- Concatenate search data for real-time filter -->
                                                            <c:set var="rowSearchData" value="dh\${orderId} \${fn:toLowerCase(custName)} \${custPhone}" />
                                                            <c:forEach var="rk" items="\${orderRackets}">
                                                                <c:set var="rowSearchData" value="\${rowSearchData} \${fn:toLowerCase(rk.maPhieuBaoHanh)} \${fn:toLowerCase(rk.serialVot)} \${fn:toLowerCase(rk.tenSanPham)}" />
                                                            </c:forEach>

                                                            <tr class="warranty-row-v2" data-search="\${rowSearchData}">
                                                                <!-- 1. MÃ ĐƠN -->
                                                                <td class="ps-4 text-center text-nowrap" style="white-space: nowrap !important;">
                                                                    <span class="badge font-mono fw-bold"
                                                                        style="background: rgba(11, 18, 33, 0.95); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4); font-size: 0.85rem; padding: 6px 12px; border-radius: 8px;">
                                                                        #DH\${orderId}
                                                                    </span>
                                                                    <c:if test="\${not empty orderObj and not empty orderObj.phuongThucThanhToan}">
                                                                        <div class="text-white-50 small mt-1 font-mono" style="font-size: 0.7rem;">\${orderObj.phuongThucThanhToan}</div>
                                                                    </c:if>
                                                                </td>

                                                                <!-- 2. KHÁCH HÀNG & SĐT (Avatar tròn) -->
                                                                <td class="text-start">
                                                                    <div class="d-flex align-items-center gap-2">
                                                                        <div class="position-relative flex-shrink-0" style="width: 36px; height: 36px;">
                                                                            <c:choose>
                                                                                <c:when test="\${not empty custAvatar}">
                                                                                    <img src="\${custAvatar}" alt="\${fn:escapeXml(custName)}" class="rounded-circle border border-secondary shadow-xs" style="width: 36px; height: 36px; object-fit: cover;" onerror="this.style.display='none';this.nextElementSibling.style.display='flex';">
                                                                                    <div class="rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold justify-content-center align-items-center shadow-xs" style="width: 36px; height: 36px; font-size: 13px; display: none;">\${fn:substring(custName, 0, 1)}</div>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <div class="rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold d-flex justify-content-center align-items-center shadow-xs" style="width: 36px; height: 36px; font-size: 13px;">\${fn:substring(custName, 0, 1)}</div>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </div>
                                                                        <div class="min-w-0">
                                                                            <div class="fw-bold text-white text-truncate" style="max-width: 170px;" title="\${fn:escapeXml(custName)}">\${custName}</div>
                                                                            <c:if test="\${not empty custPhone}">
                                                                                <div class="text-white-50 small font-mono" style="font-size: 0.73rem;"><i class="bi bi-telephone me-1 text-info"></i>\${custPhone}</div>
                                                                            </c:if>
                                                                        </div>
                                                                    </div>
                                                                </td>

                                                                <!-- 3. SẢN PHẨM & SỐ LƯỢNG -->
                                                                <td>
                                                                    <div class="fw-bold text-white text-truncate" style="max-width: 270px;" title="\${fn:escapeXml(firstRacket.tenSanPham)}">
                                                                        \${fn:escapeXml(firstRacket.tenSanPham)}
                                                                        <c:if test="\${fn:length(orderRackets) > 1}">
                                                                            <span class="badge ms-1" style="background: rgba(255,255,255,0.08); color: #cbd5e1; border: 1px solid rgba(255,255,255,0.15); font-size: 0.72rem; font-weight: 600; border-radius: 8px; padding: 2px 7px;">
                                                                                + \${fn:length(orderRackets) - 1} sản phẩm khác
                                                                            </span>
                                                                        </c:if>
                                                                    </div>
                                                                    <div class="d-flex align-items-center gap-1.5 mt-1 flex-wrap">
                                                                        <span class="badge font-mono" style="background: rgba(16, 185, 129, 0.15); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.35); font-size: 0.72rem; font-weight: 700; border-radius: 6px; padding: 2px 8px;">
                                                                            <i class="bi bi-patch-check-fill me-1"></i>Tổng: \${fn:length(orderRackets)} Vợt Khắc Laser
                                                                        </span>
                                                                        <span class="text-white-50 small font-mono" style="font-size: 0.72rem;">
                                                                            BH: \${firstRacket.thoiHanThang} Tháng
                                                                        </span>
                                                                    </div>
                                                                </td>

                                                                <!-- 4. TỔNG TIỀN & NGÀY MUA -->
                                                                <td class="text-end text-nowrap" style="white-space: nowrap !important;">
                                                                    <c:choose>
                                                                        <c:when test="\${not empty orderObj}">
                                                                            <div class="fw-bold text-warning font-mono" style="font-size: 0.95rem;">
                                                                                <fmt:formatNumber value="\${orderObj.tongTien}" type="number" groupingUsed="true" /> đ
                                                                            </div>
                                                                            <div class="text-white-50 small font-mono" style="font-size: 0.73rem;">
                                                                                \${orderObj.ngayDatFormatted}
                                                                            </div>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <div class="fw-bold text-white font-mono" style="font-size: 0.9rem;">
                                                                                Đơn Hàng #\${orderId}
                                                                            </div>
                                                                            <div class="text-white-50 small font-mono" style="font-size: 0.73rem;">
                                                                                \${firstRacket.ngayDatHangFormatted}
                                                                            </div>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>

                                                                <!-- 5. TRẠNG THÁI CHUNG -->
                                                                <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                                    <c:choose>
                                                                        <c:when test="\${hasProcessing}">
                                                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-3 py-1.5 fw-bold" style="font-size: 0.78rem;">
                                                                                <i class="bi bi-hourglass-split me-1"></i>Đang Giám Định
                                                                            </span>
                                                                        </c:when>
                                                                        <c:when test="\${hasRejected}">
                                                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-3 py-1.5 fw-bold" style="font-size: 0.78rem;">
                                                                                <i class="bi bi-shield-x me-1"></i>Từ Chối Va Chạm
                                                                            </span>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-1.5 fw-bold" style="font-size: 0.78rem;">
                                                                                <i class="bi bi-shield-check me-1"></i>Đổi Mới / Hiệu Lực
                                                                            </span>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>

                                                                <!-- 6. THAO TÁC BẢO HÀNH -->
                                                                <td class="text-center pe-4 text-nowrap" style="white-space: nowrap !important;">
                                                                    <button type="button" 
                                                                            class="btn btn-sm text-white font-bold text-xs px-3.5 py-2 rounded-xl shadow-md d-inline-flex align-items-center gap-1.5 text-nowrap"
                                                                            style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border: 1px solid rgba(56, 189, 248, 0.4); box-shadow: 0 4px 14px rgba(2, 132, 199, 0.35);"
                                                                            data-bs-toggle="modal" 
                                                                            data-bs-target="#adminOrderWarrantyModalV2_\${orderId}"
                                                                            title="Xem chi tiết bảo hành \${fn:length(orderRackets)} cây vợt của đơn hàng này">
                                                                        <i class="bi bi-shield-check fs-6 text-info"></i>
                                                                        <span>Xem Bảo Hành (\${fn:length(orderRackets)} Vợt)</span>
                                                                    </button>
                                                                </td>
                                                            </tr>

                                                            <!-- MODAL V2 CHO ĐƠN HÀNG #DH... -->
                                                            <div class="modal fade" id="adminOrderWarrantyModalV2_\${orderId}" tabindex="-1" aria-hidden="true">
                                                                <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
                                                                    <div class="modal-content border-0 shadow-lg text-white" style="border-radius: 20px; background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.35) !important;">
                                                                        <div class="modal-header" style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%); border-bottom: 1px solid rgba(56, 189, 248, 0.25); border-top-left-radius: 20px; border-top-right-radius: 20px;">
                                                                            <div class="d-flex align-items-center gap-2">
                                                                                <i class="bi bi-shield-lock-fill fs-4 text-warning"></i>
                                                                                <div>
                                                                                    <h5 class="modal-title fw-bold mb-0 text-white">Hồ Sơ Bảo Hành Serial Laser - Đơn Hàng #DH\${orderId}</h5>
                                                                                    <span class="small text-white-50" style="font-size: 0.78rem;">Mã Serial Khắc Laser Nón Vợt &amp; Mã Bảo Hành Sản Phẩm Chính Hãng</span>
                                                                                </div>
                                                                            </div>
                                                                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                                                        </div>
                                                                        <div class="modal-body p-4" style="background: #0b1221;">
                                                                            <!-- Dải tóm tắt đơn hàng -->
                                                                            <div class="mb-3 d-flex justify-content-between align-items-center flex-wrap gap-2 p-3 rounded-3" style="background: rgba(15, 23, 42, 0.9); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                                <div>
                                                                                    <span class="text-white-50 small">Khách hàng:</span> <strong class="text-white">\${custName}</strong>
                                                                                    <c:if test="\${not empty custPhone}">
                                                                                        <span class="mx-2 text-white-50">|</span>
                                                                                        <span class="text-white-50 small">SĐT:</span> <strong class="text-info font-mono">\${custPhone}</strong>
                                                                                    </c:if>
                                                                                    <span class="mx-2 text-white-50">|</span>
                                                                                    <span class="text-white-50 small">Ngày đặt:</span> <strong class="text-white font-mono">\${orderObj != null ? orderObj.ngayDatFormatted : firstRacket.ngayDatHangFormatted}</strong>
                                                                                </div>
                                                                                <div>
                                                                                    <span class="badge px-2.5 py-1 font-mono" style="background: rgba(56, 189, 248, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.3);">Đơn Hàng #DH\${orderId}</span>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Danh sách từng cây vợt trong đơn hàng -->
                                                                            <div class="d-flex flex-column gap-3">
                                                                                <c:forEach var="w" items="\${orderRackets}">
                                                                                    <c:set var="wImg" value="\${not empty w.anhSanPham ? (fn:startsWith(w.anhSanPham, 'http') ? w.anhSanPham : pageContext.request.contextPath.concat('/').concat(w.anhSanPham)) : pageContext.request.contextPath.concat('/assets/img/products/default.jpg')}" />
                                                                                    <div class="p-3 rounded-3" style="background: rgba(15, 23, 42, 0.95); border: 1px solid rgba(56, 189, 248, 0.25);">
                                                                                        <div class="row g-3 align-items-center">
                                                                                            <!-- Thumbnail -->
                                                                                            <div class="col-sm-auto text-center">
                                                                                                <div style="width: 76px; height: 76px; background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.2); border-radius: 12px; display: flex; align-items: center; justify-content: center; padding: 4px;">
                                                                                                    <img src="\${wImg}" alt="\${fn:escapeXml(w.tenSanPham)}" style="max-height: 68px; max-width: 68px; object-fit: contain;" onerror="this.src='\${pageContext.request.contextPath}/assets/img/products/default.jpg'">
                                                                                                </div>
                                                                                            </div>
                                                                                            <!-- Tên Vợt, Thương hiệu -->
                                                                                            <div class="col-sm">
                                                                                                <div class="d-flex align-items-center gap-2 mb-1">
                                                                                                    <span class="badge py-0.5 px-2 font-mono" style="font-size: 0.7rem; background: rgba(56, 189, 248, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.3);">
                                                                                                        \${not empty w.thuongHieu ? w.thuongHieu : 'Chính Hãng'}
                                                                                                    </span>
                                                                                                    <span class="text-white-50 small font-mono">Mã SP: #\${w.maSanPham > 0 ? w.maSanPham : 1}</span>
                                                                                                </div>
                                                                                                <h6 class="fw-bold text-white mb-1">\${fn:escapeXml(w.tenSanPham)}</h6>
                                                                                                <div class="d-flex flex-wrap gap-2 text-white-50 small">
                                                                                                    <span>Thời hạn: <strong class="text-white font-mono">\${w.thoiHanThang} Tháng</strong></span>
                                                                                                    <span>&bull;</span>
                                                                                                    <span>Hết hạn: <strong class="text-white font-mono">\${w.ngayHetHanFormatted}</strong></span>
                                                                                                </div>
                                                                                            </div>
                                                                                            <!-- Badge số ngày còn lại & Trạng thái -->
                                                                                            <div class="col-sm-auto text-sm-end">
                                                                                                <div class="mb-1">
                                                                                                    <c:choose>
                                                                                                        <c:when test="\${w.soNgayConLai > 0}">
                                                                                                            <span class="badge px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem; background: rgba(16, 185, 129, 0.15); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.35);">
                                                                                                                <i class="bi bi-clock-history me-1"></i>\${w.thoiHanConLaiText}
                                                                                                            </span>
                                                                                                        </c:when>
                                                                                                        <c:otherwise>
                                                                                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem;">
                                                                                                                <i class="bi bi-x-circle me-1"></i>Đã hết hạn
                                                                                                            </span>
                                                                                                        </c:otherwise>
                                                                                                    </c:choose>
                                                                                                </div>
                                                                                                <div>
                                                                                                    <c:choose>
                                                                                                        <c:when test="\${w.trangThai == 'DANG_XU_LY'}">
                                                                                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                                <i class="bi bi-gear-wide-connected me-1"></i>Đang Giám Định
                                                                                                            </span>
                                                                                                        </c:when>
                                                                                                        <c:when test="\${w.trangThai == 'TU_CHOI_DO_VA_CHAM' || w.trangThai == 'TU_CHOI_BAO_HANH'}">
                                                                                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                                <i class="bi bi-x-circle-fill me-1"></i>Từ Chối Va Chạm
                                                                                                            </span>
                                                                                                        </c:when>
                                                                                                        <c:otherwise>
                                                                                                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                                <i class="bi bi-check-circle-fill me-1"></i>Đổi Vợt Mới
                                                                                                            </span>
                                                                                                        </c:otherwise>
                                                                                                    </c:choose>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>

                                                                                        <!-- 2 Mã Bảo Hành Độc Bản -->
                                                                                        <div class="mt-3 pt-3 border-top border-white border-opacity-10">
                                                                                            <div class="p-2.5 rounded-3" style="background: rgba(11, 18, 33, 0.95); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                                                <div class="row g-2">
                                                                                                    <div class="col-md-6">
                                                                                                        <label class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                            <i class="bi bi-qr-code text-info"></i> 1. MÃ TRA CỨU SERIAL LASER (NÓN VỢT):
                                                                                                        </label>
                                                                                                        <div class="d-flex align-items-center justify-content-between p-2 rounded-2" style="background: rgba(15, 23, 42, 0.9); border: 1px dashed rgba(56, 189, 248, 0.4);">
                                                                                                            <span class="font-mono fw-bolder text-info fs-6">\${fn:escapeXml(w.serialVot)}</span>
                                                                                                            <button type="button" class="btn btn-sm text-info ms-auto p-0 border-0"
                                                                                                                onclick="copyText('\${fn:escapeXml(w.serialVot)}')" title="Sao chép Mã Serial">
                                                                                                                <i class="bi bi-clipboard"></i>
                                                                                                            </button>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                    <div class="col-md-6">
                                                                                                        <label class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                            <i class="bi bi-shield-check text-success"></i> 2. MÃ PHIẾU BẢO HÀNH SẢN PHẨM:
                                                                                                        </label>
                                                                                                        <div class="d-flex align-items-center justify-content-between p-2 rounded-2" style="background: rgba(15, 23, 42, 0.9); border: 1px dashed rgba(16, 185, 129, 0.4);">
                                                                                                            <span class="font-mono fw-bolder text-success fs-6">\${fn:escapeXml(w.maPhieuBaoHanh)}</span>
                                                                                                            <button type="button" class="btn btn-sm text-success ms-auto p-0 border-0"
                                                                                                                onclick="copyText('\${fn:escapeXml(w.maPhieuBaoHanh)}')" title="Sao chép Mã Phiếu BH">
                                                                                                                <i class="bi bi-clipboard"></i>
                                                                                                            </button>
                                                                                                        </div>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>

                                                                                        <!-- Chi Tiết Biên Bản KTV & Nút Thao Tác Thẩm Định -->
                                                                                        <div class="mt-3 pt-2 d-flex justify-content-between align-items-center flex-wrap gap-2">
                                                                                            <div class="small">
                                                                                                <c:if test="\${not empty w.lyDoBaoHanh}">
                                                                                                    <span class="text-white-50">KH báo:</span> <strong class="text-danger me-2">\${fn:escapeXml(w.lyDoBaoHanh)}</strong>
                                                                                                </c:if>
                                                                                                <c:if test="\${not empty w.ketQuaThamDinh}">
                                                                                                    <span class="text-white-50">KTV:</span> <strong class="text-success">\${fn:escapeXml(w.ketQuaThamDinh)}</strong>
                                                                                                </c:if>
                                                                                                <c:if test="\${not empty w.ngayHenTra}">
                                                                                                    <span class="badge px-2 py-0.5 rounded-pill font-mono ms-2" style="background: rgba(56, 189, 248, 0.2); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4);">
                                                                                                        <i class="bi bi-calendar-check me-1"></i>Hẹn trả: \${w.ngayHenTraFormatted}
                                                                                                    </span>
                                                                                                </c:if>
                                                                                            </div>
                                                                                            <div>
                                                                                                <button type="button" 
                                                                                                        class="btn btn-sm btn-outline-info rounded-pill px-3 py-1.5 fw-bold shadow-xs d-inline-flex align-items-center gap-1"
                                                                                                        data-id="\${w.maBaoHanh}"
                                                                                                        data-code="\${fn:escapeXml(w.maPhieuBaoHanh)}"
                                                                                                        data-serial="\${fn:escapeXml(w.serialVot)}"
                                                                                                        data-product="\${fn:escapeXml(w.tenSanPham)}"
                                                                                                        data-status="\${fn:escapeXml(w.trangThai)}"
                                                                                                        data-assessment="\${fn:escapeXml(w.ketQuaThamDinh)}"
                                                                                                        data-remaining="\${w.thoiHanConLaiText}"
                                                                                                        data-hentra="\${w.ngayHenTraFormatted}"
                                                                                                        onclick="openAssessModalFromOrderModalV2(this, 'adminOrderWarrantyModalV2_\${orderId}')">
                                                                                                    <i class="bi bi-clipboard2-pulse"></i>
                                                                                                    <span>Thẩm Định &amp; Hẹn Trả</span>
                                                                                                </button>
                                                                                            </div>
                                                                                        </div>
                                                                                    </div>
                                                                                </c:forEach>
                                                                            </div>
                                                                        </div>
                                                                        <div class="modal-footer p-3 border-top border-white border-opacity-10" style="background: #0f172a;">
                                                                            <button type="button" class="btn btn-dark rounded-pill px-4 border border-secondary" data-bs-dismiss="modal">Đóng</button>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </c:forEach>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <tr>
                                                            <td colspan="6" class="text-center py-5 text-white-50">
                                                                <i class="bi bi-inbox fs-1 d-block mb-2 text-secondary"></i>
                                                                Không tìm thấy hồ sơ bảo hành nào phù hợp với từ khóa tra cứu.
                                                            </td>
                                                        </tr>
                                                    </c:otherwise>
                                                </c:choose>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
`;
        content = content.substring(0, startIndex) + replacementTable + '\n' + content.substring(endIndex);
    }

    // Add openAssessModalFromOrderModalV2 script if not present
    if (!content.includes('function openAssessModalFromOrderModalV2')) {
        const scriptFunc = `
        function openAssessModalFromOrderModalV2(btn, parentModalId) {
            var parentModalEl = document.getElementById(parentModalId);
            if (parentModalEl) {
                var modalInstance = bootstrap.Modal.getInstance(parentModalEl);
                if (modalInstance) {
                    modalInstance.hide();
                }
            }
            setTimeout(function() {
                openAssessModalV2(btn);
            }, 300);
        }
    `;
        content = content.replace('function openAssessModalV2(', scriptFunc + '\n                        function openAssessModalV2(');
    }

    fs.writeFileSync('src/main/webapp/views/admin/manage_warranty_v2.jsp', content, 'utf8');
    console.log('SUCCESS: Updated manage_warranty_v2.jsp');
}

// ==========================================
// 2. UPDATE WARRANTY_CLAIM_V1.JSP
// ==========================================
function updateWarrantyClaimV1() {
    let content = fs.readFileSync('src/main/webapp/views/client/warranty_claim_v1.jsp', 'utf8');

    // Turn off autocomplete on search input (Line 465 approx)
    content = content.replace(
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET"\r\n                                        class="row g-2">',
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET" class="row g-2" autocomplete="off">'
    );
    content = content.replace(
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET"\n                                        class="row g-2">',
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET" class="row g-2" autocomplete="off">'
    );

    // Disable autocomplete on search input
    content = content.replace(
        'placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\r\n                                                    required>',
        'placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\r\n                                                    autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\r\n                                                    required>'
    );
    content = content.replace(
        'placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\n                                                    required>',
        'placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\n                                                    autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\n                                                    required>'
    );

    // Turn off autocomplete on quick lookup input
    content = content.replace(
        'id="quickLookupInputV1"\r\n                                                class="form-control font-mono"',
        'id="quickLookupInputV1"\r\n                                                class="form-control font-mono"\r\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"'
    );
    content = content.replace(
        'id="quickLookupInputV1"\n                                                class="form-control font-mono"',
        'id="quickLookupInputV1"\n                                                class="form-control font-mono"\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"'
    );

    // Turn off autocomplete on mainWarrantyFormV1
    content = content.replace(
        'id="mainWarrantyFormV1">',
        'id="mainWarrantyFormV1" autocomplete="off">'
    );

    // Turn off autocomplete on formSerialV1
    content = content.replace(
        'id="formSerialV1"\r\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\r\n                                                required class="form-control font-mono fw-bold"',
        'id="formSerialV1"\r\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\r\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\r\n                                                required class="form-control font-mono fw-bold"'
    );
    content = content.replace(
        'id="formSerialV1"\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\n                                                required class="form-control font-mono fw-bold"',
        'id="formSerialV1"\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\n                                                required class="form-control font-mono fw-bold"'
    );

    // Replace the accordion block with Order Table + Modal
    const startMarker = '<!-- CHỌN & XEM BẢO HÀNH TỪ ĐƠN HÀNG ĐÃ MUA (V1) -->';
    const endMarker = '<!-- Main Body Layout -->';
    const startIndex = content.indexOf(startMarker);
    const endIndex = content.indexOf(endMarker);

    if (startIndex !== -1 && endIndex !== -1) {
        const replacementBlock = `<!-- CHỌN & XEM BẢO HÀNH TỪ ĐƠN HÀNG ĐÃ MUA (ORDER TABLE GIỐNG ORDER-HISTORY V1) -->
                        <c:if test="\${not empty myPurchasedRackets}">
                            <div class="my-rackets-box mb-4">
                                <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-3 pb-2 border-bottom">
                                    <div>
                                        <h5 class="fw-bold text-dark mb-1 d-flex align-items-center gap-2">
                                            <i class="bi bi-shield-check text-success"></i>
                                            Danh Sách Đơn Hàng &amp; Hồ Sơ Bảo Hành Serial Laser
                                        </h5>
                                        <p class="text-muted small mb-0">
                                            Hiển thị danh sách đơn hàng đã mua. Bấm <strong>"Xem Bảo Hành"</strong> để xem đầy đủ thông tin chi tiết từng cây vợt, mã khắc laser và điền tự động vào form bảo hành.
                                        </p>
                                    </div>
                                    <div>
                                        <span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3 py-2 fw-bold">
                                            <i class="bi bi-patch-check-fill me-1"></i>\${fn:length(myPurchasedRackets)} Cây Vợt Đã Cấp Mã Bảo Hành
                                        </span>
                                    </div>
                                </div>

                                <div class="table-responsive rounded-3 border bg-white shadow-xs">
                                    <table class="table table-hover align-middle mb-0" style="min-width: 900px;">
                                        <thead class="table-light">
                                            <tr>
                                                <th class="ps-4 text-center py-3 text-nowrap" style="width: 120px; white-space: nowrap !important;">MÃ ĐƠN</th>
                                                <th class="py-3 px-3" style="min-width: 280px;">SẢN PHẨM &amp; SỐ LƯỢNG</th>
                                                <th class="text-center py-3 text-nowrap" style="width: 140px; white-space: nowrap !important;">NGÀY MUA</th>
                                                <th class="text-end py-3 px-3 text-nowrap" style="width: 150px; white-space: nowrap !important;">TỔNG TIỀN</th>
                                                <th class="text-center py-3 px-3 text-nowrap" style="width: 150px; white-space: nowrap !important;">TRẠNG THÁI</th>
                                                <th class="pe-4 text-center py-3 px-3 text-nowrap" style="width: 200px; white-space: nowrap !important;">BẢO HÀNH SERIAL LASER</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="entry" items="\${orderRacketsMap}">
                                                <c:set var="orderId" value="\${entry.key}" />
                                                <c:set var="orderRackets" value="\${entry.value}" />
                                                <c:set var="currentOrder" value="\${userOrdersMap[orderId]}" />
                                                <c:set var="firstRacket" value="\${orderRackets[0]}" />

                                                <c:set var="hasProcessing" value="false" />
                                                <c:set var="allExpired" value="true" />
                                                <c:forEach var="r" items="\${orderRackets}">
                                                    <c:if test="\${r.trangThai == 'DANG_XU_LY'}">
                                                        <c:set var="hasProcessing" value="true" />
                                                    </c:if>
                                                    <c:if test="\${r.trangThai == 'HIEU_LUC' or r.soNgayConLai > 0}">
                                                        <c:set var="allExpired" value="false" />
                                                    </c:if>
                                                </c:forEach>

                                                <tr>
                                                    <!-- 1. MÃ ĐƠN -->
                                                    <td class="ps-4 text-center py-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <span class="badge font-mono fw-bold" style="background-color: #f1f5f9; color: #0f172a; border: 1.5px solid #cbd5e1; font-size: 0.82rem; padding: 6px 12px; border-radius: 8px;">
                                                            #DH\${orderId}
                                                        </span>
                                                    </td>

                                                    <!-- 2. SẢN PHẨM & SỐ LƯỢNG -->
                                                    <td class="py-3 px-3">
                                                        <div class="fw-bold text-dark text-truncate" style="max-width: 280px;" title="\${fn:escapeXml(firstRacket.tenSanPham)}">
                                                            \${fn:escapeXml(firstRacket.tenSanPham)}
                                                            <c:if test="\${fn:length(orderRackets) > 1}">
                                                                <span class="badge ms-1" style="background-color: #f1f5f9; color: #334155; border: 1px solid #cbd5e1; font-size: 0.72rem; font-weight: 600; border-radius: 8px; padding: 2px 7px;">
                                                                    + \${fn:length(orderRackets) - 1} sản phẩm khác
                                                                </span>
                                                            </c:if>
                                                        </div>
                                                        <div class="d-flex align-items-center gap-1.5 mt-1 flex-wrap">
                                                            <span class="badge font-mono" style="background-color: #ecfdf5; color: #047857; border: 1px solid #a7f3d0; font-size: 0.72rem; font-weight: 600; border-radius: 6px; padding: 2px 8px;">
                                                                <i class="bi bi-patch-check-fill me-1 text-success"></i>Tổng: \${fn:length(orderRackets)} Vợt Khắc Laser
                                                            </span>
                                                            <c:if test="\${not empty currentOrder and not empty currentOrder.phuongThucThanhToan}">
                                                                <span class="badge font-mono" style="background-color: #f8fafc; color: #475569; border: 1px solid #e2e8f0; font-size: 0.7rem; border-radius: 6px; padding: 2px 7px;">
                                                                    \${currentOrder.phuongThucThanhToan}
                                                                </span>
                                                            </c:if>
                                                        </div>
                                                    </td>

                                                    <!-- 3. NGÀY MUA -->
                                                    <td class="text-center py-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <div class="fw-bold text-dark text-xs font-mono">
                                                            <c:choose>
                                                                <c:when test="\${not empty currentOrder}">
                                                                    \${currentOrder.ngayDatFormatted}
                                                                </c:when>
                                                                <c:otherwise>
                                                                    \${firstRacket.ngayDatHangFormatted}
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                        <c:if test="\${not empty currentOrder and not empty currentOrder.gioDatFormatted}">
                                                            <div class="text-muted small font-mono" style="font-size: 0.72rem;">\${currentOrder.gioDatFormatted}</div>
                                                        </c:if>
                                                    </td>

                                                    <!-- 4. TỔNG TIỀN -->
                                                    <td class="text-end py-3 px-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <c:choose>
                                                            <c:when test="\${not empty currentOrder}">
                                                                <span class="fw-bold text-danger font-mono" style="font-size: 0.95rem;">
                                                                    <fmt:formatNumber value="\${currentOrder.tongTien}" type="number" groupingUsed="true" /> đ
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="text-muted font-mono small">Theo đơn hàng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>

                                                    <!-- 5. TRẠNG THÁI BẢO HÀNH -->
                                                    <td class="text-center py-3 px-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <c:choose>
                                                            <c:when test="\${hasProcessing}">
                                                                <span class="badge bg-warning text-dark border border-warning font-mono" style="font-size: 0.74rem;">
                                                                    <i class="bi bi-hourglass-split me-1"></i>Đang thẩm định
                                                                </span>
                                                            </c:when>
                                                            <c:when test="\${allExpired}">
                                                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle font-mono" style="font-size: 0.74rem;">
                                                                    <i class="bi bi-x-circle me-1"></i>Hết hạn
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge bg-success-subtle text-success border border-success-subtle font-mono" style="font-size: 0.74rem;">
                                                                    <i class="bi bi-shield-check me-1"></i>Còn hiệu lực
                                                                </span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>

                                                    <!-- 6. THAO TÁC XEM BẢO HÀNH -->
                                                    <td class="pe-4 text-center py-3 px-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <button type="button" 
                                                                class="btn btn-sm text-white font-bold text-xs px-3.5 py-2 rounded-xl shadow-md d-inline-flex align-items-center gap-1.5 eff-btn-shimmer text-nowrap"
                                                                style="background: linear-gradient(135deg, #059669 0%, #0d9488 100%); border: none; box-shadow: 0 4px 14px rgba(5, 150, 105, 0.25);"
                                                                data-bs-toggle="modal" 
                                                                data-bs-target="#clientOrderWarrantyModal_\${orderId}"
                                                                title="Bấm để xem toàn bộ thông tin sản phẩm và mã bảo hành laser của đơn hàng này">
                                                            <i class="bi bi-shield-check fs-6 text-white"></i>
                                                            <span>Xem Bảo Hành (\${fn:length(orderRackets)} Vợt)</span>
                                                        </button>
                                                    </td>
                                                </tr>

                                                <!-- MODAL XEM CHI TIẾT SẢN PHẨM & 2 MÃ BẢO HÀNH CHO ĐƠN HÀNG #DH... -->
                                                <div class="modal fade" id="clientOrderWarrantyModal_\${orderId}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
                                                        <div class="modal-content border-0 shadow-lg" style="border-radius: 20px;">
                                                            <div class="modal-header text-white" style="background: linear-gradient(135deg, #059669 0%, #047857 100%); border-top-left-radius: 20px; border-top-right-radius: 20px;">
                                                                <div class="d-flex align-items-center gap-2">
                                                                    <i class="bi bi-shield-lock-fill fs-4 text-warning"></i>
                                                                    <div>
                                                                        <h5 class="modal-title fw-bold mb-0">Hồ Sơ Bảo Hành Serial Laser - Đơn Hàng #DH\${orderId}</h5>
                                                                        <span class="small opacity-80" style="font-size: 0.78rem;">Mã Serial Khắc Laser Nón Vợt &amp; Mã Bảo Hành Sản Phẩm Chính Hãng</span>
                                                                    </div>
                                                                </div>
                                                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            </div>
                                                            <div class="modal-body p-4 bg-light">
                                                                <!-- Dải tóm tắt đơn hàng -->
                                                                <div class="mb-3 d-flex justify-content-between align-items-center flex-wrap gap-2 p-3 bg-white rounded-3 border">
                                                                    <div>
                                                                        <span class="text-muted small">Đơn hàng:</span> <strong class="text-dark font-mono">#DH\${orderId}</strong>
                                                                        <span class="mx-2 text-muted">|</span>
                                                                        <span class="text-muted small">Ngày đặt:</span> <strong class="text-dark font-mono">\${currentOrder != null ? currentOrder.ngayDatFormatted : firstRacket.ngayDatHangFormatted}</strong>
                                                                    </div>
                                                                    <div>
                                                                        <span class="badge bg-success-subtle text-success border border-success-subtle px-2.5 py-1 font-mono">\${fn:length(orderRackets)} Cây Vợt Khắc Laser</span>
                                                                    </div>
                                                                </div>

                                                                <!-- Danh sách từng cây vợt trong đơn hàng -->
                                                                <div class="d-flex flex-column gap-3">
                                                                    <c:forEach var="w" items="\${orderRackets}">
                                                                        <c:set var="wImg" value="\${not empty w.anhSanPham ? (fn:startsWith(w.anhSanPham, 'http') ? w.anhSanPham : pageContext.request.contextPath.concat('/').concat(w.anhSanPham)) : pageContext.request.contextPath.concat('/assets/img/products/default.jpg')}" />
                                                                        <div class="modal-product-card p-3">
                                                                            <div class="row g-3 align-items-center">
                                                                                <!-- Thumbnail -->
                                                                                <div class="col-sm-auto text-center">
                                                                                    <div class="modal-product-img-box">
                                                                                        <img src="\${wImg}" alt="\${fn:escapeXml(w.tenSanPham)}" onerror="this.src='\${pageContext.request.contextPath}/assets/img/products/default.jpg'">
                                                                                    </div>
                                                                                </div>
                                                                                <!-- Tên Vợt, Thương hiệu -->
                                                                                <div class="col-sm">
                                                                                    <div class="d-flex align-items-center gap-2 mb-1">
                                                                                        <span class="badge bg-success-subtle text-success border border-success-subtle py-0.5 px-2 font-mono" style="font-size: 0.7rem;">
                                                                                            \${not empty w.thuongHieu ? w.thuongHieu : 'Chính Hãng'}
                                                                                        </span>
                                                                                        <span class="text-muted small font-mono">Mã SP: #\${w.maSanPham > 0 ? w.maSanPham : 1}</span>
                                                                                    </div>
                                                                                    <h6 class="fw-bold text-dark mb-1">\${fn:escapeXml(w.tenSanPham)}</h6>
                                                                                    <div class="d-flex flex-wrap gap-2 text-muted small">
                                                                                        <span>Thời hạn: <strong class="text-dark font-mono">\${w.thoiHanThang} Tháng</strong></span>
                                                                                        <span>&bull;</span>
                                                                                        <span>Hết hạn: <strong class="text-dark font-mono">\${w.ngayHetHanFormatted}</strong></span>
                                                                                    </div>
                                                                                </div>
                                                                                <!-- Badge số ngày còn lại & Trạng thái -->
                                                                                <div class="col-sm-auto text-sm-end">
                                                                                    <div class="mb-1">
                                                                                        <c:choose>
                                                                                            <c:when test="\${w.soNgayConLai > 0}">
                                                                                                <span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem;">
                                                                                                    <i class="bi bi-clock-history me-1"></i>\${w.thoiHanConLaiText}
                                                                                                </span>
                                                                                            </c:when>
                                                                                            <c:otherwise>
                                                                                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem;">
                                                                                                    <i class="bi bi-x-circle me-1"></i>Đã hết hạn
                                                                                                </span>
                                                                                            </c:otherwise>
                                                                                        </c:choose>
                                                                                    </div>
                                                                                    <div>
                                                                                        <c:choose>
                                                                                            <c:when test="\${w.trangThai == 'DANG_XU_LY'}">
                                                                                                <span class="badge bg-warning text-dark border border-warning rounded-pill px-2.5 py-1 fw-bold font-mono" style="font-size: 0.72rem;">
                                                                                                    <i class="bi bi-hourglass-split me-1"></i>Đang Giám Định
                                                                                                </span>
                                                                                            </c:when>
                                                                                            <c:otherwise>
                                                                                                <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2.5 py-1 fw-bold font-mono" style="font-size: 0.72rem;">
                                                                                                    <i class="bi bi-shield-check me-1"></i>Còn Hiệu Lực
                                                                                                </span>
                                                                                            </c:otherwise>
                                                                                        </c:choose>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <!-- 2 Mã Bảo Hành Độc Bản: Mã Serial Khắc Laser & Mã Phiếu Bảo Hành -->
                                                                            <div class="mt-3 pt-3 border-top">
                                                                                <div class="dual-code-container">
                                                                                    <div class="row g-2">
                                                                                        <div class="col-md-6">
                                                                                            <label class="form-label text-muted small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                <i class="bi bi-qr-code text-primary"></i> 1. MÃ TRA CỨU SERIAL LASER (NÓN VỢT):
                                                                                            </label>
                                                                                            <div class="code-box-clean">
                                                                                                <span class="font-mono fw-bolder text-primary fs-6">\${fn:escapeXml(w.serialVot)}</span>
                                                                                                <button type="button" class="btn btn-sm text-secondary ms-auto p-0 border-0"
                                                                                                    onclick="copyLaserSerialV1('\${fn:escapeXml(w.serialVot)}')" title="Sao chép Mã Serial">
                                                                                                    <i class="bi bi-clipboard"></i>
                                                                                                </button>
                                                                                            </div>
                                                                                        </div>
                                                                                        <div class="col-md-6">
                                                                                            <label class="form-label text-muted small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                <i class="bi bi-shield-check text-success"></i> 2. MÃ PHIẾU BẢO HÀNH SẢN PHẨM:
                                                                                            </label>
                                                                                            <div class="code-box-clean">
                                                                                                <span class="font-mono fw-bolder text-success fs-6">\${fn:escapeXml(w.maPhieuBaoHanh)}</span>
                                                                                                <button type="button" class="btn btn-sm text-secondary ms-auto p-0 border-0"
                                                                                                    onclick="copyLaserSerialV1('\${fn:escapeXml(w.maPhieuBaoHanh)}')" title="Sao chép Mã Phiếu BH">
                                                                                                    <i class="bi bi-clipboard"></i>
                                                                                                </button>
                                                                                            </div>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Nút Thao Tác Điền Vào Form Yêu Cầu Thẩm Định -->
                                                                            <div class="mt-3 pt-2 text-end">
                                                                                <button type="button" 
                                                                                        class="btn btn-sm text-white font-medium d-inline-flex align-items-center gap-1 shadow-xs"
                                                                                        style="background-color: #059669; border: none; border-radius: 8px; font-size: 0.78rem; padding: 7px 16px;"
                                                                                        onclick="selectRacketFromModalV1('\${fn:escapeXml(w.serialVot)}', 'clientOrderWarrantyModal_\${orderId}')"
                                                                                        title="Điền thông tin cây vợt này vào Form yêu cầu bảo hành">
                                                                                    <i class="bi bi-magic"></i>
                                                                                    <span>Điền Vào Form Tra Cứu / Thẩm Định</span>
                                                                                </button>
                                                                            </div>
                                                                        </div>
                                                                    </c:forEach>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer p-3 bg-white border-top">
                                                                <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </c:if>
`;
        content = content.substring(0, startIndex) + replacementBlock + '\n' + content.substring(endIndex);
    }

    // Add selectRacketFromModalV1 JS helper if not present
    if (!content.includes('function selectRacketFromModalV1')) {
        const helperFunc = `
        function selectRacketFromModalV1(serial, modalId) {
            var modalEl = document.getElementById(modalId);
            if (modalEl) {
                var modalInstance = bootstrap.Modal.getInstance(modalEl);
                if (modalInstance) {
                    modalInstance.hide();
                }
            }
            setTimeout(function() {
                selectRacketToClaimV1(serial);
            }, 300);
        }
    `;
        content = content.replace('function selectRacketToClaimV1(', helperFunc + '\n        function selectRacketToClaimV1(');
    }

    fs.writeFileSync('src/main/webapp/views/client/warranty_claim_v1.jsp', content, 'utf8');
    console.log('SUCCESS: Updated warranty_claim_v1.jsp');
}

// ==========================================
// 3. UPDATE WARRANTY_CLAIM_V2.JSP
// ==========================================
function updateWarrantyClaimV2() {
    let content = fs.readFileSync('src/main/webapp/views/client/warranty_claim_v2.jsp', 'utf8');

    // Turn off autocomplete on search input (Line 630 approx)
    content = content.replace(
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET"\r\n                                        class="row g-2 mb-3">',
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET" class="row g-2 mb-3" autocomplete="off">'
    );
    content = content.replace(
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET"\n                                        class="row g-2 mb-3">',
        '<form action="${pageContext.request.contextPath}/warranty/claim" method="GET" class="row g-2 mb-3" autocomplete="off">'
    );

    // Disable autocomplete on search input id="searchSerialInput"
    content = content.replace(
        'id="searchSerialInput"\r\n                                                    value="${fn:escapeXml(searchedSerial)}"\r\n                                                    class="form-control form-control-lg cyber-input border-start-0 rounded-end-pill font-mono fs-6"\r\n                                                    placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\r\n                                                    required>',
        'id="searchSerialInput"\r\n                                                    value="${fn:escapeXml(searchedSerial)}"\r\n                                                    class="form-control form-control-lg cyber-input border-start-0 rounded-end-pill font-mono fs-6"\r\n                                                    placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\r\n                                                    autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\r\n                                                    required>'
    );
    content = content.replace(
        'id="searchSerialInput"\n                                                    value="${fn:escapeXml(searchedSerial)}"\n                                                    class="form-control form-control-lg cyber-input border-start-0 rounded-end-pill font-mono fs-6"\n                                                    placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\n                                                    required>',
        'id="searchSerialInput"\n                                                    value="${fn:escapeXml(searchedSerial)}"\n                                                    class="form-control form-control-lg cyber-input border-start-0 rounded-end-pill font-mono fs-6"\n                                                    placeholder="VD: YNX-2026-DH1014-P5-01-8921 hoặc DH1014..."\n                                                    autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\n                                                    required>'
    );

    // Turn off autocomplete on quick lookup input
    content = content.replace(
        'id="quickLookupInput"\r\n                                                class="form-control font-mono cyber-input"',
        'id="quickLookupInput"\r\n                                                class="form-control font-mono cyber-input"\r\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"'
    );
    content = content.replace(
        'id="quickLookupInput"\n                                                class="form-control font-mono cyber-input"',
        'id="quickLookupInput"\n                                                class="form-control font-mono cyber-input"\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"'
    );

    // Turn off autocomplete on mainWarrantyForm
    content = content.replace(
        'id="mainWarrantyForm">',
        'id="mainWarrantyForm" autocomplete="off">'
    );

    // Turn off autocomplete on formSerial
    content = content.replace(
        'id="formSerial"\r\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\r\n                                                required class="form-control cyber-input font-mono fw-bold"',
        'id="formSerial"\r\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\r\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\r\n                                                required class="form-control cyber-input font-mono fw-bold"'
    );
    content = content.replace(
        'id="formSerial"\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\n                                                required class="form-control cyber-input font-mono fw-bold"',
        'id="formSerial"\n                                                value="${not empty searchedSerial ? fn:escapeXml(searchedSerial) : \'\'}"\n                                                autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"\n                                                required class="form-control cyber-input font-mono fw-bold"'
    );

    // Replace the accordion block with Order Table + Modal in V2
    const startMarker = '<!-- MỤC 3: CHỌN & XEM BẢO HÀNH TỪ ĐƠN HÀNG ĐÃ MUA -->';
    const endMarker = '<!-- MỤC 1: TRA CỨU HẠN BẢO HÀNH -->';
    const startIndex = content.indexOf(startMarker);
    const endIndex = content.indexOf(endMarker);

    if (startIndex !== -1 && endIndex !== -1) {
        const replacementBlock = `<!-- MỤC 3: CHỌN & XEM BẢO HÀNH TỪ ĐƠN HÀNG ĐÃ MUA (ORDER TABLE CYBERPUNK V2) -->
                        <c:if test="\${not empty myPurchasedRackets}">
                            <div class="my-rackets-cyber-panel mb-4">
                                <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-3 pb-2 border-bottom border-white border-opacity-10">
                                    <div>
                                        <h5 class="fw-bold text-white mb-1 d-flex align-items-center gap-2">
                                            <i class="bi bi-shield-check text-info"></i>
                                            Danh Sách Đơn Hàng &amp; Hồ Sơ Bảo Hành Serial Laser
                                        </h5>
                                        <p class="text-white-50 small mb-0">
                                            Hiển thị danh sách đơn hàng đã mua. Bấm <strong>"Xem Bảo Hành"</strong> để xem chi tiết từng cây vợt, mã khắc laser và điền tự động vào form bảo hành.
                                        </p>
                                    </div>
                                    <div>
                                        <span class="badge rounded-pill px-3 py-2"
                                            style="background: rgba(0, 245, 255, 0.15); color: #00f5ff; border: 1px solid rgba(0, 245, 255, 0.35);">
                                            <i class="bi bi-check-all me-1"></i>\${fn:length(myPurchasedRackets)} Cây Vợt Đã Cấp Mã Bảo Hành
                                        </span>
                                    </div>
                                </div>

                                <div class="table-responsive rounded-3 border border-secondary shadow-xs" style="background: rgba(11, 18, 33, 0.95);">
                                    <table class="table table-hover align-middle mb-0 text-white" style="min-width: 900px;">
                                        <thead style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.12); color: #cbd5e1;">
                                            <tr>
                                                <th class="ps-4 text-center py-3 text-nowrap" style="width: 120px; white-space: nowrap !important;">MÃ ĐƠN</th>
                                                <th class="py-3 px-3" style="min-width: 280px;">SẢN PHẨM &amp; SỐ LƯỢNG</th>
                                                <th class="text-center py-3 text-nowrap" style="width: 140px; white-space: nowrap !important;">NGÀY MUA</th>
                                                <th class="text-end py-3 px-3 text-nowrap" style="width: 150px; white-space: nowrap !important;">TỔNG TIỀN</th>
                                                <th class="text-center py-3 px-3 text-nowrap" style="width: 150px; white-space: nowrap !important;">TRẠNG THÁI</th>
                                                <th class="pe-4 text-center py-3 px-3 text-nowrap" style="width: 200px; white-space: nowrap !important;">BẢO HÀNH SERIAL LASER</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="entry" items="\${orderRacketsMap}">
                                                <c:set var="orderId" value="\${entry.key}" />
                                                <c:set var="orderRackets" value="\${entry.value}" />
                                                <c:set var="currentOrder" value="\${userOrdersMap[orderId]}" />
                                                <c:set var="firstRacket" value="\${orderRackets[0]}" />

                                                <c:set var="hasProcessing" value="false" />
                                                <c:set var="allExpired" value="true" />
                                                <c:forEach var="r" items="\${orderRackets}">
                                                    <c:if test="\${r.trangThai == 'DANG_XU_LY'}">
                                                        <c:set var="hasProcessing" value="true" />
                                                    </c:if>
                                                    <c:if test="\${r.trangThai == 'HIEU_LUC' or r.soNgayConLai > 0}">
                                                        <c:set var="allExpired" value="false" />
                                                    </c:if>
                                                </c:forEach>

                                                <tr>
                                                    <!-- 1. MÃ ĐƠN -->
                                                    <td class="ps-4 text-center py-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <span class="badge font-mono fw-bold"
                                                            style="background: rgba(15, 23, 42, 0.95); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.4); font-size: 0.82rem; padding: 6px 12px; border-radius: 8px;">
                                                            #DH\${orderId}
                                                        </span>
                                                    </td>

                                                    <!-- 2. SẢN PHẨM & SỐ LƯỢNG -->
                                                    <td class="py-3 px-3">
                                                        <div class="fw-bold text-white text-truncate" style="max-width: 280px;" title="\${fn:escapeXml(firstRacket.tenSanPham)}">
                                                            \${fn:escapeXml(firstRacket.tenSanPham)}
                                                            <c:if test="\${fn:length(orderRackets) > 1}">
                                                                <span class="badge ms-1" style="background: rgba(255,255,255,0.08); color: #cbd5e1; border: 1px solid rgba(255,255,255,0.15); font-size: 0.72rem; font-weight: 600; border-radius: 8px; padding: 2px 7px;">
                                                                    + \${fn:length(orderRackets) - 1} sản phẩm khác
                                                                </span>
                                                            </c:if>
                                                        </div>
                                                        <div class="d-flex align-items-center gap-1.5 mt-1 flex-wrap">
                                                            <span class="badge font-mono" style="background: rgba(16, 185, 129, 0.15); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.35); font-size: 0.72rem; font-weight: 600; border-radius: 6px; padding: 2px 8px;">
                                                                <i class="bi bi-patch-check-fill me-1"></i>Tổng: \${fn:length(orderRackets)} Vợt Khắc Laser
                                                            </span>
                                                            <c:if test="\${not empty currentOrder and not empty currentOrder.phuongThucThanhToan}">
                                                                <span class="badge font-mono" style="background: rgba(255,255,255,0.05); color: #94a3b8; border: 1px solid rgba(255,255,255,0.1); font-size: 0.7rem; border-radius: 6px; padding: 2px 7px;">
                                                                    \${currentOrder.phuongThucThanhToan}
                                                                </span>
                                                            </c:if>
                                                        </div>
                                                    </td>

                                                    <!-- 3. NGÀY MUA -->
                                                    <td class="text-center py-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <div class="fw-bold text-white text-xs font-mono">
                                                            <c:choose>
                                                                <c:when test="\${not empty currentOrder}">
                                                                    \${currentOrder.ngayDatFormatted}
                                                                </c:when>
                                                                <c:otherwise>
                                                                    \${firstRacket.ngayDatHangFormatted}
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                        <c:if test="\${not empty currentOrder and not empty currentOrder.gioDatFormatted}">
                                                            <div class="text-white-50 small font-mono" style="font-size: 0.72rem;">\${currentOrder.gioDatFormatted}</div>
                                                        </c:if>
                                                    </td>

                                                    <!-- 4. TỔNG TIỀN -->
                                                    <td class="text-end py-3 px-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <c:choose>
                                                            <c:when test="\${not empty currentOrder}">
                                                                <span class="fw-bold text-warning font-mono" style="font-size: 0.95rem;">
                                                                    <fmt:formatNumber value="\${currentOrder.tongTien}" type="number" groupingUsed="true" /> đ
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="text-white-50 font-mono small">Theo đơn hàng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>

                                                    <!-- 5. TRẠNG THÁI BẢO HÀNH -->
                                                    <td class="text-center py-3 px-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <c:choose>
                                                            <c:when test="\${hasProcessing}">
                                                                <span class="badge bg-warning text-dark border border-warning font-mono" style="font-size: 0.74rem;">
                                                                    <i class="bi bi-hourglass-split me-1"></i>Đang thẩm định
                                                                </span>
                                                            </c:when>
                                                            <c:when test="\${allExpired}">
                                                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle font-mono" style="font-size: 0.74rem;">
                                                                    <i class="bi bi-x-circle me-1"></i>Hết hạn
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge bg-success-subtle text-success border border-success-subtle font-mono" style="font-size: 0.74rem;">
                                                                    <i class="bi bi-shield-check me-1"></i>Còn hiệu lực
                                                                </span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>

                                                    <!-- 6. THAO TÁC XEM BẢO HÀNH -->
                                                    <td class="pe-4 text-center py-3 px-3 text-nowrap" style="white-space: nowrap !important;">
                                                        <button type="button" 
                                                                class="btn btn-sm text-white font-bold text-xs px-3.5 py-2 rounded-xl shadow-md d-inline-flex align-items-center gap-1.5 text-nowrap"
                                                                style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border: 1px solid rgba(56, 189, 248, 0.4); box-shadow: 0 4px 14px rgba(2, 132, 199, 0.35);"
                                                                data-bs-toggle="modal" 
                                                                data-bs-target="#clientOrderWarrantyModalV2_\${orderId}"
                                                                title="Bấm để xem toàn bộ thông tin sản phẩm và mã bảo hành laser của đơn hàng này">
                                                            <i class="bi bi-shield-check fs-6 text-info"></i>
                                                            <span>Xem Bảo Hành (\${fn:length(orderRackets)} Vợt)</span>
                                                        </button>
                                                    </td>
                                                </tr>

                                                <!-- MODAL V2 CHO ĐƠN HÀNG #DH... -->
                                                <div class="modal fade" id="clientOrderWarrantyModalV2_\${orderId}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
                                                        <div class="modal-content border-0 shadow-lg text-white" style="border-radius: 20px; background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.35) !important;">
                                                            <div class="modal-header" style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%); border-bottom: 1px solid rgba(56, 189, 248, 0.25); border-top-left-radius: 20px; border-top-right-radius: 20px;">
                                                                <div class="d-flex align-items-center gap-2">
                                                                    <i class="bi bi-shield-lock-fill fs-4 text-warning"></i>
                                                                    <div>
                                                                        <h5 class="modal-title fw-bold mb-0 text-white">Hồ Sơ Bảo Hành Serial Laser - Đơn Hàng #DH\${orderId}</h5>
                                                                        <span class="small text-white-50" style="font-size: 0.78rem;">Mã Serial Khắc Laser Nón Vợt &amp; Mã Bảo Hành Sản Phẩm Chính Hãng</span>
                                                                    </div>
                                                                </div>
                                                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            </div>
                                                            <div class="modal-body p-4" style="background: #0b1221;">
                                                                <!-- Dải tóm tắt đơn hàng -->
                                                                <div class="mb-3 d-flex justify-content-between align-items-center flex-wrap gap-2 p-3 rounded-3" style="background: rgba(15, 23, 42, 0.9); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                    <div>
                                                                        <span class="text-white-50 small">Đơn hàng:</span> <strong class="text-white font-mono">#DH\${orderId}</strong>
                                                                        <span class="mx-2 text-white-50">|</span>
                                                                        <span class="text-white-50 small">Ngày đặt:</span> <strong class="text-white font-mono">\${currentOrder != null ? currentOrder.ngayDatFormatted : firstRacket.ngayDatHangFormatted}</strong>
                                                                    </div>
                                                                    <div>
                                                                        <span class="badge px-2.5 py-1 font-mono" style="background: rgba(56, 189, 248, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.3);">\${fn:length(orderRackets)} Cây Vợt Khắc Laser</span>
                                                                    </div>
                                                                </div>

                                                                <!-- Danh sách từng cây vợt trong đơn hàng -->
                                                                <div class="d-flex flex-column gap-3">
                                                                    <c:forEach var="w" items="\${orderRackets}">
                                                                        <c:set var="wImg" value="\${not empty w.anhSanPham ? (fn:startsWith(w.anhSanPham, 'http') ? w.anhSanPham : pageContext.request.contextPath.concat('/').concat(w.anhSanPham)) : pageContext.request.contextPath.concat('/assets/img/products/default.jpg')}" />
                                                                        <div class="p-3 rounded-3" style="background: rgba(15, 23, 42, 0.95); border: 1px solid rgba(56, 189, 248, 0.25);">
                                                                            <div class="row g-3 align-items-center">
                                                                                <!-- Thumbnail -->
                                                                                <div class="col-sm-auto text-center">
                                                                                    <div style="width: 76px; height: 76px; background: #0b1221; border: 1px solid rgba(56, 189, 248, 0.2); border-radius: 12px; display: flex; align-items: center; justify-content: center; padding: 4px;">
                                                                                        <img src="\${wImg}" alt="\${fn:escapeXml(w.tenSanPham)}" style="max-height: 68px; max-width: 68px; object-fit: contain;" onerror="this.src='\${pageContext.request.contextPath}/assets/img/products/default.jpg'">
                                                                                    </div>
                                                                                </div>
                                                                                <!-- Tên Vợt, Thương hiệu -->
                                                                                <div class="col-sm">
                                                                                    <div class="d-flex align-items-center gap-2 mb-1">
                                                                                        <span class="badge py-0.5 px-2 font-mono" style="font-size: 0.7rem; background: rgba(56, 189, 248, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.3);">
                                                                                            \${not empty w.thuongHieu ? w.thuongHieu : 'Chính Hãng'}
                                                                                        </span>
                                                                                        <span class="text-white-50 small font-mono">Mã SP: #\${w.maSanPham > 0 ? w.maSanPham : 1}</span>
                                                                                    </div>
                                                                                    <h6 class="fw-bold text-white mb-1">\${fn:escapeXml(w.tenSanPham)}</h6>
                                                                                    <div class="d-flex flex-wrap gap-2 text-white-50 small">
                                                                                        <span>Thời hạn: <strong class="text-white font-mono">\${w.thoiHanThang} Tháng</strong></span>
                                                                                        <span>&bull;</span>
                                                                                        <span>Hết hạn: <strong class="text-white font-mono">\${w.ngayHetHanFormatted}</strong></span>
                                                                                    </div>
                                                                                </div>
                                                                                <!-- Badge số ngày còn lại & Trạng thái -->
                                                                                <div class="col-sm-auto text-sm-end">
                                                                                    <div class="mb-1">
                                                                                        <c:choose>
                                                                                            <c:when test="\${w.soNgayConLai > 0}">
                                                                                                <span class="badge px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem; background: rgba(16, 185, 129, 0.15); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.35);">
                                                                                                    <i class="bi bi-clock-history me-1"></i>\${w.thoiHanConLaiText}
                                                                                                </span>
                                                                                            </c:when>
                                                                                            <c:otherwise>
                                                                                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1 rounded-pill fw-bold" style="font-size: 0.78rem;">
                                                                                                    <i class="bi bi-x-circle me-1"></i>Đã hết hạn
                                                                                                </span>
                                                                                            </c:otherwise>
                                                                                        </c:choose>
                                                                                    </div>
                                                                                    <div>
                                                                                        <c:choose>
                                                                                            <c:when test="\${w.trangThai == 'DANG_XU_LY'}">
                                                                                                <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                    <i class="bi bi-gear-wide-connected me-1"></i>Đang Giám Định
                                                                                                </span>
                                                                                            </c:when>
                                                                                            <c:otherwise>
                                                                                                <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                    <i class="bi bi-check-circle-fill me-1"></i>Còn Hiệu Lực
                                                                                                </span>
                                                                                            </c:otherwise>
                                                                                        </c:choose>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <!-- 2 Mã Bảo Hành Độc Bản -->
                                                                            <div class="mt-3 pt-3 border-top border-white border-opacity-10">
                                                                                <div class="p-2.5 rounded-3" style="background: rgba(11, 18, 33, 0.95); border: 1px solid rgba(56, 189, 248, 0.2);">
                                                                                    <div class="row g-2">
                                                                                        <div class="col-md-6">
                                                                                            <label class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                <i class="bi bi-qr-code text-info"></i> 1. MÃ TRA CỨU SERIAL LASER (NÓN VỢT):
                                                                                            </label>
                                                                                            <div class="d-flex align-items-center justify-content-between p-2 rounded-2" style="background: rgba(15, 23, 42, 0.9); border: 1px dashed rgba(56, 189, 248, 0.4);">
                                                                                                <span class="font-mono fw-bolder text-info fs-6">\${fn:escapeXml(w.serialVot)}</span>
                                                                                                <button type="button" class="btn btn-sm text-info ms-auto p-0 border-0"
                                                                                                    onclick="copyLaserSerialV2('\${fn:escapeXml(w.serialVot)}')" title="Sao chép Mã Serial">
                                                                                                    <i class="bi bi-clipboard"></i>
                                                                                                </button>
                                                                                            </div>
                                                                                        </div>
                                                                                        <div class="col-md-6">
                                                                                            <label class="form-label text-white-50 small fw-bold mb-1 d-flex align-items-center gap-1" style="font-size: 0.72rem;">
                                                                                                <i class="bi bi-shield-check text-success"></i> 2. MÃ PHIẾU BẢO HÀNH SẢN PHẨM:
                                                                                            </label>
                                                                                            <div class="d-flex align-items-center justify-content-between p-2 rounded-2" style="background: rgba(15, 23, 42, 0.9); border: 1px dashed rgba(16, 185, 129, 0.4);">
                                                                                                <span class="font-mono fw-bolder text-success fs-6">\${fn:escapeXml(w.maPhieuBaoHanh)}</span>
                                                                                                <button type="button" class="btn btn-sm text-success ms-auto p-0 border-0"
                                                                                                    onclick="copyLaserSerialV2('\${fn:escapeXml(w.maPhieuBaoHanh)}')" title="Sao chép Mã Phiếu BH">
                                                                                                    <i class="bi bi-clipboard"></i>
                                                                                                </button>
                                                                                            </div>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Nút Thao Tác Điền Vào Form -->
                                                                            <div class="mt-3 pt-2 text-end">
                                                                                <button type="button" 
                                                                                        class="btn btn-sm text-white font-medium d-inline-flex align-items-center gap-1 shadow-xs"
                                                                                        style="background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); border: 1px solid rgba(56, 189, 248, 0.4); border-radius: 8px; font-size: 0.78rem; padding: 7px 16px;"
                                                                                        onclick="selectRacketFromModalV2('\${fn:escapeXml(w.serialVot)}', 'clientOrderWarrantyModalV2_\${orderId}')"
                                                                                        title="Điền thông tin cây vợt này vào Form yêu cầu bảo hành">
                                                                                    <i class="bi bi-magic"></i>
                                                                                    <span>Điền Vào Form Tra Cứu / Thẩm Định</span>
                                                                                </button>
                                                                            </div>
                                                                        </div>
                                                                    </c:forEach>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer p-3 border-top border-white border-opacity-10" style="background: #0f172a;">
                                                                <button type="button" class="btn btn-dark rounded-pill px-4 border border-secondary" data-bs-dismiss="modal">Đóng</button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </c:if>
`;
        content = content.substring(0, startIndex) + replacementBlock + '\n' + content.substring(endIndex);
    }

    // Add selectRacketFromModalV2 JS helper if not present
    if (!content.includes('function selectRacketFromModalV2')) {
        const helperFunc = `
        function selectRacketFromModalV2(serial, modalId) {
            var modalEl = document.getElementById(modalId);
            if (modalEl) {
                var modalInstance = bootstrap.Modal.getInstance(modalEl);
                if (modalInstance) {
                    modalInstance.hide();
                }
            }
            setTimeout(function() {
                selectRacketToClaimV2(serial);
            }, 300);
        }
    `;
        content = content.replace('function selectRacketToClaimV2(', helperFunc + '\n        function selectRacketToClaimV2(');
    }

    fs.writeFileSync('src/main/webapp/views/client/warranty_claim_v2.jsp', content, 'utf8');
    console.log('SUCCESS: Updated warranty_claim_v2.jsp');
}

// ==========================================
// 4. UPDATE ORDER_HISTORY QUICK SEARCH (Turn off autocomplete)
// ==========================================
function updateOrderHistory() {
    // V1
    let v1 = fs.readFileSync('src/main/webapp/views/client/order_history_v1.jsp', 'utf8');
    v1 = v1.replace(
        'id="v1SerialFilterInput"',
        'id="v1SerialFilterInput" autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"'
    );
    fs.writeFileSync('src/main/webapp/views/client/order_history_v1.jsp', v1, 'utf8');

    // V2
    let v2 = fs.readFileSync('src/main/webapp/views/client/order_history_v2.jsp', 'utf8');
    v2 = v2.replace(
        'id="v2SerialFilterInput"',
        'id="v2SerialFilterInput" autocomplete="one-time-code" autocorrect="off" autocapitalize="off" spellcheck="false" data-lpignore="true"'
    );
    fs.writeFileSync('src/main/webapp/views/client/order_history_v2.jsp', v2, 'utf8');
    console.log('SUCCESS: Updated order_history_v1 and v2 autocomplete');
}

updateManageWarrantyV2();
updateWarrantyClaimV1();
updateWarrantyClaimV2();
updateOrderHistory();

