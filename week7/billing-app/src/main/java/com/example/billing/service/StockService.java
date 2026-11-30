package com.example.billing.service;

import com.example.billing.dao.Repository;
import com.example.billing.model.Product;


public class StockService {
    private final Repository<Product, Integer> repository;

    public StockService(Repository<Product, Integer> repository) {
        this.repository = repository;
    }

    public void remove(int productId, int amount) {
        if (amount <= 0) {
            throw new IllegalArgumentException("Amount must be positive");
        }
        Product product = repository.findById(productId);

        if (product == null) {
            throw new ProductNotFoundException(productId);
        }

        int quantity = product.quantity();

        if (amount > quantity) {
            throw new InsufficientStockException(product, amount, quantity);
        }

        Product updatedProduct = new Product(
                product.id(),
                product.name(),
                product.price(),
                quantity - amount
        );

        repository.save(updatedProduct);
    }
}
