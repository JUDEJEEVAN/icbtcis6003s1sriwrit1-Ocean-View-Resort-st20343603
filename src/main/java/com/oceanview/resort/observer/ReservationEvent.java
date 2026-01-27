package com.oceanview.resort.observer;

import com.oceanview.resort.model.Reservation;

import java.time.LocalDateTime;

public class ReservationEvent {

    private final Reservation reservation;
    private final LocalDateTime timestamp;

    public ReservationEvent(Reservation reservation) {
        this.reservation = reservation;
        this.timestamp   = LocalDateTime.now();
    }

    public Reservation getReservation() { return reservation; }
    public LocalDateTime getTimestamp() { return timestamp; }
}
