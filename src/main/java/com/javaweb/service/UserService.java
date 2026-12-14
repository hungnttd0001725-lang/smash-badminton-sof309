package com.javaweb.service;

import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;

public class UserService {
    private UserDAO userDAO = new UserDAO();

    public NguoiDung login(String email, String password) {
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            return null;
        }
        return userDAO.login(email, password);
    }

    public boolean register(NguoiDung user) {
        if (userDAO.checkEmailExist(user.getEmail())) {
            return false;
        }
        return userDAO.register(user);
    }

    public boolean isEmailExist(String email) {
        return userDAO.checkEmailExist(email);
    }
}
