<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body class="login-bg d-flex align-items-center justify-content-center min-vh-100">

<div class="card shadow-lg login-card">
    <div class="card-body p-5">

        <div class="text-center mb-4">
            <div class="resort-logo-icon mb-2">&#9875;</div>
            <h3 class="fw-bold" style="color:#1b3a6b;">Ocean View Resort</h3>
            <p class="text-muted small">Reservation Management System</p>
        </div>

        <c:if test="${not empty param.logout}">
            <div class="alert alert-success alert-sm py-2">You have been logged out successfully.</div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2">${error}</div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/login" novalidate>
            <div class="mb-3">
                <label for="username" class="form-label fw-semibold">Username</label>
                <input type="text" id="username" name="username" class="form-control"
                       value="${username}" placeholder="Enter username" required autofocus>
            </div>
            <div class="mb-4">
                <label for="password" class="form-label fw-semibold">Password</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Enter password" required>
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2 fw-bold"
                    style="background-color:#1b3a6b; border-color:#1b3a6b;">
                Sign In
            </button>
        </form>

        <hr class="my-4">
        <p class="text-center text-muted small mb-0">
            Default accounts: <code>admin / admin123</code> &nbsp;|&nbsp; <code>staff / staff123</code>
        </p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
