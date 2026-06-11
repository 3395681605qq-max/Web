package com.health.controller;

import com.health.dao.HealthProfileDAO;
import com.health.model.HealthProfile;
import com.health.util.BMIUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private HealthProfileDAO profileDAO;

    @Override
    public void init() {
        profileDAO = new HealthProfileDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        HealthProfile profile = profileDAO.getProfileByUserId(userId);
        if (profile == null) {
            profile = new HealthProfile();
            profile.setUserId(userId);
        } else {
            double bmi = BMIUtil.calculateBMI(profile.getWeight(), profile.getHeight());
            request.setAttribute("bmi", String.format("%.1f", bmi));
            request.setAttribute("bmiStatus", BMIUtil.getBMIStatus(bmi));
            request.setAttribute("bmiAdvice", BMIUtil.getBMIAdvice(bmi));
        }

        request.setAttribute("profile", profile);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            int userId = (int) session.getAttribute("userId");

            HealthProfile profile = profileDAO.getProfileByUserId(userId);
            if (profile == null) {
                profile = new HealthProfile();
                profile.setUserId(userId);
            }

            profile.setAge(Integer.parseInt(request.getParameter("age")));
            profile.setGender(request.getParameter("gender"));
            profile.setHeight(Double.parseDouble(request.getParameter("height")));
            profile.setWeight(Double.parseDouble(request.getParameter("weight")));
            String targetWeightStr = request.getParameter("targetWeight");
            if (targetWeightStr != null && !targetWeightStr.isEmpty()) {
                profile.setTargetWeight(Double.parseDouble(targetWeightStr));
            }
            profile.setActivityLevel(request.getParameter("activityLevel"));
            profile.setDietPreference(request.getParameter("dietPreference"));
            profile.setHealthGoal(request.getParameter("healthGoal"));

            profileDAO.saveProfile(profile);
            String encodedMsg = URLEncoder.encode("\u5065\u5eb7\u6863\u6848\u4fdd\u5b58\u6210\u529f", StandardCharsets.UTF_8);
            response.sendRedirect("profile?success=" + encodedMsg);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "\u4fdd\u5b58\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5");
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        }
    }
}