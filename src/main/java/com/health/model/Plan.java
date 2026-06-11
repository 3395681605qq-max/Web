package com.health.model;
import java.sql.Timestamp;

public class Plan {
    private int planId;
    private int userId;
    private String dietPlan;
    private String exercisePlan;
    private Timestamp generateTime; // 改为Timestamp

    public Plan() {}
    public Plan(int userId, String dietPlan, String exercisePlan, Timestamp generateTime) {
        this.userId = userId;
        this.dietPlan = dietPlan;
        this.exercisePlan = exercisePlan;
        this.generateTime = generateTime;
    }

    // getter/setter
    public int getPlanId() {return planId;}
    public void setPlanId(int planId) {this.planId = planId;}
    public int getUserId() {return userId;}
    public void setUserId(int userId) {this.userId = userId;}
    public String getDietPlan() {return dietPlan;}
    public void setDietPlan(String dietPlan) {this.dietPlan = dietPlan;}
    public String getExercisePlan() {return exercisePlan;}
    public void setExercisePlan(String exercisePlan) {this.exercisePlan = exercisePlan;}
    public Timestamp getGenerateTime() {return generateTime;}
    public void setGenerateTime(Timestamp generateTime) {this.generateTime = generateTime;}
}