<%@ include file="header.jsp" %>

<c:if test="${error != null}">
    <div class="alert alert-danger alert-dismissible fade show animate-in">
        ${error}
        <button class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<c:if test="${weightTrend != null}">
    <div class="alert alert-info animate-in">
        <i class="fas fa-info-circle me-2"></i>${weightTrend}
    </div>
</c:if>

<c:if test="${dietPlan != null && exercisePlan != null}">
    <div class="card mb-4 animate-in">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0"><i class="fas fa-utensils me-2"></i>一周饮食计划</h5>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead class="table-success">
                    <tr>
                        <th>星期</th>
                        <th>早餐</th>
                        <th>午餐</th>
                        <th>晚餐</th>
                        <th>加餐</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${dietPlan}" var="day">
                        <tr>
                            <td><strong>${day.key}</strong></td>
                            <td>${day.value.breakfast}</td>
                            <td>${day.value.lunch}</td>
                            <td>${day.value.dinner}</td>
                            <td>${day.value.snack}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="card mb-4 animate-in">
        <div class="card-header" style="background: linear-gradient(135deg, #6366f1, #818cf8); color: #fff;">
            <h5 class="mb-0"><i class="fas fa-running me-2"></i>一周运动计划</h5>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead class="table-primary">
                    <tr>
                        <th>星期</th>
                        <th>运动项目</th>
                        <th>时长</th>
                        <th>强度</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${exercisePlan}" var="day">
                        <tr>
                            <td><strong>${day.key}</strong></td>
                            <td>${day.value.items}</td>
                            <td>${day.value.duration}</td>
                            <td>${day.value.intensity}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="card animate-in">
        <div class="card-header bg-warning text-dark">
            <h5 class="mb-0"><i class="fas fa-lightbulb me-2"></i>健康小贴士</h5>
        </div>
        <div class="card-body">
            <ul class="list-group">
                <c:forEach items="${tips}" var="tip">
                    <li class="list-group-item"><i class="fas fa-check-circle me-2" style="color: #10b981;"></i>${tip}</li>
                </c:forEach>
            </ul>
        </div>
    </div>
</c:if>

<%@ include file="footer.jsp" %>
