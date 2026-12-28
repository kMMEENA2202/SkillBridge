<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register Your Company | Skill Bridge</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="auth-body">

<div class="registration-card">
    <a class="registration-brand"
       href="${pageContext.request.contextPath}/">
        🌐 Skill Bridge
    </a>

    <div class="registration-heading">
        <span class="eyebrow">EMPLOYER REGISTRATION</span>
        <h1>Register Your Organization</h1>
        <p>
            Create your employer account to start connecting
            with aspiring professionals.
        </p>
    </div>

    <% if (request.getAttribute("error") != null) { %>
        <div class="form-alert error-alert">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="${pageContext.request.contextPath}/company-register"
          method="post">

        <div class="registration-grid">

            <div class="field-full">
                <label for="companyName">Organization name *</label>
                <input type="text"
                       id="companyName"
                       name="name"
                       placeholder="Enter registered organization name"
                       maxlength="150"
                       required>
            </div>

            <div>
                <label for="contactPerson">Contact person *</label>
                <input type="text"
                       id="contactPerson"
                       name="contactPerson"
                       placeholder="Recruiter's full name"
                       maxlength="100"
                       required>
            </div>

            <div>
                <label for="companyPhone">Contact number *</label>
                <input type="tel"
                       id="companyPhone"
                       name="phone"
                       placeholder="Enter contact number"
                       maxlength="20"
                       required>
            </div>

            <div class="field-full">
                <label for="companyEmail">Official email *</label>
                <input type="email"
                       id="companyEmail"
                       name="email"
                       placeholder="recruitment@company.com"
                       maxlength="150"
                       autocomplete="email"
                       required>
            </div>

            <div class="field-full">
                <label for="companyPassword">Create password *</label>
                <div class="password-wrap">
                    <input type="password"
                           id="companyPassword"
                           name="password"
                           placeholder="Create a strong password"
                           minlength="8"
                           autocomplete="new-password"
                           required>
                    <button type="button"
                            class="password-toggle"
                            onclick="togglePassword('companyPassword', this)">
                        Show
                    </button>
                </div>
                <small>Use at least 8 characters.</small>
            </div>

        </div>

        <label class="terms-label">
            <input type="checkbox" name="termsAccepted" value="true" required>
            I confirm that I am authorized to register this organization.
        </label>

        <button type="submit" class="auth-submit company-submit">
            Create Company Account
        </button>

    </form>

    <p class="auth-switch">
        Already registered?
        <a href="${pageContext.request.contextPath}/company-login">
            Company Login
        </a>
    </p>

    <p class="auth-switch">
        Registering as a student?
        <a href="${pageContext.request.contextPath}/register">
            Learner Registration
        </a>
    </p>

    <p class="auth-switch">
        <a href="${pageContext.request.contextPath}/"> &larr; Back to Home
        </a>
    </p>
</div>

<script>
function togglePassword(id, button) {
    const field = document.getElementById(id);
    const showing = field.type === "text";

    field.type = showing ? "password" : "text";
    button.textContent = showing ? "Show" : "Hide";
}
</script>

</body>
</html>
