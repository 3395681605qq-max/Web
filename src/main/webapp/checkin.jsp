<%@ include file="header.jsp" %>

<div class="row justify-content-center">
    <div class="col-md-7 col-lg-5">
        <div class="card shadow animate-in">
            <div class="card-header bg-warning text-dark text-center py-3">
                <h5 class="mb-0"><i class="fas fa-calendar-check me-2"></i>每日健康打卡</h5>
            </div>
            <div class="card-body p-4">
                <c:choose>
                    <c:when test="${todayCheckin != null}">
                        <div class="text-center mb-4">
                            <i class="fas fa-check-circle fa-5x" style="color: #10b981;"></i>
                            <h4 class="mt-3 fw-bold" style="color: #059669;">今日已完成打卡</h4>
                            <p style="color: #6b7280;">继续保持良好的健康习惯！</p>
                        </div>
                        <div class="card" style="border: 2px solid #d1fae5; border-radius: 12px;">
                            <div class="card-body">
                                <p style="font-size: 1rem;"><i class="fas fa-running me-2" style="color: #10b981;"></i><strong>运动完成：</strong>
                                    <c:choose>
                                        <c:when test="${todayCheckin.exerciseCompleted}"><span style="color:#059669;">已</span></c:when>
                                        <c:otherwise><span style="color:#ef4444;"></span></c:otherwise>
                                    </c:choose>
                                </p>
                                <p style="font-size: 1rem;"><i class="fas fa-utensils me-2" style="color: #10b981;"></i><strong>饮食控制：</strong>
                                    <c:choose>
                                        <c:when test="${todayCheckin.dietCompleted}"><span style="color:#059669;">已</span></c:when>
                                        <c:otherwise><span style="color:#ef4444;"></span></c:otherwise>
                                    </c:choose>
                                </p>
                                <c:if test="${todayCheckin.note != null && todayCheckin.note != ''}">
                                    <p style="font-size: 1rem;"><i class="fas fa-sticky-note me-2" style="color: #f59e0b;"></i><strong>备注：</strong>${todayCheckin.note}</p>
                                </c:if>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <form action="${pageContext.request.contextPath}/checkin" method="post">
                            <div class="form-check form-switch mb-3">
                                <input class="form-check-input" type="checkbox" name="exerciseCompleted" id="ex">
                                <label class="form-check-label" for="ex" style="font-weight: 600; color: #374151;">
                                    <i class="fas fa-running me-2" style="color: #f97316;"></i>今日运动已完成
                                </label>
                            </div>
                            <div class="form-check form-switch mb-3">
                                <input class="form-check-input" type="checkbox" name="dietCompleted" id="dt">
                                <label class="form-check-label" for="dt" style="font-weight: 600; color: #374151;">
                                    <i class="fas fa-utensils me-2" style="color: #f97316;"></i>今日饮食已控制
                                </label>
                            </div>
                            <div class="mb-4">
                                <label class="form-label"><i class="fas fa-pen me-1" style="color:#f97316;"></i>今日备注（选填）</label>
                                <textarea name="note" class="form-control" rows="3" placeholder="记录今日感受"></textarea>
                            </div>
                            <div class="d-grid">
                                <button type="submit" class="btn btn-warning btn-lg">提交打卡</button>
                            </div>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
