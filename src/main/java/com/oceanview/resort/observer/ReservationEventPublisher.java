package com.oceanview.resort.observer;

import java.util.ArrayList;
import java.util.List;

public class ReservationEventPublisher {

    private final List<ReservationObserver> observers = new ArrayList<>();

    public void addObserver(ReservationObserver observer) {
        observers.add(observer);
    }

    public void removeObserver(ReservationObserver observer) {
        observers.remove(observer);
    }

    public void publish(ReservationEvent event) {
        for (ReservationObserver observer : observers) {
            observer.onReservationCreated(event);
        }
    }
}
