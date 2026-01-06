package com.oceanview.resort.service;

import com.oceanview.resort.dao.ReservationDAO;
import com.oceanview.resort.dao.ReservationDAOImpl;
import com.oceanview.resort.model.Reservation;
import com.oceanview.resort.observer.AuditLogObserver;
import com.oceanview.resort.observer.ReservationEvent;
import com.oceanview.resort.observer.ReservationEventPublisher;
import com.oceanview.resort.util.ValidationUtil;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

public class ReservationService {

    private final ReservationDAO reservationDAO;
    private final ReservationEventPublisher eventPublisher;

    public ReservationService() {
        this.reservationDAO = new ReservationDAOImpl();
        this.eventPublisher = new ReservationEventPublisher();
        this.eventPublisher.addObserver(new AuditLogObserver());
    }

    public Map<String, String> validate(String guestName, String address,
                                        String contactNumber, String roomType,
                                        String checkInDate, String checkOutDate) {
        Map<String, String> errors = new HashMap<>();

        if (!ValidationUtil.isValidName(guestName)) {
            errors.put("guestName", "Guest name must be 2–100 letters only.");
        }
        if (!ValidationUtil.isValidAddress(address)) {
            errors.put("address", "Address must be at least 5 characters.");
        }
        if (!ValidationUtil.isValidContactNumber(contactNumber)) {
            errors.put("contactNumber", "Contact number must be exactly 10 digits.");
        }
        if (!ValidationUtil.isValidRoomType(roomType)) {
            errors.put("roomType", "Please select a valid room type.");
        }
        if (!ValidationUtil.isValidDate(checkInDate)) {
            errors.put("checkInDate", "Please enter a valid check-in date.");
        } else if (!ValidationUtil.isCheckInNotInPast(checkInDate)) {
            errors.put("checkInDate", "Check-in date cannot be in the past.");
        }
        if (!ValidationUtil.isValidDate(checkOutDate)) {
            errors.put("checkOutDate", "Please enter a valid check-out date.");
        } else if (ValidationUtil.isValidDate(checkInDate) &&
                   !ValidationUtil.isCheckOutAfterCheckIn(checkInDate, checkOutDate)) {
            errors.put("checkOutDate", "Check-out date must be after check-in date.");
        }
        return errors;
    }

    public Reservation createReservation(String guestName, String address,
                                         String contactNumber, String roomType,
                                         String checkInDate, String checkOutDate) {
        String resNumber = generateReservationNumber();

        Reservation reservation = new Reservation(
                guestName.trim(), address.trim(), contactNumber.trim(),
                roomType.toUpperCase(), checkInDate, checkOutDate);
        reservation.setReservationNumber(resNumber);
        reservation.setStatus("ACTIVE");

        Reservation saved = reservationDAO.save(reservation);
        eventPublisher.publish(new ReservationEvent(saved));
        return saved;
    }

    public Optional<Reservation> findByNumber(String reservationNumber) {
        if (ValidationUtil.isNullOrEmpty(reservationNumber)) return Optional.empty();
        return reservationDAO.findByReservationNumber(reservationNumber.trim().toUpperCase());
    }

    public List<Reservation> getAllReservations() {
        return reservationDAO.findAll();
    }

    public List<Reservation> getRecentReservations(int limit) {
        return reservationDAO.findRecent(limit);
    }

    private String generateReservationNumber() {
        int year = LocalDate.now().getYear();
        int count = reservationDAO.countByYear(year) + 1;
        return String.format("RES-%d-%03d", year, count);
    }
}
