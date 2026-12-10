package com.winmart.controller;

import com.winmart.dao.VoucherDAO;
import com.winmart.dao.UserDAO;
import com.winmart.model.User;
import com.winmart.model.Voucher;
import com.winmart.model.UserVoucher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/offers", "/exchange-voucher"})
public class OfferServlet extends HttpServlet {

    private VoucherDAO voucherDAO = new VoucherDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Lấy danh sách voucher hệ thống
        List<Voucher> allVouchers = voucherDAO.getAllVouchers();
        
        // Lấy danh sách voucher user đang sở hữu
        List<UserVoucher> myVouchers = voucherDAO.getUserVouchers(user.getId());

        request.setAttribute("vouchers", allVouchers);
        request.setAttribute("myVouchers", myVouchers);
        
        request.getRequestDispatcher("/offers.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();
        
        if (action.equals("/exchange-voucher")) {
            HttpSession session = request.getSession(false);
            User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            try {
                int voucherId = Integer.parseInt(request.getParameter("voucherId"));
                Voucher voucher = voucherDAO.getVoucherById(voucherId);

                if (voucher != null) {
                    if (user.getMemberPoints() >= voucher.getPointsRequired()) {
                        // Đổi điểm
                        boolean success = voucherDAO.exchangeVoucher(user.getId(), voucherId, voucher.getPointsRequired());
                        if (success) {
                            // Cập nhật điểm trong session
                            int newPoints = user.getMemberPoints() - voucher.getPointsRequired();
                            user.setMemberPoints(newPoints);
                            session.setAttribute("currentUser", user);
                            
                            session.setAttribute("successMsg", "Đổi mã giảm giá thành công!");
                        } else {
                            session.setAttribute("errorMsg", "Có lỗi xảy ra khi đổi điểm.");
                        }
                    } else {
                        session.setAttribute("errorMsg", "Bạn không đủ điểm để đổi mã này.");
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("errorMsg", "Yêu cầu không hợp lệ.");
            }
            response.sendRedirect(request.getContextPath() + "/offers");
        }
    }
}
