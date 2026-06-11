package com.health.controller;

import com.health.dao.UserDAO;
import com.health.model.User;
import com.health.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/personal")
public class PersonalServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    // 严格遵循规范，无throws SQLException
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            String username = (String) session.getAttribute("username");
            User user = userDAO.getUserByUsername(username);
            request.setAttribute("user", user);
            request.getRequestDispatcher("personal.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 严格遵循规范，无throws SQLException
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            int userId = (Integer) session.getAttribute("userId");
            String action = request.getParameter("action");

            if ("updateProfile".equals(action)) {
                String email = request.getParameter("email");
                userDAO.updateEmail(userId, email);
                request.setAttribute("success", "修改成功");
            }

            if ("changePassword".equals(action)) {
                String oldPwd = request.getParameter("oldPassword");
                String newPwd = request.getParameter("newPassword");
                User user = userDAO.getUserByUsername((String) session.getAttribute("username"));

                if (PasswordUtil.checkPassword(oldPwd, user.getPassword())) {
                    String encryptPwd = PasswordUtil.hashPassword(newPwd);
                    userDAO.updatePassword(userId, encryptPwd);
                    session.invalidate();
                    response.sendRedirect("login.jsp?success=密码修改成功");
                    return;
                }
                request.setAttribute("error", "原密码错误");
            }
            doGet(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}