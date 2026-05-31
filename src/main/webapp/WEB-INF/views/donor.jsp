<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto main-content">
    <h4 class="section-title"><i class="bi bi-person-heart text-danger me-2"></i>Donor Management</h4>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show flash-alert">
            <i class="bi bi-check-circle me-2"></i>${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-3">
        <div class="col-md-4">
            <div class="card">
                <div class="card-header bg-danger text-white">Add New Donor</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/donor/add" method="post">
                        <div class="mb-2">
                            <label class="form-label">Name</label>
                            <input type="text" name="name" class="form-control" required />
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Age <small class="text-muted">(min 18)</small></label>
                            <input type="number" name="age" class="form-control" required min="18" max="65" />
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Blood Group</label>
                            <select name="bloodGroup" class="form-select" required>
                                <option value="A+">A+</option><option value="A-">A-</option>
                                <option value="B+">B+</option><option value="B-">B-</option>
                                <option value="AB+">AB+</option><option value="AB-">AB-</option>
                                <option value="O+">O+</option><option value="O-">O-</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Contact</label>
                            <input type="text" name="contact" class="form-control" required />
                        </div>
                        <button type="submit" class="btn btn-danger w-100">Save Donor</button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-danger text-white d-flex justify-content-between align-items-center">
                    <span>Registered Donors</span>
                    <form action="${pageContext.request.contextPath}/donor" method="get" class="d-flex">
                        <input type="text" name="searchGroup" class="form-control form-control-sm me-2" placeholder="Blood Group" />
                        <button type="submit" class="btn btn-light btn-sm">Search</button>
                    </form>
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr><th>ID</th><th>Name</th><th>Age</th><th>Blood Group</th><th>Donations</th><th>Badge</th><th>Contact</th><th>Action</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="d" items="${donors}">
                                <tr>
                                    <td>${d.id}</td>
                                    <td>${d.name}</td>
                                    <td>${d.age}</td>
                                    <td><span class="badge bg-danger">${d.bloodGroup}</span></td>
                                    <td><strong>${d.donationCount}</strong></td>
                                    <td><span class="badge bg-${d.badgeColor}">${d.badge}</span></td>
                                    <td>${d.contact}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/donor/delete/${d.id}"
                                           class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('Delete this donor?')">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty donors}">
                                <tr><td colspan="8" class="text-center text-muted py-3">No donors found.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
