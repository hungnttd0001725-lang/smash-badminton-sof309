package com.javaweb.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * Model ánh xạ bảng NGUOI_DUNG_PROFILE mở rộng cho Avatar và thông tin cá nhân.
 */
public class NguoiDungProfile implements Serializable {
    private static final long serialVersionUID = 1L;

    private int maProfile;
    private int maNguoiDung;
    private String username;
    private String hinhAnhDaiDien;
    private String tieuSuBio;
    private String cauLacBo;
    private String trinhDoChoi;
    private String tayThuan;
    private String votYeuThich;
    private Timestamp ngayCapNhat;

    public NguoiDungProfile() {}

    public NguoiDungProfile(int maNguoiDung, String username, String hinhAnhDaiDien) {
        this.maNguoiDung = maNguoiDung;
        this.username = username;
        this.hinhAnhDaiDien = hinhAnhDaiDien;
    }

    public int getMaProfile() { return maProfile; }
    public void setMaProfile(int maProfile) { this.maProfile = maProfile; }

    public int getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(int maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getHinhAnhDaiDien() { return hinhAnhDaiDien; }
    public void setHinhAnhDaiDien(String hinhAnhDaiDien) { this.hinhAnhDaiDien = hinhAnhDaiDien; }

    public String getTieuSuBio() { return tieuSuBio; }
    public void setTieuSuBio(String tieuSuBio) { this.tieuSuBio = tieuSuBio; }

    public String getCauLacBo() { return cauLacBo; }
    public void setCauLacBo(String cauLacBo) { this.cauLacBo = cauLacBo; }

    public String getTrinhDoChoi() { return trinhDoChoi; }
    public void setTrinhDoChoi(String trinhDoChoi) { this.trinhDoChoi = trinhDoChoi; }

    public String getTayThuan() { return tayThuan; }
    public void setTayThuan(String tayThuan) { this.tayThuan = tayThuan; }

    public String getVotYeuThich() { return votYeuThich; }
    public void setVotYeuThich(String votYeuThich) { this.votYeuThich = votYeuThich; }

    public Timestamp getNgayCapNhat() { return ngayCapNhat; }
    public void setNgayCapNhat(Timestamp ngayCapNhat) { this.ngayCapNhat = ngayCapNhat; }
}
