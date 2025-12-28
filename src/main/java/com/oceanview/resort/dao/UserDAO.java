package com.oceanview.resort.dao;

import com.oceanview.resort.model.User;

import java.util.Optional;

public interface UserDAO {
    Optional<User> findByUsername(String username);
}
