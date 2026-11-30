package com.example.billing.service;

import com.example.billing.dao.Repository;
import com.example.billing.model.Product;

public class ProductService {
    private final Repository<Product, Integer> repository;

    public ProductService(Repository<Product, Integer> repository) {
        this.repository = repository;
    }

    public Product getProduct(int id) {
        Product product = repository.findById(id);
        if (product == null) {
            throw new ProductNotFoundException(id);
        }
        return product;
    }
}