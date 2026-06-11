<%@ include file="header.jsp" %>

<div class="row justify-content-center mt-4">
    <div class="col-md-6 col-lg-5">
        <div class="card shadow animate-in">
            <div class="card-header bg-success text-white text-center py-3">
                <h4 class="mb-0"><i class="fas fa-user-plus me-2"></i>新用户注册</h4>
            </div>
            <div class="card-body p-4">
                <c:if test="${error != null}">
                    <div class="alert alert-danger alert-dismissible fade show">
                        ${error}
                        <button class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="post" id="regForm">
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-user me-1" style="color:#10b981;"></i>用户名</label>
                        <input type="text" name="username" class="form-control" required minlength="3" placeholder="3位以上字符">
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-envelope me-1" style="color:#10b981;"></i>邮箱</label>
                        <input type="email" name="email" class="form-control" required placeholder="请输入有效邮箱">
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-lock me-1" style="color:#10b981;"></i>登录密码</label>
                        <input type="password" name="password" class="form-control" required minlength="6" placeholder="至少6位密码">
                    </div>
                    <div class="mb-4">
                        <label class="form-label"><i class="fas fa-check-circle me-1" style="color:#10b981;"></i>确认密码</label>
                        <input type="password" name="confirmPassword" class="form-control" required placeholder="再次输入密码">
                    </div>
                    <div class="d-grid">
                        <button type="submit" class="btn btn-success btn-lg">完成注册</button>
                    </div>
                </form>
                <div class="text-center mt-3" style="color: #6b7280;">
                    已有账号？<a href="login.jsp" style="color: #10b981; font-weight: 600;">前往登录</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.getElementById("regForm").addEventListener("submit",function(e){
        let pwd1 = document.querySelector("input[name='password']").value;
        let pwd2 = document.querySelector("input[name='confirmPassword']").value;
        if(pwd1 !== pwd2){
            e.preventDefault();
            alert("两次输入的密码不一致，请重新填写！");
        }
    })
</script>

<%@ include file="footer.jsp" %>
