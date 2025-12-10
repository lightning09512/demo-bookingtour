package com.example.tourbooking.service;

import com.example.tourbooking.model.Booking;
import com.example.tourbooking.model.Tour;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicLong;

@Service
public class BookingService {

    private final AtomicLong idGenerator = new AtomicLong(1);
    private final List<Booking> bookings = new ArrayList<>();
    private final TourService tourService;

    public BookingService(TourService tourService) {
        this.tourService = tourService;
    }

    public Booking createBooking(Booking booking) {
        Optional<Tour> tourOpt = tourService.findById(booking.getTourId());
        if (tourOpt.isEmpty()) {
            throw new IllegalArgumentException("Tour không tồn tại");
        }
        booking.setId(idGenerator.getAndIncrement());
        bookings.add(booking);
        return booking;
    }

    public List<Booking> findAll() {
        return new ArrayList<>(bookings);
    }
}


