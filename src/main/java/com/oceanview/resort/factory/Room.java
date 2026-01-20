package com.oceanview.resort.factory;

import com.oceanview.resort.model.RoomType;

public class Room {

    private final RoomType roomType;
    private final String displayName;
    private final double ratePerNight;

    Room(RoomType roomType) {
        this.roomType    = roomType;
        this.displayName = roomType.getDisplayName();
        this.ratePerNight = roomType.getRatePerNight();
    }

    public RoomType getRoomType()    { return roomType; }
    public String   getDisplayName() { return displayName; }
    public double   getRatePerNight() { return ratePerNight; }
}
