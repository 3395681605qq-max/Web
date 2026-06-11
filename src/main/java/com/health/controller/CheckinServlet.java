package com.health.controller;

import com.health.dao.CheckinDAO;
import com.health.model.Checkin;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDate;

@WebServlet("/checkin")
public class CheckinServlet extends HttpServlet {
    private CheckinDAO checkinDAO;

    @Override
    public void init() {
        checkinDAO = new CheckinDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        LocalDate today = LocalDate.now();
        Checkin todayCheckin = checkinDAO.getCheckinByDate(userId, today);
        request.setAttribute("todayCheckin", todayCheckin);

        request.getRequestDispatcher("checkin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        LocalDate today = LocalDate.now();
        Checkin checkin = new Checkin();
        checkin.setUserId(userId);
        checkin.setCheckinDate(today);
        checkin.setExerciseCompleted("on".equals(request.getParameter("exerciseCompleted")));
        checkin.setDietCompleted("on".equals(request.getParameter("dietCompleted")));
        checkin.setNote(request.getParameter("note"));
        checkin.setCreateTime(new Timestamp(System.currentTimeMillis()));

        checkinDAO.addCheckin(checkin);
        response.sendRedirect("checkin");
    }
}