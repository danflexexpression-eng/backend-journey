package com.example.billing.service;
import java.math.BigDecimal;
import java.math.RoundingMode;

public class CardPayment  implements PaymentMethod{
    @Override
    public String label() { return "card"; }

    @Override
    public BigDecimal fee(BigDecimal amount) {
        return amount.multiply(new BigDecimal("0.015")).setScale(2, RoundingMode.HALF_UP);
    }
}
