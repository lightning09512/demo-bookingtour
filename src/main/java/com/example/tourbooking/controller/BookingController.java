package com.example.tourbooking.controller;

import com.example.tourbooking.model.Booking;
import com.example.tourbooking.model.Tour;
import com.example.tourbooking.service.BookingService;
import com.example.tourbooking.service.TourService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/booking")
public class BookingController {

    private final BookingService bookingService;
    private final TourService tourService;

    public BookingController(BookingService bookingService, TourService tourService) {
        this.bookingService = bookingService;
        this.tourService = tourService;
    }

    @GetMapping("/{tourId}")
    public String bookingForm(@PathVariable Long tourId, Model model) {
        Tour tour = tourService.findById(tourId).orElseThrow();
        Booking booking = new Booking();
        booking.setTourId(tourId);
        model.addAttribute("tour", tour);
        model.addAttribute("booking", booking);
        return "booking-form";
    }

    @PostMapping
    public String createBooking(@Valid @ModelAttribute("booking") Booking booking,
                                BindingResult bindingResult,
                                Model model) {
        Tour tour = tourService.findById(booking.getTourId()).orElseThrow();
        if (bindingResult.hasErrors()) {
            model.addAttribute("tour", tour);
            return "booking-form";
        }
        Booking saved = bookingService.createBooking(booking);
        model.addAttribute("tour", tour);
        model.addAttribute("booking", saved);
        return "booking-success";
    }

    @GetMapping("/admin")
    public String adminList(Model model) {
        model.addAttribute("bookings", bookingService.findAll());
        return "admin/booking-list";
    }

    @GetMapping("/checkout")
    public String checkout(Model model) {
        // Tạm thời tạo dữ liệu mẫu cho checkout
        // Trong thực tế, sẽ lấy từ session hoặc database
        model.addAttribute("cartItems", java.util.Collections.emptyList());
        model.addAttribute("subtotal", 0);
        model.addAttribute("serviceFee", 0);
        model.addAttribute("total", 0);
        return "checkout";
    }

    @PostMapping("/checkout/process")
    public String processCheckout(@RequestParam String customerName,
                                  @RequestParam String customerEmail,
                                  @RequestParam String customerPhone,
                                  @RequestParam String paymentMethod,
                                  @RequestParam(required = false) String notes) {
        // Xử lý thanh toán
        return "redirect:/booking-success";
    }
}


