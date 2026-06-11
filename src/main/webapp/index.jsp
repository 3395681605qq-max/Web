<%@ include file="header.jsp" %>

<div class="hero-section text-center mb-5 animate-in">
    <h1 class="display-4 fw-bold" style="background: linear-gradient(135deg, #6366f1, #ec4899); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;">
        <i class="fas fa-heartbeat me-2" style="-webkit-text-fill-color: #ef4444;"></i>AI 智能健康助手
    </h1>
    <p class="lead mt-3" style="color: #6b7280; max-width: 600px; margin: 0 auto;">
        专业体重追踪 &middot; 个性化饮食运动计划 &middot; 每日健康打卡
    </p>
    <c:choose>
        <c:when test="${sessionScope.userId != null}">
            <a href="${pageContext.request.contextPath}/plan" class="btn btn-primary btn-lg mt-4 px-5 py-3">
                <i class="fas fa-magic me-2"></i>生成健康计划
            </a>
        </c:when>
        <c:otherwise>
            <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-primary btn-lg mt-4 me-3 px-4 py-3">
                <i class="fas fa-user-plus me-2"></i>立即注册
            </a>
            <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-outline-primary btn-lg mt-4 px-4 py-3">
                <i class="fas fa-sign-in-alt me-2"></i>账号登录
            </a>
        </c:otherwise>
    </c:choose>
</div>

<div class="row g-4 mb-4">
    <div class="col-md-4">
        <div class="feature-card card h-100 animate-in" style="background: linear-gradient(135deg, #fef2f2, #fff1f2);">
            <div class="icon-wrap fc-bmi"><i class="fas fa-heartbeat"></i></div>
            <h5 class="fw-bold" style="color: #dc2626;">BMI 健康评估</h5>
            <p style="color: #6b7280;">自动计算身体质量指数，给出专业健康分析与建议</p>
            <span class="badge" style="background: #fee2e2; color: #dc2626;">核心功能</span>
        </div>
    </div>
    <div class="col-md-4">
        <div class="feature-card card h-100 animate-in" style="background: linear-gradient(135deg, #eef2ff, #e0e7ff); animation-delay: 0.1s;">
            <div class="icon-wrap fc-ai"><i class="fas fa-robot"></i></div>
            <h5 class="fw-bold" style="color: #4f46e5;">AI 定制计划</h5>
            <p style="color: #6b7280;">基于大模型生成一周饮食、运动专属方案</p>
            <span class="badge" style="background: #e0e7ff; color: #4f46e5;">AI驱动</span>
        </div>
    </div>
    <div class="col-md-4">
        <div class="feature-card card h-100 animate-in" style="background: linear-gradient(135deg, #ecfdf5, #d1fae5); animation-delay: 0.2s;">
            <div class="icon-wrap fc-chart"><i class="fas fa-chart-line"></i></div>
            <h5 class="fw-bold" style="color: #059669;">体重数据追踪</h5>
            <p style="color: #6b7280;">长期记录体重，可视化查看变化趋势</p>
            <span class="badge" style="background: #d1fae5; color: #059669;">数据驱动</span>
        </div>
    </div>
</div>

<div class="row g-4">
    <div class="col-md-4">
        <div class="feature-card card h-100 animate-in" style="background: linear-gradient(135deg, #fffbeb, #fef3c7); animation-delay: 0.3s;">
            <div class="icon-wrap fc-check"><i class="fas fa-calendar-check"></i></div>
            <h5 class="fw-bold" style="color: #d97706;">每日健康打卡</h5>
            <p style="color: #6b7280;">记录每日运动、饮食完成情况，养成健康习惯</p>
            <span class="badge" style="background: #fef3c7; color: #d97706;">习惯养成</span>
        </div>
    </div>
    <div class="col-md-4">
        <div class="feature-card card h-100 animate-in" style="background: linear-gradient(135deg, #faf5ff, #f3e8ff); animation-delay: 0.4s;">
            <div class="icon-wrap fc-hist"><i class="fas fa-history"></i></div>
            <h5 class="fw-bold" style="color: #7c3aed;">历史数据留存</h5>
            <p style="color: #6b7280;">永久保存所有计划与体重记录，随时回看</p>
            <span class="badge" style="background: #f3e8ff; color: #7c3aed;">永久保存</span>
        </div>
    </div>
    <div class="col-md-4">
        <div class="feature-card card h-100 animate-in" style="background: linear-gradient(135deg, #f0f9ff, #e0f2fe); animation-delay: 0.5s;">
            <div class="icon-wrap fc-user"><i class="fas fa-user-cog"></i></div>
            <h5 class="fw-bold" style="color: #0284c7;">个人中心管理</h5>
            <p style="color: #6b7280;">修改资料、重置密码，账号安全可控</p>
            <span class="badge" style="background: #e0f2fe; color: #0284c7;">安全可控</span>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
