with open('src/main/java/com/javaweb/servlet/InvoiceLookupServlet.java', 'r', encoding='utf-8') as f:
    content = f.read()

old_block = '''            // Quy định nghiệp vụ: Tài khoản PHẢI cung cấp MST cho trang web mới có thể xem được MST (Admin được miễn trừ)
            String userMst = currentUser.getMaSoThue();
            if (!isAdmin && (userMst == null || userMst.trim().isEmpty())) {
                request.setAttribute("needMstUpdate", true);
                request.setAttribute("errorMessageMst", "Tài khoản của bạn chưa cung cấp Mã Số Thuế cho hệ thống. Vui lòng cập nhật Mã Số Thuế trong phần Quản lý hồ sơ để có thể xem thông tin thuế và hóa đơn điện tử.");
            } else {
                userMst = (userMst != null) ? userMst.trim() : "";
                String searchMst = (mstParam != null && !mstParam.trim().isEmpty()) ? mstParam.trim() : (userMst.isEmpty() ? "0318999888" : userMst);

                // Chống IDOR: Khách hàng chỉ được phép tra cứu MST của chính mình, không được soi MST của người khác
                if (!isAdmin && !searchMst.equalsIgnoreCase(userMst)) {
                    request.setAttribute("errorMessageMst", "Mã Số Thuế [" + searchMst + "] không thuộc tài khoản của bạn. Vì lý do bảo mật, bạn chỉ được phép tra cứu Mã Số Thuế đã đăng ký trên hồ sơ của mình.");
                } else {'''

new_block = '''            // Quy định nghiệp vụ: Tài khoản PHẢI cung cấp MST hoặc CCCD cho trang web mới có thể xem được MST (Admin được miễn trừ)
            String userMst = currentUser.getMaSoThue();
            String userCccd = currentUser.getCccd();
            boolean hasTaxId = (userMst != null && !userMst.trim().isEmpty()) || (userCccd != null && !userCccd.trim().isEmpty());
            if (!isAdmin && !hasTaxId) {
                request.setAttribute("needMstUpdate", true);
                request.setAttribute("errorMessageMst", "Tài khoản của bạn chưa cung cấp Mã Số Thuế cho hệ thống. Vui lòng cập nhật Mã Số Thuế trong phần Quản lý hồ sơ để có thể xem thông tin thuế và hóa đơn điện tử.");
            } else {
                userMst = (userMst != null) ? userMst.trim() : "";
                userCccd = (userCccd != null) ? userCccd.trim() : "";
                String defaultTax = !userMst.isEmpty() ? userMst : (!userCccd.isEmpty() ? userCccd : "0318999888");
                String searchMst = (mstParam != null && !mstParam.trim().isEmpty()) ? mstParam.trim() : defaultTax;

                // Chống IDOR: Khách hàng chỉ được phép tra cứu MST/CCCD của chính mình, không được soi MST của người khác
                boolean isOwner = isAdmin
                        || (!userMst.isEmpty() && searchMst.equalsIgnoreCase(userMst))
                        || (!userCccd.isEmpty() && searchMst.equalsIgnoreCase(userCccd));

                if (!isOwner) {
                    request.setAttribute("errorMessageMst", "Mã Số Thuế [" + searchMst + "] không thuộc tài khoản của bạn. Vì lý do bảo mật, bạn chỉ được phép tra cứu Mã Số Thuế đã đăng ký trên hồ sơ của mình.");
                } else {'''

if old_block in content:
    content = content.replace(old_block, new_block)
    with open('src/main/java/com/javaweb/servlet/InvoiceLookupServlet.java', 'w', encoding='utf-8', newline='') as f:
        f.write(content)
    print("Updated InvoiceLookupServlet successfully.")
else:
    print("Could not find old_block in InvoiceLookupServlet.")

# Update HoaDonDAO
with open('src/main/java/com/javaweb/dao/HoaDonDAO.java', 'r', encoding='utf-8') as f:
    hdao_content = f.read()

old_hdao = '''                       "WHERE (UPPER(LTRIM(RTRIM(hd.MaSoThueKhachHang))) = UPPER(?) " +
                       "   OR UPPER(LTRIM(RTRIM(u.MaSoThue))) = UPPER(?)) " +
                       "ORDER BY hd.NgayLap DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, cleanMst);
            ps.setString(2, cleanMst);'''

new_hdao = '''                       "WHERE (UPPER(LTRIM(RTRIM(hd.MaSoThueKhachHang))) = UPPER(?) " +
                       "   OR UPPER(LTRIM(RTRIM(u.MaSoThue))) = UPPER(?) " +
                       "   OR UPPER(LTRIM(RTRIM(hd.CCCD))) = UPPER(?) " +
                       "   OR UPPER(LTRIM(RTRIM(u.CCCD))) = UPPER(?)) " +
                       "ORDER BY hd.NgayLap DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, cleanMst);
            ps.setString(2, cleanMst);
            ps.setString(3, cleanMst);
            ps.setString(4, cleanMst);'''

if old_hdao in hdao_content:
    hdao_content = hdao_content.replace(old_hdao, new_hdao)
    with open('src/main/java/com/javaweb/dao/HoaDonDAO.java', 'w', encoding='utf-8', newline='') as f:
        f.write(hdao_content)
    print("Updated HoaDonDAO successfully.")
else:
    print("Could not find old_hdao in HoaDonDAO.")

# Update UserDAO
with open('src/main/java/com/javaweb/dao/UserDAO.java', 'r', encoding='utf-8') as f:
    udao_content = f.read()

old_udao = '''String query = "SELECT " + USER_COLUMNS + " FROM NGUOI_DUNG WHERE UPPER(LTRIM(RTRIM(MaSoThue))) = UPPER(LTRIM(RTRIM(?))) AND VaiTro = 'Customer'";

        try (Connection conn = DBConnection.getConnection();

             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, maSoThue.trim());'''

new_udao = '''String query = "SELECT " + USER_COLUMNS + " FROM NGUOI_DUNG WHERE (UPPER(LTRIM(RTRIM(MaSoThue))) = UPPER(LTRIM(RTRIM(?))) OR UPPER(LTRIM(RTRIM(CCCD))) = UPPER(LTRIM(RTRIM(?)))) AND VaiTro = 'Customer'";

        try (Connection conn = DBConnection.getConnection();

             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, maSoThue.trim());
            ps.setString(2, maSoThue.trim());'''

if old_udao in udao_content:
    udao_content = udao_content.replace(old_udao, new_udao)
    with open('src/main/java/com/javaweb/dao/UserDAO.java', 'w', encoding='utf-8', newline='') as f:
        f.write(udao_content)
    print("Updated UserDAO successfully.")
else:
    print("Could not find old_udao in UserDAO.")

