with open('src/main/java/com/javaweb/servlet/InvoiceLookupServlet.java', 'r', encoding='utf-8') as f:
    content = f.read()

target = '''            // Quy định nghiệp vụ: Tài khoản PHẢI cung cấp MST hoặc CCCD cho trang web mới có thể xem được MST (Admin được miễn trừ)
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

replacement = '''            // Quy định nghiệp vụ: Tài khoản PHẢI cung cấp MST cho trang web mới có thể xem được MST (Admin được miễn trừ)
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

if target in content:
    content = content.replace(target, replacement)
    with open('src/main/java/com/javaweb/servlet/InvoiceLookupServlet.java', 'w', encoding='utf-8', newline='') as f:
        f.write(content)
    print("Reverted to exact test string in InvoiceLookupServlet.")
else:
    print("Target not found.")

