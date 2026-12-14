package com.javaweb.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Date;

/**
 * Model đại diện cho Chi Tiết Hàng Hóa Trong Phiếu Nhập Kho (Receipt Item)
 * Master FRS Phần XVII: FR-SUP-07 -> FR-SUP-24
 */
public class ChiTietPhieuNhap implements Serializable {
    private static final long serialVersionUID = 1L;

    private int maChiTiet;
    private int maPhieuNhap;
    private int maSanPham;
    private String tenSanPham;
    private int soLuongNhap;
    private BigDecimal donGiaNhap;
    private BigDecimal thanhTien;
    private String soLo;
    private Date ngaySanXuat;

    public ChiTietPhieuNhap() {
        this.soLuongNhap = 0;
        this.donGiaNhap = BigDecimal.ZERO;
        this.thanhTien = BigDecimal.ZERO;
    }

    public ChiTietPhieuNhap(int maChiTiet, int maPhieuNhap, int maSanPham, String tenSanPham, int soLuongNhap, BigDecimal donGiaNhap, String soLo, Date ngaySanXuat) {
        this.maChiTiet = maChiTiet;
        this.maPhieuNhap = maPhieuNhap;
        this.maSanPham = maSanPham;
        this.tenSanPham = tenSanPham;
        this.soLuongNhap = soLuongNhap;
        this.donGiaNhap = donGiaNhap != null ? donGiaNhap : BigDecimal.ZERO;
        this.thanhTien = this.donGiaNhap.multiply(BigDecimal.valueOf(soLuongNhap));
        this.soLo = soLo;
        this.ngaySanXuat = ngaySanXuat;
    }

    public int getMaChiTiet() {
        return maChiTiet;
    }

    public void setMaChiTiet(int maChiTiet) {
        this.maChiTiet = maChiTiet;
    }

    public int getMaPhieuNhap() {
        return maPhieuNhap;
    }

    public void setMaPhieuNhap(int maPhieuNhap) {
        this.maPhieuNhap = maPhieuNhap;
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

    public int getSoLuongNhap() {
        return soLuongNhap;
    }

    public void setSoLuongNhap(int soLuongNhap) {
        this.soLuongNhap = soLuongNhap;
        if (this.donGiaNhap != null) {
            this.thanhTien = this.donGiaNhap.multiply(BigDecimal.valueOf(soLuongNhap));
        }
    }

    public BigDecimal getDonGiaNhap() {
        return donGiaNhap;
    }

    public void setDonGiaNhap(BigDecimal donGiaNhap) {
        this.donGiaNhap = donGiaNhap != null ? donGiaNhap : BigDecimal.ZERO;
        this.thanhTien = this.donGiaNhap.multiply(BigDecimal.valueOf(this.soLuongNhap));
    }

    public BigDecimal getThanhTien() {
        return thanhTien;
    }

    public void setThanhTien(BigDecimal thanhTien) {
        this.thanhTien = thanhTien != null ? thanhTien : BigDecimal.ZERO;
    }

    public String getSoLo() {
        return soLo;
    }

    public void setSoLo(String soLo) {
        this.soLo = soLo;
    }

    public Date getNgaySanXuat() {
        return ngaySanXuat;
    }

    public void setNgaySanXuat(Date ngaySanXuat) {
        this.ngaySanXuat = ngaySanXuat;
    }

    @Override
    public String toString() {
        return "ChiTietPhieuNhap{" +
                "maChiTiet=" + maChiTiet +
                ", maSanPham=" + maSanPham +
                ", tenSanPham='" + tenSanPham + '\'' +
                ", soLuongNhap=" + soLuongNhap +
                ", donGiaNhap=" + donGiaNhap +
                ", thanhTien=" + thanhTien +
                ", soLo='" + soLo + '\'' +
                '}';
    }
}
