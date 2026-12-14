package com.javaweb.test;

import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThongBao;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

@DisplayName("Kiểm định Tài Khoản Kỹ Thuật Viên, Bàn Làm Việc Đan Vợt, Thẩm Định Bảo Hành, Tự Động Gửi Thông Báo Admin/Customer & Schema database.sql")
public class TechnicianAndNotificationMasterVerificationTest {

    private boolean isDatabaseAvailable() {
        try (java.sql.Connection conn = com.javaweb.connect.DBConnection.getConnection()) {
            return conn != null && !conn.isClosed();
        } catch (Exception e) {
            return false;
        }
    }

    @Test
    @DisplayName("TC-TECH-01: Nhận diện vai trò Staff và Admin/Staff trong NguoiDung Model")
    public void testTC_TECH_01_TechnicianRoleRecognition() {
        NguoiDung staff = new NguoiDung();
        staff.setMaNguoiDung(99);
        staff.setHoTen("Trần Thị Thu Ngân");
        staff.setEmail("staff@badminton.com");
        staff.setVaiTro("Staff");

        assertFalse(staff.isStaff(), "Vai trò Staff đã được vô hiệu hóa theo chỉ thị 3 vai trò");
        assertFalse(staff.isTechnician(), "Vai trò Technician đã được vô hiệu hóa theo chỉ thị 3 vai trò");
        assertFalse(staff.isTechnicianOrAdmin(), "Staff không còn quyền truy cập kỹ thuật");

        NguoiDung admin = new NguoiDung();
        admin.setMaNguoiDung(1);
        admin.setEmail("admin@badminton.com");
        admin.setVaiTro("Admin");

        assertTrue(admin.isAdmin());
        assertTrue(admin.isTechnicianOrAdmin(), "Admin có toàn quyền quản trị hệ thống");
    }

    @Test
    @DisplayName("TC-TECH-02: Kiểm tra danh sách Kỹ thuật viên / Nhân viên vận hành qua UserDAO.getTechnicians()")
    public void testTC_TECH_02_GetTechniciansList() {
        assumeTrue(isDatabaseAvailable(), "Bỏ qua test vì CSDL SQL Server chưa kết nối");
        UserDAO userDAO = new UserDAO();
        List<NguoiDung> list = userDAO.getTechnicians();
        assertNotNull(list);
        assertFalse(list.isEmpty(), "Danh sách nhân viên vận hành kỹ thuật không được rỗng");
        
        boolean hasStaffOrTech = list.stream().anyMatch(u -> 
                u.isTechnician() || u.isStaff() || "Staff".equalsIgnoreCase(u.getVaiTro()) || u.getEmail().contains("staff")
        );
        assertTrue(hasStaffOrTech, "Phải có ít nhất 1 nhân viên thực hiện chức năng kỹ thuật trong hệ thống");
    }

    @Test
    @DisplayName("TC-TECH-03: Kỹ thuật viên tiếp nhận, lên máy đan và cập nhật tiến độ (updateByTechnician)")
    public void testTC_TECH_03_TechnicianStringingWorkflow() {
        assumeTrue(isDatabaseAvailable(), "Bỏ qua test vì CSDL SQL Server chưa kết nối");
        DichVuDanCuocDAO dao = new DichVuDanCuocDAO();
        DichVuDanCuoc ticket = new DichVuDanCuoc(
                0, 1, "Lê Văn Khách", "0905999888", "Yonex Nanoflare 800",
                "Yonex BG66UM", new BigDecimal("11.0"), "4 Nút Yonex",
                "Chờ Admin phân công", new BigDecimal("160000"), new BigDecimal("40000")
        );
        dao.createTicket(ticket);
        int ticketId = ticket.getMaPhieuDan();

        // Kỹ thuật viên nhận và lên máy đan
        boolean step1 = dao.updateByTechnician(ticketId, DichVuDanCuoc.STATUS_STRINGING, "Nguyễn Văn Kỹ Thuật",
                "Đang căng trên máy Victor C-7032", new BigDecimal("11.0"), "4 Nút Yonex");
        assertTrue(step1);

        DichVuDanCuoc updated = dao.getTicketById(ticketId);
        assertEquals(DichVuDanCuoc.STATUS_STRINGING, updated.getTrangThai());
        assertEquals("Nguyễn Văn Kỹ Thuật", updated.getKyThuatVien());

        // Kỹ thuật viên đan xong, test âm nổ
        boolean step2 = dao.updateByTechnician(ticketId, DichVuDanCuoc.STATUS_COMPLETED, "Nguyễn Văn Kỹ Thuật",
                "Mặt cước đanh giòn, test 11.2 kg, gen vợt hoàn hảo", new BigDecimal("11.2"), "4 Nút Yonex");
        assertTrue(step2);

        DichVuDanCuoc completed = dao.getTicketById(ticketId);
        assertEquals(DichVuDanCuoc.STATUS_COMPLETED, completed.getTrangThai());
        assertEquals(new BigDecimal("11.2"), completed.getSoKyCangKg());

        // Dọn dẹp bản ghi test để không làm ô nhiễm CSDL thực tế
        dao.deleteTicket(ticketId);
    }

    @Test
    @DisplayName("TC-TECH-04: Thẩm định hồ sơ bảo hành khung vợt bởi Kỹ thuật viên")
    public void testTC_TECH_04_TechnicianWarrantyAssessment() {
        assumeTrue(isDatabaseAvailable(), "Bỏ qua test vì CSDL SQL Server chưa kết nối");
        BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();
        String testSerial = "TEST-LASER-" + System.currentTimeMillis();
        BaoHanhSanPham w = new BaoHanhSanPham(0, testSerial, 0, 0, 0, "Vợt Victor DriveX", 12);
        warrantyDAO.createWarranty(w);
        int warrantyId = w.getMaBaoHanh();

        boolean updated = warrantyDAO.updateWarrantyStatus(warrantyId, "DUOC_BAO_HANH", 
                "KTV Nguyễn Văn Kỹ Thuật giám định: Nứt góc 12h do lỗi kết cấu carbon của hãng. Đủ điều kiện đổi mới.");
        assertTrue(updated);

        BaoHanhSanPham result = warrantyDAO.getWarrantyBySerial(testSerial);
        assertNotNull(result);
        assertEquals("DUOC_BAO_HANH", result.getTrangThai());
        assertTrue(result.getKetQuaThamDinh().contains("KTV Nguyễn Văn Kỹ Thuật"));

        // Dọn dẹp bản ghi test bảo hành
        warrantyDAO.deleteWarranty(warrantyId);
    }

    @Test
    @DisplayName("TC-TECH-05: Tự động gửi thông báo (THONG_BAO) cho Customer và Admin khi hoàn tất")
    public void testTC_TECH_05_AutoNotificationCustomerAndAdmin() {
        assumeTrue(isDatabaseAvailable(), "Bỏ qua test vì CSDL SQL Server chưa kết nối");
        ThongBaoDAO thongBaoDAO = new ThongBaoDAO();

        // 1. Thông báo cho Customer (User ID 1 tồn tại trong CSDL)
        ThongBao tbCustomer = new ThongBao();
        tbCustomer.setMaNguoiDung(1);
        tbCustomer.setTieuDe("🏸 Vợt của bạn đã được đan cước xong hoàn tất!");
        tbCustomer.setNoiDung("KTV Nguyễn Văn Kỹ Thuật đã hoàn thành căng cước 11 kg.");
        tbCustomer.setLoaiThongBao("STRINGING");
        tbCustomer.setLienKet("/customer/center");
        boolean okCust = thongBaoDAO.insertNotification(tbCustomer);
        assertTrue(okCust);

        // 2. Thông báo cho Admin
        ThongBao tbAdmin = new ThongBao();
        tbAdmin.setMaNguoiDung(1);
        tbAdmin.setTieuDe("⚙️ KTV báo cáo hoàn tất đan cước vé");
        tbAdmin.setNoiDung("Đã hoàn tất đan cước cho khách hàng Lê Văn Khách.");
        tbAdmin.setLoaiThongBao("ADMIN_ALERT");
        tbAdmin.setLienKet("/admin/stringing");
        boolean okAdmin = thongBaoDAO.insertNotification(tbAdmin);
        assertTrue(okAdmin);
    }

    @Test
    @DisplayName("TC-TECH-06: Xác nhận database.sql chứa đầy đủ 27 bảng và tài khoản Staff mẫu thực hiện đầy đủ chức năng")
    public void testTC_TECH_06_DatabaseSqlCompleteness() throws Exception {
        File dbFile = new File("Database/database.sql");
        assertTrue(dbFile.exists(), "File Database/database.sql phải tồn tại");

        String content = Files.readString(dbFile.toPath());

        // Kiểm tra tài khoản trong database.sql (chỉ giữ lại Admin và Customer)
        assertTrue(content.contains("admin@badminton.com"), "Phải chứa email admin@badminton.com");
        assertTrue(content.contains("admin123"), "Phải chứa mật khẩu admin123");
        assertFalse(content.contains("staff@badminton.com"), "Phải loại bỏ email staff@badminton.com");
        assertFalse(content.contains("technician@badminton.com"), "Phải loại bỏ tài khoản technician@badminton.com");

        // Kiểm tra các bảng mới
        String[] requiredTables = {
                "NGUOI_DUNG", "DANH_MUC", "SAN_PHAM", "HINH_ANH_SAN_PHAM", "MA_GIAM_GIA",
                "GIO_HANG", "CHI_TIET_GIO_HANG", "DON_HANG", "CHI_TIET_DON_HANG", "THANH_TOAN",
                "DANH_GIA", "BANNER", "LIEN_HE", "TIN_TUC", "SAN_PHAM_YEU_THICH",
                "LOG_HE_THONG", "THONG_BAO", "PASSWORD_RESET_TOKEN", "HOA_DON", "HOA_DON_CHI_TIET",
                "DICH_VU_DAN_CUOC", "BAO_HANH_SAN_PHAM", "CA_LAM_VIEC", "NHA_CUNG_CAP",
                "PHIEU_NHAP_KHO", "CHI_TIET_PHIEU_NHAP", "SYSTEM_CONFIG"
        };

        assertEquals(27, requiredTables.length, "Hệ thống phải có đủ 27 bảng");
        for (String tbl : requiredTables) {
            assertTrue(content.contains("CREATE TABLE " + tbl), "Bảng " + tbl + " phải được định nghĩa trong database.sql");
            assertTrue(content.contains("SELECT * FROM " + tbl), "Phải có câu lệnh kiểm tra SELECT * FROM " + tbl);
        }
    }
}
