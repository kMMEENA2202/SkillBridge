<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Applicants | Skill Bridge</title>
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
            <div class="app-topbar-title">Candidate Applications Review</div>
            <a href="${pageContext.request.contextPath}/company/dashboard" class="card-link">&larr; Back to Dashboard</a>
        </header>

        <div class="app-content-body">
            
            <c:if test="${param.updated == 'true'}">
                <div class="form-alert success-alert" style="margin-bottom: 20px;">
                    ✓ Applicant status updated successfully!
                </div>
            </c:if>

            <div style="background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 30px;">
                <h2 style="font-size: 18px; color: #0f172a; margin-bottom: 15px;">Received Applications</h2>
                <div style="overflow-x: auto;">
                    <table style="width: 100%; border-collapse: collapse; text-align: left; font-size: 14px;">
                        <thead>
                            <tr style="border-bottom: 2px solid #e2e8f0; color: #64748b;">
                                <th style="padding: 12px;">App ID</th>
                                <th style="padding: 12px;">Student Email</th>
                                <th style="padding: 12px;">Program Title</th>
                                <th style="padding: 12px;">Candidate Profile</th>
                                <th style="padding: 12px;">Current Status</th>
                                <th style="padding: 12px;">Action / Update Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty applications}">
                                    <c:forEach var="app" items="${applications}">
                                        <tr style="border-bottom: 1px solid #f1f5f9;">
                                            <td style="padding: 14px; color: #334155;">#<c:out value="${app.id}"/></td>
                                            <td style="padding: 14px; color: #64748b;"><c:out value="${app.studentEmail}"/></td>
                                            <td style="padding: 14px; color: #334155; font-weight: 600;"><c:out value="${app.programTitle}"/></td>
                                            <td style="padding: 14px;">
                                                <a href="${pageContext.request.contextPath}/company/applicant-profile?applicationId=${app.id}" class="profile-review-link">
                                                    👤 View Profile &amp; Resume
                                                </a>
                                            </td>
                                            <td style="padding: 14px;">
                                                <span style="background: #fef3c7; color: #d97706; padding: 4px 8px; border-radius: 4px; font-size: 12px; font-weight: 600;">
                                                    <c:out value="${app.status}"/>
                                                </span>
                                            </td>
                                            <td style="padding: 14px;">
                                                <form action="${pageContext.request.contextPath}/company/update-application-status" method="post" style="display: flex; gap: 8px; align-items: center;">
                                                    <input type="hidden" name="applicationId" value="${app.id}">
                                                    <select name="status" style="padding: 6px; border: 1px solid #cbd5e1; border-radius: 4px; font-size: 12px;">
                                                        <option value="Pending" ${app.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                                        <option value="Shortlisted" ${app.status == 'Shortlisted' ? 'selected' : ''}>Shortlisted</option>
                                                        <option value="Accepted" ${app.status == 'Accepted' ? 'selected' : ''}>Accepted</option>
                                                        <option value="Rejected" ${app.status == 'Rejected' ? 'selected' : ''}>Rejected</option>
                                                    </select>
                                                    <button type="submit" style="background: #2563eb; color: white; border: none; padding: 6px 12px; border-radius: 4px; cursor: pointer; font-size: 12px; font-weight: 600;">Update</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="6" style="text-align: center; padding: 30px; color: #64748b;">
                                            No applications received yet.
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
</body>
</html>