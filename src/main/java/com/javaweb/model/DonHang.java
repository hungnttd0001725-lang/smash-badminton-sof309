package com.javaweb.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;

public class DonHang {
    private int maDonHang;
    private int maNguoiDung;
    private Integer maGiamGia;
    private Timestamp ngayDat;
    private BigDecimal tongTien = BigDecimal.ZERO;
    private String trangThaiDonHang;
    private String diaChiGiaoHang;
    private String soDienThoaiNhan;
    private String ghiChu;
    private String lyDoHuy;
    private String phuongThucThanhToan;
    private String trangThaiThanhToan;

    public DonHang() {}

    public int getMaDonHang() { return maDonHang; }
    public void setMaDonHang(int maDonHang) { this.maDonHang = maDonHang; }

    public int getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(int maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public Integer getMaGiamGia() { return maGiamGia; }
    public void setMaGiamGia(Integer maGiamGia) { this.maGiamGia = maGiamGia; }

    public Timestamp getNgayDat() { return ngayDat; }
    public void setNgayDat(Timestamp ngayDat) { this.ngayDat = ngayDat; }

    public String getNgayDatFormatted() {
        if (ngayDat == null) return "28/10/2026";
        return new java.text.SimpleDateFormat("dd/MM/yyyy").format(ngayDat);
    }

    public String getGioDatFormatted() {
        if (ngayDat == null) return "19:40";
        return new java.text.SimpleDateFormat("HH:mm").format(ngayDat);
    }

    public BigDecimal getTongTien() { return tongTien != null ? tongTien : BigDecimal.ZERO; }
    public void setTongTien(BigDecimal tongTien) { this.tongTien = (tongTien != null) ? tongTien : BigDecimal.ZERO; }
    public void setTongTien(double tongTien) { this.tongTien = BigDecimal.valueOf(tongTien).setScale(2, RoundingMode.HALF_UP); }
    public double getTongTienAsDouble() { return getTongTien().doubleValue(); }

    public String getTrangThaiDonHang() { return trangThaiDonHang; }
    public void setTrangThaiDonHang(String trangThaiDonHang) { this.trangThaiDonHang = trangThaiDonHang; }
    public String getTrangThai() { return trangThaiDonHang; }
    public void setTrangThai(String trangThai) { this.trangThaiDonHang = trangThai; }

    public String getDiaChiGiaoHang() { return diaChiGiaoHang; }
    public void setDiaChiGiaoHang(String diaChiGiaoHang) { this.diaChiGiaoHang = diaChiGiaoHang; }

    public String getSoDienThoaiNhan() { return soDienThoaiNhan; }
    public void setSoDienThoaiNhan(String soDienThoaiNhan) { this.soDienThoaiNhan = soDienThoaiNhan; }

    public String getGhiChu() { return ghiChu; }
    public void setGhiChu(String ghiChu) { this.ghiChu = ghiChu; }

    public String getLyDoHuy() { return lyDoHuy; }
    public void setLyDoHuy(String lyDoHuy) { this.lyDoHuy = lyDoHuy; }

    public String getPhuongThucThanhToan() { return phuongThucThanhToan; }
    public void setPhuongThucThanhToan(String phuongThucThanhToan) { this.phuongThucThanhToan = phuongThucThanhToan; }

    public String getTrangThaiThanhToan() { return trangThaiThanhToan; }
    public void setTrangThaiThanhToan(String trangThaiThanhToan) { this.trangThaiThanhToan = trangThaiThanhToan; }

    @Override public String toString() { return String.format("[Đơn Hàng ID: %d] Tổng tiền: %,.0f | Trạng thái: %s | Ngày tạo: %s", maDonHang, getTongTien().doubleValue(), trangThaiDonHang, ngayDat); }
}

