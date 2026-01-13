package com.oceanview.resort.service;

import com.oceanview.resort.dao.ReservationDAO;
import com.oceanview.resort.dao.ReservationDAOImpl;
import com.oceanview.resort.model.Bill;
import com.oceanview.resort.model.Reservation;
import com.oceanview.resort.strategy.BillingStrategy;
import com.oceanview.resort.strategy.StandardBillingStrategy;

import java.util.Optional;

public class BillingService {

    private final ReservationDAO reservationDAO;
    private final BillingStrategy billingStrategy;

    public BillingService() {
        this.reservationDAO  = new ReservationDAOImpl();
        this.billingStrategy = new StandardBillingStrategy();
    }

    public Optional<Bill> generateBill(String reservationNumber) {
        Optional<Reservation> reservation = reservationDAO.findByReservationNumber(
                reservationNumber.trim().toUpperCase());
        return reservation.map(billingStrategy::calculate);
    }
}
