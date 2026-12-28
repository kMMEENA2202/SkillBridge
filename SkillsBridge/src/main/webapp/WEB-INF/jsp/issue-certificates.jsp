<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Issue Certificates | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">
    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand"><h2>🏢 Employer Portal</h2></div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/company/dashboard">📊 Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/company/post-program">📢 Post Opportunity</a></li>
                <li><a href="${pageContext.request.contextPath}/company/applicants">👥 Manage Applicants</a></li>
                <li><a href="${pageContext.request.contextPath}/company/certificates" class="active">📈 Issue Certificates</a></li>
            </ul>
        </div>
        <div><a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">🚪 Sign Out</a></div>
    </aside>

    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Certificate Issuance Management</div>
            <a href="${pageContext.request.contextPath}/company/dashboard" class="card-link">&larr; Back to Dashboard</a>
        </header>

        <div class="app-content-body">
            
            <!-- Success Message Notification -->
            <c:if test="${param.success == 'issued'}">
                <div class="form-alert success-alert" style="margin-bottom: 20px;">
                    🎉 Certificate successfully generated and issued to the candidate!
                </div>
            </c:if>

            <div style="background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 35px; max-width: 750px; margin: 0 auto; box-shadow: 0 4px 12px rgba(15, 23, 42, 0.03);">
                <span style="font-size: 32px; display: block; margin-bottom: 10px;">🏅</span>
                <h3 style="font-size: 20px; color: #0f172a; margin-bottom: 8px;">Issue Verified Completion Certificate</h3>
                <p style="color: #64748b; font-size: 14px; margin-bottom: 24px;">Approve candidate training progress and issue verifiable credentials upon successful program completion.</p>
                
                <form action="${pageContext.request.contextPath}/company/issue-certificate" method="post">
                    <div style="margin-bottom: 18px; text-align: left;">
                        <label style="font-size: 13.5px; font-weight: 600; color: #334155; display: block; margin-bottom: 6px;">Student Email *</label>
                        <input type="email" name="studentEmail" placeholder="student@example.com" required style="width: 100%; padding: 11px 14px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
                    </div>

                    <div style="margin-bottom: 24px; text-align: left;">
                        <label style="font-size: 13.5px; font-weight: 600; color: #334155; display: block; margin-bottom: 6px;">Program / Internship Title *</label>
                        <input type="text" name="programTitle" placeholder="e.g. Java & Spring Boot Training" required style="width: 100%; padding: 11px 14px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
                    </div>

                    <button type="submit" class="auth-submit company-submit" style="width: 100%; padding: 12px; font-size: 15px;">Generate & Issue Certificate</button>
                </form>
            </div>

            <!-- List of Issued Certificates by this Company -->
            <div style="background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 30px; max-width: 750px; margin: 30px auto 0 auto;">
                <h3 style="font-size: 18px; color: #0f172a; margin-bottom: 15px;">Previously Issued Certificates</h3>
                <c:choose>
                    <c:when test="${not empty certificates}">
                        <div style="display: flex; flex-direction: column; gap: 12px;">
                            <c:forEach var="cert" items="${certificates}">
                                <div style="padding: 14px 18px; border: 1px solid #e2e8f0; border-radius: 8px; background: #f8fafc; display: flex; justify-content: space-between; align-items: center;">
                                    <div>
                                        <h4 style="color: #0f172a; font-size: 15px; margin-bottom: 3px;"><c:out value="${cert.programTitle}"/></h4>
                                        <p style="font-size: 13px; color: #64748b; margin: 0;">Recipient: <strong><c:out value="${cert.studentEmail}"/></strong> • Issued on: <c:out value="${cert.issueDate}"/></p>
                                    </div>
                                    <span style="background: #dcfce7; color: #166534; padding: 4px 10px; border-radius: 4px; font-size: 12px; font-weight: 600;">Issued</span>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p style="color: #64748b; font-size: 14px; text-align: center; padding: 15px 0;">No certificates issued by your organization yet.</p>
                    </c:otherwise>
                </c:choose>
            </div>

        </div>
    </main>
</body>
</html>