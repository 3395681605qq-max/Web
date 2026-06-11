<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>智能健康助手</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #6366f1;
            --primary-dark: #4f46e5;
            --secondary: #ec4899;
            --accent: #f59e0b;
            --success: #10b981;
            --info: #06b6d4;
            --warning: #f97316;
            --danger: #ef4444;
            --bg-start: #f0f9ff;
            --bg-end: #fdf2f8;
            --card-shadow: 0 4px 24px rgba(0,0,0,0.08);
            --card-hover-shadow: 0 12px 40px rgba(0,0,0,0.15);
            --radius: 16px;
            --radius-sm: 10px;
        }
        * { box-sizing: border-box; }
        body {
            padding-top: 56px;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: linear-gradient(135deg, var(--bg-start) 0%, var(--bg-end) 50%, #f0fdf4 100%);
            background-attachment: fixed;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        }
        .navbar {
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 50%, #a855f7 100%) !important;
            box-shadow: 0 4px 20px rgba(99, 102, 241, 0.35);
            backdrop-filter: blur(10px);
        }
        .navbar-brand { font-weight: 800; font-size: 1.2rem; letter-spacing: 0.5px; }
        .navbar .nav-link {
            font-weight: 500; border-radius: 8px; transition: all 0.25s ease; margin: 0 2px;
        }
        .navbar .nav-link:hover { background: rgba(255,255,255,0.18); transform: translateY(-1px); }
        .navbar .nav-link.active { background: rgba(255,255,255,0.22) !important; font-weight: 700; }
        .card {
            border: none; border-radius: var(--radius); box-shadow: var(--card-shadow);
            transition: all 0.3s ease; overflow: hidden;
        }
        .card:hover { box-shadow: var(--card-hover-shadow); }
        .card-header { border-bottom: none; font-weight: 700; letter-spacing: 0.3px; }
        .card-header.bg-primary, .card-header.bg-success, .card-header.bg-info,
        .card-header.bg-warning, .card-header.bg-danger {
            background: linear-gradient(135deg, var(--tw-from), var(--tw-to)) !important;
        }
        .card-header.bg-primary { --tw-from: #6366f1; --tw-to: #818cf8; }
        .card-header.bg-success { --tw-from: #10b981; --tw-to: #34d399; }
        .card-header.bg-info    { --tw-from: #06b6d4; --tw-to: #22d3ee; }
        .card-header.bg-warning { --tw-from: #f97316; --tw-to: #fb923c; }
        .card-header.bg-danger  { --tw-from: #ef4444; --tw-to: #f87171; }
        .btn {
            border-radius: 10px; font-weight: 600; padding: 0.55rem 1.4rem;
            transition: all 0.25s ease; letter-spacing: 0.3px;
        }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(0,0,0,0.15); }
        .btn-primary { background: linear-gradient(135deg, #6366f1, #8b5cf6); border: none; }
        .btn-success { background: linear-gradient(135deg, #10b981, #34d399); border: none; }
        .btn-info { background: linear-gradient(135deg, #06b6d4, #22d3ee); border: none; color: #fff; }
        .btn-warning { background: linear-gradient(135deg, #f97316, #fb923c); border: none; }
        .btn-danger { background: linear-gradient(135deg, #ef4444, #f87171); border: none; }
        .btn-outline-primary { border: 2px solid #6366f1; color: #6366f1; }
        .btn-outline-primary:hover { background: linear-gradient(135deg, #6366f1, #8b5cf6); border-color: transparent; color: #fff; }
        .table { border-radius: var(--radius-sm); overflow: hidden; }
        .table thead th {
            font-weight: 700; text-transform: uppercase; font-size: 0.82rem;
            letter-spacing: 0.5px; border-bottom: 2px solid rgba(0,0,0,0.1);
        }
        .table-success { background: linear-gradient(135deg, #d1fae5, #a7f3d0) !important; }
        .table-primary { background: linear-gradient(135deg, #e0e7ff, #c7d2fe) !important; }
        .table-warning { background: linear-gradient(135deg, #fef3c7, #fde68a) !important; }
        .table tbody tr { transition: background 0.2s ease; }
        .table tbody tr:hover { background: rgba(99, 102, 241, 0.04); }
        .form-control, .form-select {
            border-radius: 10px; border: 2px solid #e5e7eb; padding: 0.6rem 1rem;
            transition: all 0.25s ease; font-size: 0.95rem;
        }
        .form-control:focus, .form-select:focus {
            border-color: #6366f1; box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.12);
        }
        .form-label { font-weight: 600; color: #374151; margin-bottom: 0.35rem; font-size: 0.9rem; }
        .alert { border: none; border-radius: var(--radius-sm); font-weight: 500; }
        .alert-success { background: linear-gradient(135deg, #d1fae5, #a7f3d0); color: #065f46; }
        .alert-danger  { background: linear-gradient(135deg, #fee2e2, #fecaca); color: #991b1b; }
        .alert-info    { background: linear-gradient(135deg, #e0f2fe, #bae6fd); color: #0c4a6e; }
        .alert-warning { background: linear-gradient(135deg, #fef3c7, #fde68a); color: #92400e; }
        .list-group-item { border-left: none; border-right: none; transition: all 0.2s ease; }
        .list-group-item:hover { background: linear-gradient(135deg, #f0f9ff, #fdf2f8); }
        .footer {
            background: linear-gradient(135deg, #1e293b, #334155);
            color: #cbd5e1; padding: 1.5rem 0; margin-top: auto;
        }
        .footer .text-muted { color: #94a3b8 !important; }
        .feature-card {
            border: none; border-radius: var(--radius); padding: 2rem 1.5rem;
            text-align: center; transition: all 0.35s ease; position: relative; overflow: hidden;
        }
        .feature-card::before {
            content: '';
            position: absolute; top: -50%; left: -50%; width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.25) 0%, transparent 70%);
            opacity: 0; transition: opacity 0.35s ease;
        }
        .feature-card:hover::before { opacity: 1; }
        .feature-card:hover { transform: translateY(-6px); box-shadow: 0 16px 48px rgba(0,0,0,0.15); }
        .feature-card .icon-wrap {
            width: 70px; height: 70px; border-radius: 50%; display: flex;
            align-items: center; justify-content: center; margin: 0 auto 1rem; font-size: 2rem;
        }
        .fc-bmi  { background: linear-gradient(135deg, #fee2e2, #fecaca); color: #dc2626; }
        .fc-ai   { background: linear-gradient(135deg, #e0e7ff, #c7d2fe); color: #4f46e5; }
        .fc-chart{ background: linear-gradient(135deg, #d1fae5, #a7f3d0); color: #059669; }
        .fc-check{ background: linear-gradient(135deg, #fef3c7, #fde68a); color: #d97706; }
        .fc-hist { background: linear-gradient(135deg, #f3e8ff, #e9d5ff); color: #7c3aed; }
        .fc-user { background: linear-gradient(135deg, #e0f2fe, #bae6fd); color: #0284c7; }
        .hero-section {
            background: linear-gradient(135deg, #eef2ff 0%, #fce7f3 50%, #ecfdf5 100%);
            border-radius: var(--radius); padding: 3rem 2rem; position: relative; overflow: hidden;
        }
        .hero-section::after {
            content: ''; position: absolute; top: -100px; right: -100px;
            width: 300px; height: 300px;
            background: radial-gradient(circle, rgba(99,102,241,0.12) 0%, transparent 70%);
            border-radius: 50%;
        }
        .hero-section::before {
            content: ''; position: absolute; bottom: -80px; left: -80px;
            width: 250px; height: 250px;
            background: radial-gradient(circle, rgba(236,72,153,0.10) 0%, transparent 70%);
            border-radius: 50%;
        }
        .form-check-input:checked { background-color: #6366f1; border-color: #6366f1; }
        @media (max-width: 768px) {
            .hero-section { padding: 2rem 1rem; }
            .feature-card { padding: 1.5rem 1rem; }
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }
        .animate-in { animation: fadeInUp 0.5s ease forwards; }
        .chart-container {
            background: #fff; border-radius: var(--radius); padding: 1.5rem; box-shadow: var(--card-shadow);
        }
        .badge { font-weight: 600; padding: 0.4em 0.75em; border-radius: 8px; }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="fas fa-heartbeat me-2"></i>智能健康助手
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link ${pageContext.request.servletPath == '/index.jsp' ? 'active' : ''}" href="${pageContext.request.contextPath}/">首页</a>
                </li>
                <c:if test="${sessionScope.userId != null}">
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.servletPath == '/profile.jsp' ? 'active' : ''}" href="${pageContext.request.contextPath}/profile">健康档案</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.servletPath == '/weight.jsp' ? 'active' : ''}" href="${pageContext.request.contextPath}/weight">体重记录</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.servletPath == '/plan.jsp' ? 'active' : ''}" href="${pageContext.request.contextPath}/plan">AI健康计划</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.servletPath == '/history.jsp' ? 'active' : ''}" href="${pageContext.request.contextPath}/history">历史记录</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.servletPath == '/checkin.jsp' ? 'active' : ''}" href="${pageContext.request.contextPath}/checkin">每日打卡</a>
                    </li>
                </c:if>
            </ul>
            <ul class="navbar-nav">
                <c:choose>
                    <c:when test="${sessionScope.userId != null}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                                <i class="fas fa-user me-1"></i>${sessionScope.username}
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/personal">个人中心</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">退出登录</a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login.jsp">登录</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/register.jsp">注册</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>
<div class="container main-content py-4">
