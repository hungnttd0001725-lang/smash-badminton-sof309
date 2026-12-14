package com.javaweb.model;

import java.sql.Timestamp;

public class NguoiDung {
    private int maNguoiDung;
    private String hoTen;
    private String email;
    private String matKhau;
    private String salt;
    private String soDienThoai;
    private String diaChi;
    private String cccd;
    private String maSoThue;
    private String vaiTro;
    private Timestamp ngayTao;
    private String trangThai;
    private int diemThuong;
    private java.sql.Date ngaySinh;
    private String username;
    private String hinhAnh;

    public NguoiDung() {}

    public int getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(int maNguoiDung) { this.maNguoiDung = maNguoiDung; }
    public int getId() { return maNguoiDung; }

    /**
     * Mã khách hàng tự sinh chuẩn Enterprise: KH00001, KH00025, KH00123
     */
    public String getMaKhachHang() {
        if (maNguoiDung <= 0) return "KH00000";
        return String.format("KH%05d", maNguoiDung);
    }

    /**
     * Lấy username: Nếu đã đặt username riêng thì ưu tiên, nếu chưa thì lấy phần trước @ của Email
     */
    public String getUsername() {
        if (username != null && !username.trim().isEmpty()) {
            return username.trim();
        }
        if (email != null && email.contains("@")) {
            return email.substring(0, email.indexOf('@')).trim();
        }
        return "user" + maNguoiDung;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getTenDangNhap() {
        return getUsername();
    }

    public String getHinhAnh() {
        return hinhAnh;
    }

    public void setHinhAnh(String hinhAnh) {
        this.hinhAnh = hinhAnh;
    }

    /**
     * Trả về đường dẫn ảnh đại diện an toàn, tự động dùng ảnh mặc định nếu chưa upload
     */
    public String getAvatarUrl() {
        if (hinhAnh != null && !hinhAnh.trim().isEmpty()) {
            String clean = hinhAnh.trim();
            if (clean.startsWith("/")) {
                clean = clean.substring(1);
            }
            return clean;
        }
        return "assets/img/profile/default-avatar.svg";
    }

    public String getHoTen() { return hoTen; }
    public String getHoTenDisplay() {
        if (hoTen == null) return "";
        return hoTen.replaceAll("(?i)\\s*\\(khách hàng\\)", "").trim();
    }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMatKhau() { return matKhau; }
    public void setMatKhau(String matKhau) { this.matKhau = matKhau; }

    public String getSalt() { return salt; }
    public void setSalt(String salt) { this.salt = salt; }

    public String getSoDienThoai() { return soDienThoai; }
    public void setSoDienThoai(String soDienThoai) { this.soDienThoai = soDienThoai; }

    public String getDiaChi() { return diaChi; }
    public void setDiaChi(String diaChi) { this.diaChi = diaChi; }

    public String getCccd() { return cccd; }
    public void setCccd(String cccd) { this.cccd = cccd; }

    public String getMaSoThue() { return maSoThue; }
    public void setMaSoThue(String maSoThue) { this.maSoThue = maSoThue; }

    public String getVaiTro() { return vaiTro; }
    public void setVaiTro(String vaiTro) { this.vaiTro = vaiTro; }

    public Timestamp getNgayTao() { return ngayTao; }
    public void setNgayTao(Timestamp ngayTao) { this.ngayTao = ngayTao; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public int getDiemThuong() { return diemThuong; }
    public void setDiemThuong(int diemThuong) { this.diemThuong = diemThuong; }

    /**
     * Alias tương thích chuẩn Enterprise cho điểm tích lũy thành viên VIP
     */
    public int getDiemTichLuy() { return diemThuong; }
    public void setDiemTichLuy(int diemTichLuy) { this.diemThuong = diemTichLuy; }

    public java.sql.Date getNgaySinh() { return ngaySinh; }
    public void setNgaySinh(java.sql.Date ngaySinh) { this.ngaySinh = ngaySinh; }

    /**
     * Tự động tính số tuổi = Năm hiện tại - Năm sinh theo đúng yêu cầu nghiệp vụ
     */
    public int getTuoi() {
        if (ngaySinh == null) return 0;
        java.util.Calendar cal = java.util.Calendar.getInstance();
        cal.setTime(ngaySinh);
        int birthYear = cal.get(java.util.Calendar.YEAR);
        int currentYear = java.util.Calendar.getInstance().get(java.util.Calendar.YEAR);
        return Math.max(0, currentYear - birthYear);
    }

    public boolean isDu18Tuoi() {
        return getTuoi() >= 18;
    }

    /**
     * Kiểm tra người dùng có quyền Quản trị viên (Admin) hay không.
     * Chỉ dựa vào trường VaiTro trong CSDL.
     * Admin (vaiTro = "Admin") có toàn quyền trên hệ thống.
     */
    public boolean isAdmin() {
        if (vaiTro != null) {
            String vt = vaiTro.trim();
            return vt.equalsIgnoreCase("admin")
                    || vt.equalsIgnoreCase("root")
                    || vt.equalsIgnoreCase("master");
        }
        return false;
    }

    /**
     * Thu ngân (Staff) đã được loại bỏ khỏi hệ thống theo chỉ đạo.
     * Luôn trả về false.
     */
    public boolean isStaff() {
        return false;
    }

    /**
     * Kỹ thuật viên căng cước (Technician) đã được loại bỏ khỏi hệ thống theo chỉ đạo.
     * Luôn trả về false.
     */
    public boolean isTechnician() {
        return false;
    }

    /**
     * Thủ kho quản lý hàng (Warehouse) đã được loại bỏ khỏi hệ thống theo chỉ đạo.
     * Luôn trả về false.
     */
    public boolean isWarehouse() {
        return false;
    }

    /**
     * Kiểm tra người dùng có vai trò Khách Hàng (Customer) hay không.
     */
    public boolean isCustomer() {
        if (isAdmin()) {
            return false;
        }
        return true;
    }

    /**
     * Chỉ Admin mới có quyền quản trị tối cao.
     */
    public boolean isTechnicianOrAdmin() {
        return isAdmin();
    }

    public String getNgaySinhFormatted() {
        if (ngaySinh == null) return "";
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy");
        return sdf.format(ngaySinh);
    }

    @Override
    public String toString() {
        return String.format("[%s - ID: %d] %-25s | Email: %-30s | Vai trò: %-10s | Trạng thái: %s",
                getMaKhachHang(), maNguoiDung, hoTen, email, vaiTro, trangThai);
    }
}
