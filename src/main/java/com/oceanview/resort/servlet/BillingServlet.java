package com.oceanview.resort.servlet;

import com.oceanview.resort.model.Bill;
import com.oceanview.resort.service.BillingService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/billing")
public class BillingServlet extends HttpServlet {

    private final BillingService billingService = new BillingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/billing/bill.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String resNo = req.getParameter("resNo");

        if (resNo == null || resNo.trim().isEmpty()) {
            req.setAttribute("error", "Please enter a reservation number.");
            req.getRequestDispatcher("/WEB-INF/views/billing/bill.jsp").forward(req, resp);
            return;
        }

        Optional<Bill> billOpt = billingService.generateBill(resNo.trim());

        if (billOpt.isPresent()) {
            req.setAttribute("bill", billOpt.get());
        } else {
            req.setAttribute("error", "No reservation found for number: " + resNo.toUpperCase());
        }
        req.setAttribute("resNo", resNo.toUpperCase());
        req.getRequestDispatcher("/WEB-INF/views/billing/bill.jsp").forward(req, resp);
    }
}
