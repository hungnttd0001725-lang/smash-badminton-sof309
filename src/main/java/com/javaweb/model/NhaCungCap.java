package com.javaweb.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * Model đại diện cho Nhà Cung Cấp & Đại Diện Phân Phối Cầu Lông (Yonex, Victor, Lining, Mizuno)
 * Master FRS Phần XVII: FR-SUP-01 -> FR-SUP-30
 */
public class NhaCungCap implements Serializable {
    private static final long serialVersionUID = 1L;

    private int maNCC;
    private String tenNCC;
    private String maSoThue;
    private String soDienThoai;
    private String email;
    private String diaChi;
    private String hangPhanPhoi; // Yonex, Victor, Lining, Mizuno
    private String nguoiLienHe;
    private String maNhaCungCapCode;
    private int trangThai; // 1: Hoạt động, 0: Ngừng hợp tác
    private Timestamp ngayTao;

    public NhaCungCap() {
        this.trangThai = 1;
        this.ngayTao = new Timestamp(System.currentTimeMillis());
    }

    public NhaCungCap(int maNCC, String tenNCC, String maSoThue, String soDienThoai, String email, String diaChi, String hangPhanPhoi, int trangThai) {
        this.maNCC = maNCC;
        this.tenNCC = tenNCC;
        this.maSoThue = maSoThue;
        this.soDienThoai = soDienThoai;
        this.email = email;
        this.diaChi = diaChi;
        this.hangPhanPhoi = hangPhanPhoi;
        this.trangThai = trangThai;
        this.ngayTao = new Timestamp(System.currentTimeMillis());
    }

    public NhaCungCap(int maNCC, String code, String tenNCC, String nguoiLienHe, String soDienThoai, String email, String diaChi, String maSoThue, String ghiChu) {
        this.maNCC = maNCC;
        this.maNhaCungCapCode = code;
        this.tenNCC = tenNCC;
        this.nguoiLienHe = nguoiLienHe;
        this.soDienThoai = soDienThoai;
        this.email = email;
        this.diaChi = diaChi;
        this.maSoThue = maSoThue;
        this.hangPhanPhoi = ghiChu;
        this.trangThai = 1;
        this.ngayTao = new Timestamp(System.currentTimeMillis());
    }

    public int getId() {
        return maNCC;
    }

    public void setId(int id) {
        this.maNCC = id;
    }

    public int getMaNCC() {
        return maNCC;
    }

    public void setMaNCC(int maNCC) {
        this.maNCC = maNCC;
    }

    public String getMaNhaCungCap() {
        return (maNhaCungCapCode != null && !maNhaCungCapCode.trim().isEmpty()) ? maNhaCungCapCode : ("NCC-" + maNCC);
    }

    public void setMaNhaCungCap(String maNhaCungCap) {
        this.maNhaCungCapCode = maNhaCungCap;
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

    public String getNguoiLienHe() {
        return nguoiLienHe != null ? nguoiLienHe : "Đại diện kinh doanh";
    }

    public void setNguoiLienHe(String nguoiLienHe) {
        this.nguoiLienHe = nguoiLienHe;
    }

    public String getMaSoThue() {
        return maSoThue;
    }

    public void setMaSoThue(String maSoThue) {
        this.maSoThue = maSoThue;
    }

    public String getSoDienThoai() {
        return soDienThoai;
    }

    public void setSoDienThoai(String soDienThoai) {
        this.soDienThoai = soDienThoai;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getDiaChi() {
        return diaChi;
    }

    public void setDiaChi(String diaChi) {
        this.diaChi = diaChi;
    }

    public String getHangPhanPhoi() {
        return hangPhanPhoi;
    }

    public void setHangPhanPhoi(String hangPhanPhoi) {
        this.hangPhanPhoi = hangPhanPhoi;
    }

    public int getTrangThai() {
        return trangThai;
    }

    public boolean isTrangThai() {
        return trangThai == 1;
    }

    public void setTrangThai(int trangThai) {
        this.trangThai = trangThai;
    }

    public Timestamp getNgayTao() {
        return ngayTao;
    }

    public void setNgayTao(Timestamp ngayTao) {
        this.ngayTao = ngayTao;
    }

    @Override
    public String toString() {
        return "NhaCungCap{" +
                "maNCC=" + maNCC +
                ", tenNCC='" + tenNCC + '\'' +
                ", maSoThue='" + maSoThue + '\'' +
                ", hangPhanPhoi='" + hangPhanPhoi + '\'' +
                ", trangThai=" + trangThai +
                '}';
    }
}
