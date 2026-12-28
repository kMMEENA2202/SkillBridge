<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.skillsbridge.company" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Company Dashboard | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">

    <!-- Sidebar Navigation -->
    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand">
                <h2>🏢 Employer Portal</h2>
            </div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/company/dashboard" class="active">📊 Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/company/post-program">📢 Post Opportunity</a></li>
                <li><a href="${pageContext.request.contextPath}/company/applicants">👥 Manage Applicants</a></li>
                <li><a href="${pageContext.request.contextPath}/company/certificates">📈 Issue Certificates</a></li>
            </ul>
        </div>
        <div>
            <a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a>
        </div>
    </aside>

    <!-- Main Workspace Area -->
    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Organization Management Console</div>
            <div class="app-topbar-user">
                <% 
                    company comp = (company) session.getAttribute("loggedInCompany");
                    String companyName = (comp != null && comp.getCompanyName() != null) ? comp.getCompanyName() : "Company";
                %>
                <div class="user-avatar" style="background: #dbeafe; color: #1e40af;">
                    <%= companyName.substring(0, 1).toUpperCase() %>
                </div>
                <span class="user-name"><%= companyName %></span>
            </div>
        </header>

        <div class="app-content-body">
            
            <!-- Welcome Hero Banner -->
            <div class="welcome-banner" style="background: linear-gradient(135deg, #0f172a, #1e293b);">
                <h1>Welcome back, <%= companyName %>!</h1>
                <p>Publish vacancies, review candidate qualifications, and build a stronger talent pipeline by connecting with skilled learners.</p>
            </div>

            <!-- Quick Stats Metrics -->
            <div class="metrics-grid">
                <div class="metric-card">
                    <h4>Active Programs</h4>
                    <span>${activeProgramsCount}</span>
                </div>
                <div class="metric-card">
                    <h4>Total Applicants</h4>
                    <span>${totalApplicantsCount}</span>
                </div>
                <div class="metric-card">
                    <h4>Certificates Issued</h4>
                    <span>0</span>
                </div>
            </div>

            <!-- YOUR POSTED OPPORTUNITIES SECTION (Professional List View) -->
            <div class="detail-section-block" style="background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; margin-bottom: 24px;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                    <h3 style="font-size: 18px; color: #0f172a; margin: 0;">Your Posted Opportunities</h3>
                    <a href="${pageContext.request.contextPath}/company/post-program" class="card-link" style="font-size: 13.5px; font-weight: 600;">+ Post New Opportunity</a>
                </div>

                <c:choose>
                    <c:when test="${not empty myPrograms}">
                        <div style="display: flex; flex-direction: column; gap: 12px;">
                            <c:forEach var="prog" items="${myPrograms}">
                                <div class="open-role-row" style="margin-bottom: 0; display: flex; justify-content: space-between; align-items: center; padding: 16px; border: 1px solid #e2e8f0; border-radius: 8px; background: #f8fafc;">
                                    <div>
                                        <span class="job-type-badge ${prog.opportunityType == 'Job' ? 'badge-job' : 'badge-internship'}">
                                            <c:out value="${prog.opportunityType != null ? prog.opportunityType : 'Internship'}"/>
                                        </span>
                                        <h4 style="font-size: 16px; color: #0f172a; margin: 4px 0;">
                                            <c:out value="${prog.title}"/>
                                        </h4>
                                        <span style="font-size: 13px; color: #64748b;">
                                            Work Mode: <c:out value="${prog.workMode != null ? prog.workMode : 'On-site'}"/> • Duration: <c:out value="${prog.duration}"/> • Skills: <c:out value="${prog.skillsRequired}"/>
                                        </span>
                                    </div>
                                    <div>
                                        <a href="${pageContext.request.contextPath}/company/applicants" class="company-profile-link" style="padding: 6px 14px; font-size: 13px;">
                                            View Applicants &rarr;
                                        </a>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div style="text-align: center; padding: 30px; background: #f8fafc; border-radius: 8px; border: 1px dashed #cbd5e1;">
                            <p style="color: #64748b; font-size: 14px; margin-bottom: 10px;">You haven't published any internships or jobs yet.</p>
                            <a href="${pageContext.request.contextPath}/company/post-program" class="auth-submit company-submit" style="display: inline-block; width: auto; padding: 8px 20px; font-size: 13.5px; text-decoration: none;">
                                Publish Your First Opportunity
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Main Feature Cards Grid -->
            <div class="action-cards-grid">
                <div class="dashboard-feature-card">
                    <div>
                        <span class="feature-icon">📢</span>
                        <h3>Publish Internship</h3>
                        <p>Create new skill-based training positions with custom requirements, description, and duration.</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/company/post-program" class="card-link">Create Posting &rarr;</a>
                </div>

                <div class="dashboard-feature-card">
                    <div>
                        <span class="feature-icon">👥</span>
                        <h3>Review Applications</h3>
                        <p>Filter student applicants based on skill-matching criteria and evaluate resumes.</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/company/applicants" class="card-link">View Applicants &rarr;</a>
                </div>

                <div class="dashboard-feature-card">
                    <div>
                        <span class="feature-icon">📈</span>
                        <h3>Issue Certificates</h3>
                        <p>Approve candidate training progress and generate verifiable completion certificates.</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/company/certificates" class="card-link">Manage Certificates &rarr;</a>
                </div>
            </div>

        </div>
    </main>
</body>
</html>