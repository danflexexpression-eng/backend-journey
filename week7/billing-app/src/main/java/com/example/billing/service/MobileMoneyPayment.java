package com.example.billing.service;
import java.math.BigDecimal;
import java.math.RoundingMode;

public class MobileMoneyPayment implements PaymentMethod {
    @Override
    public String label() {
        return "mobile";
    }

    @Override
    public BigDecimal fee(BigDecimal amount) {
        return amount.multiply(new BigDecimal("0.008")).setScale(2, RoundingMode.HALF_UP);
    }
}