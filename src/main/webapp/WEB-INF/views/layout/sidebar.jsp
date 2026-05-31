<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="col-md-2 d-none d-md-block sidebar py-2">
    <div class="brand text-center">
        <i class="bi bi-droplet-fill fs-3"></i>
        <div class="fw-bold mt-1">Blood Bank</div>
        <small class="text-white-50">Management System</small>
    </div>

    <c:if test="${sessionScope.userRole == 'ADMIN'}">
        <div class="nav-section-label">Main</div>
        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/dashboard">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
            </li>
        </ul>
        <div class="nav-section-label">Management</div>
        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/donor">
                    <i class="bi bi-person-heart"></i> Donors
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/patient">
                    <i class="bi bi-person-badge"></i> Patients
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/appointment">
                    <i class="bi bi-calendar-check"></i> Appointments
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/request">
                    <i class="bi bi-bandaid"></i> Blood Requests
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/stock">
                    <i class="bi bi-bar-chart-line"></i> Blood Stock
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/camp">
                    <i class="bi bi-geo-alt"></i> Donation Camps
                </a>
            </li>
        </ul>
    </c:if>

    <c:if test="${sessionScope.userRole == 'DONOR'}">
        <div class="nav-section-label">Donor Menu</div>
        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/dashboard">
                    <i class="bi bi-house"></i> My Dashboard
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/appointment">
                    <i class="bi bi-calendar-plus"></i> My Appointments
                </a>
            </li>
        </ul>
    </c:if>

    <c:if test="${sessionScope.userRole == 'PATIENT'}">
        <div class="nav-section-label">Patient Menu</div>
        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/dashboard">
                    <i class="bi bi-house"></i> My Dashboard
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/request">
                    <i class="bi bi-plus-circle"></i> Blood Requests
                </a>
            </li>
        </ul>
    </c:if>

    <div class="nav-section-label">Account</div>
    <ul class="nav flex-column mb-3">
        <li class="nav-item">
            <a class="nav-link text-white-50" href="${pageContext.request.contextPath}/logout">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </li>
    </ul>
</nav>
