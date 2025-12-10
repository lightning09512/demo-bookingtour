package com.example.tourbooking.service;

import com.example.tourbooking.model.User;
import com.example.tourbooking.repository.IUserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class LoginService {

    @Autowired
    private IUserRepository userRepository;

    public boolean register(User user) {
        if (userRepository.findByUsername(user.getUsername()) != null) {
            // Username đã tồn tại
            return false;
        }
        userRepository.save(user);
        return true;
    }

    public boolean login(String username, String password) {
        User u = userRepository.findByUsername(username);
        return u != null && u.getPassword().equals(password);
    }
}


