package com.health.dao;

import com.health.model.HealthProfile;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class HealthProfileDAO extends BaseDAO {
    public HealthProfile getProfileByUserId(int userId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            String sql = "SELECT * FROM health_profiles WHERE user_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                HealthProfile profile = new HealthProfile();
                profile.setProfileId(rs.getInt("profile_id"));
                profile.setUserId(rs.getInt("user_id"));
                profile.setAge(rs.getInt("age"));
                profile.setGender(rs.getString("gender"));
                profile.setHeight(rs.getDouble("height"));
                profile.setWeight(rs.getDouble("weight"));
                profile.setTargetWeight(rs.getDouble("target_weight"));
                profile.setActivityLevel(rs.getString("activity_level"));
                profile.setDietPreference(rs.getString("diet_preference"));
                profile.setHealthGoal(rs.getString("health_goal"));
                return profile;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt, rs);
        }
        return null;
    }

    public void saveProfile(HealthProfile profile) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            if (profile.getProfileId() == 0) {
                String sql = "INSERT INTO health_profiles (user_id, age, gender, height, weight, target_weight, activity_level, diet_preference, health_goal) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
                pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                pstmt.setInt(1, profile.getUserId());
                pstmt.setInt(2, profile.getAge());
                pstmt.setString(3, profile.getGender());
                pstmt.setDouble(4, profile.getHeight());
                pstmt.setDouble(5, profile.getWeight());
                pstmt.setDouble(6, profile.getTargetWeight());
                pstmt.setString(7, profile.getActivityLevel());
                pstmt.setString(8, profile.getDietPreference());
                pstmt.setString(9, profile.getHealthGoal());
                pstmt.executeUpdate();
                rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    profile.setProfileId(rs.getInt(1));
                }
            } else {
                String sql = "UPDATE health_profiles SET age=?, gender=?, height=?, weight=?, target_weight=?, activity_level=?, diet_preference=?, health_goal=? WHERE profile_id=?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, profile.getAge());
                pstmt.setString(2, profile.getGender());
                pstmt.setDouble(3, profile.getHeight());
                pstmt.setDouble(4, profile.getWeight());
                pstmt.setDouble(5, profile.getTargetWeight());
                pstmt.setString(6, profile.getActivityLevel());
                pstmt.setString(7, profile.getDietPreference());
                pstmt.setString(8, profile.getHealthGoal());
                pstmt.setInt(9, profile.getProfileId());
                pstmt.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            close(conn, pstmt);
        }
    }
}