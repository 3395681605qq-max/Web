package com.health.model;
import java.sql.Timestamp;
import java.time.LocalDate;

public class Checkin {
    private int checkinId;
    private int userId;
    private LocalDate checkinDate;
    private boolean exerciseCompleted;
    private boolean dietCompleted;
    private String note;
    private Timestamp createTime; // 改为Timestamp

    public Checkin() {}
    // getter/setter
    public int getCheckinId() {return checkinId;}
    public void setCheckinId(int checkinId) {this.checkinId = checkinId;}
    public int getUserId() {return userId;}
    public void setUserId(int userId) {this.userId = userId;}
    public LocalDate getCheckinDate() {return checkinDate;}
    public void setCheckinDate(LocalDate checkinDate) {this.checkinDate = checkinDate;}
    public boolean isExerciseCompleted() {return exerciseCompleted;}
    public void setExerciseCompleted(boolean exerciseCompleted) {this.exerciseCompleted = exerciseCompleted;}
    public boolean isDietCompleted() {return dietCompleted;}
    public void setDietCompleted(boolean dietCompleted) {this.dietCompleted = dietCompleted;}
    public String getNote() {return note;}
    public void setNote(String note) {this.note = note;}
    public Timestamp getCreateTime() {return createTime;}
    public void setCreateTime(Timestamp createTime) {this.createTime = createTime;}
}