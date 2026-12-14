package com.javaweb.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;

public class ThanhToan {
    private int maThanhToan;
    private int maDonHang;
    private String maGiaoDich;
    private String phuongThucThanhToan;
    private String trangThai;
    private Timestamp thoiGianThanhToan;

    // Transient fields from JOIN queries (not in DB column)
    private int maNguoiDung;
    private BigDecimal tongTien = BigDecimal.ZERO;
    private String tenKhachHang;
    private String email;
    private String trangThaiDonHang;

    public ThanhToan() {}

    public int getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(int maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public int getMaThanhToan() { return maThanhToan; }
    public void setMaThanhToan(int maThanhToan) { this.maThanhToan = maThanhToan; }

    public int getMaDonHang() { return maDonHang; }
    public void setMaDonHang(int maDonHang) { this.maDonHang = maDonHang; }

    public String getMaGiaoDich() { return maGiaoDich; }
    public void setMaGiaoDich(String maGiaoDich) { this.maGiaoDich = maGiaoDich; }

    public String getPhuongThucThanhToan() { return phuongThucThanhToan; }
    public void setPhuongThucThanhToan(String phuongThucThanhToan) { this.phuongThucThanhToan = phuongThucThanhToan; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public Timestamp getThoiGianThanhToan() { return thoiGianThanhToan; }
    public void setThoiGianThanhToan(Timestamp thoiGianThanhToan) { this.thoiGianThanhToan = thoiGianThanhToan; }

    // Transient getters/setters
    public BigDecimal getTongTien() { return tongTien != null ? tongTien : BigDecimal.ZERO; }
    public void setTongTien(BigDecimal tongTien) { this.tongTien = (tongTien != null) ? tongTien : BigDecimal.ZERO; }
    public void setTongTien(double tongTien) { this.tongTien = BigDecimal.valueOf(tongTien).setScale(2, RoundingMode.HALF_UP); }
    public double getTongTienAsDouble() { return getTongTien().doubleValue(); }

    public String getTenKhachHang() { return tenKhachHang; }
    public void setTenKhachHang(String tenKhachHang) { this.tenKhachHang = tenKhachHang; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getTrangThaiDonHang() { return trangThaiDonHang; }
    public void setTrangThaiDonHang(String trangThaiDonHang) { this.trangThaiDonHang = trangThaiDonHang; }
}
