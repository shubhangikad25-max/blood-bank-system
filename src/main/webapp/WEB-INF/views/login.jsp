<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Blood Bank System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg,#b71c1c,#7f0000); min-height:100vh; display:flex; align-items:center; justify-content:center; }
        .login-card { width:100%; max-width:420px; border-radius:16px; box-shadow:0 8px 32px rgba(0,0,0,0.3); }
        .login-card .card-header { background:linear-gradient(135deg,#e53935,#b71c1c); border-radius:16px 16px 0 0; padding:24px; text-align:center; }
    </style>
</head>
<body>
    <div class="card login-card">
        <div class="card-header text-white">
            <i class="bi bi-droplet-fill fs-1"></i>
            <h4 class="mt-2 mb-0">Blood Bank System</h4>
            <small class="opacity-75">Management Portal</small>
        </div>
        <div class="card-body p-4">
            <c:if test="${not empty error}">
                <div class="alert alert-danger"><i class="bi bi-x-circle me-2"></i>${error}</div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>${success}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="mb-3">
                    <label class="form-label fw-semibold">Username</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                        <input type="text" name="username" class="form-control" required autofocus />
                    </div>
                </div>
                <div class="mb-4">
                    <label class="form-label fw-semibold">Password</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-lock"></i></span>
                        <input type="password" name="password" class="form-control" required />
                    </div>
                </div>
                <button type="submit" class="btn btn-danger w-100 py-2 fw-bold">
                    <i class="bi bi-box-arrow-in-right me-2"></i>Login
                </button>
            </form>
            <hr>
            <div class="text-center">
                <small class="text-muted">New user? <a href="${pageContext.request.contextPath}/signup" class="text-danger fw-bold">Register here</a></small>
            </div>
            <div class="mt-3 p-2 bg-light rounded small text-muted text-center">
                <strong>Admin:</strong> admin / admin123
            </div>
        </div>
    </div>
</body>
</html>
