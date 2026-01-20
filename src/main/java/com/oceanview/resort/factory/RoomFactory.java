package com.oceanview.resort.factory;

import com.oceanview.resort.model.RoomType;

public class RoomFactory {

    private RoomFactory() {}

    public static Room createRoom(String roomTypeName) {
        RoomType type = RoomType.fromString(roomTypeName);
        return new Room(type);
    }

    public static Room createRoom(RoomType roomType) {
        return new Room(roomType);
    }
}
