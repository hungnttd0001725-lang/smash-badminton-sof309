package com.javaweb.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;

/**
 * Model đại diện cho Ca Làm Việc & Chốt Sổ Két Tiền POS (Cashier Shift Register)
 * Master FRS Phần XIX: FR-RBC-13 -> FR-RBC-24
 */
public class CaLamViec implements Serializable {
    private static final long serialVersionUID = 1L;

    public static final String STATUS_OPEN = "DANG_MO";
    public static final String STATUS_CLOSED = "DA_DONG_CHOT_SO";

    private int maCa;
    private int maNhanVien;
    private String tenNhanVien;
    private Timestamp gioMoCa;
    private Timestamp gioDongCa;
    private BigDecimal tienMatDauCa;
    private BigDecimal doanhThuTienMat;
    private BigDecimal doanhThuChuyenKhoan;
    private BigDecimal tienMatKiemKeCuoiCa;
    private BigDecimal chenhLech; // tienMatKiemKeCuoiCa - (tienMatDauCa + doanhThuTienMat)
    private String trangThai; // DANG_MO, DA_DONG_CHOT_SO
    private String ghiChuGiaiTrinh;

    public CaLamViec() {
        this.gioMoCa = new Timestamp(System.currentTimeMillis());
        this.tienMatDauCa = BigDecimal.ZERO;
        this.doanhThuTienMat = BigDecimal.ZERO;
        this.doanhThuChuyenKhoan = BigDecimal.ZERO;
        this.tienMatKiemKeCuoiCa = BigDecimal.ZERO;
        this.chenhLech = BigDecimal.ZERO;
        this.trangThai = STATUS_OPEN;
    }

    public CaLamViec(int maCa, int maNhanVien, String tenNhanVien, BigDecimal tienMatDauCa) {
        this.maCa = maCa;
        this.maNhanVien = maNhanVien;
        this.tenNhanVien = tenNhanVien;
        this.gioMoCa = new Timestamp(System.currentTimeMillis());
        this.tienMatDauCa = tienMatDauCa != null ? tienMatDauCa : BigDecimal.ZERO;
        this.doanhThuTienMat = BigDecimal.ZERO;
        this.doanhThuChuyenKhoan = BigDecimal.ZERO;
        this.tienMatKiemKeCuoiCa = BigDecimal.ZERO;
        this.chenhLech = BigDecimal.ZERO;
        this.trangThai = STATUS_OPEN;
    }

    /**
     * Chốt ca và tính toán chênh lệch két tiền
     */
    public void chotCa(BigDecimal tienKiemKe, String giaiTrinh) {
        this.gioDongCa = new Timestamp(System.currentTimeMillis());
        this.tienMatKiemKeCuoiCa = tienKiemKe != null ? tienKiemKe : BigDecimal.ZERO;
        BigDecimal expectedCash = this.tienMatDauCa.add(this.doanhThuTienMat);
        this.chenhLech = this.tienMatKiemKeCuoiCa.subtract(expectedCash);
        this.ghiChuGiaiTrinh = giaiTrinh;
        this.trangThai = STATUS_CLOSED;
    }

    public int getMaCa() {
        return maCa;
    }

    public void setMaCa(int maCa) {
        this.maCa = maCa;
    }

    public int getMaNhanVien() {
        return maNhanVien;
    }

    public void setMaNhanVien(int maNhanVien) {
        this.maNhanVien = maNhanVien;
    }

    public String getTenNhanVien() {
        return tenNhanVien;
    }

    public void setTenNhanVien(String tenNhanVien) {
        this.tenNhanVien = tenNhanVien;
    }

    public Timestamp getGioMoCa() {
        return gioMoCa;
    }

    public void setGioMoCa(Timestamp gioMoCa) {
        this.gioMoCa = gioMoCa;
    }

    public Timestamp getGioDongCa() {
        return gioDongCa;
    }

    public void setGioDongCa(Timestamp gioDongCa) {
        this.gioDongCa = gioDongCa;
    }

    public BigDecimal getTienMatDauCa() {
        return tienMatDauCa;
    }

    public void setTienMatDauCa(BigDecimal tienMatDauCa) {
        this.tienMatDauCa = tienMatDauCa != null ? tienMatDauCa : BigDecimal.ZERO;
    }

    public BigDecimal getDoanhThuTienMat() {
        return doanhThuTienMat;
    }

    public void setDoanhThuTienMat(BigDecimal doanhThuTienMat) {
        this.doanhThuTienMat = doanhThuTienMat != null ? doanhThuTienMat : BigDecimal.ZERO;
    }

    public BigDecimal getDoanhThuChuyenKhoan() {
        return doanhThuChuyenKhoan;
    }

    public void setDoanhThuChuyenKhoan(BigDecimal doanhThuChuyenKhoan) {
        this.doanhThuChuyenKhoan = doanhThuChuyenKhoan != null ? doanhThuChuyenKhoan : BigDecimal.ZERO;
    }

    public BigDecimal getTienMatKiemKeCuoiCa() {
        return tienMatKiemKeCuoiCa;
    }

    public void setTienMatKiemKeCuoiCa(BigDecimal tienMatKiemKeCuoiCa) {
        this.tienMatKiemKeCuoiCa = tienMatKiemKeCuoiCa != null ? tienMatKiemKeCuoiCa : BigDecimal.ZERO;
    }

    public BigDecimal getChenhLech() {
        return chenhLech;
    }

    public void setChenhLech(BigDecimal chenhLech) {
        this.chenhLech = chenhLech != null ? chenhLech : BigDecimal.ZERO;
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }

    public String getGhiChuGiaiTrinh() {
        return ghiChuGiaiTrinh;
    }

    public void setGhiChuGiaiTrinh(String ghiChuGiaiTrinh) {
        this.ghiChuGiaiTrinh = ghiChuGiaiTrinh;
    }

    @Override
    public String toString() {
        return "CaLamViec{" +
                "maCa=" + maCa +
                ", tenNhanVien='" + tenNhanVien + '\'' +
                ", tienMatDauCa=" + tienMatDauCa +
                ", doanhThuTienMat=" + doanhThuTienMat +
                ", chenhLech=" + chenhLech +
                ", trangThai='" + trangThai + '\'' +
                '}';
    }
}
