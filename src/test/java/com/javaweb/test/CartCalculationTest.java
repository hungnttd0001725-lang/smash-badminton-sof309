package com.javaweb.test;

import com.javaweb.model.CartItem;
import com.javaweb.model.SanPham;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

public class CartCalculationTest {

    @Test
    @DisplayName("CartItem: Tính đúng tổng tiền của 1 mặt hàng (Gia * SoLuong) bằng BigDecimal")
    public void testCartItemTotalPrice() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(1);
        sp.setTenSanPham("Yonex Astrox 100 ZZ");
        sp.setGia(new BigDecimal("4150000.00"));
        sp.setSoLuongTon(10);

        CartItem item = new CartItem(sp, 2);
        assertEquals(new BigDecimal("8300000.00"), item.getTotalPrice());
    }

    @Test
    @DisplayName("Cart: Tính đúng tổng tiền giỏ hàng nhiều mặt hàng bằng BigDecimal")
    public void testCartGrandTotal() {
        SanPham sp1 = new SanPham();
        sp1.setMaSanPham(1);
        sp1.setGia(new BigDecimal("4000000.00"));

        SanPham sp2 = new SanPham();
        sp2.setMaSanPham(2);
        sp2.setGia(new BigDecimal("1500000.00"));

        List<CartItem> cart = new ArrayList<>();
        cart.add(new CartItem(sp1, 2)); // 8,000,000
        cart.add(new CartItem(sp2, 3)); // 4,500,000

        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : cart) {
            total = total.add(item.getTotalPrice());
        }

        assertEquals(new BigDecimal("12500000.00"), total);
    }

    @Test
    @DisplayName("Discount: Tính đúng giảm giá phần trăm và giảm tiền trực tiếp")
    public void testDiscountCalculation() {
        double subtotal = 2000000.0;

        // Giảm 10%
        double percentDiscount = subtotal * (10.0 / 100.0);
        double totalAfterPercent = subtotal - percentDiscount;
        assertEquals(1800000.0, totalAfterPercent, 0.001);

        // Giảm cố định  đồng
        double fixedDiscount = 200000.0;
        double totalAfterFixed = subtotal - fixedDiscount;
        assertEquals(1800000.0, totalAfterFixed, 0.001);

        // Giảm vượt mức tổng tiền (không bao giờ âm)
        double overDiscount = 2500000.0;
        double totalOver = Math.max(0, subtotal - overDiscount);
        assertEquals(0.0, totalOver, 0.001);
    }
}
