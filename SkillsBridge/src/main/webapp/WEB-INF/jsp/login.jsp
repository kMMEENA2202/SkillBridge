<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Learner Login | Skill Bridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-body">
    <div class="login-container">
        <h1>🌐 Skill Bridge</h1>
        <hr>
        <h2>Learner Sign In</h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="form-alert error-alert" style="color: #b91c1c; background: #fef2f2; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 13px; border: 1px solid #fecaca;">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <% if (request.getParameter("success") != null) { %>
            <div class="form-alert success-alert" style="color: #15803d; background: #f0fdf4; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 13px; border: 1px solid #bbf7d0;">
                Registration successful! Please sign in.
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <table>
                <tr>
                    <td><label>Email Address</label></td>
                </tr>
                <tr>
                    <td>
                        <input type="email" name="email" placeholder="student@example.com" autocomplete="email" required>
                    </td>
                </tr>

                <tr>
                    <td><label>Password</label></td>
                </tr>
                <tr>
                    <td>
                        <input type="password" name="password" placeholder="Enter your password" autocomplete="current-password" required>
                    </td>
                </tr>

                <tr>
                    <td style="padding-top: 15px;">
                        <button type="submit">Sign In to Learner Portal</button>
                    </td>
                </tr>
            </table>
        </form>

        <br>
        <p>Don't have an account? <a href="${pageContext.request.contextPath}/register">Register as Learner</a></p>
        <p style="margin-top: 8px;">Are you an employer? <a href="${pageContext.request.contextPath}/company-login">Company Login Portal</a></p>
        <p style="margin-top: 12px;"><a href="${pageContext.request.contextPath}/index">&#8592; Choose Portal</a></p>
    </div>
</body>
</html>