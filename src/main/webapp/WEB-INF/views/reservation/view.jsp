<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Reservation — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body class="app-bg">

<%@ include file="/WEB-INF/views/common/navbar.jsp" %>
<c:param name="active" value="view"/>

<div class="container py-4" style="max-width:680px;">

    <h4 class="fw-bold mb-1" style="color:#1b3a6b;">View Reservation</h4>
    <p class="text-muted small mb-3">Enter a reservation number to retrieve booking details.</p>

    <%-- Search form --%>
    <div class="card border-0 shadow-sm mb-4">
        <div class="card-body p-4">
            <form method="get" action="${pageContext.request.contextPath}/reservation/view">
                <div class="input-group">
                    <input type="text" name="resNo" class="form-control"
                           placeholder="e.g. RES-2026-001"
                           value="${not empty reservation ? reservation.reservationNumber : searchedNo}"
                           style="text-transform:uppercase;">
                    <button class="btn btn-primary"
                            style="background-color:#1b3a6b; border-color:#1b3a6b;"
                            type="submit">Search</button>
                </div>
            </form>
        </div>
    </div>

    <%-- Not found --%>
    <c:if test="${notFound}">
        <div class="alert alert-warning">
            No reservation found for <strong>${searchedNo}</strong>. Please check the number and try again.
        </div>
    </c:if>

    <%-- Result --%>
    <c:if test="${not empty reservation}">
        <div class="card border-0 shadow-sm">
            <div class="card-header py-3" style="background-color:#1b3a6b; color:white;">
                <div class="d-flex justify-content-between align-items-center">
                    <span class="fw-bold fs-5">${reservation.reservationNumber}</span>
                    <span class="badge ${reservation.status == 'ACTIVE' ? 'bg-success' : reservation.status == 'CANCELLED' ? 'bg-danger' : 'bg-secondary'} fs-6">
                        ${reservation.status}
                    </span>
                </div>
            </div>
            <div class="card-body p-4">
                <div class="row g-3">
                    <div class="col-sm-6">
                        <div class="detail-label">Guest Name</div>
                        <div class="detail-value">${reservation.guestName}</div>
                    </div>
                    <div class="col-sm-6">
                        <div class="detail-label">Contact Number</div>
                        <div class="detail-value">${reservation.contactNumber}</div>
                    </div>
                    <div class="col-12">
                        <div class="detail-label">Address</div>
                        <div class="detail-value">${reservation.address}</div>
                    </div>
                    <div class="col-sm-4">
                        <div class="detail-label">Room Type</div>
                        <div class="detail-value">${reservation.roomTypeDisplayName}</div>
                    </div>
                    <div class="col-sm-4">
                        <div class="detail-label">Check-In Date</div>
                        <div class="detail-value">${reservation.checkInDate}</div>
                    </div>
                    <div class="col-sm-4">
                        <div class="detail-label">Check-Out Date</div>
                        <div class="detail-value">${reservation.checkOutDate}</div>
                    </div>
                    <div class="col-sm-6">
                        <div class="detail-label">Booked On</div>
                        <div class="detail-value">${reservation.createdAt}</div>
                    </div>
                </div>

                <hr class="my-3">

                <div class="d-flex gap-2">
                    <a href="${pageContext.request.contextPath}/billing?resNo=${reservation.reservationNumber}"
                       class="btn btn-primary btn-sm"
                       style="background-color:#1b3a6b; border-color:#1b3a6b;">
                        Generate Bill
                    </a>
                    <a href="${pageContext.request.contextPath}/reservation/list"
                       class="btn btn-outline-secondary btn-sm">All Reservations</a>
                </div>
            </div>
        </div>
    </c:if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
