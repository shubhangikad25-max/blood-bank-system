<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto main-content">
    <h4 class="section-title"><i class="bi bi-geo-alt text-danger me-2"></i>Donation Camps</h4>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show flash-alert">
            <i class="bi bi-check-circle me-2"></i>${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-3">
        <!-- Add Camp Form -->
        <div class="col-md-4">
            <div class="card">
                <div class="card-header bg-success text-white">Add Donation Camp</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/camp/add" method="post">
                        <div class="mb-2">
                            <label class="form-label">Camp Name</label>
                            <input type="text" name="name" class="form-control" required />
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Location</label>
                            <input type="text" name="location" class="form-control" required />
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Date</label>
                            <input type="date" name="date" class="form-control" required />
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Organizer</label>
                            <input type="text" name="organizer" class="form-control" required />
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Contact Info</label>
                            <input type="text" name="contactInfo" class="form-control" required />
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="2"></textarea>
                        </div>
                        <button type="submit" class="btn btn-success w-100">Add Camp</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Camp List -->
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-success text-white">All Donation Camps</div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr><th>Name</th><th>Location</th><th>Date</th><th>Organizer</th><th>Contact</th><th>Action</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="camp" items="${camps}">
                                <tr>
                                    <td>
                                        <strong>${camp.name}</strong>
                                        <c:if test="${not empty camp.description}">
                                            <br><small class="text-muted">${camp.description}</small>
                                        </c:if>
                                    </td>
                                    <td><i class="bi bi-geo-alt text-danger"></i> ${camp.location}</td>
                                    <td>${camp.date}</td>
                                    <td>${camp.organizer}</td>
                                    <td>${camp.contactInfo}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/camp/delete/${camp.id}"
                                           class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('Delete this camp?')">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty camps}">
                                <tr><td colspan="6" class="text-center text-muted py-3">No camps added yet.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
