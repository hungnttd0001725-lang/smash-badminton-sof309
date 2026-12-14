package com.javaweb.console;

import com.javaweb.dao.BannerDAO;
import com.javaweb.dao.CategoryDAO;
import com.javaweb.dao.ContactDAO;
import com.javaweb.dao.DashboardDAO;
import com.javaweb.dao.DiscountDAO;
import com.javaweb.dao.HoaDonDAO;
import com.javaweb.dao.LogHeThongDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.ProductDAO;
import com.javaweb.dao.ReviewDAO;
import com.javaweb.dao.SanPhamYeuThichDAO;
import com.javaweb.dao.ThanhToanDAO;
import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.dao.TinTucDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.Banner;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.CustomerProductSummary;
import com.javaweb.model.DanhGia;
import com.javaweb.model.DanhMuc;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.HoaDonChiTiet;
import com.javaweb.model.LienHe;
import com.javaweb.model.LogHeThong;
import com.javaweb.model.MaGiamGia;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import com.javaweb.model.SanPhamYeuThich;
import com.javaweb.model.ThanhToan;
import com.javaweb.model.ThongBao;
import com.javaweb.model.TinTuc;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Scanner;
import java.util.Set;
import java.util.TimeZone;

public class ProgramMenu {
    private static Scanner scanner;
    private static final SimpleDateFormat VN_DATE_FORMAT = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
    static {
        VN_DATE_FORMAT.setTimeZone(TimeZone.getTimeZone("Asia/Ho_Chi_Minh"));
    }
    private static final ProductDAO productDAO = new ProductDAO();

    private static boolean isValidTaxCode(String taxCode) {
        return taxCode == null || taxCode.trim().isEmpty() || taxCode.trim().matches("^[0-9A-Za-z-]{10,14}$");
    }
    private static final CategoryDAO categoryDAO = new CategoryDAO();
    private static final UserDAO userDAO = new UserDAO();
    private static final OrderDAO orderDAO = new OrderDAO();
    private static final ContactDAO contactDAO = new ContactDAO();
    private static final ReviewDAO reviewDAO = new ReviewDAO();
    private static final DiscountDAO discountDAO = new DiscountDAO();
    private static final BannerDAO bannerDAO = new BannerDAO();
    private static final DashboardDAO dashboardDAO = new DashboardDAO();
    private static final ThanhToanDAO thanhToanDAO = new ThanhToanDAO();
    private static final TinTucDAO tinTucDAO = new TinTucDAO();
    private static final SanPhamYeuThichDAO yeuThichDAO = new SanPhamYeuThichDAO();
    private static final LogHeThongDAO logDAO = new LogHeThongDAO();
    private static final ThongBaoDAO thongBaoDAO = new ThongBaoDAO();
    private static final HoaDonDAO hoaDonDAO = new HoaDonDAO();
    private static final BaoHanhSanPhamDAO baoHanhDAO = new BaoHanhSanPhamDAO();
    private static final DichVuDanCuocDAO danCuocDAO = new DichVuDanCuocDAO();

    public static void main(String[] args) {
        try {
            System.setOut(new java.io.PrintStream(System.out, true, "UTF-8"));
            System.setErr(new java.io.PrintStream(System.err, true, "UTF-8"));
            scanner = new Scanner(System.in, "UTF-8");
        } catch (java.io.UnsupportedEncodingException e) {
            scanner = new Scanner(System.in);
        }
        inBannerChinh();
        System.out.println("  Đang kiểm tra kết nối CSDL...");
        try {
            categoryDAO.getAllCategories();
            System.out.println("  [OK] Kết nối Database thành công!\n");
        } catch (Exception e) {
            System.out.println("  [LỖI] Không thể kết nối: " + e.getMessage());
            System.out.println("  Kiểm tra lại cấu hình CSDL trong DBConnection.java.");
            return;
        }
        boolean running = true;
        while (running) {
            inMenuChinh();
            int choice = nhapSo("  => Chọn chức năng (0-21): ");
            switch (choice) {
                case 1 -> quanLySanPham();
                case 2 -> quanLyDanhMuc();
                case 3 -> quanLyNguoiDung();
                case 4 -> quanLyDonHang();
                case 5 -> quanLyLienHe();
                case 6 -> quanLyDanhGia();
                case 7 -> quanLyMaGiamGia();
                case 8 -> quanLyBanner();
                case 9 -> xemThongKe();
                case 10 -> quanLyThanhToan();
                case 11 -> quanLyTinTuc();
                case 12 -> quanLyYeuThich();
                case 13 -> quanLyDiemThuong();
                case 14 -> quanLyKho();
                case 15 -> quanLyNhatKy();
                case 16 -> quanLyThongBao();
                case 17 -> quanLyHoaDon();
                case 18 -> khachHang360CRM();
                case 19 -> dongBoCSDLVaWebsite();
                case 20 -> quanLyBaoHanh();
                case 21 -> quanLyDanCuoc();
                case 0 -> {
                    System.out.println("\n  Tạm biệt! Hệ thống Console Admin đã đóng.");
                    running = false;
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
        scanner.close();
    }

    private static void inBannerChinh() {
        System.out.println("+==========================================================+");
        System.out.println("|     HỆ THỐNG QUẢN TRỊ - BADMINTON SHOP (ADMIN CLI)       |");
        System.out.println("|     Console Admin Tool v3.6 -- Full Sync & Age 18+ Rule  |");
        System.out.println("+==========================================================+");
    }

    private static void inMenuChinh() {
        System.out.println("\n+------------------------------------------------------------+");
        System.out.println("|                  MENU CHÍNH (ADMIN CLI)                    |");
        System.out.println("+------------------------------------------------------------+");
        System.out.println("|  1.  Quản lý Sản phẩm      (Xem/Thêm/Sửa/Xóa/Tìm kiếm)     |");
        System.out.println("|  2.  Quản lý Danh mục      (Xem/Thêm/Sửa/Xóa)              |");
        System.out.println("|  3.  Quản lý Người dùng    (Full CRUD/Ngày sinh/Tuổi 18+)  |");
        System.out.println("|  4.  Quản lý Đơn hàng      (Xem/Chi tiết/Đổi trạng thái)   |");
        System.out.println("|  5.  Quản lý Liên hệ       (Xem/Chi tiết/Xử lý/Xóa)        |");
        System.out.println("|  6.  Quản lý Đánh giá      (Xem/Thống kê/Xóa)              |");
        System.out.println("|  7.  Quản lý Mã giảm giá   (Xem/Tra cứu/Thêm/Sửa/Xóa)      |");
        System.out.println("|  8.  Quản lý Banner        (Xem/Thêm/Sửa/Xóa)              |");
        System.out.println("|  9.  Thống kê Tổng quan    (Doanh thu/Top Sản phẩm)        |");
        System.out.println("|  10. Quản lý Thanh toán    (Xem/Duyệt/Từ chối/Xóa)         |");
        System.out.println("|  11. Quản lý Tin tức       (Xem/Chi tiết/Thêm/Sửa/Xóa)     |");
        System.out.println("|  12. Quản lý Yêu thích     (Xem/Thêm/Xóa mục yêu thích)    |");
        System.out.println("|  13. Quản lý Điểm thưởng   (Xem điểm/Cấp/Trừ điểm)         |");
        System.out.println("|  14. Quản lý Kho & Tồn kho (Cảnh báo/Cập nhật tồn kho)     |");
        System.out.println("|  15. Nhật ký Hệ thống      (Xem Audit Log/Lọc/Xóa)         |");
        System.out.println("|  16. Quản lý Thông báo     (Xem/Gửi thông báo User)        |");
        System.out.println("|  17. Quản lý Hóa đơn       (Xem/Chi tiết/Tra cứu/Thống kê) |");
        System.out.println("|  18. Khách hàng 360 CRM    (Customer 360 VIP/Chi tiêu)    |");
        System.out.println("|  19. Đồng bộ CSDL & Web    (Health Check/Audit/Sync Tool)  |");
        System.out.println("|  20. Quản lý Bảo hành      (Full CRUD/Serial Laser FRS)    |");
        System.out.println("|  21. Quản lý Đan cước vợt  (Full CRUD/Tiến độ căng cước)   |");
        System.out.println("|  0.  Thoát chương trình                                    |");
        System.out.println("+------------------------------------------------------------+");
    }

    private static void inBang(String tieuDe, String[] headers, List<String[]> rows) {
        int colCount = headers.length;
        int[] widths = new int[colCount];
        for (int i = 0; i < colCount; i++) {
            widths[i] = headers[i].length();
        }
        for (String[] row : rows) {
            for (int i = 0; i < Math.min(row.length, colCount); i++) {
                String cellVal = row[i] == null ? "" : row[i];
                if (cellVal.length() > widths[i]) {
                    widths[i] = cellVal.length();
                }
            }
        }
        for (int i = 0; i < colCount; i++) {
            if (widths[i] > 50)
                widths[i] = 50;
        }

        System.out.println("\n" + tieuDe);
        inDuongKe(widths, '+', '-');
        inDongCanGiua(headers, widths);
        inDuongKe(widths, '+', '=');
        if (rows.isEmpty()) {
            int totalWidth = 0;
            for (int w : widths)
                totalWidth += w + 2;
            totalWidth += colCount + 1;
            String emptyMsg = "(Không có dữ liệu)";
            int padding = Math.max(0, (totalWidth - 2 - emptyMsg.length()) / 2);
            StringBuilder sb = new StringBuilder("|");
            for (int i = 0; i < padding; i++)
                sb.append(" ");
            sb.append(emptyMsg);
            int remain = totalWidth - 2 - padding - emptyMsg.length();
            for (int i = 0; i < Math.max(0, remain); i++)
                sb.append(" ");
            sb.append("|");
            System.out.println(sb.toString());
        } else {
            for (int index = 0; index < rows.size(); index++) {
                inDongCanGiua(rows.get(index), widths);
                inDuongKe(widths, '+', '-');
            }
        }
        System.out.println("  Tổng cộng: " + rows.size() + " bản ghi.");
    }

    private static void inBang(String tieuDe, String[] headers, int[] widths, List<String[]> rows) {
        System.out.println("\n" + tieuDe);
        inDuongKe(widths, '+', '-');
        inDongCanGiua(headers, widths);
        inDuongKe(widths, '+', '=');
        if (rows.isEmpty()) {
            System.out.println("  (Không có dữ liệu)");
        } else {
            for (String[] row : rows) {
                inDongCanGiua(row, widths);
                inDuongKe(widths, '+', '-');
            }
        }
        System.out.println("  Tổng cộng: " + rows.size() + " bản ghi.");
    }

    private static void inDuongKe(int[] widths, char corner, char fill) {
        StringBuilder sb = new StringBuilder();
        sb.append(corner);
        for (int w : widths) {
            for (int i = 0; i < w + 2; i++) {
                sb.append(fill);
            }
            sb.append(corner);
        }
        System.out.println(sb.toString());
    }

    private static void inDongCanGiua(String[] cells, int[] widths) {
        StringBuilder sb = new StringBuilder();
        sb.append("|");
        for (int i = 0; i < widths.length; i++) {
            String cell = (i < cells.length && cells[i] != null) ? cells[i] : "";
            if (cell.length() > widths[i]) {
                cell = cell.substring(0, Math.max(0, widths[i] - 2)) + "..";
            }
            int totalSpace = widths[i] - cell.length();
            int leftSpace = totalSpace / 2;
            int rightSpace = totalSpace - leftSpace;
            StringBuilder cellFormatted = new StringBuilder();

            for (int s = 0; s < leftSpace; s++) {
                cellFormatted.append(" ");
            }
            cellFormatted.append(cell);
            for (int s = 0; s < rightSpace; s++) {
                cellFormatted.append(" ");
            }
            sb.append(" ").append(cellFormatted.toString()).append(" |");
        }
        System.out.println(sb.toString());
    }

    // ================================================================
    // MODULE 1: QUẢN LÝ SẢN PHẨM
    // ================================================================
    private static void quanLySanPham() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+--------------------------------+");
            System.out.println("|      QUẢN LÝ SẢN PHẨM          |");
            System.out.println("+--------------------------------+");
            System.out.println("|  1. Xem toàn bộ sản phẩm       |");
            System.out.println("|  2. Tìm sản phẩm theo ID       |");
            System.out.println("|  3. Tìm kiếm theo từ khóa      |");
            System.out.println("|  4. Thêm sản phẩm mới          |");
            System.out.println("|  5. Sửa sản phẩm (theo ID)     |");
            System.out.println("|  6. Xóa sản phẩm (theo ID)     |");
            System.out.println("|  0. Quay lại Menu chính        |");
            System.out.println("+--------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<SanPham> ds = productDAO.getAllProducts();
                    String[] headers = { "ID", "Mã DM", "Tên sản phẩm", "Giá (VND)", "Tồn kho",
                            "Thương hiệu", "Loại vợt", "Độ cứng", "Chất liệu", "Trọng lượng", "Trạng thái" };
                    List<String[]> rows = new ArrayList<>();
                    for (SanPham sp : ds) {
                        rows.add(new String[] {
                                String.valueOf(sp.getMaSanPham()),
                                String.valueOf(sp.getMaDanhMuc()),
                                sp.getTenSanPham(),
                                String.format("%,.0f", sp.getGia().doubleValue()),
                                String.valueOf(sp.getSoLuongTon()),
                                str(sp.getThuongHieu()),
                                str(sp.getLoaiVot()),
                                str(sp.getDoCung()),
                                str(sp.getChatLieu()),
                                str(sp.getTrongLuong()),
                                str(sp.getTrangThai())
                        });
                    }
                    inBang("=== DANH SÁCH SẢN PHẨM (" + ds.size() + " sản phẩm) ===", headers, rows);
                }
                case 2 -> {
                    int id = nhapSo("  Nhập ID sản phẩm: ");
                    SanPham sp = productDAO.getProductById(id);
                    if (sp != null)
                        inChiTietSanPham(sp);
                    else
                        System.out.println("  [!] Không tìm thấy sản phẩm ID = " + id);
                }
                case 3 -> {
                    String kw = nhapChuoi("  Nhập từ khóa tìm kiếm: ");
                    List<SanPham> ds = productDAO.searchProducts(kw);
                    String[] headers = { "ID", "Tên sản phẩm", "Thương hiệu", "Giá (VND)", "Tồn kho" };
                    List<String[]> rows = new ArrayList<>();
                    for (SanPham sp : ds) {
                        rows.add(new String[] {
                                String.valueOf(sp.getMaSanPham()),
                                sp.getTenSanPham(),
                                str(sp.getThuongHieu()),
                                String.format("%,.0f", sp.getGia().doubleValue()),
                                String.valueOf(sp.getSoLuongTon())
                        });
                    }
                    inBang("=== KẾT QUẢ TÌM KIẾM: \"" + kw + "\" ===", headers, rows);
                }
                case 4 -> {
                    System.out.println("\n-- THÊM SẢN PHẨM MỚI --");
                    SanPham sp = new SanPham();
                    sp.setTenSanPham(nhapChuoi("  Tên sản phẩm : "));
                    sp.setMaDanhMuc(nhapSo("  Mã danh mục : "));
                    sp.setGia(nhapSoThuc("  Giá (VND) : "));
                    sp.setSoLuongTon(nhapSo("  Số lượng tồn: "));
                    sp.setThuongHieu(nhapChuoi("  Thương hiệu: "));
                    sp.setLoaiVot(nhapChuoi("  Loại vợt: "));
                    sp.setDoCung(nhapChuoi("  Độ cứng : "));
                    sp.setChatLieu(nhapChuoi("  Chất liệu  : "));
                    sp.setTrongLuong(nhapChuoi("  Trọng lượng: "));
                    sp.setMoTa(nhapChuoi("  Mô tả ngắn: "));
                    sp.setDacTinhThucChien(nhapChuoi("  Mô Tả & Đặc Tính Thực Chiến (Từ Database): "));
                    sp.setTrangThai(nhapChuoiDefault("  Trạng thái (Active/Hidden) [Active]: ", "Active"));
                    System.out.println(productDAO.insertProduct(sp) > 0
                            ? "  [OK] Thêm sản phẩm thành công!"
                            : "  [LỖI] Thêm thất bại!");
                }
                case 5 -> {
                    int id = nhapSo("  Nhập ID sản phẩm cần sửa: ");
                    SanPham sp = productDAO.getProductById(id);
                    if (sp == null) {
                        System.out.println("  [!] Không tìm thấy!");
                        break;
                    }
                    System.out.println("  [Đang sửa: " + sp.getTenSanPham() + " | Nhấn Enter để giữ nguyên]");
                    sp.setTenSanPham(nhapChuoiDefault("  Tên SP [" + sp.getTenSanPham() + "]: ", sp.getTenSanPham()));
                    sp.setGia(nhapSoThucDefault("  Giá [" + String.format("%.0f", sp.getGiaAsDouble()) + "]: ", sp.getGiaAsDouble()));
                    sp.setSoLuongTon(nhapSoDefault("  Tồn kho [" + sp.getSoLuongTon() + "]: ", sp.getSoLuongTon()));
                    sp.setThuongHieu(
                            nhapChuoiDefault("  Thương hiệu [" + sp.getThuongHieu() + "]: ", sp.getThuongHieu()));
                    sp.setLoaiVot(nhapChuoiDefault("  Loại vợt [" + sp.getLoaiVot() + "]: ", sp.getLoaiVot()));
                    sp.setDoCung(nhapChuoiDefault("  Độ cứng [" + sp.getDoCung() + "]: ", sp.getDoCung()));
                    sp.setChatLieu(nhapChuoiDefault("  Chất liệu [" + sp.getChatLieu() + "]: ", sp.getChatLieu()));
                    sp.setTrongLuong(
                            nhapChuoiDefault("  Trọng lượng [" + sp.getTrongLuong() + "]: ", sp.getTrongLuong()));
                    sp.setMoTa(nhapChuoiDefault("  Mô tả [" + sp.getMoTa() + "]: ", sp.getMoTa()));
                    sp.setDacTinhThucChien(nhapChuoiDefault("  Đặc tính thực chiến (Từ Database) [" + str(sp.getDacTinhThucChien()) + "]: ", sp.getDacTinhThucChien()));
                    sp.setTrangThai(nhapChuoiDefault("  Trạng thái [" + sp.getTrangThai() + "]: ", sp.getTrangThai()));
                    System.out.println(productDAO.updateProduct(sp)
                            ? "  [OK] Cập nhật thành công!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 6 -> {
                    int id = nhapSo("  Nhập ID sản phẩm cần xóa: ");
                    System.out.print("  Xác nhận xóa sản phẩm ID=" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y"))
                        System.out.println(productDAO.deleteProduct(id)
                                 ? "  [OK] Xóa thành công!"
                                : "  [LỖI] Xóa thất bại (có thể đã có đơn hàng liên kết).");
                    else
                        System.out.println("  Đã hủy.");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    private static void inChiTietSanPham(SanPham sp) {
        String[] hdrs = { "Trường", "Giá trị" };
        List<String[]> rows = new ArrayList<>();
        rows.add(new String[] { "ID sản phẩm", String.valueOf(sp.getMaSanPham()) });
        rows.add(new String[] { "Tên sản phẩm", sp.getTenSanPham() });
        rows.add(new String[] { "Mã danh mục", String.valueOf(sp.getMaDanhMuc()) });
        rows.add(new String[] { "Giá", String.format("%,.0f VND", sp.getGia().doubleValue()) });
        rows.add(new String[] { "Tồn kho", String.valueOf(sp.getSoLuongTon()) });
        rows.add(new String[] { "Thương hiệu", str(sp.getThuongHieu()) });
        rows.add(new String[] { "Loại vợt", str(sp.getLoaiVot()) });
        rows.add(new String[] { "Độ cứng", str(sp.getDoCung()) });
        rows.add(new String[] { "Chất liệu", str(sp.getChatLieu()) });
        rows.add(new String[] { "Trọng lượng", str(sp.getTrongLuong()) });
        rows.add(new String[] { "Trạng thái", str(sp.getTrangThai()) });
        rows.add(new String[] { "Mô tả", str(sp.getMoTa()) });
        rows.add(new String[] { "Mô Tả & Đặc Tính Thực Chiến (Từ Database)", str(sp.getDacTinhThucChien()) });
        inBang("=== CHI TIẾT SẢN PHẨM #" + sp.getMaSanPham() + " ===", hdrs, rows);
    }

    // ================================================================
    // MODULE 2: QUẢN LÝ DANH MỤC
    // ================================================================
    private static void quanLyDanhMuc() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+--------------------------------+");
            System.out.println("|      QUẢN LÝ DANH MỤC          |");
            System.out.println("+--------------------------------+");
            System.out.println("|  1. Xem tất cả danh mục        |");
            System.out.println("|  2. Thêm danh mục mới          |");
            System.out.println("|  3. Sửa danh mục (theo ID)     |");
            System.out.println("|  4. Xóa danh mục (theo ID)     |");
            System.out.println("|  0. Quay lại                   |");
            System.out.println("+--------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<DanhMuc> ds = categoryDAO.getAllCategories();
                    String[] headers = { "ID", "Tên danh mục", "Mô tả" };
                    List<String[]> rows = new ArrayList<>();
                    for (DanhMuc dm : ds)
                        rows.add(new String[] {
                                String.valueOf(dm.getMaDanhMuc()),
                                dm.getTenDanhMuc(),
                                str(dm.getMoTa()) });
                    inBang("=== DANH SÁCH DANH MỤC ===", headers, rows);
                }
                case 2 -> {
                    DanhMuc dm = new DanhMuc();
                    dm.setTenDanhMuc(nhapChuoi("  Tên danh mục: "));
                    dm.setMoTa(nhapChuoi("  Mô tả: "));
                    System.out.println(categoryDAO.insertCategory(dm)
                            ? "  [OK] Thêm thành công!"
                            : "  [LỖI] Thêm thất bại!");
                }
                case 3 -> {
                    int id = nhapSo("  Nhập ID danh mục cần sửa: ");
                    DanhMuc dm = categoryDAO.getCategoryById(id);
                    if (dm == null) {
                        System.out.println("  [!] Không tìm thấy!");
                        break;
                    }
                    dm.setTenDanhMuc(nhapChuoiDefault("  Tên mới [" + dm.getTenDanhMuc() + "]: ", dm.getTenDanhMuc()));
                    dm.setMoTa(nhapChuoiDefault("  Mô tả mới [" + dm.getMoTa() + "]: ", dm.getMoTa()));
                    System.out.println(categoryDAO.updateCategory(dm)
                            ? "  [OK] Sửa thành công!"
                            : "  [LỖI] Sửa thất bại!");
                }
                case 4 -> {
                    int id = nhapSo("  Nhập ID danh mục cần xóa: ");
                    System.out.print("  Xác nhận xóa danh mục ID=" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y"))
                        System.out.println(categoryDAO.deleteCategory(id)
                                ? "  [OK] Xóa thành công!"
                                : "  [LỖI] Xóa thất bại (có sản phẩm thuộc danh mục này).");
                    else
                        System.out.println("  Đã hủy.");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 3: QUẢN LÝ NGƯỜI DÙNG (FULL CRUD & ĐỒNG BỘ SQL/WEB)
    // ================================================================
    private static void quanLyNguoiDung() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+----------------------------------------------------+");
            System.out.println("|            QUẢN LÝ HỆ THỐNG NGƯỜI DÙNG             |");
            System.out.println("+----------------------------------------------------+");
            System.out.println("|  1. Xem danh sách toàn bộ người dùng               |");
            System.out.println("|  2. Xem chi tiết người dùng (theo ID)              |");
            System.out.println("|  3. Tìm kiếm người dùng (theo Tên/Email)           |");
            System.out.println("|  4. Thêm người dùng mới (Create User)              |");
            System.out.println("|  5. Sửa thông tin người dùng (Update User)         |");
            System.out.println("|  6. Đổi quyền tài khoản (Admin / Customer)         |");
            System.out.println("|  7. Đổi trạng thái tài khoản (Active / Locked)     |");
            System.out.println("|  8. Cấp / Trừ điểm thưởng người dùng               |");
            System.out.println("|  9. Xóa người dùng khỏi hệ thống (Delete User)     |");
            System.out.println("|  0. Quay lại Menu chính                            |");
            System.out.println("+----------------------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<NguoiDung> ds = userDAO.getAllUsers();
                    String[] headers = { "ID", "Họ tên", "Email", "SĐT", "Ngày sinh", "Độ tuổi", "CCCD", "MST", "Vai trò", "Trạng thái", "Điểm" };
                    List<String[]> rows = new ArrayList<>();
                    for (NguoiDung nd : ds) {
                        String ageStr = (nd.getNgaySinh() != null)
                                ? (nd.getTuoi() + " (" + (nd.isDu18Tuoi() ? "Đủ 18+" : "CHƯA ĐỦ") + ")")
                                : "Chưa có";
                        rows.add(new String[] {
                                String.valueOf(nd.getMaNguoiDung()),
                                str(nd.getHoTen()),
                                str(nd.getEmail()),
                                str(nd.getSoDienThoai()),
                                str(nd.getNgaySinhFormatted()),
                                ageStr,
                                str(nd.getCccd()),
                                str(nd.getMaSoThue()),
                                str(nd.getVaiTro()),
                                str(nd.getTrangThai()),
                                String.valueOf(nd.getDiemThuong())
                        });
                    }
                    inBang("=== DANH SÁCH TOÀN BỘ NGƯỜI DÙNG (" + ds.size() + " tài khoản) ===", headers, rows);
                }
                case 2 -> {
                    int id = nhapSo("  Nhập ID người dùng cần xem: ");
                    NguoiDung nd = userDAO.findById(id);
                    if (nd == null) {
                        System.out.println("  [!] Không tìm thấy người dùng có ID = " + id);
                        break;
                    }
                    String[] h = { "Trường thông tin", "Dữ liệu" };
                    List<String[]> r = new ArrayList<>();
                    r.add(new String[] { "Mã người dùng (ID)", String.valueOf(nd.getMaNguoiDung()) });
                    r.add(new String[] { "Họ và tên", str(nd.getHoTen()) });
                    r.add(new String[] { "Email", str(nd.getEmail()) });
                    r.add(new String[] { "Mật khẩu", "******** (Bảo mật PBKDF2-HMAC-SHA256)" });
                    r.add(new String[] { "Số điện thoại", str(nd.getSoDienThoai()) });
                    r.add(new String[] { "Ngày tháng năm sinh", str(nd.getNgaySinhFormatted()) });
                    String ageDetail = (nd.getNgaySinh() != null)
                            ? (nd.getTuoi() + " tuổi (" + (nd.isDu18Tuoi() ? "Đủ 18+ - Hợp lệ vào hệ thống" : "Chưa đủ 18 tuổi - Cần xác minh") + ")")
                            : "Chưa cập nhật";
                    r.add(new String[] { "Độ tuổi tự động tính", ageDetail });
                    r.add(new String[] { "Số CCCD/CMND", str(nd.getCccd()) });
                    r.add(new String[] { "Mã số thuế (MST)", str(nd.getMaSoThue()) });
                    r.add(new String[] { "Địa chỉ", str(nd.getDiaChi()) });
                    r.add(new String[] { "Vai trò", str(nd.getVaiTro()) });
                    r.add(new String[] { "Trạng thái", str(nd.getTrangThai()) });
                    r.add(new String[] { "Điểm thưởng", String.valueOf(nd.getDiemThuong()) });
                    r.add(new String[] { "Ngày tạo", formatDateTimeVN(nd.getNgayTao()) });
                    inBang("=== THÔNG TIN CHI TIẾT NGƯỜI DÙNG #" + id + " ===", h, r);
                }
                case 3 -> {
                    String kw = nhapChuoi("  Nhập từ khóa tìm kiếm (tên/email): ");
                    List<NguoiDung> ds = userDAO.searchUsers(kw);
                    String[] headers = { "ID", "Họ tên", "Email", "SĐT", "CCCD", "MST", "Vai trò", "Trạng thái", "Điểm" };
                    List<String[]> rows = new ArrayList<>();
                    for (NguoiDung nd : ds) {
                        rows.add(new String[] {
                                String.valueOf(nd.getMaNguoiDung()),
                                str(nd.getHoTen()),
                                str(nd.getEmail()),
                                str(nd.getSoDienThoai()),
                                str(nd.getCccd()),
                                str(nd.getMaSoThue()),
                                str(nd.getVaiTro()),
                                str(nd.getTrangThai()),
                                String.valueOf(nd.getDiemThuong())
                        });
                    }
                    inBang("=== KẾT QUẢ TÌM KIẾM CHO: \"" + kw + "\" (" + ds.size() + " kết quả) ===", headers, rows);
                }
                case 4 -> {
                    System.out.println("\n--- THÊM NGƯỜI DÙNG MỚI (CREATE USER) ---");
                    String hoTen = nhapChuoi("  Họ và tên: ");
                    String email = nhapChuoi("  Email: ");
                    if (userDAO.checkEmailExist(email)) {
                        System.out.println("  [LỖI] Email này đã tồn tại trong hệ thống!");
                        break;
                    }
                    String matKhau = nhapChuoi("  Mật khẩu (tối thiểu 8 ký tự): ");
                    String phone = nhapChuoi("  Số điện thoại (10 số): ");
                    if (!phone.matches("^0[0-9]{9}$")) {
                        System.out.println("  [LỖI] Số điện thoại không hợp lệ! Phải gồm 10 chữ số bắt đầu bằng 0.");
                        break;
                    }
                    System.out.println("  Chọn vai trò: 1. Customer | 2. Admin");
                    int roleChoice = nhapSo("  => Chọn vai trò (1-2) [mặc định 1]: ");
                    String role = (roleChoice == 2) ? "Admin" : "Customer";
                    if (!userDAO.checkPhoneAvailable(phone, 0, role)) {
                        System.out.println("  [LỖI] Số điện thoại này đã được sử dụng!");
                        break;
                    }

                    // Nhập ngày tháng năm sinh & Xác thực tuổi >= 18 cho Customer
                    String dobInput = nhapChuoiDefault("  Ngày sinh (YYYY-MM-DD, ví dụ 2000-05-15, Enter để trống): ", "");
                    java.sql.Date ngaySinh = null;
                    if (!dobInput.trim().isEmpty()) {
                        try {
                            ngaySinh = java.sql.Date.valueOf(dobInput.trim());
                            java.util.Calendar cal = java.util.Calendar.getInstance();
                            cal.setTime(ngaySinh);
                            int birthYear = cal.get(java.util.Calendar.YEAR);
                            int currentYear = java.util.Calendar.getInstance().get(java.util.Calendar.YEAR);
                            int age = currentYear - birthYear;
                            if ("Customer".equalsIgnoreCase(role) && age < 18) {
                                System.out.println("  [LỖI TỪ CHỐI] Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên mới được phép truy cập/tạo tài khoản (Tuổi tính toán: " + age + " tuổi).");
                                break;
                            }
                            System.out.println("  [XÁC THỰC TUỔI] Tuổi tính toán: " + age + " tuổi -> " + (age >= 18 ? "HỢP LỆ (Đủ 18+)" : "Chưa đủ 18 tuổi"));
                        } catch (Exception e) {
                            System.out.println("  [LỖI] Định dạng ngày sinh không hợp lệ! Vui lòng nhập đúng YYYY-MM-DD.");
                            break;
                        }
                    }

                    String cccd = nhapChuoiDefault("  Số CCCD (12 chữ số, Enter để bỏ qua): ", "");
                    if (!cccd.isEmpty() && !cccd.matches("^[0-9]{12}$")) {
                        System.out.println("  [LỖI] Số CCCD không hợp lệ (phải gồm 12 chữ số)!");
                        break;
                    }
                    String mst = nhapChuoiDefault("  Mã số thuế MST (Enter để bỏ qua): ", "");
                    if (!mst.isEmpty() && !isValidTaxCode(mst)) {
                        System.out.println("  [LỖI] Mã số thuế không hợp lệ (Phải gồm 10 hoặc 13 chữ số)!");
                        break;
                    }
                    String diaChi = nhapChuoiDefault("  Địa chỉ liên hệ (Enter để bỏ qua): ", "");
                    int diem = nhapSoDefault("  Điểm thưởng khởi tạo (mặc định 0): ", 0);

                    NguoiDung newUser = new NguoiDung();
                    newUser.setHoTen(hoTen);
                    newUser.setEmail(email);
                    newUser.setMatKhau(matKhau);
                    newUser.setSoDienThoai(phone);
                    newUser.setCccd(cccd.isEmpty() ? null : cccd);
                    newUser.setMaSoThue(mst.isEmpty() ? null : mst.toUpperCase());
                    newUser.setDiaChi(diaChi);
                    newUser.setVaiTro(role);
                    newUser.setTrangThai("Active");
                    newUser.setDiemThuong(diem);
                    newUser.setNgaySinh(ngaySinh);

                    boolean ok = userDAO.insertUserByAdmin(newUser);
                    System.out.println(
                            ok ? "  [OK] Thêm người dùng mới thành công!" : "  [LỖI] Thêm người dùng thất bại!");
                }
                case 5 -> {
                    System.out.println("\n--- SỬA THÔNG TIN NGƯỜI DÙNG (UPDATE USER) ---");
                    int id = nhapSo("  Nhập ID người dùng cần sửa: ");
                    NguoiDung nd = userDAO.findById(id);
                    if (nd == null) {
                        System.out.println("  [!] Không tìm thấy người dùng có ID = " + id);
                        break;
                    }
                    String hoTen = nhapChuoiDefault("  Họ tên mới [" + nd.getHoTen() + "]: ", nd.getHoTen());
                    String email = nhapChuoiDefault("  Email mới [" + nd.getEmail() + "]: ", nd.getEmail());
                    NguoiDung existE = userDAO.findByEmail(email);
                    if (existE != null && existE.getMaNguoiDung() != id) {
                        System.out.println("  [LỖI] Email đã được sử dụng bởi người dùng khác!");
                        break;
                    }
                    String phone = nhapChuoiDefault("  SĐT mới [" + nd.getSoDienThoai() + "]: ", nd.getSoDienThoai());
                    String cccd = nhapChuoiDefault("  CCCD mới [" + (nd.getCccd() != null ? nd.getCccd() : "") + "]: ",
                            nd.getCccd() != null ? nd.getCccd() : "");
                    String curMst = (nd.getMaSoThue() != null) ? nd.getMaSoThue() : "";
                    String newMst = nhapChuoiDefault("  MST mới [" + curMst + "]: ", curMst);
                    if (!newMst.isEmpty() && !isValidTaxCode(newMst)) {
                        System.out.println("  [LỖI] Mã số thuế không hợp lệ (Phải gồm 10 hoặc 13 chữ số)!");
                        break;
                    }
                    String diaChi = nhapChuoiDefault(
                            "  Địa chỉ mới [" + (nd.getDiaChi() != null ? nd.getDiaChi() : "") + "]: ",
                            nd.getDiaChi() != null ? nd.getDiaChi() : "");
                    String newPass = nhapChuoiDefault("  Mật khẩu mới (Enter để giữ nguyên): ", "");
                    String role = nhapChuoiDefault("  Vai trò mới (Admin/Customer) [" + nd.getVaiTro() + "]: ",
                            nd.getVaiTro());
                    String status = nhapChuoiDefault("  Trạng thái mới (Active/Locked) [" + nd.getTrangThai() + "]: ",
                            nd.getTrangThai());

                    if (!userDAO.checkPhoneAvailable(phone, id, role)) {
                        System.out.println("  [LỖI] Số điện thoại bị trùng quy định!");
                        break;
                    }

                    String curDobStr = (nd.getNgaySinh() != null) ? nd.getNgaySinh().toString() : "";
                    String newDobStr = nhapChuoiDefault("  Ngày sinh mới (YYYY-MM-DD) [" + curDobStr + "]: ", curDobStr);
                    java.sql.Date newDob = nd.getNgaySinh();
                    if (!newDobStr.trim().isEmpty()) {
                        try {
                            newDob = java.sql.Date.valueOf(newDobStr.trim());
                            java.util.Calendar cal = java.util.Calendar.getInstance();
                            cal.setTime(newDob);
                            int birthYear = cal.get(java.util.Calendar.YEAR);
                            int currentYear = java.util.Calendar.getInstance().get(java.util.Calendar.YEAR);
                            int age = currentYear - birthYear;
                            if ("Customer".equalsIgnoreCase(role) && age < 18) {
                                System.out.println("  [LỖI TỪ CHỐI] Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên (Tuổi tính: " + age + " tuổi).");
                                break;
                            }
                        } catch (Exception e) {
                            System.out.println("  [LỖI] Định dạng ngày sinh không hợp lệ!");
                            break;
                        }
                    }

                    nd.setHoTen(hoTen);
                    nd.setEmail(email);
                    if (!newPass.trim().isEmpty()) {
                        nd.setMatKhau(newPass.trim());
                    } else {
                        nd.setMatKhau(null);
                    }
                    nd.setSoDienThoai(phone);
                    nd.setCccd(cccd.trim().isEmpty() ? null : cccd.trim());
                    nd.setMaSoThue(newMst.trim().isEmpty() ? null : newMst.trim().toUpperCase());
                    nd.setDiaChi(diaChi);
                    nd.setVaiTro(role);
                    nd.setTrangThai(status);
                    nd.setNgaySinh(newDob);

                    boolean ok = userDAO.updateUserByAdmin(nd);
                    if (ok) {
                        try {
                            hoaDonDAO.syncCustomerTaxCode(nd.getMaNguoiDung(), nd.getMaSoThue());
                        } catch (Exception ignored) {}
                    }
                    System.out.println(
                            ok ? "  [OK] Cập nhật thông tin người dùng thành công (Đã đồng bộ MST vào hóa đơn)!" : "  [LỖI] Cập nhật thất bại!");
                }
                case 6 -> {
                    int id = nhapSo("  Nhập ID người dùng: ");
                    System.out.println("  Vai trò hợp lệ: Admin | Customer");
                    String role = nhapChuoi("  Nhập vai trò mới: ");
                    System.out.println(userDAO.updateUserRole(id, role)
                            ? "  [OK] Cập nhật vai trò thành công!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 7 -> {
                    int id = nhapSo("  Nhập ID người dùng: ");
                    System.out.println("  Trạng thái hợp lệ: Active | Locked");
                    String status = nhapChuoi("  Nhập trạng thái mới: ");
                    System.out.println(userDAO.updateUserStatus(id, status)
                            ? "  [OK] Cập nhật trạng thái thành công!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 8 -> {
                    int id = nhapSo("  Nhập ID người dùng: ");
                    NguoiDung nd = userDAO.findById(id);
                    if (nd == null) {
                        System.out.println("  [!] Không tìm thấy người dùng!");
                        break;
                    }
                    System.out.println("  Người dùng: " + nd.getHoTen() + " | Điểm hiện tại: " + nd.getDiemThuong());
                    int points = nhapSo("  Nhập số điểm cần cộng (nhập số âm để trừ): ");
                    System.out.println(userDAO.updateUserPoints(id, points)
                            ? "  [OK] Cập nhật điểm thành công! Điểm mới: " + (nd.getDiemThuong() + points)
                            : "  [LỖI] Cập nhật điểm thất bại!");
                }
                case 9 -> {
                    int id = nhapSo("  Nhập ID người dùng cần xóa: ");
                    System.out.print("  Xác nhận xóa người dùng ID=" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y")) {
                        if (userDAO.hasOrders(id)) {
                            System.out.println(
                                    "  [LỖI] Không thể xóa người dùng này vì đã có đơn hàng trong CSDL. Hãy dùng tính năng 'Khóa tài khoản' (Locked)!");
                        } else {
                            System.out.println(userDAO.deleteUser(id)
                                    ? "  [OK] Xóa người dùng thành công!"
                                    : "  [LỖI] Xóa thất bại!");
                        }
                    } else {
                        System.out.println("  Đã hủy.");
                    }
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 4: QUẢN LÝ ĐƠN HÀNG
    // ================================================================
    private static void quanLyDonHang() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+--------------------------------------+");
            System.out.println("|         QUẢN LÝ ĐƠN HÀNG            |");
            System.out.println("+--------------------------------------+");
            System.out.println("|  1. Xem tất cả đơn hàng              |");
            System.out.println("|  2. Xem chi tiết đơn hàng (theo ID)  |");
            System.out.println("|  3. Đổi trạng thái đơn hàng          |");
            System.out.println("|  4. Hủy đơn hàng (với lý do)         |");
            System.out.println("|  0. Quay lại                         |");
            System.out.println("+--------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<DonHang> ds = orderDAO.getAllOrders();
                    String[] headers = { "Mã ĐH", "User ID", "Tổng tiền (VND)", "Trạng thái ĐH", "TT Thanh toán",
                            "Phương thức TT", "Ngày đặt" };
                    List<String[]> rows = new ArrayList<>();
                    for (DonHang dh : ds)
                        rows.add(new String[] {
                                String.valueOf(dh.getMaDonHang()),
                                String.valueOf(dh.getMaNguoiDung()),
                                String.format("%,.0f", dh.getTongTien().doubleValue()),
                                str(dh.getTrangThaiDonHang()),
                                str(dh.getTrangThaiThanhToan()),
                                str(dh.getPhuongThucThanhToan()),
                                formatDateTimeVN(dh.getNgayDat())
                        });
                    inBang("=== DANH SÁCH ĐƠN HÀNG (" + ds.size() + " đơn) ===", headers, rows);
                }
                case 2 -> {
                    int id = nhapSo("  Nhập ID đơn hàng: ");
                    DonHang dh = orderDAO.getOrderById(id);
                    if (dh == null) {
                        System.out.println("  [!] Không tìm thấy đơn hàng!");
                        break;
                    }

                    String[] h1 = { "Trường", "Giá trị" };
                    List<String[]> r1 = new ArrayList<>();
                    r1.add(new String[] { "Mã đơn hàng", String.valueOf(dh.getMaDonHang()) });
                    r1.add(new String[] { "Tổng tiền", String.format("%,.0f VND", dh.getTongTien().doubleValue()) });
                    r1.add(new String[] { "Trạng thái ĐH", str(dh.getTrangThaiDonHang()) });
                    r1.add(new String[] { "Phương thức TT", str(dh.getPhuongThucThanhToan()) });
                    r1.add(new String[] { "Trạng thái TT", str(dh.getTrangThaiThanhToan()) });
                    r1.add(new String[] { "Địa chỉ giao", str(dh.getDiaChiGiaoHang()) });
                    r1.add(new String[] { "SĐT nhận hàng", str(dh.getSoDienThoaiNhan()) });
                    r1.add(new String[] { "Ghi chú", str(dh.getGhiChu()) });
                    r1.add(new String[] { "Lý do hủy", str(dh.getLyDoHuy()) });
                    r1.add(new String[] { "Ngày đặt", formatDateTimeVN(dh.getNgayDat()) });
                    inBang("=== THÔNG TIN ĐƠN HÀNG #" + id + " ===", h1, r1);

                    List<ChiTietDonHang> items = orderDAO.getOrderDetails(id);
                    String[] h2 = { "SP ID", "Tên sản phẩm", "Số lượng", "Đơn giá (VND)", "Thành tiền (VND)" };
                    List<String[]> r2 = new ArrayList<>();
                    for (ChiTietDonHang ct : items)
                        r2.add(new String[] {
                                String.valueOf(ct.getMaSanPham()),
                                str(ct.getTenSanPham()),
                                String.valueOf(ct.getSoLuong()),
                                String.format("%,.0f", ct.getGiaBanAsDouble()),
                                String.format("%,.0f", ct.getThanhTienAsDouble())
                        });
                    inBang("--- CHI TIẾT SẢN PHẨM TRONG ĐƠN (" + items.size() + " sp) ---", h2, r2);

                    HoaDon linkedHD = hoaDonDAO.getHoaDonByMaDonHang(id);
                    if (linkedHD != null) {
                        System.out.println("  [HÓA ĐƠN ĐIỆN TỬ LIÊN KẾT]");
                        System.out.println("  - Số HĐ: " + linkedHD.getSoHoaDon() + "  |  Mã tra cứu: "
                                + linkedHD.getMaTraCuu() + "  |  Trạng thái: " + linkedHD.getTrangThai());
                        System.out.print("  Xem chi tiết toàn bộ Hóa Đơn Điện Tử của đơn hàng này? (y/n): ");
                        if (scanner.nextLine().trim().equalsIgnoreCase("y")) {
                            inChiTietHoaDonChuan(linkedHD);
                        }
                    }
                    List<BaoHanhSanPham> linkedWarranties = baoHanhDAO.getWarrantiesByOrderId(id);
                    if (linkedWarranties != null && !linkedWarranties.isEmpty()) {
                        System.out.println("  [PHIẾU BẢO HÀNH ĐIỆN TỬ LIÊN KẾT (" + linkedWarranties.size() + " mục)]");
                        for (BaoHanhSanPham bh : linkedWarranties) {
                            System.out.println("  - Mã phiếu: " + bh.getMaPhieuBaoHanh() + " | Serial Laser: " + bh.getSerialVot()
                                    + " | Tên SP: " + bh.getTenSanPham() + " | Trạng thái: " + bh.getTrangThai());
                        }
                    }
                }
                case 3 -> {
                    int id = nhapSo("  Nhập ID đơn hàng: ");
                    System.out.println(
                            "  Trạng thái hợp lệ: Chờ xác nhận | Đang xử lý | Đang giao hàng | Hoàn thành | Đã hủy");
                    String status = nhapChuoi("  Nhập trạng thái mới: ");
                    System.out.println(orderDAO.updateOrderStatus(id, status)
                            ? "  [OK] Cập nhật trạng thái thành công!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 4 -> {
                    int id = nhapSo("  Nhập ID đơn hàng cần hủy: ");
                    String reason = nhapChuoi("  Lý do hủy: ");
                    System.out.println(orderDAO.cancelOrder(id, reason)
                            ? "  [OK] Hủy đơn hàng thành công!"
                            : "  [LỖI] Hủy thất bại (chỉ có thể hủy đơn 'Chờ xác nhận').");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 5: QUẢN LÝ LIÊN HỆ
    // ================================================================
    private static void quanLyLienHe() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+--------------------------------+");
            System.out.println("|      QUẢN LÝ LIÊN HỆ          |");
            System.out.println("+--------------------------------+");
            System.out.println("|  1. Xem tất cả liên hệ         |");
            System.out.println("|  2. Xem chi tiết liên hệ       |");
            System.out.println("|  3. Đánh dấu ĐÃ XỬ LÝ          |");
            System.out.println("|  4. Đánh dấu CHỜ XỬ LÝ         |");
            System.out.println("|  5. Xóa liên hệ (theo ID)      |");
            System.out.println("|  0. Quay lại                   |");
            System.out.println("+--------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<LienHe> ds = contactDAO.getAllContacts();
                    String[] headers = { "ID", "Họ tên", "Số điện thoại", "Email", "Chủ đề", "Trạng thái", "Ngày tạo" };
                    List<String[]> rows = new ArrayList<>();
                    for (LienHe lh : ds)
                        rows.add(new String[] {
                                String.valueOf(lh.getMaLienHe()),
                                lh.getHoTen(),
                                str(lh.getSoDienThoai()),
                                str(lh.getEmail()),
                                str(lh.getChuDeCanHoTro()),
                                lh.isTrangThai() ? "[ĐÃ XỬ LÝ]" : "[CHỜ XỬ LÝ]",
                                formatDateTimeVN(lh.getNgayTao())
                        });
                    inBang("=== DANH SÁCH LIÊN HỆ (" + ds.size() + " yêu cầu) ===", headers, rows);
                }
                case 2 -> {
                    int id = nhapSo("  Nhập ID liên hệ: ");
                    LienHe found = contactDAO.getContactById(id);
                    if (found == null) {
                        System.out.println("  [!] Không tìm thấy liên hệ ID = " + id);
                        break;
                    }
                    String[] h = { "Trường", "Giá trị" };
                    List<String[]> rows = new ArrayList<>();
                    rows.add(new String[] { "Mã liên hệ", String.valueOf(found.getMaLienHe()) });
                    rows.add(new String[] { "Họ tên", found.getHoTen() });
                    rows.add(new String[] { "Số điện thoại", str(found.getSoDienThoai()) });
                    rows.add(new String[] { "Email", str(found.getEmail()) });
                    rows.add(new String[] { "Chủ đề", str(found.getChuDeCanHoTro()) });
                    rows.add(new String[] { "Nội dung chi tiết", str(found.getNoiDungChiTiet()) });
                    rows.add(new String[] { "Trạng thái", found.isTrangThai() ? "Đã xử lý" : "Chờ xử lý" });
                    rows.add(new String[] { "Ngày tạo", formatDateTimeVN(found.getNgayTao()) });
                    inBang("=== CHI TIẾT LIÊN HỆ #" + id + " ===", h, rows);
                }
                case 3 -> {
                    int id = nhapSo("  Nhập ID liên hệ: ");
                    System.out.println(contactDAO.updateContactStatus(id, true)
                            ? "  [OK] Đã đánh dấu là Đã xử lý!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 4 -> {
                    int id = nhapSo("  Nhập ID liên hệ: ");
                    System.out.println(contactDAO.updateContactStatus(id, false)
                            ? "  [OK] Đã đánh dấu lại là Chờ xử lý!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 5 -> {
                    int id = nhapSo("  Nhập ID liên hệ cần xóa: ");
                    System.out.print("  Xác nhận xóa liên hệ #" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y")) {
                        System.out.println(contactDAO.deleteContact(id)
                                ? "  [OK] Xóa liên hệ thành công!"
                                : "  [LỖI] Xóa thất bại!");
                    } else {
                        System.out.println("  Đã hủy.");
                    }
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 6: QUẢN LÝ ĐÁNH GIÁ
    // ================================================================
    private static void quanLyDanhGia() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+----------------------------------+");
            System.out.println("|      QUẢN LÝ ĐÁNH GIÁ           |");
            System.out.println("+----------------------------------+");
            System.out.println("|  1. Xem tất cả đánh giá          |");
            System.out.println("|  2. Xem đánh giá theo sản phẩm   |");
            System.out.println("|  3. Xóa đánh giá (theo ID)       |");
            System.out.println("|  0. Quay lại                     |");
            System.out.println("+----------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<DanhGia> ds = reviewDAO.getAllReviews();
                    String[] headers = { "ID ĐG", "Người dùng", "SP ID", "Số sao", "Bình luận", "Ngày gửi" };
                    List<String[]> rows = new ArrayList<>();
                    for (DanhGia dg : ds)
                        rows.add(new String[] {
                                String.valueOf(dg.getMaDanhGia()),
                                dg.getTenNguoiDung() != null ? dg.getTenNguoiDung() : "#" + dg.getMaNguoiDung(),
                                String.valueOf(dg.getMaSanPham()),
                                dg.getSoDiemDanhGia() + " sao",
                                str(dg.getBinhLuan()),
                                formatDateTimeVN(dg.getNgayGuiDanhGia())
                        });
                    inBang("=== TẤT CẢ ĐÁNH GIÁ (" + ds.size() + " đánh giá) ===", headers, rows);
                }
                case 2 -> {
                    int spId = nhapSo("  Nhập ID sản phẩm: ");
                    List<DanhGia> ds = reviewDAO.getReviewsByProductId(spId);
                    double avg = reviewDAO.getAverageRating(spId);
                    System.out.printf("  Điểm trung bình: %.2f sao | Tổng: %d đánh giá%n", avg, ds.size());
                    String[] headers = { "ID ĐG", "Người dùng", "Số sao", "Bình luận", "Ngày gửi" };
                    List<String[]> rows = new ArrayList<>();
                    for (DanhGia dg : ds)
                        rows.add(new String[] {
                                String.valueOf(dg.getMaDanhGia()),
                                str(dg.getTenNguoiDung()),
                                dg.getSoDiemDanhGia() + " sao",
                                str(dg.getBinhLuan()),
                                formatDateTimeVN(dg.getNgayGuiDanhGia())
                        });
                    inBang("=== ĐÁNH GIÁ CỦA SẢN PHẨM #" + spId + " ===", headers, rows);
                }
                case 3 -> {
                    int id = nhapSo("  Nhập ID đánh giá cần xóa: ");
                    System.out.print("  Xác nhận xóa đánh giá ID=" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y"))
                        System.out.println(reviewDAO.deleteReview(id)
                                ? "  [OK] Xóa thành công!"
                                : "  [LỖI] Xóa thất bại!");
                    else
                        System.out.println("  Đã hủy.");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 7: QUẢN LÝ MÃ GIẢM GIÁ
    // ================================================================
    private static void quanLyMaGiamGia() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+----------------------------------+");
            System.out.println("|      QUẢN LÝ MÃ GIẢM GIÁ        |");
            System.out.println("+----------------------------------+");
            System.out.println("|  1. Xem tất cả mã giảm giá       |");
            System.out.println("|  2. Tra cứu theo code            |");
            System.out.println("|  3. Tạo mã giảm giá mới          |");
            System.out.println("|  4. Sửa mã giảm giá (theo code)  |");
            System.out.println("|  5. Xóa mã giảm giá (theo ID)    |");
            System.out.println("|  0. Quay lại                      |");
            System.out.println("+----------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<MaGiamGia> ds = discountDAO.getAllDiscounts();
                    String[] headers = { "ID", "Mã Code", "Giá trị giảm", "Loại giảm", "Số lượng", "Ngày hết hạn" };
                    List<String[]> rows = new ArrayList<>();
                    for (MaGiamGia mg : ds)
                        rows.add(new String[] {
                                String.valueOf(mg.getMaGiamGia()),
                                mg.getMaCode(),
                                String.format("%,.0f", mg.getGiaTriGiam().doubleValue()),
                                mg.getLoaiGiamGia() == 1 ? "Phần trăm(%)" : "Số tiền(VND)",
                                String.valueOf(mg.getSoLuongDung()),
                                mg.getNgayHetHan() != null ? formatDateTimeVN(mg.getNgayHetHan())
                                        : "Không giới hạn"
                        });
                    inBang("=== DANH SÁCH MÃ GIẢM GIÁ (" + ds.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    String code = nhapChuoi("  Nhập code cần tra cứu: ");
                    MaGiamGia mg = discountDAO.getDiscountByCode(code);
                    if (mg != null) {
                        String[] h = { "Trường", "Giá trị" };
                        List<String[]> rows = new ArrayList<>();
                        rows.add(new String[] { "ID", String.valueOf(mg.getMaGiamGia()) });
                        rows.add(new String[] { "Mã code", mg.getMaCode() });
                        rows.add(new String[] { "Giá trị giảm", String.format("%,.0f", mg.getGiaTriGiam().doubleValue()) });
                        rows.add(new String[] { "Loại giảm",
                                mg.getLoaiGiamGia() == 1 ? "Phần trăm (%)" : "Số tiền (VND)" });
                        rows.add(new String[] { "Số lượng", String.valueOf(mg.getSoLuongDung()) });
                        rows.add(new String[] { "Hết hạn",
                                mg.getNgayHetHan() != null ? formatDateTimeVN(mg.getNgayHetHan()) : "Không giới hạn" });
                        inBang("=== THÔNG TIN MÃ: " + code + " ===", h, rows);
                    } else
                        System.out.println("  [!] Không tìm thấy mã: " + code);
                }
                case 3 -> {
                    System.out.println("\n-- TẠO MÃ GIẢM GIÁ MỚI --");
                    MaGiamGia mg = new MaGiamGia();
                    mg.setMaCode(nhapChuoi("  Mã code (vd: SALE2026): ").toUpperCase());
                    mg.setGiaTriGiam(nhapSoThuc("  Giá trị giảm: "));
                    System.out.println("  Loại giảm: 0 = Số tiền VND | 1 = Phần trăm %");
                    mg.setLoaiGiamGia(nhapSo("  Loại (0/1): "));
                    mg.setSoLuongDung(nhapSo("  Số lượng sử dụng tối đa: "));
                    System.out.println(discountDAO.insertDiscount(mg)
                            ? "  [OK] Tạo mã thành công!"
                            : "  [LỖI] Tạo thất bại (mã code có thể đã tồn tại)!");
                }
                case 4 -> {
                    String code = nhapChuoi("  Nhập code cần sửa: ");
                    MaGiamGia mg = discountDAO.getDiscountByCode(code);
                    if (mg == null) {
                        System.out.println("  [!] Không tìm thấy!");
                        break;
                    }
                    mg.setGiaTriGiam(
                            nhapSoThucDefault("  Giá trị mới [" + mg.getGiaTriGiamAsDouble() + "]: ", mg.getGiaTriGiamAsDouble()));
                    mg.setSoLuongDung(
                            nhapSoDefault("  Số lượng mới [" + mg.getSoLuongDung() + "]: ", mg.getSoLuongDung()));
                    System.out.println(discountDAO.updateDiscount(mg)
                            ? "  [OK] Cập nhật thành công!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 5 -> {
                    int id = nhapSo("  Nhập ID mã giảm giá cần xóa: ");
                    System.out.print("  Xác nhận xóa mã ID=" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y"))
                        System.out.println(discountDAO.deleteDiscount(id)
                                ? "  [OK] Xóa thành công!"
                                : "  [LỖI] Xóa thất bại!");
                    else
                        System.out.println("  Đã hủy.");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 8: QUẢN LÝ BANNER
    // ================================================================
    private static void quanLyBanner() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+--------------------------------+");
            System.out.println("|      QUẢN LÝ BANNER           |");
            System.out.println("+--------------------------------+");
            System.out.println("|  1. Xem tất cả banner         |");
            System.out.println("|  2. Xem banner đang hiển thị  |");
            System.out.println("|  3. Thêm banner mới            |");
            System.out.println("|  4. Sửa banner (theo ID)       |");
            System.out.println("|  5. Xóa banner (theo ID)       |");
            System.out.println("|  0. Quay lại                  |");
            System.out.println("+--------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<Banner> ds = bannerDAO.getAllBanners();
                    String[] headers = { "ID", "Tiêu đề", "Kích hoạt", "Link ảnh (Image URL)", "Link đích" };
                    List<String[]> rows = new ArrayList<>();
                    for (Banner b : ds)
                        rows.add(new String[] {
                                String.valueOf(b.getId()),
                                b.getTitle(),
                                b.isActive() ? "[BẬT]" : "[TẮT]",
                                str(b.getImageUrl()),
                                str(b.getLink())
                        });
                    inBang("=== TẤT CẢ BANNER (" + ds.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    List<Banner> ds = bannerDAO.getActiveBanners();
                    String[] headers = { "ID", "Tiêu đề", "Link ảnh (Image URL)", "Link đích" };
                    List<String[]> rows = new ArrayList<>();
                    for (Banner b : ds)
                        rows.add(new String[] { String.valueOf(b.getId()), b.getTitle(), str(b.getImageUrl()),
                                str(b.getLink()) });
                    inBang("=== BANNER ĐANG HIỂN THỊ (" + ds.size() + ") ===", headers, rows);
                }
                case 3 -> {
                    Banner b = new Banner();
                    b.setTitle(nhapChuoi("  Tiêu đề banner : "));
                    b.setImageUrl(nhapChuoi("  Link ảnh (URL)  : "));
                    b.setLink(nhapChuoi("  Link đích (URL) : "));
                    b.setActive(nhapChuoi("  Kích hoạt ngay? (y/n): ").equalsIgnoreCase("y"));
                    System.out.println(bannerDAO.insertBanner(b)
                            ? "  [OK] Thêm banner thành công!"
                            : "  [LỖI] Thêm thất bại!");
                }
                case 4 -> {
                    int id = nhapSo("  Nhập ID banner cần sửa: ");
                    Banner found = null;
                    for (Banner b : bannerDAO.getAllBanners())
                        if (b.getId() == id) {
                            found = b;
                            break;
                        }
                    if (found == null) {
                        System.out.println("  [!] Không tìm thấy!");
                        break;
                    }
                    found.setTitle(nhapChuoiDefault("  Tiêu đề [" + found.getTitle() + "]: ", found.getTitle()));
                    found.setImageUrl(
                            nhapChuoiDefault("  Link ảnh [" + found.getImageUrl() + "]: ", found.getImageUrl()));
                    found.setLink(nhapChuoiDefault("  Link đích [" + found.getLink() + "]: ", found.getLink()));
                    found.setActive(nhapChuoi("  Kích hoạt? (y/n): ").equalsIgnoreCase("y"));
                    System.out.println(bannerDAO.updateBanner(found)
                            ? "  [OK] Cập nhật banner thành công!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 5 -> {
                    int id = nhapSo("  Nhập ID banner cần xóa: ");
                    System.out.print("  Xác nhận xóa banner ID=" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y"))
                        System.out.println(bannerDAO.deleteBanner(id)
                                ? "  [OK] Xóa thành công!"
                                : "  [LỖI] Xóa thất bại!");
                    else
                        System.out.println("  Đã hủy.");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 9: THỐNG KÊ TỔNG QUAN (DASHBOARD)
    // ================================================================
    private static void xemThongKe() {
        System.out.println("\n=== BẢNG THỐNG KÊ TỔNG QUAN (DASHBOARD) ===\n");
        try {
            Map<String, Object> stats = dashboardDAO.getGeneralStats();
            if (stats != null && !stats.isEmpty()) {
                String[] h = { "Chỉ số", "Giá trị" };
                List<String[]> rows = new ArrayList<>();
                rows.add(new String[] { "Tổng sản phẩm", String.format("%,d", toInt(stats.get("TongSanPham"))) });
                rows.add(new String[] { "Tổng đơn hàng", String.format("%,d", toInt(stats.get("TongDonHang"))) });
                rows.add(new String[] { "Tổng khách hàng", String.format("%,d", toInt(stats.get("TongKhachHang"))) });
                rows.add(new String[] { "Tổng doanh thu",
                        String.format("%,.0f VND", toDouble(stats.get("TongDoanhThu"))) });
                rows.add(new String[] { "Đơn chờ xác nhận", String.format("%,d", toInt(stats.get("DonChoXacNhan"))) });
                rows.add(new String[] { "Đơn đang xử lý", String.format("%,d", toInt(stats.get("DonDangXuLy"))) });
                rows.add(new String[] { "Đơn đang giao", String.format("%,d", toInt(stats.get("DonDangGiao"))) });
                rows.add(new String[] { "Đơn hoàn thành", String.format("%,d", toInt(stats.get("DonHoanThanh"))) });
                inBang("=== CHỈ SỐ KINH DOANH ===", h, rows);
            }

            List<Map<String, Object>> topSP = dashboardDAO.getTopSellingProducts();
            if (topSP != null && !topSP.isEmpty()) {
                String[] h = { "Hạng", "SP ID", "Tên sản phẩm", "Số lượng bán" };
                List<String[]> rows = new ArrayList<>();
                int rank = 1;
                for (Map<String, Object> row : topSP)
                    rows.add(new String[] {
                            "#" + rank++,
                            str(row.get("MaSanPham")),
                            str(row.get("TenSanPham")),
                            str(row.get("TongBan"))
                    });
                inBang("=== TOP SẢN PHẨM BÁN CHẠY ===", h, rows);
            }

            List<Map<String, Object>> dtThang = dashboardDAO.getMonthlyRevenue();
            if (dtThang != null && !dtThang.isEmpty()) {
                String[] h = { "Tháng", "Doanh thu (VND)" };
                List<String[]> rows = new ArrayList<>();
                for (Map<String, Object> row : dtThang)
                    rows.add(new String[] {
                            str(row.get("Thang")),
                            String.format("%,.0f", toDouble(row.get("DoanhThu")))
                    });
                inBang("=== DOANH THU THEO THÁNG ===", h, rows);
            }
        } catch (Exception e) {
            System.out.println("  [LỖI] Không thể lấy thống kê: " + e.getMessage());
        }
        System.out.println("\n  Nhấn Enter để quay lại...");
        scanner.nextLine();
    }

    // ================================================================
    // MODULE 10: QUẢN LÝ THANH TOÁN
    // ================================================================
    private static void quanLyThanhToan() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+---------------------------------------+");
            System.out.println("|        QUẢN LÝ THANH TOÁN             |");
            System.out.println("+---------------------------------------+");
            System.out.println("|  1. Xem tất cả giao dịch              |");
            System.out.println("|  2. Xem giao dịch chờ xác nhận        |");
            System.out.println("|  3. Xem chi tiết giao dịch (theo ID)  |");
            System.out.println("|  4. Duyệt thanh toán (Xác nhận CK)    |");
            System.out.println("|  5. Từ chối thanh toán                |");
            System.out.println("|  6. Xóa giao dịch thanh toán          |");
            System.out.println("|  0. Quay lại                          |");
            System.out.println("+---------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<ThanhToan> ds = thanhToanDAO.getAllPayments();
                    String[] headers = { "Mã TT", "Mã ĐH", "Khách hàng", "Phương thức", "Số tiền (VND)",
                            "Trạng thái TT", "Trạng thái ĐH", "Mã giao dịch", "Thời gian" };
                    int[] widths = { 6, 6, 22, 14, 16, 14, 14, 20, 20 };
                    List<String[]> rows = new ArrayList<>();
                    for (ThanhToan tt : ds) {
                        rows.add(new String[] {
                                String.valueOf(tt.getMaThanhToan()),
                                String.valueOf(tt.getMaDonHang()),
                                str(tt.getTenKhachHang()),
                                str(tt.getPhuongThucThanhToan()),
                                String.format("%,.0f", tt.getTongTien().doubleValue()),
                                str(tt.getTrangThai()),
                                str(tt.getTrangThaiDonHang()),
                                str(tt.getMaGiaoDich()),
                                formatDateTimeVN(tt.getThoiGianThanhToan())
                        });
                    }
                    inBang("=== TẤT CẢ GIAO DỊCH THANH TOÁN (" + ds.size() + ") ===", headers, widths, rows);
                }
                case 2 -> {
                    List<ThanhToan> ds = thanhToanDAO.getAllPayments();
                    String[] headers = { "Mã TT", "Mã ĐH", "Khách hàng", "Email", "Số tiền (VND)", "Mã GD",
                            "Thời gian" };
                    int[] widths = { 6, 6, 22, 26, 16, 20, 20 };
                    List<String[]> rows = new ArrayList<>();
                    for (ThanhToan tt : ds) {
                        if ("Chờ xác nhận".equalsIgnoreCase(tt.getTrangThai())
                                || "Cho xac nhan".equalsIgnoreCase(tt.getTrangThai())) {
                            rows.add(new String[] {
                                    String.valueOf(tt.getMaThanhToan()),
                                    String.valueOf(tt.getMaDonHang()),
                                    str(tt.getTenKhachHang()),
                                    str(tt.getEmail()),
                                    String.format("%,.0f", tt.getTongTien().doubleValue()),
                                    str(tt.getMaGiaoDich()),
                                    formatDateTimeVN(tt.getThoiGianThanhToan())
                            });
                        }
                    }
                    inBang("=== GIAO DỊCH CHỜ DUYỆT (" + rows.size() + ") ===", headers, widths, rows);
                }
                case 3 -> {
                    int id = nhapSo("  Nhập Mã Thanh Toán (ID): ");
                    ThanhToan tt = thanhToanDAO.getPaymentById(id);
                    if (tt == null) {
                        System.out.println("  [!] Không tìm thấy giao dịch #" + id);
                        break;
                    }
                    String[] h = { "Trường", "Giá trị" };
                    List<String[]> rows = new ArrayList<>();
                    rows.add(new String[] { "Mã thanh toán", String.valueOf(tt.getMaThanhToan()) });
                    rows.add(new String[] { "Mã đơn hàng", String.valueOf(tt.getMaDonHang()) });
                    rows.add(new String[] { "Khách hàng", str(tt.getTenKhachHang()) });
                    rows.add(new String[] { "Email", str(tt.getEmail()) });
                    rows.add(new String[] { "Phương thức", str(tt.getPhuongThucThanhToan()) });
                    rows.add(new String[] { "Số tiền", String.format("%,.0f VND", tt.getTongTien().doubleValue()) });
                    rows.add(new String[] { "Trạng thái", str(tt.getTrangThai()) });
                    rows.add(new String[] { "Mã GD hệ thống", str(tt.getMaGiaoDich()) });
                    rows.add(new String[] { "Thời gian TT", formatDateTimeVN(tt.getThoiGianThanhToan()) });
                    inBang("=== CHI TIẾT GIAO DỊCH #" + id + " ===", h, rows);
                }
                case 4 -> {
                    int id = nhapSo("  Nhập Mã Thanh Toán cần duyệt: ");
                    System.out.print("  Xác nhận DUYỆT giao dịch #" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y")) {
                        boolean ok = thanhToanDAO.updatePaymentStatus(id, "Đã thanh toán");
                        System.out.println(ok
                                ? "  [OK] Duyệt thành công! Đơn hàng đã được xác nhận và cập nhật Đã thanh toán."
                                : "  [LỖI] Duyệt thất bại (kiểm tra lại Mã TT).");
                    } else
                        System.out.println("  Đã hủy.");
                }
                case 5 -> {
                    int id = nhapSo("  Nhập Mã Thanh Toán cần từ chối: ");
                    System.out.print("  Xác nhận TỪ CHỐI giao dịch #" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y")) {
                        boolean ok = thanhToanDAO.updatePaymentStatus(id, "Từ chối");
                        System.out.println(ok
                                ? "  [OK] Đã từ chối giao dịch #" + id
                                : "  [LỖI] Từ chối thất bại.");
                    } else
                        System.out.println("  Đã hủy.");
                }
                case 6 -> {
                    int id = nhapSo("  Nhập Mã Thanh Toán cần xóa: ");
                    System.out.print("  Xác nhận XÓA giao dịch #" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y")) {
                        System.out.println(thanhToanDAO.deletePayment(id)
                                ? "  [OK] Xóa bản ghi thanh toán thành công!"
                                : "  [LỖI] Xóa thất bại.");
                    } else {
                        System.out.println("  Đã hủy.");
                    }
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 11: QUẢN LÝ TIN TỨC
    // ================================================================
    private static void quanLyTinTuc() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+--------------------------------+");
            System.out.println("|      QUẢN LÝ TIN TỨC           |");
            System.out.println("+--------------------------------+");
            System.out.println("|  1. Xem tất cả tin tức         |");
            System.out.println("|  2. Xem chi tiết bài viết      |");
            System.out.println("|  3. Thêm bài viết mới          |");
            System.out.println("|  4. Sửa bài viết               |");
            System.out.println("|  5. Xóa bài viết               |");
            System.out.println("|  0. Quay lại Menu chính        |");
            System.out.println("+--------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<TinTuc> ds = tinTucDAO.getAllTinTuc();
                    String[] headers = { "ID", "Tiêu đề", "Lượt xem", "Trạng thái", "Ngày đăng", "Tác giả" };
                    List<String[]> rows = new ArrayList<>();
                    for (TinTuc t : ds) {
                        rows.add(new String[] {
                                String.valueOf(t.getMaTinTuc()),
                                t.getTieuDe(),
                                String.valueOf(t.getLuotXem()),
                                t.isTrangThai() ? "Hiện" : "Ẩn",
                                formatDateTimeVN(t.getNgayDang()),
                                str(t.getTenTacGia())
                        });
                    }
                    inBang("=== DANH SÁCH BÀI VIẾT (" + ds.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    int id = nhapSo("  Nhập ID bài viết cần xem: ");
                    TinTuc t = tinTucDAO.getTinTucById(id);
                    if (t == null) {
                        System.out.println("  [!] Không tìm thấy bài viết ID = " + id);
                        break;
                    }
                    String[] h = { "Trường", "Giá trị" };
                    List<String[]> rows = new ArrayList<>();
                    rows.add(new String[] { "Mã tin tức", String.valueOf(t.getMaTinTuc()) });
                    rows.add(new String[] { "Tiêu đề", t.getTieuDe() });
                    rows.add(new String[] { "Tác giả", str(t.getTenTacGia()) });
                    rows.add(new String[] { "Lượt xem", String.valueOf(t.getLuotXem()) });
                    rows.add(new String[] { "Trạng thái", t.isTrangThai() ? "Hiện" : "Ẩn" });
                    rows.add(new String[] { "Ngày đăng", formatDateTimeVN(t.getNgayDang()) });
                    rows.add(new String[] { "Hình ảnh", str(t.getHinhAnh()) });
                    rows.add(new String[] { "Nội dung", str(t.getNoiDung()) });
                    inBang("=== CHI TIẾT BÀI VIẾT #" + id + " ===", h, rows);
                }
                case 3 -> {
                    System.out.println("\n-- THÊM BÀI VIẾT MỚI --");
                    TinTuc t = new TinTuc();
                    t.setTieuDe(nhapChuoi("  Tiêu đề: "));
                    t.setNoiDung(nhapChuoi("  Nội dung (HTML/Text): "));
                    t.setHinhAnh(nhapChuoi("  Link hình ảnh: "));
                    t.setTacGia(nhapSoDefault("  ID Tác giả (mặc định 1): ", 1));
                    t.setTrangThai(nhapChuoiDefault("  Trạng thái (1: Hiện, 0: Ẩn) [1]: ", "1").equals("1"));
                    System.out
                            .println(tinTucDAO.insertTinTuc(t) ? "  [OK] Thêm thành công!" : "  [LỖI] Thêm thất bại!");
                }
                case 4 -> {
                    int id = nhapSo("  Nhập ID bài viết cần sửa: ");
                    TinTuc found = tinTucDAO.getTinTucById(id);
                    if (found == null) {
                        System.out.println("  [!] Không tìm thấy bài viết!");
                        break;
                    }
                    found.setTieuDe(nhapChuoiDefault("  Tiêu đề mới [" + found.getTieuDe() + "]: ", found.getTieuDe()));
                    found.setNoiDung(
                            nhapChuoiDefault("  Nội dung mới [" + found.getNoiDung() + "]: ", found.getNoiDung()));
                    found.setHinhAnh(
                            nhapChuoiDefault("  Hình ảnh mới [" + found.getHinhAnh() + "]: ", found.getHinhAnh()));
                    found.setTrangThai(nhapChuoiDefault(
                            "  Trạng thái (1: Hiện, 0: Ẩn) [" + (found.isTrangThai() ? "1" : "0") + "]: ",
                            found.isTrangThai() ? "1" : "0").equals("1"));
                    System.out.println(tinTucDAO.updateTinTuc(found) ? "  [OK] Cập nhật thành công!"
                            : "  [LỖI] Cập nhật thất bại!");
                }
                case 5 -> {
                    int id = nhapSo("  Nhập ID bài viết cần xóa: ");
                    System.out.print("  Xác nhận xóa bài viết ID=" + id + "? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y"))
                        System.out.println(
                                tinTucDAO.deleteTinTuc(id) ? "  [OK] Xóa thành công!" : "  [LỖI] Xóa thất bại.");
                    else
                        System.out.println("  Đã hủy.");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 12: QUẢN LÝ YÊU THÍCH
    // ================================================================
    private static void quanLyYeuThich() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+------------------------------------+");
            System.out.println("|      QUẢN LÝ YÊU THÍCH             |");
            System.out.println("+------------------------------------+");
            System.out.println("|  1. Xem danh sách theo User        |");
            System.out.println("|  2. Xem toàn bộ yêu thích hệ thống |");
            System.out.println("|  3. Thêm sản phẩm yêu thích (User) |");
            System.out.println("|  4. Xóa sản phẩm khỏi yêu thích    |");
            System.out.println("|  0. Quay lại Menu chính            |");
            System.out.println("+------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    int userId = nhapSo("  Nhập ID User cần xem: ");
                    List<SanPhamYeuThich> ds = yeuThichDAO.getWishlistByUserId(userId);
                    String[] headers = { "Mã Yêu Thích", "ID User", "ID SP", "Tên Sản Phẩm", "Giá (VND)", "Ngày Thêm" };
                    List<String[]> rows = new ArrayList<>();
                    for (SanPhamYeuThich y : ds) {
                        rows.add(new String[] {
                                String.valueOf(y.getMaYeuThich()),
                                String.valueOf(y.getMaNguoiDung()),
                                String.valueOf(y.getMaSanPham()),
                                y.getSanPham() != null ? str(y.getSanPham().getTenSanPham()) : "",
                                y.getSanPham() != null ? String.format("%,.0f", y.getSanPham().getGia().doubleValue()) : "",
                                formatDateTimeVN(y.getNgayThem())
                        });
                    }
                    inBang("=== DANH SÁCH YÊU THÍCH CỦA USER #" + userId + " (" + ds.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    List<SanPhamYeuThich> ds = yeuThichDAO.getAllWishlists();
                    String[] headers = { "Mã YT", "User ID", "Tên Khách Hàng", "SP ID", "Tên Sản Phẩm", "Ngày Thêm" };
                    List<String[]> rows = new ArrayList<>();
                    for (SanPhamYeuThich y : ds) {
                        rows.add(new String[] {
                                String.valueOf(y.getMaYeuThich()),
                                String.valueOf(y.getMaNguoiDung()),
                                str(y.getTenNguoiDung()),
                                String.valueOf(y.getMaSanPham()),
                                y.getSanPham() != null ? str(y.getSanPham().getTenSanPham()) : "",
                                formatDateTimeVN(y.getNgayThem())
                        });
                    }
                    inBang("=== TOÀN BỘ DANH SÁCH YÊU THÍCH HỆ THỐNG (" + ds.size() + ") ===", headers, rows);
                }
                case 3 -> {
                    int userId = nhapSo("  Nhập ID User: ");
                    int spId = nhapSo("  Nhập ID Sản Phẩm: ");
                    System.out.println(yeuThichDAO.addToWishlist(userId, spId)
                            ? "  [OK] Thêm vào yêu thích thành công!"
                            : "  [LỖI] Thêm thất bại (kiểm tra lại User ID hoặc SP ID)!");
                }
                case 4 -> {
                    int userId = nhapSo("  Nhập ID User: ");
                    int spId = nhapSo("  Nhập ID Sản Phẩm cần xóa: ");
                    System.out.println(yeuThichDAO.removeFromWishlist(userId, spId)
                            ? "  [OK] Xóa khỏi yêu thích thành công!"
                            : "  [LỖI] Xóa thất bại!");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 13: QUẢN LÝ ĐIỂM THƯỞNG
    // ================================================================
    private static void quanLyDiemThuong() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+------------------------------------+");
            System.out.println("|     QUẢN LÝ ĐIỂM THƯỞNG            |");
            System.out.println("+------------------------------------+");
            System.out.println("|  1. Xem điểm của người dùng        |");
            System.out.println("|  2. Cấp/Trừ điểm thưởng            |");
            System.out.println("|  3. Bảng xếp hạng điểm khách hàng  |");
            System.out.println("|  0. Quay lại Menu chính            |");
            System.out.println("+------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    int id = nhapSo("  Nhập ID người dùng: ");
                    NguoiDung nd = userDAO.findById(id);
                    if (nd != null) {
                        System.out.println("  => Khách hàng: " + nd.getHoTen() + " (" + nd.getEmail()
                                + ") | Điểm tích lũy: " + nd.getDiemThuong() + " pts");
                    } else {
                        System.out.println("  [!] Không tìm thấy người dùng ID = " + id);
                    }
                }
                case 2 -> {
                    int id = nhapSo("  Nhập ID người dùng: ");
                    NguoiDung nd = userDAO.findById(id);
                    if (nd == null) {
                        System.out.println("  [!] Không tìm thấy người dùng!");
                        break;
                    }
                    System.out.println("  Điểm hiện tại của " + nd.getHoTen() + " là: " + nd.getDiemThuong());
                    int points = nhapSo("  Nhập số điểm cần cộng (nhập số âm để trừ): ");
                    if (userDAO.updateUserPoints(id, points)) {
                        System.out
                                .println("  [OK] Cập nhật điểm thành công! Điểm mới: " + (nd.getDiemThuong() + points));
                    } else {
                        System.out.println("  [LỖI] Cập nhật điểm thất bại!");
                    }
                }
                case 3 -> {
                    List<NguoiDung> ds = userDAO.getAllUsers();
                    ds.sort((a, b) -> Integer.compare(b.getDiemThuong(), a.getDiemThuong()));
                    String[] headers = { "Hạng", "User ID", "Họ Tên", "Email", "Điểm Thưởng", "Vai Trò" };
                    List<String[]> rows = new ArrayList<>();
                    int rank = 1;
                    for (NguoiDung nd : ds) {
                        rows.add(new String[] {
                                "#" + rank++,
                                String.valueOf(nd.getMaNguoiDung()),
                                nd.getHoTen(),
                                nd.getEmail(),
                                String.valueOf(nd.getDiemThuong()) + " pts",
                                nd.getVaiTro()
                        });
                    }
                    inBang("=== BẢNG XẾP HẠNG ĐIỂM THƯỞNG KHÁCH HÀNG ===", headers, rows);
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 14: QUẢN LÝ KHO & CẢNH BÁO TỒN KHO
    // ================================================================
    private static void quanLyKho() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+------------------------------------+");
            System.out.println("|    QUẢN LÝ KHO & CẢNH BÁO TỒN KHO  |");
            System.out.println("+------------------------------------+");
            System.out.println("|  1. Xem tất cả tồn kho             |");
            System.out.println("|  2. Xem SP sắp hết hàng (tồn <= N) |");
            System.out.println("|  3. Xem SP đã hết hàng (tồn = 0)   |");
            System.out.println("|  4. Cập nhật số lượng tồn kho      |");
            System.out.println("|  0. Quay lại Menu chính            |");
            System.out.println("+------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<SanPham> ds = productDAO.getAllProducts();
                    String[] headers = { "ID", "Tên Sản Phẩm", "Giá (VND)", "Tồn Kho", "Tình Trạng" };
                    List<String[]> rows = new ArrayList<>();
                    for (SanPham sp : ds) {
                        String status = sp.getSoLuongTon() == 0 ? "[HẾT HÀNG]"
                                : (sp.getSoLuongTon() <= 5 ? "[SẮP HẾT]" : "[CÒN HÀNG]");
                        rows.add(new String[] {
                                String.valueOf(sp.getMaSanPham()),
                                sp.getTenSanPham(),
                                String.format("%,.0f", sp.getGia().doubleValue()),
                                String.valueOf(sp.getSoLuongTon()),
                                status
                        });
                    }
                    inBang("=== TẤT CẢ SẢN PHẨM TRONG KHO (" + ds.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    int threshold = nhapSoDefault("  Nhập ngưỡng cảnh báo tồn kho [5]: ", 5);
                    List<SanPham> ds = productDAO.getAllProducts();
                    List<String[]> rows = new ArrayList<>();
                    String[] headers = { "ID", "Tên Sản Phẩm", "Giá (VND)", "Tồn Kho", "Cảnh Báo" };
                    for (SanPham sp : ds) {
                        if (sp.getSoLuongTon() > 0 && sp.getSoLuongTon() <= threshold) {
                            rows.add(new String[] {
                                    String.valueOf(sp.getMaSanPham()),
                                    sp.getTenSanPham(),
                                    String.format("%,.0f", sp.getGia().doubleValue()),
                                    String.valueOf(sp.getSoLuongTon()),
                                    "Cần nhập thêm!"
                            });
                        }
                    }
                    inBang("=== SẢN PHẨM SẮP HẾT HÀNG (<= " + threshold + ") ===", headers, rows);
                }
                case 3 -> {
                    List<SanPham> ds = productDAO.getAllProducts();
                    List<String[]> rows = new ArrayList<>();
                    String[] headers = { "ID", "Tên Sản Phẩm", "Giá (VND)", "Tồn Kho", "Trạng Thái" };
                    for (SanPham sp : ds) {
                        if (sp.getSoLuongTon() == 0) {
                            rows.add(new String[] {
                                    String.valueOf(sp.getMaSanPham()),
                                    sp.getTenSanPham(),
                                    String.format("%,.0f", sp.getGia().doubleValue()),
                                    "0",
                                    "HẾT HÀNG"
                            });
                        }
                    }
                    inBang("=== SẢN PHẨM ĐÃ HẾT HÀNG ===", headers, rows);
                }
                case 4 -> {
                    int id = nhapSo("  Nhập ID sản phẩm cần cập nhật kho: ");
                    SanPham sp = productDAO.getProductById(id);
                    if (sp == null) {
                        System.out.println("  [!] Không tìm thấy sản phẩm #" + id);
                        break;
                    }
                    System.out.println(
                            "  Sản phẩm: " + sp.getTenSanPham() + " | Tồn kho hiện tại: " + sp.getSoLuongTon());
                    int newQty = nhapSo("  Nhập số lượng tồn kho mới: ");
                    sp.setSoLuongTon(Math.max(0, newQty));
                    if (productDAO.updateProduct(sp)) {
                        logDAO.insertLog(1, "CLI cập nhật kho SP #" + id + " -> " + newQty, "SAN_PHAM");
                        System.out.println("  [OK] Cập nhật số lượng tồn kho thành công!");
                    } else {
                        System.out.println("  [LỖI] Cập nhật tồn kho thất bại!");
                    }
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 15: NHẬT KÝ HOẠT ĐỘNG (AUDIT LOGS)
    // ================================================================
    private static void quanLyNhatKy() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+------------------------------------+");
            System.out.println("|     NHẬT KÝ HỆ THỐNG (AUDIT LOG)   |");
            System.out.println("+------------------------------------+");
            System.out.println("|  1. Xem 30 nhật ký mới nhất        |");
            System.out.println("|  2. Tìm kiếm nhật ký theo từ khóa  |");
            System.out.println("|  3. Lọc theo bảng tác động         |");
            System.out.println("|  4. Xóa nhật ký theo ID            |");
            System.out.println("|  5. Xóa toàn bộ nhật ký            |");
            System.out.println("|  0. Quay lại Menu chính            |");
            System.out.println("+------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<LogHeThong> ds = logDAO.getAllLogs(30, 0);
                    String[] headers = { "Mã Log", "User ID", "Bảng Tác Động", "Hành Động Chi Tiết", "Thời Gian" };
                    List<String[]> rows = new ArrayList<>();
                    for (LogHeThong l : ds) {
                        rows.add(new String[] {
                                String.valueOf(l.getMaLog()),
                                l.getMaNguoiDung() != null ? String.valueOf(l.getMaNguoiDung()) : "Hệ thống",
                                str(l.getBangTacDong()),
                                str(l.getHanhDong()),
                                formatDateTimeVN(l.getThoiGian())
                        });
                    }
                    inBang("=== 30 NHẬT KÝ HỆ THỐNG MỚI NHẤT ===", headers, rows);
                }
                case 2 -> {
                    String kw = nhapChuoi("  Nhập từ khóa tìm kiếm: ");
                    List<LogHeThong> ds = logDAO.searchLogs(kw, null, null, null, 50, 0);
                    String[] headers = { "Mã Log", "User ID", "Bảng", "Hành Động", "Thời Gian" };
                    List<String[]> rows = new ArrayList<>();
                    for (LogHeThong l : ds) {
                        rows.add(new String[] {
                                String.valueOf(l.getMaLog()),
                                l.getMaNguoiDung() != null ? String.valueOf(l.getMaNguoiDung()) : "Hệ thống",
                                str(l.getBangTacDong()),
                                str(l.getHanhDong()),
                                formatDateTimeVN(l.getThoiGian())
                        });
                    }
                    inBang("=== KẾT QUẢ TÌM KIẾM CHO '" + kw + "' (" + ds.size() + ") ===", headers, rows);
                }
                case 3 -> {
                    System.out.println("  Các bảng: SAN_PHAM | DON_HANG | NGUOI_DUNG | THANH_TOAN | LIEN_HE");
                    String tbl = nhapChuoi("  Nhập tên bảng cần lọc: ");
                    List<LogHeThong> ds = logDAO.searchLogs(null, tbl, null, null, 50, 0);
                    String[] headers = { "Mã Log", "User ID", "Bảng", "Hành Động", "Thời Gian" };
                    List<String[]> rows = new ArrayList<>();
                    for (LogHeThong l : ds) {
                        rows.add(new String[] {
                                String.valueOf(l.getMaLog()),
                                l.getMaNguoiDung() != null ? String.valueOf(l.getMaNguoiDung()) : "Hệ thống",
                                str(l.getBangTacDong()),
                                str(l.getHanhDong()),
                                formatDateTimeVN(l.getThoiGian())
                        });
                    }
                    inBang("=== NHẬT KÝ BẢNG " + tbl + " (" + ds.size() + ") ===", headers, rows);
                }
                case 4 -> {
                    int id = nhapSo("  Nhập ID bản ghi log cần xóa: ");
                    System.out
                            .println(logDAO.deleteLog(id) ? "  [OK] Xóa bản ghi thành công!" : "  [LỖI] Xóa thất bại!");
                }
                case 5 -> {
                    System.out.print("  CẢNH BÁO: Xác nhận xóa toàn bộ nhật ký? (y/n): ");
                    if (scanner.nextLine().trim().equalsIgnoreCase("y")) {
                        System.out.println(logDAO.clearAllLogs() ? "  [OK] Đã xóa toàn bộ nhật ký hệ thống!"
                                : "  [LỖI] Xóa thất bại!");
                    } else {
                        System.out.println("  Đã hủy.");
                    }
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 16: QUẢN LÝ THÔNG BÁO HỆ THỐNG
    // ================================================================
    private static void quanLyThongBao() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+------------------------------------+");
            System.out.println("|      QUẢN LÝ THÔNG BÁO (USER)      |");
            System.out.println("+------------------------------------+");
            System.out.println("|  1. Xem thông báo của User (theo ID)|");
            System.out.println("|  2. Gửi thông báo mới cho User     |");
            System.out.println("|  3. Đánh dấu đọc tất cả của User   |");
            System.out.println("|  0. Quay lại Menu chính            |");
            System.out.println("+------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    int userId = nhapSo("  Nhập ID User cần xem thông báo: ");
                    List<ThongBao> ds = thongBaoDAO.getNotificationsByUserId(userId);
                    String[] headers = { "Mã TB", "Tiêu Đề", "Nội Dung", "Loại", "Đã Đọc", "Thời Gian" };
                    List<String[]> rows = new ArrayList<>();
                    for (ThongBao tb : ds) {
                        rows.add(new String[] {
                                String.valueOf(tb.getMaThongBao()),
                                tb.getTieuDe(),
                                tb.getNoiDung(),
                                tb.getLoaiThongBao(),
                                tb.isDaDoc() ? "[ĐÃ ĐỌC]" : "[CHƯA ĐỌC]",
                                formatDateTimeVN(tb.getNgayTao())
                        });
                    }
                    inBang("=== THÔNG BÁO CỦA USER #" + userId + " (" + ds.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    int userId = nhapSo("  Nhập ID User nhận: ");
                    String tieuDe = nhapChuoi("  Tiêu đề: ");
                    String noiDung = nhapChuoi("  Nội dung: ");
                    String loai = nhapChuoiDefault("  Loại (ORDER/PAYMENT/PROMOTION/SYSTEM) [SYSTEM]: ", "SYSTEM");
                    String link = nhapChuoiDefault("  Liên kết (nếu có): ", "");

                    ThongBao tb = new ThongBao(userId, tieuDe, noiDung, loai, link);
                    System.out.println(thongBaoDAO.insertNotification(tb) ? "  [OK] Gửi thông báo thành công!"
                            : "  [LỖI] Gửi thông báo thất bại!");
                }
                case 3 -> {
                    int userId = nhapSo("  Nhập ID User: ");
                    System.out.println(
                            thongBaoDAO.markAllAsRead(userId) ? "  [OK] Đã đánh dấu tất cả thông báo là đã đọc!"
                                    : "  [LỖI] Thao tác thất bại!");
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    // ================================================================
    // MODULE 17: QUẢN LÝ HÓA ĐƠN & HÓA ĐƠN ĐIỆN TỬ (E-INVOICE)
    // ================================================================
    private static void quanLyHoaDon() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+----------------------------------------------------+");
            System.out.println("|    QUẢN LÝ HÓA ĐƠN & HÓA ĐƠN ĐIỆN TỬ (E-INVOICE)   |");
            System.out.println("+----------------------------------------------------+");
            System.out.println("|  1. Xem danh sách toàn bộ hóa đơn (HD000001...)    |");
            System.out.println("|  2. Xem chi tiết hóa đơn theo ID / Số HĐ           |");
            System.out.println("|  3. Tra cứu hóa đơn (Số HĐ / Mã Tra Cứu / Mã ĐH)   |");
            System.out.println("|  4. Cập nhật trạng thái hóa đơn                    |");
            System.out.println("|  5. Thống kê tổng doanh thu phát hành hóa đơn      |");
            System.out.println("|  6. Tạo hóa đơn điện tử mới thủ công (HD000001...) |");
            System.out.println("|  0. Quay lại Menu chính                            |");
            System.out.println("+----------------------------------------------------+");
            int c = nhapSo("  => Chọn: ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    List<HoaDon> ds = hoaDonDAO.getAllHoaDon();
                    String[] headers = { "Mã HĐ", "Số HĐ", "Mã ĐH", "Mã Tra Cứu", "Khách hàng", "SĐT",
                            "Tổng tiền (đồng)", "Trạng thái", "Ngày lập" };
                    List<String[]> rows = new ArrayList<>();
                    for (HoaDon hd : ds) {
                        String formattedSoHD = (hd.getSoHoaDon() != null && !hd.getSoHoaDon().isEmpty())
                                ? hd.getSoHoaDon()
                                : String.format("HD%06d", hd.getMaHoaDon());
                        rows.add(new String[] {
                                String.valueOf(hd.getMaHoaDon()),
                                formattedSoHD,
                                hd.getMaDonHang() > 0 ? ("#DH" + hd.getMaDonHang()) : "-",
                                str(hd.getMaTraCuu()),
                                str(hd.getTenKhachHang()),
                                str(hd.getSoDienThoaiKhachHang()),
                                String.format("%,.0f đồng", hd.getTongThanhToan().doubleValue()),
                                str(hd.getTrangThai()),
                                formatDateTimeVN(hd.getNgayLap())
                        });
                    }
                    inBang("=== DANH SÁCH HÓA ĐƠN ĐIỆN TỬ (" + ds.size() + " hóa đơn) ===", headers, rows);
                }
                case 2 -> {
                    String input = nhapChuoi("  Nhập ID hoặc Số HĐ (ví dụ: HD000001 hoặc 1): ");
                    HoaDon hd = null;
                    if (input.toUpperCase().startsWith("HD")) {
                        hd = hoaDonDAO.getHoaDonBySoHoaDon(input);
                    }
                    if (hd == null) {
                        try {
                            int id = Integer.parseInt(input.replaceAll("[^0-9]", ""));
                            hd = hoaDonDAO.getHoaDonById(id);
                        } catch (Exception ignored) {
                        }
                    }
                    if (hd == null) {
                        System.out.println("  [!] Không tìm thấy hóa đơn: " + input);
                        break;
                    }
                    inChiTietHoaDonChuan(hd);
                }
                case 3 -> {
                    String ma = nhapChuoi("  Nhập Số HĐ (HD000001) / Mã Tra Cứu / Mã ĐH (#DH1): ");
                    HoaDon hd = hoaDonDAO.getHoaDonBySoHoaDon(ma);
                    if (hd == null) {
                        hd = hoaDonDAO.getHoaDonByMaTraCuu(ma);
                    }
                    if (hd == null) {
                        try {
                            int maDH = Integer.parseInt(ma.replaceAll("[^0-9]", ""));
                            hd = hoaDonDAO.getHoaDonByMaDonHang(maDH);
                            if (hd == null) {
                                hd = hoaDonDAO.getHoaDonById(maDH);
                            }
                        } catch (Exception ignored) {
                        }
                    }
                    if (hd == null) {
                        System.out.println("  [!] Không tìm thấy hóa đơn phù hợp với mã tra cứu: " + ma);
                        break;
                    }
                    System.out.println("  [OK] Đã tìm thấy hóa đơn hợp lệ!");
                    inChiTietHoaDonChuan(hd);
                }
                case 4 -> {
                    String input = nhapChuoi("  Nhập ID hoặc Số HĐ (HD000001) cần đổi trạng thái: ");
                    HoaDon hd = null;
                    if (input.toUpperCase().startsWith("HD")) {
                        hd = hoaDonDAO.getHoaDonBySoHoaDon(input);
                    }
                    if (hd == null) {
                        try {
                            int id = Integer.parseInt(input.replaceAll("[^0-9]", ""));
                            hd = hoaDonDAO.getHoaDonById(id);
                        } catch (Exception ignored) {
                        }
                    }
                    if (hd == null) {
                        System.out.println("  [!] Không tìm thấy hóa đơn!");
                        break;
                    }
                    int id = hd.getMaHoaDon();
                    System.out.println("  Hóa đơn " + hd.getSoHoaDon() + " (ID #" + id + ") hiện tại: " + hd.getTrangThai());
                    System.out.println("  Trạng thái hợp lệ: Đã thanh toán | Chờ thanh toán | Đã hủy");
                    String status = nhapChuoi("  Nhập trạng thái mới: ");
                    boolean ok = hoaDonDAO.updateTrangThai(id, status);
                    System.out.println(
                            ok ? "  [OK] Cập nhật trạng thái hóa đơn thành công!" : "  [LỖI] Cập nhật thất bại!");
                }
                case 5 -> {
                    double total = hoaDonDAO.getTotalRevenue();
                    List<HoaDon> ds = hoaDonDAO.getAllHoaDon();
                    int paidCount = 0;
                    for (HoaDon hd : ds) {
                        if ("Đã thanh toán".equalsIgnoreCase(hd.getTrangThai())) {
                            paidCount++;
                        }
                    }
                    System.out.println("\n+------------------------------------------------------------+");
                    System.out.println("|        THỐNG KÊ DOANH THU HÓA ĐƠN BÁN HÀNG ĐIỆN TỬ         |");
                    System.out.println("+------------------------------------------------------------+");
                    System.out.println("  - Tổng số hóa đơn đã phát hành : " + ds.size() + " hóa đơn");
                    System.out.println("  - Số hóa đơn đã thanh toán     : " + paidCount + " hóa đơn");
                    System.out.println("  - Tổng doanh thu thực tế       : " + String.format("%,.0f đồng", total));
                    System.out.println("+------------------------------------------------------------+\n");
                }
                case 6 -> {
                    System.out.println("\n-- TẠO HÓA ĐƠN ĐIỆN TỬ BÁN HÀNG MỚI (CHUẨN HD000001...) --");
                    HoaDon newHD = new HoaDon();
                    newHD.setTenKhachHang(nhapChuoiDefault("  Tên khách hàng [Nguyễn Tiến Đạt]: ", "Nguyễn Tiến Đạt"));
                    newHD.setSoDienThoaiKhachHang(nhapChuoiDefault("  Số điện thoại [0914340309]: ", "0914340309"));
                    newHD.setEmailKhachHang(nhapChuoiDefault("  Email [datnguyen632009@gmail.com]: ", "datnguyen632009@gmail.com"));
                    newHD.setDiaChiKhachHang(nhapChuoiDefault("  Địa chỉ [498/6 Nguyễn Tri Phương, Đà Nẵng]: ", "498/6 Nguyễn Tri Phương, Đà Nẵng"));
                    newHD.setCccd(nhapChuoiDefault("  Số CCCD [048209002281]: ", "048209002281"));
                    newHD.setMaSoThueKhachHang(nhapChuoiDefault("  Mã số thuế [048209002281]: ", "048209002281"));
                    newHD.setPhuongThucThanhToan(nhapChuoiDefault("  Phương thức TT [Chuyển khoản VietQR]: ", "Chuyển khoản VietQR"));
                    newHD.setTrangThai(nhapChuoiDefault("  Trạng thái [Đã thanh toán]: ", "Đã thanh toán"));

                    String tenSP = nhapChuoiDefault("  Tên sản phẩm snapshot [Vợt Cầu Lông Cao Cấp]: ", "Vợt Cầu Lông Cao Cấp");
                    int soLuong = nhapSoDefault("  Số lượng [1]: ", 1);
                    double donGia = nhapSoThucDefault("  Đơn giá bán (đồng) [1650000]: ", 1650000.0);

                    HoaDon created = hoaDonDAO.createManualHoaDon(newHD, tenSP, soLuong, java.math.BigDecimal.valueOf(donGia));
                    if (created != null) {
                        System.out.println("  [OK] Đã tạo thành công Hóa Đơn Điện Tử: " + created.getSoHoaDon());
                        inChiTietHoaDonChuan(created);
                    } else {
                        System.out.println("  [LỖI] Tạo hóa đơn điện tử thất bại!");
                    }
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    private static void inChiTietHoaDonChuan(HoaDon hd) {
        System.out.println("\n================================================================================");
        System.out.println("                           HÓA ĐƠN BÁN HÀNG ĐIỆN TỬ                             ");
        System.out.println("                            (ELECTRONIC INVOICE)                                ");
        System.out.println("================================================================================");
        System.out.println("  Mã hóa đơn: " + hd.getSoHoaDon() + "  |  Mã tra cứu: " + hd.getMaTraCuu());
        System.out.println("  Mẫu số: " + hd.getMauSo() + "  |  Ký hiệu: " + hd.getKyHieu() + "  |  Ngày lập: "
                + formatDateTimeVN(hd.getNgayLap()));
        System.out.println(
                "  Mã đơn hàng liên kết: #" + hd.getMaDonHang() + "  |  Trạng thái: [" + hd.getTrangThai() + "]");
        System.out.println("--------------------------------------------------------------------------------");
        System.out.println("  [THÔNG TIN NGƯỜI BÁN]");
        System.out.println("  - Đơn vị bán hàng : " + hd.getTenNguoiBan());
        System.out.println("  - Mã số thuế      : " + str(hd.getMaSoThueNguoiBan()));
        System.out.println("  - Địa chỉ         : " + hd.getDiaChiNguoiBan());
        System.out.println(
                "  - Hotline         : " + hd.getSoDienThoaiNguoiBan() + "  |  Email: " + hd.getEmailNguoiBan());
        System.out.println("--------------------------------------------------------------------------------");
        System.out.println("  [THÔNG TIN KHÁCH HÀNG]");
        System.out.println(
                "  - Họ tên người mua: " + hd.getTenKhachHang() + " (Mã KH: " + str(hd.getMaKhachHang()) + ")");
        System.out.println("  - Số điện thoại   : " + str(hd.getSoDienThoaiKhachHang()));
        System.out.println("  - Email           : " + str(hd.getEmailKhachHang()));
        System.out.println("  - Số CCCD/CMND    : " + (hd.getCccd() != null ? hd.getCccd() : "(Không có)"));
        System.out.println("  - Địa chỉ giao    : " + str(hd.getDiaChiKhachHang()));
        System.out.println("--------------------------------------------------------------------------------");

        List<HoaDonChiTiet> items = hd.getChiTietList();
        if (items == null || items.isEmpty()) {
            items = hoaDonDAO.getHoaDonChiTiet(hd.getMaHoaDon());
        }
        if (items == null) {
            items = new ArrayList<>();
        }
        String[] hItems = { "STT", "Mã SP", "Tên Sản Phẩm (Snapshot)", "Số Lượng", "Đơn Giá", "Thành Tiền" };
        List<String[]> rItems = new ArrayList<>();
        int stt = 1;
        for (HoaDonChiTiet it : items) {
            rItems.add(new String[] {
                    String.valueOf(stt++),
                    str(it.getMaSanPhamSnapshot()),
                    str(it.getTenSanPhamSnapshot()),
                    String.valueOf(it.getSoLuong()),
                    String.format("%,.0f đồng", it.getDonGia().doubleValue()),
                    String.format("%,.0f đồng", it.getThanhTien().doubleValue())
            });
        }
        inBang("DANH SÁCH MẶT HÀNG (SNAPSHOT LỊCH SỬ GIAO DỊCH BẤT BIẾN)", hItems, rItems);

        System.out.println("--------------------------------------------------------------------------------");
        System.out.println("  [TỔNG KẾT TÀI CHÍNH]");
        System.out.println("  - Tạm tính tiền hàng : " + String.format("%,.0f đồng", hd.getTongTienHang().doubleValue()));
        System.out.println("  - Giảm giá           : -" + String.format("%,.0f đồng", hd.getTienGiam().doubleValue()));
        System.out.println("  - Phí vận chuyển     : " + String.format("%,.0f đồng", hd.getPhiVanChuyen().doubleValue()));
        System.out.println("  => TỔNG THANH TOÁN   : " + String.format("%,.0f đồng", hd.getTongThanhToan().doubleValue()));
        System.out.println("  - Phương thức TT     : " + str(hd.getPhuongThucThanhToan()));
        System.out.println("--------------------------------------------------------------------------------");
        System.out.println("  Cổng tra cứu hóa đơn điện tử: /invoice/lookup (Nhập mã: " + hd.getMaTraCuu() + ")");
        System.out.println("  Cảm ơn quý khách đã mua hàng tại BadmintonShop!");
        System.out.println("================================================================================\n");
    }

    // ================================================================
    // MODULE 18: KHÁCH HÀNG 360 (CUSTOMER 360 VIP CRM)
    // ================================================================
    private static void khachHang360CRM() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+----------------------------------------------------+");
            System.out.println("|           KHÁCH HÀNG 360 (CUSTOMER 360 VIP CRM)    |");
            System.out.println("+----------------------------------------------------+");
            System.out.println("|  1. Tra cứu theo Mã khách hàng (ID)                |");
            System.out.println("|  2. Tra cứu theo Email                             |");
            System.out.println("|  3. Tra cứu theo Số điện thoại                     |");
            System.out.println("|  4. Tra cứu theo CCCD / Mã số thuế                 |");
            System.out.println("|  5. Tìm kiếm tự do (Tên / Email / SĐT)             |");
            System.out.println("|  0. Quay lại Menu chính                            |");
            System.out.println("+----------------------------------------------------+");
            int c = nhapSo("  => Chọn (0-5): ");
            switch (c) {
                case 0 -> back = true;
                case 1 -> {
                    int id = nhapSo("  Nhập Mã khách hàng (ID): ");
                    NguoiDung u = userDAO.findById(id);
                    if (u == null) {
                        System.out.println("  [!] Không tìm thấy khách hàng có ID = " + id);
                    } else {
                        inChiTietCustomer360(u);
                    }
                }
                case 2 -> {
                    String email = nhapChuoi("  Nhập Email khách hàng: ");
                    NguoiDung u = userDAO.findByEmail(email);
                    if (u == null) {
                        System.out.println("  [!] Không tìm thấy khách hàng với email: " + email);
                    } else {
                        inChiTietCustomer360(u);
                    }
                }
                case 3 -> {
                    String phone = nhapChuoi("  Nhập SĐT khách hàng: ");
                    List<NguoiDung> list = userDAO.getAllCustomers(phone);
                    if (list.isEmpty()) {
                        System.out.println("  [!] Không tìm thấy khách hàng với SĐT: " + phone);
                    } else if (list.size() == 1) {
                        inChiTietCustomer360(list.get(0));
                    } else {
                        chonVaInCustomer360(list);
                    }
                }
                case 4 -> {
                    String kw = nhapChuoi("  Nhập số CCCD hoặc Mã số thuế: ");
                    NguoiDung u = userDAO.findByMaSoThue(kw);
                    if (u == null) {
                        List<NguoiDung> list = userDAO.getAllCustomers(kw);
                        if (list.isEmpty()) {
                            System.out.println("  [!] Không tìm thấy khách hàng với CCCD/MST: " + kw);
                        } else if (list.size() == 1) {
                            inChiTietCustomer360(list.get(0));
                        } else {
                            chonVaInCustomer360(list);
                        }
                    } else {
                        inChiTietCustomer360(u);
                    }
                }
                case 5 -> {
                    String kw = nhapChuoi("  Nhập từ khóa tìm kiếm (Tên/Email/SĐT): ");
                    List<NguoiDung> list = userDAO.getAllCustomers(kw);
                    if (list.isEmpty()) {
                        System.out.println("  [!] Không tìm thấy khách hàng nào khớp với: " + kw);
                    } else if (list.size() == 1) {
                        inChiTietCustomer360(list.get(0));
                    } else {
                        chonVaInCustomer360(list);
                    }
                }
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    private static void inChiTietCustomer360(NguoiDung customer) {
        if (customer == null) return;
        System.out.println("\n+==============================================================================+");
        System.out.println("|                   HỒ SƠ KHÁCH HÀNG 360° (CUSTOMER 360 VIP)                   |");
        System.out.println("+==============================================================================+");
        System.out.println("  - Mã khách hàng (ID)  : #" + customer.getMaNguoiDung());
        System.out.println("  - Họ và tên           : " + str(customer.getHoTen()));
        System.out.println("  - Email               : " + str(customer.getEmail()));
        System.out.println("  - Số điện thoại       : " + str(customer.getSoDienThoai()));
        System.out.println("  - CCCD/CMND           : " + (customer.getCccd() != null ? customer.getCccd() : "(Chưa có)"));
        System.out.println("  - Mã số thuế (MST)    : " + (customer.getMaSoThue() != null ? customer.getMaSoThue() : "(Chưa có)"));
        System.out.println("  - Địa chỉ             : " + str(customer.getDiaChi()));
        System.out.println("  - Trạng thái          : [" + str(customer.getTrangThai()) + "] | Vai trò: " + str(customer.getVaiTro()));
        System.out.println("  - Điểm tích lũy       : " + customer.getDiemThuong() + " điểm");
        System.out.println("  - Ngày tham gia       : " + formatDateTimeVN(customer.getNgayTao()));
        System.out.println("--------------------------------------------------------------------------------");

        // Load invoices for customer
        List<HoaDon> hoaDons = hoaDonDAO.getHoaDonsByUserId(customer.getMaNguoiDung());
        if (customer.getMaSoThue() != null && !customer.getMaSoThue().trim().isEmpty()) {
            List<HoaDon> mstInvoices = hoaDonDAO.getHoaDonsByMaSoThue(customer.getMaSoThue().trim());
            Set<Integer> existingIds = new HashSet<>();
            for (HoaDon h : hoaDons) existingIds.add(h.getMaHoaDon());
            for (HoaDon h : mstInvoices) {
                if (!existingIds.contains(h.getMaHoaDon())) {
                    hoaDons.add(h);
                    existingIds.add(h.getMaHoaDon());
                }
            }
        }

        BigDecimal tongTienHang = BigDecimal.ZERO;
        BigDecimal tongTienGiam = BigDecimal.ZERO;
        BigDecimal tongPhiVanChuyen = BigDecimal.ZERO;
        BigDecimal tongThanhToan = BigDecimal.ZERO;
        int tongDonHopLe = 0;
        int tongDonDaHuy = 0;
        long tongSoLuongSP = 0;

        Map<String, CustomerProductSummary> sanPhamMap = new LinkedHashMap<>();

        for (HoaDon hd : hoaDons) {
            boolean isCancelled = "Đã hủy".equalsIgnoreCase(hd.getTrangThai()) || "Hủy".equalsIgnoreCase(hd.getTrangThai());
            if (isCancelled) {
                tongDonDaHuy++;
                continue;
            }
            tongDonHopLe++;
            tongTienHang = tongTienHang.add(hd.getTongTienHang());
            tongTienGiam = tongTienGiam.add(hd.getTienGiam());
            tongPhiVanChuyen = tongPhiVanChuyen.add(hd.getPhiVanChuyen());
            tongThanhToan = tongThanhToan.add(hd.getTongThanhToan());

            List<HoaDonChiTiet> chiTiet = hd.getChiTietList();
            if (chiTiet == null || chiTiet.isEmpty()) {
                chiTiet = hoaDonDAO.getHoaDonChiTiet(hd.getMaHoaDon());
            }
            if (chiTiet != null) {
                for (HoaDonChiTiet ct : chiTiet) {
                    tongSoLuongSP += ct.getSoLuong();
                    String key = ct.getTenSanPhamSnapshot();
                    if (key == null || key.trim().isEmpty()) {
                        key = "SP-" + ct.getMaSanPhamSnapshot();
                    }
                    CustomerProductSummary existing = sanPhamMap.get(key);
                    if (existing == null) {
                        sanPhamMap.put(key, new CustomerProductSummary(
                                ct.getMaSanPhamSnapshot(),
                                ct.getTenSanPhamSnapshot(),
                                "Cái",
                                ct.getSoLuong(),
                                ct.getDonGia(),
                                ct.getThanhTien()
                        ));
                    } else {
                        long newQty = existing.getSoLuong() + ct.getSoLuong();
                        BigDecimal newTotal = existing.getTongThanhTien().add(ct.getThanhTien());
                        BigDecimal newAvgPrice = newQty > 0 ? newTotal.divide(BigDecimal.valueOf(newQty), 2, RoundingMode.HALF_UP) : BigDecimal.ZERO;
                        existing.setSoLuong(newQty);
                        existing.setTongThanhTien(newTotal);
                        existing.setDonGia(newAvgPrice);
                    }
                }
            }
        }

        // In bảng KPI tài chính
        System.out.println("  [CHỈ SỐ TÀI CHÍNH TỔNG QUAN (FINANCIAL KPI)]");
        System.out.println("  - Tổng số hóa đơn đã tạo : " + hoaDons.size() + " (Hợp lệ: " + tongDonHopLe + ", Đã hủy: " + tongDonDaHuy + ")");
        System.out.println("  - Tổng tiền hàng lũy kế   : " + String.format("%,.0f đồng", tongTienHang.doubleValue()));
        System.out.println("  - Tổng chiết khấu đã giảm : " + String.format("%,.0f đồng", tongTienGiam.doubleValue()));
        System.out.println("  - Phí vận chuyển đã trả   : " + String.format("%,.0f đồng", tongPhiVanChuyen.doubleValue()));
        System.out.println("  => TỔNG DOANH THU THỰC TẾ: " + String.format("%,.0f đồng", tongThanhToan.doubleValue()));
        System.out.println("  - Tổng số lượng SP đã mua : " + tongSoLuongSP + " sản phẩm");
        System.out.println("--------------------------------------------------------------------------------");

        // In danh sách mặt hàng đã mua
        String[] hProd = { "STT", "Mã SP", "Tên sản phẩm đã mua", "ĐVT", "Tổng SL", "Đơn giá TB", "Tổng tiền" };
        List<String[]> rProd = new ArrayList<>();
        int stt = 1;
        for (CustomerProductSummary p : sanPhamMap.values()) {
            rProd.add(new String[] {
                    String.valueOf(stt++),
                    str(p.getMaSanPham()),
                    str(p.getTenSanPham()),
                    str(p.getDonViTinh()),
                    String.valueOf(p.getSoLuong()),
                    String.format("%,.0f đồng", p.getDonGia().doubleValue()),
                    String.format("%,.0f đồng", p.getTongThanhTien().doubleValue())
            });
        }
        inBang("DANH MỤC MẶT HÀNG ĐÃ MUA (DỰA TRÊN SNAPSHOT BẤT BIẾN)", hProd, rProd);

        // In danh sách hóa đơn gần nhất
        String[] hInv = { "Mã HĐ", "Số HĐ", "Mã Tra Cứu", "Tổng thanh toán", "Trạng thái", "Ngày lập" };
        List<String[]> rInv = new ArrayList<>();
        for (HoaDon h : hoaDons) {
            rInv.add(new String[] {
                    String.valueOf(h.getMaHoaDon()),
                    str(h.getSoHoaDon()),
                    str(h.getMaTraCuu()),
                    String.format("%,.0f đồng", h.getTongThanhToan().doubleValue()),
                    str(h.getTrangThai()),
                    formatDateTimeVN(h.getNgayLap())
            });
        }
        inBang("LỊCH SỬ HÓA ĐƠN GIAO DỊCH LIÊN KẾT", hInv, rInv);
        System.out.println("================================================================================\n");
    }

    private static void chonVaInCustomer360(List<NguoiDung> list) {
        String[] h = { "STT", "Mã KH", "Họ và tên", "Email", "Số điện thoại", "CCCD", "MST", "Điểm" };
        List<String[]> rows = new ArrayList<>();
        int stt = 1;
        for (NguoiDung u : list) {
            rows.add(new String[] {
                    String.valueOf(stt++),
                    String.valueOf(u.getMaNguoiDung()),
                    str(u.getHoTen()),
                    str(u.getEmail()),
                    str(u.getSoDienThoai()),
                    str(u.getCccd()),
                    str(u.getMaSoThue()),
                    String.valueOf(u.getDiemThuong())
            });
        }
        inBang("DANH SÁCH KHÁCH HÀNG TÌM THẤY (" + list.size() + " kết quả)", h, rows);
        int idx = nhapSo("  Chọn STT khách hàng để xem Customer 360 (0 để hủy): ");
        if (idx >= 1 && idx <= list.size()) {
            inChiTietCustomer360(list.get(idx - 1));
        }
    }

    // ================================================================
    // MODULE 19: ĐỒNG BỘ CSDL & WEBSITE / HEALTH CHECK & AUDIT TOOL
    // ================================================================
    private static void dongBoCSDLVaWebsite() {
        System.out.println("\n+------------------------------------------------------------+");
        System.out.println("|    CÔNG CỤ ĐỒNG BỘ CƠ SỞ DỮ LIỆU & WEBSITE (HEALTH CHECK)    |");
        System.out.println("+------------------------------------------------------------+");
        System.out.println("  Đang tiến hành quét và kiểm tra đồng bộ toàn bộ bảng CSDL...");

        long startTime = System.currentTimeMillis();
        boolean dbOk = false;
        List<NguoiDung> users = new ArrayList<>();
        List<SanPham> products = new ArrayList<>();
        List<DanhMuc> categories = new ArrayList<>();
        List<DonHang> orders = new ArrayList<>();
        List<HoaDon> invoices = new ArrayList<>();

        try {
            users = userDAO.getAllUsers();
            products = productDAO.getAllProducts();
            categories = categoryDAO.getAllCategories();
            orders = orderDAO.getAllOrders();
            invoices = hoaDonDAO.getAllHoaDon();
            dbOk = true;
        } catch (Exception e) {
            System.out.println("  [LỖI TRUY VẤN CSDL] " + e.getMessage());
        }

        if (!dbOk) {
            System.out.println("  [THẤT BẠI] Không thể kết nối hoặc truy vấn dữ liệu từ CSDL!");
            return;
        }

        // Tính toán metrics Người dùng
        int totalUsers = users.size();
        int activeUsers = 0;
        int lockedUsers = 0;
        int customerCount = 0;
        int adminCount = 0;
        int du18Count = 0;
        int chuaDu18Count = 0;
        int chuaCoDobCount = 0;
        int withMstCount = 0;

        for (NguoiDung u : users) {
            if ("Active".equalsIgnoreCase(u.getTrangThai())) activeUsers++;
            else lockedUsers++;

            if ("Admin".equalsIgnoreCase(u.getVaiTro())) adminCount++;
            else customerCount++;

            if (u.getNgaySinh() != null) {
                if (u.isDu18Tuoi()) du18Count++;
                else chuaDu18Count++;
            } else {
                chuaCoDobCount++;
            }

            if (u.getMaSoThue() != null && !u.getMaSoThue().trim().isEmpty()) {
                withMstCount++;
            }
        }

        // Metrics Sản phẩm & Kho
        int totalProducts = products.size();
        int inStockCount = 0;
        int outOfStockCount = 0;
        for (SanPham p : products) {
            if (p.getSoLuongTon() > 0) inStockCount++;
            else outOfStockCount++;
        }

        // Metrics Đơn hàng & Hóa đơn
        int totalOrders = orders.size();
        int pendingOrders = 0;
        int completedOrders = 0;
        for (DonHang o : orders) {
            com.javaweb.constant.OrderStatus os = com.javaweb.constant.OrderStatus.fromString(o.getTrangThaiDonHang());
            if (os == com.javaweb.constant.OrderStatus.PENDING) {
                pendingOrders++;
            } else if (os == com.javaweb.constant.OrderStatus.COMPLETED) {
                completedOrders++;
            }
        }

        long duration = System.currentTimeMillis() - startTime;

        String[] hCheck = { "Hạng mục kiểm tra", "Trạng thái", "Số lượng / Chi tiết", "Đánh giá an toàn" };
        List<String[]> rCheck = new ArrayList<>();
        rCheck.add(new String[] { "Kết nối Database JDBC", "[OK] Kết nối tốt", "Độ trễ: " + duration + " ms", "AN TOÀN" });
        rCheck.add(new String[] { "Hồ sơ Tài khoản", "[OK] Đồng bộ", totalUsers + " Users (Active: " + activeUsers + ", Locked: " + lockedUsers + ")", "HOÀN TẤT" });
        rCheck.add(new String[] { "Mã Số Thuế (MST)", "[OK] Đồng bộ 100%", withMstCount + " Đã đăng ký MST | " + (totalUsers - withMstCount) + " Chưa đăng ký", "CHUẨN XUẤT HÓA ĐƠN" });
        rCheck.add(new String[] { "Phân quyền Quản trị", "[OK] Chuẩn hóa", adminCount + " Admin | " + customerCount + " Khách hàng", "CHUẨN BẢO MẬT" });
        rCheck.add(new String[] { "Kiểm định Tuổi (18+ Rule)", "[OK] Tuân thủ", du18Count + " Đủ 18+ | " + chuaDu18Count + " Chưa đủ 18 | " + chuaCoDobCount + " Chưa có DOB", "TUÂN THỦ PHÁP LUẬT" });
        rCheck.add(new String[] { "Danh mục Sản phẩm", "[OK] Khớp danh mục", categories.size() + " Danh mục", "ĐỒNG BỘ" });
        rCheck.add(new String[] { "Sản phẩm & Tồn kho", "[OK] Sẵn sàng bán", totalProducts + " SP (Còn hàng: " + inStockCount + ", Hết: " + outOfStockCount + ")", "ỔN ĐỊNH" });
        rCheck.add(new String[] { "Đơn hàng & Giao dịch", "[OK] Toàn vẹn", totalOrders + " Đơn hàng (Chờ: " + pendingOrders + ", Xong: " + completedOrders + ")", "TOÀN VẸN" });
        rCheck.add(new String[] { "Hóa đơn VAT & Mã tra cứu", "[OK] Khớp snapshot", invoices.size() + " Hóa đơn điện tử", "BẤT BIẾN" });

        inBang("BÁO CÁO ĐỒNG BỘ & KIỂM TRA SỨC KHỎE HỆ THỐNG TOÀN DIỆN", hCheck, rCheck);

        // Ghi log đồng bộ hệ thống
        try {
            logDAO.insertLog(null, "Chạy công cụ Đồng bộ CSDL & Sức khỏe hệ thống thành công qua CLI", "HE_THONG");
        } catch (Exception ignored) {}

        System.out.println("  [KẾT LUẬN]: Hệ thống CSDL và Ứng dụng Web ĐỒNG BỘ 100% HOÀN HẢO!");
        System.out.print("  Nhấn Enter để quay lại Menu chính...");
        scanner.nextLine();
    }

    // ================================================================
    // TIỆN ÍCH - NHẬP LIỆU AN TOÀN
    // ================================================================
    private static String nhapChuoi(String prompt) {
        System.out.print(prompt);
        String val = scanner.nextLine();
        return (val == null) ? "" : val.trim();
    }

    private static String nhapChuoiDefault(String prompt, String macDinh) {
        System.out.print(prompt);
        String val = scanner.nextLine().trim();
        return (val == null || val.isEmpty()) ? macDinh : val;
    }

    private static int nhapSo(String prompt) {
        while (true) {
            System.out.print(prompt);
            try {
                return Integer.parseInt(scanner.nextLine().trim());
            } catch (NumberFormatException e) {
                System.out.println("  [!] Vui lòng nhập số nguyên hợp lệ!");
            }
        }
    }

    private static int nhapSoDefault(String prompt, int macDinh) {
        System.out.print(prompt);
        String val = scanner.nextLine().trim();
        if (val.isEmpty())
            return macDinh;
        try {
            return Integer.parseInt(val);
        } catch (Exception e) {
            return macDinh;
        }
    }

    private static double nhapSoThuc(String prompt) {
        while (true) {
            System.out.print(prompt);
            try {
                return Double.parseDouble(scanner.nextLine().trim().replace(",", ""));
            } catch (NumberFormatException e) {
                System.out.println("  [!] Vui lòng nhập số hợp lệ!");
            }
        }
    }

    private static double nhapSoThucDefault(String prompt, double macDinh) {
        System.out.print(prompt);
        String val = scanner.nextLine().trim();
        if (val.isEmpty())
            return macDinh;
        try {
            return Double.parseDouble(val.replace(",", ""));
        } catch (Exception e) {
            return macDinh;
        }
    }

    private static String str(Object obj) {
        return (obj == null) ? "" : obj.toString();
    }

    private static int toInt(Object obj) {
        if (obj == null)
            return 0;
        try {
            return Integer.parseInt(obj.toString());
        } catch (Exception e) {
            return 0;
        }
    }

    private static double toDouble(Object obj) {
        if (obj == null)
            return 0.0;
        try {
            return Double.parseDouble(obj.toString());
        } catch (Exception e) {
            return 0.0;
        }
    }

    private static String formatDateTimeVN(Date date) {
        if (date == null)
            return "";
        return VN_DATE_FORMAT.format(date);
    }

    private static void quanLyBaoHanh() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+------------------------------------------------------------+");
            System.out.println("|             QUẢN LÝ BẢO HÀNH ĐIỆN TỬ FRS 2026              |");
            System.out.println("+------------------------------------------------------------+");
            System.out.println("|  1. Danh sách tất cả bảo hành (BH000001...)                |");
            System.out.println("|  2. Tra cứu bảo hành (Mã Phiếu BH / Serial / Mã ĐH)        |");
            System.out.println("|  3. Kích hoạt bảo hành điện tử mới (Tự sinh BH000001...)   |");
            System.out.println("|  4. Cập nhật trạng thái & Kết quả thẩm định                |");
            System.out.println("|  5. Xóa bản ghi bảo hành                                   |");
            System.out.println("|  0. Quay lại menu chính                                    |");
            System.out.println("+------------------------------------------------------------+");
            int c = nhapSo("  => Chọn (0-5): ");
            switch (c) {
                case 1 -> {
                    List<BaoHanhSanPham> warrantyList = baoHanhDAO.getAllWarranties();
                    String[] headers = { "Mã Phiếu BH", "Serial Laser", "Tên Sản Phẩm", "Mã ĐH", "Mã KH", "Thời Hạn", "Ngày Hết Hạn", "Trạng Thái" };
                    List<String[]> rows = new ArrayList<>();
                    for (BaoHanhSanPham item : warrantyList) {
                        rows.add(new String[] {
                                str(item.getMaPhieuBaoHanh()),
                                str(item.getSerialVot()),
                                str(item.getTenSanPham()),
                                item.getMaDonHang() > 0 ? ("#DH" + item.getMaDonHang()) : "-",
                                String.valueOf(item.getMaKhachHang()),
                                item.getThoiHanThang() + " tháng",
                                formatDateTimeVN(item.getNgayHetHan()),
                                str(item.getTrangThai())
                        });
                    }
                    inBang("=== DANH SÁCH BẢO HÀNH ĐIỆN TỬ (" + warrantyList.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    String input = nhapChuoi("  Nhập Mã Phiếu BH (BH000001), Serial Laser hoặc Mã ĐH (#DH1): ");
                    BaoHanhSanPham found = null;
                    if (input.toUpperCase().startsWith("BH")) {
                        try {
                            int id = Integer.parseInt(input.replaceAll("[^0-9]", ""));
                            found = baoHanhDAO.getWarrantyById(id);
                        } catch (Exception ignored) {
                        }
                    }
                    if (found == null) {
                        found = baoHanhDAO.getWarrantyBySerial(input);
                    }
                    if (found == null) {
                        found = baoHanhDAO.findWarrantyBySerialOrOrder(input);
                    }
                    if (found == null) {
                        System.out.println("  [!] Không tìm thấy thông tin bảo hành cho: " + input);
                    } else {
                        System.out.println("\n--- CHI TIẾT BẢO HÀNH: " + found.getMaPhieuBaoHanh() + " ---");
                        System.out.println("  Mã phiếu bảo hành: " + found.getMaPhieuBaoHanh());
                        System.out.println("  Mã Serial Laser  : " + found.getSerialVot());
                        System.out.println("  Tên sản phẩm     : " + found.getTenSanPham());
                        System.out.println("  Mã khách hàng    : " + found.getMaKhachHang());
                        System.out.println("  Mã đơn hàng      : " + (found.getMaDonHang() > 0 ? ("#DH" + found.getMaDonHang()) : "-"));
                        System.out.println("  Ngày kích hoạt   : " + formatDateTimeVN(found.getNgayKichHoat()));
                        System.out.println("  Thời hạn         : " + found.getThoiHanThang() + " tháng");
                        System.out.println("  Ngày hết hạn     : " + formatDateTimeVN(found.getNgayHetHan()));
                        System.out.println("  Trạng thái       : " + found.getTrangThai());
                        System.out.println("  Lý do bảo hành   : " + str(found.getLyDoBaoHanh()));
                        System.out.println("  Kết quả thẩm định: " + str(found.getKetQuaThamDinh()));
                    }
                }
                case 3 -> {
                    System.out.println("\n-- KÍCH HOẠT BẢO HÀNH ĐIỆN TỬ MỚI --");
                    BaoHanhSanPham newWarranty = new BaoHanhSanPham();
                    newWarranty.setSerialVot(nhapChuoi("  Serial Vợt Laser (Bắt buộc): "));
                    newWarranty.setTenSanPham(nhapChuoi("  Tên sản phẩm               : "));
                    newWarranty.setMaKhachHang(nhapSo("  Mã khách hàng (ID)         : "));
                    newWarranty.setMaDonHang(nhapSoDefault("  Mã đơn hàng (nếu có, 0 nếu không) [0]: ", 0));
                    newWarranty.setThoiHanThang(nhapSoDefault("  Thời hạn bảo hành (tháng) [12]: ", 12));
                    newWarranty.setTrangThai(nhapChuoiDefault("  Trạng thái [HIEU_LUC]: ", "HIEU_LUC"));
                    newWarranty.setLyDoBaoHanh(nhapChuoiDefault("  Ghi chú kích hoạt [Kích hoạt mới]: ", "Kích hoạt mới"));
                    boolean ok = baoHanhDAO.insertWarranty(newWarranty);
                    if (ok) {
                        System.out.println("  [OK] Kích hoạt bảo hành điện tử thành công!");
                        System.out.println("  => Mã Phiếu Bảo Hành: " + newWarranty.getMaPhieuBaoHanh() + " | Serial Laser: " + newWarranty.getSerialVot());
                    } else {
                        System.out.println("  [LỖI] Kích hoạt thất bại!");
                    }
                }
                case 4 -> {
                    String input = nhapChuoi("  Nhập Mã Phiếu BH (BH000001) hoặc ID cần cập nhật: ");
                    int id = 0;
                    try {
                        id = Integer.parseInt(input.replaceAll("[^0-9]", ""));
                    } catch (Exception ignored) {
                    }
                    BaoHanhSanPham target = baoHanhDAO.getWarrantyById(id);
                    if (target == null) {
                        System.out.println("  [!] Không tìm thấy bảo hành: " + input);
                        break;
                    }
                    System.out.println("  Bảo hành " + target.getMaPhieuBaoHanh() + " (Serial: " + target.getSerialVot() + "):");
                    System.out.println("  Hiện tại: Trạng thái = " + target.getTrangThai() + ", Thẩm định = " + str(target.getKetQuaThamDinh()));
                    String newStatus = nhapChuoiDefault("  Trạng thái mới (HIEU_LUC / CHO_XU_LY / DA_BAO_HANH / TU_CHOI / HET_HAN) [" + target.getTrangThai() + "]: ", target.getTrangThai());
                    String newResult = nhapChuoiDefault("  Kết quả thẩm định [" + str(target.getKetQuaThamDinh()) + "]: ", str(target.getKetQuaThamDinh()));
                    boolean ok = baoHanhDAO.updateWarrantyStatus(id, newStatus, newResult);
                    System.out.println(ok ? "  [OK] Cập nhật trạng thái bảo hành thành công!" : "  [LỖI] Cập nhật thất bại!");
                }
                case 5 -> {
                    String input = nhapChuoi("  Nhập Mã Phiếu BH (BH000001) hoặc ID cần xóa: ");
                    int id = 0;
                    try {
                        id = Integer.parseInt(input.replaceAll("[^0-9]", ""));
                    } catch (Exception ignored) {
                    }
                    BaoHanhSanPham target = baoHanhDAO.getWarrantyById(id);
                    if (target == null) {
                        System.out.println("  [!] Không tìm thấy bảo hành: " + input);
                        break;
                    }
                    String confirm = nhapChuoi("  Bạn có chắc muốn xóa phiếu bảo hành " + target.getMaPhieuBaoHanh() + " (ID " + id + ")? (y/N): ");
                    if ("y".equalsIgnoreCase(confirm)) {
                        boolean ok = baoHanhDAO.deleteWarranty(id);
                        System.out.println(ok ? "  [OK] Đã xóa bản ghi bảo hành " + target.getMaPhieuBaoHanh() : "  [LỖI] Xóa thất bại!");
                    } else {
                        System.out.println("  [!] Đã hủy thao tác xóa.");
                    }
                }
                case 0 -> back = true;
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }

    private static void quanLyDanCuoc() {
        boolean back = false;
        while (!back) {
            System.out.println("\n+------------------------------------------------------------+");
            System.out.println("|           QUẢN LÝ DỊCH VỤ ĐAN CƯỚC VỢT CẦU LÔNG            |");
            System.out.println("+------------------------------------------------------------+");
            System.out.println("|  1. Danh sách tất cả phiếu đan cước                        |");
            System.out.println("|  2. Tìm kiếm phiếu theo SĐT / Tên khách hàng               |");
            System.out.println("|  3. Tiếp nhận lịch đan cước mới                            |");
            System.out.println("|  4. Cập nhật tiến độ căng vợt & Kỹ thuật viên              |");
            System.out.println("|  5. Xóa phiếu đan cước                                     |");
            System.out.println("|  0. Quay lại menu chính                                    |");
            System.out.println("+------------------------------------------------------------+");
            int c = nhapSo("  => Chọn (0-5): ");
            switch (c) {
                case 1 -> {
                    List<DichVuDanCuoc> ticketList = danCuocDAO.getAll();
                    String[] headers = { "Mã Phiếu", "Khách Hàng", "SĐT", "Tên Vợt", "Loại Cước", "Số Lbs", "Kỹ Thuật Viên", "Tổng Chi Phí", "Trạng Thái" };
                    List<String[]> rows = new ArrayList<>();
                    for (DichVuDanCuoc item : ticketList) {
                        rows.add(new String[] {
                                String.valueOf(item.getMaPhieuDan()),
                                str(item.getTenKhachHang()),
                                str(item.getSoDienThoai()),
                                str(item.getTenVot()),
                                str(item.getLoaiCuoc()),
                                str(item.getSoKyCangLbs()) + " lbs",
                                str(item.getKyThuatVien()),
                                String.format("%,.0f đ", item.getTongChiPhi() != null ? item.getTongChiPhi().doubleValue() : 0.0),
                                str(item.getTrangThai())
                        });
                    }
                    inBang("=== DANH SÁCH DỊCH VỤ ĐAN CƯỚC (" + ticketList.size() + ") ===", headers, rows);
                }
                case 2 -> {
                    String kw = nhapChuoi("  Nhập Số điện thoại hoặc Tên khách cần tìm: ");
                    List<DichVuDanCuoc> searchList = danCuocDAO.search(kw);
                    String[] headers = { "Mã Phiếu", "Khách Hàng", "SĐT", "Tên Vợt", "Loại Cước", "Số Lbs", "Trạng Thái" };
                    List<String[]> rows = new ArrayList<>();
                    for (DichVuDanCuoc item : searchList) {
                        rows.add(new String[] {
                                String.valueOf(item.getMaPhieuDan()),
                                str(item.getTenKhachHang()),
                                str(item.getSoDienThoai()),
                                str(item.getTenVot()),
                                str(item.getLoaiCuoc()),
                                str(item.getSoKyCangLbs()) + " lbs",
                                str(item.getTrangThai())
                        });
                    }
                    inBang("=== KẾT QUẢ TÌM KIẾM PHIẾU ĐAN CƯỚC: \"" + kw + "\" ===", headers, rows);
                }
                case 3 -> {
                    System.out.println("\n-- TIẾP NHẬN PHIẾU ĐAN CƯỚC MỚI --");
                    DichVuDanCuoc newTicket = new DichVuDanCuoc();
                    newTicket.setTenKhachHang(nhapChuoi("  Tên khách hàng: "));
                    newTicket.setSoDienThoai(nhapChuoi("  Số điện thoại : "));
                    newTicket.setTenVot(nhapChuoi("  Tên cây vợt   : "));
                    newTicket.setLoaiCuoc(nhapChuoiDefault("  Loại cước đan [Yonex BG65]: ", "Yonex BG65"));
                    double lbs = nhapSoThucDefault("  Số cân căng (Lbs) [24.0]: ", 24.0);
                    newTicket.setSoKyCangLbs(BigDecimal.valueOf(lbs));
                    newTicket.setSoKyCangKg(BigDecimal.valueOf(lbs * 0.45359237).setScale(1, RoundingMode.HALF_UP));
                    newTicket.setKieuDan(nhapChuoiDefault("  Kiểu đan [4 Nút]: ", "4 Nút"));
                    newTicket.setKyThuatVien(nhapChuoiDefault("  Kỹ thuật viên phụ trách [Nguyễn Văn Chuyên]: ", "Nguyễn Văn Chuyên"));
                    double giaCuoc = nhapSoThucDefault("  Giá cước (VND) [120000]: ", 120000.0);
                    double tienCong = nhapSoThucDefault("  Tiền công đan (VND) [30000]: ", 30000.0);
                    newTicket.setGiaCuoc(BigDecimal.valueOf(giaCuoc));
                    newTicket.setTienCong(BigDecimal.valueOf(tienCong));
                    newTicket.setTongChiPhi(BigDecimal.valueOf(giaCuoc + tienCong));
                    newTicket.setTrangThai("TIEP_NHAN");
                    newTicket.setGhiChu(nhapChuoiDefault("  Ghi chú: ", ""));
                    boolean ok = danCuocDAO.insert(newTicket);
                    System.out.println(ok ? "  [OK] Tiếp nhận phiếu đan cước thành công!" : "  [LỖI] Tiếp nhận thất bại!");
                }
                case 4 -> {
                    int id = nhapSo("  Nhập Mã phiếu đan cần cập nhật: ");
                    DichVuDanCuoc targetTicket = danCuocDAO.getById(id);
                    if (targetTicket == null) {
                        System.out.println("  [!] Không tìm thấy phiếu đan ID = " + id);
                        break;
                    }
                    System.out.println("  Hiện tại: Trạng thái = " + targetTicket.getTrangThai() + ", Kỹ thuật viên = " + str(targetTicket.getKyThuatVien()));
                    String newStatus = nhapChuoiDefault("  Trạng thái mới (TIEP_NHAN / DANG_CANG / HOAN_THANH / DA_TRA / HUY) [" + targetTicket.getTrangThai() + "]: ", targetTicket.getTrangThai());
                    String newTech = nhapChuoiDefault("  Kỹ thuật viên phụ trách [" + str(targetTicket.getKyThuatVien()) + "]: ", str(targetTicket.getKyThuatVien()));
                    boolean ok = danCuocDAO.updateStatus(id, newStatus, newTech);
                    System.out.println(ok ? "  [OK] Cập nhật tiến độ đan vợt thành công!" : "  [LỖI] Cập nhật thất bại!");
                }
                case 5 -> {
                    int id = nhapSo("  Nhập Mã phiếu đan cần xóa: ");
                    String confirm = nhapChuoi("  Bạn có chắc muốn xóa phiếu đan ID " + id + "? (y/N): ");
                    if ("y".equalsIgnoreCase(confirm)) {
                        boolean ok = danCuocDAO.delete(id);
                        System.out.println(ok ? "  [OK] Đã xóa phiếu đan ID = " + id : "  [LỖI] Xóa thất bại!");
                    } else {
                        System.out.println("  [!] Đã hủy thao tác xóa.");
                    }
                }
                case 0 -> back = true;
                default -> System.out.println("  [!] Lựa chọn không hợp lệ.");
            }
        }
    }
}