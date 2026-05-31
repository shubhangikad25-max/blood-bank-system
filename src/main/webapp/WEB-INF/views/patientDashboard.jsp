<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="section-title mb-0"><i class="bi bi-person-badge text-primary me-2"></i>Patient Dashboard</h4>
            <small class="text-muted">Welcome, <strong>${patient.name}</strong></small>
        </div>
        <span class="badge bg-primary px-3 py-2"><i class="bi bi-person-fill me-1"></i>Patient</span>
    </div>

    <!-- Flash messages -->
    <c:if test="${not empty successMsg}">
        <div class="alert alert-success alert-dismissible fade show flash-alert">
            <i class="bi bi-check-circle me-2"></i>${successMsg}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-3 mb-4">
        <!-- Profile -->
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header bg-primary text-white"><i class="bi bi-person-circle me-2"></i>My Profile</div>
                <div class="card-body">
                    <c:if test="${not empty patient}">
                        <div class="text-center mb-3">
                            <div class="rounded-circle bg-primary text-white d-inline-flex align-items-center justify-content-center"
                                 style="width:70px;height:70px;font-size:2rem;">
                                <i class="bi bi-person-fill"></i>
                            </div>
                            <h5 class="mt-2">${patient.name}</h5>
                        </div>
                        <table class="table table-sm table-borderless">
                            <tr><td class="text-muted">Blood Group</td><td><span class="badge bg-danger">${patient.bloodGroup}</span></td></tr>
                            <tr><td class="text-muted">Gender</td><td>${patient.gender}</td></tr>
                            <tr><td class="text-muted">Contact</td><td>${patient.contact}</td></tr>
                            <tr><td class="text-muted">Address</td><td>${patient.address}</td></tr>
                        </table>
                    </c:if>
                </div>
            </div>
        </div>

        <!-- New Blood Request Form -->
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header bg-danger text-white"><i class="bi bi-plus-circle me-2"></i>Request Blood</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/request/patient/add" method="post">
                        <div class="mb-3">
                            <label class="form-label">Blood Group Required</label>
                            <select name="bloodGroup" class="form-select" required>
                                <option value="A+">A+</option><option value="A-">A-</option>
                                <option value="B+">B+</option><option value="B-">B-</option>
                                <option value="AB+">AB+</option><option value="AB-">AB-</option>
                                <option value="O+">O+</option><option value="O-">O-</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Urgency Level</label>
                            <select name="urgency" class="form-select" required>
                                <option value="LOW">Low</option>
                                <option value="MEDIUM">Medium</option>
                                <option value="HIGH">High</option>
                            </select>
                        </div>
                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" name="isEmergency" id="emergencyCheck" value="true">
                            <label class="form-check-label text-danger fw-bold" for="emergencyCheck">
                                <i class="bi bi-exclamation-octagon"></i> Mark as Emergency
                            </label>
                        </div>
                        <button type="submit" class="btn btn-danger w-100">
                            <i class="bi bi-send"></i> Submit Request
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Available Blood Stock -->
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header bg-success text-white"><i class="bi bi-bar-chart me-2"></i>Available Blood</div>
                <div class="card-body p-0">
                    <ul class="list-group list-group-flush">
                        <c:forEach var="s" items="${allStocks}">
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <span class="badge bg-danger">${s.bloodGroup}</span>
                                <span>${s.units} units</span>
                                <c:choose>
                                    <c:when test="${s.units == 0}"><span class="badge bg-danger">Out</span></c:when>
                                    <c:when test="${s.units < 5}"><span class="badge bg-warning text-dark">Low</span></c:when>
                                    <c:otherwise><span class="badge bg-success">OK</span></c:otherwise>
                                </c:choose>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- Request History -->
    <div class="card">
        <div class="card-header bg-primary text-white"><i class="bi bi-clock-history me-2"></i>My Request History</div>
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead class="table-light">
                    <tr><th>Blood Group</th><th>Urgency</th><th>Emergency</th><th>Status</th><th>Requested At</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="r" items="${myRequests}">
                        <tr>
                            <td><span class="badge bg-danger">${r.bloodGroup}</span></td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.urgency == 'HIGH'}"><span class="badge bg-danger">HIGH</span></c:when>
                                    <c:when test="${r.urgency == 'MEDIUM'}"><span class="badge bg-warning text-dark">MEDIUM</span></c:when>
                                    <c:otherwise><span class="badge bg-info text-dark">LOW</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${r.isEmergency}">
                                    <span class="badge bg-danger"><i class="bi bi-exclamation-octagon"></i> YES</span>
                                </c:if>
                                <c:if test="${!r.isEmergency}">-</c:if>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.status == 'PENDING'}"><span class="badge bg-warning text-dark">PENDING</span></c:when>
                                    <c:when test="${r.status == 'FULFILLED'}"><span class="badge bg-success">FULFILLED</span></c:when>
                                    <c:when test="${r.status == 'REJECTED'}"><span class="badge bg-secondary">REJECTED</span></c:when>
                                </c:choose>
                            </td>
                            <td><small>${r.requestedAt}</small></td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty myRequests}">
                        <tr><td colspan="5" class="text-center text-muted py-3">No requests yet.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
