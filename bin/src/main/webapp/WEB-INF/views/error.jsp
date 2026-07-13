<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Page Not Found</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex align-items-center justify-content-center" style="min-height:100vh;background:#f4f6f9;">
<div class="text-center">
    <div style="font-size:4rem;">🌾</div>
    <h2 class="fw-bold">404 – Page Not Found</h2>
    <p class="text-muted">The page you're looking for doesn't exist.</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">Go to Dashboard</a>
</div>
</body>
</html>
