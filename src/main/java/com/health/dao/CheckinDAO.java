package com.health.dao;
import com.health.model.Checkin;
import java.sql.*;
import java.time.LocalDate;

public class CheckinDAO extends BaseDAO {
    public void addCheckin(Checkin checkin) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = getConnection();
            String sql = "INSERT INTO checkins(user_id,checkin_date,exercise_completed,diet_completed,note,create_time) VALUES(?,?,?,?,?,?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, checkin.getUserId());
            pstmt.setDate(2, Date.valueOf(checkin.getCheckinDate()));
            pstmt.setBoolean(3, checkin.isExerciseCompleted());
            pstmt.setBoolean(4, checkin.isDietCompleted());
            pstmt.setString(5, checkin.getNote());
            pstmt.setTimestamp(6, checkin.getCreateTime()); // 直接用Timestamp
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt);
        }
    }

    public Checkin getCheckinByDate(int userId, LocalDate date) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            String sql = "SELECT * FROM checkins WHERE user_id = ? AND checkin_date = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            pstmt.setDate(2, Date.valueOf(date));
            rs = pstmt.executeQuery();
            if (rs.next()) {
                Checkin checkin = new Checkin();
                checkin.setCheckinId(rs.getInt("checkin_id"));
                checkin.setUserId(rs.getInt("user_id"));
                checkin.setCheckinDate(rs.getDate("checkin_date").toLocalDate());
                checkin.setExerciseCompleted(rs.getBoolean("exercise_completed"));
                checkin.setDietCompleted(rs.getBoolean("diet_completed"));
                checkin.setNote(rs.getString("note"));
                checkin.setCreateTime(rs.getTimestamp("create_time")); // 直接赋值
                return checkin;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt, rs);
        }
        return null;
    }
}