<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar navbar-expand-lg navbar-dark" style="background-color:#1b3a6b;">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/dashboard">
            <span style="color:#d4a843;">&#9875;</span>
            &nbsp;Ocean View Resort
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link ${param.active == 'dashboard' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active == 'add' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/reservation/add">Add Reservation</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active == 'list' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/reservation/list">All Reservations</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active == 'view' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/reservation/view">View Reservation</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active == 'billing' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/billing">Generate Bill</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active == 'help' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/help">Help</a>
                </li>
            </ul>
            <div class="d-flex align-items-center gap-3">
                <span class="text-white-50 small">
                    <c:if test="${not empty sessionScope.loggedInUser}">
                        <i class="bi bi-person-circle"></i>&nbsp;${sessionScope.loggedInUser.fullName}
                    </c:if>
                </span>
                <a href="${pageContext.request.contextPath}/logout"
                   class="btn btn-sm btn-outline-light">Logout</a>
            </div>
        </div>
    </div>
</nav>
