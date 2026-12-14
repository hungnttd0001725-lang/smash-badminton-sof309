package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.ThanhToanDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThanhToan;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Servlet hiển thị lịch sử giao dịch thanh toán cho Khách hàng
 */
@WebServlet(name = "PaymentHistoryServlet", urlPatterns = {"/payment-history", "/payment-history/", "/customer/payments", "/customer/payment-history"})
public class PaymentHistoryServlet extends HttpServlet {
    private final ThanhToanDAO thanhToanDAO = new ThanhToanDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<ThanhToan> payments = thanhToanDAO.getPaymentsByUserId(user.getMaNguoiDung());
        request.setAttribute("payments", payments);
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "payment_history")).forward(request, response);
    }
}
