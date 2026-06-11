<%@ include file="header.jsp" %>

<div class="row justify-content-center">
    <div class="col-md-8 col-lg-6">
        <div class="card shadow animate-in">
            <div class="card-header bg-info text-white text-center py-3">
                <h4 class="mb-0"><i class="fas fa-user-md me-2"></i>个人健康档案</h4>
            </div>
            <div class="card-body p-4">
                <c:if test="${param.success != null}">
                    <div class="alert alert-success alert-dismissible fade show">
                        ${param.success}
                        <button class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${error != null}">
                    <div class="alert alert-danger alert-dismissible fade show">
                        ${error}
                        <button class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/profile" method="post">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="fas fa-calendar-alt me-1" style="color:#06b6d4;"></i>年龄</label>
                            <input type="number" name="age" class="form-control" min="1" max="120" value="${profile.age}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="fas fa-venus-mars me-1" style="color:#06b6d4;"></i>性别</label>
                            <select name="gender" class="form-select" required>
                                <option value="男" ${profile.gender == '男' ? 'selected' : ''}>男</option>
                                <option value="女" ${profile.gender == '女' ? 'selected' : ''}>女</option>
                                <option value="其他" ${profile.gender == '其他' ? 'selected' : ''}>其他</option>
                            </select>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="fas fa-ruler-vertical me-1" style="color:#06b6d4;"></i>身高 (cm)</label>
                            <input type="number" step="0.1" name="height" class="form-control" value="${profile.height}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="fas fa-weight-scale me-1" style="color:#06b6d4;"></i>当前体重 (kg)</label>
                            <input type="number" step="0.1" name="weight" class="form-control" value="${profile.weight}" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-bullseye me-1" style="color:#06b6d4;"></i>目标体重 (kg)</label>
                        <input type="number" step="0.1" name="targetWeight" class="form-control" value="${profile.targetWeight}">
                        <div class="form-text" style="color: #9ca3af;">选填，设置你的理想体重</div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="fas fa-walking me-1" style="color:#06b6d4;"></i>日常活动水平</label>
                            <select name="activityLevel" class="form-select" required>
                                <option value="低" ${profile.activityLevel == '低' ? 'selected' : ''}>低 (久坐)</option>
                                <option value="中" ${profile.activityLevel == '中' ? 'selected' : ''}>中 (轻度运动)</option>
                                <option value="高" ${profile.activityLevel == '高' ? 'selected' : ''}>高 (大量运动)</option>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="fas fa-utensils me-1" style="color:#06b6d4;"></i>饮食偏好</label>
                            <select name="dietPreference" class="form-select" required>
                                <option value="素食" ${profile.dietPreference == '素食' ? 'selected' : ''}>素食</option>
                                <option value="均衡" ${profile.dietPreference == '均衡' ? 'selected' : ''}>均衡饮食</option>
                                <option value="高蛋白" ${profile.dietPreference == '高蛋白' ? 'selected' : ''}>高蛋白</option>
                                <option value="低碳水" ${profile.dietPreference == '低碳水' ? 'selected' : ''}>低碳水</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label"><i class="fas fa-flag-checkered me-1" style="color:#06b6d4;"></i>健康目标</label>
                        <select name="healthGoal" class="form-select" required>
                            <option value="减肥" ${profile.healthGoal == '减肥' ? 'selected' : ''}>减肥</option>
                            <option value="增肌" ${profile.healthGoal == '增肌' ? 'selected' : ''}>增肌</option>
                            <option value="保持健康" ${profile.healthGoal == '保持健康' ? 'selected' : ''}>保持健康</option>
                        </select>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-info btn-lg text-white">保存档案</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- BMI健康评估卡片 -->
        <c:if test="${bmi != null}">
        <div class="card shadow animate-in mt-4">
            <div class="card-header text-white text-center py-3" style="background: linear-gradient(135deg, #f97316, #ef4444);">
                <h5 class="mb-0"><i class="fas fa-heartbeat me-2"></i>BMI 健康评估</h5>
            </div>
            <div class="card-body p-4 text-center">
                <div style="font-size: 3rem; font-weight: 800;
                    <c:choose>
                        <c:when test="${bmiStatus == '正常'}">color: #10b981;</c:when>
                        <c:when test="${bmiStatus == '偏瘦'}">color: #f59e0b;</c:when>
                        <c:when test="${bmiStatus == '超重'}">color: #f97316;</c:when>
                        <c:otherwise>color: #ef4444;</c:otherwise>
                    </c:choose>
                ">${bmi}</div>
                <div style="font-size: 1.2rem; font-weight: 600; color: #374151; margin-top: 0.5rem;">
                    BMI 指数 —
                    <span style="
                        <c:choose>
                            <c:when test="${bmiStatus == '正常'}">color: #10b981;</c:when>
                            <c:when test="${bmiStatus == '偏瘦'}">color: #f59e0b;</c:when>
                            <c:when test="${bmiStatus == '超重'}">color: #f97316;</c:when>
                            <c:otherwise>color: #ef4444;</c:otherwise>
                        </c:choose>
                    ">${bmiStatus}</span>
                </div>
                <div class="mt-3 p-3" style="background: #f0f9ff; border-radius: 12px; text-align: left; color: #475569; line-height: 1.7;">
                    <i class="fas fa-lightbulb me-2" style="color: #f59e0b;"></i>${bmiAdvice}
                </div>
                <div class="mt-3 d-flex justify-content-center gap-2">
                    <span class="badge" style="background: #fef3c7; color: #92400e;">偏瘦 &lt; 18.5</span>
                    <span class="badge" style="background: #d1fae5; color: #065f46;">正常 18.5 - 23.9</span>
                    <span class="badge" style="background: #fed7aa; color: #9a3412;">超重 24 - 27.9</span>
                    <span class="badge" style="background: #fecaca; color: #991b1b;">肥胖 >= 28</span>
                </div>
            </div>
        </div>
        </c:if>
    </div>
</div>

<%@ include file="footer.jsp" %>