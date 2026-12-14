package com.javaweb.model;

import java.sql.Timestamp;

public class TinTuc {
    private int maTinTuc;
    private String tieuDe;
    private String noiDung;
    private String hinhAnh;
    private int tacGia;
    private String tenTacGia;
    private int luotXem;
    private boolean trangThai;
    private Timestamp ngayDang;

    public TinTuc() {}

    public int getMaTinTuc() { return maTinTuc; }
    public void setMaTinTuc(int maTinTuc) { this.maTinTuc = maTinTuc; }

    public String getTieuDe() { return tieuDe; }
    public void setTieuDe(String tieuDe) { this.tieuDe = tieuDe; }

    public String getNoiDung() { return noiDung; }
    public void setNoiDung(String noiDung) { this.noiDung = noiDung; }

    public String getHinhAnh() { return hinhAnh; }
    public void setHinhAnh(String hinhAnh) { this.hinhAnh = hinhAnh; }

    public int getTacGia() { return tacGia; }
    public void setTacGia(int tacGia) { this.tacGia = tacGia; }

    public String getTenTacGia() { return tenTacGia; }
    public void setTenTacGia(String tenTacGia) { this.tenTacGia = tenTacGia; }

    public int getLuotXem() { return luotXem; }
    public void setLuotXem(int luotXem) { this.luotXem = luotXem; }

    public boolean isTrangThai() { return trangThai; }
    public void setTrangThai(boolean trangThai) { this.trangThai = trangThai; }

    public Timestamp getNgayDang() { return ngayDang; }
    public void setNgayDang(Timestamp ngayDang) { this.ngayDang = ngayDang; }
}
