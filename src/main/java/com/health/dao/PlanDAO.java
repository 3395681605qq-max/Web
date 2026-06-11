package com.health.dao;
import com.health.model.Plan;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlanDAO extends BaseDAO {
    public void savePlan(Plan plan) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = getConnection();
            String sql = "INSERT INTO plans(user_id,diet_plan,exercise_plan,generate_time) VALUES(?,?,?,?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, plan.getUserId());
            pstmt.setString(2, plan.getDietPlan());
            pstmt.setString(3, plan.getExercisePlan());
            pstmt.setTimestamp(4, plan.getGenerateTime());
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt);
        }
    }

    public List<Plan> getPlansByUserId(int userId) {
        List<Plan> plans = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            String sql = "SELECT * FROM plans WHERE user_id = ? ORDER BY generate_time DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Plan plan = new Plan();
                plan.setPlanId(rs.getInt("plan_id"));
                plan.setUserId(rs.getInt("user_id"));
                plan.setDietPlan(rs.getString("diet_plan"));
                plan.setExercisePlan(rs.getString("exercise_plan"));
                plan.setGenerateTime(rs.getTimestamp("generate_time"));
                plans.add(plan);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt, rs);
        }
        return plans;
    }

    public Plan getPlanById(int planId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            String sql = "SELECT * FROM plans WHERE plan_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, planId);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                Plan plan = new Plan();
                plan.setPlanId(rs.getInt("plan_id"));
                plan.setUserId(rs.getInt("user_id"));
                plan.setDietPlan(rs.getString("diet_plan"));
                plan.setExercisePlan(rs.getString("exercise_plan"));
                plan.setGenerateTime(rs.getTimestamp("generate_time"));
                return plan;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt, rs);
        }
        return null;
    }

    public boolean deletePlan(int planId, int userId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = getConnection();
            String sql = "DELETE FROM plans WHERE plan_id = ? AND user_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, planId);
            pstmt.setInt(2, userId);
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            close(conn, pstmt);
        }
        return false;
    }
}