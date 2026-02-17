<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Reservations — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body class="app-bg">

<%@ include file="/WEB-INF/views/common/navbar.jsp" %>
<c:param name="active" value="list"/>

<div class="container-fluid px-4 py-4">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h4 class="fw-bold mb-0" style="color:#1b3a6b;">All Reservations</h4>
            <p class="text-muted small mb-0">${reservations.size()} reservation(s) found</p>
        </div>
        <a href="${pageContext.request.contextPath}/reservation/add"
           class="btn btn-primary btn-sm"
           style="background-color:#1b3a6b; border-color:#1b3a6b;">+ Add New</a>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-0">
            <c:choose>
                <c:when test="${empty reservations}">
                    <p class="text-muted text-center py-5 mb-0">No reservations in the system yet.</p>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>Res. Number</th>
                                    <th>Guest Name</th>
                                    <th>Contact</th>
                                    <th>Room Type</th>
                                    <th>Check-In</th>
                                    <th>Check-Out</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="r" items="${reservations}">
                                    <tr>
                                        <td class="fw-semibold">${r.reservationNumber}</td>
                                        <td>${r.guestName}</td>
                                        <td>${r.contactNumber}</td>
                                        <td>${r.roomTypeDisplayName}</td>
                                        <td>${r.checkInDate}</td>
                                        <td>${r.checkOutDate}</td>
                                        <td>
                                            <span class="badge ${r.status == 'ACTIVE' ? 'bg-success' : r.status == 'CANCELLED' ? 'bg-danger' : 'bg-secondary'}">
                                                ${r.status}
                                            </span>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/reservation/view?resNo=${r.reservationNumber}"
                                               class="btn btn-outline-primary btn-sm">View</a>
                                            <a href="${pageContext.request.contextPath}/billing?resNo=${r.reservationNumber}"
                                               class="btn btn-outline-secondary btn-sm">Bill</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
