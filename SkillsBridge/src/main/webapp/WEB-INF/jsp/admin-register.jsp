<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Registration | SkillsBridge</title>
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="register-body">

<div class="register-container">
	<div class="heading">
	    <h1>SkillsBridge</h1>
	    <h2>Admin Registration</h2>
	    <p>Create your administrator account</p>
	</div>

	<div class="message error">
	    ${error}
	</div>

	<div class="message success">
	    ${success}
	</div>

	<form action="${pageContext.request.contextPath}/admin/register"
	      method="post">

	    <div class="form-group">
	        <label for="fullName">Full Name<span class="required">*</span></label>
	        <input type="text" id="fullName"
	               name="fullName"
	               placeholder="Enter your full name"
	               required>
	    </div>

	    <div class="form-group">
	        <label for="email">Email Address<span class="required">*</span></label>
	        <input type="email" id="email"
	               name="email"
	               placeholder="Enter your email address"
	               required>
	    </div>

	    <div class="form-group">
	        <label for="phone">Phone Number<span class="required">*</span></label>
	        <input type="tel" id="phone"
	               name="phone"
	               placeholder="Enter 10-digit phone number"
	               pattern="[0-9]{10}"
	               maxlength="10"
	               required>
	    </div>

	    <div class="form-group">
	        <label for="password">Password<span class="required">*</span></label>
	        <input type="password" id="password"
	               name="password"
	               placeholder="Create your password"
	               minlength="8"
	               required>
	    </div>

	    <div class="form-group">
	        <label for="confirmPassword">Confirm Password<span class="required">*</span></label>
	        <input type="password" id="confirmPassword"
	               name="confirmPassword"
	               placeholder="Re-enter your password"
	               minlength="8"
	               required>
	    </div>

	    <button type="submit" class="register-btn">
	        Create Admin Account
	    </button>

	</form>

	<div class="login-link">
	    Already have an account?
	    <a href="${pageContext.request.contextPath}/admin/login">
	        Login Here
	    </a>
	</div>
	</div>

	</body>
</html>