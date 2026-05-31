<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto main-content">
    <h4 class="section-title"><i class="bi bi-calendar-check text-danger me-2"></i>Appointments</h4>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show flash-alert">
            <i class="bi bi-check-circle me-2"></i>${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show flash-alert">
            <i class="bi bi-x-circle me-2"></i>${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-3">
        <!-- Schedule Form (Admin only) -->
        <c:if test="${sessionScope.userRole == 'ADMIN'}">
        <div class="col-md-4">
            <div class="card">
                <div class="card-header bg-danger text-white">Schedule Appointment</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/appointment/add" method="post">
                        <div class="mb-3">
                            <label class="form-label">Donor</label>
                            <select name="donorId" class="form-select" required>
                                <option value="">-- Select Donor --</option>
                                <c:forEach var="d" items="${donors}">
                                    <option value="${d.id}">${d.name} (${d.bloodGroup})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Date</label>
                            <input type="date" name="date" class="form-control" required />
                        </div>
                        <button type="submit" class="btn btn-danger w-100">Schedule</button>
                    </form>
                </div>
            </div>
        </div>
        </c:if>

        <!-- Appointment List -->
        <div class="${sessionScope.userRole == 'ADMIN' ? 'col-md-8' : 'col-md-12'}">
            <div class="card">
                <div class="card-header bg-danger text-white">Appointment List</div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th><th>Donor</th><th>Blood Group</th>
                                <th>Date</th><th>Status</th>
                                <c:if test="${sessionScope.userRole == 'ADMIN'}"><th>Action</th></c:if>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="a" items="${appointments}">
                                <tr>
                                    <td>${a.id}</td>
                                    <td>${a.donor.name}</td>
                                    <td><span class="badge bg-danger">${a.donor.bloodGroup}</span></td>
                                    <td>${a.date}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${a.status == 'PENDING'}"><span class="badge bg-warning text-dark">PENDING</span></c:when>
                                            <c:when test="${a.status == 'APPROVED'}"><span class="badge bg-primary">APPROVED</span></c:when>
                                            <c:when test="${a.status == 'COMPLETED'}"><span class="badge bg-success">COMPLETED</span></c:when>
                                            <c:when test="${a.status == 'REJECTED'}"><span class="badge bg-secondary">REJECTED</span></c:when>
                                        </c:choose>
                                    </td>
                                    <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                    <td>
                                        <c:if test="${a.status == 'PENDING'}">
                                            <!-- Approve Modal Trigger -->
                                            <button class="btn btn-sm btn-primary me-1"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#processModal"
                                                    data-id="${a.id}"
                                                    data-status="APPROVED">Approve</button>
                                            <button class="btn btn-sm btn-secondary"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#processModal"
                                                    data-id="${a.id}"
                                                    data-status="REJECTED">Reject</button>
                                        </c:if>
                                        <c:if test="${a.status == 'APPROVED'}">
                                            <button class="btn btn-sm btn-success"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#processModal"
                                                    data-id="${a.id}"
                                                    data-status="COMPLETED">Mark Completed</button>
                                        </c:if>
                                    </td>
                                    </c:if>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty appointments}">
                                <tr><td colspan="6" class="text-center text-muted py-3">No appointments found.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- Process Modal -->
<div class="modal fade" id="processModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/appointment/process/0" method="post" id="processForm">
                <div class="modal-header bg-danger text-white">
                    <h5 class="modal-title">Process Appointment</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="status" id="modalStatus" />
                    <div class="mb-3">
                        <label class="form-label">Note to Donor (optional)</label>
                        <textarea name="adminNote" class="form-control" rows="3"
                                  placeholder="e.g. Please arrive 15 minutes early..."></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-danger">Confirm</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    document.getElementById('processModal').addEventListener('show.bs.modal', function(e) {
        var btn = e.relatedTarget;
        var id = btn.getAttribute('data-id');
        var status = btn.getAttribute('data-status');
        document.getElementById('modalStatus').value = status;
        document.getElementById('processForm').action =
            '${pageContext.request.contextPath}/appointment/process/' + id;
    });
</script>

<%@ include file="layout/footer.jsp" %>
