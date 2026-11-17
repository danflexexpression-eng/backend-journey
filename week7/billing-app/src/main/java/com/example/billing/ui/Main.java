package com.example.billing.ui;
import com.example.billing.model.Product;
import com.example.billing.service.*;
import java.math.BigDecimal;
import java.util.HashSet;
import java.util.List;
import java.util.Set;


    public class Main {
        public static void main(String[] args) {
            Product p1 = new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40);
            Product p2 = new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40);
//            Product p3 = new Product(2, "Beans 10kg", new BigDecimal("10000.00"), 15);
//            System.out.println(p3);
            System.out.println(p1);
            System.out.println(p1.equals(p2));
            System.out.println(p1 == p2);
            System.out.println(p1.name());
            Set<Product> set = new HashSet<>();
            set.add(p1);
            set.add(p2);
            System.out.println(set.size());

//            //comparing big-decimal and decimal
//            System.out.println(0.1 + 0.2);
//            System.out.println(new BigDecimal("0.1").add(new BigDecimal("0.2")));

            List<PaymentMethod> methods = List.of(new CashPayment(), new TransferPayment(), new CardPayment(), new MobileMoneyPayment());
            BigDecimal amount = new BigDecimal("10000.00");
            for (PaymentMethod m : methods) {
                System.out.println(m.label() + " fee: " + m.fee(amount));
            }
            System.out.println(" ");
            //using payment service
            PaymentService service = new PaymentService(
                    List.of(new CashPayment(), new TransferPayment(), new CardPayment(), new MobileMoneyPayment()));
            BigDecimal newAmount = new BigDecimal("10000.00");
            System.out.println("Total + (Card fee):" + service.totalToPay("card", newAmount ));
            System.out.println("Total + (Cash fee):" + service.totalToPay("cash", newAmount ));
            System.out.println("Total + (Transfer fee):" + service.totalToPay("transfer", newAmount ));
            System.out.println("Total + (mobile fee):" + service.totalToPay("mobile", newAmount ));
        }
    }
