package com.oceanview.resort.servlet;

import com.oceanview.resort.model.Reservation;
import com.oceanview.resort.model.RoomType;
import com.oceanview.resort.service.ReservationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@WebServlet("/reservation/*")
public class ReservationServlet extends HttpServlet {

    private final ReservationService reservationService = new ReservationService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getPathInfo();
        if (path == null) path = "/list";

        switch (path) {
            case "/add"  -> showAddForm(req, resp);
            case "/list" -> showList(req, resp);
            case "/view" -> showView(req, resp);
            default      -> resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getPathInfo();
        if ("/add".equals(path)) {
            processAddForm(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showAddForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("roomTypes", RoomType.values());
        req.getRequestDispatcher("/WEB-INF/views/reservation/add.jsp").forward(req, resp);
    }

    private void processAddForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String guestName     = req.getParameter("guestName");
        String address       = req.getParameter("address");
        String contactNumber = req.getParameter("contactNumber");
        String roomType      = req.getParameter("roomType");
        String checkInDate   = req.getParameter("checkInDate");
        String checkOutDate  = req.getParameter("checkOutDate");

        Map<String, String> errors = reservationService.validate(
                guestName, address, contactNumber, roomType, checkInDate, checkOutDate);

        if (!errors.isEmpty()) {
            req.setAttribute("errors", errors);
            req.setAttribute("roomTypes", RoomType.values());
            req.setAttribute("guestName", guestName);
            req.setAttribute("address", address);
            req.setAttribute("contactNumber", contactNumber);
            req.setAttribute("roomType", roomType);
            req.setAttribute("checkInDate", checkInDate);
            req.setAttribute("checkOutDate", checkOutDate);
            req.getRequestDispatcher("/WEB-INF/views/reservation/add.jsp").forward(req, resp);
            return;
        }

        Reservation saved = reservationService.createReservation(
                guestName, address, contactNumber, roomType, checkInDate, checkOutDate);

        req.getSession().setAttribute("flashMessage",
                "Reservation " + saved.getReservationNumber() + " created successfully!");
        req.getSession().setAttribute("flashType", "success");
        resp.sendRedirect(req.getContextPath() + "/dashboard");
    }

    private void showList(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Reservation> reservations = reservationService.getAllReservations();
        req.setAttribute("reservations", reservations);
        req.getRequestDispatcher("/WEB-INF/views/reservation/list.jsp").forward(req, resp);
    }

    private void showView(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String resNo = req.getParameter("resNo");
        if (resNo != null && !resNo.trim().isEmpty()) {
            Optional<Reservation> reservation = reservationService.findByNumber(resNo);
            if (reservation.isPresent()) {
                req.setAttribute("reservation", reservation.get());
            } else {
                req.setAttribute("notFound", true);
                req.setAttribute("searchedNo", resNo);
            }
        }
        req.getRequestDispatcher("/WEB-INF/views/reservation/view.jsp").forward(req, resp);
    }
}
