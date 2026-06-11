package com.health.service;

import com.health.dao.UserDAO;
import com.health.model.User;
import com.health.util.PasswordUtil;

public class UserService {
    private UserDAO userDAO = new UserDAO();

    public User login(String username, String password) {
        User user = userDAO.getUserByUsername(username);
        if (user != null && PasswordUtil.checkPassword(password, user.getPassword())) {
            return user;
        }
        return null;
    }

    public boolean register(String username, String password, String email) {
        if (userDAO.getUserByUsername(username) != null) {
            return false;
        }
        String hashedPassword = PasswordUtil.hashPassword(password);
        User user = new User(username, email, hashedPassword);
        userDAO.addUser(user);
        return true;
    }

    public boolean changePassword(int userId, String oldPassword, String newPassword) {
        User user = userDAO.getUserById(userId);
        if (user == null || !PasswordUtil.checkPassword(oldPassword, user.getPassword())) {
            return false;
        }
        String hashedNewPassword = PasswordUtil.hashPassword(newPassword);
        userDAO.updatePassword(userId, hashedNewPassword);
        return true;
    }

    public boolean updateProfile(int userId, String email) {
        userDAO.updateEmail(userId, email);
        return true;
    }
}