<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<title>Manage Applications</title>
</head>

<body>

<h1>📄 All Student Applications</h1>

<a href="${pageContext.request.contextPath}/admin/dashboard">
Back to Dashboard
</a>

<table border="1" cellpadding="12">

<tr>
<th>Application ID</th>
<th>Student Email</th>
<th>Program</th>
<th>Status</th>
</tr>

<c:forEach var="app" items="${applications}">

<tr>

<td><c:out value="${app.id}"/></td>

<td><c:out value="${app.studentEmail}"/></td>

<td><c:out value="${app.programTitle}"/></td>

<td><c:out value="${app.status}"/></td>

</tr>

</c:forEach>

</table>

</body>
</html>
