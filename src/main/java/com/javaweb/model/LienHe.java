package com.javaweb.model;

import java.sql.Timestamp;

public class LienHe {
    private int maLienHe;
    private String hoTen;
    private String soDienThoai;
    private String email;
    private String chuDeCanHoTro;
    private String noiDungChiTiet;
    private boolean trangThai;
    private Timestamp ngayTao;

    public LienHe() {}

    public int getMaLienHe() { return maLienHe; }
    public void setMaLienHe(int maLienHe) { this.maLienHe = maLienHe; }

    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }

    public String getSoDienThoai() { return soDienThoai; }
    public void setSoDienThoai(String soDienThoai) { this.soDienThoai = soDienThoai; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getChuDeCanHoTro() { return chuDeCanHoTro; }
    public void setChuDeCanHoTro(String chuDeCanHoTro) { this.chuDeCanHoTro = chuDeCanHoTro; }

    public String getNoiDungChiTiet() { return noiDungChiTiet; }
    public void setNoiDungChiTiet(String noiDungChiTiet) { this.noiDungChiTiet = noiDungChiTiet; }

    public boolean isTrangThai() { return trangThai; }
    public void setTrangThai(boolean trangThai) { this.trangThai = trangThai; }

    public Timestamp getNgayTao() { return ngayTao; }
    public void setNgayTao(Timestamp ngayTao) { this.ngayTao = ngayTao; }
    @Override
    public String toString() {
        return String.format("[Lien He ID: %d] Nguoi gui: %-20s | SDT: %-15s | Trang thai: %s",
                maLienHe, hoTen, soDienThoai, trangThai ? "Da xu ly" : "Cho xu ly");
    }
}