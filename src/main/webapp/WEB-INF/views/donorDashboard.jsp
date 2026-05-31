<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<main class="col-md-10 ms-sm-auto main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="section-title mb-0"><i class="bi bi-heart-fill text-danger me-2"></i>Donor Dashboard</h4>
            <small class="text-muted">Welcome, <strong>${donor.name}</strong></small>
        </div>
        <c:if test="${not empty donor}">
            <span class="badge bg-${donor.badgeColor} px-3 py-2 fs-6">
                <i class="bi bi-award me-1"></i>${donor.badge}
            </span>
        </c:if>
    </div>

    <!-- Profile + Stats Row -->
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header bg-danger text-white"><i class="bi bi-person-circle me-2"></i>My Profile</div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty donor}">
                            <div class="text-center mb-3">
                                <div class="rounded-circle bg-danger text-white d-inline-flex align-items-center justify-content-center"
                                     style="width:70px;height:70px;font-size:2rem;">
                                    <i class="bi bi-person-fill"></i>
                                </div>
                                <h5 class="mt-2 mb-0">${donor.name}</h5>
                                <span class="badge bg-${donor.badgeColor} mt-1">${donor.badge}</span>
                            </div>
                            <table class="table table-sm table-borderless">
                                <tr><td class="text-muted">Blood Group</td><td><span class="badge bg-danger">${donor.bloodGroup}</span></td></tr>
                                <tr><td class="text-muted">Age</td><td>${donor.age} years</td></tr>
                                <tr><td class="text-muted">Contact</td><td>${donor.contact}</td></tr>
                                <tr><td class="text-muted">Total Donations</td><td><strong>${donor.donationCount}</strong></td></tr>
                                <tr>
                                    <td class="text-muted">Eligibility</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${donor.eligible}">
                                                <span class="badge bg-success">Not Eligible</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-warning text-dark"> Eligible</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <c:if test="${not empty donor.lastDonationDate}">
                                    <tr><td class="text-muted">Last Donation</td><td>${donor.lastDonationDate}</td></tr>
                                </c:if>
                                <c:if test="${not empty donor.nextEligibleDate}">
                                    <tr><td class="text-muted">Next Eligible</td><td class="text-warning fw-bold">${donor.nextEligibleDate}</td></tr>
                                </c:if>
                            </table>
                        </c:when>
                        <c:otherwise>
                            <p class="text-muted">Profile not found.</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Eligibility Countdown + Health Tips -->
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header bg-info text-white"><i class="bi bi-clock me-2"></i>Donation Eligibility</div>
                <div class="card-body text-center">
                    <c:choose>
                        <c:when test="${not empty donor.nextEligibleDate}">
                            <div id="countdown-display" class="display-6 fw-bold text-danger mb-2">--</div>
                            <p class="text-muted">days until next eligible donation</p>
                            <p class="small text-muted">Next eligible date: <strong>${donor.nextEligibleDate}</strong></p>
                            <script>
                                (function() {
                                    var nextDate = new Date('${donor.nextEligibleDate}');
                                    var today = new Date();
                                    today.setHours(0,0,0,0);
                                    var diff = Math.ceil((nextDate - today) / (1000*60*60*24));
                                    var el = document.getElementById('countdown-display');
                                    if (diff <= 0) {
                                        el.textContent = '✓ Eligible Now!';
                                        el.className = 'display-6 fw-bold text-success mb-2';
                                    } else {
                                        el.textContent = diff;
                                    }
                                })();
                            </script>
                        </c:when>
                        <c:otherwise>
                            <div class="text-success display-6 fw-bold mb-2"><i class="bi bi-check-circle-fill"></i></div>
                            <p class="text-success fw-bold">You are eligible to donate!</p>
                        </c:otherwise>
                    </c:choose>
                    <hr>
                    <div class="text-start">
                        <p class="fw-bold text-danger mb-2"><i class="bi bi-lightbulb me-1"></i>Health Tips Before Donation</p>
                        <ul class="list-unstyled small text-muted">
                            <li><i class="bi bi-check2 text-success me-1"></i>Drink plenty of water</li>
                            <li><i class="bi bi-check2 text-success me-1"></i>Eat a healthy meal beforehand</li>
                            <li><i class="bi bi-check2 text-success me-1"></i>Get a good night's sleep</li>
                            <li><i class="bi bi-check2 text-success me-1"></i>Avoid alcohol 24 hours before</li>
                            <li><i class="bi bi-check2 text-success me-1"></i>Wear comfortable clothing</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <!-- Reward Badges -->
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header bg-warning text-dark"><i class="bi bi-award me-2"></i>Achievements</div>
                <div class="card-body">
                    <c:set var="dc" value="${donor.donationCount}" />
                    <div class="d-flex flex-column gap-2">
                        <div class="d-flex align-items-center p-2 rounded ${dc >= 1 ? 'bg-light border border-secondary' : 'opacity-50 bg-light'}">
                            <span class="badge bg-secondary me-2 p-2"><i class="bi bi-award fs-5"></i></span>
                            <div>
                                <div class="fw-bold">New Donor</div>
                                <small class="text-muted">First donation</small>
                            </div>
                            <c:if test="${dc >= 1}"><i class="bi bi-check-circle-fill text-success ms-auto"></i></c:if>
                        </div>
                        <div class="d-flex align-items-center p-2 rounded ${dc >= 3 ? 'bg-light border border-info' : 'opacity-50 bg-light'}">
                            <span class="badge bg-info me-2 p-2"><i class="bi bi-award fs-5"></i></span>
                            <div>
                                <div class="fw-bold">Silver Donor</div>
                                <small class="text-muted">3+ donations</small>
                            </div>
                            <c:if test="${dc >= 3}"><i class="bi bi-check-circle-fill text-success ms-auto"></i></c:if>
                        </div>
                        <div class="d-flex align-items-center p-2 rounded ${dc >= 6 ? 'bg-light border border-warning' : 'opacity-50 bg-light'}">
                            <span class="badge bg-warning text-dark me-2 p-2"><i class="bi bi-award fs-5"></i></span>
                            <div>
                                <div class="fw-bold">Gold Donor</div>
                                <small class="text-muted">6+ donations</small>
                            </div>
                            <c:if test="${dc >= 6}"><i class="bi bi-check-circle-fill text-success ms-auto"></i></c:if>
                        </div>
                        <div class="d-flex align-items-center p-2 rounded ${dc >= 10 ? 'bg-light border border-danger' : 'opacity-50 bg-light'}">
                            <span class="badge bg-danger me-2 p-2"><i class="bi bi-award fs-5"></i></span>
                            <div>
                                <div class="fw-bold">Platinum Donor</div>
                                <small class="text-muted">10+ donations</small>
                            </div>
                            <c:if test="${dc >= 10}"><i class="bi bi-check-circle-fill text-success ms-auto"></i></c:if>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Appointment History -->
    <div class="card mb-4">
        <div class="card-header bg-danger text-white d-flex justify-content-between align-items-center">
            <span><i class="bi bi-calendar-check me-2"></i>My Appointments</span>
            <a href="${pageContext.request.contextPath}/appointment" class="btn btn-sm btn-light">
                <i class="bi bi-plus"></i> Book New
            </a>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead class="table-light">
                    <tr><th>Date</th><th>Status</th><th>Admin Note</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="a" items="${appointments}">
                        <tr>
                            <td>${a.date}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${a.status == 'PENDING'}"><span class="badge bg-warning text-dark">PENDING</span></c:when>
                                    <c:when test="${a.status == 'APPROVED'}">
                                        <span class="badge bg-primary">APPROVED</span>
                                        <small class="text-success ms-1"><i class="bi bi-check-circle"></i> Confirmed for ${a.date}</small>
                                    </c:when>
                                    <c:when test="${a.status == 'COMPLETED'}"><span class="badge bg-success">COMPLETED</span></c:when>
                                    <c:when test="${a.status == 'REJECTED'}"><span class="badge bg-secondary">REJECTED</span></c:when>
                                </c:choose>
                            </td>
                            <td><small class="text-muted">${not empty a.adminNote ? a.adminNote : '-'}</small></td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty appointments}">
                        <tr><td colspan="3" class="text-center text-muted py-3">No appointments yet.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Upcoming Camps -->
    <c:if test="${not empty upcomingCamps}">
        <div class="card mb-4">
            <div class="card-header bg-success text-white"><i class="bi bi-geo-alt me-2"></i>Nearby Donation Camps</div>
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr><th>Camp</th><th>Location</th><th>Date</th><th>Organizer</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="camp" items="${upcomingCamps}">
                            <tr>
                                <td><strong>${camp.name}</strong><br><small class="text-muted">${camp.description}</small></td>
                                <td><i class="bi bi-geo-alt text-danger"></i> ${camp.location}</td>
                                <td>${camp.date}</td>
                                <td>${camp.organizer}<br><small>${camp.contactInfo}</small></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>
</main>

<%@ include file="layout/footer.jsp" %>
