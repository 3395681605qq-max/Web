package com.health.controller;

import com.alibaba.fastjson2.JSONObject;
import com.health.dao.PlanDAO;
import com.health.model.Plan;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/history")
public class HistoryServlet extends HttpServlet {
    private PlanDAO planDAO;

    @Override
    public void init() {
        planDAO = new PlanDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        // handle delete action
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            String planIdParam = request.getParameter("planId");
            if (planIdParam != null) {
                int planId = Integer.parseInt(planIdParam);
                planDAO.deletePlan(planId, userId);
            }
            response.sendRedirect("history");
            return;
        }

        List<Plan> plans = planDAO.getPlansByUserId(userId);
        request.setAttribute("plans", plans);

        String planIdParam = request.getParameter("planId");
        if (planIdParam != null) {
            int planId = Integer.parseInt(planIdParam);
            Plan selectedPlan = planDAO.getPlanById(planId);
            if (selectedPlan != null) {
                request.setAttribute("selectedDiet", JSONObject.parseObject(selectedPlan.getDietPlan()));
                request.setAttribute("selectedExercise", JSONObject.parseObject(selectedPlan.getExercisePlan()));
            }
        }

        request.getRequestDispatcher("history.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}