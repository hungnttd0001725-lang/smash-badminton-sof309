package com.javaweb.servlet;

import com.javaweb.service.ProvinceService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Endpoint API cung cấp dữ liệu Tỉnh/Thành, Quận/Huyện, Phường/Xã cho toàn hệ thống
 */
@WebServlet(name = "ProvinceApiServlet", urlPatterns = {"/api/provinces"})
public class ProvinceApiServlet extends HttpServlet {
    private final ProvinceService provinceService = ProvinceService.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json;charset=UTF-8");
        resp.setHeader("Cache-Control", "public, max-age=86400"); // Cho phép trình duyệt cache 1 ngày

        String action = req.getParameter("action");
        if (action == null || action.trim().isEmpty() || "provinces".equalsIgnoreCase(action)) {
            String json = provinceService.getAllProvinces();
            resp.getWriter().write(json);
            return;
        }

        if ("districts".equalsIgnoreCase(action)) {
            String provinceCodeStr = req.getParameter("provinceCode");
            if (provinceCodeStr != null) {
                try {
                    int pCode = Integer.parseInt(provinceCodeStr.trim());
                    String json = provinceService.getDistrictsByProvince(pCode);
                    resp.getWriter().write(json);
                    return;
                } catch (NumberFormatException ignored) {}
            }
            resp.getWriter().write("{\"error\":\"Invalid provinceCode\"}");
            return;
        }

        if ("wards".equalsIgnoreCase(action)) {
            String provinceCodeStr = req.getParameter("provinceCode");
            if (provinceCodeStr == null || provinceCodeStr.trim().isEmpty()) {
                provinceCodeStr = req.getParameter("provinceId");
            }
            if (provinceCodeStr == null || provinceCodeStr.trim().isEmpty()) {
                provinceCodeStr = req.getParameter("province");
            }

            if (provinceCodeStr != null && !provinceCodeStr.trim().isEmpty()) {
                String json = provinceService.getWardsByProvince(provinceCodeStr.trim());
                resp.getWriter().write(json);
                return;
            }

            // Fallback backward compatibility nếu client cũ truyền districtCode
            String districtCodeStr = req.getParameter("districtCode");
            if (districtCodeStr != null && !districtCodeStr.trim().isEmpty()) {
                try {
                    int dCode = Integer.parseInt(districtCodeStr.trim());
                    String json = provinceService.getWardsByDistrict(dCode);
                    resp.getWriter().write(json);
                    return;
                } catch (NumberFormatException ignored) {}
            }

            resp.getWriter().write("[]");
            return;
        }

        resp.getWriter().write("[]");
    }
}
