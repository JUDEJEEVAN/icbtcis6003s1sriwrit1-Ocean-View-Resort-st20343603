package com.oceanview.resort.util;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;

public class ValidationUtil {

    private ValidationUtil() {}

    public static boolean isNullOrEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }

    public static boolean isValidName(String name) {
        return !isNullOrEmpty(name) && name.trim().matches("[a-zA-Z\\s.'-]{2,100}");
    }

    public static boolean isValidAddress(String address) {
        return !isNullOrEmpty(address) && address.trim().length() >= 5;
    }

    public static boolean isValidContactNumber(String contact) {
        return !isNullOrEmpty(contact) && contact.trim().matches("\\d{10}");
    }

    public static boolean isValidRoomType(String roomType) {
        if (isNullOrEmpty(roomType)) return false;
        try {
            com.oceanview.resort.model.RoomType.fromString(roomType);
            return true;
        } catch (IllegalArgumentException e) {
            return false;
        }
    }

    public static boolean isValidDate(String date) {
        if (isNullOrEmpty(date)) return false;
        try {
            LocalDate.parse(date);
            return true;
        } catch (DateTimeParseException e) {
            return false;
        }
    }

    public static boolean isCheckInNotInPast(String checkIn) {
        try {
            return !LocalDate.parse(checkIn).isBefore(LocalDate.now());
        } catch (DateTimeParseException e) {
            return false;
        }
    }

    public static boolean isCheckOutAfterCheckIn(String checkIn, String checkOut) {
        try {
            LocalDate in = LocalDate.parse(checkIn);
            LocalDate out = LocalDate.parse(checkOut);
            return out.isAfter(in);
        } catch (DateTimeParseException e) {
            return false;
        }
    }
}
