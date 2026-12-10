package com.winmart.controller;

import com.winmart.dao.CategoryDAO;
import com.winmart.dao.ProductDAO;
import com.winmart.dao.StatsDAO;
import com.winmart.dao.UserDAO;
import com.winmart.model.Product;
import com.winmart.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Map;

@WebServlet(urlPatterns = {"/login", "/register", "/logout", "/admin-dashboard", "/admin-products", "/admin-add-product", "/admin-delete-product", "/admin-edit-product"})
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();
    private StatsDAO statsDAO = new StatsDAO();

    // Kiểm tra quyền admin
    private User checkAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;
        return (user != null && "admin".equals(user.getRole())) ? user : null;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();

        if (action.equals("/logout")) {
            request.getSession().invalidate();
            response.sendRedirect(request.getContextPath() + "/home");

        } else if (action.equals("/login")) {
            request.getRequestDispatcher("/login.jsp").forward(request, response);

        } else if (action.equals("/register")) {
            request.getRequestDispatcher("/register.jsp").forward(request, response);

        } else if (action.equals("/admin-dashboard")) {
            if (checkAdmin(request) != null) {
                // Load thống kê cho trang Dashboard
                request.setAttribute("totalRevenue", statsDAO.getTotalRevenue());
                request.setAttribute("completedRevenue", statsDAO.getCompletedRevenue());
                request.setAttribute("totalOrders", statsDAO.getTotalOrders());
                request.setAttribute("pendingOrders", statsDAO.getPendingOrders());
                request.setAttribute("shippingOrders", statsDAO.getShippingOrders());
                request.setAttribute("completedOrders", statsDAO.getCompletedOrders());
                request.setAttribute("cancelledOrders", statsDAO.getCancelledOrders());
                request.setAttribute("totalProducts", statsDAO.getTotalProducts());
                request.setAttribute("lowStockProducts", statsDAO.getLowStockProducts());
                request.setAttribute("totalMembers", statsDAO.getTotalMembers());
                request.setAttribute("totalCategories", statsDAO.getTotalCategories());
                request.setAttribute("topProducts", statsDAO.getTopProducts());
                
                Map<String, Integer> categoryStats = statsDAO.getProductCountByCategory();
                request.setAttribute("categoryStats", categoryStats);
                
                Map<String, Double> dailyRevenue = statsDAO.getDailyRevenue();
                
                // Chuyển Map thành chuỗi JSON thủ công
                StringBuilder jsonCategoryStats = new StringBuilder("{");
                int count = 0;
                for (Map.Entry<String, Integer> entry : categoryStats.entrySet()) {
                    jsonCategoryStats.append("\"").append(entry.getKey()).append("\":").append(entry.getValue());
                    if (++count < categoryStats.size()) jsonCategoryStats.append(",");
                }
                jsonCategoryStats.append("}");
                
                StringBuilder jsonDailyRevenue = new StringBuilder("{");
                count = 0;
                for (Map.Entry<String, Double> entry : dailyRevenue.entrySet()) {
                    jsonDailyRevenue.append("\"").append(entry.getKey()).append("\":").append(entry.getValue());
                    if (++count < dailyRevenue.size()) jsonDailyRevenue.append(",");
                }
                jsonDailyRevenue.append("}");
                
                request.setAttribute("jsonCategoryStats", jsonCategoryStats.toString());
                request.setAttribute("jsonDailyRevenue", jsonDailyRevenue.toString());
                
                request.getRequestDispatcher("/admin-dashboard.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/login");
            }

        } else if (action.equals("/admin-products")) {
            if (checkAdmin(request) != null) {
                // Load sản phẩm và danh mục cho trang Quản lý Sản phẩm
                request.setAttribute("products", productDAO.getAllProducts());
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.getRequestDispatcher("/admin-products.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/login");
            }

        } else if (action.equals("/admin-delete-product")) {
            if (checkAdmin(request) != null) {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    productDAO.deleteProduct(Integer.parseInt(idStr));
                }
            }
            response.sendRedirect(request.getContextPath() + "/admin-products");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getServletPath();
        String phone = request.getParameter("phone");
        String pass = request.getParameter("password");

        if (action.equals("/login")) {
            User loggedInUser = userDAO.checkLogin(phone, pass);
            if (loggedInUser != null) {
                request.getSession().setAttribute("currentUser", loggedInUser);
                if ("admin".equals(loggedInUser.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/admin-dashboard");
                } else {
                    response.sendRedirect(request.getContextPath() + "/home");
                }
            } else {
                request.setAttribute("error", "Sai số điện thoại hoặc mật khẩu!");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }

        } else if (action.equals("/register")) {
            String fullName = request.getParameter("fullName");
            String dob = request.getParameter("dob");
            String gender = request.getParameter("gender");
            String referralCode = request.getParameter("referralCode");
            User newUser = new User(phone, pass, fullName, dob, gender, referralCode, "member");
            if (userDAO.register(newUser)) {
                response.sendRedirect(request.getContextPath() + "/login");
            } else {
                request.setAttribute("error", "Số điện thoại này đã được đăng ký!");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }

        } else if (action.equals("/admin-add-product")) {
            if (checkAdmin(request) != null) {
                Product p = new Product();
                p.setName(request.getParameter("productName"));
                p.setPrice(Double.parseDouble(request.getParameter("productPrice")));
                String oldPriceStr = request.getParameter("productOldPrice");
                p.setOldPrice(oldPriceStr != null && !oldPriceStr.isEmpty() ? Double.parseDouble(oldPriceStr) : p.getPrice());
                p.setImageUrl(request.getParameter("productImage"));
                String discountStr = request.getParameter("productDiscount");
                p.setDiscountBadge(discountStr != null && !discountStr.isEmpty() ? Integer.parseInt(discountStr) : 0);
                p.setCategoryId(Integer.parseInt(request.getParameter("productCategory")));
                String stockStr = request.getParameter("productStock");
                p.setStockQuantity(stockStr != null && !stockStr.isEmpty() ? Integer.parseInt(stockStr) : 100);
                productDAO.addProduct(p);
            }
            response.sendRedirect(request.getContextPath() + "/admin-products");

        } else if (action.equals("/admin-edit-product")) {
            if (checkAdmin(request) != null) {
                Product p = new Product();
                p.setId(Integer.parseInt(request.getParameter("editProductId")));
                p.setName(request.getParameter("editProductName"));
                p.setPrice(Double.parseDouble(request.getParameter("editProductPrice")));
                String oldPriceStr = request.getParameter("editProductOldPrice");
                p.setOldPrice(oldPriceStr != null && !oldPriceStr.isEmpty() ? Double.parseDouble(oldPriceStr) : p.getPrice());
                p.setImageUrl(request.getParameter("editProductImage"));
                String discountStr = request.getParameter("editProductDiscount");
                p.setDiscountBadge(discountStr != null && !discountStr.isEmpty() ? Integer.parseInt(discountStr) : 0);
                p.setCategoryId(Integer.parseInt(request.getParameter("editProductCategory")));
                String stockStr = request.getParameter("editProductStock");
                p.setStockQuantity(stockStr != null && !stockStr.isEmpty() ? Integer.parseInt(stockStr) : 100);
                productDAO.updateProduct(p);
            }
            response.sendRedirect(request.getContextPath() + "/admin-products");
        }
    }
}