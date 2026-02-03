package com.oceanview.resort.servlet;

import com.oceanview.resort.model.Reservation;
import com.oceanview.resort.service.ReservationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final ReservationService reservationService = new ReservationService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Reservation> recent = reservationService.getRecentReservations(5);
        int total = reservationService.getAllReservations().size();

        req.setAttribute("recentReservations", recent);
        req.setAttribute("totalReservations", total);
        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}
