package com.example.billing.dao;

import com.example.billing.model.Customer;

import java.util.*;

public class InMemoryCustomerRepository implements Repository<Customer, Integer> {
    private final Map<Integer, Customer> store = new LinkedHashMap<>();

    @Override
    public void save(Customer customer) {
        store.put(customer.getId(), customer);
    }

    @Override
    public Customer findById(Integer id) {
        return store.get(id);
    }

    @Override
    public List<Customer> findAll() {
        return new ArrayList<>(store.values());
    }

    @Override
    public void deleteById(Integer id) {
        store.remove(id);
    }

    public Collection<Customer> liveView() {
        return store.values();
    }
}