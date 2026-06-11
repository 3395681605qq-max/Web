<%@ include file="header.jsp" %>

<div class="row animate-in">
    <div class="col-md-4">
        <div class="card">
            <div class="card-header" style="background: linear-gradient(135deg, #7c3aed, #a78bfa); color: #fff;">
                <h5 class="mb-0"><i class="fas fa-clock me-2"></i>历史健康计划</h5>
            </div>
            <div class="list-group list-group-flush">
                <c:forEach items="${plans}" var="p">
                    <div class="list-group-item list-group-item-action d-flex justify-content-between align-items-center">
                        <a href="history?planId=${p.planId}" class="text-decoration-none flex-grow-1" style="color: inherit;">
                            <div style="font-weight: 600; color: #374151;">计划编号：${p.planId}</div>
                            <small style="color: #9ca3af;">生成时间：${p.generateTime}</small>
                        </a>
                        <button class="btn btn-sm btn-outline-danger ms-2" onclick="confirmDelete(${p.planId})" title="删除">
                            <i class="fas fa-trash-alt"></i>
                        </button>
                    </div>
                </c:forEach>
                <c:if test="${empty plans}">
                    <div class="list-group-item text-center text-muted py-4">
                        <i class="fas fa-inbox fa-2x mb-2 d-block" style="color: #d1d5db;"></i>
                        暂无历史计划
                    </div>
                </c:if>
            </div>
        </div>
    </div>

    <div class="col-md-8">
        <c:if test="${selectedDiet != null && selectedExercise != null}">
        <div class="card mb-3">
            <div class="card-header bg-success text-white">
                <h5 class="mb-0"><i class="fas fa-utensils me-2"></i>饮食计划</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead class="table-success"><tr><th>星期</th><th>早餐</th><th>午餐</th><th>晚餐</th><th>加餐</th></tr></thead>
                        <tbody>
                        <c:forEach items="${selectedDiet}" var="d">
                            <tr>
                                <td><strong>${d.key}</strong></td>
                                <td>${d.value.breakfast}</td>
                                <td>${d.value.lunch}</td>
                                <td>${d.value.dinner}</td>
                                <td>${d.value.snack}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header" style="background: linear-gradient(135deg, #6366f1, #818cf8); color: #fff;">
                <h5 class="mb-0"><i class="fas fa-running me-2"></i>运动计划</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead class="table-primary"><tr><th>星期</th><th>运动项目</th><th>时长</th><th>强度</th></tr></thead>
                        <tbody>
                        <c:forEach items="${selectedExercise}" var="e">
                            <tr>
                                <td><strong>${e.key}</strong></td>
                                <td>${e.value.items}</td>
                                <td>${e.value.duration}</td>
                                <td>${e.value.intensity}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        </c:if>

        <c:if test="${selectedDiet == null}">
            <div class="card">
                <div class="card-body text-center py-5" style="color: #9ca3af;">
                    <i class="fas fa-hand-pointer fa-3x mb-3 d-block" style="color: #d1d5db;"></i>
                    <p>请在左侧选择历史计划查看详情</p>
                </div>
            </div>
        </c:if>
    </div>
</div>

<script>
function confirmDelete(planId) {
    if (confirm("确定要删除该历史健康计划吗？此操作不可恢复。")) {
        window.location.href = "history?action=delete&planId=" + planId;
    }
}
</script>

<%@ include file="footer.jsp" %>