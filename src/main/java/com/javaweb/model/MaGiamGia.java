package com.javaweb.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;

public class MaGiamGia {
    private int maGiamGia;
    private String maCode;
    private BigDecimal giaTriGiam = BigDecimal.ZERO;
    private Timestamp ngayHetHan;
    private int soLuongDung;
    private int loaiGiamGia; // 0: VND, 1: %
    private boolean isFlashSale = false; // 0: Thường, 1: Flash Sale
    private Timestamp ngayBatDau; // Thời gian bắt đầu Flash Sale
    private BigDecimal donToiThieu = BigDecimal.ZERO; // Giá trị đơn hàng tối thiểu để áp dụng mã

    public MaGiamGia() {}

    public int getMaGiamGia() { return maGiamGia; }
    public void setMaGiamGia(int maGiamGia) { this.maGiamGia = maGiamGia; }

    public String getMaCode() { return maCode; }
    public void setMaCode(String maCode) { this.maCode = maCode; }

    public BigDecimal getGiaTriGiam() { return giaTriGiam != null ? giaTriGiam : BigDecimal.ZERO; }
    public void setGiaTriGiam(BigDecimal giaTriGiam) { this.giaTriGiam = (giaTriGiam != null) ? giaTriGiam : BigDecimal.ZERO; }
    public void setGiaTriGiam(double giaTriGiam) { this.giaTriGiam = BigDecimal.valueOf(giaTriGiam).setScale(2, RoundingMode.HALF_UP); }
    public double getGiaTriGiamAsDouble() { return getGiaTriGiam().doubleValue(); }

    public Timestamp getNgayHetHan() { return ngayHetHan; }
    public void setNgayHetHan(Timestamp ngayHetHan) { this.ngayHetHan = ngayHetHan; }

    public int getSoLuongDung() { return soLuongDung; }
    public void setSoLuongDung(int soLuongDung) { this.soLuongDung = soLuongDung; }

    public int getLoaiGiamGia() { return loaiGiamGia; }
    public void setLoaiGiamGia(int loaiGiamGia) { this.loaiGiamGia = loaiGiamGia; }

    public boolean isFlashSale() { return isFlashSale; }
    public void setFlashSale(boolean flashSale) { isFlashSale = flashSale; }

    public Timestamp getNgayBatDau() { return ngayBatDau; }
    public void setNgayBatDau(Timestamp ngayBatDau) { this.ngayBatDau = ngayBatDau; }

    public BigDecimal getDonToiThieu() { return donToiThieu != null ? donToiThieu : BigDecimal.ZERO; }
    public void setDonToiThieu(BigDecimal donToiThieu) { this.donToiThieu = (donToiThieu != null) ? donToiThieu : BigDecimal.ZERO; }
    public void setDonToiThieu(double donToiThieu) { this.donToiThieu = BigDecimal.valueOf(donToiThieu).setScale(2, RoundingMode.HALF_UP); }
    public double getDonToiThieuAsDouble() { return getDonToiThieu().doubleValue(); }

    /**
     * Kiểm tra chương trình đã bắt đầu chưa
     */
    public boolean isStarted() {
        if (!isFlashSale || ngayBatDau == null) return true;
        return System.currentTimeMillis() >= ngayBatDau.getTime();
    }

    /**
     * Kiểm tra chương trình đã hết hạn chưa
     */
    public boolean isExpired() {
        if (ngayHetHan == null) return false;
        return System.currentTimeMillis() >= ngayHetHan.getTime();
    }

    /**
     * Kiểm tra Flash Sale có đang hiệu lực để hiển thị hoặc áp dụng
     */
    public boolean isActive() {
        return isStarted() && !isExpired() && soLuongDung > 0;
    }

    /**
     * Lấy trạng thái dạng text: "Chưa bắt đầu" | "Đang diễn ra" | "Đã kết thúc" (cho Flash Sale)
     * hoặc "Còn hạn" | "Hết hạn" (cho Mã giảm giá thường)
     */
    public String getStatusText() {
        if (!isFlashSale) {
            return (isExpired() || soLuongDung <= 0) ? "Hết hạn" : "Còn hạn";
        }
        long now = System.currentTimeMillis();
        if (ngayBatDau != null && now < ngayBatDau.getTime()) {
            return "Chưa bắt đầu";
        }
        if (isExpired() || soLuongDung <= 0) {
            return "Đã kết thúc";
        }
        return "Đang diễn ra";
    }

    @Override
    public String toString() {
        return String.format("[Ma Giam Gia ID: %d] Code: %-15s | Gia tri: %,.0f | So luong: %d | FlashSale: %b | Bat dau: %s | Het han: %s",
                maGiamGia, maCode, getGiaTriGiam().doubleValue(), soLuongDung, isFlashSale, ngayBatDau, ngayHetHan);
    }
}