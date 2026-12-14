package com.javaweb.utils;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

/**
 * Trợ thủ phân giải đường dẫn JSP thông minh:
 * Tự động điều hướng giữa 75 tệp V1 (*_v1.jsp) và 75 tệp V2 (*_v2.jsp)
 * dựa trên trạng thái Session / Cookie 'SITE_VERSION'.
 */
public class ViewResolver {

    public static final String SESSION_VERSION = "SITE_VERSION";
    public static final String DEFAULT_VERSION = "v1";

    /**
     * Phân giải đường dẫn file JSP
     * @param req HttpServletRequest
     * @param module Tên module ("client", "admin", "technician", "error", "client/info")
     * @param baseName Tên gốc của trang (ví dụ "home", "product_list", "profile", "dashboard")
     * @return Đường dẫn file JSP tương ứng
     */
    public static String resolve(HttpServletRequest req, String module, String baseName) {
        HttpSession session = (req != null) ? req.getSession(false) : null;
        String version = (session != null && session.getAttribute(SESSION_VERSION) != null)
                ? (String) session.getAttribute(SESSION_VERSION)
                : DEFAULT_VERSION;

        // Tự động chuẩn hóa baseName: loại bỏ các hậu tố _v1, _v2, .jsp nếu caller truyền thừa
        if (baseName != null) {
            if (baseName.endsWith(".jsp")) {
                baseName = baseName.substring(0, baseName.length() - 4);
            }
            if (baseName.toLowerCase().endsWith("_v1")) {
                baseName = baseName.substring(0, baseName.length() - 3);
            } else if (baseName.toLowerCase().endsWith("_v2")) {
                baseName = baseName.substring(0, baseName.length() - 3);
            }
        }

        String folder = "client/info".equals(module) ? "/views/client/info/" : ("/views/" + module + "/");
        if ("v2".equalsIgnoreCase(version)) {
            return folder + baseName + "_v2.jsp";
        }

        // Phiên bản V1
        return folder + baseName + "_v1.jsp";
    }

    /**
     * Lấy phiên bản hiện tại ("v1" hoặc "v2")
     */
    public static String getCurrentVersion(HttpServletRequest req) {
        HttpSession session = (req != null) ? req.getSession(false) : null;
        if (session != null && session.getAttribute(SESSION_VERSION) != null) {
            return (String) session.getAttribute(SESSION_VERSION);
        }
        return DEFAULT_VERSION;
    }
}
