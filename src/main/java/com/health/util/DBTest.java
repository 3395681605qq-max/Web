package com.health.util;

import java.sql.Connection;
import java.sql.SQLException;

/**
 * 数据库连接测试类
 * 运行该类可验证数据库是否能正常连接
 */
public class DBTest {
    public static void main(String[] args) {
        try (Connection conn = DBUtil.getConnection()) {
            System.out.println("✅ 数据库连接成功！");
        } catch (SQLException e) {
            System.err.println("❌ 数据库连接失败！");
            e.printStackTrace();
        }
    }
}