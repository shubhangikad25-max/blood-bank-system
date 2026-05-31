<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto main-content">
    <h4 class="section-title"><i class="bi bi-bar-chart-line text-danger me-2"></i>Blood Stock</h4>

    <div class="row g-3">
        <div class="col-md-8 offset-md-2">
            <div class="card">
                <div class="card-header bg-danger text-white">Current Blood Inventory</div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0 text-center">
                        <thead class="table-dark">
                            <tr><th>Blood Group</th><th>Units Available</th><th>Status</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="s" items="${stocks}">
                                <tr class="${s.units == 0 ? 'table-danger' : s.units < 5 ? 'table-warning' : ''}">
                                    <td><span class="badge bg-danger fs-5">${s.bloodGroup}</span></td>
                                    <td><strong class="fs-5">${s.units}</strong></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${s.units == 0}">
                                                <span class="badge bg-danger px-3 py-2">
                                                    <i class="bi bi-x-circle"></i> Out of Stock
                                                </span>
                                            </c:when>
                                            <c:when test="${s.units < 5}">
                                                <span class="badge bg-warning text-dark px-3 py-2">
                                                    <i class="bi bi-exclamation-triangle"></i> Low Stock
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success px-3 py-2">
                                                    <i class="bi bi-check-circle"></i> Adequate
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty stocks}">
                                <tr><td colspan="3" class="text-center text-muted py-3">No stock data.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
