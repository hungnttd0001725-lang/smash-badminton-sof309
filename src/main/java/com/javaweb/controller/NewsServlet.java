package com.javaweb.controller;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.TinTucDAO;
import com.javaweb.model.TinTuc;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/news")
public class NewsServlet extends HttpServlet {
    private final TinTucDAO tinTucDAO = new TinTucDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr != null) {
            // View detail
            try {
                int id = Integer.parseInt(idStr);
                List<TinTuc> list = tinTucDAO.getAllTinTuc();
                TinTuc detail = null;
                for (TinTuc t : list) {
                    if (t.getMaTinTuc() == id && t.isTrangThai()) {
                        detail = t;
                        break;
                    }
                }
                if (detail != null) {
                    // Tăng lượt xem thực tế trong Database
                    tinTucDAO.incrementLuotXem(id);
                    detail.setLuotXem(detail.getLuotXem() + 1);
                    req.setAttribute("news", detail);
                    req.getRequestDispatcher(ViewResolver.resolve(req, "client", "news_detail")).forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/news");
                }
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/news");
            }
        } else {
            // List all
            List<TinTuc> list = tinTucDAO.getAllTinTuc();
            // Lọc chỉ lấy bài viết có trạng thái true (Hiện)
            list.removeIf(t -> !t.isTrangThai());
            req.setAttribute("newsList", list);
            req.getRequestDispatcher(ViewResolver.resolve(req, "client", "news")).forward(req, resp);
        }
    }
}
