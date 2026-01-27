package com.oceanview.resort.observer;

public interface ReservationObserver {
    void onReservationCreated(ReservationEvent event);
}
