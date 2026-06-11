package com.health.controller;

import com.alibaba.fastjson2.JSONObject;
import com.health.dao.HealthProfileDAO;
import com.health.dao.PlanDAO;
import com.health.dao.WeightRecordDAO;
import com.health.model.HealthProfile;
import com.health.model.Plan;
import com.health.model.WeightRecord;
import com.health.util.DeepSeekUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/plan")
public class PlanServlet extends HttpServlet {
    private HealthProfileDAO profileDAO;
    private WeightRecordDAO weightRecordDAO;
    private PlanDAO planDAO;

    @Override
    public void init() {
        profileDAO = new HealthProfileDAO();
        weightRecordDAO = new WeightRecordDAO();
        planDAO = new PlanDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        // 获取用户健康档案
        HealthProfile profile = profileDAO.getProfileByUserId(userId);
        if (profile == null) {
            response.sendRedirect("profile");
            return;
        }

        // 构造用户信息字符串
        String userInfo = String.format(
                "年龄：%d岁，性别：%s，身高：%.1fcm，当前体重：%.1fkg，活动水平：%s，饮食偏好：%s，健康目标：%s",
                profile.getAge(), profile.getGender(), profile.getHeight(),
                profile.getWeight(), profile.getActivityLevel(),
                profile.getDietPreference(), profile.getHealthGoal()
        );

        // 计算BMI
        double heightM = profile.getHeight() / 100;
        double bmi = profile.getWeight() / (heightM * heightM);

        // 健康风险评估
        String healthRisk;
        if (bmi < 18.5) {
            healthRisk = "体重过轻，可能存在营养不良风险";
        } else if (bmi < 24) {
            healthRisk = "体重正常，健康风险较低";
        } else if (bmi < 28) {
            healthRisk = "超重，存在轻度健康风险";
        } else {
            healthRisk = "肥胖，存在中度至重度健康风险";
        }

        // 获取体重变化趋势
        List<WeightRecord> records = weightRecordDAO.getRecordsByUserId(userId);
        String weightTrend;
        if (records.size() < 2) {
            weightTrend = "暂无足够的体重记录，无法分析趋势，请先记录至少两次体重";
        } else {
            WeightRecord latest = records.get(0);
            WeightRecord previous = records.get(1);
            double change = latest.getWeight() - previous.getWeight();
            double changePercent = (change / previous.getWeight()) * 100;

            if (change < -2) {
                weightTrend = String.format("过去一周体重下降了%.1fkg(%.1f%%)，下降速度过快，建议适当增加热量摄入，避免营养不良",
                        Math.abs(change), Math.abs(changePercent));
            } else if (change < -0.5) {
                weightTrend = String.format("过去一周体重下降了%.1fkg(%.1f%%)，下降速度正常，继续保持",
                        Math.abs(change), Math.abs(changePercent));
            } else if (change > 0.5) {
                weightTrend = String.format("过去一周体重上升了%.1fkg(%.1f%%)，建议适当减少热量摄入或增加运动量",
                        change, changePercent);
            } else {
                weightTrend = String.format("过去一周体重变化不大(%.1fkg)，处于平台期，建议调整饮食结构和运动方式", change);
            }
        }

        // 调用DeepSeek API生成计划（使用完整参数版本）
        JSONObject planJson = DeepSeekUtil.generatePlan(userInfo, weightTrend, bmi, healthRisk);
        if (planJson == null) {
            request.setAttribute("error", "AI计划生成失败，请检查网络连接和API密钥后重试");
            request.getRequestDispatcher("plan.jsp").forward(request, response);
            return;
        }

        // 保存计划到数据库
        Plan plan = new Plan();
        plan.setUserId(userId);
        plan.setDietPlan(planJson.getJSONObject("dietPlan").toJSONString());
        plan.setExercisePlan(planJson.getJSONObject("exercisePlan").toJSONString());
        plan.setGenerateTime(new java.sql.Timestamp(System.currentTimeMillis()));
        planDAO.savePlan(plan);

        // 将计划传递给前端
        request.setAttribute("dietPlan", planJson.getJSONObject("dietPlan"));
        request.setAttribute("exercisePlan", planJson.getJSONObject("exercisePlan"));
        request.setAttribute("weightTrend", weightTrend);
        request.setAttribute("tips", planJson.getJSONArray("tips"));
        request.getRequestDispatcher("plan.jsp").forward(request, response);
    }
}