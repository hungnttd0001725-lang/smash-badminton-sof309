package com.javaweb.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;

/**
 * Model đại diện cho Phiếu Nhập Kho Hàng Hóa (Procurement Goods Receipt)
 * Master FRS Phần XVII: FR-SUP-07 -> FR-SUP-18
 */
public class PhieuNhapKho implements Serializable {
    private static final long serialVersionUID = 1L;

    public static final String STATUS_UNPAID = "CHUA_THANH_TOAN";
    public static final String STATUS_PARTIAL = "THANH_TOAN_MOT_PHAN";
    public static final String STATUS_PAID = "DA_THANH_TOAN";
    public static final String PAYMENT_PAID = STATUS_PAID;
    public static final String PAYMENT_UNPAID = STATUS_UNPAID;

    private int maPhieuNhap;
    private int maNCC;
    private String tenNCC;
    private int maNguoiNhap;
    private String tenNguoiLap;
    private Timestamp ngayNhap;
    private BigDecimal tongTienNhap;
    private String trangThaiThanhToan; // CHUA_THANH_TOAN, THANH_TOAN_MOT_PHAN, DA_THANH_TOAN
    private String ghiChu;

    public PhieuNhapKho() {
        this.ngayNhap = new Timestamp(System.currentTimeMillis());
        this.tongTienNhap = BigDecimal.ZERO;
        this.trangThaiThanhToan = STATUS_UNPAID;
    }

    public PhieuNhapKho(int maPhieuNhap, int maNCC, String tenNCC, int maNguoiNhap, BigDecimal tongTienNhap, String trangThaiThanhToan, String ghiChu) {
        this.maPhieuNhap = maPhieuNhap;
        this.maNCC = maNCC;
        this.tenNCC = tenNCC;
        this.maNguoiNhap = maNguoiNhap;
        this.ngayNhap = new Timestamp(System.currentTimeMillis());
        this.tongTienNhap = tongTienNhap != null ? tongTienNhap : BigDecimal.ZERO;
        this.trangThaiThanhToan = trangThaiThanhToan != null ? trangThaiThanhToan : STATUS_UNPAID;
        this.ghiChu = ghiChu;
    }

    public PhieuNhapKho(int maPhieuNhap, String code, int maNCC, String tenNCC, int maNguoiNhap, String tenNguoiLap, BigDecimal tongTienNhap, String ghiChu) {
        this.maPhieuNhap = maPhieuNhap;
        this.maNCC = maNCC;
        this.tenNCC = tenNCC;
        this.maNguoiNhap = maNguoiNhap;
        this.tenNguoiLap = tenNguoiLap;
        this.ngayNhap = new Timestamp(System.currentTimeMillis());
        this.tongTienNhap = tongTienNhap != null ? tongTienNhap : BigDecimal.ZERO;
        this.trangThaiThanhToan = STATUS_UNPAID;
        this.ghiChu = ghiChu;
    }

    public int getId() {
        return maPhieuNhap;
    }

    public void setId(int id) {
        this.maPhieuNhap = id;
    }

    public int getMaPhieuNhap() {
        return maPhieuNhap;
    }

    public void setMaPhieuNhap(int maPhieuNhap) {
        this.maPhieuNhap = maPhieuNhap;
    }

    public int getMaNCC() {
        return maNCC;
    }

    public void setMaNCC(int maNCC) {
        this.maNCC = maNCC;
    }

    public String getTenNCC() {
        return tenNCC;
    }

    public void setTenNCC(String tenNCC) {
        this.tenNCC = tenNCC;
    }

    public String getTenNhaCungCap() {
        return tenNCC;
    }

    public void setTenNhaCungCap(String tenNhaCungCap) {
        this.tenNCC = tenNhaCungCap;
    }

    public int getMaNguoiNhap() {
        return maNguoiNhap;
    }

    public void setMaNguoiNhap(int maNguoiNhap) {
        this.maNguoiNhap = maNguoiNhap;
    }

    public String getTenNguoiLap() {
        return tenNguoiLap != null ? tenNguoiLap : "Admin";
    }

    public void setTenNguoiLap(String tenNguoiLap) {
        this.tenNguoiLap = tenNguoiLap;
    }

    public Timestamp getNgayNhap() {
        return ngayNhap;
    }

    public void setNgayNhap(Timestamp ngayNhap) {
        this.ngayNhap = ngayNhap;
    }

    public BigDecimal getTongTienNhap() {
        return tongTienNhap;
    }

    public void setTongTienNhap(BigDecimal tongTienNhap) {
        this.tongTienNhap = tongTienNhap != null ? tongTienNhap : BigDecimal.ZERO;
    }

    public String getTrangThaiThanhToan() {
        return trangThaiThanhToan;
    }

    public void setTrangThaiThanhToan(String trangThaiThanhToan) {
        this.trangThaiThanhToan = trangThaiThanhToan;
    }

    public String getGhiChu() {
        return ghiChu;
    }

    public void setGhiChu(String ghiChu) {
        this.ghiChu = ghiChu;
    }

    @Override
    public String toString() {
        return "PhieuNhapKho{" +
                "maPhieuNhap=" + maPhieuNhap +
                ", maNCC=" + maNCC +
                ", tenNCC='" + tenNCC + '\'' +
                ", tongTienNhap=" + tongTienNhap +
                ", trangThaiThanhToan='" + trangThaiThanhToan + '\'' +
                '}';
    }
}
