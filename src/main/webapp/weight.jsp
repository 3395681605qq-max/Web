<%@ include file="header.jsp" %>

<div class="card animate-in">
    <div class="card-header bg-success text-white">
        <h5 class="mb-0"><i class="fas fa-weight me-2"></i>体重记录管理</h5>
    </div>
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/weight" method="post" class="row g-3 mb-4">
            <div class="col-md-4">
                <label class="form-label"><i class="fas fa-weight-scale me-1" style="color:#10b981;"></i>体重(kg)</label>
                <input type="number" step="0.1" name="weight" class="form-control" required placeholder="输入体重">
            </div>
            <div class="col-md-4">
                <label class="form-label"><i class="fas fa-calendar me-1" style="color:#10b981;"></i>记录日期</label>
                <input type="date" name="recordDate" class="form-control" required>
            </div>
            <div class="col-md-4 d-flex align-items-end">
                <button type="submit" class="btn btn-success w-100">保存记录</button>
            </div>
        </form>

        <!-- 体重趋势图 -->
        <c:if test="${not empty records}">
        <div class="chart-container mb-4">
            <div style="font-weight: 700; font-size: 1.1rem; color: #059669; margin-bottom: 1rem;">
                <i class="fas fa-chart-line me-2"></i>体重变化趋势
            </div>
            <canvas id="weightChart" height="100"></canvas>
        </div>
        </c:if>

        <h5 class="border-bottom pb-2" style="color: #374151;"><i class="fas fa-history me-2" style="color:#10b981;"></i>历史体重记录</h5>
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead style="background: linear-gradient(135deg, #d1fae5, #a7f3d0);">
                <tr>
                    <th>记录日期</th>
                    <th>体重(kg)</th>
                    <th>创建时间</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${records}" var="item">
                    <tr>
                        <td><span class="badge" style="background: #d1fae5; color: #065f46;">${item.recordDate}</span></td>
                        <td><strong style="color: #059669;">${item.weight} kg</strong></td>
                        <td style="color: #6b7280;">${item.createTime}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty records}">
                    <tr>
                        <td colspan="3" class="text-center text-muted py-4">
                            <i class="fas fa-inbox fa-2x mb-2 d-block" style="color: #d1d5db;"></i>
                            暂无体重记录，请添加第一条记录
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Chart.js 体重趋势图 -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script>
(function() {
    var labels = ${chartLabels != null ? chartLabels : '[]'};
    var data = ${chartData != null ? chartData : '[]'};
    if (labels.length > 0) {
        var ctx = document.getElementById("weightChart").getContext("2d");
        new Chart(ctx, {
            type: "line",
            data: {
                labels: labels,
                datasets: [{
                    label: "体重 (kg)",
                    data: data,
                    borderColor: "#10b981",
                    backgroundColor: "rgba(16, 185, 129, 0.12)",
                    borderWidth: 3,
                    pointBackgroundColor: "#10b981",
                    pointBorderColor: "#fff",
                    pointBorderWidth: 2,
                    pointRadius: 5,
                    pointHoverRadius: 8,
                    tension: 0.35,
                    fill: true
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        backgroundColor: "rgba(0,0,0,0.75)",
                        titleFont: { size: 14 },
                        bodyFont: { size: 13 },
                        cornerRadius: 8,
                        callbacks: {
                            label: function(ctx) { return ctx.parsed.y + " kg"; }
                        }
                    }
                },
                scales: {
                    x: {
                        grid: { display: false },
                        ticks: { font: { size: 12 } }
                    },
                    y: {
                        grid: { color: "rgba(0,0,0,0.06)" },
                        ticks: {
                            font: { size: 12 },
                            callback: function(v) { return v + " kg"; }
                        }
                    }
                }
            }
        });
    }
})();
</script>

<%@ include file="footer.jsp" %>