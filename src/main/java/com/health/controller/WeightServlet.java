package com.health.controller;

import com.alibaba.fastjson2.JSONArray;
import com.health.dao.WeightRecordDAO;
import com.health.model.WeightRecord;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@WebServlet("/weight")
public class WeightServlet extends HttpServlet {
    private WeightRecordDAO weightRecordDAO;

    @Override
    public void init() {
        weightRecordDAO = new WeightRecordDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        // get records sorted by date DESC from DAO
        List<WeightRecord> records = weightRecordDAO.getRecordsByUserId(userId);
        request.setAttribute("records", records);

        // reverse for chart (ascending order)
        List<WeightRecord> reversed = new ArrayList<>(records);
        Collections.reverse(reversed);
        JSONArray labels = new JSONArray();
        JSONArray data = new JSONArray();
        for (WeightRecord r : reversed) {
            labels.add(r.getRecordDate().toString());
            data.add(r.getWeight());
        }
        request.setAttribute("chartLabels", labels.toJSONString());
        request.setAttribute("chartData", data.toJSONString());

        request.getRequestDispatcher("weight.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        WeightRecord record = new WeightRecord();
        record.setUserId(userId);
        record.setWeight(Double.parseDouble(request.getParameter("weight")));
        record.setRecordDate(LocalDate.parse(request.getParameter("recordDate")));
        record.setCreateTime(new Timestamp(System.currentTimeMillis()));

        weightRecordDAO.addRecord(record);
        response.sendRedirect("weight");
    }
}