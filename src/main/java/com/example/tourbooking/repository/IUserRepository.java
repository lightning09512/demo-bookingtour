package com.example.tourbooking.repository;

import com.example.tourbooking.model.User;

import java.util.List;

public interface IUserRepository {

    void save(User user);

    User findByUsername(String username);

    List<User> getAll();
}


