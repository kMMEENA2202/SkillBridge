<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Candidate Profile | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">

    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand"><h2>🏢 Employer Portal</h2></div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/company/dashboard">📊 Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/company/post-program">📢 Post Opportunity</a></li>
                <li><a href="${pageContext.request.contextPath}/company/applicants" class="active">👥 Manage Applicants</a></li>
                <li><a href="${pageContext.request.contextPath}/company/certificates">📈 Issue Certificates</a></li>
            </ul>
        </div>
        <div><a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a></div>
    </aside>

    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Applicant Evaluation &amp; Profile</div>
            <a href="${pageContext.request.contextPath}/company/applicants" class="card-link">&larr; Back to Applicants List</a>
        </header>

        <div class="app-content-body">
            <div class="candidate-profile-card">
                
                <div class="candidate-header-flex">
                    <div>
                        <span class="job-type-badge badge-job">Applied For: <c:out value="${application.programTitle}"/></span>
                        <h1 style="font-size: 24px; color: #0f172a; margin-top: 6px;">
                            <c:out value="${candidate != null ? candidate.name : 'Applicant'}"/>
                        </h1>
                        <p style="font-size: 14px; color: #64748b;"><c:out value="${application.studentEmail}"/></p>
                    </div>
                    <div>
                        <span style="background: #fef3c7; color: #d97706; padding: 6px 12px; border-radius: 6px; font-size: 13px; font-weight: 700;">
                            Status: <c:out value="${application.status}"/>
                        </span>
                    </div>
                </div>

                <!-- Candidate Skills Box -->
                <div class="skills-highlight-box">
                    <span class="info-box-label" style="color: #1e40af; margin-bottom: 6px;">🛠️ Candidate Technical Skills</span>
                    <p style="font-size: 15px; font-weight: 600; color: #0f172a; margin: 0;">
                        <c:out value="${candidate != null && candidate.skills != null && !candidate.skills.isEmpty() ? candidate.skills : 'No skills listed by candidate yet.'}"/>
                    </p>
                    <c:if test="${program != null}">
                        <p style="font-size: 12.5px; color: #475569; margin-top: 8px; margin-bottom: 0;">
                            <strong>Role Required Skills:</strong> <c:out value="${program.skillsRequired}"/>
                        </p>
                    </c:if>
                </div>

                <!-- Candidate Details Grid -->
                <div class="candidate-info-grid">
                    <div class="info-box-item">
                        <span class="info-box-label">🎓 Highest Education</span>
                        <span class="info-box-value">
                            <c:out value="${candidate != null && candidate.education != null && !candidate.education.isEmpty() ? candidate.education : 'Not Provided'}"/>
                        </span>
                    </div>

                    <div class="info-box-item">
                        <span class="info-box-label">📍 Preferred Location</span>
                        <span class="info-box-value">
                            <c:out value="${candidate != null && candidate.preferredLocation != null && !candidate.preferredLocation.isEmpty() ? candidate.preferredLocation : 'Not Provided'}"/>
                        </span>
                    </div>

                    <div class="info-box-item">
                        <span class="info-box-label">📞 Phone Number</span>
                        <span class="info-box-value">
                            <c:out value="${candidate != null && candidate.phone != null && !candidate.phone.isEmpty() ? candidate.phone : 'Not Provided'}"/>
                        </span>
                    </div>

                    <div class="info-box-item">
                        <span class="info-box-label">📄 Resume / CV</span>
                        <div style="margin-top: 4px;">
                            <c:choose>
                                <c:when test="${candidate != null && candidate.resumePath != null && !candidate.resumePath.isEmpty()}">
                                    <a href="${pageContext.request.contextPath}/company/view-resume?fileName=${candidate.resumePath}" target="_blank" class="resume-download-btn">
                                        View / Download Resume &rarr;
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <span style="font-size: 13.5px; color: #64748b;">No resume uploaded</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>

                <!-- Shortlist / Decision Form directly on profile page -->
                <div style="border-top: 1px solid #e2e8f0; padding-top: 20px; margin-top: 10px;">
                    <h3 style="font-size: 15px; color: #0f172a; margin-bottom: 12px;">Take Hiring Decision</h3>
                    <form action="${pageContext.request.contextPath}/company/update-application-status" method="post" style="display: flex; gap: 12px; align-items: center;">
                        <input type="hidden" name="applicationId" value="${application.id}">
                        <select name="status" style="padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 6px; font-size: 14px; background: white;">
                            <option value="Pending" ${application.status == 'Pending' ? 'selected' : ''}>Pending</option>
                            <option value="Shortlisted" ${application.status == 'Shortlisted' ? 'selected' : ''}>Shortlist Candidate</option>
                            <option value="Accepted" ${application.status == 'Accepted' ? 'selected' : ''}>Accept / Hire Candidate</option>
                            <option value="Rejected" ${application.status == 'Rejected' ? 'selected' : ''}>Reject Application</option>
                        </select>
                        <button type="submit" class="auth-submit company-submit" style="width: auto; padding: 10px 24px;">Save Decision</button>
                    </form>
                </div>

            </div>
        </div>
    </main>
</body>
</html>