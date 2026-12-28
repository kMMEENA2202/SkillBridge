<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Post Opportunity | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-layout">
    <aside class="app-sidebar">
        <div>
            <div class="sidebar-brand"><h2>Employer Portal</h2></div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/company/dashboard">Overview</a></li>
                <li><a href="${pageContext.request.contextPath}/company/post-program" class="active">Post Opportunity</a></li>
                <li><a href="${pageContext.request.contextPath}/company/applicants">Manage Applicants</a></li>
                <li><a href="${pageContext.request.contextPath}/company/certificates">Issue Certificates</a></li>
            </ul>
        </div>
        <div><a href="${pageContext.request.contextPath}/logout" class="sidebar-logout">Sign Out</a></div>
    </aside>

    <main class="app-main-content">
        <header class="app-topbar">
            <div class="app-topbar-title">Publish Job or Internship Opportunity</div>
            <a href="${pageContext.request.contextPath}/company/dashboard" class="card-link">&larr; Back to Dashboard</a>
        </header>

        <div class="app-content-body">
            <div class="full-detail-container">
                <h2 class="section-title" style="font-size: 20px; text-align: left; margin-bottom: 20px;">Create New Listing</h2>
                
                <form action="${pageContext.request.contextPath}/company/post-program" method="post">
                    <div style="margin-bottom: 15px;">
                        <label>Opportunity Type *</label>
                        <select name="opportunityType" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; background: white;">
                            <option value="Internship">Internship</option>
                            <option value="Job">Full-time Job</option>
                        </select>
                    </div>

                    <div style="margin-bottom: 15px;">
                        <label>Title / Role Name *</label>
                        <input type="text" name="title" placeholder="e.g. Java & Spring Boot Developer" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                    </div>

                    <div style="margin-bottom: 15px;">
                        <label>Role Description & Responsibilities *</label>
                        <textarea name="description" rows="4" placeholder="Describe role objectives..." required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-family: inherit;"></textarea>
                    </div>

                    <div style="margin-bottom: 15px;">
                        <label>Duration / Commitment *</label>
                        <input type="text" name="duration" placeholder="e.g. 3 Months / Permanent" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                    </div>

                    <div style="margin-bottom: 15px;">
                        <label>Required Skills *</label>
                        <input type="text" name="skillsRequired" placeholder="e.g. Java, SQL, Spring Boot" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box;">
                    </div>

                    <div style="margin-bottom: 20px;">
                        <label>Company Verification / Background Details *</label>
                        <textarea name="companyDescription" rows="3" placeholder="Provide organization background, website link, or official credentials to assure learners this is authentic..." required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-family: inherit;"></textarea>
                    </div>

                    <button type="submit" class="auth-submit company-submit">Publish Opportunity</button>
                </form>
            </div>
        </div>
    </main>
</body>
</html>