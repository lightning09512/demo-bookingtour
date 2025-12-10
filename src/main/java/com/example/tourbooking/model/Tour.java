package com.example.tourbooking.model;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.concurrent.atomic.AtomicLong;

public class Tour {
    private static final AtomicLong ID_GENERATOR = new AtomicLong(1);

    private Long id;

    @NotBlank
    private String name;

    @NotBlank
    private String imageUrl;

    @NotNull
    @Min(0)
    private BigDecimal price;

    @NotBlank
    private String location;

    @NotNull
    @Min(1)
    private Integer days;

    @NotNull
    private LocalDate startDate;

    @NotNull
    @Min(1)
    private Integer maxGuests;

    @NotBlank
    private String description;

    private BigDecimal discount; // Phần trăm giảm giá (0-100)

    public Tour() {
        this.id = ID_GENERATOR.getAndIncrement();
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public Integer getDays() {
        return days;
    }

    public void setDays(Integer days) {
        this.days = days;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDate startDate) {
        this.startDate = startDate;
    }

    public Integer getMaxGuests() {
        return maxGuests;
    }

    public void setMaxGuests(Integer maxGuests) {
        this.maxGuests = maxGuests;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public BigDecimal getDiscount() {
        return discount;
    }

    public void setDiscount(BigDecimal discount) {
        this.discount = discount;
    }

    public BigDecimal getDiscountedPrice() {
        if (discount != null && discount.compareTo(BigDecimal.ZERO) > 0) {
            BigDecimal discountAmount = price.multiply(discount).divide(new BigDecimal("100"));
            return price.subtract(discountAmount);
        }
        return price;
    }

    public boolean isOnSale() {
        return discount != null && discount.compareTo(BigDecimal.ZERO) > 0;
    }
}


