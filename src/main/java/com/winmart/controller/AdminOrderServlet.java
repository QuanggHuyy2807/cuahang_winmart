package com.winmart.controller;

import com.winmart.dao.OrderDAO;
import com.winmart.model.Order;
import com.winmart.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = {"/admin-orders", "/admin-order-detail", "/admin-update-order-status"})
public class AdminOrderServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();

    // Kiểm tra quyền admin
    private User checkAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;
        return (user != null && "admin".equals(user.getRole())) ? user : null;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();

        if (checkAdmin(request) == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        if (action.equals("/admin-orders")) {
            // Lọc theo trạng thái nếu có
            String statusFilter = request.getParameter("status");
            request.setAttribute("orders", orderDAO.getAllOrders());
            request.setAttribute("statusFilter", statusFilter);
            request.getRequestDispatcher("/admin-orders.jsp").forward(request, response);

        } else if (action.equals("/admin-order-detail")) {
            String idStr = request.getParameter("id");
            if (idStr != null) {
                int orderId = Integer.parseInt(idStr);
                Order order = orderDAO.getOrderById(orderId);
                if (order != null) {
                    request.setAttribute("order", order);
                    request.setAttribute("orderItems", orderDAO.getOrderItems(orderId));
                    request.getRequestDispatcher("/admin-order-detail.jsp").forward(request, response);
                    return;
                }
            }
            response.sendRedirect(request.getContextPath() + "/admin-orders");

        } else if (action.equals("/admin-update-order-status")) {
            String idStr = request.getParameter("id");
            String status = request.getParameter("status");
            if (idStr != null && status != null) {
                orderDAO.updateOrderStatus(Integer.parseInt(idStr), status);
            }
            response.sendRedirect(request.getContextPath() + "/admin-orders");
        }
    }
}
