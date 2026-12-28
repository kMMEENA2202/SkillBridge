<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Company Login | Skill Bridge</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="auth-body company-auth">

<div class="auth-shell">
    <div class="auth-visual">
        <a class="auth-brand"
           href="${pageContext.request.contextPath}/">
            🌐 Skill Bridge
        </a>

        <div class="auth-visual-content">
            <span class="eyebrow">EMPLOYER PORTAL</span>
            <h1>Find talent.<br>Build the future.</h1>
            <p>
                Connect with aspiring professionals, publish opportunities
                and build a stronger talent pipeline.
            </p>

            <div class="visual-feature">
                <span>01</span>
                <div>
                    <strong>Discover Talent</strong>
                    <p>Find candidates based on their skills.</p>
                </div>
            </div>

            <div class="visual-feature">
                <span>02</span>
                <div>
                    <strong>Manage Recruitment</strong>
                    <p>Keep internship applications organized.</p>
                </div>
            </div>

            <div class="visual-feature">
                <span>03</span>
                <div>
                    <strong>Develop Skills</strong>
                    <p>Connect learners with practical opportunities.</p>
                </div>
            </div>
        </div>

        <p class="visual-footer">Connecting industry with emerging talent.</p>
    </div>

    <div class="auth-panel">
        <div class="auth-form-wrap">

            <a class="mobile-brand"
               href="${pageContext.request.contextPath}/">
                🌐 Skill Bridge
            </a>

            <a class="back-link"
               href="${pageContext.request.contextPath}/portal">
                &larr; Change portal
            </a>

            <div class="auth-heading">
                <span class="auth-icon">🏢</span>
                <h2>Company Portal</h2>
                <p>Sign in to manage your organization's recruitment.</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="form-alert error-alert">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <% if (request.getParameter("registered") != null) { %>
                <div class="form-alert success-alert">
                    Company registration submitted successfully.
                    Please sign in.
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/company-login"
                  method="post">

                <label for="companyEmail">Official company email</label>
                <input type="email"
                       id="companyEmail"
                       name="email"
                       placeholder="recruitment@company.com"
                       autocomplete="username"
                       required>

                <label for="companyPassword">Password</label>
                <div class="password-wrap">
                    <input type="password"
                           id="companyPassword"
                           name="password"
                           placeholder="Enter your password"
                           autocomplete="current-password"
                           required>
                    <button type="button"
                            class="password-toggle"
                            onclick="togglePassword('companyPassword', this)"
                            aria-label="Show password">
                        Show
                    </button>
                </div>

                <div class="auth-options">
                    <label class="remember-label">
                        <input type="checkbox" name="rememberMe">
                        Remember me
                    </label>
                    <a href="${pageContext.request.contextPath}/forgot-password">
                        Forgot password?
                    </a>
                </div>

                <button type="submit" class="auth-submit company-submit">
                    Sign In to Company Portal
                </button>
            </form>

            <div class="auth-separator"><span>NEW TO SKILL BRIDGE?</span></div>

            <a class="secondary-action"
               href="${pageContext.request.contextPath}/company-register">
                Register Your Organization
            </a>

            <p class="auth-switch">
                Looking for internships?
                <a href="${pageContext.request.contextPath}/login">
                    Student Login
                </a>
            </p>

            <p class="security-note">
                🔒 Sign in using your registered organization account.
            </p>

        </div>
    </div>
</div>

<script>
function togglePassword(id, button) {
    const field = document.getElementById(id);
    const showing = field.type === "text";

    field.type = showing ? "password" : "text";
    button.textContent = showing ? "Show" : "Hide";
    button.setAttribute(
        "aria-label",
        showing ? "Show password" : "Hide password"
    );
}
</script>

</body>
</html>
