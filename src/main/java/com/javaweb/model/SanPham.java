package com.javaweb.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;
import java.text.DecimalFormat;

public class SanPham {
    private int maSanPham;
    private int maDanhMuc;
    private String tenSanPham;
    private String moTa;
    private String dacTinhThucChien;
    private BigDecimal gia = BigDecimal.ZERO;
    private int soLuongTon;
    private Timestamp ngayCapNhat;
    private String thuongHieu;
    private String loaiVot;
    private String doCung;
    private String chatLieu;
    private String trongLuong;
    private String trangThai;
    // Transient field for main image path
    private String anhChinh;
    // Transient field for category name
    private String tenDanhMuc;

    public SanPham() {}

    public String getTenDanhMuc() { return tenDanhMuc; }
    public void setTenDanhMuc(String tenDanhMuc) { this.tenDanhMuc = tenDanhMuc; }

    public int getMaSanPham() { return maSanPham; }
    public void setMaSanPham(int maSanPham) { this.maSanPham = maSanPham; }

    public int getMaDanhMuc() { return maDanhMuc; }
    public void setMaDanhMuc(int maDanhMuc) { this.maDanhMuc = maDanhMuc; }

    public String getTenSanPham() { return tenSanPham; }
    public void setTenSanPham(String tenSanPham) { this.tenSanPham = tenSanPham; }

    public String getMoTa() { return moTa; }
    public void setMoTa(String moTa) { this.moTa = moTa; }

    public String getDacTinhThucChien() { return dacTinhThucChien; }
    public void setDacTinhThucChien(String dacTinhThucChien) { this.dacTinhThucChien = dacTinhThucChien; }

    public BigDecimal getGia() { return gia != null ? gia : BigDecimal.ZERO; }
    public BigDecimal getGiaBan() { return getGia(); }
    public void setGia(BigDecimal gia) { this.gia = (gia != null) ? gia : BigDecimal.ZERO; }
    public void setGiaBan(BigDecimal giaBan) { setGia(giaBan); }
    public void setGia(double gia) { this.gia = BigDecimal.valueOf(gia).setScale(2, RoundingMode.HALF_UP); }
    public double getGiaAsDouble() { return getGia().doubleValue(); }

    public int getSoLuongTon() { return soLuongTon; }
    public void setSoLuongTon(int soLuongTon) { this.soLuongTon = soLuongTon; }

    public Timestamp getNgayCapNhat() { return ngayCapNhat; }
    public void setNgayCapNhat(Timestamp ngayCapNhat) { this.ngayCapNhat = ngayCapNhat; }

    public String getThuongHieu() { return thuongHieu; }
    public void setThuongHieu(String thuongHieu) { this.thuongHieu = thuongHieu; }

    public String getLoaiVot() { return loaiVot; }
    public void setLoaiVot(String loaiVot) { this.loaiVot = loaiVot; }

    public String getDoCung() { return doCung; }
    public void setDoCung(String doCung) { this.doCung = doCung; }

    public String getChatLieu() { return chatLieu; }
    public void setChatLieu(String chatLieu) { this.chatLieu = chatLieu; }

    public String getTrongLuong() { return trongLuong; }
    public void setTrongLuong(String trongLuong) { this.trongLuong = trongLuong; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public String getAnhChinh() { return anhChinh; }
    public void setAnhChinh(String anhChinh) { this.anhChinh = anhChinh; }

    /** Format giá theo đồng: 1.250.000 đồng */
    public String getGiaFormatted() {
        DecimalFormat df = new DecimalFormat("#,###");
        return df.format(getGia().doubleValue()).replace(',', '.') + " đồng";
    }

    @Override
    public String toString() {
        return String.format("[Sản Phẩm ID: %d] %-30s | Hãng: %-15s | Giá: %,.0f đồng | Tồn kho: %d",
                maSanPham, tenSanPham, thuongHieu, getGia().doubleValue(), soLuongTon);
    }
}
