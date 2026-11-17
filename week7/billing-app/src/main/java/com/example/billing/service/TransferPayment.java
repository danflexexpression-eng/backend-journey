package com.example.billing.service;
import java.math.BigDecimal;

public class TransferPayment  implements PaymentMethod{
    @Override
    public String label() { return "transfer"; }

    @Override
    public BigDecimal fee(BigDecimal amount) { return new BigDecimal("50.00"); }
}
