<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2><i class="bi bi-person-badge text-danger"></i> Patient Management</h2>
    <hr>

    <div class="row">
        <!-- Add Patient Form -->
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Add New Patient</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/patient/add" method="post">
                        <div class="mb-2">
                            <label class="form-label">Name</label>
                            <input type="text" name="name" class="form-control" required />
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Gender</label>
                            <select name="gender" class="form-control" required>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Blood Group</label>
                            <select name="bloodGroup" class="form-control" required>
                                <option value="A+">A+</option>
                                <option value="A-">A-</option>
                                <option value="B+">B+</option>
                                <option value="B-">B-</option>
                                <option value="AB+">AB+</option>
                                <option value="AB-">AB-</option>
                                <option value="O+">O+</option>
                                <option value="O-">O-</option>
                            </select>
                        </div>
                        <div class="mb-2">
                            <label class="form-label">Contact</label>
                            <input type="text" name="contact" class="form-control" required />
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Address</label>
                            <textarea name="address" class="form-control" rows="2"></textarea>
                        </div>
                        <button type="submit" class="btn btn-danger w-100">Save Patient</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Patient List -->
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Registered Patients</div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th><th>Name</th><th>Gender</th>
                                <th>Blood Group</th><th>Contact</th><th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${patients}">
                                <tr>
                                    <td>${p.id}</td>
                                    <td>${p.name}</td>
                                    <td>${p.gender}</td>
                                    <td><span class="badge bg-danger">${p.bloodGroup}</span></td>
                                    <td>${p.contact}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/patient/delete/${p.id}"
                                           class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('Delete this patient?')">
                                            <i class="bi bi-trash"></i> Delete
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty patients}">
                                <tr><td colspan="6" class="text-center text-muted">No patients found.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
