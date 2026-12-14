package com.javaweb.model;

import java.math.BigDecimal;
import java.util.AbstractList;

/**
 * DTO đại diện cho sản phẩm được tổng hợp trong hồ sơ Customer 360°.
 * Kế thừa AbstractList<Object> để vừa hỗ trợ typed getter/setter 100%,
 * vừa tương thích ngược tuyệt đối với JSP EL syntax dạng entry.value[i].
 */
public class CustomerProductSummary extends AbstractList<Object> {
    private String maSanPham;
    private String tenSanPham;
    private String donViTinh = "—";
    private long soLuong;
    private BigDecimal donGia = BigDecimal.ZERO;
    private BigDecimal tongThanhTien = BigDecimal.ZERO;

    public CustomerProductSummary() {}

    public CustomerProductSummary(String maSanPham, String tenSanPham, String donViTinh, long soLuong, BigDecimal donGia, BigDecimal tongThanhTien) {
        this.maSanPham = maSanPham;
        this.tenSanPham = tenSanPham;
        this.donViTinh = donViTinh != null ? donViTinh : "—";
        this.soLuong = soLuong;
        this.donGia = donGia != null ? donGia : BigDecimal.ZERO;
        this.tongThanhTien = tongThanhTien != null ? tongThanhTien : BigDecimal.ZERO;
    }

    public String getMaSanPham() {
        return maSanPham;
    }

    public void setMaSanPham(String maSanPham) {
        this.maSanPham = maSanPham;
    }

    public String getTenSanPham() {
        return tenSanPham;
    }

    public void setTenSanPham(String tenSanPham) {
        this.tenSanPham = tenSanPham;
    }

    public String getDonViTinh() {
        return donViTinh;
    }

    public void setDonViTinh(String donViTinh) {
        this.donViTinh = donViTinh;
    }

    public long getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(long soLuong) {
        this.soLuong = soLuong;
    }

    public void addSoLuong(long qty) {
        this.soLuong += qty;
    }

    public BigDecimal getDonGia() {
        return donGia;
    }

    public void setDonGia(BigDecimal donGia) {
        this.donGia = donGia;
    }

    public BigDecimal getTongThanhTien() {
        return tongThanhTien;
    }

    public void setTongThanhTien(BigDecimal tongThanhTien) {
        this.tongThanhTien = tongThanhTien;
    }

    public void addTongThanhTien(BigDecimal amount) {
        if (amount != null) {
            this.tongThanhTien = this.tongThanhTien.add(amount);
        }
    }

    @Override
    public Object get(int index) {
        switch (index) {
            case 0: return soLuong;
            case 1: return tongThanhTien;
            case 2: return donGia;
            case 3: return tenSanPham;
            case 4: return maSanPham;
            case 5: return donViTinh;
            default: throw new IndexOutOfBoundsException("Index: " + index);
        }
    }

    @Override
    public int size() {
        return 6;
    }

    /**
     * Hỗ trợ tương thích ngược kép (Dual compatibility) cho Object[]
     */
    public Object[] getValue() {
        return new Object[]{
            soLuong,
            tongThanhTien,
            donGia,
            tenSanPham,
            maSanPham,
            donViTinh
        };
    }
}

