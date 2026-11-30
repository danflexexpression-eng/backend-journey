package com.example.billing.model;

import java.math.BigDecimal;

public record InvoiceLine(String invoiceNo, String product, int quantity, BigDecimal salesPrice) {
    public BigDecimal lineTotal() {
        return salesPrice.multiply(BigDecimal.valueOf(quantity));


    }
}