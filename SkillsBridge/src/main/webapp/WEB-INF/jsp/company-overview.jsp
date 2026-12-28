<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${employer != null ? employer.companyName : 'Company Overview'}"/> | Skill Bridge</title>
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
            <div class="app-topbar-title">Company Overview</div>
            <a href="${pageContext.request.contextPath}/student/explore-programs" class="card-link">&larr; Back to Explore Programs</a>
        </header>

        <div class="app-content-body">
            <div class="single-detail-wrapper">
                
                <!-- Essential Company Header -->
                <div class="company-banner-header">
                    <div class="company-avatar-large">🏢</div>
                    <div>
                        <h1 style="font-size: 24px; color: #0f172a; margin: 0;">
                            <c:out value="${employer != null ? employer.companyName : 'Registered Organization'}"/>
                        </h1>
                        <span class="verified-tag">🛡️ Verified Skill Bridge Employer</span>
                    </div>
                </div>

                <!-- Essential Company Summary -->
                <div class="detail-section-block" style="margin-top: 0;">
                    <h3>About the Organization</h3>
                    <p class="detail-description-text">
                        <c:out value="${overviewNote}"/>
                    </p>
                </div>

                <div class="company-essential-stats">
                    <div class="meta-pill">📧 <strong>Official Domain / Contact:</strong> <c:out value="${companyEmail}"/></div>
                    <div class="meta-pill">📢 <strong>Active Openings:</strong> <c:out value="${companyPrograms != null ? companyPrograms.size() : 0}"/></div>
                </div>

                <hr style="border: none; border-top: 1px solid #e2e8f0; margin: 24px 0;">

                <!-- Current Openings by this Company -->
                <div class="detail-section-block">
                    <h3>Current Opportunities at <c:out value="${employer != null ? employer.companyName : 'this Company'}"/></h3>
                    
                    <c:choose>
                        <c:when test="${not empty companyPrograms}">
                            <c:forEach var="prog" items="${companyPrograms}">
                                <div class="open-role-row">
                                    <div>
                                        <span class="job-type-badge ${prog.opportunityType == 'Job' ? 'badge-job' : 'badge-internship'}">
                                            <c:out value="${prog.opportunityType != null ? prog.opportunityType : 'Internship'}"/>
                                        </span>
                                        <h4 style="font-size: 16px; color: #0f172a; margin: 4px 0;">
                                            <c:out value="${prog.title}"/>
                                        </h4>
                                        <span style="font-size: 13px; color: #64748b;">
                                            <c:out value="${prog.workMode != null ? prog.workMode : 'On-site'}"/> • <c:out value="${prog.duration}"/>
                                        </span>
                                    </div>
                                    <div>
                                        <a href="${pageContext.request.contextPath}/student/program-detail?id=${prog.id}" class="company-profile-link">
                                            View Role &rarr;
                                        </a>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <p style="color: #64748b; font-size: 14px;">No active openings listed right now.</p>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>
        </div>
    </main>
</body>
</html>