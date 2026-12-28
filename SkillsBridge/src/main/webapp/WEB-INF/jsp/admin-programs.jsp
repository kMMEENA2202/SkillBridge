
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<title>Manage Programs</title>
</head>

<body>

<h1>📚 Manage Programs</h1>

<a href="${pageContext.request.contextPath}/admin/dashboard">
Back to Dashboard
</a>

<table border="1" cellpadding="12">

<tr>
<th>ID</th>
<th>Program Title</th>
<th>Company Email</th>
<th>Required Skills</th>
<th>Action</th>
</tr>

<c:forEach var="p" items="${programs}">

<tr>

<td><c:out value="${p.id}"/></td>

<td><c:out value="${p.title}"/></td>

<td><c:out value="${p.companyEmail}"/></td>

<td><c:out value="${p.skillsRequired}"/></td>

<td>

<form method="post"
action="${pageContext.request.contextPath}/admin/delete-program/${p.id}"
onsubmit="return confirm('Delete this program?');">

<button type="submit">Delete</button>

</form>

</td>

</tr>

</c:forEach>

</table>

</body>
</html>
