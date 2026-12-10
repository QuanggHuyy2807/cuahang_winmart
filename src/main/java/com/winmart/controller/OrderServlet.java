package com.winmart.controller;

import com.winmart.dao.OrderDAO;
import com.winmart.model.CartItem;
import com.winmart.model.Order;
import com.winmart.model.OrderItem;
import com.winmart.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/checkout", "/place-order", "/my-orders", "/order-detail", "/cancel-order"})
public class OrderServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();

    // Lấy user hiện tại từ session
    private User getCurrentUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return (session != null) ? (User) session.getAttribute("currentUser") : null;
    }

    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();
        User user = getCurrentUser(request);

        if (action.equals("/checkout")) {
            // Phải đăng nhập
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            // Kiểm tra giỏ hàng
            List<CartItem> cart = (List<CartItem>) request.getSession().getAttribute("cart");
            if (cart == null || cart.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }
            double totalAmount = 0;
            for (CartItem item : cart) {
                totalAmount += item.getSubtotal();
            }
            
            // Lấy danh sách voucher user có
            com.winmart.dao.VoucherDAO voucherDAO = new com.winmart.dao.VoucherDAO();
            List<com.winmart.model.UserVoucher> myVouchers = voucherDAO.getUserVouchers(user.getId());
            
            request.setAttribute("cartItems", cart);
            request.setAttribute("cartTotal", totalAmount);
            request.setAttribute("myVouchers", myVouchers);
            request.getRequestDispatcher("/checkout.jsp").forward(request, response);

        } else if (action.equals("/my-orders")) {
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            List<Order> orders = orderDAO.getOrdersByUserId(user.getId());
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/my-orders.jsp").forward(request, response);

        } else if (action.equals("/order-detail")) {
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            String idStr = request.getParameter("id");
            if (idStr != null) {
                int orderId = Integer.parseInt(idStr);
                Order order = orderDAO.getOrderById(orderId);
                // Chỉ cho xem đơn của chính mình
                if (order != null && order.getUserId() == user.getId()) {
                    request.setAttribute("order", order);
                    request.setAttribute("orderItems", orderDAO.getOrderItems(orderId));
                    request.getRequestDispatcher("/order-detail.jsp").forward(request, response);
                    return;
                }
            }
            response.sendRedirect(request.getContextPath() + "/my-orders");

        } else if (action.equals("/cancel-order")) {
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int orderId = Integer.parseInt(idStr);
                    boolean ok = orderDAO.cancelOrder(orderId, user.getId());
                    if (ok) {
                        request.getSession().setAttribute("orderMsg", "Đã hủy thành công đơn hàng #" + orderId + "!");
                    } else {
                        request.getSession().setAttribute("orderError", "Không thể hủy đơn hàng (chỉ hủy được đơn đang chờ xử lý)!");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            response.sendRedirect(request.getContextPath() + "/my-orders");
        }
    }

    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getServletPath();

        if (action.equals("/place-order")) {
            User user = getCurrentUser(request);
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            List<CartItem> cart = (List<CartItem>) request.getSession().getAttribute("cart");
            if (cart == null || cart.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }

            // Tính tổng
            double totalAmount = 0;
            for (CartItem item : cart) {
                totalAmount += item.getSubtotal();
            }
            
            // Xử lý áp dụng Voucher (nếu có)
            String selectedVoucherIdStr = request.getParameter("selectedVoucherId");
            double discountApplied = 0;
            int appliedUserVoucherId = -1;
            com.winmart.dao.VoucherDAO voucherDAO = new com.winmart.dao.VoucherDAO();
            
            if (selectedVoucherIdStr != null && !selectedVoucherIdStr.isEmpty()) {
                int uvId = Integer.parseInt(selectedVoucherIdStr);
                // Kiểm tra xem voucher này user có thực sự sở hữu và chưa dùng không
                List<com.winmart.model.UserVoucher> myVouchers = voucherDAO.getUserVouchers(user.getId());
                for (com.winmart.model.UserVoucher uv : myVouchers) {
                    if (uv.getId() == uvId) {
                        discountApplied = uv.getVoucher().getDiscountAmount();
                        appliedUserVoucherId = uv.getId();
                        break;
                    }
                }
            }
            
            double finalAmount = totalAmount - discountApplied;
            if (finalAmount < 0) finalAmount = 0;

            // Tạo Order
            Order order = new Order();
            order.setUserId(user.getId());
            order.setTotalAmount(finalAmount);
            order.setShippingAddress(request.getParameter("address"));
            order.setPhone(request.getParameter("phone"));
            
            String note = request.getParameter("note");
            if (discountApplied > 0) {
                note = (note == null ? "" : note + " ") + "[Đã dùng Voucher giảm " + discountApplied + "đ]";
            }
            order.setNote(note);

            // Tạo danh sách OrderItem
            List<OrderItem> items = new ArrayList<>();
            for (CartItem ci : cart) {
                OrderItem oi = new OrderItem();
                oi.setProductId(ci.getProduct().getId());
                oi.setQuantity(ci.getQuantity());
                oi.setPrice(ci.getProduct().getPrice());
                items.add(oi);
            }

            // Lưu vào DB
            int orderId = orderDAO.createOrder(order, items);
            if (orderId > 0) {
                // Đánh dấu voucher đã sử dụng
                if (appliedUserVoucherId > 0) {
                    voucherDAO.markVoucherAsUsed(appliedUserVoucherId);
                }
                
                // Tính toán điểm tích lũy và cập nhật hạng thành viên
                int earnedPoints = (int) (finalAmount * 0.05); // Tích 5% giá trị thanh toán thực
                int newPoints = user.getMemberPoints() + earnedPoints;
                String newTier = "Thành Viên Mới";
                if (newPoints >= 10000) newTier = "VIP Diamond";
                else if (newPoints >= 5000) newTier = "VIP Gold";
                else if (newPoints >= 1000) newTier = "VIP Silver";
                else if (newPoints >= 200) newTier = "Hội Viên WIN";
                
                com.winmart.dao.UserDAO userDAO = new com.winmart.dao.UserDAO();
                userDAO.updatePointsAndTier(user.getId(), newPoints, newTier);
                
                // Cập nhật lại session
                user.setMemberPoints(newPoints);
                user.setMemberTier(newTier);
                request.getSession().setAttribute("currentUser", user);

                // Xóa giỏ hàng
                request.getSession().removeAttribute("cart");
                request.getSession().setAttribute("cartCount", 0);
                request.setAttribute("orderId", orderId);
                request.getRequestDispatcher("/order-success.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Đặt hàng thất bại! Có thể sản phẩm đã hết hàng.");
                request.getRequestDispatcher("/checkout.jsp").forward(request, response);
            }
        }
    }
}
