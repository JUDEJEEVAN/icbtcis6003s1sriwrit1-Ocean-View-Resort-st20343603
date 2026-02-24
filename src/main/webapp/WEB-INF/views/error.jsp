<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Page Not Found — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100 bg-light">
    <div class="text-center">
        <h1 class="display-1 fw-bold" style="color:#1b3a6b;">404</h1>
        <h4 class="mb-3">Page Not Found</h4>
        <p class="text-muted">The page you are looking for does not exist.</p>
        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary"
           style="background-color:#1b3a6b; border-color:#1b3a6b;">Back to Dashboard</a>
    </div>
</body>
</html>
