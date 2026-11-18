package com.example.billing.dao;

import java.util.List;

public interface Repository<T, ID> {
    void save(T item);
    T findById(ID id);
    List<T> findAll();
    void deleteById(ID id);
}