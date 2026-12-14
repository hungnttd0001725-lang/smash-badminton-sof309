package com.javaweb.model;

import java.sql.Timestamp;

public class SanPhamYeuThich {
    private int maYeuThich;
    private int maNguoiDung;
    private int maSanPham;
    private Timestamp ngayThem;
    
    // Thuộc tính mở rộng để join lấy dữ liệu hiển thị
    private SanPham sanPham;
    private String tenNguoiDung;

    public SanPhamYeuThich() {}

    public int getMaYeuThich() { return maYeuThich; }
    public void setMaYeuThich(int maYeuThich) { this.maYeuThich = maYeuThich; }

    public int getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(int maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public int getMaSanPham() { return maSanPham; }
    public void setMaSanPham(int maSanPham) { this.maSanPham = maSanPham; }

    public Timestamp getNgayThem() { return ngayThem; }
    public void setNgayThem(Timestamp ngayThem) { this.ngayThem = ngayThem; }

    public SanPham getSanPham() { return sanPham; }
    public void setSanPham(SanPham sanPham) { this.sanPham = sanPham; }

    public String getTenNguoiDung() { return tenNguoiDung; }
    public void setTenNguoiDung(String tenNguoiDung) { this.tenNguoiDung = tenNguoiDung; }
}
