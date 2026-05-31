<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="section-title mb-0"><i class="bi bi-speedometer2 text-danger me-2"></i>Admin Dashboard</h4>
            <small class="text-muted">Welcome back, Admin</small>
        </div>
        <span class="badge bg-danger px-3 py-2"><i class="bi bi-shield-check me-1"></i>Administrator</span>
    </div>

    <!-- Stat Cards -->
    <div class="row g-3 mb-4">
        <div class="col-md-3">
            <div class="stat-card" style="background: linear-gradient(135deg,#e53935,#b71c1c);">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="stat-number">${totalDonors}</div>
                        <div>Total Donors</div>
                    </div>
                    <i class="bi bi-person-heart stat-icon"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" style="background: linear-gradient(135deg,#1e88e5,#0d47a1);">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="stat-number">${totalPatients}</div>
                        <div>Total Patients</div>
                    </div>
                    <i class="bi bi-person-badge stat-icon"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" style="background: linear-gradient(135deg,#43a047,#1b5e20);">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="stat-number">${totalAppointments}</div>
                        <div>Appointments</div>
                    </div>
                    <i class="bi bi-calendar-check stat-icon"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" style="background: linear-gradient(135deg,#fb8c00,#e65100);">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="stat-number">${pendingRequests}</div>
                        <div>Pending Requests</div>
                    </div>
                    <i class="bi bi-bandaid stat-icon"></i>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-3 mb-4">
        <!-- Blood Inventory Summary -->
        <div class="col-md-8">
            <div class="card h-100">
                <div class="card-header bg-danger text-white">
                    <i class="bi bi-table me-2"></i>Blood Inventory Summary
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Blood Group</th>
                                <th>Stock Units</th>
                                <th>Total Donors</th>
                                <th>Total Patients</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="row" items="${summary}">
                                <tr>
                                    <td><span class="badge bg-danger fs-6">${row.blood_group}</span></td>
                                    <td><strong>${row.stock_units}</strong></td>
                                    <td>${row.total_donors}</td>
                                    <td>${row.total_patients}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${row.stock_units == 0}">
                                                <span class="badge bg-danger">Out of Stock</span>
                                            </c:when>
                                            <c:when test="${row.stock_units < 5}">
                                                <span class="badge bg-warning text-dark"><i class="bi bi-exclamation-triangle"></i> Low</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success"><i class="bi bi-check-circle"></i> Adequate</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Emergency Requests -->
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header bg-danger text-white">
                    <i class="bi bi-exclamation-octagon me-2"></i>Emergency Requests
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty emergencyRequests}">
                            <div class="text-center text-muted py-4">
                                <i class="bi bi-check-circle fs-2 text-success"></i>
                                <p class="mt-2">No emergency requests</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <ul class="list-group list-group-flush">
                                <c:forEach var="r" items="${emergencyRequests}">
                                    <li class="list-group-item border-start border-danger border-3">
                                        <div class="fw-bold">${r.patient.name}</div>
                                        <small class="text-muted">Needs: <span class="badge bg-danger">${r.bloodGroup}</span></small>
                                        <div class="mt-1">
                                            <a href="${pageContext.request.contextPath}/request/process/${r.id}?action=APPROVE"
                                               class="btn btn-sm btn-success me-1">Fulfill</a>
                                            <a href="${pageContext.request.contextPath}/request/process/${r.id}?action=REJECT"
                                               class="btn btn-sm btn-outline-secondary">Reject</a>
                                        </div>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Upcoming Camps -->
    <c:if test="${not empty upcomingCamps}">
        <div class="card mb-4">
            <div class="card-header bg-success text-white">
                <i class="bi bi-geo-alt me-2"></i>Upcoming Donation Camps
            </div>
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr><th>Camp Name</th><th>Location</th><th>Date</th><th>Organizer</th><th>Contact</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="camp" items="${upcomingCamps}">
                            <tr>
                                <td><strong>${camp.name}</strong></td>
                                <td><i class="bi bi-geo-alt text-danger"></i> ${camp.location}</td>
                                <td>${camp.date}</td>
                                <td>${camp.organizer}</td>
                                <td>${camp.contactInfo}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>
</main>

<%@ include file="layout/footer.jsp" %>
