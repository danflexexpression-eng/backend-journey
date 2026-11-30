package com.example.billing.service;

import com.example.billing.model.Product;

public class InsufficientStockException extends RuntimeException {
    public InsufficientStockException(Product product, int requested, int available) {
        super("Not enough stock for " + product.name()
                + ": requested " + requested + ", available " + available);
    }
}