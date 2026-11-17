package com.example.billing.service;
import java.math.BigDecimal;

public interface PaymentMethod {
    String label();
    BigDecimal fee(BigDecimal amount);
}

