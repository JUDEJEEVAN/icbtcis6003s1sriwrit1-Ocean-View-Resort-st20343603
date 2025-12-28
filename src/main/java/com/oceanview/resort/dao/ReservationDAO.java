package com.oceanview.resort.dao;

import com.oceanview.resort.model.Reservation;

import java.util.List;
import java.util.Optional;

public interface ReservationDAO {
    Reservation save(Reservation reservation);
    Optional<Reservation> findByReservationNumber(String reservationNumber);
    List<Reservation> findAll();
    List<Reservation> findRecent(int limit);
    int countByYear(int year);
}
