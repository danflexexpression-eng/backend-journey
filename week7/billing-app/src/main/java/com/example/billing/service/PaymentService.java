package com.example.billing.service;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class PaymentService {
    private final Map<String, PaymentMethod> methods = new HashMap<>();

    public PaymentService(List<PaymentMethod> available) {
        for (PaymentMethod m : available) {
            methods.put(m.label(), m);
        }
    }

    public BigDecimal totalToPay(String label, BigDecimal amount) {
        PaymentMethod method = methods.get(label);
        if (method == null) {
            throw new IllegalArgumentException("Unknown payment method: " + label);
        }
        return amount.add(method.fee(amount));
    }
}
