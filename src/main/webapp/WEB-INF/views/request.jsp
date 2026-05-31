<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto main-content">
    <h4 class="section-title"><i class="bi bi-bandaid text-danger me-2"></i>Blood Requests</h4>

    <c:if test="${not empty message}">
        <div class="alert alert-info alert-dismissible fade show flash-alert">
            <i class="bi bi-info-circle me-2"></i>${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show flash-alert">
            <i class="bi bi-check-circle me-2"></i>${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-3">
        <!-- Add Request Form (Admin) -->
        <c:if test="${sessionScope.userRole == 'ADMIN'}">
        <div class="col-md-4">
            <div class="card">
                <div class="card-header bg-danger text-white">Create Blood Request</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/request/add" method="post">
                        <div class="mb-3">
                            <label class="form-label">Patient</label>
                            <select name="patientId" class="form-select" required>
                                <option value="">-- Select Patient --</option>
                                <c:forEach var="p" items="${patients}">
                                    <option value="${p.id}">${p.name} (${p.bloodGroup})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Blood Group</label>
                            <select name="bloodGroup" class="form-select" required>
                                <option value="A+">A+</option><option value="A-">A-</option>
                                <option value="B+">B+</option><option value="B-">B-</option>
                                <option value="AB+">AB+</option><option value="AB-">AB-</option>
                                <option value="O+">O+</option><option value="O-">O-</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Urgency</label>
                            <select name="urgency" class="form-select" required>
                                <option value="LOW">Low</option>
                                <option value="MEDIUM">Medium</option>
                                <option value="HIGH">High</option>
                            </select>
                        </div>
                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" name="isEmergency" value="true">
                            <label class="form-check-label text-danger fw-bold">
                                <i class="bi bi-exclamation-octagon"></i> Emergency Request
                            </label>
                        </div>
                        <button type="submit" class="btn btn-danger w-100">Submit Request</button>
                    </form>
                </div>
            </div>
        </div>
        </c:if>

        <!-- Request List -->
        <div class="${sessionScope.userRole == 'ADMIN' ? 'col-md-8' : 'col-md-12'}">
            <div class="card">
                <div class="card-header bg-danger text-white">All Blood Requests</div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th><th>Patient</th><th>Blood Group</th>
                                <th>Urgency</th><th>Emergency</th><th>Status</th>
                                <c:if test="${sessionScope.userRole == 'ADMIN'}"><th>Action</th></c:if>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${requests}">
                                <tr class="${r.isEmergency ? 'table-danger' : ''}">
                                    <td>${r.id}</td>
                                    <td>${r.patient.name}</td>
                                    <td><span class="badge bg-danger">${r.bloodGroup}</span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${r.urgency == 'HIGH'}"><span class="badge bg-danger"><i class="bi bi-bell-fill"></i> HIGH</span></c:when>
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
                                    <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                    <td>
                                        <c:if test="${r.status == 'PENDING'}">
                                            <a href="${pageContext.request.contextPath}/request/process/${r.id}?action=APPROVE"
                                               class="btn btn-sm btn-success me-1">Fulfill</a>
                                            <a href="${pageContext.request.contextPath}/request/process/${r.id}?action=REJECT"
                                               class="btn btn-sm btn-outline-secondary">Reject</a>
                                        </c:if>
                                    </td>
                                    </c:if>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty requests}">
                                <tr><td colspan="7" class="text-center text-muted py-3">No requests found.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
