<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Help — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body class="app-bg">

<%@ include file="/WEB-INF/views/common/navbar.jsp" %>
<c:param name="active" value="help"/>

<div class="container py-4" style="max-width:760px;">

    <h4 class="fw-bold mb-1" style="color:#1b3a6b;">Help &amp; User Guide</h4>
    <p class="text-muted small mb-4">Step-by-step instructions for using the Ocean View Resort Reservation System.</p>

    <div class="accordion" id="helpAccordion">

        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button fw-semibold rounded" type="button"
                        data-bs-toggle="collapse" data-bs-target="#h1">
                    1. How to Log In
                </button>
            </h2>
            <div id="h1" class="accordion-collapse collapse show" data-bs-parent="#helpAccordion">
                <div class="accordion-body">
                    <ol>
                        <li>Open the system in your web browser. The login page will appear automatically.</li>
                        <li>Enter your assigned <strong>username</strong> and <strong>password</strong>.</li>
                        <li>Click <strong>Sign In</strong>.</li>
                        <li>If your credentials are correct, you will be redirected to the Dashboard.</li>
                        <li>If you see an error, verify your username and password and try again.</li>
                    </ol>
                    <div class="alert alert-info py-2 mb-0">
                        <strong>Default accounts:</strong> admin / admin123 &nbsp;&bull;&nbsp; staff / staff123
                    </div>
                </div>
            </div>
        </div>

        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold rounded" type="button"
                        data-bs-toggle="collapse" data-bs-target="#h2">
                    2. How to Add a New Reservation
                </button>
            </h2>
            <div id="h2" class="accordion-collapse collapse" data-bs-parent="#helpAccordion">
                <div class="accordion-body">
                    <ol>
                        <li>Click <strong>Add Reservation</strong> in the navigation bar or from the Dashboard.</li>
                        <li>Fill in all required fields:
                            <ul>
                                <li><strong>Guest Name</strong> — Full name of the guest (letters only).</li>
                                <li><strong>Contact Number</strong> — 10-digit phone number (digits only).</li>
                                <li><strong>Address</strong> — Guest's home address (minimum 5 characters).</li>
                                <li><strong>Room Type</strong> — Select Standard, Deluxe, Suite, or Presidential Suite.</li>
                                <li><strong>Check-In Date</strong> — Cannot be a past date.</li>
                                <li><strong>Check-Out Date</strong> — Must be after the check-in date.</li>
                            </ul>
                        </li>
                        <li>Click <strong>Save Reservation</strong>.</li>
                        <li>The system will auto-generate a unique reservation number (e.g. RES-2026-001).</li>
                        <li>You will be redirected to the Dashboard with a confirmation message.</li>
                    </ol>
                    <div class="alert alert-warning py-2 mb-0">
                        Fields marked with <span class="text-danger">*</span> are required. Error messages will
                        appear beneath any invalid field.
                    </div>
                </div>
            </div>
        </div>

        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold rounded" type="button"
                        data-bs-toggle="collapse" data-bs-target="#h3">
                    3. How to View a Reservation
                </button>
            </h2>
            <div id="h3" class="accordion-collapse collapse" data-bs-parent="#helpAccordion">
                <div class="accordion-body">
                    <ol>
                        <li>Click <strong>View Reservation</strong> in the navigation bar.</li>
                        <li>Type the reservation number (e.g. <code>RES-2026-001</code>) into the search box.</li>
                        <li>Click <strong>Search</strong>.</li>
                        <li>If found, all booking details will be displayed: guest name, address, contact, room type, dates, and status.</li>
                        <li>If not found, a message will indicate that no matching reservation exists.</li>
                        <li>You can also browse all reservations by clicking <strong>All Reservations</strong> in the navigation bar.</li>
                    </ol>
                </div>
            </div>
        </div>

        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold rounded" type="button"
                        data-bs-toggle="collapse" data-bs-target="#h4">
                    4. How to Generate a Bill
                </button>
            </h2>
            <div id="h4" class="accordion-collapse collapse" data-bs-parent="#helpAccordion">
                <div class="accordion-body">
                    <ol>
                        <li>Click <strong>Generate Bill</strong> in the navigation bar.</li>
                        <li>Enter the reservation number in the search box and click <strong>Calculate</strong>.</li>
                        <li>The system will compute: <em>nights &times; room rate = subtotal</em>, plus 10% tax.</li>
                        <li>A formatted invoice will appear with all charges broken down.</li>
                        <li>Click <strong>Print Invoice</strong> to send the bill to the printer.</li>
                    </ol>
                    <div class="alert alert-info py-2 mb-0">
                        <strong>Room Rates:</strong> Standard $80 &bull; Deluxe $120 &bull; Suite $200 &bull; Presidential Suite $350 (per night, before tax)
                    </div>
                </div>
            </div>
        </div>

        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold rounded" type="button"
                        data-bs-toggle="collapse" data-bs-target="#h5">
                    5. How to Log Out
                </button>
            </h2>
            <div id="h5" class="accordion-collapse collapse" data-bs-parent="#helpAccordion">
                <div class="accordion-body">
                    <ol>
                        <li>Click the <strong>Logout</strong> button at the top-right of the navigation bar.</li>
                        <li>Your session will be terminated and you will be redirected to the login page.</li>
                        <li>Always log out when leaving the system unattended to protect guest data.</li>
                    </ol>
                </div>
            </div>
        </div>

    </div><%-- end accordion --%>

    <div class="card border-0 shadow-sm mt-4 p-4">
        <h6 class="fw-bold mb-2">Need further assistance?</h6>
        <p class="text-muted mb-0 small">
            Contact the system administrator at <strong>admin@oceanviewresort.lk</strong>
            or speak to the IT department at the front desk.
        </p>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
