package com.health.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtil {
    // 你代码调用的方法，直接保留
    public static String hashPassword(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt());
    }
    public static boolean checkPassword(String raw, String encoded) {
        return BCrypt.checkpw(raw, encoded);
    }
}