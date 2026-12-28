<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.skillsbridge.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Learner Dashboard | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">

    <!-- Modern Sidebar Navigation -->
    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand">
                <h2>🌐 Skill Bridge</h2>
            </div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/student/dashboard" class="active">📊 Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/profile">👤 My Profile</a></li>
                <li><a href="${pageContext.request.contextPath}/student/explore-programs">💻 Explore Programs</a></li>
                <li><a href="${pageContext.request.contextPath}/applications">📑 Applications</a></li>
                <li><a href="${pageContext.request.contextPath}/certificates">🏅 Certificates</a></li>
            </ul>
        </div>
        <div>
            <a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a>
        </div>
    </aside>

    <!-- Main Workspace Area -->
    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Learner Management Console</div>
            <div class="app-topbar-user">
                <% 
                    User user = (User) session.getAttribute("loggedInUser");
                    String userName = (user != null && user.getName() != null) ? user.getName() : "Learner";
                %>
                <div class="user-avatar">
                    <%= userName.substring(0, 1).toUpperCase() %>
                </div>
                <span class="user-name"><%= userName %></span>
            </div>
        </header>

        <div class="app-content-body">
            
            <!-- Welcome Hero Banner -->
            <div class="welcome-banner">
                <h1>Welcome back, <%= userName %>!</h1>
                <p>Bridge the gap between academic learning and industry experience. Track your progress, apply for relevant internships, and build your career[cite: 18, 19, 20].</p>
            </div>

            <!-- Quick Stats Metrics -->
            <div class="metrics-grid">
                <div class="metric-card">
                    <h4>Active Applications</h4>
                    <span>${activeApplicationsCount != null ? activeApplicationsCount : 0}</span>
                </div>
                <div class="metric-card">
                    <h4>Programs Available</h4>
                    <span>Explore Now</span>
                </div>
                <div class="metric-card">
                    <h4>Certificates Earned</h4>
                    <span>0</span>
                </div>
            </div>

            <!-- Professional Summary / Quick Actions Section (Non-repetitive) -->
            <div style="background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 28px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.02);">
                <h3 style="font-size: 18px; color: #0f172a; margin-bottom: 10px; font-weight: 650;">🚀 Quick Start Guide</h3>
                <p style="font-size: 14px; color: #64748b; line-height: 1.6; margin-bottom: 20px;">
                    Get started with Skill Bridge by completing your professional profile and exploring industry-aligned training programs and internships. Use the sidebar menu on the left to navigate seamlessly across different modules.
                </p>
                <div style="display: flex; gap: 15px;">
                    <a href="${pageContext.request.contextPath}/student/explore-programs" style="background: #2563eb; color: white; padding: 10px 20px; border-radius: 6px; text-decoration: none; font-size: 14px; font-weight: 600;">Explore Programs &rarr;</a>
                    <a href="${pageContext.request.contextPath}/profile" style="background: #f1f5f9; color: #334155; padding: 10px 20px; border-radius: 6px; text-decoration: none; font-size: 14px; font-weight: 600; border: 1px solid #cbd5e1;">Complete Profile</a>
                </div>
            </div>

        </div>
    </main>

</body>
</html>