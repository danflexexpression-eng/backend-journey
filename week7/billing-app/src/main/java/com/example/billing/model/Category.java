package com.example.billing.model;

public record Category(int id, String name) {
    public Category {
        if (name == null || name.isBlank()) {
            throw new IllegalArgumentException("name is required");
        }
    }
}