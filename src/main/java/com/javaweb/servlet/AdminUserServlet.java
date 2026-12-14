package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.ProvinceService;
import com.javaweb.utils.ValidationUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * FR-26: Quản lý người dùng đầy đủ Full CRUD cho Quản trị viên (Admin).
 * Hỗ trợ Thêm mới, Chỉnh sửa, Xem danh sách, Đổi quyền, Khóa/Mở khóa, Xóa an
 * toàn.
 */
@WebServlet(name = "AdminUserServlet", urlPatterns = { "/admin/users" })
public class AdminUserServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        if (!currentUser.isAdmin() && !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Admin role required");
            return;
        }

        String keyword = request.getParameter("keyword");
        List<NguoiDung> users;
        if (keyword != null && !keyword.trim().isEmpty()) {
            users = userDAO.searchUsers(keyword.trim());
            request.setAttribute("keyword", keyword);
        } else {
            users = userDAO.getAllUsers();
        }
        request.setAttribute("users", users);
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_user")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        if (!currentUser.isAdmin() && !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Admin role required");
            return;
        }

        // Validate CSRF Token
        String sessionCsrf = (String) session.getAttribute("csrfToken");
        String requestCsrf = request.getParameter("csrfToken");
        if (sessionCsrf == null || requestCsrf == null || !sessionCsrf.equals(requestCsrf)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("create".equals(action)) {
                String hoTen = request.getParameter("hoTen");
                String email = request.getParameter("email");
                String matKhau = request.getParameter("matKhau");
                String soDienThoai = request.getParameter("soDienThoai");
                String diaChi = request.getParameter("diaChi");
                String cccd = request.getParameter("cccd");
                String vaiTro = request.getParameter("vaiTro");
                String trangThai = request.getParameter("trangThai");
                String diemThuongStr = request.getParameter("diemThuong");

                if (hoTen == null || hoTen.trim().isEmpty() ||
                        email == null || email.trim().isEmpty() ||
                        matKhau == null || matKhau.trim().isEmpty() ||
                        soDienThoai == null || soDienThoai.trim().isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=missing_fields");
                    return;
                }

                hoTen = hoTen.trim();
                email = email.trim();
                soDienThoai = soDienThoai.trim();
                String province = request.getParameter("province");
                String ward = request.getParameter("ward");
                String street = request.getParameter("street");
                String district = request.getParameter("district");
                if (province != null && !province.trim().isEmpty()) {
                    diaChi = ProvinceService.getInstance().formatAddressWithHistoricalSupport(street, ward, district,
                            province);
                } else {
                    diaChi = diaChi != null ? diaChi.trim() : "";
                }
                cccd = cccd != null ? cccd.trim() : "";
                vaiTro = ("Admin".equalsIgnoreCase(vaiTro)) ? "Admin" : "Customer";
                trangThai = ("Locked".equalsIgnoreCase(trangThai)) ? "Locked" : "Active";
                int diemThuong = 0;
                try {
                    if (diemThuongStr != null && !diemThuongStr.trim().isEmpty()) {
                        diemThuong = Integer.parseInt(diemThuongStr.trim());
                    }
                } catch (Exception ignored) {
                }

                // Validate phone
                if (!ValidationUtils.isValidPhone(soDienThoai)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_phone");
                    return;
                }

                // Validate password
                if (!ValidationUtils.isValidPassword(matKhau)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=password_invalid");
                    return;
                }

                // Check duplicate email
                if (userDAO.checkEmailExist(email)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=email_exists");
                    return;
                }

                // Check duplicate phone (Admin phone exception rule)
                if (!userDAO.checkPhoneAvailable(soDienThoai, 0, vaiTro)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=phone_exists");
                    return;
                }

                // CCCD validation if provided
                if (!cccd.isEmpty() && !cccd.matches("^[0-9]{12}$")) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_cccd");
                    return;
                }

                // Mã số thuế (MST)
                String maSoThue = request.getParameter("maSoThue");
                if (maSoThue == null || maSoThue.trim().isEmpty()) {
                    maSoThue = request.getParameter("MST");
                }
                if ((maSoThue == null || maSoThue.trim().isEmpty()) && !cccd.isEmpty()) {
                    maSoThue = cccd;
                }
                if (maSoThue != null && !maSoThue.trim().isEmpty()) {
                    maSoThue = maSoThue.trim().toUpperCase();
                    if (!ValidationUtils.isValidTaxCode(maSoThue)) {
                        response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_mst");
                        return;
                    }
                } else {
                    maSoThue = null;
                }

                NguoiDung newUser = new NguoiDung();
                newUser.setHoTen(hoTen);
                newUser.setEmail(email);
                newUser.setMatKhau(matKhau); // Plaintext compatible
                newUser.setSoDienThoai(soDienThoai);
                newUser.setDiaChi(diaChi);
                newUser.setCccd(cccd.isEmpty() ? null : cccd);
                newUser.setMaSoThue(maSoThue);
                newUser.setVaiTro(vaiTro);
                newUser.setTrangThai(trangThai);
                newUser.setDiemThuong(diemThuong);

                String dobStr = request.getParameter("dob");
                if (dobStr == null || dobStr.trim().isEmpty()) {
                    dobStr = request.getParameter("ngaySinh");
                }
                if (dobStr != null && !dobStr.trim().isEmpty()) {
                    try {
                        newUser.setNgaySinh(java.sql.Date.valueOf(dobStr.trim()));
                    } catch (Exception ignored) {
                    }
                }

                boolean success = userDAO.insertUserByAdmin(newUser);
                if (success) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?message=created");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=create_failed");
                }
                return;

            } else if ("update".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String hoTen = request.getParameter("hoTen");
                String email = request.getParameter("email");
                String matKhau = request.getParameter("matKhau"); // Optional
                String soDienThoai = request.getParameter("soDienThoai");
                String diaChi = request.getParameter("diaChi");
                String cccd = request.getParameter("cccd");
                String vaiTro = request.getParameter("vaiTro");
                String trangThai = request.getParameter("trangThai");

                if (hoTen == null || hoTen.trim().isEmpty() ||
                        email == null || email.trim().isEmpty() ||
                        soDienThoai == null || soDienThoai.trim().isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=missing_fields");
                    return;
                }

                hoTen = hoTen.trim();
                email = email.trim();
                soDienThoai = soDienThoai.trim();
                String province = request.getParameter("province");
                String ward = request.getParameter("ward");
                String street = request.getParameter("street");
                String district = request.getParameter("district");
                if (province != null && !province.trim().isEmpty()) {
                    diaChi = ProvinceService.getInstance().formatAddressWithHistoricalSupport(street, ward, district,
                            province);
                } else {
                    diaChi = diaChi != null ? diaChi.trim() : "";
                }
                cccd = cccd != null ? cccd.trim() : "";
                vaiTro = ("Admin".equalsIgnoreCase(vaiTro)) ? "Admin" : "Customer";
                trangThai = ("Locked".equalsIgnoreCase(trangThai)) ? "Locked" : "Active";

                // Self-demotion & Self-lockout Defense
                NguoiDung curAdmin = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
                if (curAdmin != null && curAdmin.getMaNguoiDung() == id) {
                    if (!"Admin".equalsIgnoreCase(vaiTro)) {
                        response.sendRedirect(request.getContextPath() + "/admin/users?error=self_demote_forbidden");
                        return;
                    }
                    if ("Locked".equalsIgnoreCase(trangThai)) {
                        response.sendRedirect(request.getContextPath() + "/admin/users?error=self_lock_forbidden");
                        return;
                    }
                }

                // Validate phone
                if (!ValidationUtils.isValidPhone(soDienThoai)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_phone");
                    return;
                }

                // Check duplicate email
                NguoiDung existingByEmail = userDAO.findByEmail(email);
                if (existingByEmail != null && existingByEmail.getMaNguoiDung() != id) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=email_exists");
                    return;
                }

                // Check duplicate phone (Admin phone exception rule)
                if (!userDAO.checkPhoneAvailable(soDienThoai, id, vaiTro)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=phone_exists");
                    return;
                }

                // CCCD validation if provided
                if (!cccd.isEmpty() && !cccd.matches("^[0-9]{12}$")) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_cccd");
                    return;
                }

                // Mã số thuế (MST)
                String maSoThue = request.getParameter("maSoThue");
                if (maSoThue == null || maSoThue.trim().isEmpty()) {
                    maSoThue = request.getParameter("MST");
                }
                if ((maSoThue == null || maSoThue.trim().isEmpty()) && !cccd.isEmpty()) {
                    maSoThue = cccd;
                }
                if (maSoThue != null && !maSoThue.trim().isEmpty()) {
                    maSoThue = maSoThue.trim().toUpperCase();
                    if (!ValidationUtils.isValidTaxCode(maSoThue)) {
                        response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_mst");
                        return;
                    }
                } else {
                    maSoThue = null;
                }

                if (matKhau != null && !matKhau.trim().isEmpty()) {
                    if (!ValidationUtils.isValidPassword(matKhau.trim())) {
                        response.sendRedirect(request.getContextPath() + "/admin/users?error=password_invalid");
                        return;
                    }
                }

                NguoiDung updateUser = new NguoiDung();
                updateUser.setMaNguoiDung(id);
                updateUser.setHoTen(hoTen);
                updateUser.setEmail(email);
                if (matKhau != null && !matKhau.trim().isEmpty()) {
                    updateUser.setMatKhau(matKhau.trim());
                } else {
                    updateUser.setMatKhau(null); // Keep old password
                }
                updateUser.setSoDienThoai(soDienThoai);
                updateUser.setDiaChi(diaChi);
                updateUser.setCccd(cccd.isEmpty() ? null : cccd);
                updateUser.setMaSoThue(maSoThue);
                updateUser.setVaiTro(vaiTro);
                updateUser.setTrangThai(trangThai);

                String dobStr = request.getParameter("dob");
                if (dobStr == null || dobStr.trim().isEmpty()) {
                    dobStr = request.getParameter("ngaySinh");
                }
                if (dobStr != null && !dobStr.trim().isEmpty()) {
                    try {
                        updateUser.setNgaySinh(java.sql.Date.valueOf(dobStr.trim()));
                    } catch (Exception ignored) {
                    }
                }

                boolean success = userDAO.updateUserByAdmin(updateUser);
                if (success) {
                    // Đồng bộ MST sang các hóa đơn bán hàng snapshot nếu là Customer
                    try {
                        new com.javaweb.dao.HoaDonDAO().syncCustomerTaxCode(updateUser.getMaNguoiDung(),
                                updateUser.getMaSoThue());
                    } catch (Exception ignored) {
                    }
                    response.sendRedirect(request.getContextPath() + "/admin/users?message=updated");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=update_failed");
                }
                return;

            } else if ("toggleStatus".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String status = request.getParameter("status");
                NguoiDung curAdmin = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
                if (curAdmin != null && curAdmin.getMaNguoiDung() == id && "Locked".equalsIgnoreCase(status)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=self_lock_forbidden");
                    return;
                }
                boolean ok = userDAO.updateUserStatus(id, status);
                response.sendRedirect(
                        request.getContextPath() + "/admin/users?message=" + (ok ? "status_updated" : "update_failed"));
                return;
            } else if ("changeRole".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String role = request.getParameter("role");
                if (role == null || (!role.equalsIgnoreCase("Admin") && !role.equalsIgnoreCase("Customer"))) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_role");
                    return;
                }
                NguoiDung curAdmin = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
                if (curAdmin != null && curAdmin.getMaNguoiDung() == id && !"Admin".equalsIgnoreCase(role)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=self_demote_forbidden");
                    return;
                }
                boolean ok = userDAO.updateUserRole(id, role);
                response.sendRedirect(
                        request.getContextPath() + "/admin/users?message=" + (ok ? "role_updated" : "update_failed"));
                return;
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                NguoiDung curAdmin = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
                if (curAdmin != null && curAdmin.getMaNguoiDung() == id) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=self_delete_forbidden");
                    return;
                }
                if (userDAO.hasOrders(id)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=has_orders");
                } else {
                    boolean ok = userDAO.deleteUser(id);
                    response.sendRedirect(
                            request.getContextPath() + "/admin/users?message=" + (ok ? "deleted" : "delete_failed"));
                }
                return;
            } else if ("resetPassword".equals(action)) {
                int id;
                try {
                    id = Integer.parseInt(request.getParameter("id"));
                } catch (Exception e) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_id");
                    return;
                }

                NguoiDung target = userDAO.findById(id);
                if (target == null) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=user_not_found");
                    return;
                }

                String matKhau = request.getParameter("matKhau");
                String confirmPassword = request.getParameter("confirmPassword");

                if (matKhau == null || matKhau.isEmpty() || confirmPassword == null || confirmPassword.isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=password_missing");
                    return;
                }

                // Password rules: >= 8 chars, contains letter and number, case-sensitive, no
                // trim/normalize
                if (!ValidationUtils.isValidPassword(matKhau)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=password_invalid");
                    return;
                }

                if (!ValidationUtils.isPasswordMatching(matKhau, confirmPassword)) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=password_mismatch");
                    return;
                }

                boolean updated = userDAO.updatePassword(id, matKhau);
                if (updated) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?message=password_reset");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/users?error=reset_failed");
                }
                return;
            }
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/admin/users?error=invalid_data");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/admin/users");
    }
}
