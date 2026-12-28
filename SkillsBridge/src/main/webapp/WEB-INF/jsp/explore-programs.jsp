<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Explore Programs | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">

    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand"><h2>🌐 Skill Bridge</h2></div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/student/dashboard">📊 Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/profile">👤 My Profile</a></li>
                <li><a href="${pageContext.request.contextPath}/student/explore-programs" class="active">💻 Explore Programs</a></li>
                <li><a href="${pageContext.request.contextPath}/applications">📑 Applications</a></li>
                <li><a href="${pageContext.request.contextPath}/certificates">🏅 Certificates</a></li>
            </ul>
        </div>
        <div><a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a></div>
    </aside>

    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Explore Opportunities</div>
            <a href="${pageContext.request.contextPath}/student/dashboard" class="card-link">&larr; Back to Dashboard</a>
        </header>

        <div class="app-content-body">
            <div class="welcome-banner" style="margin-bottom: 25px;">
                <h1>Available Jobs & Internships</h1>
                <p>Browse verified openings, examine employer backgrounds, and view full professional postings.</p>
            </div>

            <c:if test="${param.error == 'already_applied'}">
                <div class="form-alert error-alert" style="margin-bottom: 20px;">
                    ⚠️ You have already applied for this position!
                </div>
            </c:if>

            <!-- Search Bar Section -->
            <div style="background: white; padding: 20px; border-radius: 12px; border: 1px solid #e2e8f0; margin-bottom: 25px;">
                <form action="${pageContext.request.contextPath}/student/explore-programs" method="get" style="display: flex; gap: 10px;">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Search by title or skills (e.g. Java, Web Development)..." style="flex: 1; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 6px; font-size: 14px; outline: none;">
                    <button type="submit" class="auth-submit" style="width: auto; padding: 10px 20px;">Search</button>
                    <c:if test="${not empty param.keyword}">
                        <a href="${pageContext.request.contextPath}/student/explore-programs" class="secondary-action" style="margin: 0; padding: 10px 15px; display: flex; align-items: center;">Reset</a>
                    </c:if>
                </form>
            </div>

            <!-- Program Compact Grid -->
            <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px;">
                <c:choose>
                    <c:when test="${not empty programs}">
                        <c:forEach var="prog" items="${programs}">
                            <div class="job-card-compact">
                                <div>
                                    <span class="job-type-badge ${prog.opportunityType == 'Job' ? 'badge-job' : 'badge-internship'}">
                                        <c:out value="${prog.opportunityType != null ? prog.opportunityType : 'Internship'}"/>
                                    </span>
                                    <h3><c:out value="${prog.title}"/></h3>
                                    <p class="job-snippet"><c:out value="${prog.description}"/></p>
                                </div>
                                <div style="border-top: 1px solid #f1f5f9; padding-top: 10px; display: flex; justify-content: space-between; align-items: center;">
                                    <%-- Clicking this opens the full dedicated page view --%>
                                    <a href="${pageContext.request.contextPath}/student/program-detail?id=${prog.id}" class="card-link">View Full Post &rarr;</a>
                                    
                                    <c:choose>
                                        <c:when test="${appliedProgramIds.contains(prog.id)}">
                                            <span style="font-size: 12px; font-weight: 600; color: #64748b; background: #e2e8f0; padding: 4px 8px; border-radius: 4px;">Applied</span>
                                        </c:when>
                                        <c:otherwise>
                                            <form action="${pageContext.request.contextPath}/student/apply" method="post" style="margin:0;">
                                                <input type="hidden" name="programId" value="${prog.id}">
                                                <input type="hidden" name="programTitle" value="${prog.title}">
                                                <button type="submit" class="auth-submit" style="padding: 5px 12px; font-size: 12px; width: auto;">Apply</button>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div style="grid-column: span 3; background: white; padding: 40px; border-radius: 12px; text-align: center; border: 1px solid #e2e8f0;">
                            <p style="color: #64748b; font-size: 15px;">No opportunities found matching your search.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</body>
</html>