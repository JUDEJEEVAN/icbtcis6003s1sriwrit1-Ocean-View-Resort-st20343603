<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body class="app-bg">

<%@ include file="/WEB-INF/views/common/navbar.jsp" %>
<c:param name="active" value="dashboard"/>

<div class="container-fluid px-4 py-4">

    <%-- Flash message --%>
    <c:if test="${not empty sessionScope.flashMessage}">
        <div class="alert alert-${sessionScope.flashType} alert-dismissible fade show" role="alert">
            ${sessionScope.flashMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="flashMessage" scope="session"/>
        <c:remove var="flashType" scope="session"/>
    </c:if>

    <%-- Hero --%>
    <div class="dashboard-hero rounded-3 p-4 mb-4">
        <h4 class="mb-1 fw-bold">
            Welcome back, ${sessionScope.loggedInUser.fullName}
        </h4>
        <p class="mb-0 opacity-75">Ocean View Resort &mdash; Galle, Sri Lanka</p>
    </div>

    <%-- Quick action cards --%>
    <div class="row g-3 mb-4">
        <div class="col-sm-6 col-lg-3">
            <a href="${pageContext.request.contextPath}/reservation/add" class="text-decoration-none">
                <div class="card action-card h-100 border-0 shadow-sm">
                    <div class="card-body text-center py-4">
                        <div class="action-icon mb-2" style="color:#1b3a6b;">&#43;&#9632;</div>
                        <h6 class="fw-bold mb-1">Add Reservation</h6>
                        <p class="text-muted small mb-0">Register a new guest booking</p>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-lg-3">
            <a href="${pageContext.request.contextPath}/reservation/view" class="text-decoration-none">
                <div class="card action-card h-100 border-0 shadow-sm">
                    <div class="card-body text-center py-4">
                        <div class="action-icon mb-2" style="color:#1b3a6b;">&#128269;</div>
                        <h6 class="fw-bold mb-1">View Reservation</h6>
                        <p class="text-muted small mb-0">Look up a booking by number</p>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-lg-3">
            <a href="${pageContext.request.contextPath}/billing" class="text-decoration-none">
                <div class="card action-card h-100 border-0 shadow-sm">
                    <div class="card-body text-center py-4">
                        <div class="action-icon mb-2" style="color:#1b3a6b;">&#128179;</div>
                        <h6 class="fw-bold mb-1">Generate Bill</h6>
                        <p class="text-muted small mb-0">Calculate and print invoice</p>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-lg-3">
            <a href="${pageContext.request.contextPath}/help" class="text-decoration-none">
                <div class="card action-card h-100 border-0 shadow-sm">
                    <div class="card-body text-center py-4">
                        <div class="action-icon mb-2" style="color:#1b3a6b;">&#10067;</div>
                        <h6 class="fw-bold mb-1">Help</h6>
                        <p class="text-muted small mb-0">System usage guide</p>
                    </div>
                </div>
            </a>
        </div>
    </div>

    <%-- Stats + Recent --%>
    <div class="row g-3">
        <div class="col-lg-3">
            <div class="card border-0 shadow-sm text-center p-4">
                <div class="display-5 fw-bold" style="color:#1b3a6b;">${totalReservations}</div>
                <div class="text-muted">Total Reservations</div>
            </div>
        </div>
        <div class="col-lg-9">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom fw-semibold">
                    Recent Reservations
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty recentReservations}">
                            <p class="text-muted text-center py-4 mb-0">No reservations yet.</p>
                        </c:when>
                        <c:otherwise>
                            <table class="table table-hover mb-0">
                                <thead class="table-light">
                                    <tr>
                                        <th>Res. No.</th>
                                        <th>Guest</th>
                                        <th>Room Type</th>
                                        <th>Check-In</th>
                                        <th>Check-Out</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="r" items="${recentReservations}">
                                        <tr>
                                            <td><a href="${pageContext.request.contextPath}/reservation/view?resNo=${r.reservationNumber}"
                                                   class="text-decoration-none fw-semibold">${r.reservationNumber}</a></td>
                                            <td>${r.guestName}</td>
                                            <td>${r.roomTypeDisplayName}</td>
                                            <td>${r.checkInDate}</td>
                                            <td>${r.checkOutDate}</td>
                                            <td>
                                                <span class="badge ${r.status == 'ACTIVE' ? 'bg-success' : r.status == 'CANCELLED' ? 'bg-danger' : 'bg-secondary'}">
                                                    ${r.status}
                                                </span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </div>
                <c:if test="${not empty recentReservations}">
                    <div class="card-footer bg-white text-end">
                        <a href="${pageContext.request.contextPath}/reservation/list"
                           class="text-decoration-none small">View all reservations &rarr;</a>
                    </div>
                </c:if>
            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
