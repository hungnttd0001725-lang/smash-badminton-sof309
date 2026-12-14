package com.javaweb.model;

import java.sql.Timestamp;

public class DanhGia {
    private int maDanhGia;
    private int maNguoiDung;
    private int maSanPham;
    private int soDiemDanhGia;
    private String binhLuan;
    private Timestamp ngayGuiDanhGia;
    private String tenNguoiDung;

    public DanhGia() {
    }

    public int getMaDanhGia() {
        return maDanhGia;
    }

    public void setMaDanhGia(int maDanhGia) {
        this.maDanhGia = maDanhGia;
    }

    public int getMaNguoiDung() {
        return maNguoiDung;
    }

    public void setMaNguoiDung(int maNguoiDung) {
        this.maNguoiDung = maNguoiDung;
    }

    public int getMaSanPham() {
        return maSanPham;
    }

    public void setMaSanPham(int maSanPham) {
        this.maSanPham = maSanPham;
    }

    public int getSoDiemDanhGia() {
        return soDiemDanhGia;
    }

    public void setSoDiemDanhGia(int soDiemDanhGia) {
        this.soDiemDanhGia = soDiemDanhGia;
    }

    public String getBinhLuan() {
        return binhLuan;
    }

    public void setBinhLuan(String binhLuan) {
        this.binhLuan = binhLuan;
    }

    public Timestamp getNgayGuiDanhGia() {
        return ngayGuiDanhGia;
    }

    public void setNgayGuiDanhGia(Timestamp ngayGuiDanhGia) {
        this.ngayGuiDanhGia = ngayGuiDanhGia;
    }

    public String getTenNguoiDung() {
        return tenNguoiDung;
    }

    public void setTenNguoiDung(String tenNguoiDung) {
        this.tenNguoiDung = tenNguoiDung;
    }
    @Override
    public String toString() {
        String nguoi = (tenNguoiDung != null && !tenNguoiDung.isEmpty()) ? tenNguoiDung : "#" + maNguoiDung;
        return String.format("[DG ID: %d] Nguoi dung: %-20s | SP ID: %d | %d sao | Binh luan: %s",
                maDanhGia, nguoi, maSanPham, soDiemDanhGia, binhLuan);
    }
}