package com.javaweb.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;

/**
 * Lớp đại diện cho 1 sản phẩm trong Giỏ hàng (Session)
 */
public class CartItem {
    private SanPham product;
    private int quantity;

    public CartItem() {
    }

    public CartItem(SanPham product, int quantity) {
        this.product = product;
        this.quantity = quantity;
    }

    public SanPham getProduct() {
        return product;
    }

    public void setProduct(SanPham product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    /** Tính tổng tiền của item này */
    public BigDecimal getTotalPrice() {
        if (product != null && product.getGia() != null) {
            return product.getGia().multiply(BigDecimal.valueOf(quantity)).setScale(2, RoundingMode.HALF_UP);
        }
        return BigDecimal.ZERO;
    }

    /** Format tổng tiền theo đồng */
    public String getTotalPriceFormatted() {
        DecimalFormat df = new DecimalFormat("#,###");
        return df.format(getTotalPrice().doubleValue()).replace(',', '.') + " đồng";
    }
}

