<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Reservation — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body class="app-bg">

<%@ include file="/WEB-INF/views/common/navbar.jsp" %>
<c:param name="active" value="add"/>

<div class="container py-4" style="max-width:760px;">

    <div class="mb-3">
        <h4 class="fw-bold mb-0" style="color:#1b3a6b;">New Reservation</h4>
        <p class="text-muted small">Fill in the guest and booking details below.</p>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-4">

            <form method="post" action="${pageContext.request.contextPath}/reservation/add" novalidate>

                <div class="row g-3">

                    <%-- Guest Name --%>
                    <div class="col-md-6">
                        <label for="guestName" class="form-label fw-semibold">Guest Name <span class="text-danger">*</span></label>
                        <input type="text" id="guestName" name="guestName"
                               class="form-control ${not empty errors.guestName ? 'is-invalid' : ''}"
                               value="${guestName}" placeholder="e.g. Ashan Fernando">
                        <c:if test="${not empty errors.guestName}">
                            <div class="invalid-feedback">${errors.guestName}</div>
                        </c:if>
                    </div>

                    <%-- Contact Number --%>
                    <div class="col-md-6">
                        <label for="contactNumber" class="form-label fw-semibold">Contact Number <span class="text-danger">*</span></label>
                        <input type="text" id="contactNumber" name="contactNumber"
                               class="form-control ${not empty errors.contactNumber ? 'is-invalid' : ''}"
                               value="${contactNumber}" placeholder="0712345678" maxlength="10">
                        <c:if test="${not empty errors.contactNumber}">
                            <div class="invalid-feedback">${errors.contactNumber}</div>
                        </c:if>
                    </div>

                    <%-- Address --%>
                    <div class="col-12">
                        <label for="address" class="form-label fw-semibold">Address <span class="text-danger">*</span></label>
                        <textarea id="address" name="address" rows="2"
                                  class="form-control ${not empty errors.address ? 'is-invalid' : ''}"
                                  placeholder="No. 12, Beach Road, Galle">${address}</textarea>
                        <c:if test="${not empty errors.address}">
                            <div class="invalid-feedback">${errors.address}</div>
                        </c:if>
                    </div>

                    <%-- Room Type --%>
                    <div class="col-md-6">
                        <label for="roomType" class="form-label fw-semibold">Room Type <span class="text-danger">*</span></label>
                        <select id="roomType" name="roomType"
                                class="form-select ${not empty errors.roomType ? 'is-invalid' : ''}"
                                onchange="showRate(this)">
                            <option value="">-- Select Room Type --</option>
                            <c:forEach var="rt" items="${roomTypes}">
                                <option value="${rt.name()}"
                                    data-rate="${rt.ratePerNight}"
                                    ${rt.name() == roomType ? 'selected' : ''}>
                                    ${rt.displayName} — $${rt.ratePerNight}/night
                                </option>
                            </c:forEach>
                        </select>
                        <c:if test="${not empty errors.roomType}">
                            <div class="invalid-feedback">${errors.roomType}</div>
                        </c:if>
                        <div id="rateHint" class="form-text text-success fw-semibold"></div>
                    </div>

                    <%-- Check-In Date --%>
                    <div class="col-md-3">
                        <label for="checkInDate" class="form-label fw-semibold">Check-In <span class="text-danger">*</span></label>
                        <input type="date" id="checkInDate" name="checkInDate"
                               class="form-control ${not empty errors.checkInDate ? 'is-invalid' : ''}"
                               value="${checkInDate}">
                        <c:if test="${not empty errors.checkInDate}">
                            <div class="invalid-feedback">${errors.checkInDate}</div>
                        </c:if>
                    </div>

                    <%-- Check-Out Date --%>
                    <div class="col-md-3">
                        <label for="checkOutDate" class="form-label fw-semibold">Check-Out <span class="text-danger">*</span></label>
                        <input type="date" id="checkOutDate" name="checkOutDate"
                               class="form-control ${not empty errors.checkOutDate ? 'is-invalid' : ''}"
                               value="${checkOutDate}">
                        <c:if test="${not empty errors.checkOutDate}">
                            <div class="invalid-feedback">${errors.checkOutDate}</div>
                        </c:if>
                    </div>

                </div><%-- end row --%>

                <hr class="my-4">

                <div class="d-flex gap-2 justify-content-end">
                    <a href="${pageContext.request.contextPath}/dashboard"
                       class="btn btn-outline-secondary">Cancel</a>
                    <button type="submit" class="btn btn-primary px-4"
                            style="background-color:#1b3a6b; border-color:#1b3a6b;">
                        Save Reservation
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function showRate(sel) {
        const opt  = sel.options[sel.selectedIndex];
        const rate = opt.dataset.rate;
        const hint = document.getElementById('rateHint');
        hint.textContent = rate ? 'Rate: $' + rate + ' per night' : '';
    }
    // Set min date for check-in to today
    const today = new Date().toISOString().split('T')[0];
    document.getElementById('checkInDate').setAttribute('min', today);
    // Update check-out min when check-in changes
    document.getElementById('checkInDate').addEventListener('change', function () {
        document.getElementById('checkOutDate').setAttribute('min', this.value);
    });
    // Trigger on load if value already set
    window.addEventListener('load', function () {
        showRate(document.getElementById('roomType'));
        const ci = document.getElementById('checkInDate').value;
        if (ci) document.getElementById('checkOutDate').setAttribute('min', ci);
    });
</script>
</body>
</html>
