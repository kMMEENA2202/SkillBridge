
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

<title>Admin Dashboard | Skill Bridge</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/style.css">

<style>

.admin-layout {
    display: flex;
    min-height: 100vh;
    background: #f1f5f9;
}

.admin-sidebar {
    width: 250px;
    background: #0f172a;
    color: white;
    padding: 25px 15px;
}

.admin-sidebar h2 {
    text-align: center;
    margin-bottom: 35px;
}

.admin-sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 14px;
    margin-bottom: 10px;
    border-radius: 7px;
}

.admin-sidebar a:hover {
    background: #2563eb;
}

.admin-main {
    flex: 1;
    padding: 30px;
}

.admin-header {
    background: white;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 25px;
}

.dashboard-cards {
    display: grid;
    grid-template-columns:
    repeat(auto-fit, minmax(200px, 1fr));
    gap: 20px;
}

.dashboard-card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 3px 12px #00000010;
}

.dashboard-card h3 {
    color: #64748b;
}

.dashboard-card h1 {
    font-size: 35px;
    color: #2563eb;
}

@media(max-width:700px) {
    .admin-layout {
        flex-direction: column;
    }

    .admin-sidebar {
        width: auto;
    }
}

</style>

</head>

<body>

<div class="admin-layout">

    <aside class="admin-sidebar">

        <h2>🌐 Skill Bridge</h2>

        <a href="${pageContext.request.contextPath}/admin/dashboard">
            📊 Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/admin/students">
            👨‍🎓 Students
        </a>

        <a href="${pageContext.request.contextPath}/admin/companies">
            🏢 Companies
        </a>

        <a href="${pageContext.request.contextPath}/admin/programs">
            📚 Programs
        </a>

        <a href="${pageContext.request.contextPath}/admin/applications">
            📄 Applications
        </a>

        <a href="${pageContext.request.contextPath}/admin/logout">
            🚪 Logout
        </a>

    </aside>

    <main class="admin-main">

        <div class="admin-header">

            <h2>Welcome, Admin 👋</h2>

            <p>
                Manage your complete Skill Bridge platform.
            </p>

        </div>

        <div class="dashboard-cards">

            <div class="dashboard-card">

                <h3>Total Students</h3>

                <h1>
                    <c:out value="${totalStudents}"/>
                </h1>

            </div>

            <div class="dashboard-card">

                <h3>Total Companies</h3>

                <h1>
                    <c:out value="${totalCompanies}"/>
                </h1>

            </div>

            <div class="dashboard-card">

                <h3>Total Programs</h3>

                <h1>
                    <c:out value="${totalPrograms}"/>
                </h1>

            </div>

            <div class="dashboard-card">

                <h3>Total Applications</h3>

                <h1>
                    <c:out value="${totalApplications}"/>
                </h1>

            </div>

        </div>

    </main>

</div>

</body>
</html>
