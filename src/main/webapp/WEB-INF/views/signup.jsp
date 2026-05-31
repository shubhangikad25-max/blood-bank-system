<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Blood Bank System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg,#b71c1c,#7f0000); min-height:100vh; display:flex; align-items:center; justify-content:center; padding:2rem 0; }
        .signup-card { width:100%; max-width:540px; border-radius:16px; box-shadow:0 8px 32px rgba(0,0,0,0.3); }
        .signup-card .card-header { background:linear-gradient(135deg,#e53935,#b71c1c); border-radius:16px 16px 0 0; padding:20px; text-align:center; }
        .conditional-field { display:none; }
    </style>
</head>
<body>
    <div class="card signup-card">
        <div class="card-header text-white">
            <i class="bi bi-droplet-fill fs-2"></i>
            <h5 class="mt-1 mb-0">Create Account</h5>
        </div>
        <div class="card-body p-4">
            <c:if test="${not empty error}">
                <div class="alert alert-danger"><i class="bi bi-x-circle me-2"></i>${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/signup" method="post" id="signupForm">
                <div class="mb-3">
                    <label class="form-label fw-semibold">Register as</label>
                    <select name="role" id="roleSelect" class="form-select" required onchange="toggleFields()">
                        <option value="">-- Select Role --</option>
                        <option value="DONOR">Donor</option>
                        <option value="PATIENT">Patient</option>
                    </select>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Username</label>
                        <input type="text" name="username" class="form-control" required />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Password</label>
                        <input type="password" name="password" class="form-control" required />
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">Full Name</label>
                    <input type="text" name="name" class="form-control" required />
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Blood Group</label>
                        <select name="bloodGroup" class="form-select" required>
                            <option value="A+">A+</option><option value="A-">A-</option>
                            <option value="B+">B+</option><option value="B-">B-</option>
                            <option value="AB+">AB+</option><option value="AB-">AB-</option>
                            <option value="O+">O+</option><option value="O-">O-</option>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Contact</label>
                        <input type="text" name="contact" class="form-control" required />
                    </div>
                </div>

                <!-- Donor Fields -->
                <div id="donorFields" class="conditional-field">
                    <div class="alert alert-info small p-2">
                        <i class="bi bi-info-circle me-1"></i>
                        Only donors above 18 years are eligible to donate blood.
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Age</label>
                            <input type="number" name="age" id="donorAge" class="form-control" min="18" max="65" />
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Disease (if any)</label>
                            <input type="text" name="disease" class="form-control" placeholder="None" />
                        </div>
                    </div>
                </div>

                <!-- Patient Fields -->
                <div id="patientFields" class="conditional-field">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Gender</label>
                            <select name="gender" id="patientGender" class="form-select">
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Address</label>
                            <input type="text" name="address" class="form-control" />
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn btn-danger w-100 py-2 fw-bold">
                    <i class="bi bi-person-plus me-2"></i>Register
                </button>
            </form>
            <hr>
            <div class="text-center">
                <small class="text-muted">Already have an account? <a href="${pageContext.request.contextPath}/login" class="text-danger fw-bold">Login</a></small>
            </div>
        </div>
    </div>

    <script>
        function toggleFields() {
            var role = document.getElementById('roleSelect').value;
            var dFields = document.getElementById('donorFields');
            var pFields = document.getElementById('patientFields');
            var dAge = document.getElementById('donorAge');
            if (role === 'DONOR') {
                dFields.style.display = 'block';
                pFields.style.display = 'none';
                dAge.required = true;
            } else if (role === 'PATIENT') {
                dFields.style.display = 'none';
                pFields.style.display = 'block';
                dAge.required = false;
            } else {
                dFields.style.display = 'none';
                pFields.style.display = 'none';
                dAge.required = false;
            }
        }
    </script>
</body>
</html>
