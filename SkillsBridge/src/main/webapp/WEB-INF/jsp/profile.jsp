<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.skillsbridge.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Profile | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">
    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand"><h2>🌐 Skill Bridge</h2></div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/student/dashboard">📊 Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/profile" class="active">👤 My Profile</a></li>
                <li><a href="${pageContext.request.contextPath}/student/explore-programs">💻 Explore Programs</a></li>
                <li><a href="${pageContext.request.contextPath}/applications">📑 Applications</a></li>
                <li><a href="${pageContext.request.contextPath}/certificates">🏅 Certificates</a></li>
            </ul>
        </div>
        <div><a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a></div>
    </aside>

    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Professional Profile</div>
            <a href="${pageContext.request.contextPath}/student/dashboard" class="card-link">&larr; Back to Dashboard</a>
        </header>

        <div class="app-content-body">
            <% User user = (User) session.getAttribute("loggedInUser"); %>

            <c:if test="${not empty success}">
                <div class="form-alert success-alert" style="margin-bottom: 20px;">
                    🎉 <c:out value="${success}"/>
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="form-alert error-alert" style="margin-bottom: 20px;">
                    ⚠️ <c:out value="${error}"/>
                </div>
            </c:if>

            <div class="full-detail-container" style="max-width: 750px;">
                <h2 style="font-size: 20px; color: #0f172a; margin-bottom: 20px;">Update Learner Profile & Resume</h2>
                
                <form action="${pageContext.request.contextPath}/student/update-profile" method="post" enctype="multipart/form-data">
                    <div class="registration-grid">
                        <div>
                            <label>Full Name *</label>
                            <input type="text" name="name" value="<%= user != null && user.getName() != null ? user.getName() : "" %>" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                        </div>

                        <div>
                            <label>Email Address (Read-only)</label>
                            <input type="email" value="<%= user != null ? user.getEmail() : "" %>" readonly style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; background: #f8fafc; box-sizing: border-box;">
                        </div>

                        <div>
                            <label>Phone Number</label>
                            <input type="tel" name="phone" value="<%= user != null && user.getPhone() != null ? user.getPhone() : "" %>" placeholder="e.g. +91 9876543210" style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                        </div>

                        <div>
                            <label>Preferred Work Location</label>
                            <input type="text" name="preferredLocation" value="<%= user != null && user.getPreferredLocation() != null ? user.getPreferredLocation() : "" %>" placeholder="e.g. Bengaluru, Delhi NCR, Remote" style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                        </div>

                        <div class="field-full">
                            <label>Highest Education / Qualification</label>
                            <input type="text" name="education" value="<%= user != null && user.getEducation() != null ? user.getEducation() : "" %>" placeholder="e.g. B.Tech in Computer Science (2026)" style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                        </div>

                        <div class="field-full">
                            <label>Technical Skills (Comma separated)</label>
                            <input type="text" name="skills" value="<%= user != null && user.getSkills() != null ? user.getSkills() : "" %>" placeholder="e.g. Java, Spring Boot, SQL, HTML, CSS" style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                        </div>

                        <div class="field-full" style="margin-bottom: 15px;">
                            <label>Upload / Update Resume (PDF / DOCX)</label>
                            <input type="file" name="resumeFile" accept=".pdf,.doc,.docx" style="width: 100%; padding: 8px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; background: #fff;">
                            <% if (user != null && user.getResumePath() != null) { %>
                                <p style="font-size: 12.5px; color: #166534; margin-top: 6px;">✓ Current Uploaded Resume: <strong><%= user.getResumePath() %></strong></p>
                            <% } %>
                        </div>
                    </div>

                    <button type="submit" class="auth-submit">Save & Update Profile</button>
                </form>
            </div>
        </div>
    </main>
</body>
</html>