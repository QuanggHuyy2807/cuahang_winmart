package com.winmart.controller;

import com.winmart.dao.ReviewDAO;
import com.winmart.model.Review;
import com.winmart.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = {"/add-review"})
public class ReviewServlet extends HttpServlet {
    private ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

        String productIdStr = request.getParameter("productId");
        String ratingStr = request.getParameter("rating");
        String comment = request.getParameter("comment");
        String guestName = request.getParameter("userName");

        if (productIdStr != null && !productIdStr.isEmpty()) {
            try {
                int productId = Integer.parseInt(productIdStr);
                int rating = ratingStr != null ? Integer.parseInt(ratingStr) : 5;
                if (rating < 1) rating = 1;
                if (rating > 5) rating = 5;

                String authorName = (user != null) ? user.getFullName() : (guestName != null && !guestName.trim().isEmpty() ? guestName.trim() : "Khách hàng WinMart");
                Integer userId = (user != null) ? user.getId() : null;

                Review review = new Review(productId, userId, authorName, rating, comment);
                reviewDAO.addReview(review);

                request.getSession().setAttribute("reviewSuccess", "Cảm ơn bạn đã gửi đánh giá sản phẩm!");
                response.sendRedirect(request.getContextPath() + "/product?id=" + productId + "#reviews");
                return;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect(request.getContextPath() + "/home");
    }
}
