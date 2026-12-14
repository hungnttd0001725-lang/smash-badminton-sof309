package com.javaweb.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;

public class ChiTietDonHang {
    private int maChiTietDonHang;
    private int maDonHang;
    private int maSanPham;
    private int soLuong;
    private BigDecimal giaBan = BigDecimal.ZERO;
    
    // Extra fields for UI
    private String tenSanPham;
    private String thuongHieu;
    private String anhSanPham;
    private int phanTramGiam = 0;
    private BigDecimal giaSauGiam;
    private BigDecimal thanhTienSauGiam;

    public ChiTietDonHang() {}

    public int getMaChiTietDonHang() { return maChiTietDonHang; }
    public void setMaChiTietDonHang(int maChiTietDonHang) { this.maChiTietDonHang = maChiTietDonHang; }

    public int getMaDonHang() { return maDonHang; }
    public void setMaDonHang(int maDonHang) { this.maDonHang = maDonHang; }

    public int getMaSanPham() { return maSanPham; }
    public void setMaSanPham(int maSanPham) { this.maSanPham = maSanPham; }

    public int getSoLuong() { return soLuong; }
    public void setSoLuong(int soLuong) { this.soLuong = soLuong; }

    public BigDecimal getGiaBan() { return giaBan != null ? giaBan : BigDecimal.ZERO; }
    public void setGiaBan(BigDecimal giaBan) { this.giaBan = (giaBan != null) ? giaBan : BigDecimal.ZERO; }
    public void setGiaBan(double giaBan) { this.giaBan = BigDecimal.valueOf(giaBan).setScale(2, RoundingMode.HALF_UP); }
    public double getGiaBanAsDouble() { return getGiaBan().doubleValue(); }

    public String getTenSanPham() { return tenSanPham; }
    public void setTenSanPham(String tenSanPham) { this.tenSanPham = tenSanPham; }

    public String getThuongHieu() { return thuongHieu; }
    public void setThuongHieu(String thuongHieu) { this.thuongHieu = thuongHieu; }

    public String getAnhSanPham() { return anhSanPham; }
    public void setAnhSanPham(String anhSanPham) { this.anhSanPham = anhSanPham; }

    public int getPhanTramGiam() { return phanTramGiam; }
    public void setPhanTramGiam(int phanTramGiam) { this.phanTramGiam = phanTramGiam; }

    public BigDecimal getGiaSauGiam() {
        if (giaSauGiam != null) return giaSauGiam;
        if (phanTramGiam > 0) {
            BigDecimal multiplier = BigDecimal.valueOf(100 - phanTramGiam);
            return getGiaBan().multiply(multiplier).divide(BigDecimal.valueOf(100), 0, RoundingMode.HALF_UP);
        }
        return getGiaBan();
    }
    public void setGiaSauGiam(BigDecimal giaSauGiam) { this.giaSauGiam = giaSauGiam; }

    public BigDecimal getThanhTienSauGiam() {
        if (thanhTienSauGiam != null) return thanhTienSauGiam;
        return getGiaSauGiam().multiply(BigDecimal.valueOf(soLuong)).setScale(2, RoundingMode.HALF_UP);
    }
    public void setThanhTienSauGiam(BigDecimal thanhTienSauGiam) { this.thanhTienSauGiam = thanhTienSauGiam; }

    public String getTenSanPhamSnapshot() {
        return tenSanPham != null && !tenSanPham.trim().isEmpty() ? tenSanPham.trim() : "Sản phẩm #" + maSanPham;
    }

    public String getMaSanPhamSnapshot() {
        return String.format("SP%03d", maSanPham);
    }

    public String getHinhAnh() {
        if (anhSanPham != null && !anhSanPham.trim().isEmpty()) {
            return anhSanPham.trim();
        }
        return "assets/img/product-1.png";
    }

    public BigDecimal getDonGia() {
        return getGiaBan();
    }

    public String getGiaBanFormatted() {
        DecimalFormat df = new DecimalFormat("#,###");
        return df.format(getGiaBan().doubleValue()).replace(',', '.') + " đồng";
    }

    public BigDecimal getGia() {
        return getGiaBan();
    }

    public BigDecimal getThanhTien() {
        return getGiaBan().multiply(BigDecimal.valueOf(soLuong)).setScale(2, RoundingMode.HALF_UP);
    }

    public double getThanhTienAsDouble() {
        return getThanhTien().doubleValue();
    }

    public String getThanhTienFormatted() {
        DecimalFormat df = new DecimalFormat("#,###");
        return df.format(getThanhTien().doubleValue()).replace(',', '.') + " đồng";
    }
}
