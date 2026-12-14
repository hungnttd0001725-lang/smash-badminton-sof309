package com.javaweb.model;

import java.sql.Timestamp;

public class LogHeThong {
    private int maLog;
    private Integer maNguoiDung;
    private String hanhDong;
    private String bangTacDong;
    private Timestamp thoiGian;

    public LogHeThong() {}

    public int getMaLog() { return maLog; }
    public void setMaLog(int maLog) { this.maLog = maLog; }

    public Integer getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(Integer maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public String getHanhDong() { return hanhDong; }
    public void setHanhDong(String hanhDong) { this.hanhDong = hanhDong; }

    public String getBangTacDong() { return bangTacDong; }
    public void setBangTacDong(String bangTacDong) { this.bangTacDong = bangTacDong; }

    public Timestamp getThoiGian() { return thoiGian; }
    public void setThoiGian(Timestamp thoiGian) { this.thoiGian = thoiGian; }
}
