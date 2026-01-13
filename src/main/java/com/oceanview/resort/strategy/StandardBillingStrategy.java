package com.oceanview.resort.strategy;

import com.oceanview.resort.factory.Room;
import com.oceanview.resort.factory.RoomFactory;
import com.oceanview.resort.model.Bill;
import com.oceanview.resort.model.Reservation;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class StandardBillingStrategy implements BillingStrategy {

    private static final double TAX_RATE = 0.10;

    @Override
    public Bill calculate(Reservation reservation) {
        Room room = RoomFactory.createRoom(reservation.getRoomType());

        LocalDate checkIn  = LocalDate.parse(reservation.getCheckInDate());
        LocalDate checkOut = LocalDate.parse(reservation.getCheckOutDate());
        long nights = ChronoUnit.DAYS.between(checkIn, checkOut);

        if (nights <= 0) {
            throw new IllegalArgumentException("Check-out date must be after check-in date.");
        }

        double subtotal   = room.getRatePerNight() * nights;
        double taxAmount  = subtotal * TAX_RATE;
        double grandTotal = subtotal + taxAmount;

        Bill bill = new Bill();
        bill.setReservationNumber(reservation.getReservationNumber());
        bill.setGuestName(reservation.getGuestName());
        bill.setRoomTypeDisplay(room.getDisplayName());
        bill.setRatePerNight(room.getRatePerNight());
        bill.setNumberOfNights((int) nights);
        bill.setCheckInDate(reservation.getCheckInDate());
        bill.setCheckOutDate(reservation.getCheckOutDate());
        bill.setSubtotal(subtotal);
        bill.setTaxAmount(taxAmount);
        bill.setGrandTotal(grandTotal);
        return bill;
    }
}
