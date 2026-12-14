package com.javaweb.model;

import java.math.BigDecimal;
import java.math.RoundingMode;

/**
 * Model đại diện cho từng dòng chi tiết sản phẩm trên Hóa đơn.
 * Snapshot tên sản phẩm và đơn giá tại thời điểm xuất hóa đơn.
 */
public class HoaDonChiTiet {
    private int maHoaDonChiTiet;
    private int maHoaDon;
    private int maSanPham;
    private String tenSanPhamSnapshot;
    private String maSanPhamSnapshot;
    private int soLuong;
    private BigDecimal donGia = BigDecimal.ZERO;
    private BigDecimal thanhTien = BigDecimal.ZERO;
    private String hinhAnh;
    private String donViTinh;
    private String thueSuatVat = "8%";
    private int phanTramGiam = 0;
    private BigDecimal giaSauGiam;

    public HoaDonChiTiet() {}

    public String getHinhAnh() {
        if (hinhAnh != null && !hinhAnh.trim().isEmpty() && !hinhAnh.contains("assets/images/products")) {
            String trimmed = hinhAnh.trim();
            if (trimmed.contains("Vợt") || trimmed.contains("Apacs") || trimmed.contains("SP1_") || trimmed.contains("SP1 ")) {
                return "assets/img/product-1.png";
            }
            return trimmed;
        }
        try {
            String physical = com.javaweb.service.ProductImageSyncService.findPhysicalImageForProduct(null, maSanPham);
            if (physical != null && !physical.trim().isEmpty()) {
                if (physical.contains("Vợt") || physical.contains("Apacs") || physical.contains("SP1_") || physical.contains("SP1 ")) {
                    return "assets/img/product-1.png";
                }
                this.hinhAnh = physical.trim();
                return this.hinhAnh;
            }
        } catch (Exception ignored) {}
        return "assets/img/product-1.png";
    }
    public void setHinhAnh(String hinhAnh) { this.hinhAnh = hinhAnh; }

    public String getDonViTinh() {
        if (donViTinh != null && !donViTinh.trim().isEmpty()) return donViTinh;
        if (tenSanPhamSnapshot != null) {
            String lower = tenSanPhamSnapshot.toLowerCase();
            if (lower.contains("vợt") || lower.contains("vot") || lower.contains("racket")) return "Cây";
            if (lower.contains("cầu") || lower.contains("cau") || lower.contains("ống") || lower.contains("ong")) return "Ống";
            if (lower.contains("cước") || lower.contains("dây") || lower.contains("cuoc")) return "Cuộn";
            if (lower.contains("giày") || lower.contains("giay") || lower.contains("tất") || lower.contains("tat")) return "Đôi";
            if (lower.contains("áo") || lower.contains("quần") || lower.contains("ao") || lower.contains("quan") || lower.contains("túi") || lower.contains("balo")) return "Cái";
        }
        return "Cây";
    }
    public void setDonViTinh(String donViTinh) { this.donViTinh = donViTinh; }

    public String getThueSuatVat() { return thueSuatVat != null ? thueSuatVat : "8%"; }
    public void setThueSuatVat(String thueSuatVat) { this.thueSuatVat = thueSuatVat; }

    public BigDecimal getTienThueVat() {
        if (thanhTien == null || thanhTien.compareTo(BigDecimal.ZERO) <= 0) return BigDecimal.ZERO;
        return thanhTien.multiply(new BigDecimal("8")).divide(new BigDecimal("108"), 0, RoundingMode.HALF_UP);
    }

    public HoaDonChiTiet(int maSanPham, String tenSanPhamSnapshot, String maSanPhamSnapshot, int soLuong, BigDecimal donGia, BigDecimal thanhTien) {
        this.maSanPham = maSanPham;
        this.tenSanPhamSnapshot = tenSanPhamSnapshot;
        this.maSanPhamSnapshot = maSanPhamSnapshot;
        this.soLuong = soLuong;
        this.donGia = donGia;
        this.thanhTien = thanhTien;
    }

    public HoaDonChiTiet(int maSanPham, String tenSanPhamSnapshot, String maSanPhamSnapshot, int soLuong, double donGia, double thanhTien) {
        this.maSanPham = maSanPham;
        this.tenSanPhamSnapshot = tenSanPhamSnapshot;
        this.maSanPhamSnapshot = maSanPhamSnapshot;
        this.soLuong = soLuong;
        this.donGia = BigDecimal.valueOf(donGia).setScale(2, RoundingMode.HALF_UP);
        this.thanhTien = BigDecimal.valueOf(thanhTien).setScale(2, RoundingMode.HALF_UP);
    }

    public int getMaHoaDonChiTiet() { return maHoaDonChiTiet; }
    public void setMaHoaDonChiTiet(int maHoaDonChiTiet) { this.maHoaDonChiTiet = maHoaDonChiTiet; }

    public int getMaHoaDon() { return maHoaDon; }
    public void setMaHoaDon(int maHoaDon) { this.maHoaDon = maHoaDon; }

    public int getMaSanPham() { return maSanPham; }
    public void setMaSanPham(int maSanPham) { this.maSanPham = maSanPham; }

    public String getTenSanPhamSnapshot() { return tenSanPhamSnapshot; }
    public void setTenSanPhamSnapshot(String tenSanPhamSnapshot) { this.tenSanPhamSnapshot = tenSanPhamSnapshot; }

    public String getMaSanPhamSnapshot() { return maSanPhamSnapshot; }
    public void setMaSanPhamSnapshot(String maSanPhamSnapshot) { this.maSanPhamSnapshot = maSanPhamSnapshot; }

    public int getSoLuong() { return soLuong; }
    public void setSoLuong(int soLuong) { this.soLuong = soLuong; }

    public BigDecimal getDonGia() { return donGia != null ? donGia : BigDecimal.ZERO; }
    public void setDonGia(BigDecimal donGia) { this.donGia = (donGia != null) ? donGia : BigDecimal.ZERO; }
    public void setDonGia(double donGia) { this.donGia = BigDecimal.valueOf(donGia).setScale(2, RoundingMode.HALF_UP); }

    public BigDecimal getThanhTien() { return thanhTien != null ? thanhTien : BigDecimal.ZERO; }
    public void setThanhTien(BigDecimal thanhTien) { this.thanhTien = (thanhTien != null) ? thanhTien : BigDecimal.ZERO; }
    public void setThanhTien(double thanhTien) { this.thanhTien = BigDecimal.valueOf(thanhTien).setScale(2, RoundingMode.HALF_UP); }

    public int getPhanTramGiam() { return phanTramGiam; }
    public void setPhanTramGiam(int phanTramGiam) { this.phanTramGiam = phanTramGiam; }

    public BigDecimal getGiaSauGiam() {
        if (giaSauGiam != null) return giaSauGiam;
        if (phanTramGiam > 0) {
            BigDecimal multiplier = BigDecimal.valueOf(100 - phanTramGiam);
            return (donGia != null ? donGia : BigDecimal.ZERO).multiply(multiplier).divide(BigDecimal.valueOf(100), 0, RoundingMode.HALF_UP);
        }
        return donGia != null ? donGia : BigDecimal.ZERO;
    }
    public void setGiaSauGiam(BigDecimal giaSauGiam) { this.giaSauGiam = giaSauGiam; }

    public String getTenSanPham() { return tenSanPhamSnapshot; }
    public String getAnhSanPham() { return getHinhAnh(); }
    public BigDecimal getGiaBan() { return donGia != null ? donGia : BigDecimal.ZERO; }

    @Override
    public String toString() {
        return String.format("HoaDonChiTiet[SP: %s | SL: %d | Gia: %,.0f | ThanhTien: %,.0f]",
                tenSanPhamSnapshot, soLuong, getDonGia().doubleValue(), getThanhTien().doubleValue());
    }
}
