package com.winmart.controller;

import com.winmart.dao.CategoryDAO;
import com.winmart.dao.ProductDAO;
import com.winmart.model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// Chạy khi mở gốc project / hoặc /home
@WebServlet(urlPatterns = {"", "/home"}) 
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProductDAO productDAO = new ProductDAO();
        CategoryDAO categoryDAO = new CategoryDAO();
        
        // Kiểm tra nếu có tham số lọc theo danh mục
        String catIdParam = request.getParameter("catId");
        
        if (catIdParam != null && !catIdParam.isEmpty()) {
            try {
                int catId = Integer.parseInt(catIdParam);
                Category currentCat = categoryDAO.getCategoryById(catId);
                java.util.List<com.winmart.model.Product> catProducts = new java.util.ArrayList<>(productDAO.getProductsByCategory(catId));

                String sort = request.getParameter("sort");
                String priceRange = request.getParameter("priceRange");

                if (priceRange != null && !priceRange.isEmpty()) {
                    if ("under50k".equals(priceRange)) {
                        catProducts.removeIf(p -> p.getPrice() >= 50000);
                    } else if ("50k-100k".equals(priceRange)) {
                        catProducts.removeIf(p -> p.getPrice() < 50000 || p.getPrice() > 100000);
                    } else if ("above100k".equals(priceRange)) {
                        catProducts.removeIf(p -> p.getPrice() <= 100000);
                    }
                    request.setAttribute("selectedPriceRange", priceRange);
                }

                if (sort != null && !sort.isEmpty()) {
                    if ("price_asc".equals(sort)) {
                        catProducts.sort(java.util.Comparator.comparingDouble(com.winmart.model.Product::getPrice));
                    } else if ("price_desc".equals(sort)) {
                        catProducts.sort((a, b) -> Double.compare(b.getPrice(), a.getPrice()));
                    } else if ("discount_desc".equals(sort)) {
                        catProducts.sort((a, b) -> Integer.compare(b.getDiscountBadge(), a.getDiscountBadge()));
                    } else if ("name_asc".equals(sort)) {
                        catProducts.sort(java.util.Comparator.comparing(com.winmart.model.Product::getName));
                    }
                    request.setAttribute("selectedSort", sort);
                }

                request.setAttribute("products", catProducts);
                request.setAttribute("selectedCatId", catId);
                request.setAttribute("currentCategory", currentCat);
                request.setAttribute("totalCategoryProducts", catProducts.size());
            } catch (NumberFormatException e) {
                response.sendRedirect("home");
                return;
            }
        } else {
            // Trang chủ: Sản phẩm giảm giá duy nhất hôm nay (Flash Sale)
            request.setAttribute("flashSaleProducts", productDAO.getFlashSaleProducts(10));
            // Sản phẩm ưu đãi đặc quyền hội viên
            request.setAttribute("vipOffers", productDAO.getVIPOffers(5));
            // Danh sách các danh mục kèm top 5 sản phẩm mỗi danh mục
            request.setAttribute("categorySections", productDAO.getCategoriesWithTopProducts(5));
        }
        
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}