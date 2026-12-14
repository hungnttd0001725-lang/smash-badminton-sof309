<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yêu Cầu Bảo Hành Điện Tử Laser - BADMINTON SHOP</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>&#x1F3F8;</text></svg>">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css">
    <style>
        .warranty-hero-banner {
            background: linear-gradient(135deg, #059669 0%, #047857 50%, #064e3b 100%);
            border-radius: 24px;
            padding: 2.5rem 2rem;
            color: #ffffff;
            margin-bottom: 2rem;
            box-shadow: 0 15px 35px -10px rgba(5, 150, 105, 0.4);
        }
        .search-glass-box {
            background: #ffffff;
            border-radius: 20px;
            padding: 1.75rem;
            box-shadow: 0 10px 25px -5px rgba(0,0,0,0.06);
            border: 1px solid #e2e8f0;
            margin-bottom: 2rem;
        }
        .avatar-folded-square {
            width: 52px;
            height: 52px;
            border-radius: 12px;
            overflow: hidden;
            position: relative;
            background: #e2e8f0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        .avatar-folded-square.sm {
            width: 44px;
            height: 44px;
        }
        .vibe-floating-dock {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        }
        .warranty-badge-wait {
            background: rgba(245, 158, 11, 0.15);
            color: #d97706;
            font-weight: 700;
            border-radius: 50rem;
            padding: 0.35rem 0.85rem;
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
    <jsp:include page="/views/layout/header_v1.jsp" />

    <main class="container py-4 flex-grow-1">
        <!-- Hero Banner -->
        <div class="warranty-hero-banner position-relative overflow-hidden">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <span class="badge bg-white text-success fw-bold px-3 py-1.5 rounded-pill mb-2">BẢO HÀNH LASER 2026</span>
                    <h1 class="h2 fw-bold text-white mb-2">Tra Cứu &amp; Yêu Cầu Thẩm Định Bảo Hành Điện Tử</h1>
                    <p class="text-white-50 mb-0">Nhập Mã Serial Khắc Laser Nón Vợt hoặc Mã Đơn Hàng để tự động kích hoạt tra cứu thông tin bảo hành chính hãng.</p>
                </div>
            </div>
        </div>

        <!-- Tra cứu nhanh -->
        <div class="search-glass-box">
            <h5 class="fw-bold mb-3 text-dark"><i class="bi bi-search me-2 text-success"></i>Tra Cứu Mã Serial Laser Nón Vợt</h5>
            <div class="row g-2">
                <div class="col-md-9">
                    <div class="input-group">
                        <span class="input-group-text bg-light border-end-0"><i class="bi bi-upc-scan text-muted"></i></span>
                        <input type="text" id="serialSearchInputV1" class="form-control font-mono" placeholder="Nhập Mã Serial Laser (VD: YNX-2026-DH1014-P5-01-8921) hoặc Mã ĐH" value="${searchedSerial}">
                    </div>
                </div>
                <div class="col-md-3">
                    <button type="button" class="btn btn-success w-100 fw-bold rounded-pill" onclick="executeLookupV1()">
                        <i class="bi bi-check-circle-fill me-1"></i> Xác Nhận &amp; Điền Tự Động
                    </button>
                </div>
            </div>
            <div class="mt-2 text-muted small">
                <span class="badge bg-light text-dark border me-1">Gợi ý</span> Click chọn cây vợt đã mua bên dưới hoặc nhập trực tiếp.
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/warranty/claim" method="POST" id="warrantyClaimFormV1">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="maBaoHanh" id="formMaBaoHanhV1" value="${warrantyResult.maBaoHanh}">

            <div class="row g-4">
                <!-- Cột trái: Thông tin nhận diện & Sản phẩm -->
                <div class="col-lg-5">
                    <!-- Card Sản Phẩm & Laser -->
                    <div class="card border-0 shadow-sm rounded-4 mb-4">
                        <div class="card-header bg-white border-bottom py-3">
                            <h6 class="fw-bold mb-0 text-dark"><i class="bi bi-box-seam me-2 text-success"></i>Logo &amp; Hình Ảnh Sản Phẩm Vợt</h6>
                        </div>
                        <div class="card-body p-4 text-center">
                            <div class="mb-3">
                                <span class="warranty-badge-wait" id="previewBadgeV1">
                                    <i class="bi bi-clock-history"></i> CHỜ NHẬN DIỆN
                                </span>
                            </div>
                            <div class="my-3 text-center">
                                <img id="productImagePreviewV1" src="${pageContext.request.contextPath}/assets/img/products/default-racket.png" alt="Vợt Cầu Lông" class="img-fluid rounded-3" style="max-height: 180px; object-fit: contain;">
                            </div>
                            <h5 class="fw-bold mb-1" id="productNameV1">[Chờ Xác Nhận Mã Serial / Đơn Hàng]</h5>
                            <div class="text-muted small mb-2 font-mono" id="productBrandV1">Thương hiệu: Chờ xác nhận</div>
                        </div>
                    </div>

                    <!-- Thời Gian Bảo Hành -->
                    <div class="card border-0 shadow-sm rounded-4 mb-4">
                        <div class="card-header bg-white border-bottom py-3">
                            <h6 class="fw-bold mb-0 text-dark"><i class="bi bi-calendar-check me-2 text-success"></i>Thời Gian &amp; Tình Trạng Bảo Hành</h6>
                        </div>
                        <div class="card-body p-4">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Ngày kích hoạt:</span>
                                <span class="fw-bold font-mono" id="warrantyActiveDateV1">--/--/----</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Hạn bảo hành:</span>
                                <span class="fw-bold font-mono text-success" id="warrantyExpireDateV1">--/--/----</span>
                            </div>
                            <div class="d-flex justify-content-between">
                                <span class="text-muted">Trạng thái bảo hành:</span>
                                <span class="badge bg-secondary rounded-pill" id="warrantyStatusBadgeV1">Chờ tra cứu</span>
                            </div>
                        </div>
                    </div>

                    <!-- Khách hàng xác nhận -->
                    <div class="card border-0 shadow-sm rounded-4">
                        <div class="card-body p-3 d-flex align-items-center gap-3">
                            <div class="avatar-folded-square sm">
                                <img src="${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg" id="customerAvatarV1" alt="Avatar" class="w-100 h-100 object-fit-cover">
                            </div>
                            <div>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="fw-bold" id="customerNameHeaderV1">[Chờ Xác Nhận Mã Serial / Đơn Hàng]</span>
                                    <span class="badge bg-success-subtle text-success border border-success-subtle" id="formCustomerIdBadgeV1">KH00000</span>
                                </div>
                                <small class="text-muted font-mono" id="customerEmailHeaderV1">customer@example.com</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Cột phải: Form chi tiết -->
                <div class="col-lg-7">
                    <div class="card border-0 shadow-sm rounded-4 p-4">
                        <h5 class="fw-bold mb-4 text-dark"><i class="bi bi-shield-check me-2 text-success"></i>Thông Tin Thẩm Định Bảo Hành</h5>

                        <!-- Mã Serial Khắc Laser Nón Vợt -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Mã Serial Khắc Laser Nón Vợt <span class="text-danger">*</span></label>
                            <input type="text" class="form-control font-mono" name="serialVot" id="formSerialVotV1" readonly placeholder="Mã serial laser sau khi xác nhận" required>
                        </div>

                        <!-- Mã DH_ tên Sản phẩm -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Mã DH_ tên Sản phẩm <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="maDonHangTenSP" id="formMaDonHangTenSpV1" readonly placeholder="Mã DH_ tên Sản phẩm sẽ tự động hiển thị" required>
                        </div>

                        <!-- Họ tên & SĐT (chỉ điền sau khi xác nhận) -->
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Họ và Tên Khách Hàng</label>
                                <input type="text" class="form-control" name="hoTen" id="formHoTenV1" readonly placeholder="Họ tên người yêu cầu">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Số Điện Thoại</label>
                                <input type="text" class="form-control font-mono" name="soDienThoai" id="formSoDienThoaiV1" readonly placeholder="Số điện thoại liên hệ">
                            </div>
                        </div>

                        <!-- CCCD & MST -->
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Số CCCD / Định Danh</label>
                                <input type="text" class="form-control font-mono" name="cccd" id="formCccdV1" readonly placeholder="Số CCCD">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Mã Số Thuế Cá Nhân (MST)</label>
                                <input type="text" class="form-control font-mono" name="maSoThue" id="formMaSoThueV1" readonly placeholder="Mã số thuế cá nhân">
                            </div>
                        </div>

                        <!-- Địa chỉ 34 tỉnh 2025 -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Địa Chỉ Giao Nhận Cây Vợt Bảo Hành</label>
                            <div class="row g-2 mb-2">
                                <div class="col-md-4">
                                    <select id="warrantyProvinceV1" name="province" class="form-select">
                                        <option value="">-- Tỉnh / Thành phố --</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <select id="warrantyDistrictV1" name="district" class="form-select">
                                        <option value="">-- Quận / Huyện --</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <select id="warrantyWardV1" name="ward" class="form-select">
                                        <option value="">-- Phường / Xã --</option>
                                    </select>
                                </div>
                            </div>
                            <input type="text" class="form-control" name="fullAddress" id="warrantyFullAddressV1" placeholder="Địa chỉ chi tiết (Số nhà, tên đường...)">
                        </div>

                        <!-- Mô tả hư hỏng (Khách hàng chỉ cần nhập ô này) -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Mô Tả Chi Tiết Vết Nứt / Hư Hỏng <span class="text-danger">*</span></label>
                            <textarea class="form-control" name="moTaLoi" id="formMoTaLoiV1" rows="3" placeholder="Quý khách vui lòng mô tả chi tiết vị trí vết nứt/gãy (ví dụ: góc 10h trên khung vợt khi đang đánh cầu bình thường)" required></textarea>
                        </div>

                        <!-- Cam kết chính hãng -->
                        <div class="form-check mb-4 p-3 bg-light rounded-3 border">
                            <input class="form-check-input ms-0 me-2" type="checkbox" id="camKetV1" required>
                            <label class="form-check-label text-dark small" for="camKetV1">
                                Tôi cam kết cây vợt trên là chính hãng mua tại hệ thống BADMINTON SHOP và tình trạng nứt/gãy không xuất phát từ việc đập vợt, cạch vợt với đồng đội.
                            </label>
                        </div>

                        <div class="vibe-floating-dock p-3 text-end">
                            <button type="submit" class="btn btn-success px-4 py-2.5 rounded-pill fw-bold" id="btnSubmitClaimV1" disabled>
                                <i class="bi bi-send-fill me-1"></i> Gửi Yêu Cầu Thẩm Định Bảo Hành
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </main>

    <jsp:include page="/views/layout/footer_v1.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/vietnam-address.js"></script>
    <script>
        var warrantyAddressSelectorV1 = null;
        document.addEventListener('DOMContentLoaded', function() {
            if (typeof VietnamAddressSelector !== 'undefined') {
                warrantyAddressSelectorV1 = new VietnamAddressSelector({
                    provinceSelect: 'warrantyProvinceV1',
                    districtSelect: 'warrantyDistrictV1',
                    wardSelect: 'warrantyWardV1',
                    fullAddressInput: 'warrantyFullAddressV1'
                });
            }
        });

        function executeLookupV1() {
            var val = document.getElementById('serialSearchInputV1').value.trim();
            if (!val) {
                alert('Vui lòng nhập Mã Serial Laser hoặc Mã Đơn Hàng!');
                return;
            }
            fetch('${pageContext.request.contextPath}/warranty/lookup-api?query=' + encodeURIComponent(val))
                .then(function(res) { return res.json(); })
                .then(function(data) {
                    if (data && data.success && data.warranty) {
                        executeAutoFillV1(data.warranty);
                    } else {
                        alert(data.message || 'Không tìm thấy dữ liệu bảo hành cho mã này.');
                    }
                })
                .catch(function(err) {
                    console.error('Error fetching warranty:', err);
                });
        }

        function executeAutoFillV1(w) {
            if (!w) return;
            document.getElementById('formMaBaoHanhV1').value = w.maBaoHanh || '';
            document.getElementById('formSerialVotV1').value = w.serialVot || '';
            document.getElementById('formMaDonHangTenSpV1').value = 'ĐH#' + (w.maDonHang || '') + ' - ' + (w.tenSanPham || '');
            document.getElementById('productNameV1').innerText = w.tenSanPham || 'Vợt Cầu Lông';
            document.getElementById('productBrandV1').innerText = 'Thương hiệu: ' + (w.thuongHieu || 'Chính Hãng');
            
            if (w.anhSanPham) {
                document.getElementById('productImagePreviewV1').src = '${pageContext.request.contextPath}/' + w.anhSanPham;
            }

            document.getElementById('customerNameHeaderV1').innerText = w.hoTenKhachHang || 'Khách Hàng';
            document.getElementById('formHoTenV1').value = w.hoTenKhachHang || '';
            document.getElementById('formSoDienThoaiV1').value = w.soDienThoai || '';
            document.getElementById('formCccdV1').value = w.cccd || '';
            document.getElementById('formMaSoThueV1').value = w.maSoThue || '';
            document.getElementById('formCustomerIdBadgeV1').innerText = w.maKhachHangHienThi || ('KH' + String(w.maKhachHang || 1).padStart(5, '0'));

            if (w.avatarKhachHang) {
                document.getElementById('customerAvatarV1').src = '${pageContext.request.contextPath}/' + w.avatarKhachHang;
            }

            document.getElementById('warrantyActiveDateV1').innerText = w.ngayKichHoat || '--/--/----';
            document.getElementById('warrantyExpireDateV1').innerText = w.ngayHetHan || '--/--/----';
            document.getElementById('warrantyStatusBadgeV1').className = 'badge bg-success rounded-pill';
            document.getElementById('warrantyStatusBadgeV1').innerText = w.trangThai || 'HỢP LỆ';
            document.getElementById('previewBadgeV1').className = 'badge bg-success text-white fw-bold rounded-pill px-3 py-1';
            document.getElementById('previewBadgeV1').innerHTML = '<i class="bi bi-shield-fill-check"></i> ĐÃ NHẬN DIỆN';

            var diaChiVal = w.diaChiGiaoHang || w.diaChi || '';
            if (diaChiVal) {
                document.getElementById('warrantyFullAddressV1').value = diaChiVal;
                if (warrantyAddressSelectorV1 && typeof warrantyAddressSelectorV1.tryPrepopulate === 'function') {
                    warrantyAddressSelectorV1.tryPrepopulate(diaChiVal, true);
                }
            }

            document.getElementById('btnSubmitClaimV1').disabled = false;
        }
    </script>
</body>
</html>

