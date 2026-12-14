const fs = require('fs');

// 1. UPDATE MANAGE_WARRANTY_V1.JSP
function updateV1() {
    let content = fs.readFileSync('src/main/webapp/views/admin/manage_warranty_v1.jsp', 'utf8');

    // Add styles if not present
    if (!content.includes('.modal-product-card {')) {
        const styleAddition = `
        /* Product Warranty Card inside Modal */
        .modal-product-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.03);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .modal-product-card:hover {
            border-color: #a7f3d0;
            box-shadow: 0 8px 24px rgba(5, 150, 105, 0.08);
        }
        .modal-product-img-box {
            width: 80px;
            height: 80px;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 4px;
        }
        .modal-product-img-box img {
            max-height: 72px;
            max-width: 72px;
            object-fit: contain;
        }
        .dual-code-container {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 10px 14px;
        }
        .code-box-clean {
            background: #ffffff;
            border: 1px dashed #cbd5e1;
            border-radius: 8px;
            padding: 6px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
    </style>`;
        content = content.replace('    </style>', styleAddition);
    }

    // Turn off autocomplete on techSearchForm and input
    const oldFormRegex = /<form action="\${pageContext\.request\.contextPath}\/admin\/warranty" method="GET" class="row g-2 align-items-center" id="techSearchForm"[^>]*>[\s\S]*?<input type="text"[\s\S]*?name="serial"[\s\S]*?id="techWarrantySearchInput"[\s\S]*?>/;
    const newFormPart = `<form action="\${pageContext.request.contextPath}/admin/warranty" method="GET" class="row g-2 align-items-center" id="techSearchForm" autocomplete="off">
                            <div class="col-md-9">
                                <div class="input-group input-group-lg">
                                    <span class="input-group-text bg-white border-end-0 rounded-start-pill text-muted"><i class="bi bi-upc-scan text-success"></i></span>
                                    <input type="text" 
                                           name="serial" 
                                           id="techWarrantySearchInput"
                                           value="\${fn:escapeXml(param.serial)}" 
                                           class="form-control border-start-0 rounded-end-pill font-monospace fs-6" 
                                           placeholder="Gõ mã BH0001, APAC595, DH1, tên khách hàng hoặc SĐT để tra cứu thời hạn tức thì..." 
                                           autocomplete="one-time-code"
                                           autocorrect="off"
                                           autocapitalize="off"
                                           spellcheck="false"
                                           data-lpignore="true"
                                           onkeyup="instantFilterWarrantyTable(this.value)">`;

    content = content.replace(oldFormRegex, newFormPart);

    // Replace the entire table section with the order-centric table & modal
    const startMarker = '<!-- BẢNG DANH SÁCH BẢO HÀNH CUNG CẤP ĐẦY ĐỦ 2 MÃ -->';
    const endMarker = '</main>';
    const startIndex = content.indexOf(startMarker);
    const endIndex = content.indexOf(endMarker);

    if (startIndex !== -1 && endIndex !== -1) {
        const replacementTable = `<!-- BẢNG DANH SÁCH BẢO HÀNH GỘP THEO ĐƠN HÀNG (ORDER-CENTRIC) -->
                <div class="card border-0 rounded-4 shadow-sm overflow-hidden admin-glass-card mb-4">
                    <div class="card-header bg-white border-bottom p-3 d-flex justify-content-between align-items-center flex-wrap gap-2">
                        <div class="d-flex align-items-center gap-2">
                            <h6 class="fw-bold mb-0 text-dark"><i class="bi bi-shield-lock-fill text-success me-2"></i>Sổ Bộ Bảo Hành Theo Đơn Hàng (\${not empty uniqueOrdersCount ? uniqueOrdersCount : fn:length(orderWarrantiesMap)})</h6>
                            <span class="badge bg-light text-muted border px-2 py-1 font-monospace small">\${fn:length(warranties)} Cây Vợt Khắc Laser</span>
                        </div>
                        <div class="d-flex gap-2 flex-wrap">
                            <span class="badge bg-success-subtle text-success border border-success-subtle px-2.5 py-1.5 rounded-pill"><i class="bi bi-check-circle me-1"></i>Đổi mới / Hiệu lực: \${activeCount}</span>
                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle px-2.5 py-1.5 rounded-pill"><i class="bi bi-hourglass-split me-1"></i>Gửi hãng giám định: \${processingCount}</span>
                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1.5 rounded-pill"><i class="bi bi-shield-x me-1"></i>Từ chối va chạm: \${rejectedCount}</span>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0 admin-table-luxury" id="adminWarrantyTable" style="min-width: 1050px;">
                            <thead class="table-light">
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

                                            <tr class="warranty-row" data-search="\${rowSearchData}">
                                                <!-- 1. MÃ ĐƠN -->
                                                <td class="ps-4 text-center text-nowrap" style="white-space: nowrap !important;">
                                                    <span class="badge font-mono fw-bold" style="background-color: #f1f5f9; color: #0f172a; border: 1.5px solid #cbd5e1; font-size: 0.85rem; padding: 6px 12px; border-radius: 8px;">
                                                        #DH\${orderId}
                                                    </span>
                                                    <c:if test="\${not empty orderObj and not empty orderObj.phuongThucThanhToan}">
                                                        <div class="text-muted small mt-1 font-mono" style="font-size: 0.7rem;">\${orderObj.phuongThucThanhToan}</div>
                                                    </c:if>
                                                </td>

                                                <!-- 2. KHÁCH HÀNG & SĐT (Avatar tròn nhỏ) -->
                                                <td class="text-start">
                                                    <div class="d-flex align-items-center gap-2">
                                                        <div class="position-relative flex-shrink-0" style="width: 36px; height: 36px;">
                                                            <c:choose>
                                                                <c:when test="\${not empty custAvatar}">
                                                                    <img src="\${custAvatar}" alt="\${fn:escapeXml(custName)}" class="rounded-circle border shadow-xs" style="width: 36px; height: 36px; object-fit: cover;" onerror="this.style.display='none';this.nextElementSibling.style.display='flex';">
                                                                    <div class="rounded-circle bg-success-subtle text-success fw-bold justify-content-center align-items-center border shadow-xs" style="width: 36px; height: 36px; font-size: 13px; display: none;">\${fn:substring(custName, 0, 1)}</div>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <div class="rounded-circle bg-success-subtle text-success fw-bold d-flex justify-content-center align-items-center border shadow-xs" style="width: 36px; height: 36px; font-size: 13px;">\${fn:substring(custName, 0, 1)}</div>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                        <div class="min-w-0">
                                                            <div class="fw-bold text-dark text-truncate" style="max-width: 170px;" title="\${fn:escapeXml(custName)}">\${custName}</div>
                                                            <c:if test="\${not empty custPhone}">
                                                                <div class="text-muted small font-mono" style="font-size: 0.73rem;"><i class="bi bi-telephone me-1"></i>\${custPhone}</div>
                                                            </c:if>
                                                        </div>
                                                    </div>
                                                </td>

                                                <!-- 3. SẢN PHẨM & SỐ LƯỢNG -->
                                                <td>
                                                    <div class="fw-bold text-dark text-truncate" style="max-width: 270px;" title="\${fn:escapeXml(firstRacket.tenSanPham)}">
                                                        \${fn:escapeXml(firstRacket.tenSanPham)}
                                                        <c:if test="\${fn:length(orderRackets) > 1}">
                                                            <span class="badge ms-1" style="background-color: #f1f5f9; color: #334155; border: 1px solid #cbd5e1; font-size: 0.72rem; font-weight: 600; border-radius: 8px; padding: 2px 7px;">
                                                                + \${fn:length(orderRackets) - 1} sản phẩm khác
                                                            </span>
                                                        </c:if>
                                                    </div>
                                                    <div class="d-flex align-items-center gap-1.5 mt-1 flex-wrap">
                                                        <span class="badge font-mono" style="background-color: #ecfdf5; color: #047857; border: 1px solid #a7f3d0; font-size: 0.72rem; font-weight: 700; border-radius: 6px; padding: 2px 8px;">
                                                            <i class="bi bi-patch-check-fill me-1 text-success"></i>Tổng: \${fn:length(orderRackets)} Vợt Khắc Laser
                                                        </span>
                                                        <span class="text-muted small font-mono" style="font-size: 0.72rem;">
                                                            BH: \${firstRacket.thoiHanThang} Tháng
                                                        </span>
                                                    </div>
                                                </td>

                                                <!-- 4. TỔNG TIỀN & NGÀY MUA -->
                                                <td class="text-end text-nowrap" style="white-space: nowrap !important;">
                                                    <c:choose>
                                                        <c:when test="\${not empty orderObj}">
                                                            <div class="fw-bold text-danger font-mono" style="font-size: 0.95rem;">
                                                                <fmt:formatNumber value="\${orderObj.tongTien}" type="number" groupingUsed="true" /> đ
                                                            </div>
                                                            <div class="text-muted small font-mono" style="font-size: 0.73rem;">
                                                                \${orderObj.ngayDatFormatted}
                                                            </div>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div class="fw-bold text-dark font-mono" style="font-size: 0.9rem;">
                                                                Đơn Hàng #\${orderId}
                                                            </div>
                                                            <div class="text-muted small font-mono" style="font-size: 0.73rem;">
                                                                \${firstRacket.ngayDatHangFormatted}
                                                            </div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>

                                                <!-- 5. TRẠNG THÁI CHUNG -->
                                                <td class="text-center text-nowrap" style="white-space: nowrap !important;">
                                                    <c:choose>
                                                        <c:when test="\${hasProcessing}">
                                                            <span class="badge bg-warning-subtle text-warning-emphasis border border-warning-subtle rounded-pill px-3 py-1.5 fw-bold" style="font-size: 0.78rem;">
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

                                                <!-- 6. THAO TÁC BẢO HÀNH (Nút bấm xem chi tiết từng cây vợt) -->
                                                <td class="text-center pe-4 text-nowrap" style="white-space: nowrap !important;">
                                                    <button type="button" 
                                                            class="btn btn-sm text-white font-bold text-xs px-3.5 py-2 rounded-xl shadow-md d-inline-flex align-items-center gap-1.5 eff-btn-shimmer text-nowrap"
                                                            style="background: linear-gradient(135deg, #059669 0%, #0d9488 100%); border: none; box-shadow: 0 4px 14px rgba(5, 150, 105, 0.25);"
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#adminOrderWarrantyModal_\${orderId}"
                                                            title="Xem chi tiết bảo hành \${fn:length(orderRackets)} cây vợt của đơn hàng này">
                                                        <i class="bi bi-shield-check fs-6 text-white"></i>
                                                        <span>Xem Bảo Hành (\${fn:length(orderRackets)} Vợt)</span>
                                                    </button>
                                                </td>
                                            </tr>

                                            <!-- MODAL XEM CHI TIẾT BẢO HÀNH CHO ĐƠN HÀNG #DH... -->
                                            <div class="modal fade" id="adminOrderWarrantyModal_\${orderId}" tabindex="-1" aria-hidden="true">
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
                                                                    <span class="text-muted small">Khách hàng:</span> <strong class="text-dark">\${custName}</strong>
                                                                    <c:if test="\${not empty custPhone}">
                                                                        <span class="mx-2 text-muted">|</span>
                                                                        <span class="text-muted small">SĐT:</span> <strong class="text-dark font-mono">\${custPhone}</strong>
                                                                    </c:if>
                                                                    <span class="mx-2 text-muted">|</span>
                                                                    <span class="text-muted small">Ngày đặt:</span> <strong class="text-dark font-mono">\${orderObj != null ? orderObj.ngayDatFormatted : firstRacket.ngayDatHangFormatted}</strong>
                                                                </div>
                                                                <div>
                                                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle px-2.5 py-1 font-mono">Đơn Hàng #DH\${orderId}</span>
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
                                                                                            <span class="badge badge-warranty-process rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                <i class="bi bi-gear-wide-connected me-1"></i>Đang Giám Định
                                                                                            </span>
                                                                                        </c:when>
                                                                                        <c:when test="\${w.trangThai == 'TU_CHOI_DO_VA_CHAM' || w.trangThai == 'TU_CHOI_BAO_HANH'}">
                                                                                            <span class="badge badge-warranty-rejected rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                <i class="bi bi-x-circle-fill me-1"></i>Từ Chối Va Chạm
                                                                                            </span>
                                                                                        </c:when>
                                                                                        <c:otherwise>
                                                                                            <span class="badge badge-warranty-active rounded-pill px-2.5 py-1 fw-bold" style="font-size: 0.72rem;">
                                                                                                <i class="bi bi-check-circle-fill me-1"></i>Đổi Vợt Mới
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
                                                                                                onclick="copyText('\${fn:escapeXml(w.serialVot)}')" title="Sao chép Mã Serial">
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
                                                                                    <span class="text-muted">KH báo:</span> <strong class="text-danger me-2">\${fn:escapeXml(w.lyDoBaoHanh)}</strong>
                                                                                </c:if>
                                                                                <c:if test="\${not empty w.ketQuaThamDinh}">
                                                                                    <span class="text-muted">KTV:</span> <strong class="text-success">\${fn:escapeXml(w.ketQuaThamDinh)}</strong>
                                                                                </c:if>
                                                                                <c:if test="\${not empty w.ngayHenTra}">
                                                                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle px-2 py-0.5 rounded-pill font-mono ms-2">
                                                                                        <i class="bi bi-calendar-check me-1"></i>Hẹn trả: \${w.ngayHenTraFormatted}
                                                                                    </span>
                                                                                </c:if>
                                                                            </div>
                                                                            <div>
                                                                                <button type="button" 
                                                                                        class="btn btn-sm btn-outline-success rounded-pill px-3 py-1.5 fw-bold shadow-xs d-inline-flex align-items-center gap-1"
                                                                                        data-id="\${w.maBaoHanh}"
                                                                                        data-code="\${fn:escapeXml(w.maPhieuBaoHanh)}"
                                                                                        data-serial="\${fn:escapeXml(w.serialVot)}"
                                                                                        data-product="\${fn:escapeXml(w.tenSanPham)}"
                                                                                        data-status="\${fn:escapeXml(w.trangThai)}"
                                                                                        data-assessment="\${fn:escapeXml(w.ketQuaThamDinh)}"
                                                                                        data-remaining="\${w.thoiHanConLaiText}"
                                                                                        data-hentra="\${w.ngayHenTraFormatted}"
                                                                                        onclick="openAssessModalFromOrderModal(this, 'adminOrderWarrantyModal_\${orderId}')">
                                                                                    <i class="bi bi-clipboard2-pulse"></i>
                                                                                    <span>Thẩm Định &amp; Hẹn Trả</span>
                                                                                </button>
                                                                            </div>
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
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" class="text-center py-5 text-muted">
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

    // Add openAssessModalFromOrderModal script if not present
    if (!content.includes('function openAssessModalFromOrderModal')) {
        const scriptFunc = `
        function openAssessModalFromOrderModal(btn, parentModalId) {
            var parentModalEl = document.getElementById(parentModalId);
            if (parentModalEl) {
                var modalInstance = bootstrap.Modal.getInstance(parentModalEl);
                if (modalInstance) {
                    modalInstance.hide();
                }
            }
            setTimeout(function() {
                openAssessModal(btn);
            }, 300);
        }
    `;
        content = content.replace('function openAssessModal(', scriptFunc + '\n        function openAssessModal(');
    }

    fs.writeFileSync('src/main/webapp/views/admin/manage_warranty_v1.jsp', content, 'utf8');
    console.log('SUCCESS: Updated manage_warranty_v1.jsp');
}

updateV1();

