package com.example.tourbooking.controller;

import com.example.tourbooking.service.TourService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final TourService tourService;

    public HomeController(TourService tourService) {
        this.tourService = tourService;
    }

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("tours", tourService.findAll());
        return "home";
    }
}


