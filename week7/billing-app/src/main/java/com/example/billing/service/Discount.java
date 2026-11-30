package com.example.billing.service;

import java.math.BigDecimal;

@FunctionalInterface
public interface Discount {
    BigDecimal apply(BigDecimal price);
}