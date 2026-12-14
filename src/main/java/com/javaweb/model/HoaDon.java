package com.javaweb.model;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

/**
 * Model đại diện cho Hóa đơn bán hàng điện tử (Snapshot bất biến).
 * Lưu trữ đầy đủ thông tin Người Bán, Người Mua, Tài chính, Phương thức tại thời điểm phát hành.
 */
public class HoaDon {
    private int maHoaDon;
    private int maDonHang;
    private String soHoaDon;
    private String mauSo = "01GTKT0/001";
    private String kyHieu = "SM/26E";
    private String maTraCuu;
    private int maNguoiDung;

    // Snapshot Người Bán
    private String tenNguoiBan;
    private String maSoThueNguoiBan;
    private String diaChiNguoiBan;
    private String soDienThoaiNguoiBan;
    private String emailNguoiBan;

    // Snapshot Người Mua (Khách hàng)
    private String tenKhachHang;
    private String maKhachHang;
    private String soDienThoaiKhachHang;
    private String emailKhachHang;
    private String diaChiKhachHang;
    private String maSoThueKhachHang;
    private String cccd;

    // Tài chính & Phương thức
    private String phuongThucThanhToan;
    private java.math.BigDecimal tongTienHang = java.math.BigDecimal.ZERO;
    private java.math.BigDecimal tienGiam = java.math.BigDecimal.ZERO;
    private java.math.BigDecimal phiVanChuyen = java.math.BigDecimal.ZERO;
    private java.math.BigDecimal tongThanhToan = java.math.BigDecimal.ZERO;
    private String trangThai = "Đã phát hành";
    private Timestamp ngayLap;

    // Danh sách sản phẩm chi tiết trong hóa đơn
    private List<HoaDonChiTiet> chiTietList = new ArrayList<>();

    public HoaDon() {}

    public int getMaHoaDon() { return maHoaDon; }
    public void setMaHoaDon(int maHoaDon) { this.maHoaDon = maHoaDon; }

    public int getMaDonHang() { return maDonHang; }
    public void setMaDonHang(int maDonHang) { this.maDonHang = maDonHang; }

    public String getSoHoaDon() { return soHoaDon; }
    public void setSoHoaDon(String soHoaDon) { this.soHoaDon = soHoaDon; }

    public String getMauSo() { return mauSo; }
    public void setMauSo(String mauSo) { this.mauSo = mauSo; }

    public String getKyHieu() { return kyHieu; }
    public void setKyHieu(String kyHieu) { this.kyHieu = kyHieu; }

    public String getMaTraCuu() { return maTraCuu; }
    public void setMaTraCuu(String maTraCuu) { this.maTraCuu = maTraCuu; }

    public int getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(int maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public String getTenNguoiBan() { return tenNguoiBan; }
    public void setTenNguoiBan(String tenNguoiBan) { this.tenNguoiBan = tenNguoiBan; }

    public String getMaSoThueNguoiBan() { return maSoThueNguoiBan; }
    public void setMaSoThueNguoiBan(String maSoThueNguoiBan) { this.maSoThueNguoiBan = maSoThueNguoiBan; }

    public String getDiaChiNguoiBan() { return diaChiNguoiBan; }
    public void setDiaChiNguoiBan(String diaChiNguoiBan) { this.diaChiNguoiBan = diaChiNguoiBan; }

    public String getSoDienThoaiNguoiBan() { return soDienThoaiNguoiBan; }
    public void setSoDienThoaiNguoiBan(String soDienThoaiNguoiBan) { this.soDienThoaiNguoiBan = soDienThoaiNguoiBan; }

    public String getEmailNguoiBan() { return emailNguoiBan; }
    public void setEmailNguoiBan(String emailNguoiBan) { this.emailNguoiBan = emailNguoiBan; }

    public String getTenKhachHang() { return tenKhachHang; }
    public void setTenKhachHang(String tenKhachHang) { this.tenKhachHang = tenKhachHang; }

    public String getMaKhachHang() { return maKhachHang; }
    public void setMaKhachHang(String maKhachHang) { this.maKhachHang = maKhachHang; }

    public String getSoDienThoaiKhachHang() { return soDienThoaiKhachHang; }
    public void setSoDienThoaiKhachHang(String soDienThoaiKhachHang) { this.soDienThoaiKhachHang = soDienThoaiKhachHang; }

    public String getEmailKhachHang() { return emailKhachHang; }
    public void setEmailKhachHang(String emailKhachHang) { this.emailKhachHang = emailKhachHang; }

    public String getDiaChiKhachHang() { return diaChiKhachHang; }
    public void setDiaChiKhachHang(String diaChiKhachHang) { this.diaChiKhachHang = diaChiKhachHang; }

    public String getMaSoThueKhachHang() { return maSoThueKhachHang; }
    public void setMaSoThueKhachHang(String maSoThueKhachHang) { this.maSoThueKhachHang = maSoThueKhachHang; }

    public String getCccd() { return cccd; }
    public void setCccd(String cccd) { this.cccd = cccd; }

    public String getPhuongThucThanhToan() { return phuongThucThanhToan; }
    public void setPhuongThucThanhToan(String phuongThucThanhToan) { this.phuongThucThanhToan = phuongThucThanhToan; }

    public java.math.BigDecimal getTongTienHang() { return tongTienHang != null ? tongTienHang : java.math.BigDecimal.ZERO; }
    public void setTongTienHang(java.math.BigDecimal tongTienHang) { this.tongTienHang = (tongTienHang != null) ? tongTienHang : java.math.BigDecimal.ZERO; }
    public void setTongTienHang(double tongTienHang) { this.tongTienHang = java.math.BigDecimal.valueOf(tongTienHang).setScale(2, java.math.RoundingMode.HALF_UP); }

    public java.math.BigDecimal getTienGiam() { return tienGiam != null ? tienGiam : java.math.BigDecimal.ZERO; }
    public void setTienGiam(java.math.BigDecimal tienGiam) { this.tienGiam = (tienGiam != null) ? tienGiam : java.math.BigDecimal.ZERO; }
    public void setTienGiam(double tienGiam) { this.tienGiam = java.math.BigDecimal.valueOf(tienGiam).setScale(2, java.math.RoundingMode.HALF_UP); }

    public java.math.BigDecimal getPhiVanChuyen() { return phiVanChuyen != null ? phiVanChuyen : java.math.BigDecimal.ZERO; }
    public void setPhiVanChuyen(java.math.BigDecimal phiVanChuyen) { this.phiVanChuyen = (phiVanChuyen != null) ? phiVanChuyen : java.math.BigDecimal.ZERO; }
    public void setPhiVanChuyen(double phiVanChuyen) { this.phiVanChuyen = java.math.BigDecimal.valueOf(phiVanChuyen).setScale(2, java.math.RoundingMode.HALF_UP); }

    public java.math.BigDecimal getTongThanhToan() { return tongThanhToan != null ? tongThanhToan : java.math.BigDecimal.ZERO; }
    public void setTongThanhToan(java.math.BigDecimal tongThanhToan) { this.tongThanhToan = (tongThanhToan != null) ? tongThanhToan : java.math.BigDecimal.ZERO; }
    public void setTongThanhToan(double tongThanhToan) { this.tongThanhToan = java.math.BigDecimal.valueOf(tongThanhToan).setScale(2, java.math.RoundingMode.HALF_UP); }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public Timestamp getNgayLap() { return ngayLap; }
    public void setNgayLap(Timestamp ngayLap) { this.ngayLap = ngayLap; }

    public List<HoaDonChiTiet> getChiTietList() { return chiTietList; }
    public void setChiTietList(List<HoaDonChiTiet> chiTietList) { this.chiTietList = chiTietList; }

    @Override
    public String toString() {
        return String.format("HoaDon[So: %s | MaTraCuu: %s | DonHang: #%d | Khach: %s (%s) | Tong: %,.0f VND]",
                soHoaDon, maTraCuu, maDonHang, tenKhachHang, maKhachHang, getTongThanhToan().doubleValue());
    }
}
