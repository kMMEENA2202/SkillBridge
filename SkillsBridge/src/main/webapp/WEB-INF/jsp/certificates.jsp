<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Certificates | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">
    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand"><h2>🌐 Skill Bridge</h2></div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/student/dashboard">📊 Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/profile">👤 My Profile</a></li>
                <li><a href="${pageContext.request.contextPath}/student/explore-programs">💻 Explore Programs</a></li>
                <li><a href="${pageContext.request.contextPath}/applications">📑 Applications</a></li>
                <li><a href="${pageContext.request.contextPath}/certificates" class="active">🏅 Certificates</a></li>
            </ul>
        </div>
        <div><a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a></div>
    </aside>

    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Certificates & Achievements</div>
            <a href="${pageContext.request.contextPath}/student/dashboard" style="color: #2563eb; text-decoration: none; font-size: 14px; font-weight: 600;">&larr; Back to Dashboard</a>
        </header>

        <div class="app-content-body">
            <div class="welcome-banner" style="margin-bottom: 25px;">
                <h1>Your Earned Credentials</h1>
                <p>View and showcase verifiable completion certificates issued by employers for your completed training programs and internships.</p>
            </div>

            <div style="background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 30px;">
                <h3 style="font-size: 18px; color: #0f172a; margin-bottom: 20px;">Verified Completion Certificates</h3>
                
                <c:choose>
                    <c:when test="${not empty certificates}">
                        <div style="display: flex; flex-direction: column; gap: 15px;">
                            <c:forEach var="cert" items="${certificates}">
                                <div style="padding: 20px; border: 1px solid #cbd5e1; border-radius: 10px; background: #f8fafc; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 5px rgba(0,0,0,0.02);">
                                    <div>
                                        <h4 style="color: #2563eb; font-size: 17px; margin-bottom: 6px;"><c:out value="${cert.programTitle}"/></h4>
                                        <p style="font-size: 13.5px; color: #475569; margin: 0;">Issued by Company: <strong><c:out value="${cert.companyEmail}"/></strong></p>
                                        <p style="font-size: 12.5px; color: #64748b; margin-top: 4px;">Issue Date: <c:out value="${cert.issueDate}"/></p>
                                    </div>
                                    <div style="text-align: right;">
                                        <span style="background: #dcfce7; color: #166534; padding: 6px 14px; border-radius: 6px; font-size: 13px; font-weight: 700; display: inline-block;">Verified 🛡️</span>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div style="text-align: center; padding: 40px; color: #64748b;">
                            <span style="font-size: 32px; display: block; margin-bottom: 10px;">📂</span>
                            <h4 style="font-size: 16px; color: #0f172a; margin-bottom: 6px;">No Certificates Issued Yet</h4>
                            <p style="font-size: 14px;">Complete your assigned training programs or internships to receive verifiable completion certificates.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</body>
</html>