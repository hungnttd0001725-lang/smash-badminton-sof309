package com.javaweb.test;

import com.javaweb.dao.ProductDAO;
import com.javaweb.model.SanPham;
import org.junit.jupiter.api.Test;

public class CheckProduct1Test {
    @Test
    public void testCheckProduct1() {
        ProductDAO dao = new ProductDAO();
        SanPham p = dao.getProductById(1);
        if (p != null) {
            System.out.println("ID: " + p.getMaSanPham());
            System.out.println("Name: " + p.getTenSanPham());
            System.out.println("MoTa: " + p.getMoTa());
            System.out.println("DacTinh: " + p.getDacTinhThucChien());
        } else {
            System.out.println("Product 1 not found!");
        }
    }
}
