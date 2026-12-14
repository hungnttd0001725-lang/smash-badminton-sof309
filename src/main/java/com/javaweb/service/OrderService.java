package com.javaweb.service;

import com.javaweb.dao.OrderDAO;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;

import java.util.List;

public class OrderService {
    private OrderDAO orderDAO = new OrderDAO();

    public boolean placeOrder(DonHang order, List<ChiTietDonHang> details) {
        if (order == null || details == null || details.isEmpty()) {
            return false;
        }
        return orderDAO.placeOrder(order, details);
    }
}
