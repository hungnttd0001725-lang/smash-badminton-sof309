package com.javaweb.model;

public class DanhMuc {
    private int maDanhMuc;
    private String tenDanhMuc;
    private String moTa;

    public DanhMuc() {}

    public int getMaDanhMuc() { return maDanhMuc; }
    public void setMaDanhMuc(int maDanhMuc) { this.maDanhMuc = maDanhMuc; }

    public String getTenDanhMuc() { return tenDanhMuc; }
    public void setTenDanhMuc(String tenDanhMuc) { this.tenDanhMuc = tenDanhMuc; }

    public String getMoTa() { return moTa; }
    public void setMoTa(String moTa) { this.moTa = moTa; }
    @Override
    public String toString() {
        return String.format("[Danh Muc ID: %d] %-30s | Mo ta: %s", maDanhMuc, tenDanhMuc, moTa);
    }
}