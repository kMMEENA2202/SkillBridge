<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Applications | Skill Bridge</title>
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
                <li><a href="${pageContext.request.contextPath}/applications" class="active">📑 Applications</a></li>
                <li><a href="${pageContext.request.contextPath}/certificates">🏅 Certificates</a></li>
            </ul>
        </div>
        <div>
            <a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a>
        </div>
    </aside>

    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">My Submitted Applications</div>
            <a href="${pageContext.request.contextPath}/student/dashboard" style="color: #2563eb; text-decoration: none; font-size: 14px; font-weight: 600;">&larr; Back to Dashboard</a>
        </header>

        <div class="app-content-body">
            <div class="welcome-banner" style="margin-bottom: 25px;">
                <h1>Track Your Internship Applications</h1>
                <p>View the programs you have applied for and check their current evaluation status.</p>
            </div>

            <!-- Success message -->
            <c:if test="${param.success == 'applied'}">
                <div style="background: #dcfce7; color: #166534; padding: 12px; border-radius: 6px; margin-bottom: 20px; font-size: 14px;">
                    🎉 Application submitted successfully!
                </div>
            </c:if>

            <div style="background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 30px;">
                <h2 style="font-size: 18px; color: #0f172a; margin-bottom: 15px;">Applied Listings</h2>
                
                <div style="overflow-x: auto;">
                    <table style="width: 100%; border-collapse: collapse; text-align: left; font-size: 14px;">
                        <thead>
                            <tr style="border-bottom: 2px solid #e2e8f0; color: #64748b;">
                                <th style="padding: 12px;">Application ID</th>
                                <th style="padding: 12px;">Program Title</th>
                                <th style="padding: 12px;">Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty applications}">
                                    <c:forEach var="app" items="${applications}">
                                        <tr style="border-bottom: 1px solid #f1f5f9;">
                                            <td style="padding: 14px; color: #334155;">#<c:out value="${app.id}"/></td>
                                            <td style="padding: 14px; color: #0f172a; font-weight: 600;"><c:out value="${app.programTitle}"/></td>
                                            <td style="padding: 14px;">
                                                <span style="background: #fef3c7; color: #d97706; padding: 4px 10px; border-radius: 4px; font-size: 12px; font-weight: 600;">
                                                    <c:out value="${app.status}"/>
                                                </span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="3" style="text-align: center; padding: 30px; color: #64748b;">
                                            You haven't applied to any programs yet. Head over to <a href="${pageContext.request.contextPath}/student/explore-programs" style="color: #2563eb; text-decoration: underline;">Explore Programs</a> to apply!
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>

    <script>
        window.addEventListener("pageshow", function (event) {
            if (event.persisted) {
                window.location.reload();
            }
        });
    </script>
</body>
</html>