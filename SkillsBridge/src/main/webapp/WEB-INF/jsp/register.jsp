<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Learner Registration | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"> 
</head>
<body class="register-body">
    <div class="register-container">
        <h1>🌐 Skill Bridge</h1>
        <hr>
        <h2>Create Learner Account</h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="form-alert error-alert" style="color: #b91c1c; background: #fef2f2; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 13px; border: 1px solid #fecaca;">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/register" method="post">
            <table>
                <tr>
                    <td><label>Full Name *</label></td>
                </tr>
                <tr>
                    <td><input type="text" name="name" placeholder="Enter your full name" required></td>
                </tr>

                <tr>
                    <td><label>Email Address *</label></td>
                </tr>
                <tr>
                    <td><input type="email" name="email" placeholder="student@example.com" autocomplete="email" required></td>
                </tr>

                <tr>
                    <td><label>Password *</label></td>
                </tr>
                <tr>
                    <td><input type="password" name="password" placeholder="Create strong password" autocomplete="new-password" required></td>
                </tr>

                <tr>
                    <td><label>Phone Number</label></td>
                </tr>
                <tr>
                    <td><input type="tel" name="phone" placeholder="Enter contact number"></td>
                </tr>

                <tr>
                    <td style="padding-top: 15px;">
                        <button type="submit">Complete Registration</button>
                    </td>
                </tr>
            </table>
        </form>

        <br>
        <p>Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a></p>
        <p style="margin-top: 8px;">Registering an organization? <a href="${pageContext.request.contextPath}/company-register">Company Registration</a></p>
        <p style="margin-top: 12px;"><a href="${pageContext.request.contextPath}/index">&#8592; Choose Portal</a></p>
    </div>
</body>
</html>