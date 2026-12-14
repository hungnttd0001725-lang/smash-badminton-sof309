package com.javaweb.servlet;

import com.javaweb.dao.BannerDAO;
import com.javaweb.dao.DiscountDAO;
import com.javaweb.model.Banner;
import com.javaweb.model.MaGiamGia;
import com.javaweb.model.SanPham;
import com.javaweb.service.ProductService;
import com.javaweb.utils.ViewResolver;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.Serial;
import java.util.List;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home", ""})
public class HomeServlet extends HttpServlet {
    @Serial
    private static final long serialVersionUID = 1L;

    private final ProductService productService = new ProductService();
    private final BannerDAO bannerDAO = new BannerDAO();
    private final DiscountDAO discountDAO = new DiscountDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<SanPham> products = productService.getAllProducts();
        List<Banner> banners = bannerDAO.getActiveBanners();
        MaGiamGia activeFlashSale = discountDAO.getActiveFlashSale();

        request.setAttribute("products", products);
        request.setAttribute("banners", banners);
        request.setAttribute("flashSale", activeFlashSale);
        String targetView = ViewResolver.resolve(request, "client", "home");
        request.getRequestDispatcher(targetView).forward(request, response);
    }
}
