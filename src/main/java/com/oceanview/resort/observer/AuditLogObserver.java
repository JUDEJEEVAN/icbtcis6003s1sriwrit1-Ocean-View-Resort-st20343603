package com.oceanview.resort.observer;

import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;

public class AuditLogObserver implements ReservationObserver {

    private static final String LOG_FILE = System.getProperty("user.home") + "/oceanview-audit.log";

    @Override
    public void onReservationCreated(ReservationEvent event) {
        String entry = String.format("[%s] Reservation created: %s | Guest: %s | Room: %s | Check-in: %s | Check-out: %s%n",
                event.getTimestamp(),
                event.getReservation().getReservationNumber(),
                event.getReservation().getGuestName(),
                event.getReservation().getRoomType(),
                event.getReservation().getCheckInDate(),
                event.getReservation().getCheckOutDate());

        try (PrintWriter pw = new PrintWriter(new FileWriter(LOG_FILE, true))) {
            pw.print(entry);
        } catch (IOException e) {
            System.err.println("Warning: Could not write to audit log: " + e.getMessage());
        }
    }
}
