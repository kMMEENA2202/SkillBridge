
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<title>Manage Companies</title>
</head>

<body>

<h1>🏢 Registered Companies</h1>

<a href="${pageContext.request.contextPath}/admin/dashboard">
Back to Dashboard
</a>

<table border="1" cellpadding="12" cellspacing="0">

<tr>
<th>ID</th>
<th>Company Name</th>
<th>Contact Person</th>
<th>Email</th>
<th>Phone</th>
<th>Action</th>
</tr>

<c:forEach var="comp" items="${companies}">

<tr>

<td><c:out value="${comp.id}"/></td>

<td><c:out value="${comp.companyName}"/></td>

<td><c:out value="${comp.contactPerson}"/></td>

<td><c:out value="${comp.email}"/></td>

<td><c:out value="${comp.phone}"/></td>

<td>

<form method="post"
action="${pageContext.request.contextPath}/admin/delete-company/${comp.id}"
onsubmit="return confirm('Delete this company?');">

<button type="submit">Delete</button>

</form>

</td>

</tr>

</c:forEach>

</table>

</body>
</html>
