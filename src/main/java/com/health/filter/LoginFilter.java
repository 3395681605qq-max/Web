package com.health.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 登录权限过滤器：拦截未登录请求
 * 拦截所有会员功能路径，未登录则跳转登录页
 */
@WebFilter(urlPatterns = {
        "/profile",
        "/weight",
        "/plan",
        "/history",
        "/checkin",
        "/personal"
})
public class LoginFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession();

        // 判断会话中是否存在登录用户标识
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            // 未登录，重定向到登录页，并附带提示
            resp.sendRedirect(req.getContextPath() + "/login.jsp?success=请先登录");
            return;
        }
        // 已登录，放行请求
        chain.doFilter(request, response);
    }
}