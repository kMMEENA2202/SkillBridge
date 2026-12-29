<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Login | Skill Bridge</title>

    <link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="login-body">

<div class="login-container">

    <h1>🌐 Skill Bridge</h1>

    <hr>

    <h2>Admin Login</h2>

    <% if(request.getAttribute("error") != null) { %>

        <p style="color:red;">
            <%= request.getAttribute("error") %>
        </p>

    <% } %>

    <form action="${pageContext.request.contextPath}/admin/login"
          method="post">

        <label>Admin Email</label>

        <input type="email"
               name="email"
               placeholder="admin@skillsbridge.com"
               required>

        <br><br>

        <label>Password</label>

        <input type="password"
               name="password"
               placeholder="Enter password"
               required>

        <br><br>

        <button type="submit">
            Login as Admin
        </button>

    </form>

    <br>
	
	<p>Don't have an admin account?

	    <a href="${pageContext.request.contextPath}/admin/register">
	        Register as Admin
	    </a>
	</p>
	    <br>
		
    <a href="${pageContext.request.contextPath}/">
        Back to Home
    </a>

</div>

</body>
</html>
