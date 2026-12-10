package com.winmart.controller;

import com.winmart.dao.ProductDAO;
import com.winmart.dao.ReviewDAO;
import com.winmart.model.Product;
import com.winmart.model.Review;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/product"})
public class ProductDetailServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private ReviewDAO reviewDAO = new ReviewDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                Product product = productDAO.getProductById(id);
                if (product != null) {
                    request.setAttribute("product", product);
                    // Lấy sản phẩm cùng danh mục (gợi ý)
                    request.setAttribute("relatedProducts", productDAO.getProductsByCategory(product.getCategoryId()));
                    
                    // Lấy đánh giá sản phẩm
                    List<Review> reviews = reviewDAO.getReviewsByProductId(id);
                    double avgRating = reviewDAO.getAverageRating(id);
                    int reviewCount = reviewDAO.getReviewCount(id);
                    request.setAttribute("reviews", reviews);
                    request.setAttribute("avgRating", avgRating);
                    request.setAttribute("reviewCount", reviewCount);

                    request.getRequestDispatcher("/product-detail.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                // Invalid ID
            }
        }
        response.sendRedirect(request.getContextPath() + "/home");
    }
}
