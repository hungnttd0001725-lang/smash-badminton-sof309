package com.javaweb.service;

import com.javaweb.dao.ProductDAO;
import com.javaweb.model.SanPham;

import java.util.List;

public class ProductService {
    private ProductDAO productDAO = new ProductDAO();

    public List<SanPham> getAllProducts() {
        return productDAO.getAllProducts();
    }

    public List<SanPham> searchProducts(String keyword) {
        return productDAO.searchProducts(keyword);
    }

    public SanPham getProductById(int id) {
        return productDAO.getProductById(id);
    }

    public List<SanPham> getRelatedProducts(int maDanhMuc, int excludeId) {
        return productDAO.getRelatedProducts(maDanhMuc, excludeId);
    }
}
