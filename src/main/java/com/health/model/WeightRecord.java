package com.health.model;
import java.sql.Timestamp;
import java.time.LocalDate;

public class WeightRecord {
    private int recordId;
    private int userId;
    private double weight;
    private LocalDate recordDate;
    private Timestamp createTime; // 改为Timestamp

    public WeightRecord() {}
    // getter/setter
    public int getRecordId() {return recordId;}
    public void setRecordId(int recordId) {this.recordId = recordId;}
    public int getUserId() {return userId;}
    public void setUserId(int userId) {this.userId = userId;}
    public double getWeight() {return weight;}
    public void setWeight(double weight) {this.weight = weight;}
    public LocalDate getRecordDate() {return recordDate;}
    public void setRecordDate(LocalDate recordDate) {this.recordDate = recordDate;}
    public Timestamp getCreateTime() {return createTime;}
    public void setCreateTime(Timestamp createTime) {this.createTime = createTime;}
}