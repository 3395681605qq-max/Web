package com.health.controller;

import com.health.dao.UserDAO;
import com.health.model.User;
import com.health.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            if (userDAO.getUserByUsername(username) != null) {
                request.setAttribute("error", "用户名已存在");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }
            if (userDAO.getUserByEmail(email) != null) {
                request.setAttribute("error", "邮箱已存在");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            String encryptPwd = PasswordUtil.hashPassword(password);
            User user = new User(username, email, encryptPwd);
            userDAO.addUser(user);

            response.sendRedirect("login.jsp?success=注册成功");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "系统繁忙，请稍后重试");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
