package com.javaweb.model;

public class HinhAnhSanPham {
    private int maHinhAnh;
    private int maSanPham;
    private String duongDanAnh;
    private boolean laAnhChinh;

    public HinhAnhSanPham() {}

    public int getMaHinhAnh() { return maHinhAnh; }
    public void setMaHinhAnh(int maHinhAnh) { this.maHinhAnh = maHinhAnh; }

    public int getMaSanPham() { return maSanPham; }
    public void setMaSanPham(int maSanPham) { this.maSanPham = maSanPham; }

    public String getDuongDanAnh() { return duongDanAnh; }
    public void setDuongDanAnh(String duongDanAnh) { this.duongDanAnh = duongDanAnh; }

    public boolean isLaAnhChinh() { return laAnhChinh; }
    public void setLaAnhChinh(boolean laAnhChinh) { this.laAnhChinh = laAnhChinh; }
}
