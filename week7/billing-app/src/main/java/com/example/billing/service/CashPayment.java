package com.example.billing.service;
import java.math.BigDecimal;

public class CashPayment  implements PaymentMethod{
    @Override
    public String label() { return "cash"; }

    @Override
    public BigDecimal fee(BigDecimal amount) { return new BigDecimal("0.00");}
}
