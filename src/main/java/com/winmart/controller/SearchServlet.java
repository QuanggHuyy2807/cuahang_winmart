package com.winmart.controller;

import com.winmart.dao.CategoryDAO;
import com.winmart.dao.ProductDAO;
import com.winmart.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

@WebServlet(urlPatterns = {"/search"})
public class SearchServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String keyword = request.getParameter("q");
        String sort = request.getParameter("sort");
        String priceRange = request.getParameter("priceRange");
        String catIdParam = request.getParameter("catId");

        List<Product> products;
        if (keyword != null && !keyword.trim().isEmpty()) {
            products = new ArrayList<>(productDAO.searchProducts(keyword.trim()));
            request.setAttribute("keyword", keyword.trim());
        } else {
            products = new ArrayList<>(productDAO.getHomeProducts());
            request.setAttribute("keyword", "");
        }

        // Lọc theo danh mục
        if (catIdParam != null && !catIdParam.isEmpty()) {
            try {
                int catId = Integer.parseInt(catIdParam);
                products.removeIf(p -> p.getCategoryId() != catId);
                request.setAttribute("selectedCatId", catId);
            } catch (NumberFormatException ignored) {}
        }

        // Lọc theo khoảng giá
        if (priceRange != null && !priceRange.isEmpty()) {
            if ("under50k".equals(priceRange)) {
                products.removeIf(p -> p.getPrice() >= 50000);
            } else if ("50k-100k".equals(priceRange)) {
                products.removeIf(p -> p.getPrice() < 50000 || p.getPrice() > 100000);
            } else if ("above100k".equals(priceRange)) {
                products.removeIf(p -> p.getPrice() <= 100000);
            }
            request.setAttribute("selectedPriceRange", priceRange);
        }

        // Sắp xếp
        if (sort != null && !sort.isEmpty()) {
            if ("price_asc".equals(sort)) {
                products.sort(Comparator.comparingDouble(Product::getPrice));
            } else if ("price_desc".equals(sort)) {
                products.sort((a, b) -> Double.compare(b.getPrice(), a.getPrice()));
            } else if ("discount_desc".equals(sort)) {
                products.sort((a, b) -> Integer.compare(b.getDiscountBadge(), a.getDiscountBadge()));
            } else if ("name_asc".equals(sort)) {
                products.sort(Comparator.comparing(Product::getName));
            }
            request.setAttribute("selectedSort", sort);
        }

        request.setAttribute("products", products);
        request.setAttribute("totalResults", products.size());
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.getRequestDispatcher("/search-results.jsp").forward(request, response);
    }
}
