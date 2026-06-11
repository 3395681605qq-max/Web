package com.health.util;

public class BMIUtil {
    // 计算BMI指数
    public static double calculateBMI(double weight, double height) {
        if (height <= 0 || weight <= 0) {
            return 0;
        }
        // 身高转换为米
        double heightInMeters = height / 100.0;
        return weight / (heightInMeters * heightInMeters);
    }

    // 获取BMI状态
    public static String getBMIStatus(double bmi) {
        if (bmi < 18.5) {
            return "偏瘦";
        } else if (bmi < 24) {
            return "正常";
        } else if (bmi < 28) {
            return "超重";
        } else {
            return "肥胖";
        }
    }

    // 获取BMI建议
    public static String getBMIAdvice(double bmi) {
        if (bmi < 18.5) {
            return "你的体重偏轻，建议适当增加热量摄入，多吃富含蛋白质和健康脂肪的食物，同时进行力量训练增加肌肉量。";
        } else if (bmi < 24) {
            return "你的体重处于正常范围，继续保持健康的饮食和运动习惯即可。";
        } else if (bmi < 28) {
            return "你的体重超重，建议适当减少热量摄入，增加有氧运动，每周至少进行150分钟中等强度运动。";
        } else {
            return "你的体重属于肥胖范围，建议在医生或专业营养师的指导下进行减重，控制饮食并增加运动量。";
        }
    }
}