package com.example.tourbooking.controller;

import com.example.tourbooking.model.Tour;
import com.example.tourbooking.service.TourService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.List;

@Controller
@RequestMapping("/tours")
public class TourController {

    private final TourService tourService;

    public TourController(TourService tourService) {
        this.tourService = tourService;
    }

    @GetMapping
    public String listTours(@RequestParam(required = false) String location,
                            @RequestParam(required = false) BigDecimal maxPrice,
                            @RequestParam(required = false) Integer days,
                            Model model) {
        List<Tour> tours = tourService.search(location, maxPrice, days);
        model.addAttribute("tours", tours);
        model.addAttribute("location", location);
        model.addAttribute("maxPrice", maxPrice);
        model.addAttribute("days", days);
        return "tours";
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        Tour tour = tourService.findById(id).orElseThrow();
        model.addAttribute("tour", tour);
        return "tour-detail";
    }

    @GetMapping("/admin")
    public String adminList(Model model) {
        model.addAttribute("tours", tourService.findAll());
        return "admin/tour-list";
    }

    @GetMapping("/admin/new")
    public String newTourForm(Model model) {
        model.addAttribute("tour", new Tour());
        return "admin/tour-form";
    }

    @PostMapping("/admin")
    public String saveTour(@Valid @ModelAttribute("tour") Tour tour,
                           BindingResult bindingResult) {
        if (bindingResult.hasErrors()) {
            return "admin/tour-form";
        }
        tourService.save(tour);
        return "redirect:/tours/admin";
    }

    @GetMapping("/admin/edit/{id}")
    public String editTour(@PathVariable Long id, Model model) {
        Tour tour = tourService.findById(id).orElseThrow();
        model.addAttribute("tour", tour);
        return "admin/tour-form";
    }

    @PostMapping("/admin/delete/{id}")
    public String deleteTour(@PathVariable Long id) {
        tourService.deleteById(id);
        return "redirect:/tours/admin";
    }
}


