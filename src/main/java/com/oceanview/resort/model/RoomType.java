package com.oceanview.resort.model;

public enum RoomType {

    STANDARD("Standard Room", 80.0),
    DELUXE("Deluxe Room", 120.0),
    SUITE("Suite", 200.0),
    PRESIDENTIAL("Presidential Suite", 350.0);

    private final String displayName;
    private final double ratePerNight;

    RoomType(String displayName, double ratePerNight) {
        this.displayName = displayName;
        this.ratePerNight = ratePerNight;
    }

    public String getDisplayName() {
        return displayName;
    }

    public double getRatePerNight() {
        return ratePerNight;
    }

    public static RoomType fromString(String value) {
        for (RoomType type : values()) {
            if (type.name().equalsIgnoreCase(value)) {
                return type;
            }
        }
        throw new IllegalArgumentException("Unknown room type: " + value);
    }
}
