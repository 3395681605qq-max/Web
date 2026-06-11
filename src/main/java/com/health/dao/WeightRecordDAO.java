package com.health.dao;
import com.health.model.WeightRecord;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class WeightRecordDAO extends BaseDAO {
    public void addRecord(WeightRecord record) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = getConnection();
            String sql = "INSERT INTO weight_records(user_id,weight,record_date,create_time) VALUES(?,?,?,?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, record.getUserId());
            pstmt.setDouble(2, record.getWeight());
            pstmt.setDate(3, Date.valueOf(record.getRecordDate()));
            pstmt.setTimestamp(4, record.getCreateTime()); // 直接用Timestamp
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt);
        }
    }

    public List<WeightRecord> getRecordsByUserId(int userId) {
        List<WeightRecord> records = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            String sql = "SELECT * FROM weight_records WHERE user_id = ? ORDER BY record_date DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                WeightRecord record = new WeightRecord();
                record.setRecordId(rs.getInt("record_id"));
                record.setUserId(rs.getInt("user_id"));
                record.setWeight(rs.getDouble("weight"));
                record.setRecordDate(rs.getDate("record_date").toLocalDate());
                record.setCreateTime(rs.getTimestamp("create_time")); // 直接赋值
                records.add(record);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt, rs);
        }
        return records;
    }
}