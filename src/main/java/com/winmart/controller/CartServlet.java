package com.winmart.controller;

import com.winmart.dao.ProductDAO;
import com.winmart.model.CartItem;
import com.winmart.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/cart", "/add-to-cart", "/update-cart", "/remove-cart"})
public class CartServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();

    // Lấy giỏ hàng từ session (tạo mới nếu chưa có)
    @SuppressWarnings("unchecked")
    private List<CartItem> getCart(HttpServletRequest request) {
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }

    // Tính tổng số sản phẩm trong giỏ
    private int getCartCount(List<CartItem> cart) {
        int count = 0;
        for (CartItem item : cart) {
            count += item.getQuantity();
        }
        return count;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();

        if (action.equals("/cart")) {
            // Hiển thị trang giỏ hàng
            List<CartItem> cart = getCart(request);
            double totalAmount = 0;
            for (CartItem item : cart) {
                totalAmount += item.getSubtotal();
            }
            request.setAttribute("cartItems", cart);
            request.setAttribute("cartTotal", totalAmount);
            request.setAttribute("cartCount", getCartCount(cart));
            request.getRequestDispatcher("/cart.jsp").forward(request, response);

        } else if (action.equals("/remove-cart")) {
            // Xóa sản phẩm khỏi giỏ hàng
            String idStr = request.getParameter("id");
            if (idStr != null) {
                int productId = Integer.parseInt(idStr);
                List<CartItem> cart = getCart(request);
                cart.removeIf(item -> item.getProduct().getId() == productId);
                request.getSession().setAttribute("cartCount", getCartCount(cart));
            }
            response.sendRedirect(request.getContextPath() + "/cart");

        } else if (action.equals("/add-to-cart")) {
            // Thêm vào giỏ (GET - từ trang chủ)
            addToCart(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();

        if (action.equals("/add-to-cart")) {
            addToCart(request, response);

        } else if (action.equals("/update-cart")) {
            // Cập nhật số lượng
            String idStr = request.getParameter("id");
            String qtyStr = request.getParameter("quantity");
            if (idStr != null && qtyStr != null) {
                int productId = Integer.parseInt(idStr);
                int quantity = Integer.parseInt(qtyStr);
                List<CartItem> cart = getCart(request);
                for (CartItem item : cart) {
                    if (item.getProduct().getId() == productId) {
                        if (quantity <= 0) {
                            cart.remove(item);
                        } else {
                            item.setQuantity(quantity);
                        }
                        break;
                    }
                }
                request.getSession().setAttribute("cartCount", getCartCount(cart));
            }
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    // Xử lý thêm sản phẩm vào giỏ
    private void addToCart(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String idStr = request.getParameter("id");
        String qtyStr = request.getParameter("quantity");
        String isBuyNow = request.getParameter("buyNow");
        String isAjax = request.getParameter("ajax");
        String requestedWith = request.getHeader("X-Requested-With");

        int quantity = 1;
        if (qtyStr != null && !qtyStr.isEmpty()) {
            try {
                quantity = Math.max(1, Integer.parseInt(qtyStr));
            } catch (NumberFormatException ignored) {}
        }

        int newCartCount = 0;
        if (idStr != null) {
            try {
                int productId = Integer.parseInt(idStr);
                Product product = productDAO.getProductById(productId);
                if (product != null) {
                    List<CartItem> cart = getCart(request);
                    boolean found = false;
                    for (CartItem item : cart) {
                        if (item.getProduct().getId() == productId) {
                            item.setQuantity(item.getQuantity() + quantity);
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                        cart.add(new CartItem(product, quantity));
                    }
                    newCartCount = getCartCount(cart);
                    request.getSession().setAttribute("cartCount", newCartCount);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Nếu là yêu cầu Mua ngay -> chuyển thẳng tới trang checkout
        if ("true".equalsIgnoreCase(isBuyNow)) {
            response.sendRedirect(request.getContextPath() + "/checkout");
            return;
        }

        // Nếu là yêu cầu AJAX
        if ("true".equalsIgnoreCase(isAjax) || "XMLHttpRequest".equalsIgnoreCase(requestedWith)) {
            response.setContentType("application/json; charset=UTF-8");
            response.getWriter().print("{\"success\":true,\"cartCount\":" + newCartCount + ",\"message\":\"Đã thêm sản phẩm vào giỏ hàng thành công!\"}");
            return;
        }

        // Quay lại trang trước đó
        String referer = request.getHeader("Referer");
        response.sendRedirect(referer != null ? referer : request.getContextPath() + "/home");
    }
}
