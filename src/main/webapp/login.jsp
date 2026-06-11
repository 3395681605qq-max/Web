<%@ include file="header.jsp" %>

<div class="row justify-content-center mt-4">
    <div class="col-md-5 col-lg-4">
        <div class="card shadow animate-in">
            <div class="card-header bg-primary text-white text-center py-3">
                <h4 class="mb-0"><i class="fas fa-sign-in-alt me-2"></i>用户登录</h4>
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

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-user me-1" style="color:#6366f1;"></i>用户名</label>
                        <input type="text" name="username" class="form-control" required placeholder="请输入用户名">
                    </div>
                    <div class="mb-4">
                        <label class="form-label"><i class="fas fa-lock me-1" style="color:#6366f1;"></i>登录密码</label>
                        <input type="password" name="password" class="form-control" required placeholder="请输入密码">
                    </div>
                    <div class="d-grid">
                        <button type="submit" class="btn btn-primary btn-lg">登 录</button>
                    </div>
                </form>
                <div class="text-center mt-3" style="color: #6b7280;">
                    还没有账号？<a href="register.jsp" style="color: #6366f1; font-weight: 600;">立即注册</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
