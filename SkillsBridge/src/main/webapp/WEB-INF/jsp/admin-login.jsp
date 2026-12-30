<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login | Skill Bridge</title>

    <link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="login-body">

<div class="login-container">
	<div class="login-heading">

    <h1>🌐 Skill Bridge</h1>

    <h2>Admin Login</h2>
	<p>Welcome back! Login to manage your platform.</p>
	</div>

    <% if(request.getAttribute("error") != null) { %>

		<div class="message error">
		            <%= request.getAttribute("error") %>
		        </div>

    <% } %>

    <form action="${pageContext.request.contextPath}/admin/login"
          method="post">
		  <div class="form-group">
        <label for="email">Admin Email</label>

        <input type="email" id="email"
               name="email"
               placeholder="admin@skillsbridge.com"
			   autocomplete="username"
               required>
		</div>
		<br>
		<div class="form-group">

        <label for="password">Password</label>

        <input type="password" id="password"
               name="password"
               placeholder="Enter password"
			   autocomplete="current-password"
               required>

        </div>

		<div class="show-password">

		            <input type="checkbox"
		                   id="showPassword"
		                   onclick="togglePassword()">

		            <label for="showPassword">Show Password</label>

		        </div>
				<br>
        <button type="submit" class="login-btn">
            Login as Admin
        </button>
    </form>
	<div class="register-link">
	
	<p>Don't have an admin account?</p>

	    <a href="${pageContext.request.contextPath}/admin/register">
	        Register as Admin
	    </a>
	</div>
	    
	<div class="back-home">		
    <a href="${pageContext.request.contextPath}/">
        Back to Home
    </a>

</div>
</div>
<script>

function togglePassword() {

    const password = document.getElementById("password");

    if (password.type === "password") {
        password.type = "text";
    } else {
        password.type = "password";
    }

}

</script>
</body>
</html>
