<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${program.title}"/> | Skill Bridge</title>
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
            <div class="app-topbar-title">Opportunity Details</div>
            <a href="${pageContext.request.contextPath}/student/explore-programs" class="card-link">&larr; Back to Explore Programs</a>
        </header>

        <div class="app-content-body">
            <div class="single-detail-wrapper">
                
                <span class="job-type-badge ${program.opportunityType == 'Job' ? 'badge-job' : 'badge-internship'}">
                    <c:out value="${program.opportunityType != null ? program.opportunityType : 'Internship'}"/>
                </span>

                <h1 style="font-size: 28px; color: #0f172a; margin-top: 10px; line-height: 1.3;">
                    <c:out value="${program.title}"/>
                </h1>

                <%-- Clean clickable Company Name link that opens the dedicated Company Overview page --%>
                <div>
                    <a href="${pageContext.request.contextPath}/student/company-overview?email=${program.companyEmail}" class="company-inline-link">
                        🏢 <c:out value="${employer != null ? employer.companyName : program.companyEmail}"/>
                        <span style="font-size: 12.5px; font-weight: 500; color: #64748b;">(View Company Overview &rarr;)</span>
                    </a>
                </div>

                <div class="detail-header-meta">
                    <div class="meta-pill">📍 <strong>Work Mode:</strong> <c:out value="${program.workMode != null ? program.workMode : 'On-site'}"/></div>
                    <div class="meta-pill">⏱️ <strong>Duration:</strong> <c:out value="${program.duration}"/></div>
                    <div class="meta-pill">🛠️ <strong>Required Skills:</strong> <c:out value="${program.skillsRequired}"/></div>
                </div>

                <hr style="border: none; border-top: 1px solid #e2e8f0; margin: 24px 0;">

                <div class="detail-section-block">
                    <h3>Role Description &amp; Responsibilities</h3>
                    <p class="detail-description-text"><c:out value="${program.description}"/></p>
                </div>

                <div class="detail-section-block" style="padding-top: 20px;">
                    <c:choose>
                        <c:when test="${alreadyApplied}">
                            <button disabled class="auth-submit" style="background: #94a3b8; cursor: not-allowed; width: auto; padding: 12px 28px;">
                                ✓ Already Applied
                            </button>
                        </c:when>
                        <c:otherwise>
                            <form action="${pageContext.request.contextPath}/student/apply" method="post">
                                <input type="hidden" name="programId" value="${program.id}">
                                <input type="hidden" name="programTitle" value="${program.title}">
                                <button type="submit" class="auth-submit" style="width: auto; padding: 12px 32px;">
                                    Apply for this <c:out value="${program.opportunityType != null ? program.opportunityType : 'Opportunity'}"/>
                                </button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>
        </div>
    </main>
</body>
</html>