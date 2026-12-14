package com.javaweb.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * Model đại diện cho Bảo Hành Điện Tử Serial Khắc Laser Chống Hàng Giả
 * (Electronic Warranty)
 * Master FRS Phần XVIII: FR-STR-19 -> FR-STR-30
 */
public class BaoHanhSanPham implements Serializable {
    private static final long serialVersionUID = 1L;

    public static final String STATUS_ACTIVE = "HIEU_LUC";
    public static final String STATUS_EXPIRED = "HET_HAN";
    public static final String STATUS_REJECTED = "TU_CHOI_DO_VA_CHAM";
    public static final String STATUS_PROCESSING = "DANG_XU_LY";

    private int maBaoHanh;
    private String serialVot; // Mã khắc Laser nón vợt
    private int maDonHang;
    private int maKhachHang;
    private int maSanPham;
    private String tenSanPham;
    private Timestamp ngayKichHoat;
    private int thoiHanThang; // Mặc định 6 hoặc 12 tháng
    private Timestamp ngayHetHan;
    private String trangThai; // HIEU_LUC, HET_HAN, TU_CHOI_DO_VA_CHAM, DANG_XU_LY
    private String lyDoBaoHanh;
    private String ketQuaThamDinh;
    private Timestamp ngayHenTra;
    private String maPhieuBaoHanh; // Mã Phiếu Bảo Hành tuần tự nghiệp vụ (BH000001, BH000002...)

    public BaoHanhSanPham() {
        this.ngayKichHoat = new Timestamp(System.currentTimeMillis());
        this.thoiHanThang = 12;
        this.trangThai = STATUS_ACTIVE;
    }

    public BaoHanhSanPham(int maBaoHanh, String serialVot, int maDonHang, int maKhachHang, int maSanPham,
            String tenSanPham, int thoiHanThang) {
        this.maBaoHanh = maBaoHanh;
        this.serialVot = serialVot;
        this.maDonHang = maDonHang;
        this.maKhachHang = maKhachHang;
        this.maSanPham = maSanPham;
        this.tenSanPham = tenSanPham;
        this.ngayKichHoat = new Timestamp(System.currentTimeMillis());
        this.thoiHanThang = thoiHanThang > 0 ? thoiHanThang : 12;
        // Ngày hết hạn = kích hoạt + thời hạn tháng
        long expireMs = this.ngayKichHoat.getTime() + (long) this.thoiHanThang * 30L * 24L * 3600L * 1000L;
        this.ngayHetHan = new Timestamp(expireMs);
        this.trangThai = STATUS_ACTIVE;
    }

    public boolean isValid() {
        return STATUS_ACTIVE.equalsIgnoreCase(trangThai) && !isExpired();
    }

    public boolean isExpired() {
        if (ngayHetHan == null)
            return false;
        return System.currentTimeMillis() > ngayHetHan.getTime();
    }

    public int getMaBaoHanh() {
        return maBaoHanh;
    }

    public void setMaBaoHanh(int maBaoHanh) {
        this.maBaoHanh = maBaoHanh;
    }

    public String getSerialVot() {
        return serialVot;
    }

    public void setSerialVot(String serialVot) {
        this.serialVot = serialVot;
    }

    public int getMaDonHang() {
        if (maDonHang <= 0 && maDinhDanhDH != null && maDinhDanhDH.startsWith("DH")) {
            try {
                int idx = maDinhDanhDH.indexOf('_');
                if (idx > 2) {
                    return Integer.parseInt(maDinhDanhDH.substring(2, idx));
                }
            } catch (Exception ignored) {
            }
        }
        return maDonHang;
    }

    public void setMaDonHang(int maDonHang) {
        this.maDonHang = maDonHang;
    }

    public int getMaKhachHang() {
        return maKhachHang;
    }

    public void setMaKhachHang(int maKhachHang) {
        this.maKhachHang = maKhachHang;
    }

    public int getMaSanPham() {
        return maSanPham;
    }

    public void setMaSanPham(int maSanPham) {
        this.maSanPham = maSanPham;
    }

    public String getTenSanPham() {
        return tenSanPham;
    }

    public void setTenSanPham(String tenSanPham) {
        this.tenSanPham = tenSanPham;
    }

    public Timestamp getNgayKichHoat() {
        return ngayKichHoat;
    }

    public void setNgayKichHoat(Timestamp ngayKichHoat) {
        this.ngayKichHoat = ngayKichHoat;
    }

    public int getThoiHanThang() {
        return thoiHanThang > 0 ? thoiHanThang : 12;
    }

    public void setThoiHanThang(int thoiHanThang) {
        this.thoiHanThang = thoiHanThang;
    }

    public Timestamp getNgayHetHan() {
        if (ngayHetHan != null) {
            return ngayHetHan;
        }
        if (ngayKichHoat != null) {
            long expireMs = ngayKichHoat.getTime() + (long) getThoiHanThang() * 30L * 24L * 3600L * 1000L;
            return new Timestamp(expireMs);
        }
        long expireMs = System.currentTimeMillis() + (12L * 30L * 24L * 3600L * 1000L);
        return new Timestamp(expireMs);
    }

    public void setNgayHetHan(Timestamp ngayHetHan) {
        this.ngayHetHan = ngayHetHan;
    }

    public String getNgayHetHanFormatted() {
        Timestamp exp = getNgayHetHan();
        if (exp != null) {
            return new java.text.SimpleDateFormat("dd/MM/yyyy").format(exp);
        }
        return "23/10/2027";
    }

    public String getNgayKichHoatFormatted() {
        Timestamp act = getNgayKichHoat();
        if (act != null) {
            return new java.text.SimpleDateFormat("dd/MM/yyyy").format(act);
        }
        return "28/10/2026";
    }

    public String getNgayDatHangFormatted() {
        Timestamp ord = getNgayDatHang();
        if (ord != null) {
            return new java.text.SimpleDateFormat("dd/MM/yyyy").format(ord);
        }
        return "28/10/2026";
    }

    public String getThoiHanBadgeText() {
        return "Còn hạn đến " + getNgayHetHanFormatted() + " (" + getThoiHanThang() + " Tháng)";
    }

    public String getTrangThaiHienThi() {
        if (STATUS_PROCESSING.equalsIgnoreCase(trangThai))
            return "Đang thẩm định";
        if (STATUS_EXPIRED.equalsIgnoreCase(trangThai) || isExpired())
            return "Hết hạn bảo hành";
        if (STATUS_REJECTED.equalsIgnoreCase(trangThai))
            return "Từ chối (Va chạm)";
        return "Còn hiệu lực";
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }

    public String getLyDoBaoHanh() {
        return lyDoBaoHanh;
    }

    public void setLyDoBaoHanh(String lyDoBaoHanh) {
        this.lyDoBaoHanh = lyDoBaoHanh;
    }

    public String getKetQuaThamDinh() {
        return ketQuaThamDinh;
    }

    public void setKetQuaThamDinh(String ketQuaThamDinh) {
        this.ketQuaThamDinh = ketQuaThamDinh;
    }

    // Các trường liên kết hiển thị tự động theo yêu cầu (Mã DH_ tên Sản phẩm, Khách
    // hàng, SĐT)
    private String maDinhDanhDH; // Ví dụ: DH1014_Mizuno Caliber AF
    private String hoTenKhachHang;
    private String soDienThoai;
    private String diaChiGiaoHang;
    private Timestamp ngayDatHang;

    public String getMaDinhDanhDH() {
        if (maDinhDanhDH != null && !maDinhDanhDH.trim().isEmpty()) {
            return maDinhDanhDH;
        }
        if (maDonHang > 0 && tenSanPham != null) {
            return "DH" + maDonHang + "_" + tenSanPham;
        }
        return "DH" + (maDonHang > 0 ? maDonHang : "") + (tenSanPham != null ? "_" + tenSanPham : "");
    }

    public void setMaDinhDanhDH(String maDinhDanhDH) {
        this.maDinhDanhDH = maDinhDanhDH;
    }

    public String getHoTenKhachHang() {
        return hoTenKhachHang;
    }

    public void setHoTenKhachHang(String hoTenKhachHang) {
        this.hoTenKhachHang = hoTenKhachHang;
    }

    public String getSoDienThoai() {
        return soDienThoai;
    }

    public void setSoDienThoai(String soDienThoai) {
        this.soDienThoai = soDienThoai;
    }

    public String getDiaChiGiaoHang() {
        return diaChiGiaoHang;
    }

    public void setDiaChiGiaoHang(String diaChiGiaoHang) {
        this.diaChiGiaoHang = diaChiGiaoHang;
    }

    public Timestamp getNgayDatHang() {
        return ngayDatHang != null ? ngayDatHang : ngayKichHoat;
    }

    public void setNgayDatHang(Timestamp ngayDatHang) {
        this.ngayDatHang = ngayDatHang;
    }

    // Các trường đồng bộ hồ sơ khách hàng & định danh (CCCD, MST, Avatar, Mã KH)
    private String cccd;
    private String maSoThue;
    private String avatarKhachHang;
    private String maKhachHangHienThi;

    // Các trường sản phẩm (Ảnh cây vợt, Thương hiệu)
    private String anhSanPham;
    private String thuongHieu;

    public String getCccd() {
        return cccd != null ? cccd : "";
    }

    public void setCccd(String cccd) {
        this.cccd = cccd;
    }

    public String getMaSoThue() {
        return maSoThue != null ? maSoThue : "";
    }

    public void setMaSoThue(String maSoThue) {
        this.maSoThue = maSoThue;
    }

    public String getAvatarKhachHang() {
        if (avatarKhachHang != null && !avatarKhachHang.trim().isEmpty()) {
            return avatarKhachHang.trim();
        }
        return "assets/img/profile/default-avatar.svg";
    }

    public void setAvatarKhachHang(String avatarKhachHang) {
        this.avatarKhachHang = avatarKhachHang;
    }

    public String getMaKhachHangHienThi() {
        if (maKhachHangHienThi != null && !maKhachHangHienThi.trim().isEmpty()) {
            return maKhachHangHienThi;
        }
        if (maKhachHang > 0) {
            return String.format("KH%05d", maKhachHang);
        }
        return "KH00001";
    }

    public void setMaKhachHangHienThi(String maKhachHangHienThi) {
        this.maKhachHangHienThi = maKhachHangHienThi;
    }

    public String getAnhSanPham() {
        if (anhSanPham != null && !anhSanPham.trim().isEmpty()) {
            return anhSanPham.trim();
        }
        return "assets/img/default-racket.png";
    }

    public String getAnhChinh() {
        return getAnhSanPham();
    }

    public void setAnhSanPham(String anhSanPham) {
        this.anhSanPham = anhSanPham;
    }

    public String getThuongHieu() {
        if (thuongHieu != null && !thuongHieu.trim().isEmpty()) {
            return thuongHieu.trim();
        }
        if (tenSanPham != null) {
            String lower = tenSanPham.toLowerCase();
            if (lower.contains("yonex"))
                return "Yonex";
            if (lower.contains("victor"))
                return "Victor";
            if (lower.contains("lining") || lower.contains("li-ning"))
                return "Li-Ning";
            if (lower.contains("mizuno"))
                return "Mizuno";
            if (lower.contains("apacs"))
                return "Apacs";
        }
        return "Chính Hãng";
    }

    public void setThuongHieu(String thuongHieu) {
        this.thuongHieu = thuongHieu;
    }

    private java.math.BigDecimal donGia = java.math.BigDecimal.valueOf(1650000);

    public java.math.BigDecimal getDonGia() {
        return donGia != null ? donGia : java.math.BigDecimal.valueOf(1650000);
    }

    public void setDonGia(java.math.BigDecimal donGia) {
        this.donGia = donGia;
    }

    public String getDonGiaFormatted() {
        java.text.DecimalFormat df = new java.text.DecimalFormat("#,###");
        return df.format(getDonGia().doubleValue()).replace(',', '.') + " đồng";
    }

    /**
     * Tính toán số ngày bảo hành còn lại tính từ thời điểm hiện tại
     */
    public long getSoNgayConLai() {
        if (ngayHetHan == null) return 0;
        long diffMs = ngayHetHan.getTime() - System.currentTimeMillis();
        return diffMs > 0 ? (diffMs / (1000L * 60L * 60L * 24L)) : 0;
    }

    /**
     * Chuỗi văn bản hiển thị số ngày còn lại để tra cứu và xử lý bảo hành
     */
    public String getThoiHanConLaiText() {
        if (isExpired()) {
            return "Đã hết hạn bảo hành";
        }
        long days = getSoNgayConLai();
        if (days <= 0) {
            return "Hết hạn hôm nay";
        }
        return "Còn lại " + days + " ngày bảo hành";
    }

    /**
     * Mã Phiếu Bảo Hành Sản Phẩm (BH theo thứ tự 6 chữ số: BH000001, BH000002, BH000003...)
     */
    public String getMaPhieuBaoHanh() {
        if (maPhieuBaoHanh != null && !maPhieuBaoHanh.trim().isEmpty()) {
            return maPhieuBaoHanh.trim();
        }
        if (maBaoHanh > 0) {
            return String.format("BH%06d", maBaoHanh);
        }
        return "BH-" + (serialVot != null ? serialVot : "000001");
    }

    public void setMaPhieuBaoHanh(String maPhieuBaoHanh) {
        this.maPhieuBaoHanh = maPhieuBaoHanh;
    }

    public Timestamp getNgayHenTra() {
        return ngayHenTra;
    }

    public void setNgayHenTra(Timestamp ngayHenTra) {
        this.ngayHenTra = ngayHenTra;
    }

    public String getNgayHenTraFormatted() {
        if (ngayHenTra == null) return "";
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy");
        return sdf.format(ngayHenTra);
    }

    public String getTrangThaiDienGiai() {
        if (STATUS_PROCESSING.equalsIgnoreCase(trangThai)) {
            return "Đang gửi hãng giám định vết nứt";
        } else if (STATUS_ACTIVE.equalsIgnoreCase(trangThai) || "DUOC_BAO_HANH".equalsIgnoreCase(trangThai)) {
            return "Chấp nhận bảo hành đổi vợt mới";
        } else if (STATUS_REJECTED.equalsIgnoreCase(trangThai) || "TU_CHOI_BAO_HANH".equalsIgnoreCase(trangThai)) {
            return "Từ chối bảo hành do đấu kiếm/va chạm ngoài sân";
        } else if (STATUS_EXPIRED.equalsIgnoreCase(trangThai)) {
            return "Đã hết hạn bảo hành";
        }
        return trangThai != null ? trangThai : "";
    }

    @Override
    public String toString() {
        return "BaoHanhSanPham{" +
                "maBaoHanh=" + maBaoHanh +
                ", serialVot='" + serialVot + '\'' +
                ", maDinhDanhDH='" + getMaDinhDanhDH() + '\'' +
                ", tenSanPham='" + tenSanPham + '\'' +
                ", ngayHetHan=" + ngayHetHan +
                ", trangThai='" + trangThai + '\'' +
                '}';
    }
}
