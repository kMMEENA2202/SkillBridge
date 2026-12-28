
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<title>Manage Students</title>
<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/style.css">
<style>
body { background:#f1f5f9; padding:30px; }
table { width:100%; border-collapse:collapse; background:white; }
th,td { padding:13px; border:1px solid #ddd; text-align:left; }
th { background:#0f172a; color:white; }
button { background:#dc2626; color:white; padding:8px 12px; border:0; cursor:pointer; }
</style>
</head>

<body>

<h1>👨‍🎓 Manage Students</h1>

<a href="${pageContext.request.contextPath}/admin/dashboard">
Back to Dashboard
</a>

<c:if test="${not empty success}">
<p style="color:green"><c:out value="${success}"/></p>
</c:if>

<br><br>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Phone</th>
<th>Education</th>
<th>Action</th>
</tr>

<c:forEach var="student" items="${students}">

<tr>

<td><c:out value="${student.id}"/></td>

<td><c:out value="${student.name}"/></td>

<td><c:out value="${student.email}"/></td>

<td><c:out value="${student.phone}"/></td>

<td><c:out value="${student.education}"/></td>

<td>

<form method="post"
action="${pageContext.request.contextPath}/admin/delete-student/${student.id}"
onsubmit="return confirm('Are you sure you want to delete this student?');">

<button type="submit">Delete</button>

</form>

</td>

</tr>

</c:forEach>

</table>

</body>
</html>
