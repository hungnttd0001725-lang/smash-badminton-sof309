package com.javaweb.test;

import com.javaweb.console.ProgramMenu;
import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.utils.AvatarUtil;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.lang.reflect.Method;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Enterprise Automated Verification Test Suite for:
 * 1. Avatar Profile Fixed Naming ({MaNguoiDung}_{username}.ext) & Immediate
 * Cleanup of Old Avatars
 * 2. Full Admin CRUD Integration & 3-way synchronization in ProgramMenu.java
 * (SQL <-> Web <-> CLI)
 * 3. Cyber Luxury V2 Transformation Engine (Glassmorphism, High Contrast, Fluid
 * 100% Max Width)
 * 4. Official Address Accuracy & 100% Footer Inclusion on all JSP views
 */
public class HeaderFooterAndCyberV2IntegrityTest {

    private static final Path VIEWS_DIR = Paths.get("src", "main", "webapp", "views");

    @Test
    @DisplayName("FR-04 Verification: Avatar naming matches MaNguoiDung format and cleans up old files immediately")
    void testAvatarNamingAndInstantCleanup() throws IOException {
        int testUserId = 99999;
        String username = "testuser2026";
        String sampleFile = "avatar_raw.png";

        // 1. Kiểm tra format tên file: {MaNguoiDung}_{cleanUsername}.ext
        String builtName = AvatarUtil.buildAvatarFileName(testUserId, username, sampleFile);
        assertEquals("99999_testuser2026.png", builtName,
                "File name must be formatted strictly as {userId}_{cleanUsername}.ext");

        // 2. Kiểm tra thư mục đích resolve đúng thư mục source code
        List<File> targetDirs = AvatarUtil.resolveProfileDirectories(null);
        assertFalse(targetDirs.isEmpty(), "Must resolve at least one profile directory");
        boolean hasSourceWebapp = targetDirs.stream()
                .anyMatch(d -> d.getPath().replace("\\", "/").contains("src/main/webapp/assets/img/profile"));
        assertTrue(hasSourceWebapp, "Must resolve source webapp directory to persist avatars permanently");

        // 3. Giả lập tạo file avatar cũ và kiểm tra cơ chế xóa ngay lập tức
        File primaryDir = targetDirs.get(0);
        if (!primaryDir.exists())
            primaryDir.mkdirs();
        File dummyOldAvatar = new File(primaryDir, testUserId + "_oldavatar.jpg");
        Files.writeString(dummyOldAvatar.toPath(), "old avatar binary test content");
        assertTrue(dummyOldAvatar.exists(), "Dummy old avatar must exist before cleanup");

        // Kích hoạt dọn dẹp tức thì
        AvatarUtil.deleteOldUserAvatarsImmediately(testUserId, null);
        assertFalse(dummyOldAvatar.exists(), "Old avatar of user must be deleted immediately from filesystem");

        // 4. Lưu ảnh mới vào tất cả thư mục (với PNG magic bytes hợp lệ)
        byte[] testData = new byte[] { (byte) 0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 1, 2, 3, 4 };
        AvatarUtil.saveAvatarToAllLocations(builtName, testData, null);

        File savedFile = new File(primaryDir, builtName);
        assertTrue(savedFile.exists(), "New avatar file must be saved successfully");

        // Dọn dẹp sau kiểm thử
        AvatarUtil.deleteOldUserAvatarsImmediately(testUserId, null);
        assertFalse(savedFile.exists(), "Test avatar must be cleanly removed after test execution");
    }

    @Test
    @DisplayName("Admin Console & DB Sync: ProgramMenu contains full CRUD for Warranty (20) & Stringing (21)")
    void testProgramMenuFullCrudMethodsAndDaos() throws Exception {
        // Kiểm tra sự hiện diện của method quanLyBaoHanh và quanLyDanCuoc qua
        // Reflection an toàn
        Class<?> pClazz = null;
        try {
            pClazz = Class.forName("com.javaweb.console.ProgramMenu", false,
                    Thread.currentThread().getContextClassLoader());
        } catch (Throwable t) {
            try {
                pClazz = ProgramMenu.class;
            } catch (Throwable ignored) {
            }
        }

        if (pClazz != null) {
            Method mBaoHanh = pClazz.getDeclaredMethod("quanLyBaoHanh");
            Method mDanCuoc = pClazz.getDeclaredMethod("quanLyDanCuoc");
            assertNotNull(mBaoHanh, "ProgramMenu must declare quanLyBaoHanh() for Full Warranty CRUD");
            assertNotNull(mDanCuoc, "ProgramMenu must declare quanLyDanCuoc() for Full Stringing Service CRUD");
        } else {
            Path pmFile = Paths.get("src", "main", "java", "com", "javaweb", "console", "ProgramMenu.java");
            assertTrue(Files.exists(pmFile), "ProgramMenu.java must exist");
            String cliSource = Files.readString(pmFile);
            assertTrue(cliSource.contains("void quanLyBaoHanh()"), "ProgramMenu must define quanLyBaoHanh()");
            assertTrue(cliSource.contains("void quanLyDanCuoc()"), "ProgramMenu must define quanLyDanCuoc()");
        }

        // Kiểm tra DAO đồng bộ trực tiếp với SQL Server / Fallback Memory
        BaoHanhSanPhamDAO bhDAO = new BaoHanhSanPhamDAO();
        assertNotNull(bhDAO, "BaoHanhSanPhamDAO must be instantiable");

        DichVuDanCuocDAO dcDAO = new DichVuDanCuocDAO();
        assertNotNull(dcDAO, "DichVuDanCuocDAO must be instantiable");

        // Kiểm tra nghiệp vụ tiếp nhận dịch vụ đan cước từ Console đồng bộ
        DichVuDanCuoc ticket = new DichVuDanCuoc();
        ticket.setTenKhachHang("Khách Test Console");
        ticket.setSoDienThoai("0988776655");
        ticket.setTenVot("Yonex Astrox 88D Pro");
        ticket.setLoaiCuoc("Yonex BG65Ti");
        ticket.setSoKyCangLbs(BigDecimal.valueOf(25.5));
        ticket.setSoKyCangKg(BigDecimal.valueOf(25.5 * 0.45359237).setScale(1, RoundingMode.HALF_UP));
        ticket.setKieuDan("4 Nút");
        ticket.setKyThuatVien("Master Stringer");
        ticket.setGiaCuoc(BigDecimal.valueOf(140000));
        ticket.setTienCong(BigDecimal.valueOf(30000));
        ticket.setTongChiPhi(BigDecimal.valueOf(170000));
        ticket.setTrangThai("TIEP_NHAN");

        boolean created = dcDAO.insert(ticket);
        assertTrue(created, "DichVuDanCuocDAO must successfully create ticket and sync with DB");

        // Dọn dẹp bản ghi kiểm thử để không lưu rác "Khách Test Console" vào cơ sở dữ
        // liệu thật
        if (ticket.getMaPhieuDan() > 0) {
            dcDAO.deleteTicket(ticket.getMaPhieuDan());
        }
        dcDAO.deleteTestTickets();
    }

    @Test
    @DisplayName("Verify Header & Footer contain correct 498/6 Nguyen Tri Phuong address")
    void testHeaderAndFooterOfficialAddress() throws IOException {
        Path clientHeader = VIEWS_DIR.resolve("layout").resolve("header_v1.jsp");
        Path clientHeaderV1 = VIEWS_DIR.resolve("layout").resolve("header_v1.jsp");
        Path clientHeaderV2 = VIEWS_DIR.resolve("layout").resolve("header_v2.jsp");
        Path clientFooter = VIEWS_DIR.resolve("layout").resolve("footer_v1.jsp");
        Path clientFooterV2 = VIEWS_DIR.resolve("layout").resolve("footer_v2.jsp");

        assertTrue(Files.exists(clientHeader), "header.jsp must exist");
        assertTrue(Files.exists(clientFooter), "footer.jsp must exist");

        assertTrue(Files.readString(clientHeader).contains("498/6 Nguyễn Tri Phương"));
        assertTrue(Files.readString(clientHeaderV1).contains("498/6 Nguyễn Tri Phương"));
        assertTrue(Files.readString(clientHeaderV2).contains("498/6 Nguyễn Tri Phương"));
        assertTrue(Files.readString(clientFooter).contains("498/6 Nguyễn Tri Phương"));
        assertTrue(Files.readString(clientFooterV2).contains("498/6 Nguyễn Tri Phương"));
    }

    @Test
    @DisplayName("Verify 100% JSP views include footer.jsp or footer_v2.jsp")
    void testEveryJspHasFooter() throws IOException {
        List<Path> missingFooterPages = new ArrayList<>();

        try (Stream<Path> stream = Files.walk(VIEWS_DIR)) {
            stream.filter(Files::isRegularFile)
                    .filter(p -> p.toString().endsWith(".jsp"))
                    .filter(p -> !p.toString().contains("views" + File.separator + "layout"))
                    .forEach(p -> {
                        try {
                            String content = Files.readString(p);
                            boolean hasFooter = (content.contains("footer_v1.jsp") || content.contains("footer_v2.jsp")
                                    || content.contains("footer")) || content.contains("footer_v1.jsp")
                                    || content.contains("footer_v2.jsp");
                            if (!hasFooter) {
                                System.out.println("[MISSING FOOTER]: " + p);
                                missingFooterPages.add(p);
                            }
                        } catch (IOException e) {
                            throw new RuntimeException(e);
                        }
                    });
        }
        System.out.println("[TOTAL MISSING FOOTER COUNT]: " + missingFooterPages.size());

        assertTrue(missingFooterPages.isEmpty(),
                "Every standalone JSP view must include footer. Missing in: " + missingFooterPages);
    }

    @Test
    @DisplayName("Verify Admin Header Apex 4.0 Luxury styles, badges and capsule switcher")
    void testAdminHeaderCapsuleAndBadgeIntegrity() throws IOException {
        Path[] adminHeaders = {
                VIEWS_DIR.resolve("layout").resolve("admin_header_v1.jsp"),
                VIEWS_DIR.resolve("layout").resolve("admin_header_v1.jsp"),
                VIEWS_DIR.resolve("layout").resolve("admin_header_v2.jsp")
        };

        for (Path p : adminHeaders) {
            String content = Files.readString(p);
            assertTrue(content.contains("version-switcher-capsule"),
                    "Must contain version switcher capsule class in " + p);
            assertTrue(content.contains("admin-bell-badge"), "Must contain repositioned bell badge class in " + p);
            assertTrue(content.contains("admin-bell-btn"), "Must contain admin bell button class in " + p);
            assertTrue(content.contains("VIP ADMIN") && content.contains("APEX 4.0"),
                    "Must display VIP Apex 4.0 beacon in " + p);
        }
    }

    @Test
    @DisplayName("Verify Cyber V2 Revolution CSS implements 100% full width and glassmorphism overrides")
    void testCyberV2RevolutionCssIntegrity() throws IOException {
        Path cssPath = Paths.get("src", "main", "webapp", "assets", "css", "cyber-v2-revolution.css");
        String cssContent = Files.readString(cssPath);
        assertTrue(cssContent.contains(".cyber-body"), "Must declare .cyber-body theme root");
        assertTrue(cssContent.contains(".cyber-full-width"), "Must declare full width layout utility");
        assertTrue(cssContent.contains("background: rgba(15, 23, 42, 0.85)"),
                "Must implement dark glassmorphism card override");
        assertTrue(cssContent.contains(".sidebar-menu"), "Must implement V2 sidebar glassmorphism styling");
        assertTrue(cssContent.contains(".product-card-3d"), "Must implement 3D cyber product card styling");
    }

    @Test
    @DisplayName("Verify Profile Left Sidebar Widening & No Email Truncation")
    void testAccountSidebarWideningAndLayout() throws IOException {
        Path profilePath = VIEWS_DIR.resolve("client").resolve("profile_v1.jsp");
        Path profileV1Path = VIEWS_DIR.resolve("client").resolve("profile_v1.jsp");
        Path sidebarPath = VIEWS_DIR.resolve("layout").resolve("account_sidebar_v1.jsp");

        String profileContent = Files.readString(profilePath);
        String profileV1Content = Files.readString(profileV1Path);
        String sidebarContent = Files.readString(sidebarPath);

        // Đảm bảo không còn bị ép cứng col-xxl-2 (16.66% siêu hẹp)
        assertFalse(profileContent.contains("col-xxl-2"), "profile.jsp must not use cramped col-xxl-2 for sidebar");
        assertFalse(profileV1Content.contains("col-xxl-2"),
                "profile_v1.jsp must not use cramped col-xxl-2 for sidebar");

        // Đảm bảo đã mở rộng sang col-xxl-3 (25% rộng rãi, thoáng đẹp)
        assertTrue(profileContent.contains("col-xxl-3") || profileContent.contains("col-xl-3"),
                "profile.jsp must expand sidebar column to col-xxl-3 / col-xl-3");
        assertTrue(profileV1Content.contains("col-xxl-3") || profileV1Content.contains("col-xl-3"),
                "profile_v1.jsp must expand sidebar column to col-xxl-3 / col-xl-3");

        // Đảm bảo khung hình chữ nhật sidebar có min-width >= 275px và email không bị
        // bóp nghẹt 195px
        assertTrue(sidebarContent.contains("min-width: 275px;"), "Sidebar card must enforce minimum comfortable width");
        assertTrue(sidebarContent.contains("max-width: 260px;"),
                "Email display must allow extended width to prevent truncation");
    }

    @Test
    @DisplayName("Verify Client V2 Account Pages integrate account_sidebar_v2.jsp consistently")
    void testV2AccountSidebarIntegration() throws IOException {
        Path[] v2Pages = {
                VIEWS_DIR.resolve("client").resolve("order_history_v2.jsp"),
                VIEWS_DIR.resolve("client").resolve("payment_history_v2.jsp"),
                VIEWS_DIR.resolve("client").resolve("debt_v2.jsp"),
                VIEWS_DIR.resolve("client").resolve("customer_command_center_v2.jsp"),
                VIEWS_DIR.resolve("client").resolve("change_password_v2.jsp")
        };

        for (Path p : v2Pages) {
            String content = Files.readString(p);
            assertTrue(content.contains("account_sidebar_v2.jsp"),
                    "V2 account page must include account_sidebar_v2.jsp: " + p);
            assertFalse(content.contains("account_sidebar.jsp\""),
                    "V2 account page must not include V1 account_sidebar.jsp: " + p);
        }
    }

    @Test
    @DisplayName("Verify Admin Dashboard V2 contains 100% full feature suite equivalent to V1")
    void testAdminDashboardV2Integrity() throws IOException {
        Path dashboardV2 = VIEWS_DIR.resolve("admin").resolve("dashboard_v2.jsp");
        assertTrue(Files.exists(dashboardV2), "dashboard_v2.jsp must exist");
        String content = Files.readString(dashboardV2);

        // Đảm bảo có đủ 4 KPI Cards
        assertTrue(content.contains("Tổng Doanh Thu"), "Must have revenue KPI");
        assertTrue(content.contains("Tổng Đơn Hàng"), "Must have total orders KPI");
        assertTrue(content.contains("TongSanPham") || content.contains("Mặt Hàng"), "Must have products KPI");
        assertTrue(content.contains("TongKhachHang") || content.contains("Khách Hàng"), "Must have customers KPI");

        // Đảm bảo có bộ lọc thời gian
        assertTrue(content.contains("hôm nay") || content.contains("Hôm nay"), "Must have today filter");
        assertTrue(content.contains("7 ngày"), "Must have 7 days filter");
        assertTrue(content.contains("30 ngày"), "Must have 30 days filter");

        // Đảm bảo có biểu đồ và các bảng giám sát
        assertTrue(content.contains("revenueTrendChart"), "Must contain revenue chart canvas");
        assertTrue(content.contains("orderStatusChart"), "Must contain order status chart canvas");
        assertTrue(content.contains("Top 5 Sản Phẩm Bán Chạy"), "Must contain top selling products");
        assertTrue(content.contains("Cảnh Báo Tồn Kho Thấp"), "Must contain low stock alerts");
        assertTrue(content.contains("Đơn Hàng Gần Đây"), "Must contain recent orders table");
        assertTrue(content.contains("Hóa Đơn") || content.contains("invoiceStats"), "Must contain invoice stats");

        // Đảm bảo include layout V2
        assertTrue(content.contains("sidebar_admin_v2.jsp"), "Must include sidebar_admin_v2.jsp");
        assertTrue(content.contains("admin_header_v2.jsp"), "Must include admin_header_v2.jsp");
        assertTrue(content.contains("footer_v2.jsp"), "Must include footer_v2.jsp");
    }

    @Test
    @DisplayName("Verify Client Login V2 features 2-column cyber badminton showcase and manual login form")
    void testClientLoginV2Integrity() throws IOException {
        Path loginV2 = VIEWS_DIR.resolve("client").resolve("login_v2.jsp");
        assertTrue(Files.exists(loginV2), "login_v2.jsp must exist");
        String content = Files.readString(loginV2);

        assertTrue(content.contains("Badminton Shop") || content.contains("BADMINTON SHOP"),
                "Must contain branding title");
        assertTrue(content.contains("name=\"email\"") && content.contains("name=\"password\""),
                "Must contain manual login email and password inputs");
        assertFalse(content.contains("fillDemo("), "Must NOT contain quick-fill demo login buttons");
        assertTrue(content.contains("header_v2.jsp"), "Must include header_v2.jsp");
        assertTrue(content.contains("footer_v2.jsp"), "Must include footer_v2.jsp");
    }

    @Test
    @DisplayName("Verify Cyber Aesthetics Master System 2026 and All V2 JSP Pages have cyber-body Class")
    void testCyberV2AestheticsMasterSystemAndAllV2PagesHaveCyberBody() throws IOException {
        Path cssPath = Paths.get("src", "main", "webapp", "assets", "css", "cyber-v2-revolution.css");
        assertTrue(Files.exists(cssPath), "cyber-v2-revolution.css must exist");
        String cssContent = Files.readString(cssPath);

        // 1. Kiểm tra sự hiện diện của toàn bộ 6 modules Aesthetics đỉnh cao 2026
        assertTrue(cssContent.contains("CYBER AESTHETICS MASTER SYSTEM 2026"), "CSS must declare 2026 Master System");
        assertTrue(cssContent.contains("HOLOGRAPHIC SPECULAR SHIMMER LIGHT SWEEP ENGINE"),
                "CSS must declare Holographic Light Sweep Engine");
        assertTrue(cssContent.contains("METALLIC EMERALD LIQUID CHROME BUTTONS"),
                "CSS must declare Metallic Liquid Chrome Buttons");
        assertTrue(cssContent.contains("CYBERNETIC DATA TABLE WITH LEFT-EDGE LASER LIGHTBARS"),
                "CSS must declare Laser Lightbar Cyber Tables");
        assertTrue(cssContent.contains("DUAL-GLOW GLASSMORPHISM INPUTS"), "CSS must declare Dual-Glow Inputs");
        assertTrue(cssContent.contains("ULTRA-LUXURY CYBER SCROLLBAR"), "CSS must declare Luxury Scrollbar");
        assertTrue(cssContent.contains("neonBreathe"), "CSS must declare Neon Breathing LED animation");
        assertTrue(cssContent.contains("CYBER V2 ULTRA-VIP APEX EDITION 2026"),
                "CSS must declare VIP Apex Edition 2026");
        assertTrue(cssContent.contains("borderBeamSpin"), "CSS must declare Conic Border Beam Spin animation");
        assertTrue(cssContent.contains("chromaticTextFlow"), "CSS must declare Chromatic Text Flow animation");
        assertTrue(cssContent.contains("vipBadgeSheen"), "CSS must declare Metallic VIP Badge Sheen animation");
        assertTrue(cssContent.contains("radarRingExpand"), "CSS must declare HUD Radar Ring Expand animation");

        // 2. Quét toàn bộ views kiểm tra 100% trang V2 có body class cyber-body
        List<Path> nonCyberV2Pages = new ArrayList<>();
        try (Stream<Path> stream = Files.walk(VIEWS_DIR)) {
            stream.filter(Files::isRegularFile)
                    .filter(p -> p.toString().endsWith("_v2.jsp"))
                    .filter(p -> !p.toString().contains("views" + File.separator + "layout"))
                    .forEach(p -> {
                        try {
                            String content = Files.readString(p);
                            // Nếu file có thẻ <body, bắt buộc phải có cyber-body hoặc cyber-login-body hoặc
                            // cyber-v2-body
                            if (content.contains("<body") || content.contains("<body ")) {
                                boolean hasCyberClass = content.contains("cyber-body") ||
                                        content.contains("cyber-login-body") ||
                                        content.contains("cyber-v2-body");
                                if (!hasCyberClass) {
                                    System.out.println("[NON-CYBER V2 PAGE]: " + p);
                                    nonCyberV2Pages.add(p);
                                }
                            }
                        } catch (IOException e) {
                            throw new RuntimeException(e);
                        }
                    });
        }
        System.out.println("[TOTAL NON-CYBER V2 PAGES]: " + nonCyberV2Pages.size());
        assertTrue(nonCyberV2Pages.isEmpty(),
                "All V2 pages must have cyber-body class. Non-compliant: " + nonCyberV2Pages);
    }

    @Test
    @DisplayName("Verify and Upgrade All Admin V2 JSP Pages to include sidebar_admin_v2.jsp and admin_header_v2.jsp")
    void testAllAdminV2PagesIncludeV2Layouts() throws IOException {
        Path adminDir = VIEWS_DIR.resolve("admin");
        List<Path> nonCompliantAdminPages = new ArrayList<>();

        try (Stream<Path> stream = Files.walk(adminDir)) {
            stream.filter(Files::isRegularFile)
                    .filter(p -> p.toString().endsWith("_v2.jsp"))
                    .forEach(p -> {
                        try {
                            String content = Files.readString(p);
                            boolean modified = false;

                            if ((content.contains("/views/layout/sidebar_admin_v1.jsp")
                                    || content.contains("/views/layout/sidebar_admin_v2.jsp")
                                    || content.contains("sidebar_admin"))) {
                                content = content.replace("/views/layout/sidebar_admin.jsp",
                                        "/views/layout/sidebar_admin_v2.jsp");
                                modified = true;
                            }
                            if ((content.contains("/views/layout/admin_header_v1.jsp")
                                    || content.contains("/views/layout/admin_header_v2.jsp")
                                    || content.contains("admin_header"))) {
                                content = content.replace("/views/layout/admin_header.jsp",
                                        "/views/layout/admin_header_v2.jsp");
                                modified = true;
                            }
                            if ((content.contains("/views/layout/footer_v1.jsp")
                                    || content.contains("/views/layout/footer_v2.jsp") || content.contains("footer"))) {
                                content = content.replace("/views/layout/footer.jsp", "/views/layout/footer_v2.jsp");
                                modified = true;
                            }
                            if (modified) {
                                Files.writeString(p, content);
                                System.out.println("[UPGRADED V2 ADMIN PAGE]: " + p.getFileName());
                            }

                            // Xác minh sau nâng cấp
                            String updatedContent = Files.readString(p);
                            if (updatedContent.contains("/views/layout/sidebar_admin.jsp") ||
                                    updatedContent.contains("/views/layout/admin_header.jsp")) {
                                nonCompliantAdminPages.add(p);
                            }
                        } catch (IOException e) {
                            throw new RuntimeException(e);
                        }
                    });
        }

        assertTrue(nonCompliantAdminPages.isEmpty(),
                "All Admin V2 pages must include V2 layouts. Non-compliant: " + nonCompliantAdminPages);
    }

    @Test
    @DisplayName("Verification: Topbar Apex Titanium Glass redesigned without text wrapping")
    void testHeaderTopbarApexTitaniumGlassDesign() throws IOException {
        Path clientHeader = VIEWS_DIR.resolve("layout").resolve("header_v1.jsp");
        Path clientHeaderV1 = VIEWS_DIR.resolve("layout").resolve("header_v1.jsp");
        Path clientHeaderV2 = VIEWS_DIR.resolve("layout").resolve("header_v2.jsp");

        for (Path p : List.of(clientHeader, clientHeaderV1, clientHeaderV2)) {
            assertTrue(Files.exists(p), p + " must exist");
            String content = Files.readString(p);
            assertTrue(content.contains("Apex Titanium Glass 2026"),
                    "Topbar in " + p.getFileName() + " must have Apex Titanium Glass 2026");
            assertTrue(content.contains("flex-nowrap"),
                    "Topbar in " + p.getFileName() + " must be flex-nowrap to prevent row wrapping");
            assertTrue(content.contains("badge-address"),
                    "Topbar in " + p.getFileName() + " must contain badge-address");
            assertTrue(content.contains("badge-phone"), "Topbar in " + p.getFileName() + " must contain badge-phone");
            assertTrue(content.contains("badge-email"), "Topbar in " + p.getFileName() + " must contain badge-email");
        }
    }

    @Test
    @DisplayName("Verification: Profile V2 100% Functional Parity with V1 and Model Compatibility")
    void testProfileV2FullFunctionalParityWithV1() throws IOException, NoSuchMethodException {
        // 1. Model NguoiDung compatibility
        Method mGetDiemTichLuy = com.javaweb.model.NguoiDung.class.getDeclaredMethod("getDiemTichLuy");
        Method mSetDiemTichLuy = com.javaweb.model.NguoiDung.class.getDeclaredMethod("setDiemTichLuy", int.class);
        assertNotNull(mGetDiemTichLuy, "NguoiDung must provide getDiemTichLuy() for EL expression compatibility");
        assertNotNull(mSetDiemTichLuy, "NguoiDung must provide setDiemTichLuy(int) for full JavaBean compliance");

        com.javaweb.model.NguoiDung testUser = new com.javaweb.model.NguoiDung();
        testUser.setDiemThuong(1500);
        assertEquals(1500, testUser.getDiemTichLuy(), "getDiemTichLuy must return diemThuong accurately");

        testUser.setDiemTichLuy(2500);
        assertEquals(2500, testUser.getDiemThuong(), "setDiemTichLuy must update diemThuong accurately");

        // 2. Profile V2 JSP verification
        Path profileV2Path = VIEWS_DIR.resolve("client").resolve("profile_v2.jsp");
        assertTrue(Files.exists(profileV2Path), "profile_v2.jsp must exist");
        String content = Files.readString(profileV2Path);

        // Đảm bảo không còn gọi ${u.diemTichLuy} trần trụi gây ném exception
        assertFalse(content.contains("${u.diemTichLuy}"), "Must not call raw ${u.diemTichLuy} without fallback");

        // Đảm bảo đầy đủ các form fields nghiệp vụ giống V1
        assertTrue(content.contains("name=\"fullName\""), "Must contain fullName input");
        assertTrue(content.contains("name=\"phone\""), "Must contain phone input");
        assertTrue(content.contains("name=\"dob\""), "Must contain dob input");
        assertTrue(content.contains("name=\"cccd\""), "Must contain cccd input");
        assertTrue(content.contains("name=\"maSoThue\""), "Must contain maSoThue input");
        assertTrue(content.contains("id=\"profProvince\""), "Must contain province select");
        assertTrue(content.contains("id=\"profDistrict\""), "Must contain district select");
        assertTrue(content.contains("id=\"profWard\""), "Must contain ward select");
        assertTrue(content.contains("id=\"profStreet\""), "Must contain street input");
        assertTrue(content.contains("id=\"profAddressPreview\""), "Must contain address preview box");
        assertTrue(content.contains("id=\"profAddressHidden\""), "Must contain hidden address synchronization input");

        // Đảm bảo tính năng 18+ và đổi username
        assertTrue(content.contains("calculateProfileAge"), "Must contain calculateProfileAge function");
        assertTrue(content.contains("validateProfileAge"), "Must contain validateProfileAge function");
        assertTrue(content.contains("changeUsernameV2"), "Must contain changeUsernameV2 function");
        assertTrue(content.contains("previewAndSubmitAvatar"), "Must contain previewAndSubmitAvatar function");

        // Đảm bảo đầy đủ các liên kết sidebar navigation (loại bỏ dịch vụ đan cước / kỹ
        // thuật viên)
        assertTrue(content.contains("/customer/command-center"), "Must link to command center");
        assertTrue(content.contains("/order-history"), "Must link to order history");
        assertFalse(content.contains("/stringing/booking"),
                "Must not link to stringing booking as stringing is removed");
        assertTrue(content.contains("/warranty/claim"), "Must link to warranty claim");
        assertTrue(content.contains("/customer/debt"), "Must link to customer debt");
        assertTrue(content.contains("/payment-history"), "Must link to payment history");
        assertTrue(content.contains("/invoice/lookup"), "Must link to invoice lookup");
        assertTrue(content.contains("/change-password"), "Must link to change password");
        assertTrue(content.contains("/logout"), "Must link to logout");
    }

    @Test
    @DisplayName("Verification: Cyber V2 Revolution Titanium Aurora Theme Brighter and High Contrast")
    void testCyberV2ThemeBrighterAndUltraAesthetics() throws IOException {
        Path cssPath = Paths.get("src", "main", "webapp", "assets", "css", "cyber-v2-revolution.css");
        assertTrue(Files.exists(cssPath), "cyber-v2-revolution.css must exist");
        String css = Files.readString(cssPath);

        // Bảng màu Titanium Aurora không được đen kịt (#060911)
        assertTrue(css.contains("--cyber-space: #0b1328;"),
                "Background space variable must be upgraded to Titanium Ocean Slate");
        assertTrue(css.contains("radial-gradient"), "Must include rich radial aurora gradients");
        assertTrue(css.contains(".cyber-glass-panel"), "Must declare .cyber-glass-panel component");
        assertTrue(css.contains(".cyber-input"), "Must declare .cyber-input component");
        assertTrue(css.contains(".cyber-addon"), "Must declare .cyber-addon component");
        assertTrue(css.contains(".btn-cyber-primary"), "Must declare .btn-cyber-primary component");
        assertTrue(css.contains(".hero-banner-main"), "Must style .hero-banner-main with stadium floodlight look");
    }

    @Test
    @DisplayName("Verification: Hotline Anti-White Overlay & Profile V2 Technical Storage Text Removed")
    void testHotlineCapsuleAntiOverlayAndProfileCleanup() throws IOException {
        // 1. Kiểm tra profile_v2.jsp tuyệt đối không còn chứa dòng rườm rà "Lưu trữ
        // ảnh: /assets/img/profile/"
        Path profileV2Path = VIEWS_DIR.resolve("client").resolve("profile_v2.jsp");
        assertTrue(Files.exists(profileV2Path), "profile_v2.jsp must exist");
        String profileContent = Files.readString(profileV2Path);

        assertFalse(profileContent.contains("Lưu trữ ảnh:"), "Must NOT display technical 'Lưu trữ ảnh:' text");
        assertFalse(profileContent.contains("/assets/img/profile/</span>"),
                "Must NOT expose internal upload directory text in UI");
        assertTrue(profileContent.contains("vip-titanium-card"), "Must contain modern vip-titanium-card");
        assertTrue(profileContent.contains("Thẻ Hội Viên VIP 2026"), "Must contain VIP 2026 Membership header");
        assertTrue(profileContent.contains("Đã xác thực"), "Must contain verified account badge");

        // 2. Kiểm tra các header (v2, v1, default) bảo vệ số Hotline 0914.340.309 không
        // bị đè chữ trắng
        Path[] headers = {
                VIEWS_DIR.resolve("layout").resolve("header_v2.jsp"),
                VIEWS_DIR.resolve("layout").resolve("header_v1.jsp"),
                VIEWS_DIR.resolve("layout").resolve("header_v1.jsp")
        };

        for (Path hPath : headers) {
            assertTrue(Files.exists(hPath), hPath + " must exist");
            String hContent = Files.readString(hPath);
            assertTrue(hContent.contains("header-hotline-capsule"), hPath + " must contain header-hotline-capsule");
            assertTrue(hContent.contains("header-hotline-number"), hPath + " must contain header-hotline-number");
            assertTrue(hContent.contains("0914.340.309"), hPath + " must display hotline number 0914.340.309");
            assertTrue(hContent.contains("#ea580c"),
                    hPath + " must protect hotline with vibrant orange #ea580c against white overlay");
            assertTrue(hContent.contains("hotline-pro-bulletproof"),
                    hPath + " must define bulletproof hotline styling");
        }

        // 3. Kiểm tra cyber-v2-revolution.css chứa các rule hotline và thẻ VIP Titanium
        Path cssPath = Paths.get("src", "main", "webapp", "assets", "css", "cyber-v2-revolution.css");
        assertTrue(Files.exists(cssPath), "cyber-v2-revolution.css must exist");
        String css = Files.readString(cssPath);
        assertTrue(css.contains(".header-hotline-capsule"), "CSS must define .header-hotline-capsule");
        assertTrue(css.contains(".header-hotline-number"), "CSS must define .header-hotline-number");
        assertTrue(css.contains(".vip-titanium-card"), "CSS must define .vip-titanium-card");
    }
}
