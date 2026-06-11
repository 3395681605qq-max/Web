<%@ include file="header.jsp" %>

<div class="row justify-content-center">
  <div class="col-md-7 col-lg-5">
    <div class="card shadow animate-in">
      <div class="card-header" style="background: linear-gradient(135deg, #0284c7, #38bdf8); color: #fff; text-align: center; padding: 1rem 0;">
        <h5 class="mb-0"><i class="fas fa-user-cog me-2"></i>个人中心</h5>
      </div>
      <div class="card-body p-4">
        <c:if test="${success != null}">
          <div class="alert alert-success">${success}</div>
        </c:if>
        <c:if test="${error != null}">
          <div class="alert alert-danger">${error}</div>
        </c:if>

        <div class="text-center mb-4">
          <i class="fas fa-user-circle fa-5x" style="background: linear-gradient(135deg, #6366f1, #ec4899); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;"></i>
          <h5 class="mt-2 fw-bold" style="color: #1f2937;">${sessionScope.username}</h5>
          <p style="color: #6b7280;">邮箱：${user.email}</p>
        </div>

        <div class="card mb-4" style="border: 2px solid #e0f2fe;">
          <div class="card-header" style="background: #f0f9ff; color: #0284c7; font-weight: 700;">
            <i class="fas fa-envelope me-2"></i>修改邮箱
          </div>
          <div class="card-body">
            <form action="${pageContext.request.contextPath}/personal" method="post">
              <input type="hidden" name="action" value="updateProfile">
              <div class="mb-3">
                <input type="email" name="email" class="form-control" value="${user.email}" required>
              </div>
              <button class="btn w-100" style="background: linear-gradient(135deg, #0284c7, #38bdf8); color: #fff; border: none;">保存修改</button>
            </form>
          </div>
        </div>

        <div class="card" style="border: 2px solid #fee2e2;">
          <div class="card-header" style="background: #fef2f2; color: #dc2626; font-weight: 700;">
            <i class="fas fa-key me-2"></i>修改登录密码
          </div>
          <div class="card-body">
            <form action="${pageContext.request.contextPath}/personal" method="post" id="pwdForm">
              <input type="hidden" name="action" value="changePassword">
              <div class="mb-3">
                <label class="form-label">原密码</label>
                <input type="password" name="oldPassword" class="form-control" required>
              </div>
              <div class="mb-3">
                <label class="form-label">新密码</label>
                <input type="password" name="newPassword" id="newPwd" class="form-control" required minlength="6">
              </div>
              <div class="mb-3">
                <label class="form-label">确认新密码</label>
                <input type="password" id="confirmPwd" class="form-control" required>
              </div>
              <button class="btn btn-danger w-100">修改密码</button>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
  document.getElementById("pwdForm").addEventListener("submit",function(e){
    let np = document.getElementById("newPwd").value;
    let cp = document.getElementById("confirmPwd").value;
    if(np !== cp){
      e.preventDefault();
      alert("两次新密码输入不一致！");
    }
  })
</script>

<%@ include file="footer.jsp" %>
