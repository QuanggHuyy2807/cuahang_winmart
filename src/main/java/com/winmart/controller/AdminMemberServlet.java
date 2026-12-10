package com.winmart.controller;

import com.winmart.dao.UserDAO;
import com.winmart.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = {"/admin-members", "/admin-delete-member"})
public class AdminMemberServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    // Kiểm tra quyền admin
    private User checkAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;
        return (user != null && "admin".equals(user.getRole())) ? user : null;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (checkAdmin(request) == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getServletPath();

        if (action.equals("/admin-members")) {
            request.setAttribute("members", userDAO.getAllMembers());
            request.getRequestDispatcher("/admin-members.jsp").forward(request, response);

        } else if (action.equals("/admin-delete-member")) {
            String idStr = request.getParameter("id");
            if (idStr != null) {
                userDAO.deleteUser(Integer.parseInt(idStr));
            }
            response.sendRedirect(request.getContextPath() + "/admin-members");
        }
    }
}
