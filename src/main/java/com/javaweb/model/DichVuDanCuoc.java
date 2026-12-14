package com.javaweb.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;

/**
 * Model đại diện cho Phiếu Dịch Vụ Đan Vợt Cầu Lông Chuyên Nghiệp (Stringing Service Ticket)
 * Master FRS Phần XVIII: FR-STR-01 -> FR-STR-30
 */
public class DichVuDanCuoc implements Serializable {
    private static final long serialVersionUID = 1L;

    public static final String STATUS_AWAITING_QUOTE = "CHO_BAO_GIA";
    public static final String STATUS_AWAITING_PAYMENT = "CHO_THANH_TOAN";
    public static final String STATUS_PAID = "DA_THANH_TOAN";
    public static final String STATUS_RECEIVED = "TIEP_NHAN";
    public static final String STATUS_STRINGING = "DANG_DAN";
    public static final String STATUS_COMPLETED = "HOAN_THANH";
    public static final String STATUS_DELIVERED = "DA_TRA_KHACH";
    public static final String STATUS_RETURNED = STATUS_DELIVERED;

    private int maPhieuDan;
    private String maPhieuHienThi;
    private int maKhachHang;
    private int maSanPham;
    private String tenKhachHang;
    private String soDienThoai;
    private String tenVot;
    private String loaiCuoc; // Yonex BG65, BG65Ti, BG80, BG66UM, Exbolt 63, Lining No.1
    private BigDecimal soKyCangKg;
    private BigDecimal soKyCangLbs;
    private String kieuDan; // 2 Nút, 4 Nút, Haribito
    private String kyThuatVien;
    private BigDecimal giaCuoc;
    private BigDecimal tienCong;
    private BigDecimal tongChiPhi;
    private String trangThai; // CHO_BAO_GIA, CHO_THANH_TOAN, DA_THANH_TOAN, TIEP_NHAN, DANG_DAN, HOAN_THANH, DA_TRA_KHACH
    private boolean daThanhToan;
    private String phuongThucThanhToan;
    private Timestamp ngayTiepNhan;
    private Timestamp ngayHenTra;
    private String ghiChu;

    public DichVuDanCuoc() {
        this.ngayTiepNhan = new Timestamp(System.currentTimeMillis());
        this.trangThai = STATUS_RECEIVED;
        this.giaCuoc = BigDecimal.ZERO;
        this.tienCong = BigDecimal.ZERO;
        this.tongChiPhi = BigDecimal.ZERO;
        this.daThanhToan = false;
    }

    public DichVuDanCuoc(int maPhieuDan, int maKhachHang, String tenKhachHang, String soDienThoai, String tenVot, String loaiCuoc, BigDecimal soKyCangKg, String kieuDan, String kyThuatVien, BigDecimal giaCuoc, BigDecimal tienCong) {
        this.maPhieuDan = maPhieuDan;
        this.maKhachHang = maKhachHang;
        this.tenKhachHang = tenKhachHang;
        this.soDienThoai = soDienThoai;
        this.tenVot = tenVot;
        this.loaiCuoc = loaiCuoc;
        this.soKyCangKg = soKyCangKg != null ? soKyCangKg : BigDecimal.ZERO;
        // 1 kg = 2.20462 lbs
        this.soKyCangLbs = this.soKyCangKg.multiply(new BigDecimal("2.20462")).setScale(1, java.math.RoundingMode.HALF_UP);
        this.kieuDan = kieuDan;
        this.kyThuatVien = kyThuatVien;
        this.giaCuoc = giaCuoc != null ? giaCuoc : BigDecimal.ZERO;
        this.tienCong = tienCong != null ? tienCong : BigDecimal.ZERO;
        this.tongChiPhi = this.giaCuoc.add(this.tienCong);
        this.trangThai = STATUS_RECEIVED;
        this.ngayTiepNhan = new Timestamp(System.currentTimeMillis());
    }

    public int getMaPhieuDan() {
        return maPhieuDan;
    }

    public void setMaPhieuDan(int maPhieuDan) {
        this.maPhieuDan = maPhieuDan;
    }

    public String getMaPhieuHienThi() {
        if (maPhieuHienThi != null && !maPhieuHienThi.trim().isEmpty()) {
            return maPhieuHienThi;
        }
        return "#DV-" + maPhieuDan;
    }

    public void setMaPhieuHienThi(String maPhieuHienThi) {
        this.maPhieuHienThi = maPhieuHienThi;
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

    public String getTenKhachHang() {
        return tenKhachHang;
    }

    public void setTenKhachHang(String tenKhachHang) {
        this.tenKhachHang = tenKhachHang;
    }

    public String getSoDienThoai() {
        return soDienThoai;
    }

    public void setSoDienThoai(String soDienThoai) {
        this.soDienThoai = soDienThoai;
    }

    public String getTenVot() {
        return tenVot;
    }

    public void setTenVot(String tenVot) {
        this.tenVot = tenVot;
    }

    public String getLoaiCuoc() {
        return loaiCuoc;
    }

    public void setLoaiCuoc(String loaiCuoc) {
        this.loaiCuoc = loaiCuoc;
    }

    public BigDecimal getSoKyCangKg() {
        return soKyCangKg;
    }

    public void setSoKyCangKg(BigDecimal soKyCangKg) {
        this.soKyCangKg = soKyCangKg;
        if (soKyCangKg != null) {
            this.soKyCangLbs = soKyCangKg.multiply(new BigDecimal("2.20462")).setScale(1, java.math.RoundingMode.HALF_UP);
        }
    }

    public BigDecimal getSoKyCangLbs() {
        return soKyCangLbs;
    }

    public void setSoKyCangLbs(BigDecimal soKyCangLbs) {
        this.soKyCangLbs = soKyCangLbs;
    }

    public String getKieuDan() {
        return kieuDan;
    }

    public void setKieuDan(String kieuDan) {
        this.kieuDan = kieuDan;
    }

    public String getKyThuatVien() {
        return kyThuatVien;
    }

    public void setKyThuatVien(String kyThuatVien) {
        this.kyThuatVien = kyThuatVien;
    }

    public BigDecimal getGiaCuoc() {
        return giaCuoc;
    }

    public void setGiaCuoc(BigDecimal giaCuoc) {
        this.giaCuoc = giaCuoc != null ? giaCuoc : BigDecimal.ZERO;
        this.recalculateTotal();
    }

    public BigDecimal getTienCong() {
        return tienCong;
    }

    public void setTienCong(BigDecimal tienCong) {
        this.tienCong = tienCong != null ? tienCong : BigDecimal.ZERO;
        this.recalculateTotal();
    }

    public BigDecimal getTongChiPhi() {
        return tongChiPhi;
    }

    public void setTongChiPhi(BigDecimal tongChiPhi) {
        this.tongChiPhi = tongChiPhi != null ? tongChiPhi : BigDecimal.ZERO;
    }

    private void recalculateTotal() {
        BigDecimal g = this.giaCuoc != null ? this.giaCuoc : BigDecimal.ZERO;
        BigDecimal c = this.tienCong != null ? this.tienCong : BigDecimal.ZERO;
        this.tongChiPhi = g.add(c);
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }

    public boolean isDaThanhToan() {
        return daThanhToan;
    }

    public void setDaThanhToan(boolean daThanhToan) {
        this.daThanhToan = daThanhToan;
    }

    public String getPhuongThucThanhToan() {
        return phuongThucThanhToan;
    }

    public void setPhuongThucThanhToan(String phuongThucThanhToan) {
        this.phuongThucThanhToan = phuongThucThanhToan;
    }

    public Timestamp getNgayTiepNhan() {
        return ngayTiepNhan;
    }

    public void setNgayTiepNhan(Timestamp ngayTiepNhan) {
        this.ngayTiepNhan = ngayTiepNhan;
    }

    public Timestamp getNgayHenTra() {
        return ngayHenTra;
    }

    public void setNgayHenTra(Timestamp ngayHenTra) {
        this.ngayHenTra = ngayHenTra;
    }

    public String getGhiChu() {
        return ghiChu;
    }

    public void setGhiChu(String ghiChu) {
        this.ghiChu = ghiChu;
    }

    @Override
    public String toString() {
        return "DichVuDanCuoc{" +
                "maPhieuDan=" + maPhieuDan +
                ", tenKhachHang='" + tenKhachHang + '\'' +
                ", tenVot='" + tenVot + '\'' +
                ", loaiCuoc='" + loaiCuoc + '\'' +
                ", soKyCangKg=" + soKyCangKg +
                ", kieuDan='" + kieuDan + '\'' +
                ", tongChiPhi=" + tongChiPhi +
                ", trangThai='" + trangThai + '\'' +
                '}';
    }
}
