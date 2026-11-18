package com.example.billing.dao;

import com.example.billing.model.Product;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class InMemoryProductRepository implements Repository<Product, Integer> {
    private final Map<Integer, Product> store = new LinkedHashMap<>();

    @Override
    public void save(Product product) {
        store.put(product.id(), product);
    }

    @Override
    public Product findById(Integer id) {
        return store.get(id);
    }

    @Override
    public List<Product> findAll() {
        return new ArrayList<>(store.values());
    }

    @Override
    public void deleteById(Integer id) {
        store.remove(id);
    }
    // findById, findAll and deleteById follow the same pattern as the customer version
}