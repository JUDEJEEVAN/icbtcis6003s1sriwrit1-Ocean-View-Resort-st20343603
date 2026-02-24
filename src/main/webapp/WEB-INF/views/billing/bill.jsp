<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Generate Bill — Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        @media print {
            .no-print { display: none !important; }
            body { background: white !important; }
            .invoice-card { box-shadow: none !important; border: 1px solid #ccc !important; }
        }
    </style>
</head>
<body class="app-bg">

<div class="no-print">
    <%@ include file="/WEB-INF/views/common/navbar.jsp" %>
    <c:param name="active" value="billing"/>
</div>

<div class="container py-4" style="max-width:620px;">

    <%-- Search form --%>
    <c:if test="${empty bill}">
        <h4 class="fw-bold mb-1 no-print" style="color:#1b3a6b;">Generate Bill</h4>
        <p class="text-muted small mb-3 no-print">Enter a reservation number to calculate the total charges.</p>

        <div class="card border-0 shadow-sm mb-4 no-print">
            <div class="card-body p-4">
                <form method="post" action="${pageContext.request.contextPath}/billing">
                    <div class="input-group">
                        <input type="text" name="resNo" class="form-control"
                               placeholder="e.g. RES-2026-001"
                               value="${resNo}"
                               style="text-transform:uppercase;">
                        <button class="btn btn-primary"
                                style="background-color:#1b3a6b; border-color:#1b3a6b;"
                                type="submit">Calculate</button>
                    </div>
                </form>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-warning no-print">${error}</div>
        </c:if>
    </c:if>

    <%-- Invoice --%>
    <c:if test="${not empty bill}">
        <div class="no-print mb-3 d-flex justify-content-between align-items-center">
            <div>
                <h4 class="fw-bold mb-0" style="color:#1b3a6b;">Invoice</h4>
                <p class="text-muted small mb-0">${bill.reservationNumber}</p>
            </div>
            <div class="d-flex gap-2">
                <button onclick="window.print()" class="btn btn-primary btn-sm"
                        style="background-color:#1b3a6b; border-color:#1b3a6b;">Print Invoice</button>
                <a href="${pageContext.request.contextPath}/billing"
                   class="btn btn-outline-secondary btn-sm">New Search</a>
            </div>
        </div>

        <div class="card border-0 shadow invoice-card">
            <div class="card-body p-0">

                <%-- Invoice header --%>
                <div class="p-4 text-center" style="background-color:#1b3a6b; color:white;">
                    <h3 class="mb-1 fw-bold">&#9875; Ocean View Resort</h3>
                    <p class="mb-0 small opacity-75">Beachside Hotel &mdash; Galle, Sri Lanka</p>
                    <p class="mb-0 small opacity-75">Tel: +94 91 234 5678 | info@oceanviewresort.lk</p>
                </div>

                <div class="p-4">
                    <div class="d-flex justify-content-between mb-3">
                        <div>
                            <div class="text-muted small">INVOICE FOR</div>
                            <div class="fw-bold fs-5">${bill.guestName}</div>
                        </div>
                        <div class="text-end">
                            <div class="text-muted small">RESERVATION NO.</div>
                            <div class="fw-bold" style="color:#1b3a6b;">${bill.reservationNumber}</div>
                        </div>
                    </div>

                    <hr>

                    <table class="table table-borderless mb-0">
                        <tbody>
                            <tr>
                                <td class="text-muted ps-0">Room Type</td>
                                <td class="text-end fw-semibold pe-0">${bill.roomTypeDisplay}</td>
                            </tr>
                            <tr>
                                <td class="text-muted ps-0">Check-In Date</td>
                                <td class="text-end pe-0">${bill.checkInDate}</td>
                            </tr>
                            <tr>
                                <td class="text-muted ps-0">Check-Out Date</td>
                                <td class="text-end pe-0">${bill.checkOutDate}</td>
                            </tr>
                            <tr>
                                <td class="text-muted ps-0">Number of Nights</td>
                                <td class="text-end pe-0">${bill.numberOfNights}</td>
                            </tr>
                            <tr>
                                <td class="text-muted ps-0">Rate per Night</td>
                                <td class="text-end pe-0">
                                    $<fmt:formatNumber value="${bill.ratePerNight}" pattern="#,##0.00"/>
                                </td>
                            </tr>
                        </tbody>
                    </table>

                    <hr>

                    <table class="table table-borderless mb-0">
                        <tbody>
                            <tr>
                                <td class="ps-0">Subtotal</td>
                                <td class="text-end pe-0">
                                    $<fmt:formatNumber value="${bill.subtotal}" pattern="#,##0.00"/>
                                </td>
                            </tr>
                            <tr>
                                <td class="ps-0 text-muted">Tax (10%)</td>
                                <td class="text-end pe-0 text-muted">
                                    $<fmt:formatNumber value="${bill.taxAmount}" pattern="#,##0.00"/>
                                </td>
                            </tr>
                            <tr class="fw-bold fs-5" style="color:#1b3a6b; border-top:2px solid #1b3a6b;">
                                <td class="ps-0 pt-3">GRAND TOTAL</td>
                                <td class="text-end pe-0 pt-3">
                                    $<fmt:formatNumber value="${bill.grandTotal}" pattern="#,##0.00"/>
                                </td>
                            </tr>
                        </tbody>
                    </table>

                    <hr>
                    <p class="text-center text-muted small mb-0">
                        Thank you for choosing Ocean View Resort.<br>
                        We look forward to welcoming you again.
                    </p>
                </div>
            </div>
        </div>
    </c:if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Auto-populate resNo if passed as GET param (from list page links)
    const urlParams = new URLSearchParams(window.location.search);
    const resParam  = urlParams.get('resNo');
    if (resParam) {
        const form = document.querySelector('form[action*="billing"]');
        if (form) {
            form.querySelector('[name="resNo"]').value = resParam;
            form.submit();
        }
    }
</script>
</body>
</html>
