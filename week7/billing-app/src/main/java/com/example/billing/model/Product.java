package com.example.billing.model;

import java.math.BigDecimal;

public record Product(int id, String name, BigDecimal price, int quantity) {
    public Product {
        if (name == null || name.isBlank()) {
            throw new IllegalArgumentException("name is required");
        }
        if (price.signum() < 0) {
            throw new IllegalArgumentException("price cannot be negative");
        }
        if (quantity < 0) {
            throw new IllegalArgumentException("quantity cannot be negative");
        }
    }
}