package com.health.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletRequestWrapper;
import java.io.IOException;

/**
 * XSS攻击防护过滤器
 * 统一转义前端传入的特殊字符
 */
@WebFilter("/*")
public class XssFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        // 包装请求对象，完成字符转义
        chain.doFilter(new XssHttpServletRequest((HttpServletRequest) request), response);
    }

    /**
     * 请求包装类：重写参数获取方法，实现XSS转义
     */
    private static class XssHttpServletRequest extends HttpServletRequestWrapper {

        public XssHttpServletRequest(HttpServletRequest request) {
            super(request);
        }

        @Override
        public String getParameter(String name) {
            String value = super.getParameter(name);
            return xssEncode(value);
        }

        @Override
        public String[] getParameterValues(String name) {
            String[] values = super.getParameterValues(name);
            if (values == null) {
                return null;
            }
            String[] result = new String[values.length];
            for (int i = 0; i < values.length; i++) {
                result[i] = xssEncode(values[i]);
            }
            return result;
        }

        /**
         * 字符转义方法
         */
        private String xssEncode(String str) {
            if (str == null || str.isEmpty()) {
                return str;
            }
            // 转义HTML特殊字符，防止脚本注入
            str = str.replace("<", "&lt;");
            str = str.replace(">", "&gt;");
            str = str.replace("'", "&#39;");
            str = str.replace("\"", "&quot;");
            str = str.replace("&", "&amp;");
            return str;
        }
    }
}